-- Calamity Obsidian 1.1.0 / generated from src/*.luau
local modules, cache = {}, {}
local function import(name) if cache[name] ~= nil then return cache[name] end; assert(modules[name], name); local value=modules[name](); cache[name]=value; return value end
modules['State'] = function()
local State = {}
State.defaults = {
    enabled=true, distance=1500, style='Corners', color='#B65353', thickness=2,
    textColor='#E4E4E4', syncColor=true, font='Code', fontSize=14,
    players=true, npc=false, items=false, quest=false, hostile=false, curses=false, zones=false,
    fill=0.65, names=true, distances=true, fovEnabled=false, fov=80,
    fog='Game', fogStart=0, fogEnd=1000, translate=false, online=false,
    hotkey='RightShift', tab='ESP', width=800, height=560, x=100, y=80,
    profile='default', bindings={}, bindingCategory='items', bindingPath='', bindingName='', objectSearch='',
    targetSearch='', onlySelected=false, selectedTargets={},
}
function State.new()
    local env=(getgenv and getgenv()) or _G
    local s={values=table.clone(State.defaults),listeners={},storage='session',error=nil}
    s.values.bindings={}
    s.values.selectedTargets={}
    function s:get(k) return self.values[k] end
    function s:set(k,v)
        assert(State.defaults[k]~=nil,'Unknown setting: '..tostring(k))
        local default=State.defaults[k]
        assert(typeof(v)==typeof(default),'Invalid setting type: '..k)
        if typeof(v)=='number' then assert(v==v and math.abs(v)<1e8,'Invalid number') end
        local options={style={'Box','Corners','Highlight'},font={'Code','Gotham','Arial','SourceSansBold'},fog={'Game','Off','Custom'},bindingCategory={'items','quest','npc','hostile','curses','zones'},tab={'ESP','Мир','Перевод','Объекты','Настройки'}}
        if options[k] then assert(table.find(options[k],v),'Invalid option: '..k) end
        if k=='hotkey' then assert(pcall(function() return Enum.KeyCode[v] end),'Invalid hotkey') end
        if k=='color' or k=='textColor' then assert(v:match('^#%x%x%x%x%x%x$'),'Expected #RRGGBB') end
        if k=='selectedTargets' then for key,selected in pairs(v) do assert(type(key)=='string' and type(selected)=='boolean','Invalid selected target') end end
        self.values[k]=v
        for _,f in ipairs(self.listeners) do f(k,v) end
    end
    function s:subscribe(f) table.insert(self.listeners,f) end
    local http=game:GetService('HttpService')
    local path='CalamityObsidian/settings.json'
    function s:save()
        env.CalamityObsidianSession=table.clone(self.values)
        if type(writefile)~='function' or type(makefolder)~='function' then self.storage='session'; return false,'Только текущая сессия: файловый API недоступен' end
        local ok,e=pcall(function()
            if not (type(isfolder)=='function' and isfolder('CalamityObsidian')) then makefolder('CalamityObsidian') end
            writefile(path,http:JSONEncode(self.values))
        end)
        self.storage=ok and 'disk' or 'session'; self.error=not ok and tostring(e) or nil
        return ok,ok and 'Профиль сохранён' or tostring(e)
    end
    function s:load()
        if type(readfile)~='function' then return false end
        local ok,data=pcall(function() return http:JSONDecode(readfile(path)) end)
        if not ok or type(data)~='table' then return false end
        for k,v in pairs(data) do
            if State.defaults[k]~=nil then pcall(function() self:set(k,v) end) end
        end
        self.storage='disk'; return true
    end
    if type(env.CalamityObsidianSession)=='table' then
        for k,v in pairs(env.CalamityObsidianSession) do if State.defaults[k]~=nil then pcall(function() s:set(k,v) end) end end
    end
    s:load()
    return s
end
return State

end
modules['UI'] = function()
local UI={}
UI.colors={bg=Color3.fromHex('111111'),secondary=Color3.fromHex('191919'),surface=Color3.fromHex('222222'),elevated=Color3.fromHex('282828'),border=Color3.fromHex('353535'),text=Color3.fromHex('E4E4E4'),muted=Color3.fromHex('929292'),accent=Color3.fromHex('B65353'),hover=Color3.fromHex('C26363')}
function UI.new(parent,state,context)
    local c=UI.colors; local self={refreshers={},controls={},byKey={},colors=UI.colors}
    function self:make(class,props,p)
        local o=Instance.new(class)
        for k,v in pairs(props) do o[k]=v end
        o.Parent=p or parent; return o
    end
    function self:stroke(o,color) return self:make('UIStroke',{Color=color or c.border,Thickness=1},o) end
    function self:label(p,t,size)
        return self:make('TextLabel',{BackgroundTransparency=1,Text=t,TextColor3=c.text,TextSize=size or 13,Font=Enum.Font.SourceSans,TextXAlignment=Enum.TextXAlignment.Left,Size=UDim2.new(1,0,0,24),AutoLocalize=false},p)
    end
    function self:tip(o,t)
        context:connect(o.MouseEnter,function() context.tooltip.Text=t; context.tooltip.Visible=true end)
        context:connect(o.MouseLeave,function() context.tooltip.Visible=false end)
    end
    function self:button(p,t,fn)
        local b=self:make('TextButton',{Text=t,Font=Enum.Font.SourceSans,TextSize=14,TextColor3=c.text,BackgroundColor3=c.surface,AutoButtonColor=false,Size=UDim2.new(1,0,0,30),BorderSizePixel=0,AutoLocalize=false},p)
        self:stroke(b)
        context:connect(b.MouseEnter,function() if b.Active then b.BackgroundColor3=c.elevated end end)
        context:connect(b.MouseLeave,function() b.BackgroundColor3=c.surface end)
        context:connect(b.SelectionGained,function() b.BackgroundColor3=c.elevated end)
        context:connect(b.SelectionLost,function() b.BackgroundColor3=c.surface end)
        context:connect(b.Activated,function() if b.Active then fn() end end)
        return b
    end
    function self:section(p,title)
        local box=self:make('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,-12,0,0),AutomaticSize=Enum.AutomaticSize.Y},p)
        self:make('UIListLayout',{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},box)
        local h=self:label(box,title,15); h.TextColor3=c.muted
        return box
    end
    function self:row(p,title)
        local r=self:make('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,0,0,34)},p)
        local l=self:label(r,title); l.Size=UDim2.new(0.52,-6,1,0)
        local right=self:make('Frame',{BackgroundTransparency=1,Position=UDim2.fromScale(0.52,0),Size=UDim2.fromScale(0.48,1)},r)
        return r,right
    end
    function self:bind(key,update)
        self.controls[key]=update; table.insert(self.refreshers,update)
        self.byKey[key]=self.byKey[key] or {}; table.insert(self.byKey[key],update); update()
    end
    function self:toggle(p,title,key,checkbox)
        local r,right=self:row(p,title)
        local b=self:button(right,'',function() state:set(key,not state:get(key)) end)
        b.Size=UDim2.fromOffset(checkbox and 28 or 80,26); b.Position=UDim2.new(1,-b.Size.X.Offset,0,4)
        self:bind(key,function() b.Text=state:get(key) and (checkbox and '✓' or 'ВКЛ') or (checkbox and '' or 'ВЫКЛ'); b.BackgroundColor3=state:get(key) and c.accent or c.surface end)
        self:tip(r,title); return b
    end
    function self:input(p,title,key,validator,live)
        local _,right=self:row(p,title)
        local b=self:make('TextBox',{Size=UDim2.new(1,0,0,28),Position=UDim2.fromOffset(0,3),BackgroundColor3=c.surface,BorderSizePixel=0,TextColor3=c.text,TextSize=14,Font=Enum.Font.Code,ClearTextOnFocus=false,Text='',AutoLocalize=false},right)
        local stroke=self:stroke(b)
        self:bind(key,function() if not b:IsFocused() then b.Text=tostring(state:get(key)) end end)
        context:connect(b.Focused,function() stroke.Color=c.accent end)
        if live then context:connect(b:GetPropertyChangedSignal('Text'),function() if b:IsFocused() then state:set(key,b.Text) end end) end
        context:connect(b.FocusLost,function()
            local value=b.Text
            if validator then value=validator(b.Text) end
            local ok=value~=nil and pcall(function() state:set(key,value) end)
            stroke.Color=ok and c.border or Color3.fromHex('C45A5A')
            b.Text=tostring(state:get(key))
        end)
        return b
    end
    function self:slider(p,title,key,min,max,step)
        local r,right=self:row(p,title)
        local track=self:make('TextButton',{Text='',AutoButtonColor=false,BorderSizePixel=0,BackgroundColor3=c.border,Position=UDim2.new(0,0,0.5,-3),Size=UDim2.new(1,-58,0,6)},right)
        local fill=self:make('Frame',{BorderSizePixel=0,BackgroundColor3=c.accent,Size=UDim2.fromScale(0,1)},track)
        local number=self:make('TextBox',{Text='',Font=Enum.Font.Code,TextSize=13,TextColor3=c.text,BackgroundColor3=c.surface,ClearTextOnFocus=false,Size=UDim2.fromOffset(50,26),Position=UDim2.new(1,-50,0,4)},right)
        local function assign(v) state:set(key,math.clamp(math.floor(v/step+0.5)*step,min,max)) end
        local function drag(input)
            local x=input.Position.X
            if track.AbsoluteSize.X>0 then assign(min+(max-min)*math.clamp((x-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)) end
        end
        context:connect(track.InputBegan,function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then context.slider={input=i,move=drag}; drag(i) end end)
        context:connect(number.FocusLost,function() local v=tonumber(number.Text); if v then assign(v) end; number.Text=tostring(state:get(key)) end)
        self:bind(key,function() local v=math.clamp(tonumber(state:get(key)) or min,min,max); fill.Size=UDim2.fromScale((v-min)/(max-min),1); if not number:IsFocused() then number.Text=tostring(v) end end)
        self:tip(r,title..' · ввод числа справа')
    end
    function self:dropdown(p,title,key,options)
        local _,right=self:row(p,title)
        local b
        b=self:button(right,'',function()
            if context.popup then context.popup:Destroy(); context.popup=nil; return end
            local menu=self:make('ScrollingFrame',{BackgroundColor3=c.secondary,BorderSizePixel=0,Size=UDim2.fromOffset(210,math.min(#options*30+8,240)),CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ZIndex=50},context.gui)
            menu.Position=UDim2.fromOffset(math.clamp(b.AbsolutePosition.X,0,context.viewport().X-210),math.clamp(b.AbsolutePosition.Y+28,0,context.viewport().Y-menu.Size.Y.Offset))
            self:stroke(menu); self:make('UIListLayout',{Padding=UDim.new(0,2)},menu); context.popup=menu
            for _,v in ipairs(options) do
                local item=self:button(menu,v,function() state:set(key,v); menu:Destroy(); context.popup=nil end); item.ZIndex=51
            end
        end)
        b.Size=UDim2.new(1,0,0,28); b.Position=UDim2.fromOffset(0,3)
        self:bind(key,function() b.Text=tostring(state:get(key))..'  ▾' end)
        return b
    end
    function self:hotkey(p,title,key)
        local _,right=self:row(p,title)
        local b
        b=self:button(right,'',function() context.captureKey=key; context.captureButton=b; b.Text='Нажми клавишу…' end)
        self:bind(key,function() b.Text=state:get(key) end)
        return b
    end
    function self:disabled(o,why)
        o.Active=false; o.TextColor3=c.muted; self:tip(o,why)
    end
    state:subscribe(function(key) for _,f in ipairs(self.byKey[key] or {}) do f() end end)
    return self
end
return UI

end
modules['Cursor'] = function()
-- GUI-owned cursor remains visible even when the game's camera hides its pointer.
local Cursor={}
function Cursor.new(ctx)
    local input=game:GetService('UserInputService')
    local run=game:GetService('RunService')
    local ui=ctx.ui
    local cursor=ui:make('Frame',{Name='InterfaceCursor',BackgroundTransparency=1,Size=UDim2.fromOffset(20,24),Visible=false,ZIndex=200,Active=false},ctx.gui)
    -- Pixel arrow: white interior, black silhouette, no external asset dependency.
    for y=0,13 do
        local width=math.floor(y*0.65)+2
        ui:make('Frame',{Position=UDim2.fromOffset(0,y),Size=UDim2.fromOffset(width,1),BackgroundColor3=Color3.new(),BorderSizePixel=0,ZIndex=200,Active=false},cursor)
        if y>1 and y<12 then ui:make('Frame',{Position=UDim2.fromOffset(1,y),Size=UDim2.fromOffset(math.max(1,width-2),1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=201,Active=false},cursor) end
    end
    local stem=ui:make('Frame',{Position=UDim2.fromOffset(5,10),Size=UDim2.fromOffset(4,10),Rotation=-25,BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=202,Active=false},cursor)
    ui:stroke(stem,Color3.new())
    local self={hovering=false,focused=true,frame=cursor}
    local saved={}
    local function manage(property,value)
        local current=input[property]; local record=saved[property]
        if not record then record={original=current}; saved[property]=record
        elseif current~=record.last then record.original=current end
        if current~=value then input[property]=value end; record.last=value
    end
    local function release()
        for property,record in pairs(saved) do
            if input[property]==record.last then input[property]=record.original end
        end
        table.clear(saved); cursor.Visible=false; self.hovering=false
    end
    local function inside(o,p)
        if not o or not o.Parent or not o.Visible then return false end
        local pos,size=o.AbsolutePosition,o.AbsoluteSize
        return p.X>=pos.X and p.Y>=pos.Y and p.X<pos.X+size.X and p.Y<pos.Y+size.Y
    end
    function self:update(point)
        local hover=self.focused and ctx.gui.Enabled and ctx.window.Visible and (inside(ctx.window,point) or inside(ctx.popup,point))
        if not hover then release(); return end
        manage('MouseIconEnabled',false)
        manage('MouseBehavior',Enum.MouseBehavior.Default)
        self.hovering=true; cursor.Visible=true; cursor.Position=UDim2.fromOffset(point.X,point.Y)
    end
    ctx:connect(input.WindowFocusReleased,function() self.focused=false; release() end)
    ctx:connect(input.WindowFocused,function() self.focused=true end)
    local binding='CalamityCursor_'..game:GetService('HttpService'):GenerateGUID(false)
    run:BindToRenderStep(binding,Enum.RenderPriority.Last.Value+1,function() self:update(input:GetMouseLocation()) end)
    function self:stop() run:UnbindFromRenderStep(binding); release() end
    return self
end
return Cursor

end
modules['Window'] = function()
local UI=import('UI')
local Cursor=import('Cursor')
local Window={}
function Window.new(state)
    local input=game:GetService('UserInputService')
    local ctx={connections={},alive=true,slider=nil,popup=nil}
    function ctx:connect(signal,fn) local c=signal:Connect(fn); table.insert(self.connections,c); return c end
    function ctx.viewport() local c=workspace.CurrentCamera; local v=c and c.ViewportSize or Vector2.new(1280,720); return Vector2.new(math.max(1,v.X),math.max(1,v.Y)) end
    local gui=Instance.new('ScreenGui'); gui.Name='CalamityObsidian'; gui.ResetOnSpawn=false; gui.DisplayOrder=3000; gui.IgnoreGuiInset=true; gui.AutoLocalize=false
    ctx.gui=gui; local ui=UI.new(gui,state,ctx); ctx.ui=ui
    local c=UI.colors
    local win=ui:make('Frame',{BackgroundColor3=c.bg,BorderSizePixel=0,ClipsDescendants=true},gui); ui:stroke(win)
    ctx.window=win
    local scale=ui:make('UIScale',{Scale=1},win)
    local bar=ui:make('Frame',{Size=UDim2.new(1,0,0,38),BackgroundColor3=c.secondary,BorderSizePixel=0},win)
    local title=ui:label(bar,'   CALAMITY / OBSIDIAN     1.1',15); title.Size=UDim2.new(1,-90,1,0)
    local drag=ui:make('TextButton',{Text='',BackgroundTransparency=1,Size=UDim2.new(1,-90,1,0)},bar)
    local hide=ui:button(bar,'—',function() win.Visible=false; if ctx.tooltip then ctx.tooltip.Visible=false end; if ctx.popup then ctx.popup:Destroy(); ctx.popup=nil end end); hide.Position=UDim2.new(1,-78,0,5); hide.Size=UDim2.fromOffset(32,28)
    local close=ui:button(bar,'×',function() if ctx.onClose then ctx.onClose() end end); close.Position=UDim2.new(1,-40,0,5); close.Size=UDim2.fromOffset(32,28)
    local sidebar=ui:make('ScrollingFrame',{Position=UDim2.fromOffset(0,38),Size=UDim2.new(0,190,1,-66),BackgroundColor3=c.secondary,BorderSizePixel=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=2},win)
    ui:make('UIListLayout',{Padding=UDim.new(0,4)},sidebar)
    ui:make('UIPadding',{PaddingTop=UDim.new(0,12),PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10)},sidebar)
    local content=ui:make('Frame',{Position=UDim2.fromOffset(204,48),Size=UDim2.new(1,-216,1,-88),BackgroundTransparency=1},win)
    local foot=ui:make('Frame',{Position=UDim2.new(0,0,1,-28),Size=UDim2.new(1,0,0,28),BackgroundColor3=c.secondary,BorderSizePixel=0},win)
    ctx.status=ui:label(foot,'   Загрузка…',12); ctx.status.Size=UDim2.new(1,-32,1,0)
    ctx.indicator=ui:make('Frame',{Size=UDim2.fromOffset(7,7),Position=UDim2.new(1,-38,0,10),BackgroundColor3=Color3.fromHex('C49A58'),BorderSizePixel=0},foot)
    ctx.tooltip=ui:make('TextLabel',{BackgroundColor3=c.elevated,TextColor3=c.text,TextSize=12,Font=Enum.Font.SourceSans,TextWrapped=true,Size=UDim2.fromOffset(300,44),Visible=false,ZIndex=100},gui); ui:stroke(ctx.tooltip)
    local pages,nav={},{}
    function ctx:tab(name)
        local page=ui:make('ScrollingFrame',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,Visible=false,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3},content)
        ui:make('UIListLayout',{Padding=UDim.new(0,14),SortOrder=Enum.SortOrder.LayoutOrder},page)
        ui:make('UIPadding',{PaddingBottom=UDim.new(0,16),PaddingRight=UDim.new(0,8)},page)
        pages[name]=page
        nav[name]=ui:button(sidebar,name,function() state:set('tab',name) end)
        return page
    end
    function ctx:select()
        for name,page in pairs(pages) do page.Visible=name==state:get('tab'); nav[name].BackgroundColor3=page.Visible and c.accent or c.surface end
    end
    function ctx:layout()
        local view=ctx.viewport(); local factor=math.min(1,view.X/660,view.Y/440)
        scale.Scale=factor
        local maxW,maxH=view.X/factor-16,view.Y/factor-16
        local w=math.clamp(state:get('width'),math.min(660,maxW),maxW)
        local h=math.clamp(state:get('height'),math.min(440,maxH),maxH)
        local x=math.clamp(state:get('x'),0,math.max(0,view.X-w*factor))
        local y=math.clamp(state:get('y'),0,math.max(0,view.Y-h*factor))
        win.Size=UDim2.fromOffset(w,h); win.Position=UDim2.fromOffset(x,y)
        if ctx.popup then ctx.popup:Destroy(); ctx.popup=nil end
    end
    local gesture=nil
    local function begin(mode,i)
        if i.UserInputType~=Enum.UserInputType.MouseButton1 and i.UserInputType~=Enum.UserInputType.Touch then return end
        gesture={mode=mode,input=i,start=Vector2.new(i.Position.X,i.Position.Y),pos=Vector2.new(win.Position.X.Offset,win.Position.Y.Offset),size=Vector2.new(win.Size.X.Offset,win.Size.Y.Offset)}
    end
    ctx.beginGesture=begin
    ctx:connect(drag.InputBegan,function(i) begin('drag',i) end)
    local resize=ui:button(win,'◩',function() end); resize.Size=UDim2.fromOffset(24,24); resize.Position=UDim2.new(1,-24,1,-24); resize.ZIndex=5
    ui:tip(resize,'ЛКМ: изменить размер')
    ctx:connect(resize.InputBegan,function(i) begin('resize',i) end)
    ctx.onPointerChanged=function(i)
        if i.UserInputType~=Enum.UserInputType.MouseMovement and i.UserInputType~=Enum.UserInputType.Touch then return end
        if ctx.slider and (ctx.slider.input.UserInputType~=Enum.UserInputType.Touch or i==ctx.slider.input) then ctx.slider.move(i) end
        if gesture and (gesture.input.UserInputType~=Enum.UserInputType.Touch or i==gesture.input) then
            local delta=Vector2.new(i.Position.X,i.Position.Y)-gesture.start
            if gesture.mode=='drag' then
                state:set('x',gesture.pos.X+delta.X); state:set('y',gesture.pos.Y+delta.Y)
            else
                local view=ctx.viewport(); state:set('width',math.clamp(gesture.size.X+delta.X/scale.Scale,660,math.max(660,view.X/scale.Scale-16)))
                state:set('height',math.clamp(gesture.size.Y+delta.Y/scale.Scale,440,math.max(440,view.Y/scale.Scale-16)))
            end
            ctx:layout()
        end
        ctx.tooltip.Position=UDim2.fromOffset(math.clamp(i.Position.X+15,0,math.max(0,ctx.viewport().X-300)),math.clamp(i.Position.Y+20,0,math.max(0,ctx.viewport().Y-44)))
    end
    ctx:connect(input.InputChanged,ctx.onPointerChanged)
    ctx.onPointerEnded=function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            if gesture then state:set('x',win.Position.X.Offset); state:set('y',win.Position.Y.Offset); state:set('width',win.Size.X.Offset); state:set('height',win.Size.Y.Offset); state:save() end
            gesture=nil; ctx.slider=nil
        end
    end
    ctx:connect(input.InputEnded,ctx.onPointerEnded)
    local held={}
    ctx.onKeyBegan=function(i,processed)
        if i.UserInputType~=Enum.UserInputType.Keyboard then return end
        if held[i.KeyCode] then return end; held[i.KeyCode]=true
        if ctx.captureKey then
            if i.KeyCode~=Enum.KeyCode.Escape and i.KeyCode~=Enum.KeyCode.Unknown then state:set(ctx.captureKey,i.KeyCode.Name) end
            if ctx.captureButton then ctx.captureButton.Text=state:get(ctx.captureKey) end
            ctx.captureKey=nil; ctx.captureButton=nil; return
        end
        if not input:GetFocusedTextBox() and i.KeyCode.Name==state:get('hotkey') and (not processed or i.KeyCode==Enum.KeyCode.RightShift) then
            win.Visible=not win.Visible; ctx.tooltip.Visible=false
            if ctx.popup then ctx.popup:Destroy(); ctx.popup=nil end
        end
    end
    ctx.onKeyEnded=function(i) held[i.KeyCode]=nil end
    ctx:connect(input.InputBegan,ctx.onKeyBegan)
    ctx:connect(input.InputEnded,ctx.onKeyEnded)
    ctx:connect(input.WindowFocusReleased,function() held={}; gesture=nil; ctx.slider=nil end)
    local lastView=Vector2.zero
    ctx:connect(game:GetService('RunService').Heartbeat,function()
        local v=ctx.viewport(); if v~=lastView then lastView=v; ctx:layout() end
    end)
    state:subscribe(function(k) if k=='tab' then ctx:select() end end)
    function ctx:destroy()
        if self.cursor then self.cursor:stop() end
        self.alive=false; for _,con in ipairs(self.connections) do con:Disconnect() end
        gui:Destroy()
    end
    gui.Parent=game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
    ctx:layout(); ctx.cursor=Cursor.new(ctx); return ctx
end
return Window

end
modules['Target'] = function()
-- Measured in Calamity universe 10771959469, place 92364864530407 v1304.
-- Provenance: local/scan-summary.json. No script modules are required from the game.
local Target={universeId=10771959469,measuredVersion=1304}
Target.prompts=setmetatable({},{__mode='kv'})
Target.roots={
    {'Dropped','items'},{'HealthPacks','items'},{'PickupClient','items'},
    {'InventoryCurses','curses'},{'CursedOrbs','curses'},
    {'Map.Setup.CurseSpawns','zones'},
}
Target.tags={InventoryCurse='curses',CursedOrb='curses'}
function Target.resolve(path)
    local node=workspace
    for segment in path:gmatch('[^.]+') do node=node and node:FindFirstChild(segment) end
    return node
end
function Target.promptOwner(prompt)
    local node=prompt.Parent
    while node and node~=workspace do
        if node:IsA('Model') and node:FindFirstChildWhichIsA('Humanoid') then return node end
        node=node.Parent
    end
    node=prompt.Parent
    while node and node~=workspace do
        if node:IsA('BasePart') or node:IsA('Model') then return node end
        node=node.Parent
    end
end
function Target.name(o)
    for _,key in ipairs({'DisplayName','KaisenName','Name','CurseUserName'}) do
        local v=o:GetAttribute(key); if type(v)=='string' and v~='' then return v end
    end
    local h=o:FindFirstChildWhichIsA('Humanoid')
    if h and h.DisplayName~='' then return h.DisplayName end
    return o.Name
end
function Target.classify(o)
    if game.GameId~=Target.universeId then return nil end
    for _,spec in ipairs(Target.roots) do
        local root=Target.resolve(spec[1])
        if root and o:IsDescendantOf(root) then return spec[2],Target.name(o),'container:'..spec[1] end
    end
    local collection=game:GetService('CollectionService')
    for tag,category in pairs(Target.tags) do
        if collection:HasTag(o,tag) then return category,Target.name(o),'tag:'..tag end
    end
    local beast=o:GetAttribute('CurseBeast') or o:GetAttribute('Beast')
    if type(o:GetAttribute('CurseBeast'))=='string' or beast=='Serpent' or beast=='Centipede' then
        return 'curses',Target.name(o)..' ['..tostring(beast)..']','measured curse template attribute'
    end
    -- NPC rigs are checked before prompts, so living people with Loot prompts
    -- are never silently relabelled as items.
    local h=o:FindFirstChildWhichIsA('Humanoid')
    if h then
        if h.Health<=0 then return nil end
        local entities=Target.resolve('World.Entities')
        local setup=Target.resolve('Map.Setup')
        local story=Target.resolve('StoryPeople')
        if (entities and o:IsDescendantOf(entities)) or (setup and o:IsDescendantOf(setup)) or (story and o:IsDescendantOf(story)) then
            local aggro=o:GetAttribute('KaisenAggro')
            if type(aggro)=='number' and aggro>0 then return 'hostile',Target.name(o),'KaisenAggro > 0' end
            return 'npc',Target.name(o),'humanoid in measured NPC container'
        end
    end
    local p=Target.prompts[o]
    if p and p.Parent then
        if p.Enabled then
            local names={['Pick herbs']='Травы',['Pick mushrooms']='Грибы',['Cut bamboo']='Бамбук'}
            if names[p.ActionText] then return 'items',names[p.ActionText],'prompt:'..p.ActionText end
        end
    end
    return nil
end
return Target

end
modules['Selection'] = function()
local Selection={}
function Selection.fold(s)
    return (tostring(s):lower():gsub(utf8.charpattern,function(c)
        local code=utf8.codepoint(c)
        if code>=0x410 and code<=0x42F then return utf8.char(code+32) end
        if code==0x401 then return utf8.char(0x451) end
        return c
    end))
end
function Selection.new(state)
    local env=(getgenv and getgenv()) or _G
    env.CalamityTargetKeys=env.CalamityTargetKeys or setmetatable({},{__mode='k'})
    local keys=env.CalamityTargetKeys
    local http=game:GetService('HttpService')
    local self={}
    function self:key(o,player)
        if player then return 'player:'..tostring(player.UserId) end
        if not keys[o] then keys[o]='instance:'..http:GenerateGUID(false) end
        return keys[o]
    end
    function self:allows(target)
        return not state:get('onlySelected') or state:get('selectedTargets')[target.selectionKey]==true
    end
    function self:toggle(key)
        local chosen=table.clone(state:get('selectedTargets'))
        chosen[key]=not chosen[key] and true or nil
        state:set('selectedTargets',chosen); state:set('onlySelected',true)
    end
    function self:clear()
        state:set('selectedTargets',{}); state:set('onlySelected',false)
    end
    return self
end
return Selection

end
modules['TargetPicker'] = function()
local Selection=import('Selection')
local TargetPicker={}
function TargetPicker.new(parent,state,ctx,registry,selection)
    local ui=ctx.ui
    local section=ui:section(parent,'ВЫБОР КОНКРЕТНЫХ ЦЕЛЕЙ')
    ui:input(section,'Ник / имя цели','targetSearch',nil,true)
    ui:toggle(section,'Только выбранные','onlySelected',true)
    local help=ui:label(section,'Введи имя и нажми строку. Категории и дальность продолжают действовать.',12)
    help.TextWrapped=true; help.Size=UDim2.new(1,0,0,32)
    local list=ui:make('ScrollingFrame',{Name='TargetPickerList',Size=UDim2.new(1,0,0,180),BackgroundColor3=ui.colors.secondary,BorderSizePixel=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3},section)
    ui:make('UIListLayout',{Padding=UDim.new(0,3)},list)
    local hint=ui:label(section,'',12)
    local widgets,last={},nil
    local function updateChecks()
        for _,row in ipairs(widgets) do
            local chosen=state:get('selectedTargets')[row.key]==true
            row.button.Text=(chosen and '[x] ' or '[ ] ')..row.label
            row.button.BackgroundColor3=chosen and ui.colors.accent or ui.colors.surface
        end
    end
    local function refresh()
        if not ctx.alive then return end
        local query=Selection.fold(state:get('targetSearch')); local rows={}; local available={}
        local function matches(name,objectName)
            return query=='' or Selection.fold(name):find(query,1,true) or Selection.fold(objectName):find(query,1,true)
        end
        for object,target in pairs(registry.targets) do
            available[target.selectionKey]=true
            local label=target.name..'  / '..target.category
            if matches(target.name,object.Name) then
                table.insert(rows,{key=target.selectionKey,label=label,path=object:GetFullName()})
            end
        end
        local players=game:GetService('Players')
        for _,player in ipairs(players:GetPlayers()) do
            if player~=players.LocalPlayer then
                local key=selection:key(nil,player)
                if not available[key] then
                    local name=player.DisplayName..' (@'..player.Name..')'
                    if matches(name,player.Name) then
                        table.insert(rows,{key=key,label=name..' / players / не загружен',path='Players.'..player.Name..' — координаты пока недоступны клиенту'})
                    end
                end
            end
        end
        table.sort(rows,function(a,b) if a.label==b.label then return a.key<b.key end; return a.label<b.label end)
        local signature={query}
        for _,row in ipairs(rows) do table.insert(signature,row.key..'\0'..row.label) end
        local fingerprint=table.concat(signature,'\n')
        local selected,missing=0,0
        for k,v in pairs(state:get('selectedTargets')) do if v then selected+=1; if not available[k] then missing+=1 end end end
        hint.Text=string.format('Найдено: %d · выбрано: %d · недоступно: %d',#rows,selected,missing)
        if fingerprint~=last then
            last=fingerprint
            for _,row in ipairs(widgets) do row.button:Destroy() end; table.clear(widgets)
            for _,child in ipairs(list:GetChildren()) do if child:IsA('TextLabel') then child:Destroy() end end
            for _,row in ipairs(rows) do
                local b=ui:button(list,'',function() selection:toggle(row.key) end)
                b.TextXAlignment=Enum.TextXAlignment.Left; b.TextTruncate=Enum.TextTruncate.AtEnd
                row.button=b; table.insert(widgets,row); ui:tip(b,row.label..'\n'..row.path)
                ctx:connect(b.MouseLeave,updateChecks)
            end
            if #rows==0 then ui:label(list,'Нет совпадений среди обнаруженных целей.') end
        end
        updateChecks()
    end
    ui:button(section,'Снять выбор и показать все цели',function() selection:clear() end)
    state:subscribe(function(k) if k=='targetSearch' or k=='selectedTargets' or k=='onlySelected' then refresh() end end)
    local elapsed=0
    ctx:connect(game:GetService('RunService').Heartbeat,function(dt) elapsed+=dt; if elapsed>=1 then elapsed=0; refresh() end end)
    refresh()
    return {refresh=refresh}
end
return TargetPicker

end
modules['Registry'] = function()
local Target=import('Target')
local Registry={}
Registry.categories={'items','quest','npc','hostile','curses','zones'}
function Registry.new(state,ctx,selection)
    local players=game:GetService('Players')
    local self={targets={},candidates={},count=0,scanning=false,alive=true}
    local roots={}
    local function refreshRoots()
        roots={}
        for _,spec in ipairs(Target.roots) do local root=Target.resolve(spec[1]); if root then roots[root]=spec[2] end end
    end
    refreshRoots()
    local function candidate(o)
        if not o or not o:IsDescendantOf(workspace) then return end
        if o:IsA('Humanoid') then o=o.Parent
        elseif o:IsA('ProximityPrompt') then
            local prompt=o
            o=Target.promptOwner(o)
            if o then Target.prompts[o]=prompt end
        end
        if o and (o:IsA('Model') or o:IsA('BasePart') or o:IsA('Tool')) then self.candidates[o]=true end
    end
    function self:scan()
        if self.scanning then return end
        self.scanning=true
        task.spawn(function()
            local started=os.clock()
            for i,o in ipairs(workspace:GetDescendants()) do
                if not self.alive then return end
                if o:IsA('Humanoid') or o:IsA('ProximityPrompt') or o:IsA('Tool') then candidate(o) end
                local bindings=state:get('bindings')
                if next(bindings) and bindings[o:GetFullName()] then candidate(o) end
                if o:IsA('Model') or o:IsA('BasePart') then
                    if roots[o.Parent] then candidate(o) end
                end
                if o:IsA('Model') and (type(o:GetAttribute('CurseBeast'))=='string' or o:GetAttribute('Beast')=='Serpent' or o:GetAttribute('Beast')=='Centipede') then candidate(o) end
                if i%800==0 then task.wait() end
            end
            self.scanning=false; self.lastScanSeconds=os.clock()-started
        end)
    end
    function self:position(o)
        if o:IsA('Model') then return o:GetPivot().Position end
        if o:IsA('BasePart') then return o.Position end
        local part=o:FindFirstChildWhichIsA('BasePart',true); return part and part.Position
    end
    function self:bounds(o)
        if o:IsA('Model') then return o:GetBoundingBox() end
        if o:IsA('BasePart') then return o.CFrame,o.Size end
        local part=o:FindFirstChildWhichIsA('BasePart',true)
        if part then return part.CFrame,part.Size end
    end
    function self:update()
        refreshRoots()
        local targets={}
        for _,p in ipairs(players:GetPlayers()) do
            if p~=players.LocalPlayer and p.Character and p.Character.Parent then targets[p.Character]={category='players',name=p.DisplayName..' (@'..p.Name..')',selectionKey=selection:key(p.Character,p)} end
        end
        for o in pairs(self.candidates) do
            if not o.Parent or not o:IsDescendantOf(workspace) then self.candidates[o]=nil
            elseif not players:GetPlayerFromCharacter(o) then
                local binding=state:get('bindings')[o:GetFullName()]
                if type(binding)=='table' and table.find(Registry.categories,binding.category) then
                    local h=o:FindFirstChildWhichIsA('Humanoid')
                    targets[o]={category=binding.category,name=(binding.name and binding.name~='' and binding.name) or (h and h.DisplayName~='' and h.DisplayName) or o.Name}
                else
                    local category,name,evidence=Target.classify(o)
                    if category then targets[o]={category=category,name=name,evidence=evidence} end
                end
                if targets[o] then targets[o].selectionKey=selection:key(o) end
            end
        end
        self.targets=targets; self.count=0; for _ in pairs(targets) do self.count+=1 end
    end
    function self:bind(o,category,name)
        assert(table.find(Registry.categories,category),'Invalid category')
        local bindings=table.clone(state:get('bindings')); bindings[o:GetFullName()]={category=category,name=name or ''}
        state:set('bindings',bindings); candidate(o); self:update()
    end
    function self:unbind(o)
        local b=table.clone(state:get('bindings')); b[o:GetFullName()]=nil; state:set('bindings',b); self:update()
    end
    ctx:connect(workspace.DescendantAdded,function(o)
        local bindings=state:get('bindings')
        if o:IsA('Humanoid') or o:IsA('ProximityPrompt') or o:IsA('Tool') or (next(bindings) and bindings[o:GetFullName()]) then candidate(o) end
        if o:IsA('Folder') or o:IsA('Configuration') then refreshRoots() end
        if roots[o.Parent] then candidate(o) end
        if o:IsA('Model') then task.defer(function() if self.alive and o.Parent and (type(o:GetAttribute('CurseBeast'))=='string' or o:GetAttribute('Beast')=='Serpent' or o:GetAttribute('Beast')=='Centipede') then candidate(o) end end) end
    end)
    local collection=game:GetService('CollectionService')
    for tag in pairs(Target.tags) do
        for _,o in ipairs(collection:GetTagged(tag)) do candidate(o) end
        ctx:connect(collection:GetInstanceAddedSignal(tag),candidate)
    end
    self:scan()
    function self:stop() self.alive=false; table.clear(self.targets); table.clear(self.candidates) end
    return self
end
return Registry

end
modules['ESP'] = function()
local ESP={}
function ESP.new(state,ctx,registry,selection)
    local self={entries={},visible=0,elapsed=0,errors=0}
    local root=Instance.new('ScreenGui'); root.Name='ObsidianESP'; root.IgnoreGuiInset=true; root.ResetOnSpawn=false; root.DisplayOrder=2900; root.Parent=ctx.gui.Parent
    local highlights=Instance.new('Folder'); highlights.Name='ObsidianLocalHighlights'; highlights.Parent=workspace
    local function color(key,fallback) local ok,c=pcall(Color3.fromHex,state:get(key)); return ok and c or fallback end
    local function remove(o) local e=self.entries[o]; if e then e.frame:Destroy(); e.highlight:Destroy(); self.entries[o]=nil end end
    local function entry(o)
        if self.entries[o] then return self.entries[o] end
        local frame=Instance.new('Frame'); frame.BackgroundTransparency=1; frame.BorderSizePixel=0; frame.Parent=root
        local label=Instance.new('TextLabel'); label.BackgroundTransparency=1; label.Size=UDim2.new(1,160,0,40); label.Position=UDim2.new(0,-80,1,2); label.TextSize=14; label.TextStrokeTransparency=0; label.TextStrokeColor3=Color3.new(); label.AutoLocalize=false; label.Parent=frame
        local lines={}
        for i=1,8 do local l=Instance.new('Frame'); l.BorderSizePixel=0; l.Parent=frame; lines[i]=l end
        local h=Instance.new('Highlight'); h.Adornee=o:IsA('Tool') and o:FindFirstChildWhichIsA('BasePart',true) or o; h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop; h.Enabled=false; h.Parent=highlights
        local e={frame=frame,label=label,lines=lines,highlight=h}; self.entries[o]=e; return e
    end
    local function hide(e) e.frame.Visible=false; e.highlight.Enabled=false end
    local function draw(o,target,camera)
        if not state:get('enabled') or not state:get(target.category) then if self.entries[o] then remove(o) end; return end
        if not selection:allows(target) then if self.entries[o] then hide(self.entries[o]) end; return end
        local cf,size=registry:bounds(o); if not cf then return end
        local char=game:GetService('Players').LocalPlayer.Character
        local origin=char and char:FindFirstChild('HumanoidRootPart')
        local distance=(cf.Position-(origin and origin.Position or camera.CFrame.Position)).Magnitude
        if distance>math.max(0,state:get('distance')) then return end
        local minX,minY,maxX,maxY=math.huge,math.huge,-math.huge,-math.huge
        for x=-1,1,2 do for y=-1,1,2 do for z=-1,1,2 do
            local p=camera:WorldToViewportPoint(cf:PointToWorldSpace(size*Vector3.new(x,y,z)/2))
            if p.Z<=0.05 then return end
            minX=math.min(minX,p.X); minY=math.min(minY,p.Y); maxX=math.max(maxX,p.X); maxY=math.max(maxY,p.Y)
        end end end
        local viewport=camera.ViewportSize
        if maxX<0 or maxY<0 or minX>viewport.X or minY>viewport.Y then return end
        local w,h=maxX-minX,maxY-minY
        -- A subpixel box must not silently disable distant names/distance labels.
        if w<1 then minX=(minX+maxX)/2-0.5; w=1 end
        if h<1 then minY=(minY+maxY)/2-0.5; h=1 end
        local e=entry(o); hide(e)
        e.frame.Position=UDim2.fromOffset(minX,minY); e.frame.Size=UDim2.fromOffset(w,h); e.frame.Visible=true
        local tint=color('color',Color3.fromHex('B65353')); local thickness=math.clamp(state:get('thickness'),1,6)
        local mode=state:get('style'); local lengthX=mode=='Box' and w or w*0.24; local lengthY=mode=='Box' and h or h*0.24
        local segments={
            {0,0,lengthX,thickness},{w-lengthX,0,lengthX,thickness},
            {0,h-thickness,lengthX,thickness},{w-lengthX,h-thickness,lengthX,thickness},
            {0,0,thickness,lengthY},{0,h-lengthY,thickness,lengthY},
            {w-thickness,0,thickness,lengthY},{w-thickness,h-lengthY,thickness,lengthY},
        }
        for i,s in ipairs(segments) do local l=e.lines[i]; l.Visible=mode~='Highlight'; l.BackgroundColor3=tint; l.Position=UDim2.fromOffset(s[1],s[2]); l.Size=UDim2.fromOffset(s[3],s[4]) end
        e.highlight.Enabled=mode=='Highlight'; e.highlight.FillColor=tint; e.highlight.OutlineColor=tint; e.highlight.FillTransparency=math.clamp(state:get('fill'),0,1)
        e.label.Font=Enum.Font[state:get('font')] or Enum.Font.Code; e.label.TextSize=math.clamp(state:get('fontSize'),10,30)
        e.label.TextColor3=state:get('syncColor') and tint or color('textColor',Color3.new(1,1,1))
        local lines={}
        if state:get('names') then table.insert(lines,target.name) end
        if state:get('distances') then table.insert(lines,string.format('[ %.0f studs ]',distance)) end
        e.label.Text=table.concat(lines,'\n'); self.visible+=1
    end
    ctx:connect(game:GetService('RunService').RenderStepped,function(dt)
        self.elapsed+=dt; if self.elapsed<1/30 then return end; self.elapsed=0
        local camera=workspace.CurrentCamera; if not camera then return end
        self.visible=0
        for o,e in pairs(self.entries) do if not registry.targets[o] or not o.Parent then remove(o) else hide(e) end end
        for o,target in pairs(registry.targets) do
            local ok,message=pcall(draw,o,target,camera)
            if not ok then self.errors+=1; self.lastError=tostring(message); if self.entries[o] then hide(self.entries[o]) end end
        end
    end)
    function self:stop() for o in pairs(self.entries) do remove(o) end; root:Destroy(); highlights:Destroy() end
    return self
end
return ESP

end
modules['World'] = function()
local World={}
function World.new(state,ctx)
    local self={saved={},errors=0}
    local function restore(o,p,entry)
        pcall(function() if o[p]==entry.last then o[p]=entry.original end end)
    end
    function self:stop()
        for o,props in pairs(self.saved) do for p,v in pairs(props) do restore(o,p,v) end end
        self.saved={}
    end
    local function tick()
        local wanted={}
        local function set(o,p,v)
            wanted[o]=wanted[o] or {}; wanted[o][p]=true
            self.saved[o]=self.saved[o] or {}
            local old=self.saved[o][p]; local current=o[p]
            if not old then old={original=current}; self.saved[o][p]=old
            elseif current~=old.last then old.original=current end
            if current~=v then o[p]=v end; old.last=v
        end
        if state:get('fovEnabled') and workspace.CurrentCamera then set(workspace.CurrentCamera,'FieldOfView',math.clamp(state:get('fov'),1,120)) end
        local mode=state:get('fog'); local lighting=game:GetService('Lighting')
        if mode=='Off' or mode=='Custom' then
            set(lighting,'FogStart',mode=='Off' and 1e7 or math.max(0,state:get('fogStart')))
            set(lighting,'FogEnd',mode=='Off' and 1e7+1 or math.max(state:get('fogStart')+1,state:get('fogEnd')))
            -- Atmosphere otherwise overrides legacy fog distance settings.
            for _,o in ipairs(lighting:GetChildren()) do if o:IsA('Atmosphere') then set(o,'Density',0); set(o,'Haze',0) end end
        end
        for o,props in pairs(self.saved) do
            for p,entry in pairs(props) do
                if not (wanted[o] and wanted[o][p]) then restore(o,p,entry); props[p]=nil end
            end
            if next(props)==nil then self.saved[o]=nil end
        end
    end
    ctx:connect(game:GetService('RunService').Heartbeat,function()
        local ok,e=pcall(tick); if not ok then self.errors+=1; self.lastError=tostring(e) end
    end)
    return self
end
return World

end
modules['Translate'] = function()
local Translate={}
local dictionary={play='Играть',settings='Настройки',close='Закрыть',open='Открыть',shop='Магазин',inventory='Инвентарь',back='Назад',cancel='Отмена',confirm='Подтвердить',claim='Забрать',rewards='Награды',equip='Надеть',unequip='Снять',buy='Купить',sell='Продать',quests='Задания',resume='Продолжить',leave='Выйти',skip='Пропустить',loading='Загрузка',yes='Да',no='Нет',retry='Повторить',talk='Говорить',interact='Взаимодействовать'}
function Translate.new(state,ctx)
    local self={alive=true,cache={},original=setmetatable({},{__mode='k'}),applied=setmetatable({},{__mode='k'}),queue={},pending={},requests=0,errors=0}
    local playerGui=game:GetService('Players').LocalPlayer.PlayerGui
    local http=game:GetService('HttpService')
    local function own(o) return o:IsDescendantOf(ctx.gui) or o:FindFirstAncestor('ObsidianESP')~=nil end
    local function apply(o)
        if not self.alive or not state:get('translate') or not o.Parent or own(o) then return end
        local source=o.Text
        if self.applied[o]==source then return end
        self.original[o]=source; self.applied[o]=nil
        if source=='' or #source>1400 or not source:find('%a') then return end
        local translated=dictionary[source:lower()] or self.cache[source]
        if translated then self.applied[o]=translated; o.Text=translated
        elseif state:get('online') and not o.RichText and not self.pending[source] then self.pending[source]=true; table.insert(self.queue,source) end
    end
    local watched=setmetatable({},{__mode='k'})
    local function watch(o)
        if watched[o] or own(o) or not (o:IsA('TextLabel') or o:IsA('TextButton')) then return end
        watched[o]=true
        ctx:connect(o:GetPropertyChangedSignal('Text'),function() apply(o) end)
        apply(o)
    end
    function self:restore()
        for o,text in pairs(self.original) do
            if o.Parent and self.applied[o] and o.Text==self.applied[o] then o.Text=text end
        end
        self.original=setmetatable({},{__mode='k'}); self.applied=setmetatable({},{__mode='k'})
    end
    ctx:connect(playerGui.DescendantAdded,watch)
    ctx:connect(workspace.DescendantAdded,watch)
    task.spawn(function()
        for i,o in ipairs(playerGui:GetDescendants()) do if not self.alive then return end; watch(o); if i%200==0 then task.wait() end end
        for i,o in ipairs(workspace:GetDescendants()) do if not self.alive then return end; watch(o); if i%800==0 then task.wait() end end
        while self.alive do
            task.wait(0.4)
            if state:get('translate') and state:get('online') and #self.queue>0 then
                local text=table.remove(self.queue,1)
                local ok,result=pcall(function()
                    local url='https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&tl=ru&dt=t&q='..http:UrlEncode(text)
                    local requestFn=request or http_request
                    local body
                    if type(requestFn)=='function' then local r=requestFn({Url=url,Method='GET'}); assert(r.StatusCode==200,'HTTP '..tostring(r.StatusCode)); body=r.Body
                    else body=game:HttpGet(url) end
                    assert(type(body)=='string' and #body<262144,'Invalid translation response')
                    local data=http:JSONDecode(body); local out={}
                    for _,segment in ipairs(data[1]) do if type(segment[1])=='string' then table.insert(out,segment[1]) end end
                    local value=table.concat(out); assert(value~='' and utf8.len(value),'Invalid translation'); return value
                end)
                self.requests+=1; self.pending[text]=nil
                if ok then self.cache[text]=result
                else self.errors+=1; self.lastError=tostring(result); task.wait(3) end
                if self.alive and state:get('translate') then for o,source in pairs(self.original) do if source==text and o.Parent then apply(o) end end end
            end
        end
    end)
    state:subscribe(function(k)
        if k=='translate' then
            if not state:get('translate') then self:restore()
            else for o in pairs(watched) do apply(o) end end
        elseif k=='online' and state:get('online') then for o in pairs(watched) do apply(o) end end
    end)
    function self:stop() self.alive=false; self:restore() end
    return self
end
return Translate

end
modules['Main'] = function()
local State=import('State')
local Window=import('Window')
local Registry=import('Registry')
local ESP=import('ESP')
local World=import('World')
local Translate=import('Translate')
local Selection=import('Selection')
local TargetPicker=import('TargetPicker')
local env=(getgenv and getgenv()) or _G
if env.CalamityObsidian then
    local previous=env.CalamityObsidian
    if type(previous.stop)=='function' then previous.stop()
    else
        for _,item in ipairs({{'window','destroy'},{'translator','stop'},{'world','stop'},{'esp','stop'},{'registry','stop'}}) do
            if previous[item[1]] then pcall(previous[item[1]][item[2]],previous[item[1]]) end
        end
    end
end
local state=State.new()
local ctx=Window.new(state)
local selection=Selection.new(state)
local registry=Registry.new(state,ctx,selection)
local esp=ESP.new(state,ctx,registry,selection)
local world=World.new(state,ctx)
local translator=Translate.new(state,ctx)
local api={state=state,window=ctx,registry=registry,esp=esp,world=world,translator=translator,alive=true,version='1.1.0'}
api.selection=selection
env.CalamityObsidian=api
function api.stop()
    if not api.alive then return end
    api.alive=false; state:save(); ctx:destroy(); translator:stop(); world:stop(); esp:stop(); registry:stop()
    if env.CalamityObsidian==api then env.CalamityObsidian=nil end
end
local saveRevision=0
state:subscribe(function()
    saveRevision+=1; local revision=saveRevision
    task.delay(1.5,function() if api.alive and saveRevision==revision then state:save() end end)
end)
local ui=ctx.ui
local function message(t) ctx.notice=tostring(t); ctx.noticeUntil=os.clock()+7; ctx.status.Text='   '..tostring(t) end
local function color(s) return s:match('^#%x%x%x%x%x%x$') and s or nil end
local p=ctx:tab('ESP')
local main=ui:section(p,'ESP / ОТОБРАЖЕНИЕ')
ui:toggle(main,'Включить ESP','enabled')
ui:slider(main,'Дальность, studs','distance',0,20000,10)
ui:dropdown(main,'Режим','style',{'Box','Corners','Highlight'})
ui:input(main,'Цвет #RRGGBB','color',color)
ui:slider(main,'Толщина 2D-линий','thickness',1,6,1)
ui:slider(main,'Прозрачность заливки','fill',0,1,0.05)
local note=ui:label(main,'Highlight: толщина контура задаётся движком.',12); note.TextColor3=ui.colors.muted
local categories=ui:section(p,'КАТЕГОРИИ')
for _,spec in ipairs({{'Игроки','players'},{'Предметы / ресурсы','items'},{'Квестовые NPC (привязки)','quest'},{'Нейтральные NPC','npc'},{'Агро NPC (KaisenAggro > 0)','hostile'},{'Проклятия / сферы','curses'},{'Места с проклятиями','zones'}}) do ui:toggle(categories,spec[1],spec[2],true) end
api.targetPicker=TargetPicker.new(p,state,ctx,registry,selection)
local typography=ui:section(p,'ПОДПИСИ')
ui:toggle(typography,'Имена / ники','names',true)
ui:toggle(typography,'Расстояние','distances',true)
ui:dropdown(typography,'Шрифт','font',{'Code','Gotham','Arial','SourceSansBold'})
ui:slider(typography,'Размер шрифта','fontSize',10,30,1)
ui:toggle(typography,'Цвет текста = ESP','syncColor',true)
local customTextColor=ui:input(typography,'Отдельный цвет текста','textColor',color)
ui:tip(customTextColor,'Применяется, когда синхронизация цвета выключена.')
local function updateTextControl() customTextColor.TextEditable=not state:get('syncColor'); customTextColor.TextColor3=state:get('syncColor') and ui.colors.muted or ui.colors.text end
state:subscribe(function(k) if k=='syncColor' then updateTextControl() end end); updateTextControl()
p=ctx:tab('Мир')
local camera=ui:section(p,'КАМЕРА')
ui:toggle(camera,'Изменять FOV','fovEnabled')
ui:slider(camera,'Поле зрения, градусы','fov',30,120,1)
local fog=ui:section(p,'ТУМАН')
ui:dropdown(fog,'Режим','fog',{'Game','Off','Custom'})
ui:slider(fog,'Начало, studs','fogStart',0,10000,10)
ui:slider(fog,'Конец, studs','fogEnd',10,20000,10)
local fogHelp=ui:label(fog,'Custom: FogEnd > FogStart; Atmosphere временно отключается.',12); fogHelp.TextWrapped=true; fogHelp.Size=UDim2.new(1,0,0,36)
p=ctx:tab('Перевод')
local translation=ui:section(p,'EN → RU / ЖИВОЙ ТЕКСТ')
ui:toggle(translation,'Включить перевод','translate')
ui:toggle(translation,'Онлайн-перевод Google','online')
local privacy=ui:label(translation,'Онлайн: английские строки GUI отправляются Google. Может включать чат. TextBox не читается. Без онлайн работает встроенный словарь.',13)
privacy.TextWrapped=true; privacy.Size=UDim2.new(1,0,0,68)
local translationHelp=ui:label(translation,'Исходный текст восстанавливается при выключении. RichText переводится только словарём, чтобы сохранить разметку.',12)
translationHelp.TextWrapped=true; translationHelp.Size=UDim2.new(1,0,0,48)
p=ctx:tab('Объекты')
local bindings=ui:section(p,'ПРИВЯЗКИ CALAMITY')
local calibration=ui:label(bindings,'Привязки по скану v1304: NPC, ресурсы, контейнеры проклятий. Квестовые NPC пока назначаются вручную: в скане не найден надёжный признак выдачи квеста.',13)
calibration.Size=UDim2.new(1,0,0,62); calibration.TextWrapped=true
ui:dropdown(bindings,'Категория','bindingCategory',Registry.categories)
ui:input(bindings,'Полный путь объекта','bindingPath')
ui:input(bindings,'Подпись (необязательно)','bindingName')
ui:button(bindings,'Назначить путь категории',function()
    local path=state:get('bindingPath'); if path=='' then message('Выбери объект ниже или введи путь'); return end
    local b=table.clone(state:get('bindings')); b[path]={category=state:get('bindingCategory'),name=state:get('bindingName')}
    state:set('bindings',b); registry:scan(); state:save(); message('Привязка сохранена: '..path)
end)
ui:button(bindings,'Удалить привязку пути',function()
    local b=table.clone(state:get('bindings')); b[state:get('bindingPath')]=nil; state:set('bindings',b); registry:update(); state:save(); message('Привязка удалена')
end)
local listing=ui:section(p,'ОБНАРУЖЕННЫЕ ОБЪЕКТЫ / БЛИЖАЙШИЕ')
ui:input(listing,'Поиск по пути','objectSearch')
local list=ui:make('ScrollingFrame',{Size=UDim2.new(1,0,0,220),BackgroundColor3=ui.colors.secondary,BorderSizePixel=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3},listing)
ui:make('UIListLayout',{Padding=UDim.new(0,3)},list)
local listButtons={}
local function refreshList()
    for _,b in ipairs(listButtons) do b:Destroy() end; listButtons={}
    local rows={}; local c=workspace.CurrentCamera
    if not c then return end
    for o in pairs(registry.candidates) do
        if o.Parent then
            local path=o:GetFullName()
            if path:lower():find(state:get('objectSearch'):lower(),1,true) then
                local ok,pos=pcall(registry.position,registry,o)
                if ok and pos then table.insert(rows,{object=o,path=path,distance=(pos-c.CFrame.Position).Magnitude}) end
            end
        end
    end
    table.sort(rows,function(a,b) return a.distance<b.distance end)
    for i=1,math.min(80,#rows) do
        local row=rows[i]
        local b=ui:button(list,string.format(' %.0f st | %s',row.distance,row.path),function() state:set('bindingPath',row.path); message('Выбран: '..row.path) end)
        b.TextXAlignment=Enum.TextXAlignment.Left; b.TextTruncate=Enum.TextTruncate.AtEnd; ui:tip(b,row.path); table.insert(listButtons,b)
    end
    if #rows==0 then table.insert(listButtons,ui:label(list,registry.scanning and 'Идёт поиск объектов…' or 'Нет объектов. Укажи путь из анализатора.')) end
end
ui:button(listing,'Обновить список',refreshList)
ui:button(listing,'Повторить поиск в Workspace',function() registry:scan(); message('Поиск запущен') end)
p=ctx:tab('Настройки')
local guiSettings=ui:section(p,'ОКНО И ПРОФИЛЬ')
ui:hotkey(guiSettings,'Скрыть / показать','hotkey')
ui:input(guiSettings,'Название профиля','profile')
ui:button(guiSettings,'Сохранить настройки',function() local _,m=state:save(); message(m) end)
ui:button(guiSettings,'Загрузить настройки',function() message(state:load() and 'Настройки загружены' or 'Файл настроек недоступен'); ctx:layout() end)
ui:button(guiSettings,'Вернуть окно в центр',function()
    local v=ctx.viewport(); state:set('x',math.max(0,(v.X-800)/2)); state:set('y',math.max(0,(v.Y-560)/2)); state:set('width',800); state:set('height',560); ctx:layout()
end)
local diagnostics=ui:section(p,'ДИАГНОСТИКА')
local info=ui:label(diagnostics,'',12); info.Size=UDim2.new(1,0,0,110); info.TextWrapped=true
local streamingInfo=ui:label(diagnostics,'',12); streamingInfo.Size=UDim2.new(1,0,0,50); streamingInfo.TextWrapped=true
ui:button(diagnostics,'Отключить скрипт и восстановить изменения',function() api.stop() end)
function api.stop()
    if not api.alive then return end
    api.alive=false; state:save(); ctx:destroy(); translator:stop(); world:stop(); esp:stop(); registry:stop()
    if env.CalamityObsidian==api then env.CalamityObsidian=nil end
end
ctx.onClose=api.stop
ctx:select()
local elapsed=0
ctx:connect(game:GetService('RunService').Heartbeat,function(dt)
    elapsed+=dt; if elapsed<1 then return end; elapsed=0
    registry:update()
    ctx.status.Text=string.format('   %s  |  ESP %d/%d  |  %s  |  %s',state:get('profile'),esp.visible,registry.count,state.storage,registry.scanning and 'Поиск…' or 'Готово')
    if ctx.noticeUntil and os.clock()<ctx.noticeUntil then ctx.status.Text='   '..ctx.notice end
    ctx.indicator.BackgroundColor3=Color3.fromHex((esp.errors+world.errors)>0 and 'C45A5A' or (registry.scanning and 'C49A58' or '769B78'))
    local bound=0; for _ in pairs(state:get('bindings')) do bound+=1 end
    info.Text=string.format('PlaceId: %s / версия %s\nUniverseId: %s / Roblox %s\nПривязок: %d / ошибок ESP: %d / мира: %d\nОнлайн-запросов: %d / ошибок перевода: %d\n%s',game.PlaceId,game.PlaceVersion,game.GameId,version(),bound,esp.errors,world.errors,translator.requests,translator.errors,esp.lastError or world.lastError or translator.lastError or 'Файлы установленного Roblox не изменяются.')
    local players=game:GetService('Players'):GetPlayers(); local loaded=0
    for _,player in ipairs(players) do if player.Character and player.Character:IsDescendantOf(workspace) then loaded+=1 end end
    streamingInfo.Text=string.format('Streaming: %s · радиус мира: %d · персонажей: %d/%d\nНезагруженные объекты не имеют доступной ESP позиции.',workspace.StreamingEnabled and 'вкл' or 'выкл',workspace.StreamingTargetRadius,loaded,#players)
end)
task.spawn(function() while api.alive and registry.scanning do task.wait(0.2) end; if api.alive then registry:update(); refreshList() end end)
print('[CalamityObsidian] READY',api.version,game.PlaceId,game.PlaceVersion)
return api

end
return import('Main')
