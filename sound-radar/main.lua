-- Sound Radar 1.1 | client
local function identify(raw)
 return raw:match("^rbxassetid://(%d+)") or raw:match("[?&]id=(%d+)") or raw
end
local rules={
 {"punch","punch","fist","jab","uppercut"},
 {"music","music","bgm","theme","soundtrack","ost","song","track","instrumental","remix","osts","soundtracks"},
 {"step","footstep","step","walking","running"},
 {"shot","gunshot","gunfire","shoot","shot"},
 {"sword","sword","slash","blade"},
 {"hit","hit","impact","damage","smack"},
 {"block","parry","block","guard"},
 {"ui","click","button","hover","menu"},
 {"ambient","ambient","ambience","rain","wind"},
 {"explosion","boom","explosion","explode"},
 {"jump","jump","leap"},{"voice","voice","dialog","speech"},
 {"swing","swing","whoosh","swish"},
}
local function classify(...)
 for _,s in ipairs({...}) do
  local words=" "..s:gsub("(%l)(%u)","%1 %2"):lower():gsub("[^a-z]+"," ").." "
  for _,r in ipairs(rules) do
   for i=2,#r do
    if words:find(" "..r[i].." ",1,true) then return r[1] end
   end
  end
 end
 return "unknown"
end
local function musicKind(kind,group,duration,looped)
 if classify(group or "")=="music" then return "music" end
 if kind=="unknown" and looped and duration>=30 then return "music?" end
 return kind
end
local function isMusic(r)
 return r.kind=="music" or r.kind=="music?"
end
local function filterRecords(order,mode,query,out)
 table.clear(out)
 local q=query:lower()
 local inactive={}
 for i=#order,1,-1 do
  local r=order[i]
  local active=(r.active or 0)>0
  if (mode=="all" or (mode=="music" and isMusic(r)) or (mode=="playing" and (r.active or 0)>0)) and
    (r.id.." "..r.kind.." "..(r.name or "").." "..(r.source or "")):lower():find(q,1,true) then
   table.insert(mode=="music" and not active and inactive or out,r)
  end
 end
 for _,r in ipairs(inactive) do table.insert(out,r) end
end
-- UI
local env=getgenv and getgenv() or shared
if env.SoundRadarV1 then env.SoundRadarV1.close() end
local market=game:GetService("MarketplaceService")
local http=game:GetService("HttpService")
local input=game:GetService("UserInputService")
local gui=Instance.new("ScreenGui")
gui.Name="SoundRadar"
gui.ResetOnSpawn=false
gui.DisplayOrder=120
gui.Parent=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local function box(kind,parent,x,y,w,h,label,color)
 local o=Instance.new(kind)
 o.Position=UDim2.fromOffset(x,y)
 o.Size=UDim2.fromOffset(w,h)
 o.BorderSizePixel=0
 o.BackgroundColor3=Color3.fromHex(color or "242424")
 if label then
  o.Text=label
  o.TextColor3=Color3.fromHex("E4E4E4")
  o.Font=Enum.Font.SourceSansSemibold
  o.TextSize=16
  o.TextTruncate=Enum.TextTruncate.AtEnd
 end
 o.Parent=parent
 return o
end
local panel=box("Frame",gui,0,0,540,442,nil,"111111")
panel.AnchorPoint=Vector2.new(.5,.5)
panel.Position=UDim2.fromScale(.5,.5)
local scale=Instance.new("UIScale",panel)
local function clampPanel()
 local center=panel.AbsolutePosition+panel.AbsoluteSize/2
 local half=panel.AbsoluteSize/2
 local limit=gui.AbsoluteSize-half
 panel.Position=UDim2.fromOffset(math.clamp(center.X,half.X,math.max(half.X,limit.X)),math.clamp(center.Y,half.Y,math.max(half.Y,limit.Y)))
end
local function fit()
 scale.Scale=math.min(1,gui.AbsoluteSize.X/552,gui.AbsoluteSize.Y/454)
 task.defer(clampPanel)
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
fit()
local drag=box("TextLabel",panel,0,0,456,36,"   SOUND RADAR     /     1.1","191919")
drag.TextXAlignment=Enum.TextXAlignment.Left
drag.Active=true
local mini=box("TextButton",panel,456,0,42,36,"—")
local quit=box("TextButton",panel,498,0,42,36,"×")
local body=box("Frame",panel,0,36,540,406,nil,"111111")
local start=box("TextButton",body,10,10,108,32,"Запись","B65353")
local search=box("TextBox",body,126,10,198,32,"")
search.PlaceholderText="ID / название / тип"
search.ClearTextOnFocus=false
local export=box("TextButton",body,332,10,90,32,"JSON")
local clear=box("TextButton",body,430,10,100,32,"Очистить")
local list=box("ScrollingFrame",body,10,90,520,276,nil,"191919")
list.ScrollBarThickness=4
local status=box("TextLabel",body,10,370,520,32,"","111111")
status.TextXAlignment=Enum.TextXAlignment.Left
local alive,on,dirty=true,false,true
local mode="all"
local tabs={}
local function selectTab(key)
 if not tabs[key] then return end
 mode=key
 for k,b in pairs(tabs) do b.BackgroundColor3=Color3.fromHex(k==mode and "B65353" or "242424") end
 list.CanvasPosition=Vector2.zero
 dirty=true
