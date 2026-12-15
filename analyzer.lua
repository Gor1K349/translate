-- Local UI diagnostics. No network calls. Save before closing.
local env = getgenv()
if env.TranslateMonitor then env.TranslateMonitor.stop() end
local player = game:GetService("Players").LocalPlayer
local gui = player:WaitForChild("PlayerGui")
local http = game:GetService("HttpService")
local started = os.clock()
local function elapsed() return math.floor((os.clock()-started)*1000)/1000 end
local panel = Instance.new("ScreenGui")
panel.Name = "TranslationDiagnostics"
panel.ResetOnSpawn = false
panel.AutoLocalize = false
panel.DisplayOrder = 1001
local function button(x,width,title)
    local b = Instance.new("TextButton")
    b.Position = UDim2.new(1,x,0,66)
    b.Size = UDim2.fromOffset(width,38)
    b.BackgroundColor3 = Color3.fromRGB(21,30,46)
    b.TextColor3 = Color3.fromRGB(167,224,255)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.Text = title
    Instance.new("UICorner",b)
    b.Parent = panel
    return b
end
local save = button(-270,210,"Сохранить отчёт")
local close = button(-54,40,"×")
local api = {gui=panel}
env.TranslateMonitor = api
local rows,live,links = {},{},{}
local stats = {started=0,success=0,failure=0,statuses={}}
local skipped,errors,trimmed = 0,0,0
local active = true
local function clip(s)
    if not utf8.len(s) then return "[invalid UTF-8]" end
    if #s <= 4096 then return s end
    trimmed = trimmed+1
    return s:sub(1,utf8.offset(s,0,4097)-1)
end
local function read(o,k)
    local ok,v = pcall(function() return o[k] end)
    if ok then return v end
end
local function describe(o,r)
    r.path = clip(o:GetFullName())
    r.hidden = false
    local node = o
    while node do
        if (node:IsA("GuiObject") and not node.Visible)
            or (node:IsA("LayerCollector") and not node.Enabled)
            or (node:IsA("ProximityPrompt") and not node.Enabled) then r.hidden=true end
        if node:IsA("BillboardGui") or node:IsA("SurfaceGui") then r.container=node.ClassName end
        node=node.Parent
    end
    r.AutoLocalize=read(o,"AutoLocalize")
    if r.property=="Text" then
        r.RichText=read(o,"RichText")
        local content=read(o,"ContentText")
        if content then r.ContentText=clip(content) end
    end
end
local function snapshot(o,r)
    local value=clip(o[r.property])
    if r.value~=value then
        if r.value then r.changes=r.changes+1 end
        r.value=value
        r.lastChange=elapsed()
        if #r.samples<8 then table.insert(r.samples,value) end
    end
    describe(o,r)
end
function api.record(kind,o,key,source,result)
    if kind=="status" then
        local code=tostring(o)
        stats.statuses[code]=(stats.statuses[code] or 0)+1
    elseif stats[kind]~=nil then stats[kind]=stats[kind]+1
    else
        local r=live[o] and live[o].fields[key]
        if not r then return end
        r[kind]=r[kind]+1
        if kind=="applied" then r.source=clip(source) r.translation=clip(result) end
    end
end
local function remove(o)
    local entry=live[o]
    if not entry then return end
    live[o]=nil
    for _,c in ipairs(entry.links) do c:Disconnect() end
    for _,r in pairs(entry.fields) do r.removedAt=elapsed() end
end
local function add(o,dynamic)
    if not active or live[o] then return end
    local keys
    if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("Hint") or o:IsA("Message") then keys={"Text"}
    elseif o:IsA("TextBox") then keys={"PlaceholderText"}
    elseif o:IsA("ProximityPrompt") then keys={"ActionText","ObjectText"}
    elseif o:IsA("Tool") then keys={"ToolTip"}
    else return end
    if o:IsDescendantOf(panel) then return end
    local parent=o
    while parent do
        if parent.Name=="TranslateRU" or parent.Name:lower():find("chat",1,true) then return end
        parent=parent.Parent
    end
    if #rows+#keys>6000 then skipped=skipped+1 return end
    local entry={links={},fields={}}
    live[o]=entry
    for _,key in ipairs(keys) do
        local r={id=#rows+1,class=o.ClassName,property=key,dynamic=dynamic,firstSeen=elapsed(),
            changes=0,applied=0,overwritten=0,cancelled=0,samples={}}
        table.insert(rows,r)
        entry.fields[key]=r
        snapshot(o,r)
        table.insert(entry.links,o:GetPropertyChangedSignal(key):Connect(function()
            if live[o]==entry and not pcall(snapshot,o,r) then errors=errors+1 end
        end))
    end
end
local function inspect(o,dynamic)
    if not pcall(add,o,dynamic) then errors=errors+1 end
end
local function attach(root,dynamic)
    table.insert(links,root.DescendantAdded:Connect(function(o) inspect(o,true) end))
    table.insert(links,root.DescendantRemoving:Connect(remove))
    for _,o in ipairs(root:GetDescendants()) do inspect(o,dynamic) end
end
local function dump()
    local candidates={}
    for o,entry in pairs(live) do
        for _,r in pairs(entry.fields) do
            if not pcall(snapshot,o,r) then errors=errors+1 end
        end
    end
    local now=elapsed()
    for _,r in ipairs(rows) do
        r.changesPerSecond=r.changes/math.max(0.001,(r.removedAt or now)-r.firstSeen)
        local text=r.ContentText or r.value or ""
        if r.RichText then text=text:gsub("<[^>]+>","") end
        if text:find("[A-Za-z]") then table.insert(candidates,{id=r.id,text=text}) end
    end
    return http:JSONEncode({schema=1,placeId=game.PlaceId,placeVersion=game.PlaceVersion,
        seconds=now,fields=rows,possibleUntranslated=candidates,http=stats,
        translatorInstrumented=env.TranslateRU~=nil and env.TranslateRU.diagnosticsVersion==1,
        skipped=skipped,readErrors=errors,truncations=trimmed})
end
local function export()
    local json=dump()
    if type(writefile)=="function" then
        local name="TranslationDump.json"
        if type(isfile)~="function" or isfile(name) then
            name="TranslationDump_"..http:GenerateGUID(false)..".json"
        end
        if pcall(writefile,name,json) then
            if type(readfile)=="function" then assert(readfile(name)==json) end
            print("[TranslationDump] "..name)
            return "Сохранено • "..#rows
        end
    end
    assert(type(setclipboard)=="function")
    setclipboard(json)
    return "JSON в буфере обмена"
end
function api.stop()
    if not active then return end
    active=false
    for _,c in ipairs(links) do c:Disconnect() end
    for o in pairs(live) do remove(o) end
    env.TranslateMonitor=nil
    panel:Destroy()
end
api.dump=dump
local saving=false
save.Activated:Connect(function()
    if saving then return end
    saving=true
    local ok,label=pcall(export)
    saving=false
    save.Text=ok and label or "Ошибка сохранения"
end)
close.Activated:Connect(api.stop)
attach(gui,false)
attach(workspace,false)
local pack=player:FindFirstChildOfClass("Backpack")
if pack then attach(pack,false) end
table.insert(links,player.ChildAdded:Connect(function(o)
    if active and o:IsA("Backpack") then attach(o,true) end
end))
panel.Parent=gui
return api