end
for i,t in ipairs({{"all","Все звуки"},{"music","Музыка"},{"playing","Сейчас играет"}}) do
 local key=t[1]
 local b=box("TextButton",body,10+(i-1)*175,50,170,32,t[2])
 tabs[key]=b
 b.Activated:Connect(function() selectTab(key) end)
end
selectTab("all")
local data,order,queue,head={}, {}, {},1
local links,watched={},{}
local notice,untilTime="",0
local function say(s)
 notice,untilTime=s,os.clock()+4
end
local function connect(signal,fn)
 table.insert(links,signal:Connect(fn))
end
local origin,mouse
drag.InputBegan:Connect(function(i)
 if i.UserInputType==Enum.UserInputType.MouseButton1 then origin,mouse=panel.AbsolutePosition,i.Position end
end)
connect(input.InputEnded,function(i)
 if i.UserInputType==Enum.UserInputType.MouseButton1 then origin=nil end
end)
connect(input.InputChanged,function(i)
 if origin and i.UserInputType==Enum.UserInputType.MouseMovement then
  local p=origin+Vector2.new(i.Position.X-mouse.X,i.Position.Y-mouse.Y)
  local size=panel.AbsoluteSize
  local m=gui.AbsoluteSize-size
  panel.Position=UDim2.fromOffset(math.clamp(p.X,0,math.max(0,m.X))+size.X/2,math.clamp(p.Y,0,math.max(0,m.Y))+size.Y/2)
 end
end)
mini.Activated:Connect(function()
 body.Visible=not body.Visible
 panel.Size=UDim2.fromOffset(540,body.Visible and 442 or 36)
 task.defer(clampPanel)
 mini.Text=body.Visible and "—" or "+"
 dirty=true
end)
local function record(o,raw)
 if raw=="" then return end
 local id=identify(raw)
 local r=data[id]
 if not r then
  r={id=id,count=0,kind="unknown",active=0}
  data[id]=r
  table.insert(order,r)
  if tonumber(id) then table.insert(queue,r) end
 end
 r.count+=1
 r.source=o.Name
 local soundGroup=o:IsA("Sound") and o.SoundGroup
 r.group=soundGroup and soundGroup.Name or (o.Parent and o.Parent.Name or "")
 r.path=o:GetFullName()
 r.last=os.time()
 local kind=musicKind(classify(r.source,r.name or "",r.group),r.group,o.TimeLength,o:IsA("Sound") and o.Looped or (o:IsA("AudioPlayer") and o.Looping))
 if kind~="unknown" then r.kind=kind end
 dirty=true
end
task.spawn(function()
 while alive do
  local r=queue[head]
  if r then
   head+=1
   local ok,info=pcall(function() return market:GetProductInfoAsync(tonumber(r.id),Enum.InfoType.Asset) end)
   if ok and info and info.Name and not table.find({"audio","sound","audioplayer",r.id},info.Name:lower()) then
    r.name=info.Name
    if r.kind=="unknown" or r.kind=="music?" then
     local kind=classify(r.name)
     if kind~="unknown" then r.kind=kind end
    end
    dirty=true
   end
  end
  task.wait(.45)
 end
end)
local function unwatch(o)
 local w=watched[o]
 if w then
  watched[o]=nil
  for _,c in ipairs(w) do c:Disconnect() end
  if w.row then w.row.active-=1 dirty=true end
 end
end
local function watch(o)
 local class=o.ClassName
 if class~="Sound" and class~="AudioPlayer" or watched[o] or not on then return end
 local prop=class=="Sound" and "SoundId" or "Asset"
 local w={}
 watched[o]=w
 local function check()
  if watched[o]~=w then return end
  local raw=o.IsPlaying and o[prop] or ""
  if raw==w.raw then
   if w.row and w.row.kind=="unknown" then
    local kind=musicKind("unknown",w.row.group,o.TimeLength,class=="Sound" and o.Looped or (class=="AudioPlayer" and o.Looping))
    if kind~="unknown" then w.row.kind=kind dirty=true end
   end
   return
  end
  w.raw=raw
  if w.row then w.row.active-=1 w.row=nil dirty=true end
  if raw~="" then
   record(o,raw)
   w.row=data[identify(raw)]
   w.row.active=(w.row.active or 0)+1
  end
 end
 w[1]=o:GetPropertyChangedSignal("IsPlaying"):Connect(check)
 w[2]=o:GetPropertyChangedSignal(prop):Connect(check)
 w.check=check
 check()
end
local generation=0
local add,remove
local function toggle(value)
 generation+=1
 local token=generation
 on=value
 start.Text=on and "Стоп" or "Запись"
 start.BackgroundColor3=Color3.fromHex(on and "769B78" or "B65353")
 if add then add:Disconnect() remove:Disconnect() add=nil end
 for o in pairs(watched) do unwatch(o) end
 if not on then return end
 add=game.DescendantAdded:Connect(watch)
 remove=game.DescendantRemoving:Connect(unwatch)
 task.spawn(function()
  for i,o in ipairs(game:GetDescendants()) do
   if i%5000==0 then task.wait() end
   if generation~=token then return end
   if (o.ClassName=="Sound" or o.ClassName=="AudioPlayer") and o:IsDescendantOf(game) then pcall(watch,o) end
  end
 end)
end
start.Activated:Connect(function() toggle(not on) end)
clear.Activated:Connect(function()
 local was=on
 toggle(false)
 data,order,queue,head={},{},{},1
 dirty=true
 if was then toggle(true) end
end)
local function save()
 local name="SoundRadar_"..game.PlaceId.."_"..os.time().."_"..http:GenerateGUID(false):sub(1,6)..".json"
 local json=http:JSONEncode({place=tostring(game.PlaceId),sounds=order})
 if writefile then writefile(name,json) say(name)
 elseif setclipboard then setclipboard(json) say("JSON скопирован")
 else error("Нет доступа к файлам") end
 return name
end
export.Activated:Connect(function() if not pcall(save) then say("Ошибка экспорта JSON") end end)
local filtered={}
local rows={}
for i=1,11 do
 local row=box("TextButton",list,0,0,514,27,"")
 row.TextXAlignment=Enum.TextXAlignment.Left
 row.Activated:Connect(function()
  if row.Visible and setclipboard then setclipboard(row.Name) say("Скопирован ID "..row.Name) end
 end)
 rows[i]=row
end
local function render()
 local first=math.floor(list.CanvasPosition.Y/28)
 for i,row in ipairs(rows) do
  local r=filtered[first+i]
  row.Visible=r~=nil
  if r then
   row.Position=UDim2.fromOffset(0,(first+i-1)*28)
   row.Name=r.id
   row.Text="  "..((r.active or 0)>0 and "[PLAY] " or "")..r.id..(r.kind~="unknown" and " - "..r.kind or "")..(r.name and "   /   "..r.name or "")..(r.count>1 and "   ×"..r.count or "")
   row.TextColor3=Color3.fromHex(r.active>0 and "96C699" or "E4E4E4")
  end
 end
end
list:GetPropertyChangedSignal("CanvasPosition"):Connect(render)
search:GetPropertyChangedSignal("Text"):Connect(function() dirty=true list.CanvasPosition=Vector2.zero end)
task.spawn(function()
 local nextCheck=0
 while alive do
  if on and os.clock()>=nextCheck then
   nextCheck=os.clock()+1
   for _,w in pairs(watched) do if w.check then pcall(w.check) end end
  end
  if dirty and body.Visible then
   dirty=false
   filterRecords(order,mode,search.Text,filtered)
   local music,playing=0,0
   for _,r in ipairs(order) do
    if isMusic(r) then music+=1 end
    if (r.active or 0)>0 then playing+=1 end
   end
   tabs.all.Text="Все звуки ("..#order..")"
   tabs.music.Text="Музыка ("..music..")"
   tabs.playing.Text="Сейчас играет ("..playing..")"
   list.CanvasSize=UDim2.fromOffset(0,28*#filtered)
   list.CanvasPosition=Vector2.new(0,math.clamp(list.CanvasPosition.Y,0,math.max(0,28*#filtered-list.AbsoluteWindowSize.Y)))
   render()
  end
  status.Text=os.clock()<untilTime and notice or (not on and "Запись выключена • Нажмите Запись для отслеживания" or "ID "..#filtered.." / "..#order.." • [PLAY] — играет • music? — предположительно музыка")
  task.wait(.2)
 end
end)
local function close()
 if not alive then return end
 alive=false
 toggle(false)
 for _,c in ipairs(links) do c:Disconnect() end
 env.SoundRadarV1=nil
 gui:Destroy()
end
quit.Activated:Connect(close)
gui.Destroying:Connect(close)
local api={close=close,toggle=toggle,save=save,records=function() return data end,selectTab=selectTab,tab=function() return mode end,isRecording=function() return on end}
env.SoundRadarV1=api
return api
