-- Calamity Obsidian 1.8.6 / standalone bundle
local modules, cache = {}, {}
local function import(name) if cache[name] ~= nil then return cache[name] end; assert(modules[name], name); local value=modules[name](); cache[name]=value; return value end
modules['State'] = function()
local State = {}
State.tabs={'Защита','PvP','Тактика','Lock-on','ESP','Объекты','Мир','Инвентарь','Билд','Запись','Серверы','Перевод','Бинды','Настройки'}
State.skins={'Obsidian','Graphite','Lagoon','Folio','Signal'}
State.categories={'players','items','quest','npc','hostile','bosses','curses','zones','shrines','bossGates'}
State.defaults = {
    antiHR=false,smartPunish=false,kickGuard=true,multiDefense=false,feints=false,learnDefense=false,
    comboBreaker=false,disengage=false,retreatRange=10,enemyCd=false,enemyState=false,targetHud=false,
    rangeHud=false,threatHud=false,duelStats=false,bfCalibrate=false,bfTracker=false,
    bind_bfYes='—',bind_bfNo='—',bind_antiHR='—',bind_smartPunish='—',bind_targetHud='—',
    enabled=true, distance=1500, style='Corners', color='#B65353', thickness=2,
    textColor='#E4E4E4', syncColor=true, font='Code', fontSize=14,
    players=true, farPlayers=true, npc=false, items=false, quest=false, bosses=false, hostile=false, curses=false, zones=false, shrines=false, bossGates=false,
    fill=0.65, names=true, distances=true, fovEnabled=false, fov=80,
    extendedRender=false,streamCam=false,streamRange=800,streamDirs=4,streamAhead=400,streamMs=1500,streamTimeout=2,bind_extendedRender='-',bind_streamCam='-',
    lockOn=false,lockPlayers=true,lockMobs=true,lockRange=120,lockSmooth=14,lockHeight=3,bind_lockOn='-',
    lockSwitch=true,lockSwitchPixels=70,lockSwitchMs=450,
    autoRun=false,bind_autoRun='—',runForward=false,bind_runForward='—',
    freeCam=false,bind_freeCam='-',flySpeed=50,fullbright=false,lightLevel=215, serverRegion='Все', fog='Game', fogStart=0, fogEnd=1000, translate=false, online=false,
    skin='Obsidian',autoTeleport=true,hotkey='RightShift', tab='Защита', width=800, height=560, x=100, y=80,
    profile='default', bindings={}, bindingCategory='items', bindingPath='', bindingName='', objectSearch='',
    targetSearch='', onlySelected=false, selectedTargets={},
    levels=true, health=false, healthBar=false, espHz=30,
    espPlateBackground=true,espPlateOutline=true,espOutlineWidth=1,espOutlineOpacity=90,
    espPlateSmooth=55,espPlateOpacity=80,espPlateSlot=8,espPlateX=0,espPlateY=0,
    paletteInitialized=true,useCategoryColors=true,
    espColor_players='#53C8FF',espColor_items='#5AE294',espColor_quest='#FFD255',espColor_npc='#D6DEE8',
    espColor_hostile='#FF914D',espColor_bosses='#FF4358',espColor_curses='#B280FF',
    espColor_zones='#2BDDD2',espColor_shrines='#FF8CC6',espColor_bossGates='#9EABFF',
    lootRadar=false,lootRange=500,lootFilter='',lootOrbs=false,
    attackWarn=false,autoParry=false,assetTimings=true,holdThroughHit=true,projectilePredict=false,captureHits=false,recordAttacks=false,partyCheck=true,fightPlayers=false,fightRange=18,
    pvpLatency=true,adaptiveM1=true,interrupt=false,earlyMs=55,smartClick=false,parryFlash=false,bind_parryFlash='—',clickMs=35,damageCounter=false,damageRange=350,damageSize=20,damageColor='#E4E4E4',damageTime=4,damageX=0,damageY=55,bind_interrupt='-',bind_smartClick='-',bind_damageCounter='-',
    parryMode='Старая',weaponGuard=true,rushRange=21,chainGuard=true,ogiDefense=true,reserveParry=true,dodgeBurst=false,autoDodge=false,bind_autoDodge='—',dodgeLead=145,dodgeHold=43,dodgeQuickFallback=true,dodgeCooldown=3500,dodgeRange=12,dodgeHeavyOnly=false,dodgeFallbackOnly=false,dodgeNoParry=false,
    heatedBurstParry=true,heatedBurstLead=110,uprootDefense=false,checkCharge=true,heavyLead=110,heavyCounterLead=190,heldCounter=true,delayedCuts=true,
    leadMs=110,holdMs=90,hitTimes={},manualId='',manualTime='',buildBase={},
    autoBlackFlash=false,bind_autoBlackFlash='—',flashOffset=0,autoDefend=false,defenseMode='Parry',defenseFallback='Block',defenseCritical='Parry',dodgeDirection='Back',
    autoBurst=false,autoCounter=false,counterPriority=true,npcCounterLatency=true,counterRange=12,counterLead=140,autoClash=false,autoVeilChant=false,chantDelay=120,
    autoEat=false,bind_autoEat='—',eatMode='Сытость',eatBelow=45,eatInterval=120,eatPause=true,
    eatScale='Авто',eatF1=true,eatF4=true,eatF5=true,
    autoHeal=false,autoRCT=false,healBelow=50,healUntil=90,rctEnergy=20,autoBandages=false,bandageStock=3,
    bestGear=false,gearStat='Strength',bankItems='',autoBank=false,bankFree=3,bankKeep=0,staffNotify=false,
    bind_autoBurst='—',bind_autoDefend='—',bind_autoCounter='—',bind_autoClash='—',bind_autoVeilChant='—',bind_autoHeal='—',
    bind_lootRadar='—',bind_attackWarn='—',bind_autoParry='—',bind_buildView='—',
    bind_enabled='—',bind_fullbright='—',bind_translate='—',bind_fovEnabled='—',bind_captureHits='—',bind_recordAttacks='—',
}
function State.new()
    local env=(getgenv and getgenv()) or _G
    local s={values=table.clone(State.defaults),listeners={},storage='session',error=nil}
    s.values.bindings={}
    s.values.hitTimes={};s.values.buildBase={}
    s.values.selectedTargets={}
    function s:get(k) return self.values[k] end
    function s:set(k,v)
        assert(State.defaults[k]~=nil,'Unknown setting: '..tostring(k))
        local default=State.defaults[k]
        assert(typeof(v)==typeof(default),'Invalid setting type: '..k)
        if typeof(v)=='number' then assert(v==v and math.abs(v)<1e8,'Invalid number') end
        local options={style={'Box','Corners','Highlight'},font={'Code','Gotham','Arial','SourceSansBold'},fog={'Game','Off','Custom'},bindingCategory={'items','quest','npc','hostile','bosses','curses','zones','shrines','bossGates'},tab=State.tabs,skin=State.skins}
        options.serverRegion={'Все','Европа','Северная Америка','Южная Америка','Азия','Океания','Ближний Восток','Африка'}; options.defenseMode={'Parry','Block','Dodge'}; options.defenseFallback={'None','Block','Dodge','Parry'}; options.defenseCritical={'Parry','Block','Dodge','Ignore'}; options.dodgeDirection={'Back','Left','Right','Forward'}; options.gearStat={'Strength','Defense','Agility','Intelligence','Output','Barrier','Reserves'}
        options.eatMode={'Сытость','HP','Таймер'}
        options.eatScale={'Авто','0–100','0–1'}
        options.parryMode={'Старая','Новая'}
        if options[k] then assert(table.find(options[k],v),'Invalid option: '..k) end
        if k=='hotkey' or k:sub(1,5)=='bind_' then
            if v~='—' or k=='hotkey' then
                assert(Enum.KeyCode[v] and v~='Unknown' and v~='F' and v~='Escape','Reserved key')
                for name,other in pairs(self.values) do
                    if name~=k and (name=='hotkey' or name:sub(1,5)=='bind_') then assert(other~=v,'Duplicate key') end
                end
            end
        end
        if k=='hitTimes' or k=='buildBase' then
            for id,n in pairs(v) do
                assert(type(id)=='string' and type(n)=='number' and math.abs(n)<1e9)
                if k=='hitTimes' then assert(id:match('^%d+$') and n>=1 and n<=30000) end
            end
        end
        if k=='lockRange' then assert(v>=10 and v<=250) end
        if k=='lockSmooth' then assert(v>=2 and v<=25) end
        if k=='flashOffset' then assert(v>=-400 and v<=1600) end
        if k=='lockHeight' then assert(v>=0 and v<=12) end
        if k=='lockSwitchPixels' then assert(v>=20 and v<=200) end
        if k=='lockSwitchMs' then assert(v>=150 and v<=1200) end
        if k=='streamRange' then assert(v>=200 and v<=2000) end
        if k=='streamDirs' then assert(v>=1 and v<=12 and v%1==0) end
        if k=='streamAhead' then assert(v>=0 and v<=1200) end
        if k=='streamMs' then assert(v>=500 and v<=5000) end
        if k=='streamTimeout' then assert(v>=1 and v<=8) end
        if k=='flySpeed' then assert(v>=5 and v<=250) end
        if k=='lightLevel' then assert(v>=100 and v<=255) end
        if k=='damageRange' then assert(v>=25 and v<=1000) end
        if k=='leadMs' then assert(v>=0 and v<=400) end
        if k=='holdMs' then assert(v>=30 and v<=400) end
        if k=='fightRange' then assert(v>=4 and v<=80) end
        if k=='damageColor' or k=='color' or k=='textColor' then assert(v:match('^#%x%x%x%x%x%x$'),'Expected #RRGGBB') end
        if k:sub(1,9)=='espColor_' then assert(v=='' or v:match('^#%x%x%x%x%x%x$'),'Expected #RRGGBB or empty') end
        if k=='espPlateSlot' then assert(v%1==0 and v>=1 and v<=9) end
        if k=='espPlateSmooth' then assert(v>=0 and v<=150) end
        if k=='espPlateOpacity' or k=='espOutlineOpacity' then assert(v>=0 and v<=100) end
        if k=='espOutlineWidth' then assert(v>=1 and v<=3 and v%1==0) end
        if k=='espPlateX' or k=='espPlateY' then assert(math.abs(v)<=300) end
        if k=='espHz' then assert(v>=10 and v<=60) end
        local limits={heatedBurstLead={0,300},eatBelow={5,95},eatInterval={15,600},retreatRange={3,18},rushRange={4,30},heavyLead={0,300},heavyCounterLead={20,350},dodgeLead={25,300},dodgeHold={25,90},dodgeRange={4,30},dodgeCooldown={500,10000},counterRange={4,18},counterLead={20,350},chantDelay={80,500},healBelow={5,95},healUntil={10,100},rctEnergy={0,90},bandageStock={0,30},bankFree={0,20},bankKeep={0,100}}
        if limits[k] then assert(v>=limits[k][1] and v<=limits[k][2],'Invalid setting range') end
        if k=='selectedTargets' then for key,selected in pairs(v) do assert(type(key)=='string' and type(selected)=='boolean','Invalid selected target') end end
        self.values[k]=v
        for _,f in ipairs(self.listeners) do f(k,v) end
    end
    function s:subscribe(f) table.insert(self.listeners,f) end
    local http=game:GetService('HttpService')
    local path='CalamityObsidian/settings.json'
    function s:save()
        local profile=table.clone(self.values)
        profile.runForward=false
        env.CalamityObsidianSession=profile
        if type(writefile)~='function' or type(makefolder)~='function' then self.storage='session'; return false,'Только текущая сессия: файловый API недоступен' end
        local ok,e=pcall(function()
            if not (type(isfolder)=='function' and isfolder('CalamityObsidian')) then makefolder('CalamityObsidian') end
            writefile(path,http:JSONEncode(profile))
        end)
        self.storage=ok and 'disk' or 'session'; self.error=not ok and tostring(e) or nil
        return ok,ok and 'Профиль сохранён' or tostring(e)
    end
    local function restore(data)
        for k,v in pairs(data) do
            -- Forward movement is a live command, never a saved preference.
            if k=='runForward' then continue end
            -- Old profiles saved an empty string for every untouched category.
            if not data.paletteInitialized and type(k)=='string' and k:sub(1,9)=='espColor_' and v=='' then
                v=State.defaults[k]
            end
            if State.defaults[k]~=nil then pcall(function() s:set(k,v) end) end
        end
    end
    function s:load()
        if type(readfile)~='function' then return false end
        local ok,data=pcall(function() return http:JSONDecode(readfile(path)) end)
        if not ok or type(data)~='table' then return false end
        restore(data)
        self.storage='disk'; return true
    end
    if type(env.CalamityObsidianSession)=='table' then
        restore(env.CalamityObsidianSession)
    end
    local savedFree,savedLock,savedForward=false,false,false

    s:subscribe(function(k) if k=='bind_freeCam' then savedFree=true elseif k=='bind_lockOn' then savedLock=true elseif k=='bind_runForward' then savedForward=true end end)
    s:load()
    if not savedFree and not (env.CalamityObsidianSession and env.CalamityObsidianSession.bind_freeCam) then
        for _,key in ipairs({'F6','F7','F8'}) do if pcall(function() s:set('bind_freeCam',key) end) then break end end
    end
    if not savedLock and not (env.CalamityObsidianSession and env.CalamityObsidianSession.bind_lockOn) then
        for _,key in ipairs({'F7','F8','F9','F10'}) do if pcall(function() s:set('bind_lockOn',key) end) then break end end
    end
    if not savedForward and not (env.CalamityObsidianSession and env.CalamityObsidianSession.bind_runForward) then
        pcall(function() s:set('bind_runForward','F8') end)
    end
    return s
end
return State

end
modules['ColorPicker'] = function()
local State=import('State')
local Picker={}
local white,black=Color3.new(1,1,1),Color3.new(0,0,0)
local function hex(c) return '#'..c:ToHex():upper() end
function Picker.parse(value)
    local s=value:match('^%s*#?(%x+)%s*$')
    if not s then return end
    if #s==3 then s=s:gsub('.',function(d)return d..d end) end
    if #s==6 then return '#'..s:upper() end
end
function Picker.open(ctx,state,caption,key)
    ctx:closePopup()
    local ui=ctx.ui
    local c=ui.colors
    local original=state:get(key)
    local category=key:sub(1,9)=='espColor_'
    local h,s,v=Color3.fromHex(original=='' and state:get('color') or original):ToHSV()
    local draft=original
    local layer=ui:make('Frame',{Name='Palette',BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=60},ctx.gui)
    local backdrop=ui:make('TextButton',{Text='',BackgroundColor3=black,BackgroundTransparency=.62,AutoButtonColor=false,BorderSizePixel=0,Size=UDim2.fromScale(1,1),ZIndex=60},layer)
    ctx.popup=layer
    local function close()
        if ctx.popup~=layer then return end
        ctx.popup=nil;ctx.cancelPalette=nil;ctx.slider=nil
        if ctx.previewColor then ctx.previewColor() end
        layer:Destroy()
    end
    ctx.cancelPalette=close
    backdrop.Activated:Connect(close)
    local card=ui:make('Frame',{Name='ColorPanel',Active=true,BackgroundColor3=c.bg,BorderSizePixel=0,Size=UDim2.fromOffset(352,360),AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),ZIndex=61},layer)
    local viewport=ctx.viewport()
    ui:make('UIScale',{Scale=math.min(1,viewport.X/368,viewport.Y/376)},card)
    ui:stroke(card)
    local function item(class,name,x,y,w,height,z,bg,parent)
        local o=ui:make(class,{Name=name,Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,height),BorderSizePixel=0,ZIndex=z,BackgroundColor3=bg or c.surface},parent or card)
        if class~='Frame' then
            o.Text='';o.AutoLocalize=false;o.Font=Enum.Font.SourceSansBold;o.TextSize=15;o.TextColor3=c.text
            if class=='TextButton' then o.AutoButtonColor=false end
        end
        return o
    end
    local function button(text,x,y,w,fn)
        local b=item('TextButton',text,x,y,w,29,64)
        b.Text=text; b.Activated:Connect(fn)
        return b
    end
    local heading=item('TextLabel','Title',16,7,275,28,62,c.bg)
    heading.Text=caption;heading.TextXAlignment=Enum.TextXAlignment.Left
    button('×',306,6,30,close)
    local square=item('Frame','SaturationValue',16,43,320,142,62)
    local function fade(base,shade,rotation)
        local f=ui:make('Frame',{BackgroundColor3=shade,BorderSizePixel=0,Size=UDim2.fromScale(1,1),ZIndex=base.ZIndex+1},base)
        ui:make('UIGradient',{Rotation=rotation,Transparency=NumberSequence.new(0,1)},f)
        return f
    end
    fade(fade(square,white,0),black,270)
    local cursor=item('Frame','Sample',0,0,10,10,65,white,square)
    cursor.AnchorPoint=Vector2.new(.5,.5);ui:stroke(cursor,black)
    local hue=item('Frame','Hue',16,199,320,17,62,white)
    local rainbow={}
    for i=0,6 do rainbow[i+1]=ColorSequenceKeypoint.new(i/6,Color3.fromHSV(i/6,1,1)) end
    ui:make('UIGradient',{Color=ColorSequence.new(rainbow)},hue)
    local marker=item('Frame','HueHandle',0,0,5,23,64,white,hue)
    marker.AnchorPoint=Vector2.new(.5,.5);ui:stroke(marker,black)
    local field=item('TextBox','Hex',16,229,117,30,62)
    field.Font=Enum.Font.Code;field.ClearTextOnFocus=false
    local outline=ui:stroke(field)
    local old=item('TextButton','Original',144,229,44,30,62,Color3.fromHSV(h,s,v))
    local sample=item('Frame','Preview',188,229,44,30,62)
    local rgb=item('TextLabel','RGB',234,229,102,30,62,c.bg)
    rgb.Font=Enum.Font.Code;rgb.TextSize=13
    local function render(inherit)
        if ctx.popup~=layer then return end
        local color=Color3.fromHSV(h,s,v)
        draft=inherit and '' or hex(color)
        square.BackgroundColor3=Color3.fromHSV(h,1,1)
        cursor.Position=UDim2.fromScale(s,1-v); cursor.BackgroundColor3=color
        marker.Position=UDim2.fromScale(h,.5);sample.BackgroundColor3=color
        rgb.Text=string.format('%d %d %d',math.round(color.R*255),math.round(color.G*255),math.round(color.B*255))
        field.Text=hex(color);outline.Color=c.border
        if ctx.previewColor then ctx.previewColor(key,draft) end
    end
    local function choose(value)
        h,s,v=Color3.fromHex(value=='' and state:get('color') or value):ToHSV()
        render(value=='')
    end
    old.Activated:Connect(function() choose(original) end)
    local function readHex()
        local value=Picker.parse(field.Text)
        if not value then outline.Color=Color3.fromHex('ED5656');return false end
        if value~=hex(sample.BackgroundColor3) then choose(value) end
        field.Text=value;outline.Color=c.border;return true
    end
    field.FocusLost:Connect(function() if ctx.popup==layer then readHex() end end)
    local function surface(base,move)
        local hit=item('TextButton','Drag',0,0,0,0,66,nil,base)
        hit.Size=UDim2.fromScale(1,1); hit.BackgroundTransparency=1
        hit.InputBegan:Connect(function(i)
            if i.UserInputType~=Enum.UserInputType.MouseButton1 and i.UserInputType~=Enum.UserInputType.Touch then return end
            local function update(event)
                if ctx.popup~=layer then return end
                local a,b=base.AbsolutePosition,base.AbsoluteSize
                if b.X<=0 or b.Y<=0 then return end
                move(math.clamp((event.Position.X-a.X)/b.X,0,1),math.clamp((event.Position.Y-a.Y)/b.Y,0,1))
                render(false)
            end
            ctx.slider={input=i,move=update}
            update(i)
        end)
    end
    surface(square,function(x,y) s=x;v=1-y end)
    surface(hue,function(x) h=x end)
    for i,categoryName in ipairs(State.categories) do
        local value=State.defaults['espColor_'..categoryName]
        local chip=item('TextButton','Preset',16+(i-1)*32,271,29,24,62,Color3.fromHex(value))
        chip.Activated:Connect(function() choose(value) end)
    end
    local mode=item('TextLabel','Mode',16,296,320,20,62,c.bg)
    mode.TextColor3=c.muted;mode.TextSize=13;mode.TextXAlignment=Enum.TextXAlignment.Left
    if category then
        button('Общий',100,317,76,function() choose('') end)
        mode.Text='«Общий» связывает категорию с общим цветом ESP'
    elseif key=='textColor' then mode.Text='Применение отключит синхронизацию цвета текста'
    else mode.Text='Для всех целей отключи «Цвета по категориям»' end
    button('Сброс',16,317,78,function() choose(State.defaults[key]) end)
    button('Отмена',182,317,70,close)
    local apply=button('Принять',258,317,78,function()
        if ctx.popup~=layer or not readHex() then return end
        if key=='textColor' then state:set('syncColor',false) end
        if category and draft~='' then state:set('useCategoryColors',true) end
        state:set(key,draft);close()
    end)
    apply.BackgroundColor3=c.accent;apply.TextColor3=c.onAccent
    render(original=='')
end
return Picker
end
modules['UI'] = function()
local UI={}
local themes={
    Folio={'EEEAE0','FFFDF7','F1EFE8','E2E8EE','CAC6B9','202C3C','626B75','254B7C','315E92','233F65'},
    Signal={'0D100E','161B17','202720','303B2E','394337','E8F1DC','A5B49C','BCF958','D3FF90','B5F751'},
    Obsidian={'121214','1B1B1F','242428','303036','39393E','F2F0ED','ABA9B0','9D4048','B14953','F08A8A'},
    Graphite={'11151B','181E26','202934','293746','344458','E5EFF9','97ABC1','305D96','3A6EAB','90BDFF'},
    Lagoon={'0D1618','122326','193135','244247','315155','E6F4EF','99B9B9','176658','207B6B','68E0BD'},
}
local roles={'bg','secondary','surface','elevated','border','text','muted','accent','hover','line'}
local function palette(name)
    local colors={}
    for i,key in ipairs(roles) do colors[key]=Color3.fromHex(themes[name][i]) end
    colors.onAccent=Color3.fromHex(name=='Signal' and '132307' or 'FFFFFF')
    return colors
end
function UI.new(parent,state,context)
    local c=palette(state:get('skin'))
    local self={skinControls={},refreshers={},controls={},byKey={},colors=c,restColors=setmetatable({},{__mode='k'})}
    function self:applyTheme(name)
        local nextColors=palette(name)
        local function map(color)
            for key,value in pairs(c) do if key~='onAccent' and value==color then return nextColors[key] end end
            return color
        end
        for _,o in ipairs(parent:GetDescendants()) do
            if o:IsA('UIStroke') then o.Color=map(o.Color)
            elseif o:IsA('GuiObject') then
                if o.Name~='ColorSample' then o.BackgroundColor3=map(o.BackgroundColor3) end
                if o:IsA('TextLabel') or o:IsA('TextBox') or o:IsA('TextButton') then o.TextColor3=map(o.TextColor3) end
                if o.Name=='ControlRow' then o.Size=UDim2.new(1,0,0,name=='Graphite' and 30 or 36) end
            elseif o:IsA('UIListLayout') and o.Name=='ControlList' then
                o.Padding=UDim.new(0,name=='Graphite' and 2 or 6)
            end
        end
        for button,color in pairs(self.restColors) do self.restColors[button]=map(color) end
        for k,v in pairs(nextColors) do c[k]=v end
        for _,update in ipairs(self.skinControls) do update() end
    end
    function self:setButtonColor(button,color)
        self.restColors[button]=color; button.BackgroundColor3=color
    end
    function self:make(class,props,p)
        local o=Instance.new(class)
        for k,v in pairs(props) do o[k]=v end
        if p and p.Name=='SectionBody' and (class=='TextLabel' or class=='TextButton') then
            o.TextWrapped=true
            o.AutomaticSize=Enum.AutomaticSize.Y
        end
        o:SetAttribute('ObsidianOwned',true)
        o.Parent=p or parent; return o
    end
    function self:stroke(o,color) return self:make('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=color or c.border,Thickness=1},o) end
    function self:label(p,t,size)
        return self:make('TextLabel',{BackgroundTransparency=1,Text=t,TextColor3=c.text,TextSize=size or 13,Font=Enum.Font.SourceSans,TextXAlignment=Enum.TextXAlignment.Left,Size=UDim2.new(1,0,0,24),AutoLocalize=false},p)
    end
    function self:tip(o,t)
        context:connect(o.MouseEnter,function() context.tooltip.Text=t; context.tooltip.Visible=true end)
        context:connect(o.MouseLeave,function() context.tooltip.Visible=false end)
    end
    function self:button(p,t,fn,connectionScope)
        local events=connectionScope or context
        local b=self:make('TextButton',{Text=t,Font=Enum.Font.SourceSans,TextSize=14,TextColor3=c.text,BackgroundColor3=c.surface,AutoButtonColor=false,Size=UDim2.new(1,0,0,30),BorderSizePixel=0,AutoLocalize=false},p)
        self:stroke(b)
        local function hover() if b.Active then b.BackgroundColor3=self.restColors[b]==c.accent and c.hover or c.elevated end end
        local function rest() b.BackgroundColor3=self.restColors[b] or c.surface end
        events:connect(b.MouseEnter,hover)
        events:connect(b.MouseLeave,rest)
        events:connect(b.SelectionGained,hover)
        events:connect(b.SelectionLost,rest)
        events:connect(b.Activated,function() if b.Active then fn() end end)
        return b
    end
    function self:section(p,title)
        local group=self:make('Frame',{BackgroundTransparency=1,Size=UDim2.new(1,-12,0,0),AutomaticSize=Enum.AutomaticSize.Y},p)
        self:make('UIListLayout',{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},group)
        local box,open,header
        open=true
        header=self:button(group,'',function()
            open=not open
            box.Visible=open
            box.AutomaticSize=open and Enum.AutomaticSize.Y or Enum.AutomaticSize.None
            box.Size=UDim2.new(1,0,0,0)
            header.Text=(open and '    −    ' or '    +    ')..title
            context.tooltip.Visible=false
            context:closePopup()
        end)
        header.Text='    −    '..title
        header.Font=Enum.Font.SourceSansBold
        header.TextTruncate=Enum.TextTruncate.AtEnd
        self:setButtonColor(header,c.secondary)
        local stripe=self:make('Frame',{BackgroundColor3=c.line,BorderSizePixel=0,Size=UDim2.fromOffset(3,16),Position=UDim2.fromOffset(0,7)},header)
        header.TextXAlignment=Enum.TextXAlignment.Left
        header.LayoutOrder=0
        header.TextSize=13
        box=self:make('Frame',{Name='SectionBody',BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,LayoutOrder=1,ClipsDescendants=true},group)
        self:make('UIListLayout',{Name='ControlList',Padding=UDim.new(0,state:get('skin')=='Graphite' and 2 or 6),SortOrder=Enum.SortOrder.LayoutOrder},box)
        local rule=self:make('UIStroke',{Color=c.border,Thickness=1,Enabled=false},group)
        local inset=self:make('UIPadding',{},group)
        local function visible()
            local expanded=open or state:get('skin')=='Signal'
            box.Visible=expanded
            box.AutomaticSize=expanded and Enum.AutomaticSize.Y or Enum.AutomaticSize.None
            box.Size=UDim2.new(1,0,0,0)
        end
        local function format(skin,index)
            local folio=skin=='Folio'
            local signal=skin=='Signal'
            local margin=UDim.new(0,folio and 10 or 0)
            inset.PaddingLeft=margin;inset.PaddingRight=margin
            inset.PaddingTop=margin;inset.PaddingBottom=margin
            group.BackgroundColor3=c.secondary
            group.BackgroundTransparency=folio and 0 or 1
            rule.Enabled=folio;rule.Color=c.border
            stripe.Position=folio and UDim2.new(0,0,1,-2) or UDim2.fromOffset(0,7)
            stripe.Size=folio and UDim2.new(1,0,0,2) or UDim2.fromOffset(3,16)
            header.Active=not signal
            header.Font=signal and Enum.Font.Code or Enum.Font.SourceSansBold
            header.TextSize=folio and 15 or 13
            header.Size=UDim2.new(1,0,0,folio and 38 or 30)
            header.TextColor3=(folio or signal) and c.line or c.text
            header.TextWrapped=folio
            header.TextTruncate=folio and Enum.TextTruncate.None or Enum.TextTruncate.AtEnd
            visible()
            header.Text=signal and string.format('    %02d / %s',index,title) or (open and '    −    ' or '    +    ')..title
        end
        context:registerSection(p,group,title,format)
        return box
    end
    function self:row(p,title)
        local r=self:make('Frame',{Name='ControlRow',BackgroundTransparency=1,Size=UDim2.new(1,0,0,state:get('skin')=='Graphite' and 30 or 36)},p)
        local l=self:label(r,title,14); l.TextWrapped=true; l.Size=UDim2.new(0.52,-6,1,0)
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
        local thumb=self:make('Frame',{Name='Thumb',BorderSizePixel=0,BackgroundColor3=c.onAccent,Visible=false,Size=UDim2.fromOffset(16,16)},b)
        local function update()
            local on=state:get(key)
            local skin=state:get('skin')
            local folio=skin=='Folio'
            local signal=skin=='Signal'
            local width=folio and 46 or signal and 70 or checkbox and 28 or 80
            b.Size=UDim2.fromOffset(width,folio and 22 or 26)
            b.Position=UDim2.new(1,-width,.5,folio and -11 or -13)
            b.Font=signal and Enum.Font.Code or Enum.Font.SourceSans
            b.Text=folio and '' or signal and (on and '[ ON ]' or '[ -- ]') or on and (checkbox and '✓' or 'ВКЛ') or (checkbox and '' or 'ВЫКЛ')
            thumb.Visible=folio
            thumb.Position=UDim2.fromOffset(on and 27 or 3,3)
            thumb.BackgroundColor3=on and c.onAccent or c.muted
            self:setButtonColor(b,on and c.accent or c.surface)
            b.TextColor3=on and c.onAccent or c.text
        end
        self:bind(key,update)
        table.insert(self.skinControls,update)
        return b
    end
    function self:colorField(p,title,key)
        local _,right=self:row(p,title)
        local b=self:button(right,'',function() import('ColorPicker').open(context,state,title,key) end)
        b.Name='Choose_'..key;b.Font=Enum.Font.Code;b.TextSize=13
        b.Size=UDim2.new(1,0,0,28);b.Position=UDim2.fromOffset(0,3)
        local chip=self:make('Frame',{Name='ColorSample',BorderSizePixel=0,Size=UDim2.fromOffset(18,18),Position=UDim2.fromOffset(6,5)},b)
        self:stroke(chip)
        local function update()
            local value=state:get(key)
            chip.BackgroundColor3=Color3.fromHex(value=='' and state:get('color') or value)
            b.Text=value=='' and '   Общий' or '   '..value:upper()
        end
        self:bind(key,update)
        if key:sub(1,9)=='espColor_' then
            state:subscribe(function(k) if k=='color' and state:get(key)=='' then update() end end)
        end
        return b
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
        -- The numeric field is already visible.
    end
    function self:dropdown(p,title,key,options)
        local _,right=self:row(p,title)
        local b
        b=self:button(right,'',function()
            if context.popup then context:closePopup(); return end
            local menu=self:make('ScrollingFrame',{BackgroundColor3=c.secondary,BorderSizePixel=0,Size=UDim2.fromOffset(210,math.min(#options*30+8,240)),CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ZIndex=50},context.gui)
            menu.Position=UDim2.fromOffset(math.clamp(b.AbsolutePosition.X,0,context.viewport().X-210),math.clamp(b.AbsolutePosition.Y+28,0,context.viewport().Y-menu.Size.Y.Offset))
            self:stroke(menu); self:make('UIListLayout',{Padding=UDim.new(0,2)},menu); context.popup=menu
            for _,v in ipairs(options) do
                local item=self:button(menu,v,function() context:closePopup();state:set(key,v) end); item.ZIndex=51
            end
        end)
        b.Size=UDim2.new(1,0,0,28); b.Position=UDim2.fromOffset(0,3)
        self:bind(key,function() b.Text=tostring(state:get(key))..'  ▾' end)
        return b
    end
    function self:hotkey(p,title,key)
        local _,right=self:row(p,title)
        local function cancelCapture()
            if context.captureButton then context.captureButton.Text=state:get(context.captureKey) end
            context.captureButton=nil
            context.captureKey=nil
        end
        local b
        b=self:button(right,'',function()
            cancelCapture()
            context.captureKey=key
            context.captureButton=b
            b.Text='Нажми клавишу…'
        end)
        b.Size=UDim2.new(1,-68,0,30)
        local reset=self:button(right,'Сброс',function()
            cancelCapture()
            local value=key=='hotkey' and 'RightShift' or '—'
            local ok=pcall(function() state:set(key,value) end)
            if not ok then
                context.notice=key=='hotkey' and 'Освободи RightShift в разделе Бинды' or 'Не удалось сбросить клавишу'
                context.noticeUntil=os.clock()+4
            end
        end)
        reset.Size=UDim2.fromOffset(62,30)
        reset.Position=UDim2.new(1,-62,0,0)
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
    function self:release() release() end
    local function inside(o,p)
        if not o or not o.Parent or not o.Visible then return false end
        local pos,size=o.AbsolutePosition,o.AbsoluteSize
        return p.X>=pos.X and p.Y>=pos.Y and p.X<pos.X+size.X and p.Y<pos.Y+size.Y
    end
    function self:update(point)
        -- A locked cursor may start outside the window. Release it as soon
        -- as the menu opens, even if the pointer has not entered the panel.
        local visible=self.focused and ctx.gui.Enabled and ctx.window.Visible
        if not visible or game:GetService('GuiService').MenuIsOpen then release(); return end
        local hover=inside(ctx.window,point) or inside(ctx.popup,point)
        manage('MouseBehavior',Enum.MouseBehavior.Default)
        manage('MouseIconEnabled',not hover)
        self.hovering=hover; cursor.Visible=hover; cursor.Position=UDim2.fromOffset(point.X,point.Y)
    end
    local function visibilityChanged()
        if not ctx.gui.Enabled or not ctx.window.Visible then release()
        else self:update(input:GetMouseLocation()) end
    end
    ctx:connect(ctx.window:GetPropertyChangedSignal('Visible'),visibilityChanged)
    ctx:connect(ctx.gui:GetPropertyChangedSignal('Enabled'),visibilityChanged)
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
    function ctx:closePopup()
        if self.cancelPalette then self.cancelPalette()
        elseif self.popup then self.popup:Destroy();self.popup=nil end
        self.tooltip.Visible=false
    end
    function ctx:pruneConnections()
        local count=#self.connections; local live=0
        for i=1,count do local c=self.connections[i]; if c.Connected then live+=1; self.connections[live]=c end end
        for i=count,live+1,-1 do self.connections[i]=nil end
    end
    function ctx.viewport() local c=workspace.CurrentCamera; local v=c and c.ViewportSize or Vector2.new(1280,720); return Vector2.new(math.max(1,v.X),math.max(1,v.Y)) end
    local gui=Instance.new('ScreenGui'); gui.Name='CalamityObsidian'; gui.ResetOnSpawn=false; gui.DisplayOrder=3000; gui.IgnoreGuiInset=true; gui.AutoLocalize=false
    ctx.gui=gui; local ui=UI.new(gui,state,ctx); ctx.ui=ui
    local c=ui.colors
    local win=ui:make('Frame',{BackgroundColor3=c.bg,BorderSizePixel=0,ClipsDescendants=true},gui); ui:stroke(win)
    ctx.window=win
    ctx:connect(win:GetPropertyChangedSignal('Visible'),function()
        if not win.Visible and ctx.popup then ctx:closePopup() end
    end)
    local scale=ui:make('UIScale',{Scale=1},win)
    local bar=ui:make('Frame',{Size=UDim2.new(1,0,0,38),BackgroundColor3=c.secondary,BorderSizePixel=0},win)
    local title=ui:label(bar,'   OBSIDIAN    /    CALAMITY     1.8.6',15)
    title.Font=Enum.Font.SourceSansBold; title.TextColor3=c.line; title.Size=UDim2.fromOffset(268,38)
    local current=ui:label(bar,'',14)
    current.Position=UDim2.fromOffset(268,0); current.Size=UDim2.new(1,-368,1,0)
    current.TextXAlignment=Enum.TextXAlignment.Right; current.TextColor3=c.muted
    local drag=ui:make('TextButton',{Text='',BackgroundTransparency=1,Size=UDim2.new(1,-90,1,0)},bar)
    local hide=ui:button(bar,'—',function() win.Visible=false; if ctx.tooltip then ctx.tooltip.Visible=false end; ctx:closePopup() end); hide.Position=UDim2.new(1,-78,0,5); hide.Size=UDim2.fromOffset(32,28)
    local close=ui:button(bar,'×',function() if ctx.onClose then ctx.onClose() end end); close.Position=UDim2.new(1,-40,0,5); close.Size=UDim2.fromOffset(32,28)
    local order=import('State').tabs
    local sidebar=ui:make('ScrollingFrame',{BackgroundColor3=c.secondary,BorderSizePixel=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3},win)
    local grid=ui:make('UIGridLayout',{SortOrder=Enum.SortOrder.LayoutOrder,CellPadding=UDim2.fromOffset(4,4)},sidebar)
    ui:make('UIPadding',{PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,8),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},sidebar)
    local content=ui:make('Frame',{BackgroundTransparency=1},win)
    local pages,nav,layouts={},{},{}
    local indexOpen=false
    local function index(show)
        indexOpen=show and state:get('skin')=='Folio'
        sidebar.Visible=state:get('skin')~='Folio' or indexOpen
        content.Visible=not indexOpen
    end
    local browse=ui:button(bar,'Все разделы',function()
        ctx:closePopup()
        index(not indexOpen)
    end)
    browse.Position=UDim2.new(1,-225,0,5);browse.Size=UDim2.fromOffset(134,28);browse.ZIndex=4
    local function showSection(model)
        local signal=state:get('skin')=='Signal'
        for i,section in ipairs(model.sections) do
            local active=i==model.selected
            section.group.Visible=not signal or active
            ui:setButtonColor(section.jump,active and c.accent or c.bg)
            section.jump.TextColor3=active and c.onAccent or c.muted
        end
    end
    local function flow(model,skin,wide)
        local signal=skin=='Signal'
        local folio=skin=='Folio'
        local split=folio and wide and #model.sections>1
        if model.skin==skin and model.split==split and model.count==#model.sections then return end
        model.skin,model.split,model.count=skin,split,#model.sections
        model.page.CanvasPosition=Vector2.zero
        model.rail.Visible=signal and model.page.Visible
        local offset=signal and 202 or 0
        model.page.Position=UDim2.fromOffset(offset,0)
        model.page.Size=UDim2.new(1,-offset,1,0)
        model.left.Size=UDim2.new(split and .5 or 1,split and -10 or -4,0,0)
        model.right.Visible=split
        for i,section in ipairs(model.sections) do
            section.group.Parent=split and i%2==0 and model.right or model.left
            section.group.LayoutOrder=i
            section.format(skin,i)
        end
        showSection(model)
    end
    local wide=false
    function ctx:registerSection(page,group,caption,format)
        local model=layouts[page]
        if not model then return end
        local i=#model.sections+1
        local short=caption:match('^(.-)%s+/') or caption:match('^(.-) · ') or caption
        local jump=ui:button(model.rail,string.format('  %02d   %s',i,short),function()
            ctx:closePopup()
            model.selected=i
            page.CanvasPosition=Vector2.zero
            showSection(model)
        end)
        jump.Name='SectionLink';jump.LayoutOrder=i;jump.TextSize=13
        jump.Font=Enum.Font.SourceSansBold;jump.TextWrapped=true
        jump.TextXAlignment=Enum.TextXAlignment.Left;jump.Size=UDim2.new(1,-6,0,46)
        model.sections[i]={group=group,format=format,jump=jump}
        flow(model,state:get('skin'),wide)
    end
    local function arrange(w)
        local skin=state:get('skin')
        local top=skin=='Lagoon'
        local compact=skin=='Graphite'
        local folio=skin=='Folio'
        local signal=skin=='Signal'
        wide=w>=780
        local strip=top or signal
        local width=compact and 134 or 174
        local cols=folio and 3 or strip and math.min(#order,math.max(1,math.floor((w-16)/90))) or 1
        local height=strip and (12+math.ceil(#order/cols)*32) or 0
        local full=strip or folio
        sidebar.Position=signal and UDim2.new(0,0,1,-28-height) or UDim2.fromOffset(0,folio and 52 or 38)
        sidebar.Size=strip and UDim2.new(1,0,0,height) or folio and UDim2.new(1,0,1,-80) or UDim2.new(0,width,1,-66)
        grid.FillDirectionMaxCells=cols
        grid.CellSize=UDim2.fromOffset(math.floor(((full and w or width)-20-(cols-1)*4)/cols),folio and 55 or strip and 28 or compact and 26 or 32)
        local inset=full and 14 or width+14
        local y=folio and 62 or top and 48+height or 48
        content.Position=UDim2.fromOffset(inset,y)
        content.Size=UDim2.new(1,-inset-10,1,-y-38-(signal and height or 0))
        bar.Size=UDim2.new(1,0,0,folio and 52 or 38)
        title.Size=UDim2.fromOffset(268,folio and 52 or 38)
        title.Font=folio and Enum.Font.Antique or signal and Enum.Font.Code or Enum.Font.SourceSansBold
        title.TextSize=folio and 25 or signal and 16 or 15
        title.Text=folio and '  Obsidian    /    Folio' or signal and '  [ SIGNAL ]   OBSIDIAN' or '   OBSIDIAN    /    CALAMITY     1.8.6'
        title.TextColor3=c.line
        current.Size=UDim2.new(1,folio and -510 or -368,1,0)
        current.TextTruncate=Enum.TextTruncate.AtEnd
        browse.Visible=folio
        browse.Position=UDim2.new(1,-225,0,12)
        ui:setButtonColor(browse,c.accent);browse.TextColor3=c.onAccent
        for _,button in ipairs({hide,close}) do button.Position=UDim2.new(1,button.Position.X.Offset,0,folio and 12 or 5) end
        index(false)
        for _,model in pairs(layouts) do flow(model,skin,wide) end
        for name,b in pairs(nav) do
            b.Text=folio and string.format('   %02d     %s',b.LayoutOrder,name) or name
            b.TextSize=folio and 18 or signal and 13 or 14
            b.Font=signal and Enum.Font.Code or Enum.Font.SourceSansBold
            b.TextXAlignment=folio and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        end
    end
    local foot=ui:make('Frame',{Position=UDim2.new(0,0,1,-28),Size=UDim2.new(1,0,0,28),BackgroundColor3=c.secondary,BorderSizePixel=0},win)
    ctx.status=ui:label(foot,'   Загрузка…',12); ctx.status.Size=UDim2.new(1,-32,1,0)
    ctx.indicator=ui:make('Frame',{Size=UDim2.fromOffset(7,7),Position=UDim2.new(1,-38,0,10),BackgroundColor3=Color3.fromHex('C49A58'),BorderSizePixel=0},foot)
    ctx.tooltip=ui:make('TextLabel',{BackgroundColor3=c.elevated,TextColor3=c.text,TextSize=12,Font=Enum.Font.SourceSans,TextWrapped=true,Size=UDim2.fromOffset(300,44),Visible=false,ZIndex=100},gui); ui:stroke(ctx.tooltip)
    function ctx:tab(name)
        if pages[name] then return pages[name] end
        local page=ui:make('ScrollingFrame',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,Visible=false,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3},content)
        local function column(x,offset)
            local frame=ui:make('Frame',{Name='SectionColumn',BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.Y,Position=UDim2.new(x,offset,0,1),Size=UDim2.new(.5,-10,0,0)},page)
            ui:make('UIListLayout',{Padding=UDim.new(0,14),SortOrder=Enum.SortOrder.LayoutOrder},frame)
            ui:make('UIPadding',{PaddingBottom=UDim.new(0,16)},frame)
            return frame
        end
        local rail=ui:make('ScrollingFrame',{Name='SectionRail',BackgroundColor3=c.bg,BorderSizePixel=0,Visible=false,Size=UDim2.new(0,190,1,0),CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=2},content)
        ui:make('UIListLayout',{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},rail)
        layouts[page]={page=page,left=column(0,2),right=column(.5,6),rail=rail,sections={},selected=1}
        pages[name]=page
        local b=ui:button(sidebar,name,function() state:set('tab',name) end)
        nav[name]=b
        b.LayoutOrder=assert(table.find(order,name))
        b.Font=Enum.Font.SourceSansBold
        b.TextTruncate=Enum.TextTruncate.AtEnd
        return page
    end
    function ctx:select()
        current.Text=state:get('tab')..'     /     '..state:get('hotkey')
        ctx:closePopup()
        index(false)
        for name,page in pairs(pages) do
            page.Visible=name==state:get('tab')
            local model=layouts[page]
            model.rail.Visible=page.Visible and state:get('skin')=='Signal'
            ui:setButtonColor(nav[name],page.Visible and c.accent or c.surface)
            nav[name].TextColor3=page.Visible and c.onAccent or c.text
        end
    end
    function ctx:layout()
        local view=ctx.viewport(); local factor=math.min(1,view.X/660,view.Y/440)
        scale.Scale=factor
        local maxW,maxH=view.X/factor-16,view.Y/factor-16
        local w=math.clamp(state:get('width'),math.min(660,maxW),maxW)
        local h=math.clamp(state:get('height'),math.min(440,maxH),maxH)
        local x=math.clamp(state:get('x'),0,math.max(0,view.X-w*factor))
        local y=math.clamp(state:get('y'),0,math.max(0,view.Y-h*factor))
        arrange(w)
        win.Size=UDim2.fromOffset(w,h); win.Position=UDim2.fromOffset(x,y)
        ctx:closePopup()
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
        if ctx.cancelPalette then
            if i.KeyCode==Enum.KeyCode.Escape then ctx:closePopup();return end
            if i.KeyCode.Name~=state:get('hotkey') then return end
        end
        if ctx.captureKey then
            if i.KeyCode~=Enum.KeyCode.Escape and i.KeyCode~=Enum.KeyCode.Unknown then
                local name=i.KeyCode.Name
                if name=='Backspace' and ctx.captureKey~='hotkey' then name='—' end
                local ok=pcall(function() state:set(ctx.captureKey,name) end)
                if not ok then ctx.notice='Клавиша занята или зарезервирована';ctx.noticeUntil=os.clock()+4 end
            end
            if ctx.captureButton then ctx.captureButton.Text=state:get(ctx.captureKey) end
            ctx.captureKey=nil; ctx.captureButton=nil; return
        end
        if not processed and ctx.onFeature and not input:GetFocusedTextBox() then ctx.onFeature(i.KeyCode.Name) end
        if not input:GetFocusedTextBox() and i.KeyCode.Name==state:get('hotkey') and (not processed or i.KeyCode==Enum.KeyCode.RightShift) then
            win.Visible=not win.Visible; ctx.tooltip.Visible=false
            ctx:closePopup()
        end
    end
    ctx.onKeyEnded=function(i) held[i.KeyCode]=nil end
    ctx:connect(input.InputBegan,ctx.onKeyBegan)
    ctx:connect(input.InputEnded,ctx.onKeyEnded)
    ctx:connect(input.WindowFocusReleased,function() held={}; gesture=nil; ctx.slider=nil end)
    local lastView=Vector2.zero
    local pruneElapsed=0
    ctx:connect(game:GetService('RunService').Heartbeat,function(dt)
        local v=ctx.viewport(); if v~=lastView then lastView=v; ctx:layout() end
        pruneElapsed+=dt; if pruneElapsed>=5 then pruneElapsed=0; ctx:pruneConnections() end
    end)
    state:subscribe(function(k)
        if k=='skin' then
            ctx:closePopup()
            ui:applyTheme(state:get(k))
            sidebar.CanvasPosition=Vector2.zero
            ctx:layout()
        end
        if k=='tab' or k=='skin' or k=='hotkey' then ctx:select() end
    end)
    function ctx:destroy()
        ctx:closePopup()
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
Target.actionOriginal=setmetatable({},{__mode='k'})
Target.prompts=setmetatable({},{__mode='kv'})
Target.roots={
    {'Dropped','items'},{'HealthPacks','items'},{'PickupClient','items'},
    {'InventoryCurses','curses'},{'CursedOrbs','curses'},{'InventoryCurseBodies','curses'},
    {'Map.Setup.CurseSpawns','zones'},
}
Target.tags={InventoryCurse='curses',CursedOrb='curses',Shrine='shrines',MistGate='bossGates',Beast='curses'}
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
    for _,key in ipairs({'CurseName','DisplayName','KaisenName','Name','CurseUserName'}) do
        local v=o:GetAttribute(key); if type(v)=='string' and v~='' then return v end
    end
    local h=o:FindFirstChildWhichIsA('Humanoid')
    if h and h.DisplayName~='' then return h.DisplayName end
    return o.Name
end
-- Gate IDs and BossBack keys from v1304. Require a living rig, never a gate.
local bossIds={choso=true,hanami=true,jogo=true,naoya=true,yuta=true,toji=true}
function Target.isCurse(o)
    local faction=o:GetAttribute('Faction')
    local beast=o:GetAttribute('CurseBeast') or o:GetAttribute('Beast')
    return o:GetAttribute('Curse')==true or o:GetAttribute('CurseUser')==true
        or o:GetAttribute('CurseUserWild')==true or faction=='Curse' or faction=='CurseUser'
        or type(o:GetAttribute('CurseUserName'))=='string'
        or type(o:GetAttribute('CurseBeast'))=='string'
        or beast=='Serpent' or beast=='Centipede' or beast=='Mantis' or beast=='Spider' or beast=='FlyHead'
end
function Target.classify(o)
    if game.GameId~=Target.universeId then return nil end
    local rig=o:FindFirstChildWhichIsA('Humanoid')
    if rig and rig.Health>0 and o.Name~='MistGate' then
        local id=o:GetAttribute('Boss')
        local name=Target.name(o)
        if id==true or (type(id)=='string' and id~='') or bossIds[name:lower()] or bossIds[o.Name:lower()] then
            return 'bosses',name,'living rig / Boss or exact boss ID'
        end
    end
    for _,spec in ipairs(Target.roots) do
        local root=Target.resolve(spec[1])
        if root and o:IsDescendantOf(root) then return spec[2],Target.name(o),'container:'..spec[1] end
    end
    local collection=game:GetService('CollectionService')
    for tag,category in pairs(Target.tags) do
        if collection:HasTag(o,tag) then
            if tag=='Shrine' then return category,'Святилище · '..o.Name,'tag:Shrine' end
            if tag=='MistGate' then return category,'Вход · '..tostring(o:GetAttribute('Boss') or o.Name),'tag:MistGate' end
            if tag~='Beast' or not Target.isCurse(o) then return category,Target.name(o),'tag:'..tag end
        end
    end
    if Target.isCurse(o) then
        local beast=o:GetAttribute('CurseBeast') or o:GetAttribute('Beast')
        local name=Target.name(o)
        if type(beast)=='string' and beast~='' and name~=beast then name=name..' ['..beast..']' end
        return 'curses',name,'measured Curse / CurseUser / Faction / Beast'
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
            local action=Target.actionOriginal[p] or p.ActionText
            if names[action] then return 'items',names[action],'prompt:'..p.ActionText end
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
local names={shrines='Святилище',bossGates='Вход к боссу',bosses='Босс',players='Игрок',npc='NPC',hostile='Агро NPC',quest='Квест',items='Предмет',curses='Проклятие',zones='Место'}
function TargetPicker.new(parent,state,ctx,registry,selection)
    local ui=ctx.ui
    local section=ui:section(parent,'ВЫБОР КОНКРЕТНЫХ ЦЕЛЕЙ')
    ui:input(section,'Ник / имя цели','targetSearch',nil,true)
    ui:toggle(section,'Только выбранные','onlySelected',true)
    local picker={menu=nil,widgets={},opens=0}
    local owners={}
    local hint=ui:label(section,'',12)
    local trigger
    local function summary()
        local selected=0
        for _,v in pairs(state:get('selectedTargets')) do if v then selected+=1 end end
        if trigger then trigger.Text='Выбрать цели  ['..selected..']  v' end
        hint.Text=selected>0 and ('Выбрано: '..selected..' · категории и дальность действуют') or 'Открой список и отметь цели. Ввод имени необязателен.'
    end
    local function inside(o,p)
        if not o or not o.Parent or not o.Visible then return false end
        local pos,size=o.AbsolutePosition,o.AbsoluteSize
        return p.X>=pos.X and p.Y>=pos.Y and p.X<pos.X+size.X and p.Y<pos.Y+size.Y
    end
    local function detach(menu)
        local release=owners[menu]
        if release then owners[menu]=nil; release() end
        if ctx.popup==menu then ctx.popup=nil end
        if picker.menu==menu then
            picker.menu=nil; picker.widgets={}; picker.list=nil; picker.header=nil; picker.empty=nil; ctx.tooltip.Visible=false
        end
    end
    function picker.close()
        local menu=picker.menu
        if menu then detach(menu); menu:Destroy(); ctx:pruneConnections() end
    end
    local function updateChecks()
        for _,row in pairs(picker.widgets) do
            local selected=state:get('selectedTargets')[row.key]==true
            row.check.BackgroundColor3=selected and ui.colors.accent or ui.colors.bg
            row.mark.Text=selected and '✓' or ''
        end
        summary()
    end
    local function populate()
        if not picker.menu then summary(); return end
        local query=Selection.fold(state:get('targetSearch'))
        local rows,available={},{}
        local function matches(name,objectName)
            return query=='' or Selection.fold(name):find(query,1,true) or Selection.fold(objectName):find(query,1,true)
        end
        for object,target in pairs(registry.targets) do
            available[target.selectionKey]=true
            if matches(target.name,object.Name) then
                rows[#rows+1]={key=target.selectionKey,label=target.name..' / '..(names[target.category] or target.category),path=object:GetFullName(),group=target.category=='players' and 1 or 2}
            end
        end
        local players=game:GetService('Players')
        for _,player in ipairs(players:GetPlayers()) do
            local key=selection:key(nil,player)
            if not available[key] then
                local name=player.DisplayName..' (@'..player.Name..')'
                if matches(name,player.Name) then
                    local own=player==players.LocalPlayer
                    rows[#rows+1]={key=key,label=name..(own and ' / вы' or ' / не загружен'),path=own and 'Локальный персонаж исключён из ESP.' or ('Players.'..player.Name..' — координаты пока недоступны клиенту'),group=1,disabled=own}
                end
            end
        end
        table.sort(rows,function(a,b)
            if a.group~=b.group then return a.group<b.group end
            if a.label==b.label then return a.key<b.key end
            return a.label<b.label
        end)
        local keep={}
        for order,row in ipairs(rows) do
            keep[row.key]=true
            local widget=picker.widgets[row.key]
            if not widget then
                local key=row.key
                local rowConnections={}; local menuScope=picker.scope; local rowScope={}
                function rowScope:connect(signal,fn) local c=menuScope:connect(signal,fn); rowConnections[#rowConnections+1]=c; return c end
                local b=ui:button(picker.list,'',function() selection:toggle(key) end,rowScope)
                b.ZIndex=53; b.TextXAlignment=Enum.TextXAlignment.Left; b.TextTruncate=Enum.TextTruncate.AtEnd
                local check=ui:make('Frame',{Position=UDim2.fromOffset(7,8),Size=UDim2.fromOffset(14,14),BackgroundColor3=ui.colors.bg,BorderSizePixel=0,ZIndex=54},b)
                ui:stroke(check)
                local mark=ui:make('TextLabel',{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Text='',TextSize=14,Font=Enum.Font.SourceSansBold,TextColor3=ui.colors.text,ZIndex=55},check)
                local caption=ui:label(b,'',13)
                caption.Position=UDim2.fromOffset(30,0); caption.Size=UDim2.new(1,-40,1,0)
                caption.TextTruncate=Enum.TextTruncate.AtEnd; caption.ZIndex=54
                widget={caption=caption,button=b,check=check,mark=mark,key=key}; picker.widgets[key]=widget
                function widget.release() for _,c in ipairs(rowConnections) do c:Disconnect() end; table.clear(rowConnections) end
                rowScope:connect(b.MouseEnter,function() ctx.tooltip.Text=widget.tip or ''; ctx.tooltip.Visible=true end)
                rowScope:connect(b.MouseLeave,function() ctx.tooltip.Visible=false end)
            end
            widget.tip=row.path
            widget.caption.Text=row.label; widget.button.LayoutOrder=order
            widget.button.Active=not row.disabled; widget.button.Selectable=not row.disabled
            widget.caption.TextColor3=row.disabled and ui.colors.muted or ui.colors.text
        end
        for key,widget in pairs(picker.widgets) do
            if not keep[key] then widget.release(); widget.button:Destroy(); picker.widgets[key]=nil end
        end
        picker.empty.Visible=#rows==0
        picker.header.Text='  Игроки сервера / NPC / объекты · '..#rows
        picker.scope:prune(); ctx:pruneConnections()
        updateChecks()
    end
    function picker.open()
        if picker.menu then populate(); return end
        ctx:closePopup()
        local view=ctx.viewport()
        local width=math.max(1,math.min(460,view.X-16)); local height=math.max(1,math.min(340,view.Y-16))
        local pos=trigger.AbsolutePosition
        local x=math.clamp(pos.X,0,math.max(0,view.X-width))
        local y=pos.Y+trigger.AbsoluteSize.Y+4
        if y+height>view.Y then y=pos.Y-height-4 end
        y=math.clamp(y,0,math.max(0,view.Y-height))
        local menu=ui:make('Frame',{Name='TargetPickerPopup',Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(width,height),BackgroundColor3=ui.colors.secondary,BorderSizePixel=0,ClipsDescendants=true,ZIndex=50},ctx.gui)
        ui:stroke(menu); picker.menu=menu; ctx.popup=menu; picker.opens+=1
        local owned={}; local scope={}
        function scope:connect(signal,fn) local c=ctx:connect(signal,fn); owned[#owned+1]=c; return c end
        function scope:prune()
            local count=#owned; local live=0
            for i=1,count do if owned[i].Connected then live+=1; owned[live]=owned[i] end end
            for i=count,live+1,-1 do owned[i]=nil end
        end
        picker.scope=scope
        owners[menu]=function()
            picker.lastReleaseCount=#owned
            for _,c in ipairs(owned) do c:Disconnect() end
            local live=0; for _,c in ipairs(owned) do if c.Connected then live+=1 end end
            picker.lastReleaseConnected=live; table.clear(owned)
        end
        picker.header=ui:label(menu,'  Игроки сервера / NPC / объекты',13); picker.header.Size=UDim2.new(1,0,0,26); picker.header.ZIndex=51
        picker.list=ui:make('ScrollingFrame',{Name='TargetPickerList',Position=UDim2.fromOffset(4,28),Size=UDim2.new(1,-8,1,-32),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=3,ZIndex=52},menu)
        ui:make('UIListLayout',{Padding=UDim.new(0,3),SortOrder=Enum.SortOrder.LayoutOrder},picker.list)
        picker.empty=ui:label(picker.list,'Нет совпадений. Очисти поле поиска.'); picker.empty.ZIndex=53
        scope:connect(menu.Destroying,function()
            detach(menu)
            task.defer(function() if ctx.alive then ctx:pruneConnections() end end)
        end)
        populate()
    end
    trigger=ui:button(section,'Выбрать цели',function() if picker.menu then picker.close() else picker.open() end end)
    trigger.Name='TargetPickerTrigger'
    ui:button(section,'Снять выбор и показать все цели',function() selection:clear() end)
    function picker.refresh() populate() end
    state:subscribe(function(key)
        if key=='targetSearch' then populate()
        elseif key=='selectedTargets' or key=='onlySelected' then updateChecks() end
    end)
    local elapsed=0
    ctx:connect(game:GetService('RunService').Heartbeat,function(dt)
        if not picker.menu then return end
        elapsed+=dt; if elapsed>=1 then elapsed=0; populate() end
    end)
    ctx:connect(game:GetService('UserInputService').InputBegan,function(input)
        if not picker.menu then return end
        if input.UserInputType==Enum.UserInputType.Keyboard and input.KeyCode==Enum.KeyCode.Escape then picker.close()
        elseif input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
            local p=Vector2.new(input.Position.X,input.Position.Y)
            if not inside(picker.menu,p) and not inside(trigger,p) then picker.close() end
        end
    end)
    summary()
    return picker
end
return TargetPicker

end
modules['Registry'] = function()
local Target=import('Target')
local Registry={}
Registry.categories={'items','quest','npc','hostile','bosses','curses','zones','shrines','bossGates'}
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
        if o:IsA('Humanoid') or o:IsA('AnimationController') then o=o.Parent
        elseif o:IsA('ProximityPrompt') then
            local prompt=o
            o=Target.promptOwner(o)
            if o then Target.prompts[o]=prompt end
        end
        -- Creature visuals may have their own AnimationController below the real actor.
        local entities=Target.resolve('World.Entities')
        if o and entities and o:IsDescendantOf(entities) then
            local actor=o
            while actor.Parent and actor.Parent~=entities do actor=actor.Parent end
            if actor:IsA('Model') and actor.Parent==entities then o=actor end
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
                if o:IsA('Humanoid') or o:IsA('AnimationController') or o:IsA('ProximityPrompt') or o:IsA('Tool') then candidate(o) end
                local bindings=state:get('bindings')
                if next(bindings) and bindings[o:GetFullName()] then candidate(o) end
                if o:IsA('Model') or o:IsA('BasePart') then
                    if roots[o.Parent] then candidate(o) end
                end
                if o:IsA('Model') and Target.isCurse(o) then candidate(o) end
                if i%800==0 then task.wait() end
            end
            self.scanning=false; self.lastScanSeconds=os.clock()-started
        end)
    end
    function self:position(o)
        local gate=o:GetAttribute('Center')
        if o.Name=='MistGate' and typeof(gate)=='Vector3' then return gate end
        if o:IsA('Model') then return o:GetPivot().Position end
        if o:IsA('BasePart') then return o.Position end
        local part=o:FindFirstChildWhichIsA('BasePart',true); return part and part.Position
    end
    function self:bounds(o)
        local gate=o:GetAttribute('Center')
        -- Empty MistGate models have a misleading origin at 0,0,0; use replicated Center.
        if o.Name=='MistGate' and typeof(gate)=='Vector3' then return CFrame.new(gate),Vector3.new(2,2,2) end
        if o:IsA('Model') then return o:GetBoundingBox() end
        if o:IsA('BasePart') then return o.CFrame,o.Size end
        local part=o:FindFirstChildWhichIsA('BasePart',true)
        if part then return part.CFrame,part.Size end
    end
    function self:update()
        refreshRoots()
        local entities=Target.resolve('World.Entities')
        if entities then for _,o in ipairs(entities:GetChildren()) do if o:IsA('Model') then candidate(o) end end end
        local targets={}
        for _,p in ipairs(players:GetPlayers()) do
            if p~=players.LocalPlayer and p.Character and p.Character.Parent then targets[p.Character]={category='players',level=p:GetAttribute('Level'),name=p.DisplayName..' (@'..p.Name..')',selectionKey=selection:key(p.Character,p)} end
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
        self.targets=targets; self.count=0
        for object,target in pairs(targets) do target.humanoid=object:FindFirstChildWhichIsA('Humanoid') or (target.category~='players' and target.category~='items' and target.category~='zones' and object:FindFirstChildWhichIsA('Humanoid',true)); self.count+=1 end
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
        if o:IsA('Humanoid') or o:IsA('AnimationController') or o:IsA('ProximityPrompt') or o:IsA('Tool') or (next(bindings) and bindings[o:GetFullName()]) then candidate(o) end
        if o:IsA('Folder') or o:IsA('Configuration') then refreshRoots() end
        if roots[o.Parent] then candidate(o) end
        if o:IsA('Model') then task.defer(function() if self.alive and o.Parent and Target.isCurse(o) then candidate(o) end end) end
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
modules['Nameplate'] = function()
local Plate={}
local textService=game:GetService('TextService')
local measureArea=Vector2.new(8192,512)
local dark=Color3.fromHex('0D1016')
local light=Color3.fromHex('F3F6FA')
local function label(panel,name)
    local line=Instance.new('TextLabel')
    line.Name=name;line:SetAttribute('ObsidianOwned',true);line.AutoLocalize=false
    line.BackgroundTransparency=1;line.BorderSizePixel=0;line.Text='';line.TextStrokeTransparency=1
    line.TextWrapped=false;line.TextTruncate=Enum.TextTruncate.AtEnd
    line.TextXAlignment=Enum.TextXAlignment.Center;line.ZIndex=5
    line.Parent=panel
    return line
end
local function newOutline(line)
    local stroke=Instance.new('UIStroke')
    stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Contextual
    stroke.Enabled=false;stroke.Parent=line
    return stroke
end
function Plate.new(parent)
    local panel=Instance.new('Frame')
    panel.Name='ESPInfo';panel.Visible=false;panel.BorderSizePixel=0;panel.ZIndex=4
    panel.BackgroundColor3=dark;panel.Parent=parent
    local stripe=Instance.new('Frame')
    stripe.Name='Category';stripe.BorderSizePixel=0;stripe.ZIndex=5
    stripe.Size=UDim2.new(0,2,1,0);stripe.Parent=panel
    local title,detail=label(panel,'Title'),label(panel,'Details')
    return {panel=panel,stripe=stripe,title=title,detail=detail,
        outlines={newOutline(title),newOutline(detail)}}
end
function Plate.style(p,style,tint)
    local ink=style.syncColor and tint or style.textColor
    local pale=ink.R*.299+ink.G*.587+ink.B*.114<.47
    p.panel.BackgroundColor3=pale and light or dark
    p.panel.BackgroundTransparency=1-style.opacity/100
    p.stripe.BackgroundColor3=tint;p.stripe.Visible=style.opacity>0
    p.title.TextColor3=ink;p.detail.TextColor3=ink
    local outline=pale and light or dark
    for _,stroke in ipairs(p.outlines) do
        stroke.Color=outline
        stroke.Thickness=style.outlineWidth
        stroke.Transparency=1-style.outlineOpacity/100
        stroke.Enabled=style.outline and style.outlineOpacity>0
    end
    if p.font~=style.font or p.size~=style.fontSize then
        p.font=style.font;p.size=style.fontSize;p.reflow=true
        p.title.Font=p.font;p.detail.Font=p.font
        p.title.TextSize=p.size+1;p.detail.TextSize=p.size
    end
end
local function measure(text,size,font)
    if text=='' then return 0 end
    return textService:GetTextSize(text,size,font,measureArea).X
end
local function layout(p,title,details,sample)
    if p.title.Text~=title then p.title.Text=title end
    if p.detail.Text~=details then p.detail.Text=details end
    p.empty=title=='' and details==''
    if p.empty then Plate.hide(p);return end
    if p.measuredTitle==title and p.sample==sample and not p.reflow then return end
    p.measuredTitle=title;p.sample=sample;p.reflow=false
    local first=title~='' and p.size+5 or 0
    local second=details~='' and p.size+4 or 0
    p.title.Visible=first>0;p.detail.Visible=second>0
    p.title.Position=UDim2.fromOffset(9,3);p.title.Size=UDim2.new(1,-16,0,first)
    p.detail.Position=UDim2.fromOffset(9,3+first);p.detail.Size=UDim2.new(1,-16,0,second)
    p.height=first+second+6
    p.width=math.ceil(math.max(measure(title,p.size+1,p.font),measure(sample,p.size,p.font),38))+22
end
function Plate.hide(p)
    if p.panel.Visible then p.panel.Visible=false end
    p.x=nil;p.y=nil;p.studs=nil
end
function Plate.update(p,name,level,distance,health,status,now)
    -- Hysteresis avoids flipping a distance digit at a half-stud boundary.
    if distance then
        if not p.studs or math.abs(distance-p.studs)>12 or (now>=p.nextDistance and math.abs(distance-p.studs)>.75) then
            p.studs=math.round(distance);p.nextDistance=now+.12
        end
    else p.studs=nil end
    if not p.reflow and p.name==name and p.level==level and p.lastDistance==p.studs and p.health==health and p.status==status then return end
    p.name=name;p.level=level;p.lastDistance=p.studs;p.health=health;p.status=status
    local title=name or ''
    if level then title=title..(title~='' and '   ' or '')..'Ур. '..tostring(level) end
    local details=health or status or ''
    local sample=details
    if health then
        -- Reserve enough space for full HP, even while a hit changes the digit count.
        local current,maximum=health:match('HP (%d+) / (%d+)')
        if maximum then
            local digits=string.rep('8',math.max(#current,#maximum))
            sample='HP '..digits..' / '..digits
        end
    end
    if p.studs then
        local suffix=details~='' and '   ·   ' or ''
        local prefix=status and '~' or ''
        details=prefix..tostring(p.studs)..' st'..suffix..details
        sample=prefix..'88888 st'..suffix..sample
    end
    layout(p,title,details,sample)
end
function Plate.anchor(p,part,cf,size,humanoid)
    if part and part.Parent then
        if p.part~=part then
            -- The animated bounding box includes limbs, weapons and temporary effects.
            local model=part.Parent
            local hip=humanoid and humanoid.HipHeight or 0
            if hip<=0 then
                local leg=model:FindFirstChild('Left Leg')
                if leg and leg:IsA('BasePart') then hip=leg.Size.Y end
            end
            local half=part.Size.Y*.5
            local head=model:FindFirstChild('Head')
            p.below=hip>0 and hip+half or math.max(half,size.Y*.5)
            p.above=head and head:IsA('BasePart') and math.max(half,head.Position.Y-part.Position.Y+head.Size.Y*.5) or p.below
            p.radius=math.max(part.Size.X,part.Size.Z)*.5
            p.part=part;p.x=nil
        end
        p.point=nil
    else
        p.part=nil;p.point=cf.Position
        p.above=size.Y*.5;p.below=p.above;p.radius=math.max(size.X,size.Z)*.5
    end
end
function Plate.axes(slot)
    return (slot-1)%3-1,math.floor((slot-1)/3)-1
end
function Plate.place(x,y,width,height,view,ax,ay,ox,oy)
    local left=x+(ax-1)*width*.5+ax*7+ox
    local top=y+(ay-1)*height*.5+ay*6+oy
    return math.clamp(math.round(left),4,view.X-width-4),math.clamp(math.round(top),4,view.Y-height-4),left,top
end
function Plate.follow(x,y,tx,ty,dt,ms)
    if not x or ms<=0 or dt>.15 then return tx,ty end
    local dx,dy=tx-x,ty-y
    local d2=dx*dx+dy*dy
    if d2>80*80 then return tx,ty end
    -- Time-based smoothing with a bounded trail on fast camera pans.
    local remain=math.exp(-dt*1000/ms)
    if d2>36 then remain=math.min(remain,6/math.sqrt(d2)) end
    return tx-dx*remain,ty-dy*remain
end
function Plate.move(p,camera,view,dt,style)
    if p.empty then return end
    local point=p.point
    if p.part and p.part.Parent then point=p.part.Position end
    if not point or view.X<20 or view.Y<p.height+8 then Plate.hide(p);return end
    local ax,ay=style.ax,style.ay
    if p.above then
        if ay~=0 then point+=Vector3.new(0,ay<0 and p.above or -p.below,0) end
        if ax~=0 then point+=camera.CFrame.RightVector*(ax*p.radius) end
    end
    local pos=camera:WorldToViewportPoint(point)
    if not (pos.Z>.05 and math.abs(pos.X)<1e7 and math.abs(pos.Y)<1e7) then Plate.hide(p);return end
    -- Keep the label readable if just its anchor crosses the edge of the screen.
    if pos.X<0 or pos.X>view.X or pos.Y<0 or pos.Y>view.Y then
        local center=p.part and p.part.Position or p.point
        local _,visible=camera:WorldToViewportPoint(center)
        if not visible then Plate.hide(p);return end
    end
    local width=math.min(p.width,view.X-8)
    if width~=p.lastWidth or p.height~=p.lastHeight then
        p.panel.Size=UDim2.fromOffset(width,p.height)
        p.lastWidth=width;p.lastHeight=p.height
    end
    if p.slot~=style.slot then p.x=nil;p.slot=style.slot end
    p.x,p.y=Plate.follow(p.x,p.y,pos.X,pos.Y,dt,style.smooth)
    local x,y,desiredX,desiredY=Plate.place(p.x,p.y,width,p.height,view,ax,ay,style.ox,style.oy)
    -- Do not alternate adjacent pixels when a stationary projection straddles a rounding boundary.
    if style.smooth>0 and p.panel.Visible and p.left then
        if math.abs(desiredX-p.left)<.75 and p.left+width<=view.X-4 then x=p.left end
        if math.abs(desiredY-p.top)<.75 and p.top+p.height<=view.Y-4 then y=p.top end
    end
    if x~=p.left or y~=p.top then
        p.panel.Position=UDim2.fromOffset(x,y);p.left=x;p.top=y
    end
    if not p.panel.Visible then p.panel.Visible=true end
end
function Plate.controls(ui,section,state)
    local caption=ui:label(section,'Положение плашки относительно цели',14)
    caption.Font=Enum.Font.SourceSansBold
    local grid=ui:make('Frame',{Name='PlatePositions',BackgroundTransparency=1,Size=UDim2.new(1,0,0,98)},section)
    local names={'Сверху слева','Сверху','Сверху справа','Слева','По центру','Справа','Снизу слева','Снизу','Снизу справа'}
    local buttons={}
    for i,name in ipairs(names) do
        local col,row=Plate.axes(i)
        local b=ui:button(grid,name,function() state:set('espPlateSlot',i) end)
        b.Size=UDim2.new(1/3,-4,0,30);b.Position=UDim2.new((col+1)/3,2,0,(row+1)*34)
        b.TextWrapped=true;b.TextSize=13
        buttons[i]=b
    end
    local function refresh()
        for i,b in ipairs(buttons) do
            local selected=i==state:get('espPlateSlot')
            ui:setButtonColor(b,selected and ui.colors.accent or ui.colors.surface)
            b.TextColor3=selected and ui.colors.onAccent or ui.colors.text
        end
    end
    ui:bind('espPlateSlot',refresh)
    table.insert(ui.skinControls,refresh)
    ui:slider(section,'Сдвиг по X, пикс.','espPlateX',-300,300,1)
    ui:slider(section,'Сдвиг по Y, пикс.','espPlateY',-300,300,1)
    ui:button(section,'Вернуть вниз по центру',function()
        state:set('espPlateSlot',8);state:set('espPlateX',0);state:set('espPlateY',0)
    end)
    ui:slider(section,'Плавность, мс','espPlateSmooth',0,150,5)
    ui:toggle(section,'Фон плашки','espPlateBackground')
    ui:slider(section,'Непрозрачность фона, %','espPlateOpacity',0,100,5)
    ui:toggle(section,'Обводка текста','espPlateOutline')
    ui:slider(section,'Толщина обводки, пикс.','espOutlineWidth',1,3,1)
    ui:slider(section,'Непрозрачность обводки, %','espOutlineOpacity',0,100,5)
end
return Plate
end
modules['ESP'] = function()
local ESP={}
local Plate=import('Nameplate')
function ESP.playerRoot(character)
    if not character or not character.Parent then return nil end
    local root=character:FindFirstChild('HumanoidRootPart')
    if not root then
        local h=character:FindFirstChildOfClass('Humanoid')
        root=(h and h.RootPart) or character.PrimaryPart
    end
    return root and root:IsA('BasePart') and root:IsDescendantOf(character) and root or nil
end
local corners={}
for x=-1,1,2 do for y=-1,1,2 do for z=-1,1,2 do corners[#corners+1]=Vector3.new(x,y,z) end end end
function ESP.healthText(current,maximum)
    if type(current)~='number' or type(maximum)~='number' or current~=current or maximum~=maximum or math.abs(current)==math.huge or math.abs(maximum)==math.huge then return nil end
    return string.format('HP %.0f / %.0f',current,maximum)
end
function ESP.new(state,ctx,registry,selection)
    local self={entries={},visible=0,elapsed=0,errors=0,performance={frames=0,seconds=0,maxSeconds=0}}
    local players=game:GetService('Players')
    local root=Instance.new('ScreenGui'); root.Name='ObsidianESP'; root.IgnoreGuiInset=true; root.ResetOnSpawn=false; root.DisplayOrder=2900; root.Parent=ctx.gui.Parent
    local highlights=Instance.new('Folder'); highlights.Name='ObsidianLocalHighlights'; highlights.Parent=workspace
    local style,revision,plates={},0,{}
    local styleKeys={espPlateBackground=true,espPlateOutline=true,espOutlineWidth=true,espOutlineOpacity=true,
        espPlateOpacity=true,useCategoryColors=true,color=true,textColor=true,syncColor=true,thickness=true,style=true,fill=true,font=true,fontSize=true,names=true,distances=true,levels=true,health=true,healthBar=true}
    local function placement()
        local v=state.values
        style.slot=v.espPlateSlot
        style.ax,style.ay=Plate.axes(style.slot)
        style.ox,style.oy=v.espPlateX,v.espPlateY
        style.smooth=v.espPlateSmooth
    end
    placement()
    state:subscribe(function(k)
        if k:sub(1,8)=='espPlate' then placement() end
    end)
    local function refreshStyle()
        local v=state.values
        style.opacity=v.espPlateBackground and v.espPlateOpacity or 0
        style.outline=v.espPlateOutline
        style.outlineWidth=v.espOutlineWidth
        style.outlineOpacity=v.espOutlineOpacity
        local ok,tint=pcall(Color3.fromHex,v.color); style.color=ok and tint or Color3.fromHex('B65353')
        local textOK,textColor=pcall(Color3.fromHex,v.textColor); style.textColor=v.syncColor and style.color or (textOK and textColor or Color3.new(1,1,1))
        style.thickness=math.clamp(v.thickness,1,6); style.mode=v.style
        style.fill=math.clamp(v.fill,0,1); style.font=Enum.Font[v.font] or Enum.Font.Code; style.fontSize=math.clamp(v.fontSize,10,30)
        style.names=v.names; style.distances=v.distances; style.health=v.health; style.levels=v.levels
        style.healthBar=v.healthBar; style.categoryColors={}; style.syncColor=v.syncColor
        for key,value in pairs(v) do if v.useCategoryColors and key:sub(1,9)=='espColor_' and value~='' then local valid,c=pcall(Color3.fromHex,value); if valid then style.categoryColors[key:sub(10)]=c end end end
        revision+=1
    end
    -- Preview never enters the profile or schedules an autosave.
    function ctx.previewColor(key,value)
        if not key then refreshStyle();return end
        if key=='color' then style.color=Color3.fromHex(value)
        elseif key=='textColor' then style.syncColor=false;style.textColor=Color3.fromHex(value)
        else style.categoryColors[key:sub(10)]=value~='' and Color3.fromHex(value) or nil end
        revision+=1
    end
    refreshStyle()
    state:subscribe(function(key) if styleKeys[key] or key:sub(1,9)=='espColor_' then refreshStyle() end end)
    local function remove(o)
        local e=self.entries[o]
        if e then e.plate.panel:Destroy();e.frame:Destroy(); if e.highlight then e.highlight:Destroy() end; self.entries[o]=nil end
    end
    local function entry(o)
        local e=self.entries[o]; if e then return e end
        local frame=Instance.new('Frame'); frame.BackgroundTransparency=1; frame.BorderSizePixel=0; frame.Visible=false; frame.Parent=root
        local lines,geometry={},{}
        for i=1,8 do local l=Instance.new('Frame'); l.BorderSizePixel=0; l.Parent=frame; lines[i]=l; geometry[i]={} end
        local bar=Instance.new('Frame'); bar.BackgroundColor3=Color3.fromHex('151515'); bar.BorderSizePixel=0; bar.Position=UDim2.fromOffset(-7,0); bar.Size=UDim2.new(0,4,1,0); bar.Visible=false; bar.Parent=frame
        local hp=Instance.new('Frame'); hp.BorderSizePixel=0; hp.AnchorPoint=Vector2.new(0,1); hp.Position=UDim2.fromScale(0,1); hp.Size=UDim2.fromScale(1,1); hp.Parent=bar
        e={frame=frame,plate=Plate.new(root),lines=lines,geometry=geometry,bar=bar,hp=hp,revision=-1,shown=false}
        self.entries[o]=e; return e
    end
    local function hide(e)
        if e.shown then
            Plate.hide(e.plate)
            e.frame.Visible=false; if e.highlight then e.highlight.Enabled=false end
            e.shown=false
        end
    end
    local function applyStyle(o,e,marker,category)
        if e.revision==revision and e.marker==marker and e.category==category then return end; e.marker=marker; e.category=category
        local tint=style.categoryColors[category] or style.color
        for _,line in ipairs(e.lines) do line.Visible=marker or style.mode~='Highlight'; line.BackgroundColor3=tint end
        if style.mode=='Highlight' and not marker and not e.highlight then
            local h=Instance.new('Highlight'); h.Enabled=false; h.Adornee=o:IsA('Tool') and o:FindFirstChildWhichIsA('BasePart',true) or o
            h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop; h.Parent=highlights; e.highlight=h
        end
        if e.highlight then
            e.highlight.FillColor=tint; e.highlight.OutlineColor=tint; e.highlight.FillTransparency=style.fill
            e.highlight.Enabled=e.shown and style.mode=='Highlight' and not marker
        end
        Plate.style(e.plate,style,tint)
        e.revision=revision;e.lastW=nil
    end
    local function rect(e,index,x,y,w,h)
        local previous=e.geometry[index]; local line=e.lines[index]
        if previous.x~=x or previous.y~=y then line.Position=UDim2.fromOffset(x,y); previous.x=x; previous.y=y end
        if previous.w~=w or previous.h~=h then line.Size=UDim2.fromOffset(w,h); previous.w=w; previous.h=h end
    end
    local frameNumber=0
    local distant={}
    local function sampleFar(player,now)
        local value=player:GetAttribute('PartyPos')
        local party=player:GetAttribute('Party')
        if not party or typeof(value)~='Vector3' or value.X~=value.X or value.Y~=value.Y or value.Z~=value.Z or value.Magnitude>1e7 then distant[player]=nil; return nil end
        local prior=distant[player]
        if not prior or prior.pos~=value or prior.party~=party then prior={pos=value,seen=now,party=party}; distant[player]=prior end
        return prior.pos,now-prior.seen
    end
    local function draw(o,target,camera,origin,viewport,maxDistance,values,now)
        if not values.enabled or not values[target.category] then if self.entries[o] then remove(o) end; return end
        if not selection:allows(target) then return end
        local humanoid=target.humanoid
        local part=humanoid and humanoid.RootPart
        if target.category=='players' then
            part=ESP.playerRoot(o)
            if not part then return end
        end
        local cf,size=registry:bounds(o); if not cf then return end
        local distance=(cf.Position-origin).Magnitude
        if distance>maxDistance then return end
        local minX,minY,maxX,maxY=math.huge,math.huge,-math.huge,-math.huge
        for _,sign in ipairs(corners) do
            local p=camera:WorldToViewportPoint(cf:PointToWorldSpace(size*sign/2))
            if p.Z<=0.05 then return end
            minX=math.min(minX,p.X); minY=math.min(minY,p.Y); maxX=math.max(maxX,p.X); maxY=math.max(maxY,p.Y)
        end
        if maxX<0 or maxY<0 or minX>viewport.X or minY>viewport.Y then return end
        minX=math.floor(minX+.5); minY=math.floor(minY+.5); maxX=math.floor(maxX+.5); maxY=math.floor(maxY+.5)
        local w,h=maxX-minX,maxY-minY
        if w<1 then minX=(minX+maxX)/2-0.5; w=1 end
        if h<1 then minY=(minY+maxY)/2-0.5; h=1 end
        local e=entry(o); applyStyle(o,e,target.category=='bossGates',target.category); e.seen=frameNumber
        if e.x~=minX or e.y~=minY then e.frame.Position=UDim2.fromOffset(minX,minY); e.x=minX; e.y=minY end
        if e.w~=w or e.h~=h then e.frame.Size=UDim2.fromOffset(w,h); e.w=w; e.h=h end
        if (style.mode~='Highlight' or e.marker) and (e.lastW~=w or e.lastH~=h) then
            local t=style.thickness; local lx=style.mode=='Box' and w or w*0.24; local ly=style.mode=='Box' and h or h*0.24
            rect(e,1,0,0,lx,t); rect(e,2,w-lx,0,lx,t)
            rect(e,3,0,h-t,lx,t); rect(e,4,w-lx,h-t,lx,t)
            rect(e,5,0,0,t,ly); rect(e,6,0,h-ly,t,ly)
            rect(e,7,w-t,0,t,ly); rect(e,8,w-t,h-ly,t,ly)
            e.lastW=w; e.lastH=h
        end
        local level=style.levels and type(target.level)=='number' and target.level or nil
        local healthText
        local ratio=style.healthBar and humanoid and humanoid.Parent and humanoid.MaxHealth>0 and math.clamp(humanoid.Health/humanoid.MaxHealth,0,1) or nil
        if e.bar.Visible~=(ratio~=nil) then e.bar.Visible=ratio~=nil end
        if ratio and ratio~=e.ratio then e.ratio=ratio; e.hp.Size=UDim2.fromScale(1,ratio); e.hp.BackgroundColor3=Color3.fromRGB(math.floor(220*(1-ratio)+35),math.floor(45+190*ratio),65) end
        if style.health and humanoid and humanoid.Parent then healthText=ESP.healthText(humanoid.Health,humanoid.MaxHealth) end
        local p=e.plate
        Plate.anchor(p,part,cf,size,humanoid)
        local labelDistance=style.distances and (part and (part.Position-origin).Magnitude or distance) or nil
        Plate.update(p,style.names and target.name or nil,level,labelDistance,healthText,nil,now)
        if not p.empty then plates[#plates+1]=p end
        if not e.shown then
            e.frame.Visible=true; if e.highlight then e.highlight.Enabled=style.mode=='Highlight' and not e.marker end; e.shown=true
        end
        self.visible+=1
    end
    local function drawFar(player,pos,age,camera,origin,viewport,maxDistance,now)
        if not selection:allows({selectionKey=selection:key(player,player),category='players'}) then return end
        local distance=(pos-origin).Magnitude
        if distance>maxDistance then return end
        local screen=camera:WorldToViewportPoint(pos)
        if screen.Z<=0.05 or screen.X<0 or screen.Y<0 or screen.X>viewport.X or screen.Y>viewport.Y then return end
        local e=entry(player)
        applyStyle(player,e,true,'players')
        e.seen=frameNumber
        local x,y=math.floor(screen.X+.5)-4,math.floor(screen.Y+.5)-4
        if e.x~=x or e.y~=y then e.frame.Position=UDim2.fromOffset(x,y); e.x=x;e.y=y end
        if e.w~=8 or e.h~=8 then e.frame.Size=UDim2.fromOffset(8,8);e.w=8;e.h=8 end
        if e.lastW~=8 or e.lastH~=8 then
            local t=math.min(2,style.thickness)
            rect(e,1,0,0,8,t);rect(e,2,0,8-t,8,t)
            rect(e,3,0,0,t,8);rect(e,4,8-t,0,t,8)
            for i=5,8 do e.lines[i].Visible=false end
            for i=1,4 do e.lines[i].Visible=true end
            e.lastW=8;e.lastH=8
        end
        e.bar.Visible=false
        local p=e.plate
        p.point=pos
        local title=style.names and player.DisplayName..' (@'..player.Name..')' or nil
        Plate.update(p,title,nil,style.distances and distance or nil,nil,age>20 and 'Последняя позиция' or 'PartyPos · приблизительно',now)
        if not p.empty then plates[#plates+1]=p end
        if not e.shown then e.frame.Visible=true;e.shown=true end
        self.visible+=1
    end
    local function collect(camera,started)
        table.clear(plates)
        local character=players.LocalPlayer.Character
        local part=character and character:FindFirstChild('HumanoidRootPart')
        local origin=part and part.Position or camera.CFrame.Position
        local viewport=camera.ViewportSize; local values=state.values; local maxDistance=math.max(0,values.distance)
        frameNumber+=1; self.visible=0
        for object,target in pairs(registry.targets) do
            if object.Parent and values[target.category] then
                local ok,message=pcall(draw,object,target,camera,origin,viewport,maxDistance,values,started)
                if not ok then self.errors+=1; self.lastError=tostring(message); if self.entries[object] then self.entries[object].seen=nil; hide(self.entries[object]) end end
            end
        end
        -- Replicated party coordinates are coarse markers, not combat targets.
        for _,p in ipairs(players:GetPlayers()) do
            if p~=players.LocalPlayer then
                local pos,age=sampleFar(p,started)
                if pos and values.players and values.farPlayers and not ESP.playerRoot(p.Character) then
                    local ok,message=pcall(drawFar,p,pos,age,camera,origin,viewport,maxDistance,started)
                    if not ok then self.errors+=1;self.lastError=tostring(message) end
                end
            end
        end
        for p in pairs(distant) do if p.Parent~=players then distant[p]=nil end end
        for object,e in pairs(self.entries) do
            if object:IsA('Player') then
                if not values.players or not values.farPlayers or object.Parent~=players then remove(object)
                elseif e.seen~=frameNumber then hide(e) end
            elseif not object.Parent or not registry.targets[object] or not values[registry.targets[object].category] then remove(object)
            elseif e.seen~=frameNumber then hide(e) end
        end
    end
    -- Only project visible nameplates after the camera moves. Box scans stay at espHz.
    local run=game:GetService('RunService')
    local binding='ObsidianPlates_'..game:GetService('HttpService'):GenerateGUID(false)
    run:BindToRenderStep(binding,Enum.RenderPriority.Last.Value+2,function(dt)
        local camera=workspace.CurrentCamera
        if not camera or not state.values.enabled then
            if root.Enabled then
                root.Enabled=false;table.clear(plates);self.visible=0
                for _,e in pairs(self.entries) do hide(e) end
            end
            return
        end
        local started=os.clock()
        local interval=1/state.values.espHz
        self.elapsed+=dt
        if not root.Enabled or self.elapsed>=interval then
            root.Enabled=true;self.elapsed%=interval
            collect(camera,started)
        end
        local view=camera.ViewportSize
        for _,p in ipairs(plates) do Plate.move(p,camera,view,dt,style) end
        local elapsed=os.clock()-started
        self.performance.frames+=1; self.performance.seconds+=elapsed; self.performance.maxSeconds=math.max(self.performance.maxSeconds,elapsed)
    end)
    function self:stop()
        run:UnbindFromRenderStep(binding);table.clear(plates)
        for object in pairs(self.entries) do remove(object) end
        root:Destroy();highlights:Destroy()
    end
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
    local run=game:GetService('RunService')
    local binding='CalamityObsidianWorld'
    function self:stop()
        if run.UnbindFromRenderStep then run:UnbindFromRenderStep(binding) end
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
        if state:get('fullbright') then
            local level=state:get('lightLevel')
            local outside=math.min(255,level+22)
            set(lighting,'Ambient',Color3.fromRGB(level,level,level))
            set(lighting,'OutdoorAmbient',Color3.fromRGB(outside,outside,outside))
            set(lighting,'Brightness',2)
            set(lighting,'ExposureCompensation',0.55)
            if mode=='Game' then mode='Off' end
        end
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
    local function apply()
        local ok,e=pcall(tick); if not ok then self.errors+=1; self.lastError=tostring(e) end
    end
    if run.BindToRenderStep then run:BindToRenderStep(binding,Enum.RenderPriority.Last.Value,apply) else ctx:connect(run.Heartbeat,apply) end
    return self
end
return World

end
modules['Journal'] = function()
local Journal={}
local phrases={
    ["Veil Boss: Jogo"]="Босс за завесой — Дзёго",
    ["VEIL BOSS"]="БОСС ЗА ЗАВЕСОЙ",
    ["The Old Mine"]="Старая шахта",
    ["Go down the Old Mine in the Frozen North, through the mist and all the way to the hot end."]="Спустись в Старую шахту на Ледяном Севере. Пройди сквозь туман до самого пекла.",
    ["A special grade disaster curse with a volcano for a head. Everything he does burns, and a lot of it keeps burning."]="Проклятие особого ранга с вулканом вместо головы. Поджигает всё вокруг, и огонь долго не гаснет.",
    ["Locate"]="На карте",
    ["Veil Boss: Hanami"]="Босс за завесой — Ханами",
    ["The Amber Woods"]="Янтарный лес",
    ["In the southeast of the Amber Woods, go through the mist into the canyon that's grown shut."]="На юго-востоке Янтарного леса пройди сквозь туман в заросший каньон.",
    ["A special grade disaster curse of the forest. Roots, buds that drink cursed energy, and a body you'll hurt your hands on."]="Лесное проклятие особого ранга. Берегись корней и бутонов, поглощающих проклятую энергию. О его тело можно разбить кулаки.",
    ["Veil Boss: Choso"]="Босс за завесой — Тёсо",
    ["The Cave"]="Пещера",
    ["Go in at the big stone doorway in The Cave's cliff. Down the stairs, through the mist."]="Войди в каменные ворота в скале у Пещеры. Спустись по лестнице и пройди сквозь туман.",
    ["A Special Grade who fights with his own blood. Far tougher than anything on the roads."]="Противник особого ранга. Сражается собственной кровью и гораздо сильнее тех, кого встретишь на дорогах.",
    ["Boss: Yuta Okkotsu"]="Босс — Юта Оккоцу",
    ["CHALLENGE BOSS"]="ИСПЫТАНИЕ",
    ["The woods south of Kagenuma"]="Лес к югу от Кагэнумы",
    ["Go to the woods south of Kagenuma, past the river. He trains there."]="Иди в лес за рекой к югу от Кагэнумы. Он тренируется там.",
    ["A special grade sorcerer with a katana, and Rika fights beside him."]="Маг особого ранга с катаной. Вместе с ним сражается Рика.",
    ["Boss: Naoya Zenin"]="Босс — Наоя Дзэнин",
    ["The Zen'in Estate"]="Поместье Дзэнин",
    ["Go to the Zen'in Estate. He waits in the courtyard in front of the main hall."]="Отправляйся в поместье Дзэнин. Он ждёт во дворе перед главным залом.",
    ["The Zenin heir. Projection Sorcery and fast hands, and he gets faster the longer it goes."]="Наследник Дзэнин владеет магией проекций и быстро бьёт. Чем дольше бой, тем он быстрее.",
    ["Boss: Toji Fushiguro"]="Босс — Тодзи Фусигуро",
    ["The river, northwest of The Old Hospital"]="Река к северо-западу от Старой больницы",
    ["Go to the clearing by the river, northwest of The Old Hospital. He's out there by himself."]="Иди на поляну у реки к северо-западу от Старой больницы. Он там один.",
    ["No cursed energy at all, so you won't feel him coming. A chain, a spear that goes through any technique, and a gun."]="У него нет проклятой энергии. Ты не почувствуешь его приближения. Вооружён цепью, пистолетом и копьём, пробивающим любую технику.",
    ["Cursed Warehouse"]="Проклятый склад",
    ["RAID"]="РЕЙД",
    ["Jujutsu Tech"]="Школа магии",
    ["Its ring is by Jujutsu High. Step into its ring with your party."]="Войди с группой в круг у школы магии.",
    ["Thieves broke into the school's storehouse. Every cursed object still there at the end is loot."]="Воры проникли на школьный склад. Все проклятые предметы, оставшиеся к концу боя, станут добычей.",
    ["Ton Room"]="Зал Тон",
    ["Its ring is by the Zen'in estate. Step into its ring with your party."]="Войди с группой в круг у поместья Дзэнин.",
    ["The Kukuru Unit holds the hall, and they toughen up for a stronger party."]="Зал охраняет отряд Кукуру. Чем сильнее группа, тем сильнее противники.",
    ["Disciplinary Pit"]="Яма наказаний",
    ["The Old Quarry"]="Старый карьер",
    ["The curses come in waves, and every fifth wave brings a stronger one."]="Проклятия идут волнами. Каждую пятую волну появляется более сильное проклятие.",
    ["The Criminal Underworld"]="Преступный мир",
    ["Kagenuma"]="Кагэнума",
    ["Ask around Kagenuma's market"]="Расспроси людей на рынке Кагэнумы",
    ["There are cursed charms for sale in Kagenuma, and people are buying them."]="В Кагэнуме торгуют проклятыми амулетами, и на них есть спрос.",
    ["Track"]="Следить",
    ["Late Again"]="Снова опоздание",
    ["Outside Kagenuma"]="За пределами Кагэнумы",
    ["Pick up Nao's parcels"]="Подбери посылки Нао",
    ["She dropped the bag in the trees north of town. The clock starts when you lift it."]="Она обронила сумку среди деревьев к северу от города. Отсчёт начнётся, когда поднимешь её.",
    ["Ripped From the Inside"]="Разорван изнутри",
    ["The Climbers' Camp"]="Лагерь альпинистов",
    ["Follow the drag marks"]="Иди по следам волочения",
    ["Loose Thread"]="Оборванная нить",
    ["LEAD"]="ЗАЦЕПКА",
    ["The Barrier Shrine"]="Святилище барьера",
    ["Ask any of the Kamo Clan's people about it."]="Расспроси об этом кого-нибудь из клана Камо.",
    ["Take it"]="Взять",
    ["Go see Riku"]="Найди Рику",
    ["Leaf Sweeper"]="Уборщик листьев",
    ["\"There's a village out west called Kuchiba, through the gorge past the school. A boy there named Riku keeps calling about his leaves. I'm sorry, I don't know either.\""]="«На западе, за ущельем по ту сторону школы, есть деревня Кутиба. Мальчик по имени Рику всё звонит из-за каких-то листьев. Прости, я тоже ничего не понимаю».",
    ["Go see Tetsu"]="Найди Тэцу",
    ["Hunter"]="Охотник",
    ["\"A hunter at the Cabins, Tetsu, says his partner went up to the old watchtower and hasn't come down since. Could you go and see him?\""]="«Охотник Тэцу из посёлка у хижин говорит, что его напарник поднялся на старую дозорную башню и так и не вернулся. Навестишь Тэцу?»",
    ["Ayaka Akiyama hasn't forgotten you"]="Аяка Акияма тебя не забыла",
    ["THREATS"]="УГРОЗЫ",
    ["They know what you did. They may come for you on a job."]="Они знают о твоём поступке. Могут напасть во время задания.",
    ["The Zen'in want you dead"]="Клан Дзэнин желает тебе смерти",
    ["Do something for them, or stay off their land. They may come for you on a job."]="Помоги им или держись подальше от их земель. Они могут напасть во время задания.",
    ["Next"]="Далее",
    ["G E T T I N G   S T R O N G E R"]="Как стать сильнее",
    ["Clock in for your assessment"]="Зарегистрируйся на аттестацию",
    ["A R O U N D   Y O U"]="Рядом с тобой",
    ["Gen could use a hand"]="Гэну нужна помощь",
    ["Please don't tell the teachers about this."]="Пожалуйста, не рассказывай об этом учителям.",
    ["First-year"]="Первый курс",
    ["Search..."]="Поиск…",
    ["Search…"]="Поиск…",
    ["New"]="Новое",
    ["Mammoth curse: Spider Mother"]="Гигантское проклятие — Мать пауков",
    ["Mammoth curse"]="Гигантское проклятие",
    ["The Old Hospital"]="Старая больница",
    ["It's out at the Old Hospital. Everyone there is in the fight."]="Оно у Старой больницы. В бою участвуют все, кто там находится.",
    ["A mammoth curse. Way stronger than its grade says."]="Огромное проклятие. Гораздо сильнее, чем можно судить по рангу.",
    ["Up now."]="Доступен.",
    ["Your party gets asked to come in with you if they're close to the mist."]="Союзники у тумана получат приглашение войти с тобой.",
    ["Your party mates near him fight with you. Nobody else can step in."]="С тобой сражаются только ближайшие участники группы.",
    ["Up to 4 people. Your party goes in together."]="До 4 человек. Группа входит вместе.",
    ["You haven't cleared it yet."]="Ещё не пройдено.",
    ["You haven't been in yet."]="Ты здесь ещё не был.",
    ["It never ends. Go as deep as you can."]="Бесконечный режим. Продержись как можно дольше.",
    ["10 waves, then Hanami."]="10 волн, затем Ханами.",
    ["15 waves of the Kukuru Unit, then Ogi Zen'in."]="15 волн отряда Кукуру, затем Оги Дзэнин.",
    ["It gets tougher for a stronger party."]="Сложность растёт с силой группы.",
    ["Untrack"]="Не следить",
    ["Goodbye"]="До встречи",
    ["Never mind"]="Неважно",
    ["What happened?"]="Что случилось?",
    ["I'll help."]="Я помогу.",
    ["Tell me more."]="Расскажи подробнее.",
    ["Thanks."]="Спасибо.",
    ["Leave"]="Уйти",
}
local function key(t)
    return (t:lower():gsub('’',"'"):gsub('‘',"'"):gsub('%s+',''))
end
local entries={}
for en,ru in pairs(phrases) do entries[key(en)]=ru end
local tabs={quests='Задания',questbook='Книга',bestiary='Бестиарий',people='Люди',factions='Фракции',places='Места',guide='Гид',claimall='Забрать всё'}
local dirs={north='север',south='юг',west='запад',east='восток',['north-west']='северо-запад',['north-east']='северо-восток',['south-west']='юго-запад',['south-east']='юго-восток'}
local function piece(t)
    local k=key(t)
    if entries[k] or tabs[k] then return entries[k] or tabs[k] end
    local tab,n,suffix=k:match('^(%a+)%((%d+)%)%s*(!?)$')
    if tab and tabs[tab] then return tabs[tab]..' ('..n..')'..suffix end
    local dist,dir=k:match('^([%d,]+)studs([%a%-]+)$')
    if dist and dirs[dir] then return dist:gsub(',',' ')..' студ. · '..dirs[dir] end
    local level,tail=k:match('^recommended:curse(%d+)%+%.(.*)$')
    if level and (tail=='' or entries[tail]) then return 'Рекомендуется уровень проклятия '..level..'+.'..(entries[tail] and ' '..entries[tail] or '') end
    local hp=k:match("^it'sat(%d+)%%%.?$")
    if hp then return 'Осталось '..hp..'%.' end
    local grade=k:match('^thepartyleaderpickshowhard%.foryou:grade(%d+)%.?$')
    if grade then return 'Сложность выбирает лидер. Твой ранг — '..grade..'.' end
    if k=='tracking' then return 'Отслеживается' end
    local tracked=t:match('^Tracking:%s*(.+)$')
    if tracked then return 'Отслеживается: '..(entries[key(tracked)] or tracked) end
    local watcher=t:match('^(.+) will be watching$')
    if watcher then return watcher..' будет следить за тобой' end
    local enemy=t:match("^(.+) hasn't forgotten you$")
    if enemy then return enemy..' помнит о тебе' end
    local who=t:match('^([%a %-]+) could use a hand$')
    if who then return 'Нужна помощь — '..who end
    local title,body=t:match('^([^:]+):%s*(.+)$')
    if title and entries[key(title)] and entries[key(body)] then return entries[key(title)]..'. '..entries[key(body)] end
end
function Journal.lookup(t)
    local value=piece(t)
    if value then return value end
    if not t:find('%s+%-%s+') then return end
    local out={}; local changed=false
    for part in (t..' - '):gmatch('(.-)%s+%-%s+') do
        local ru=piece(part)
        changed=changed or ru~=nil
        table.insert(out,ru or part)
    end
    if changed then return table.concat(out,' · ') end
end
return Journal

end
modules['Shrine'] = function()
local Shrine={}
local function norm(s) return (s:lower():gsub('’',"'"):gsub('%s+','')) end
local words={
    ["start"]="Начало",
    ["reinforcement"]="Усиление",
    ["learned"]="Изучено",
    ["focus"]="Сосредоточение",
    ["deepwell"]="Глубокий колодец",
    ["outputcontrol"]="Контроль мощности",
    ["thezone"]="Зона",
    ["webdismantle"]="Рассечение паутиной",
    ["fuga"]="Фуга",
    ["world-cuttingslash"]="Разрез мира",
    ["domainamplification"]="Усиление территории",
    ["veil"]="Завеса",
    ["reversedcursedtechnique"]="Обратная проклятая техника",
    ["malevolentshrine"]="Зловещее святилище",
    ["fallingblossomemotion"]="Чувство опадающих лепестков",
    ["clanart"]="Техника клана",
    ["hollowwickerbasket"]="Полая плетёная корзина",
    ["simpledomain"]="Простая территория",
    ["newshadowstyle"]="Новый стиль тени",
    ["eveningmoonsworddrawing"]="Лунное извлечение меча",
    ["hazymoon"]="Туманная луна",
    ["triplekick"]="Тройной удар ногой",
    ["rush"]="Натиск",
    ["axekick"]="Удар топором",
    ["upkick"]="Удар снизу",
    ["stonethrow"]="Бросок камня",
    ["hookshot"]="Удар крюком",
    ["bulletbarrage"]="Град пуль",
    ["dropdownkick"]="Удар ногой сверху",
    ["repress"]="Подавление",
    ["divergentfist"]="Расходящийся кулак",
    ["barrageslam"]="Сокрушительная серия",
    ["dropkick"]="Удар в прыжке",
    ["flurry"]="Шквал",
    ["uproot"]="Искоренение",
    ["turbocombo"]="Турбокомбо",
    ["suplex"]="Суплекс",
    ["rendingpalm"]="Разрывающая ладонь",
    ["skyfall"]="Падение с небес",
    ["aftershock"]="Отголосок",
    ["piledriver"]="Свайный удар",
    ["snapback"]="Отдача",
    ["cyclonesweep"]="Смерч",
    ["fiststorm"]="Буря кулаков",
    ["battodraw"]="Батто",
    ["moonguard"]="Лунный заслон",
    ["viperfang"]="Клык гадюки",
    ["eveningmoon"]="Вечерняя луна",
    ["whirlingcut"]="Вихревой разрез",
    ["shadestep"]="Шаг тени",
    ["threestroke"]="Три взмаха",
    ["risingcut"]="Восходящий разрез",
    ["bladeflurry"]="Шквал клинков",
    ["rendingmoon"]="Расколотая луна",
    ["fullmoon"]="Полнолуние",
    ["chainsofheaven"]="Небесные цепи",
    ["clawslam"]="Удар когтями",
    ["tripleshot"]="Тройной выстрел",
    ["bowrain"]="Дождь стрел",
    ["rapierbarrage"]="Шквал выпадов",
    ["doubleshot"]="Двойной выстрел",
    ["cloudburst"]="Ливень",
    ["cleanread"]="Точный расчёт",
    ["ironguard"]="Железный блок",
    ["slipstep"]="Ускользание",
    ["counterkick"]="Контрудар ногой",
    ["secondbreath"]="Второе дыхание",
    ["kip-up"]="Подъём прыжком",
    ["perfectread"]="Идеальный расчёт",
    ["burst"]="Всплеск",
    ["ghoststep"]="Призрачный шаг",
    ["unbroken"]="Несломленный",
    ["reinforcedbody"]="Усиленное тело",
    ["sleeperhold"]="Удушающий захват",
    ["fist"]="Кулак",
    ["shell"]="Панцирь",
    ["legs"]="Ноги",
    ["spill"]="Выплеск",
    ["lastreserve"]="Последний резерв",
    ["meditate"]="Медитация",
    ["battleflow"]="Поток боя",
    ["steady"]="Стойкость",
    ["reservoir"]="Резервуар",
    ["overflow"]="Переполнение",
    ["siphon"]="Поглощение",
    ["trace"]="След",
    ["read"]="Чтение",
    ["hide"]="Скрытность",
    ["finishingblow"]="Добивающий удар",
    ["firstspark"]="Первая искра",
    ["distortion"]="Искажение",
    ["inthezone"]="В зоне",
    ["clarity"]="Ясность",
    ["barrage"]="Серия ударов",
    ["unseen"]="Незримый",
    ["openwound"]="Открытая рана",
    ["sever"]="Отсечение",
    ["cutthrough"]="Сквозной разрез",
    ["maximumoutput:dismantle"]="Макс. мощность — Рассечение",
    ["splitstrands"]="Разделение нитей",
    ["wideweave"]="Широкое плетение",
    ["cage"]="Клетка",
    ["snare"]="Силок",
    ["lingeringweb"]="Стойкая паутина",
    ["maximumoutput:webdismantle"]="Макс. мощность — Паутина",
    ["longblitz"]="Долгий рывок",
    ["return"]="Возврат",
    ["spiderweb"]="Паутина",
    ["ruin"]="Разрушение",
    ["cleavingfist"]="Рубящий кулак",
    ["dismantleandcleave"]="Рассечение и разрубание",
    ["maximumoutput:cleave"]="Макс. мощность — Разрубание",
    ["quickloose"]="Быстрый спуск",
    ["swiftarrow"]="Стремительная стрела",
    ["firestorm"]="Огненная буря",
    ["implosion"]="Схлопывание",
    ["maximumoutput:fuga"]="Макс. мощность — Фуга",
    ["maximumoutput:world-cuttingslash"]="Макс. мощность — Разрез мира",
    ["fullcoat"]="Полное покрытие",
    ["inthefists"]="В кулаках",
    ["pulse"]="Импульс",
    ["dispel"]="Рассеивание",
    ["feedback"]="Обратная связь",
    ["offandon"]="Переключение",
    ["nullify"]="Обнуление",
    ["barred"]="Преграда",
    ["shutin"]="Взаперти",
    ["burstmend"]="Быстрое исцеление",
    ["limbreplacement"]="Восстановление конечности",
    ["efficient"]="Экономия",
    ["positivestrike"]="Позитивный удар",
    ["calmmind"]="Спокойствие",
    ["sharedmend"]="Общее исцеление",
    ["maximumoutput:reversedcursedtechnique"]="Макс. мощность — Обратная техника",
    ["swiftseal"]="Быстрая печать",
    ["lasting"]="Стойкий эффект",
    ["sturdy"]="Прочность",
    ["quickrecovery"]="Быстрое восстановление",
    ["enhancedperformance"]="Повышенная эффективность",
    ["spare"]="Запас",
    ["maximumoutput:domainexpansion"]="Макс. мощность — Расширение территории",
    ["counterfield"]="Контрполе",
    ["durable"]="Выносливость",
    ["wide"]="Ширина",
    ["autonomous"]="Автономность",
    ["sure-hitthief"]="Кража верного попадания",
    ["kusakabe'sreflex"]="Рефлекс Кусакабэ",
    ["kusakabe'sslide"]="Скольжение Кусакабэ",
    ["returndraw"]="Обратный взмах",
    ["deflect"]="Отклонение",
    ["weave"]="Уклон",
    ["flowingparry"]="Плавное парирование",
    ["tell"]="Предвестник",
    ["punish"]="Наказание",
    ["holdtheline"]="Держать строй",
    ["spikedguard"]="Шипастый блок",
    ["hardbody"]="Закалённое тело",
    ["shove"]="Толчок",
    ["brace"]="Упор",
    ["rebound"]="Отскок",
    ["sidestep"]="Шаг вбок",
    ["airdash"]="Рывок в воздухе",
    ["afterimage"]="Остаточный образ",
    ["turnabout"]="Разворот",
    ["counterthrow"]="Ответный бросок",
    ["longset"]="Долгая подготовка",
    ["manji"]="Мандзи",
    ["upandaway"]="Ввысь",
    ["breather"]="Передышка",
    ["catchyourbreath"]="Перевести дух",
    ["roar"]="Рёв",
    ["techroll"]="Перекат",
    ["springkick"]="Пружинный удар",
    ["playdead"]="Притвориться мёртвым",
    ["spark"]="Искра",
    ["stillwater"]="Тихая вода",
    ["chainread"]="Чтение серии",
    ["secondburst"]="Второй всплеск",
    ["risingburst"]="Восходящий всплеск",
    ["guardburst"]="Защитный всплеск",
    ["expulsion"]="Изгнание",
    ["shockwave"]="Ударная волна",
    ["flicker"]="Мерцание",
    ["phase"]="Фаза",
    ["drift"]="Скольжение",
    ["neverbroken"]="Несгибаемость",
    ["revenge"]="Месть",
    ["stoneskin"]="Каменная кожа",
    ["ward"]="Оберег",
    ["toughness"]="Крепость",
    ["cleanblood"]="Чистая кровь",
    ["rot"]="Гниение",
    ["blackflashadept"]="Мастер чёрной вспышки",
    ["riposte"]="Рипост",
    ["glasscannon"]="Стеклянная пушка",
    ["skyjuggler"]="Воздушная серия",
    ["wildfire"]="Лесной пожар",
    ["longrange"]="Дальнобойность",
    ["gravitywell"]="Гравитационная яма",
    ["haemorrhage"]="Кровотечение",
    ["irongrip"]="Железная хватка",
    ["packleader"]="Вожак стаи",
    ["notforyou"]="Недоступно",
    ["seismic"]="Сейсмический удар",
    ["collector"]="Собиратель",
    ["guardhunter"]="Охотник за блоками",
    ["flow"]="Поток",
    ["technique"]="Техника",
    ["arts"]="Искусства",
    ["martialarts"]="Боевые искусства",
    ["bladearts"]="Владение клинком",
    ["guardstyles"]="Стили защиты",
    ["keystones"]="Ключевые навыки",
    ["youcanlearnsomethingnow:lookforagoldprice"]="Можно изучить новый навык. Ищи золотую цену.",
    ["drawingthetree..."]="Загрузка дерева…",
    ["dragorwasdtomove-wheelorq/etozoom-f:thewholetree-backspace:back"]="Мышь или WASD — движение · Колесо или Q/E — масштаб · F — всё дерево · Backspace — назад",
    ["whatitdoes"]="Эффект",
    ["extensions"]="Улучшения",
    ["whatitneeds"]="Требования",
    ["paid"]="Оплачено",
    ["givesitscursepointsback."]="Возвращает потраченные очки проклятия.",
    ["respecall"]="Сбросить всё",
    ["bleed"]="Кровотечение",
    ["burn"]="Горение",
    ["poison"]="Яд",
    ["launch"]="Подброс",
    ["slam"]="Удар оземь",
    ["grab"]="Захват",
    ["howitworks"]="Как это работает",
    ["playfulcloud.reelthestaffallthewayback,flashforwardtowhoeveryou'relookingat,andsmackthemflyingtoyourright.theyslamintoanywallintheway.gettinghitwhileyouwindupstopsit,anditcanbeblockedorparried."]="Игривое облако. Отведи посох назад, рванись к цели и отбрось её вправо. Если на пути стена, цель врежется в неё. Удар во время замаха прервёт приём. Его можно блокировать или парировать.",
    ["yourvows"]="Твои обеты",
    ["sworn"]="Принятые",
    ["keptfromthemomentyouswearit"]="Действует с момента принятия",
    ["anemptyplace"]="Свободная ячейка",
    ["swearavowkeptalways"]="Дай постоянный обет",
    ["inyourhand"]="Под рукой",
    ["holdxanditsnumber"]="Удерживай X и цифру обета",
    ["empty"]="Пусто",
    ["putavowhere"]="Помести сюда обет",
    ["pacts"]="Договоры",
    ["dealsyou'veagreedto"]="Заключённые сделки",
    ["nopact"]="Нет договора",
    ["holdright-clickonaplayer"]="Удерживай ПКМ на игроке",
    ["keptforlater"]="На потом",
    ["makeavow"]="Дать обет",
    ["makeapact"]="Заключить договор",
    ["nothingkept."]="Ничего не сохранено.",
    ["yourmercy"]="Пощада",
    ["downedbyaplayer?tapxtobegformercy:youleavethefight,theygetyourbelongings,andtheyspareyou."]="Игрок сбил тебя с ног? Нажми X, чтобы просить пощады. Ты выйдешь из боя и отдашь ему свои вещи, а он сохранит тебе жизнь.",
    ["shrines"]="Святилища",
    ["you'rehere"]="Ты здесь",
    ["kagenumaeast"]="Восток Кагэнумы",
    ["northroad"]="Северная дорога",
    ["townsquare"]="Городская площадь",
    ["skilltree"]="Дерево навыков",
    ["statistics"]="Статистика",
    ["vows"]="Обеты",
    ["travel"]="Переходы",
    ["switch"]="Сменить",
    ["standup"]="Встать",
    ["curse"]="Проклятие",
    ["passive"]="Пассивный",
    ["active"]="Активный",
    ["learn"]="Изучить",
    ["locked"]="Закрыто",
    ["output"]="Мощность",
    ["reserves"]="Запасы",
    ["strength"]="Сила",
    ["agility"]="Ловкость",
    ["defense"]="Защита",
    ["intelligence"]="Интеллект",
    ["barrier"]="Барьер",
    ["sense"]="Чутьё",
    ["available"]="Доступно",
    ["unlearned"]="Не изучено",
    ["equipped"]="Надето",
    ["required"]="Требуется",
    ["confirm"]="Подтвердить",
    ["cancel"]="Отмена",
    ["undo"]="Отменить",
    ["close"]="Закрыть",
}
local screens={ShrineScreen=true,TreeScreen=true,VowsScreen=true,TravelScreen=true,StatisticsScreen=true,StatsScreen=true}
function Shrine.contains(o,gui)
    while o and o~=gui do
        if screens[o.Name] then return true end
        o=o.Parent
    end
    return false
end
function Shrine.lookup(s)
    local k=norm(s)
    if words[k] then return words[k] end
    local a,b=k:match('^curselevel(%d+)·(%d+)earnedinall$')
    if a then return 'Уровень проклятия '..a..' · Всего получено '..b end
    local n,m,f=k:match('^(%d+)of(%d+)(%a*)$')
    if n then return (f=='found' and 'Найдено ' or '')..n..' из '..m end
    local key,dist=k:match('^yoursense%((%a+)%)reaches(%d+)studsfurther%.$')
    if key then return 'Радиус чутья ('..key:upper()..') увеличен на '..dist..' студ.' end
    local num=k:match('^keystoneslotsopenatcurse(%d+)$')
    if num then return 'Ячейки ключевых навыков откроются на ур. '..num end
    num=k:match('^nextplaceopensatcurse(%d+)$')
    if num then return 'Следующая ячейка на ур. '..num end
    num=k:match('^curselevel(%d+)$')
    if num then return 'Уровень проклятия '..num end
    num=k:match("^you're(%d+)$") or k:match('^youhave(%d+)$')
    if num then return 'У тебя '..num end
    num=k:match('^undo(¥[%d,]+)$')
    if num then return 'Отменить за '..num end
    num=k:match('^tier([ivx%d]+)$')
    if num then return 'Ступень '..num:upper() end
    local count,stat=k:match('^(%d+)(%a+)$')
    if stat=='cp' or stat=='cursepoint' or stat=='cursepoints' then return count..' ОП' end
    if count and words[stat] then return words[stat]..' — '..count end
    if k:find('·',1,true) then
        local parts=string.split(k,'·')
        for i,v in ipairs(parts) do if not words[v] then return nil end; parts[i]=words[v] end
        return table.concat(parts,' · ')
    end
end
return Shrine

end
modules['Translate'] = function()
local Shrine=import('Shrine')
local Journal=import('Journal')
local Translate={}
local Target=import('Target')
local dictionary={play='Играть',settings='Настройки',close='Закрыть',open='Открыть',shop='Магазин',inventory='Инвентарь',back='Назад',cancel='Отмена',confirm='Подтвердить',claim='Забрать',rewards='Награды',equip='Надеть',unequip='Снять',buy='Купить',sell='Продать',quests='Задания',resume='Продолжить',leave='Выйти',skip='Пропустить',loading='Загрузка',yes='Да',no='Нет',retry='Повторить',talk='Говорить',interact='Взаимодействовать'}
local extra={
    pickherbs='Собрать травы',pickmushrooms='Собрать грибы',cutbamboo='Срубить бамбук',loot='Обыскать',
    curseexorcised='Проклятие изгнано',checktheshrineonthenorthroad='Проверь святилище на северной дороге',
    thevalley='Долина',uneasy='Тревога',finishthem='Добей их',thewatchisdonewithyou='Стража прекратила погоню',
    hungry='Голод', ['yourhungerislow.']='Ты голоден.',downfortheround='Выбыл до конца раунда',
    hit='Удар',heavy='Тяжёлый удар',dash='Рывок',block='Блок',feint='Финт',target='Цель',sense='Чутьё',
    run='Бег',crouch='Присесть',output='Мощность',charge='Заряд',draw='Достать',lift='Поднять',grip='Захват',
    cam='Камера',worm='Червь',cursedenergy='Проклятая энергия',returningtothemenu='Возврат в меню',almostthere='Почти готово',
    age='Возраст',race='Раса',human='Человек',grade='Ранг',curse='Проклятие',stats='Параметры',strength='Сила',
    defense='Защита',agility='Ловкость',intelligence='Интеллект',barrier='Барьер',reserves='Запасы',
    mainability='Основная способность',shrine='Святилище',moves='Приёмы',dismantle='Рассечение',web='Паутина',
    cleave='Разрубание',skills='Навыки',energy='Энергия',pearl='Жемчуг',health='Здоровье',stamina='Выносливость',
    cursepoints='Очки проклятия',spentontheskilltreetab='Тратятся в дереве навыков',body='Тело',yourattributes='Твои параметры',
    cursedtechnique='Проклятая техника',blackflash='Чёрная вспышка',onacritical='При критическом ударе',
    journal='Журнал',menu='Меню',crafting='Создание',party='Группа',["you'rebeinghunted"]='На тебя охотятся',
    accept='Принять',decline='Отказаться',continue='Продолжить',attack='Атака',quest='Задание',mission='Миссия',
    use='Использовать',drop='Выбросить',take='Взять',collect='Собрать',talkto='Поговорить с',exit='Выйти'
}
function Translate.lookup(source)
    local key=source:lower():gsub('%s+','')
    local value=dictionary[key] or extra[key] or Journal.lookup(source)
    if value then return value end
    local count=key:match('^([%d,]+)studs$')
    if count then return count..' студ.' end
    for _,pair in ipairs({{'grade','Ранг'},{'curse','Проклятие'},{'bar','Панель'},{'level','Уровень'},{'cap','Предел'}}) do
        local n=key:match('^'..pair[1]..'(%d+)$')
        if n then return pair[2]..' '..n end
    end
end
function Translate.new(state,ctx)
    local self={alive=true,cache={},original=setmetatable({},{__mode='k'}),applied=setmetatable({},{__mode='k'}),queue={},pending={},requests=0,errors=0}
    local playerGui=game:GetService('Players').LocalPlayer.PlayerGui
    local http=game:GetService('HttpService')
    local function own(o) return o:GetAttribute('ObsidianOwned')==true or o:IsDescendantOf(ctx.gui) or o:FindFirstAncestor('ObsidianESP')~=nil end
    local function apply(o)
        if not self.alive or not state:get('translate') or not o.Parent or own(o) then return end
        local prompt=o:IsA('ProximityPrompt')
        local prop=prompt and 'ActionText' or (o:IsA('TextBox') and 'PlaceholderText' or 'Text')
        local source=o[prop]
        if self.applied[o]==source then return end
        if prompt then Target.actionOriginal[o]=source end
        self.original[o]=source; self.applied[o]=nil
        if source=='' or #source>1400 or not source:find('%a') then return end
        local shrine=not prompt and o:IsDescendantOf(playerGui) and Shrine.contains(o,playerGui)
        local function segment(part)
            local left,body,right=part:match('^(%s*)(.-)(%s*)$')
            local localText=shrine and Shrine.lookup(body)
            if localText then return left..localText..right end
            if not body:find('%a%a') and not body:find('%a%s+%a') then return part end
            local value=Translate.lookup(body) or self.cache[body]
            if value then return left..value..right end
            if not o:IsA('TextBox') and state:get('online') and not self.pending[body] and #self.queue<400 then
                self.pending[body]=true; table.insert(self.queue,body)
            end
            return part
        end
        local translated
        if not prompt and not o:IsA('TextBox') and o.RichText and source:find('<',1,true) then
            local parts={}; local pos=1
            for first,tag,last in source:gmatch('()(<[^>]+>)()') do
                table.insert(parts,segment(source:sub(pos,first-1))); table.insert(parts,tag); pos=last
            end
            table.insert(parts,segment(source:sub(pos))); translated=table.concat(parts)
        else translated=segment(source) end
        if translated~=source then self.applied[o]=translated; o[prop]=translated end
    end
    local watched=setmetatable({},{__mode='k'})
    local function watch(o)
        if not self.alive or not o.Parent or watched[o] or own(o) or not (o:IsA('TextLabel') or o:IsA('TextButton') or o:IsA('ProximityPrompt') or (o:IsA('TextBox') and o:FindFirstAncestor('Journal'))) then return end
        watched[o]=true
        ctx:connect(o:GetPropertyChangedSignal(o:IsA('ProximityPrompt') and 'ActionText' or (o:IsA('TextBox') and 'PlaceholderText' or 'Text')),function() apply(o) end)
        apply(o)
    end
    function self:restore()
        for o,text in pairs(self.original) do
            local prop=o:IsA('ProximityPrompt') and 'ActionText' or (o:IsA('TextBox') and 'PlaceholderText' or 'Text')
            if o.Parent and self.applied[o] and o[prop]==self.applied[o] then o[prop]=text end
            Target.actionOriginal[o]=nil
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
            if self.alive and state:get('translate') and state:get('online') and #self.queue>0 then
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
                if ok then self.cache[text]=result; self.lastError=nil
                else self.errors+=1; self.lastError=tostring(result); task.wait(self.lastError:find('429',1,true) and 60 or 5) end
                if self.alive and state:get('translate') and state:get('online') then for o,source in pairs(self.original) do if source:find(text,1,true) and o.Parent then
                    local prop=o:IsA('ProximityPrompt') and 'ActionText' or (o:IsA('TextBox') and 'PlaceholderText' or 'Text')
                    if self.applied[o] and o[prop]==self.applied[o] then o[prop]=source end
                    apply(o)
                end end end
            end
        end
    end)
    state:subscribe(function(k)
        if (k=='translate' or k=='online') and not state:get(k) then table.clear(self.pending); table.clear(self.queue) end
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
modules['AttackTimings'] = function()
-- Client asset markers from rescan_esp_attacks.json, v1304.
local data={
    ['76378206596976']={467}, -- Burst; Choso HealthChanged samples 441/465/532 ms; marker 467 ms
    ['122448811740656']={350}, -- ReplicatedStorage.Animations.Weapons.Fist.Swings.1
    ['134802543745542']={350}, -- ReplicatedStorage.Animations.Weapons.Fist.Swings.3
    ['90904254724634']={350}, -- ReplicatedStorage.Animations.Weapons.Fist.Swings.2
    ['84480899035485']={350}, -- ReplicatedStorage.Animations.Weapons.Fist.Swings.4
    ['81261803191208']={583}, -- ReplicatedStorage.Animations.Weapons.Fist.Aerial
    ['124516460444724']={450}, -- ReplicatedStorage.Animations.Weapons.Fist.Critical
    ['115682836985352']={300}, -- ReplicatedStorage.Animations.Weapons.Staff.Swings.1
    ['113845492952241']={317}, -- ReplicatedStorage.Animations.Weapons.Staff.Swings.3
    ['76666617193590']={300}, -- ReplicatedStorage.Animations.Weapons.Staff.Swings.2
    ['83079488772165']={367}, -- ReplicatedStorage.Animations.Weapons.Staff.Swings.4
    ['73729788843634']={650}, -- ReplicatedStorage.Animations.Weapons.Staff.Aerial
    ['139548950640534']={467,917}, -- ReplicatedStorage.Animations.Weapons.Staff.Critical
    ['133980024879316']={350}, -- ReplicatedStorage.Animations.Weapons.Katana.Swings.1
    ['138402579012853']={350}, -- ReplicatedStorage.Animations.Weapons.Katana.Swings.2
    ['106699847175089']={350}, -- ReplicatedStorage.Animations.Weapons.Katana.Swings.3
    ['114885965628069']={333}, -- ReplicatedStorage.Animations.Weapons.Katana.Swings.4
    ['123960549713219']={617}, -- ReplicatedStorage.Animations.Weapons.Katana.Critical
    ['95374094678404']={183}, -- ReplicatedStorage.Animations.Weapons.Katana.RunAttack
    ['76738655875828']={350}, -- ReplicatedStorage.Animations.Weapons.Feral.Swings.1
    ['117263180337470']={350}, -- ReplicatedStorage.Animations.Weapons.Feral.Swings.3
    ['131264225104702']={350}, -- ReplicatedStorage.Animations.Weapons.Feral.Swings.2
    ['79149957583697']={350}, -- ReplicatedStorage.Animations.Weapons.Feral.Swings.4
    ['108196071946094']={267}, -- ReplicatedStorage.Animations.Weapons.Glock.Swings.1
    ['99091954901506']={317}, -- ReplicatedStorage.Animations.Weapons.Glock.Swings.2
    ['72353314044400']={217}, -- ReplicatedStorage.Animations.Weapons.Glock.Swings.3
    ['113098899713813']={350}, -- ReplicatedStorage.Animations.Weapons.Glock.Swings.4
    ['88092119912221']={333}, -- ReplicatedStorage.Animations.Weapons.Tanto.Swings.1
    ['97159266591450']={350}, -- ReplicatedStorage.Animations.Weapons.Tanto.Swings.2
    ['129219825970806']={350}, -- ReplicatedStorage.Animations.Weapons.Tanto.Swings.3
    ['97871419492813']={367}, -- ReplicatedStorage.Animations.Weapons.Tanto.Swings.4
    ['121027865171941']={50}, -- ReplicatedStorage.Animations.Weapons.Tanto.Aerial
    ['91054245077721']={333}, -- ReplicatedStorage.Animations.Weapons.Tanto.RunAttack
    ['85365041191524']={1000}, -- ReplicatedStorage.Animations.Weapons.Tanto.Critical
    ['79483357195706']={350}, -- ReplicatedStorage.Animations.Skills.Strength.Upkick.Attempt
    ['106690391433275']={394}, -- ReplicatedStorage.Animations.Skills.Strength.HookShot.Attempt
    ['97654122824200']={467,583,700,833,950}, -- ReplicatedStorage.Animations.Skills.Strength.BulletBarrage.Attempt
    ['129561981541982']={433}, -- ReplicatedStorage.Animations.Skills.Strength.Repress.Attempt
    ['99551051517442']={850}, -- ReplicatedStorage.Animations.Skills.Strength.DivergentFist.Swing
    ['136128444001420']={383}, -- ReplicatedStorage.Animations.Skills.Strength.Flurry.Attempt
    ['137317973840654']={250,350,617,700,767,850,883,950}, -- ReplicatedStorage.Animations.Skills.Strength.BarrageSlam.Ground
    ['80406198356392']={217}, -- ReplicatedStorage.Animations.Skills.Strength.BarrageSlam.AirReach
    ['121789281576826']={167}, -- ReplicatedStorage.Animations.Skills.Strength.DropDownKick.Reach
    ['118770947216425']={350}, -- ReplicatedStorage.Animations.Skills.Strength.TurboCombo.Reach
    ['76277202144858']={600}, -- ReplicatedStorage.Animations.Skills.Strength.AxeKick.Kick
    ['77923759256198']={717}, -- ReplicatedStorage.Animations.Skills.Strength.Snapback.Up
    ['135303168185321']={583}, -- ReplicatedStorage.Animations.Skills.Strength.Suplex.Reach
    ['129269403838253']={450,667,1233}, -- ReplicatedStorage.Animations.Skills.Strength.TripleKick.Kicks
    ['91082787959647']={367}, -- ReplicatedStorage.Animations.Skills.Blood Manipulation.SlicingExorcism.Left
    ['112181677768985']={367}, -- ReplicatedStorage.Animations.Skills.Blood Manipulation.SlicingExorcism.Right
    ['127944602337005']={833}, -- ReplicatedStorage.Animations.Skills.Katana.BattoDraw.Draw
    ['120284508523689']={383}, -- ReplicatedStorage.Animations.Skills.Katana.EveningMoon.Cut
    ['139248688742108']={483,1133,1700}, -- ReplicatedStorage.Animations.Skills.Katana.ThreeStroke.Cuts
    ['92985618493313']={533}, -- ReplicatedStorage.Animations.Skills.Katana.RisingCut.Up
    ['75988948523640']={583}, -- ReplicatedStorage.Animations.Skills.Katana.RisingCut.Down
    ['97698435476800']={217,500,833,1467,1833,2133,2533}, -- ReplicatedStorage.Animations.Skills.Katana.FullMoon.Cuts
    ['122844540249568']={333,1017}, -- ReplicatedStorage.Animations.Skills.Katana.MoonGuard.Cut
    ['73294739111751']={500}, -- ReplicatedStorage.Animations.Skills.Katana.WhirlingCut.Cut
    ['105859478049882']={757}, -- ReplicatedStorage.Animations.Skills.Katana.RendingMoon.Cut
    ['87354563021450']={667}, -- ReplicatedStorage.Animations.Skills.Tanto.ViperFang.Thrust
    ['111715596474174']={617}, -- ReplicatedStorage.Animations.Skills.Tanto.ShadeStep.Step
    ['109897397573410']={200}, -- ReplicatedStorage.Models.Weapons.DualPistols.Anims.Swings.1
    ['123941658087022']={200}, -- ReplicatedStorage.Models.Weapons.DualPistols.Anims.Swings.2
    ['132525400882417']={100}, -- ReplicatedStorage.Models.Weapons.DualPistols.Anims.Swings.3
    ['95443048065332']={100}, -- ReplicatedStorage.Models.Weapons.DualPistols.Anims.Swings.4
    ['139865248758004']={600}, -- ReplicatedStorage.Models.Weapons.DualPistols.Anims.Critical
    ['93580845880082']={233}, -- ReplicatedStorage.Models.Weapons.Bow.Anims.Shot1
    ['116036214859348']={367}, -- ReplicatedStorage.Models.Weapons.Rapier.Anims.Swings.1
    ['123212570763147']={367}, -- ReplicatedStorage.Models.Weapons.Rapier.Anims.Swings.2
    ['113221060146609']={383}, -- ReplicatedStorage.Models.Weapons.Rapier.Anims.Swings.3
    ['72079164539979']={383}, -- ReplicatedStorage.Models.Weapons.Rapier.Anims.Swings.4
    ['116313779610588']={383}, -- ReplicatedStorage.Models.Weapons.Axe.Anims.Swings.1
    ['133885005498321']={367}, -- ReplicatedStorage.Models.Weapons.Axe.Anims.Swings.2
    ['85837361060590']={417}, -- ReplicatedStorage.Models.Weapons.Axe.Anims.Swings.3
    ['79203493319419']={417}, -- ReplicatedStorage.Models.Weapons.Axe.Anims.Swings.4
    ['85179806198173']={817}, -- ReplicatedStorage.Models.Weapons.Axe.Anims.Critical
    ['77614346729916']={400}, -- ReplicatedStorage.Models.Weapons.PlayfulCloud.Anims.Swings.1
    ['92432336078269']={400}, -- ReplicatedStorage.Models.Weapons.PlayfulCloud.Anims.Swings.2
    ['100221521555535']={417}, -- ReplicatedStorage.Models.Weapons.PlayfulCloud.Anims.Swings.3
    ['113083274222386']={317}, -- ReplicatedStorage.Models.Weapons.PlayfulCloud.Anims.Swings.4
    ['81177407930567']={900}, -- ReplicatedStorage.Models.Weapons.PlayfulCloud.Anims.Critical
    ['79550318979253']={383}, -- ReplicatedStorage.Models.Weapons.SplitSoul.Anims.Swings.1
    ['95544096191559']={383}, -- ReplicatedStorage.Models.Weapons.SplitSoul.Anims.Swings.2
    ['115384582499378']={383}, -- ReplicatedStorage.Models.Weapons.SplitSoul.Anims.Swings.3
    ['139313562097224']={367}, -- ReplicatedStorage.Models.Weapons.SplitSoul.Anims.Swings.4
    ['122677797309770']={500,1250}, -- SplitSoul.Critical: Hit + DelayedHit, v1328 capture 1798126694
    ['91689246956989']={317}, -- ReplicatedStorage.Models.Weapons.ThousandMiles.Anims.Swings.1
    ['125533154447488']={300}, -- ReplicatedStorage.Models.Weapons.ThousandMiles.Anims.Swings.2
    ['101881527397162']={317}, -- ReplicatedStorage.Models.Weapons.ThousandMiles.Anims.Swings.3
    ['132824928477057']={283}, -- ReplicatedStorage.Models.Weapons.ThousandMiles.Anims.Swings.4
    ['81118066680964']={383,817}, -- ReplicatedStorage.Models.Weapons.ThousandMiles.Anims.Critical
    ['87976492209737']={400}, -- ReplicatedStorage.Models.Weapons.Kamutoke.Anims.Swings.1
    ['73468041872357']={400}, -- ReplicatedStorage.Models.Weapons.Kamutoke.Anims.Swings.2
    ['113674790364890']={417}, -- ReplicatedStorage.Models.Weapons.Kamutoke.Anims.Swings.3
    ['87054292547448']={317}, -- ReplicatedStorage.Models.Weapons.Kamutoke.Anims.Swings.4
    ['115817949566917']={900}, -- ReplicatedStorage.Models.Weapons.Kamutoke.Anims.Critical
    ['124266843606231']={467,1067,1733}, -- ReplicatedStorage.Models.TenShadows.Mahoraga.Anims.Combo
    ['99880351401811']={667}, -- ReplicatedStorage.Models.TenShadows.Mahoraga.Anims.Punch
    ['70565915183174']={340}, -- ReplicatedStorage.Models.TenShadows.PiercingOx.Anims.Ram
    ['73108512174860']={380}, -- ReplicatedStorage.Models.TenShadows.DivineDogWhite.Anims.Claw
    ['92322175447312']={360}, -- ReplicatedStorage.Models.TenShadows.Toad.Anims.Lash
    ['87843886115166']={367}, -- ReplicatedStorage.Models.Blood.Anims.TwinStreams
    ['135198146086115']={440}, -- ReplicatedStorage.Models.Curses.FlyHead.Anims.Bite
    ['76088161360647']={490}, -- ReplicatedStorage.Models.Curses.Serpent.Anims.Bite
    ['121866472311028']={500}, -- ReplicatedStorage.Models.Curses.Serpent.Anims.Spit
    ['80158729694011']={642}, -- ReplicatedStorage.Models.Curses.Serpent.Anims.Whip
    ['74769367821449']={500}, -- ReplicatedStorage.Models.Curses.Spider.Anims.Bite
    ['106802717844798']={860}, -- ReplicatedStorage.Models.Curses.Spider.Anims.Pounce
    ['79639527463299']={620}, -- ReplicatedStorage.Models.Curses.Spider.Anims.Web
    ['118900049975677']={720}, -- ReplicatedStorage.Models.Curses.Spider.Anims.Slam
    ['80726661054920']={600,1000,1400}, -- ReplicatedStorage.Models.Curses.Spider.Anims.Spray
    ['105010360915094']={500}, -- ReplicatedStorage.Models.Curses.Mantis.Anims.Slash
    ['97236356899841']={360,760,1180}, -- ReplicatedStorage.Models.Curses.Mantis.Anims.Combo
    ['95708904260365']={720}, -- ReplicatedStorage.Models.Curses.Mantis.Anims.Lunge
    ['110801630580031']={780}, -- ReplicatedStorage.Models.Curses.Mantis.Anims.Reap
    ['96976454821893']={400}, -- ReplicatedStorage.Models.Curses.Centipede.Anims.Bite
    ['93560530128633']={950}, -- ReplicatedStorage.Models.Curses.Centipede.Anims.Rear
    ['131402032639334']={360,700,1040}, -- ReplicatedStorage.Models.Curses.Centipede.Anims.Thrash
    ['77659350431887']={550}, -- ReplicatedStorage.Models.Rika.Anims.Punch
    ['76522996093114']={100}, -- ReplicatedStorage.Models.Rush.Anims.RushSlam
    ['123273141313804']={267}, -- ReplicatedStorage.Models.MahoragaBoss.Anims.MahoCut2
    ['77073120802806']={283}, -- ReplicatedStorage.Models.MahoragaBoss.Anims.MahoCut1
    ['113219861686838']={267}, -- ReplicatedStorage.Models.MahoragaBoss.Anims.MahoCut3
    ['121507358005351']={850}, -- ReplicatedStorage.Models.MahoragaBoss.Anims.MahoStraight
    ['76853936056137']={617,1000}, -- ReplicatedStorage.Models.MahoragaBoss.Anims.MahoTwoStrike
    ['119462565345744']={317,717,983}, -- ReplicatedStorage.Animations.Skills.Strength.CounterKick.Kick
    ['107106125342968']={433}, -- ReplicatedStorage.Animations.Skills.Strength.DropDownKick.Kick
    ['90932812706545']={1067}, -- ReplicatedStorage.Animations.Skills.Strength.Skyfall.Cast
    ['89078348819435']={667}, -- ReplicatedStorage.Animations.Skills.Strength.Snapback.Down
    ['72773342431545']={217}, -- ReplicatedStorage.Animations.Skills.Tanto.BladeFlurry.Flurry
    ['75398465664293']={383}, -- ReplicatedStorage.Models.Weapons.Rapier.Anims.Critical
    ['71690179335431']={800}, -- ReplicatedStorage.Models.TenShadows.GreatSerpent.Anims.Strike
    ['111246535512635']={633}, -- ReplicatedStorage.Models.TenShadows.Mahoraga.Anims.Slash
    ['71947828970155']={1300}, -- ReplicatedStorage.Models.TenShadows.MaxElephant.Anims.Stomp
    ['96309154337605']={200}, -- ReplicatedStorage.Models.TenShadows.Rabbit.Anims.Kick
    ['122816426994403']={1120}, -- ReplicatedStorage.Models.TenShadows.Nue.Anims.Dive
    ['135819443788604']={400}, -- ReplicatedStorage.Models.TenShadows.DivineDogWhite.Anims.Bite
    -- Build 1324: actual recording 1797783551 and live KeyframeSequence markers.
    ['117130273344805']={500}, -- Mantis.Slash; isolated HP loss at 537 ms
    ['111670069922598']={360,760,1180}, -- Mantis.Combo
    ['119988279398477']={720}, -- Mantis.Lunge; isolated HP loss at 750 ms
    ['136115627456617']={780}, -- Mantis.Reap
    ['80059071345192']={480}, -- Rat.Bite; live marker
}
return data

end
modules['AttackWarnings'] = function()
-- Client asset markers from rescan_esp_attacks.json, v1304.
local data={
    -- v1328 capture 1798130486. Local markers only, no automatic inputs.
    ['116606079459552']={1267,2083,3050}, -- Hit / Hit2 / Hit3
    ['128735067433307']={217,367,617,667,833,1200,2250}, -- Beat / Launch / Final
    -- v1328 capture 1798126694. No incoming hit validation.
    ['95533173964177']={767,3133}, -- Slam, Hit
    ['131763981073730']={1242,1408}, -- Impact, Hit
    ['104715325565871']={400,1350}, -- ReplicatedStorage.Models.Curses.Mantis.Anims.Hurl
    ['98637520413602']={983}, -- ReplicatedStorage.Animations.Skills.Strength.Uproot.Throw
    ['137618445661686']={100,783}, -- ReplicatedStorage.Animations.Skills.Strength.BarrageSlam.Air
    ['120959111144107']={917}, -- ReplicatedStorage.Animations.Skills.Strength.RendingPalm.Palm
    ['79812812099470']={1533}, -- ReplicatedStorage.Animations.Skills.Strength.Suplex.Slam
    ['71587061894286']={433}, -- ReplicatedStorage.Animations.Skills.Strength.Piledriver.Reach
    ['109360387499163']={900}, -- ReplicatedStorage.Animations.Skills.Strength.CycloneSweep.Sweep
    ['126746562259797']={322,622,900,1178,1456,1733,2011}, -- ReplicatedStorage.Animations.Skills.Blood Manipulation.BloodMeteorite.Ground
    ['128163394794005']={200,417,567,717,867}, -- ReplicatedStorage.Animations.Skills.Blood Manipulation.BloodMeteorite.Air
    ['85167536180124']={600,1083}, -- ReplicatedStorage.Animations.Skills.Blood Manipulation.PiercingBlood.Cast
    ['100503354532529']={150}, -- ReplicatedStorage.Animations.Skills.Blood Manipulation.Supernova.Release
    ['98602345043730']={1250}, -- ReplicatedStorage.Animations.Skills.TreeThrow
    ['78143091779610']={567}, -- ReplicatedStorage.Models.Weapons.Bow.Anims.Rain
    ['123140303330874']={667,813,1633}, -- ReplicatedStorage.Models.Weapons.Axe.Anims.ClawSlam.Attacker
    ['74491875660286']={800,2240}, -- ReplicatedStorage.Models.TenShadows.GreatSerpent.Anims.Grab
    ['79138643787628']={420}, -- ReplicatedStorage.Models.TenShadows.GreatSerpent.Anims.Emerge
    ['73748227483477']={850}, -- ReplicatedStorage.Models.TenShadows.MaxElephant.Anims.Spray
    ['82525914579892']={1140}, -- ReplicatedStorage.Models.TenShadows.RoundDeer.Anims.Repel
    ['120213390088274']={1250}, -- ReplicatedStorage.Models.TenShadows.Nue.Anims.Discharge
    ['77951591304368']={400}, -- ReplicatedStorage.Models.TenShadows.Toad.Anims.Spit
    ['89780506142823']={240,480}, -- ReplicatedStorage.Models.TenShadows.Toad.Anims.Grab
    ['72335489310804']={360,960,1260}, -- ReplicatedStorage.Models.Curses.Serpent.Anims.Coil
    ['80170951145591']={400,1350}, -- Mantis.Hurl: Grab/Throw, build 1324; parryability unverified
}
return data

end
modules['ProjectileTimings'] = function()
-- Calamity v1308: user-fight-1797540162.json, Blood Meteorite ground.
-- Least-squares fit on 22 local health losses within 60 studs, speed 1.
-- Observed range 8.97 to 45.63 studs; one 84.56-stud observation excluded.
-- Marker-to-HP delay model; projectile target and parryability not verified.
return {
    ['126746562259797']={points={322,622,900,1178,1456,1733,2011},base=19.3223582843,slope=4.7510314489,min=8,max=46},
}

end
modules['Recorder'] = function()
local Recorder={}
local function disconnect(c)
    if c then c:Disconnect() end
end
local function rounded(n)
    if type(n)~='number' or n~=n or math.abs(n)>1e12 then return nil end
    return math.floor(n*1000+0.5)/1000
end
function Recorder.new(api,page,metrics)
    local ctx,state=api.window,api.state
    local ui=ctx.ui
    local http=game:GetService('HttpService')
    local players=game:GetService('Players')
    local me=players.LocalPlayer
    local provider=game:GetService('KeyframeSequenceProvider')
    local self={session=nil,lastPath=nil,lastError=nil}
    local section=ui:section(page,'НЕПРЕРЫВНАЯ ЗАПИСЬ АТАК')
    ui:toggle(section,'Записывать всё','recordAttacks')
    local status=ui:label(section,'Запись выключена',13)
    status.TextWrapped=true;status.Size=UDim2.new(1,0,0,42)
    local pathLabel=ui:label(section,'Файл появится после запуска записи',12)
    pathLabel.TextWrapped=true;pathLabel.Size=UDim2.new(1,0,0,42)
    ui:button(section,'Копировать путь к JSON',function()
        if self.lastPath and type(setclipboard)=='function' then setclipboard(self.lastPath) end
    end)
    local help=ui:label(section,'Включи запись перед боем. После выключения отправь JSON для анализа. Запись не меняет тайминги автоматически.',12)
    help.TextWrapped=true;help.Size=UDim2.new(1,0,0,42)
    local recordedSettings={'autoHeal','autoRCT','healBelow','healUntil','rctEnergy','antiHR','smartPunish','kickGuard','multiDefense','feints','learnDefense','comboBreaker','disengage','retreatRange','bfCalibrate','bfTracker',
        'autoParry','autoCounter','counterPriority','npcCounterLatency','autoDodge','autoBurst','parryFlash','autoBlackFlash','flashOffset','smartClick','clickMs','leadMs','heavyLead','counterLead','heavyCounterLead',
        'dodgeLead','dodgeHold','dodgeQuickFallback','dodgeCooldown','dodgeRange','dodgeHeavyOnly','dodgeFallbackOnly','dodgeNoParry','dodgeBurst','reserveParry','parryMode','weaponGuard','rushRange','chainGuard','ogiDefense','hitTimes','heatedBurstParry','heatedBurstLead','earlyMs','pvpLatency','fightRange','counterRange','holdMs',
        'holdThroughHit','delayedCuts','checkCharge','heldCounter','adaptiveM1','interrupt','assetTimings','partyCheck','fightPlayers'}
    local function emit(s,event)
        if not s.running then return end
        event.t=rounded(os.clock()-s.started)
        s.events[#s.events+1]=event;s.total+=1
    end
    local function flush(s,finish)
        if s.closed then return true end
        local ok,err=pcall(function()
            local lines={}
            for _,v in ipairs(s.events) do lines[#lines+1]=http:JSONEncode(v) end
            local payload=table.concat(lines,',\n')
            if #lines>0 then payload=(s.written>0 and ',\n' or '')..payload end
            if finish then payload..='\n]}\n' end
            if payload~='' then appendfile(s.path,payload) end
            s.written+=#lines;table.clear(s.events)
            if finish then s.closed=true end
        end)
        if not ok then self.lastError=tostring(err);return false end
        self.lastError=nil;return true
    end
    local function actorFor(o)
        local node=o.Parent;local model
        local world=workspace:FindFirstChild('World');local entities=world and world:FindFirstChild('Entities')
        while node and node~=workspace do
            if node:IsA('Model') then
                model=model or node
                if node.Parent==entities or players:GetPlayerFromCharacter(node) then return node end
            end
            node=node.Parent
        end
        return model
    end
    local function actorId(s,model,fallback)
        local o=model or fallback
        if s.actors[o] then return s.actors[o] end
        s.actorCount+=1;local id=s.actorCount;s.actors[o]=id
        local target=model and api.registry.targets[model]
        local attrs={}
        for _,k in ipairs({'Curse','CurseUser','CurseName','CurseUserName','CurseBeast','Beast','Boss','Faction','Weapon','Technique','KaisenName','DisplayName'}) do
            local v=o:GetAttribute(k)
            if type(v)=='string' or type(v)=='boolean' or type(v)=='number' then attrs[k]=v end
        end
        -- Record only exposed combat stats. Keep player and character values
        -- separate so that a base stat isn't mistaken for a modified one.
        local player=model and players:GetPlayerFromCharacter(model)
        local build
        if player then
            build={}
            local h=model:FindFirstChildOfClass('Humanoid')
            if h then build.maxHealth=rounded(h.MaxHealth) end
            for _,k in ipairs({'Grade','Level','Defense','HealthScale','Strength','Output','Technique','Clan','GorillaBuild'}) do
                local v=player:GetAttribute(k)
                if type(v)=='string' or type(v)=='boolean' then build[k]=v
                elseif type(v)=='number' then build[k]=rounded(v) end
                local m=model:GetAttribute(k)
                if type(m)=='string' or type(m)=='boolean' then attrs[k]=m
                elseif type(m)=='number' then attrs[k]=rounded(m) end
            end
        end
        emit(s,{type='actor',actor=id,path=o:GetFullName(),name=target and target.name or o.Name,
            category=target and target.category,localPlayer=model==me.Character,attrs=attrs,build=build})
        return id
    end
    local function stateOf(t)
        return {pos=rounded(t.TimePosition),speed=rounded(t.Speed),weight=rounded(t.WeightCurrent),length=rounded(t.Length),loop=t.Looped}
    end
    local function snapshot(s,injured)
        local out={}
        local part=injured and injured.RootPart
        for track,row in pairs(s.tracks) do
            if track.IsPlaying and not track.Looped then
                local v=stateOf(track);v.track=row.serial;v.id=row.id;v.actor=row.actor
                local model=row.model;local h=model and model:FindFirstChildWhichIsA('Humanoid')
                local root=(h and h.RootPart) or (model and model.PrimaryPart)
                if root and part then v.distance=rounded((root.Position-part.Position).Magnitude) end
                out[#out+1]=v
            end
        end
        return out
    end
    local function closeTrack(s,t,why)
        local row=s.tracks[t];if not row then return end
        local e=stateOf(t);e.type='track_end';e.track=row.serial;e.reason=why;emit(s,e)
        disconnect(row.stop);disconnect(row.loop);disconnect(row.speedChanged);s.tracks[t]=nil
    end
    local function queueAsset(s,id,path)
        if not id or s.assets[id] then return end
        s.assets[id]=true;s.assetCount+=1
        s.queue[#s.queue+1]={id=id,path=path}
    end
    local function observe(s,animator,t,existing)
        if not s.running then return end
        if s.tracks[t] then
            if existing then return end
            closeTrack(s,t,'replay')
        end
        local anim=t.Animation;local id=anim and anim.AnimationId:match('%d+')
        local model=actorFor(animator);local actor=actorId(s,model,animator)
        s.trackCount+=1;local serial=s.trackCount
        local row={serial=serial,actor=actor,model=model,animator=animator,id=id,speed=t.Speed}
        s.tracks[t]=row
        local v=stateOf(t);v.type='track_start';v.track=serial;v.actor=actor;v.id=id;v.animation=anim and anim:GetFullName();v.priority=t.Priority.Name;v.existing=existing
        -- The same player can switch weapons without getting a new actor id.
        local weapon=model and model:GetAttribute('Weapon')
        if type(weapon)=='string' then v.weapon=weapon end
        emit(s,v);queueAsset(s,id,v.animation)
        if not t.Looped then
            row.speedChanged=t:GetPropertyChangedSignal('Speed'):Connect(function()
                if s.running and s.tracks[t]==row and row.speed~=t.Speed then
                    row.speed=t.Speed
                    emit(s,{type='track_speed',track=serial,pos=rounded(t.TimePosition),speed=rounded(t.Speed)})
                end
            end)
        end
        row.stop=t.Stopped:Connect(function() closeTrack(s,t,'stopped') end)
        row.loop=t.DidLoop:Connect(function() emit(s,{type='track_loop',track=serial,pos=rounded(t.TimePosition)}) end)
    end
    local function attach(s,o)
        if not s.running or not o.Parent or s.watched[o] then return end
        if o:IsA('Animator') then
            s.watched[o]=o.AnimationPlayed:Connect(function(t) observe(s,o,t,false) end)
            for _,t in ipairs(o:GetPlayingAnimationTracks()) do observe(s,o,t,true) end
        elseif o:IsA('Humanoid') then
            local previous=o.Health;local actor=actorId(s,actorFor(o),o)
            s.watched[o]=o.HealthChanged:Connect(function(hp)
                if not s.running then return end
                local lost=hp<previous
                local e={type='health',actor=actor,from=rounded(previous),to=rounded(hp),max=rounded(o.MaxHealth)}
                if lost then e.active=snapshot(s,o);e.parry=table.clone(metrics());s.damage+=1 end
                previous=hp;emit(s,e)
            end)
        end
    end
    local function detach(s,o)
        if s.watched[o] then disconnect(s.watched[o]);s.watched[o]=nil end
        if o:IsA('Animator') then for t,row in pairs(s.tracks) do if row.animator==o then closeTrack(s,t,'unloaded') end end end
    end
    local function close(s,reason)
        if not s.running then return end
        for t in pairs(s.tracks) do closeTrack(s,t,'recording_stop') end
        emit(s,{type='end',reason=reason,tracks=s.trackCount,assets=s.assetCount,assetsResolved=s.resolved,damage=s.damage,metrics=table.clone(metrics())})
        s.running=false
        disconnect(s.added);disconnect(s.removing)
        for _,c in pairs(s.watched) do disconnect(c) end;table.clear(s.watched)
        table.clear(s.tracks);table.clear(s.queue)
        flush(s,true)
    end
    function self:stop(reason)
        local s=self.session
        if s then close(s,reason or 'manual') end
    end
    function self:start()
        if self.session and self.session.running then return true end
        if self.session and not self.session.closed then
            if not flush(self.session,true) then return false end
        end
        if type(writefile)~='function' or type(appendfile)~='function' or type(makefolder)~='function' then
            self.lastError='Нужны writefile, appendfile и makefolder';return false
        end
        local folder='CalamityRecorder'
        local path=folder..'/attacks_'..game.PlaceId..'_'..os.time()..'_'..http:GenerateGUID(false)..'.json'
        local settings={}
        for _,k in ipairs(recordedSettings) do settings[k]=state:get(k) end
        local header={schema=2,settings=settings,universe=game.GameId,place=game.PlaceId,version=game.PlaceVersion,script=api.version,utc=os.time(),clock='seconds since start; positions in animation seconds'}
        local ok,err=pcall(function()
            if type(isfolder)~='function' or not isfolder(folder) then makefolder(folder) end
            local json=http:JSONEncode(header);writefile(path,json:sub(1,-2)..',"events":[\n')
        end)
        if not ok then self.lastError=tostring(err);return false end
        local s={path=path,running=true,closed=false,started=os.clock(),events={},written=0,total=0,trackCount=0,actorCount=0,assetCount=0,resolved=0,damage=0,actors=setmetatable({},{__mode='k'}),tracks={},watched={},queue={},assets={}}
        self.session=s;self.lastPath=path;self.lastError=nil
        pathLabel.Text=path
        s.added=workspace.DescendantAdded:Connect(function(o) attach(s,o) end)
        s.removing=workspace.DescendantRemoving:Connect(function(o) detach(s,o) end)
        task.spawn(function()
            local descendants=workspace:GetDescendants()
            for i,o in ipairs(descendants) do
                if not s.running then return end
                if o:IsA('Animator') or o:IsA('Humanoid') then attach(s,o) end
                if i%800==0 then task.wait() end
            end
            table.clear(descendants)
        end)
        task.spawn(function()
            while s.running do
                local nextAsset=table.remove(s.queue,1)
                if not nextAsset then task.wait(.25)
                else
                    local ok,result=pcall(function()
                        local seq=provider:GetKeyframeSequenceAsync('rbxassetid://'..nextAsset.id)
                        local marks={};local duration=0
                        for _,f in ipairs(seq:GetKeyframes()) do
                            duration=math.max(duration,f.Time)
                            if f.Name~='Keyframe' then marks[#marks+1]={name=f.Name,pos=rounded(f.Time),kind='keyframe'} end
                            for _,m in ipairs(f:GetMarkers()) do marks[#marks+1]={name=m.Name,pos=rounded(f.Time),value=m.Value,kind='marker'} end
                        end
                        return {type='asset',id=nextAsset.id,path=nextAsset.path,marks=marks,duration=rounded(duration),loop=seq.Loop}
                    end)
                    if not s.running then return end
                    s.resolved+=1
                    emit(s,ok and result or {type='asset_error',id=nextAsset.id,error=tostring(result)})
                    task.wait(.08)
                end
            end
        end)
        return true
    end
    function self:burst(reason,id,loss)
        local session=self.session
        if session and session.running then emit(session,{type='burst_check',reason=reason,id=id,loss=rounded(loss)}) end
    end
    local function identify(session,v,event)
        if v then
            local row=session.tracks[v.track]
            if v.recordingStart~=session.started then
                v.recordingStart=session.started
                v.serial=nil
            end
            if row and row.id==v.id and row.model==v.o then v.serial=v.serial or row.serial end
            event.actor=session.actors[v.o]
            event.track=v.serial
            event.charged=v.charged==true
            event.followUp=v.followUp==true
            event.weapon=v.weapon
            event.response=v.response
            if row and row.serial==v.serial then
                event.pos=rounded(v.track.TimePosition)
                event.speed=rounded(v.track.Speed)
            end
        end
        emit(session,event)
    end
    function self:rct(reason,active,hp,energy,efficiency)
        local session=self.session
        if not session or not session.running or session.rctReason==reason then return end
        session.rctReason=reason
        emit(session,{type='rct',reason=reason,active=active,hpPct=rounded(hp),energyPct=rounded(energy),efficiency=rounded(efficiency)})
    end
    function self:signal(kind,id)
        local session=self.session
        if session and session.running then emit(session,{type='local_defense',signal=kind,id=id}) end
    end
    function self:decision(v,index,reason,left,distance,dot,elapsed,lead)
        local session=self.session
        if not session or not session.running then return end
        v.decisions=v.decisions or {}
        local key=tostring(index)..':'..reason
        if v.decisions[key] then return end
        v.decisions[key]=true
        identify(session,v,{type='defense_decision',id=v.id,index=index,reason=reason,remainingMs=rounded(left),
            distance=rounded(distance),dot=rounded(dot),elapsedMs=rounded(elapsed),pingMs=self.pingMs,counterLeadMs=lead})
    end
    function self:duelEvent(action,key,detail)
        local session=self.session
        if session and session.running then emit(session,{type='duel',action=action,key=key,detail=detail}) end
    end
    function self:charge(action,ms,elapsed,reason,source)
        local session=self.session
        if session and session.running then
            emit(session,{type='parry_charge',action=action,targetMs=ms,elapsedMs=rounded(elapsed),reason=reason,actor=source and session.actors[source] or nil})
        end
    end
    function self:qInput(action,pulse,processed,moving)
        local session=self.session
        if not session or not session.running then return end
        local v=pulse and pulse.v
        identify(session,v,{type='dodge_input',action=action,id=v and v.id,index=pulse and pulse.index,
            elapsedMs=pulse and rounded((os.clock()-pulse.at)*1000),processed=processed,moving=moving})
    end
    function self:parry(kind,id,left,v,index)
        local s=self.session
        if s and s.running then identify(s,v,{type='parry_input',action=kind,id=id,index=index,remainingMs=rounded(left)}) end
    end
    state:subscribe(function(k)
        if k~='recordAttacks' then
            local session=self.session
            if session and session.running and table.find(recordedSettings,k) then
                emit(session,{type='defense_setting',key=k,value=state:get(k)})
            end
            return
        end
        if state:get(k) then
            if not self:start() then state:set(k,false) end
        else self:stop('manual') end
    end)
    ctx:connect(me.OnTeleport,function(stage)
        if (stage==Enum.TeleportState.Started or stage==Enum.TeleportState.InProgress) and self.session and self.session.running then
            self:stop('teleport')
            state:set('recordAttacks',false)
        end
    end)
    ui:button(section,'Сохранить JSON сейчас',function()
        if self.session and not self.session.closed then
            if self.session.running then state:set('recordAttacks',false)
            else flush(self.session,true) end
        end
    end)
    local elapsed=0
    ctx:connect(game:GetService('RunService').Heartbeat,function(dt)
        local s=self.session
        elapsed+=dt;if elapsed<1 then return end;elapsed=0
        if s and s.running then
            for t,row in pairs(s.tracks) do
                if not t.IsPlaying then closeTrack(s,t,'not_playing')
                elseif row.speed~=t.Speed then
                    row.speed=t.Speed;emit(s,{type='track_speed',track=row.serial,pos=rounded(t.TimePosition),speed=rounded(t.Speed)})
                end
            end
            if not flush(s,false) then
                close(s,'disk_error');state:set('recordAttacks',false)
            end
        end
        if self.lastError then status.Text='Ошибка записи: '..self.lastError
        elseif s then status.Text=(s.running and 'ЗАПИСЬ ИДЁТ' or (s.closed and 'JSON СОХРАНЁН' or 'JSON НЕ ЗАКРЫТ'))..' · '..s.trackCount..' анимаций · '..s.damage..' потерь HP · '..s.resolved..'/'..s.assetCount..' клипов'
        else status.Text='Запись выключена' end
    end)
    return self
end
return Recorder

end
modules['Combat'] = function()
local timings=import('AttackTimings')
local extra=import('AttackWarnings')
local models=import('ProjectileTimings')
local skills={}
local function indexSkills()
 local rs=game:GetService("ReplicatedStorage")
 local folder=rs:FindFirstChild("Animations")
 folder=folder and folder:FindFirstChild("Skills")
 if not folder then return end
 for _,o in folder:GetDescendants() do
  if o:IsA("Animation") then
   local k=o.AnimationId:match("%d+")
   local path=o:GetFullName():lower()
   if k and not path:find("victim") and not path:find("received") then
    skills[k]=(path:find("blood") or path:find("throw") or path:find("shot") or path:find("projectile")) and "range" or "skill"
   end
  end
 end
end
indexSkills()
-- Shrine: markerless Cleave plus separately stored model animations.
local cleave="122809440545627"
local fuga="81577373761077"
local shrineTimes={["81370721796051"]={167},["96562267312965"]={100}}
skills[cleave]="cleave"
skills[fuga]="range"
for key in pairs(shrineTimes) do skills[key]="range" end
local function matchHit(events,delta,forward,now,radius,targetPos)
 radius=radius or 350
 for i=#events,1,-1 do
  local e=events[i]
  local age=now-e.time
  if age>3.6 then continue end
  local diff=e.origin and targetPos and targetPos-e.origin or delta
  local d=diff.Magnitude
  local dot=d<.1 and 1 or (e.forward or forward):Dot(diff.Unit)
  if e.mode~="melee" and d>radius then continue end
  if e.mode=="cleave" then
   if age>=.06 and age<=.58 and (d<=18 or (dot>.35)) then return true end
  elseif e.mode=="range" then
   local model=models[e.key]
   local delay=model and (model.base+model.slope*d)/1000 or 0
   if (dot>.35 or d<=12) and age>=delay-.16 and age<=delay+.4+(model and 0 or math.min(2.6,d/130)) then return true end
  elseif e.mode=="skill" then
   if age<=.48+math.clamp((d-50)/200,0,1.2) and (d<=22 or (dot>.35)) then return true end
  elseif age<=.36 and d<=20 and dot>=0 then return true end
 end
 return false
end

local Combat={}
local input=game:GetService("UserInputService")
local me=game.Players.LocalPlayer
local function overQuickUse()
 local gui=me:FindFirstChildOfClass("PlayerGui")
 if not gui then return true end
 local quick=gui:FindFirstChild("QuickUse")
 if not quick or not quick.Enabled then return false end
 local pt=input:GetMouseLocation()
 for _,o in ipairs(gui:GetGuiObjectsAtPosition(pt.X,pt.Y)) do
  if o:IsDescendantOf(quick) and (o:IsA("GuiButton") or o:FindFirstAncestorWhichIsA("GuiButton")) then return true end
 end
 return false
end
local function id(t)
 return t.Animation and t.Animation.AnimationId:match("%d+")
end
local swings={
 ["122448811740656"]=true,
 ["134802543745542"]=true,
 ["90904254724634"]=true,
 ["84480899035485"]=true,
 ["115682836985352"]=true,
 ["113845492952241"]=true,
 ["76666617193590"]=true,
 ["83079488772165"]=true,
 ["133980024879316"]=true,
 ["138402579012853"]=true,
 ["106699847175089"]=true,
 ["114885965628069"]=true,
 ["76738655875828"]=true,
 ["117263180337470"]=true,
 ["131264225104702"]=true,
 ["79149957583697"]=true,
 ["108196071946094"]=true,
 ["99091954901506"]=true,
 ["72353314044400"]=true,
 ["113098899713813"]=true,
 ["88092119912221"]=true,
 ["97159266591450"]=true,
 ["129219825970806"]=true,
 ["97871419492813"]=true,
 ["109897397573410"]=true,
 ["123941658087022"]=true,
 ["132525400882417"]=true,
 ["95443048065332"]=true,
 ["116036214859348"]=true,
 ["123212570763147"]=true,
 ["113221060146609"]=true,
 ["72079164539979"]=true,
 ["116313779610588"]=true,
 ["133885005498321"]=true,
 ["85837361060590"]=true,
 ["79203493319419"]=true,
 ["77614346729916"]=true,
 ["92432336078269"]=true,
 ["100221521555535"]=true,
 ["113083274222386"]=true,
 ["79550318979253"]=true,
 ["95544096191559"]=true,
 ["115384582499378"]=true,
 ["139313562097224"]=true,
 ["91689246956989"]=true,
 ["125533154447488"]=true,
 ["101881527397162"]=true,
 ["132824928477057"]=true,
 ["87976492209737"]=true,
 ["73468041872357"]=true,
 ["113674790364890"]=true,
 ["87054292547448"]=true,
}
-- Capture 1798596766, build 1347: 22 + 23 + 12 local starts at speed 1
-- followed Q by 91-128 ms. The same side animations at 1.6 also occur without Q.
local extraDashes={['80022839770862']=true,['79256709188535']=true,['112485258107228']=true}
function Combat.localDash(key,track,inputAt,now)
 if key=='72679704918800' then return true end
 if game.PlaceVersion~=1347 or not extraDashes[key] or not inputAt then return false end
 local elapsed=now-inputAt
 return elapsed>=0 and elapsed<=.144 and track.Speed==1 and not track.Looped and track.Priority==Enum.AnimationPriority.Action2
end
function Combat.adapt(old,result)
 if result=="block" then return math.max(-35,old-10) end
 if result=="stun" then return math.min(35,old+10) end
 return old
end

function Combat.controls(ui,page,defense)
 local f=ui:section(defense,"ПОСЛЕ ПАРИРОВАНИЯ И АДАПТАЦИЯ")
 ui:toggle(f,"Адаптация M1–M4","adaptiveM1")
 ui:toggle(f,"Ранний F во время удара · тест","interrupt")
 ui:slider(f,"Доп. опережение, мс","earlyMs",0,120,5)
 ui:toggle(f,"Один клик после парирования","smartClick")
 ui:toggle(f,"Заряженный M1 после парирования","parryFlash")
 ui:slider(f,"Задержка перед M1, мс","clickMs",0,300,5)
 local hint=ui:label(f,"Заряд только после F, анимации и звука парирования при активном стане самого нападающего. Тайминг кольца в «Тактике».",12)
 hint.TextWrapped=true;hint.AutomaticSize=Enum.AutomaticSize.Y
 local d=ui:section(page,"Счётчик урона")
 ui:toggle(d,"Урон за серию","damageCounter")
 ui:slider(d,"Радиус урона, studs","damageRange",25,1000,25)
 ui:slider(d,"Сброс серии, сек","damageTime",1,15,1)
 ui:slider(d,"Размер текста","damageSize",12,42,1)
 ui:slider(d,"Смещение X","damageX",-300,300,5)
 ui:slider(d,"Смещение Y","damageY",-300,300,5)
 ui:input(d,"Цвет #RRGGBB","damageColor")
end
function Combat.new(api,ui,ready,release,isDown,flash,ring)
 local ctx,s=api.window,api.state
 local self={clicks=0,total=0,attempts=0}
 local label=ui:make("TextLabel",{Name="ComboDamage",Visible=false,BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(300,56),TextStrokeTransparency=.2,Font=Enum.Font.GothamBold,Text="",AutoLocalize=false},ctx.gui)
 local char,animator,conn,soundConn,pending,last,expires
 local duel=ring.duel
 local parryAnim,parrySound,opponent,pairedAt
 local function followEnabled()
  return s:get("smartClick") or s:get("parryFlash") or s:get("smartPunish")
 end
 local function disarm()
  last,pending,parryAnim,parrySound,opponent,pairedAt=nil,nil,nil,nil,nil,nil
 end
 function self:interruptCharge(reason)
  if s:get("parryFlash") or s:get("smartPunish") or (reason=="counter" and s:get("kickGuard")) then disarm() end
  ring.cancel(reason)
 end
 local hp,tracks={},{}
 local parries={}
 local rs=game:GetService("ReplicatedStorage")
 for _,path in ipairs({"Animations.Weapons","Models.Weapons","Animations.Combat.Parry"}) do
  local folder=rs
  for part in path:gmatch("[^.]+") do folder=folder and folder:FindFirstChild(part) end
  if folder then
   for _,o in folder:GetDescendants() do
    if o:IsA("Animation") and (o.Name=="Parry" or path=="Animations.Combat.Parry") then parries[o.AnimationId:match("%d+") or ""]=true end
   end
  end
 end
 local blocks,stuns={},{}
 local combatFolder=rs:FindFirstChild("Animations")
 combatFolder=combatFolder and combatFolder:FindFirstChild("Combat")
 for name,set in pairs({Block=blocks,Stun=stuns}) do
  local folder=combatFolder and combatFolder:FindFirstChild(name)
  if folder then
   for _,o in folder:GetDescendants() do
    if o:IsA("Animation") then set[o.AnimationId:match("%d+") or ""]=true end
   end
  end
 end
 self.offsets={}
 self.results={block=0,stun=0,parry=0}
 local attempt
 function self:isSwing(key) return swings[key] end
 function self:lead(key)
  return s:get("adaptiveM1") and swings[key] and (self.offsets[key] or 0) or 0
 end
 function self:trackPress(key,left)
  attempt=nil
  if s:get("adaptiveM1") and swings[key] then attempt={key=key,due=os.clock()+left/1000} end
 end
 local function outcome(result)
  if not attempt or not s:get("autoParry") or not s:get("adaptiveM1") then return end
  local dt=os.clock()-attempt.due
  if dt<-.09 or dt>.18 then return end
  local key=attempt.key
  attempt=nil
  self.results[result]+=1
  self.offsets[key]=Combat.adapt(self.offsets[key] or 0,result)
  -- A stun or a block can arrive before the next swing. Keep the existing
  -- bounded hold in that case. A confirmed parry can still arm smartClick.
  if isDown() and (result=="parry" or not (s:get("parryMode")=="Новая" and s:get("chainGuard") and s:get("holdThroughHit"))) then release() end
 end

 function self:enemyKind(key)
  if blocks[key] then return "Блок" end
  if stuns[key] then return "Оглушение" end
  if key=="72679704918800" then return "Рывок" end
  if parries[key] then return "Парирование" end
 end
 local mouseUpAt,verifyUntil
 self.followUps=0
 local function releaseMouse()
  if mouseUpAt then
   local ok,result=pcall(mouse1release)
   if ok and result~=false then mouseUpAt=nil end
  end
 end
 local events,watch={},{}
 local function mark(key,now)
  if not s:get("damageCounter") then return end
  if #events>=64 then table.remove(events,1) end
  local mode=skills[key] or (models[key] and "range" or "melee")
  local root=mode~="melee" and char and char:FindFirstChild("HumanoidRootPart")
  table.insert(events,{key=key,time=now,mode=mode,origin=root and root.Position,forward=root and root.CFrame.LookVector})
 end
 local function detach(t)
  local w=watch[t]
  if w then for _,c in ipairs(w.links) do c:Disconnect() end watch[t]=nil end
 end
 local function observeDamage(t,key)
  detach(t)
  local w={key=key,prev=-1,links={},marks=timings[key] or extra[key] or shrineTimes[key] or {}}
  watch[t]=w
  if key==cleave then mark(key,os.clock()-t.TimePosition/math.max(.1,t.Speed)) end
  if skills[key] and t.GetMarkerReachedSignal then
   for _,name in ipairs({"Hit","Damage","Shot","Impact","Strike","Kick","Slash","Slam","Explode","Bite","Punch","Cut","Palm","Release","Detonate","Fire","Lash","Slice"}) do
    table.insert(w.links,t:GetMarkerReachedSignal(name):Connect(function()
     if watch[t]==w then mark(key,os.clock()) end
    end))
   end
  end
 end

 local losses,lastDamage,damageConn={},-math.huge,nil
 local function clear()
  if damageConn then damageConn:Disconnect() damageConn=nil end
  table.clear(losses)
  lastDamage=-math.huge
  releaseMouse()
  disarm()
  ring.cancel("reset")
  verifyUntil=nil
  attempt=nil
  if soundConn then soundConn:Disconnect() soundConn=nil end
  if conn then conn:Disconnect() conn=nil end

  for h,w in pairs(hp) do w.conn:Disconnect() hp[h]=nil end
  for t in pairs(watch) do detach(t) end table.clear(events)
  table.clear(tracks)
  self.kickAt,self.dashAt,self.pressureAt,self.stunTrack,self.qInputAt=nil,nil,nil,nil,nil
  char,animator,pending,last,expires=nil,nil,nil,nil,nil
  self.total=0 label.Visible=false
 end
 local function safe()
  local h=char and char:FindFirstChildOfClass("Humanoid")
  return h and h.Health>0 and char==me.Character and ready() and not ctx.window.Visible
 end
 function self:arm(source)
  if not followEnabled() or not safe() then return end
  if not source and isDown() and last then return end
  self:interruptCharge("defense")
  last=os.clock()
  pending,parryAnim,parrySound,opponent,pairedAt=nil,nil,nil,source,nil
 end
 ctx:connect(input.InputBegan,function(i,used)
  if i.KeyCode==Enum.KeyCode.F and (not used or not s:get("parryFlash")) then self:arm() end
  if i.KeyCode==Enum.KeyCode.Q and not used then self:interruptCharge("dodge") end
  if i.UserInputType==Enum.UserInputType.MouseButton1 then disarm() end
 end)
 ctx:connect(input.WindowFocusReleased,function() releaseMouse() disarm() end)
 s:subscribe(function(k)
  if k=="smartPunish" or k=="parryFlash" or (k=="smartClick" and not s:get("parryFlash")) then disarm() end
 end)
 local function confirm(signal)
  local now=os.clock()
  if not last or now-last>.65 or not safe() or not followEnabled() then return end
  if s:get("parryFlash") or s:get("smartPunish") then
   -- The two PvP captures paired local animation and root sound within 0..8 ms.
   -- Allow scheduling jitter, but never use an unpaired animation to charge.
   if signal=="animation" then parryAnim=now else parrySound=now end
   if not parryAnim or not parrySound or math.abs(parryAnim-parrySound)>.05 then return end
   pairedAt=now
   ring.log("paired",nil,math.abs(parryAnim-parrySound)*1000)
  end
  last=nil
  if isDown() then release() end
  pending=now+s:get("clickMs")/1000
 end
 -- Local action evidence from captures 1798127645 and 1798127907.
 local function played(t)
  local key=id(t)
  local signal
  if key=="113368956609338" or key=="119462565345744" then
   self.kickAt=os.clock()
   signal=key=="113368956609338" and "counter_windup" or "counter_kick"
  elseif Combat.localDash(key,t,self.qInputAt,os.clock()) then
   self.dashAt=os.clock()
   self.qInputAt=nil
   signal="dash"
  elseif parries[key] then signal="parry"
  elseif blocks[key] then signal="block"
  elseif stuns[key] then self.stunTrack=t signal="stun" end
  if signal=="stun" or signal=="block" then self.pressureAt=os.clock() end
  if signal and self.onDefense then self.onDefense(signal,key) end
  if swings[key] and verifyUntil and os.clock()<=verifyUntil then
   self.followUps+=1
   verifyUntil=nil
   pending=nil
  end
  if swings[key] then pending=nil end
  if signal and signal~="parry" then self:interruptCharge(signal) end
  if parries[key] then outcome("parry") confirm("animation") elseif blocks[key] then outcome("block") elseif stuns[key] then outcome("stun") end
  if timings[key] and not t.Looped then tracks[t]=timings[key] end
  if skills[key] or timings[key] or extra[key] then observeDamage(t,key) end
 end
 function self:windingUp()
  for t,points in pairs(tracks) do
   if t.IsPlaying and t.TimePosition*1000<points[1] then return true end
  end
  return false
 end
 function self:early()
  if s:get("interrupt") and safe() then
   for t in pairs(tracks) do if t.IsPlaying then return s:get("earlyMs") end end
  end
  return 0
 end
 local function display()
  label.Position=UDim2.new(.5,s:get("damageX"),.5,s:get("damageY"))
  label.TextSize=s:get("damageSize")
  label.TextColor3=Color3.fromHex(s:get("damageColor"))
  label.Text=string.format("%s%.1f DMG",self.estimated and "≈ " or "",self.total)
  label.Visible=true
  label.ZIndex=10
 end
 local function addLoss(amount,exact)
  if not expires or os.clock()>expires then self.total=0 self.estimated=false end
  self.total+=amount
  self.estimated=self.estimated or not exact
  expires=os.clock()+s:get("damageTime")
  display()
 end
 local function damage(h,before,after)
  local amount=before-math.max(0,after)
  if amount<=0 or not s:get("damageCounter") or not char or h:IsDescendantOf(char) then return end
  local tag=h:FindFirstChild("creator") or (h.Parent and h.Parent:FindFirstChild("creator"))
  if tag and tag:IsA("ObjectValue") and tag.Value then
   if tag.Value==me or tag.Value==char then addLoss(amount,true) end
   return
  end
  local own=char:FindFirstChild("HumanoidRootPart")
  if not own or not h.RootPart then return end
  local delta=h.RootPart.Position-own.Position
  local now=os.clock()
  local radius=s:get("damageRange")
  local predicted=matchHit(events,delta,own.CFrame.LookVector,now,radius,h.RootPart.Position)
  if delta.Magnitude>radius and not predicted then return end
  if #losses>=128 then table.remove(losses,1) end
  table.insert(losses,{time=now,amount=amount,predicted=predicted})
 end
 local function settle(now)
  for i=#losses,1,-1 do
   local item=losses[i]
   if now-item.time>=.09 then
    table.remove(losses,i)
    local signal=math.abs(item.time-lastDamage)<=.08
    if signal or item.predicted then addLoss(item.amount,false) end
   end
  end
 end

 function self:canKick(now)
  if not s:get("kickGuard") then return true end
  return not mouseUpAt and not pending and not ring.holding() and not duel.key and now>=duel.untilKick
      and not self:windingUp() and not input:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
 end
 local nextScan=0
 function self:update(now)
  if mouseUpAt and (now>=mouseUpAt or not safe() or not (s:get("smartClick") or s:get("smartPunish"))) then releaseMouse() end
  local count=s:get("damageCounter")
  local ch=me.Character
  local h=ch and ch:FindFirstChildOfClass("Humanoid")
  local a=h and h:FindFirstChildOfClass("Animator")
  if not (count or s:get("recordAttacks") or s:get("autoDodge") or s:get("autoCounter") or (s:get("autoParry") and (s:get("adaptiveM1") or (s:get("parryMode")=="Новая" and s:get("chainGuard")))) or s:get("interrupt") or s:get("duelStats") or s:get("comboBreaker") or s:get("learnDefense") or followEnabled()) or not a or h.Health<=0 then
   if char then clear() end
   return
  end
  if a~=animator then
   clear()
   char,animator=ch,a
   damageConn=ch:GetAttributeChangedSignal("DealtDamage"):Connect(function()
    if ch==char and ch:GetAttribute("DealtDamage")==true then lastDamage=os.clock() end
   end)
   conn=a.AnimationPlayed:Connect(played)
   soundConn=ch.DescendantAdded:Connect(function(o)
    if ch==char and o:IsA("Sound") and o.Parent==h.RootPart and o.Name:match("^Parry[123]$") then
     if self.onDefense then self.onDefense("parry_sound",o.Name) end
     confirm("sound")
    end
   end)
   for _,t in a:GetPlayingAnimationTracks() do if timings[id(t)] or extra[id(t)] or skills[id(t)] then played(t) end end
  end
  if (pending or last) and (not followEnabled() or not safe() or (last and now-last>.65)) then disarm() end
  if pending and now>=pending then
   if now-pending>.35 or overQuickUse() then
    if s:get("parryFlash") then ring.log("skipped",nil,nil,"timeout_or_ui") end
    disarm()
   elseif not mouseUpAt and not isDown() and not input:IsKeyDown(Enum.KeyCode.F) and not input:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
    local source,stamp=opponent,pairedAt
    local stunned=s:get("parryFlash") and duel:stunTarget(source,stamp,now)
    if s:get("parryFlash") and stamp and not stunned and now-stamp<.10 then
     -- Let replication catch up without blocking other defenses or advancing M1.
     pending=math.min(stamp+.10,now+.005)
    else
     if s:get("parryFlash") and not stunned then ring.log("skipped",nil,nil,"no_attacker_stun",opponent) end
     source=source or stunned or (s:get("smartPunish") and now<duel.recall and duel.focus or nil)
     disarm()
     local choice=ring.choose(source,now,not not stunned)
     if choice=="skip" then
      duel:record("punish_skip")
     elseif choice=="R" then
      if duel:tap("R",0x52,.055) then
       duel.totals.heavy+=1;duel:record("punish_R")
      end
     elseif choice=="charge" then
      if ring.start(source,stamp) then
       duel.totals.charge+=1
       verifyUntil=now+.55
       self.clicks+=1
      end
     else
      local pulse=type(mouse1press)=="function" and type(mouse1release)=="function"
      local ok,res=pcall(pulse and mouse1press or mouse1click)
      if ok and res~=false then
       verifyUntil=now+.55
       duel.totals.quick+=1;duel:record("punish_M1")
       if pulse then mouseUpAt=now+.075 end
       self.clicks+=1
      else flash("Ошибка mouse1click") end
     end
    end
   end
  end
  for t in pairs(tracks) do if not t.IsPlaying then tracks[t]=nil end end
  for t,w in pairs(watch) do
   if not t.IsPlaying then
    if count and w.key==fuga and t.Length>0 and w.prev>=t.Length*1000-250 then mark(w.key,now) end
    detach(t)
   else
    local pos=t.TimePosition*1000
    if pos<w.prev-100 then w.prev=-1 end
    if count and t.Speed~=0 then
     for _,ms in ipairs(w.marks) do
      if w.prev<ms-55 and pos>=ms-55 and pos<=ms+180 then mark(w.key,now) end
     end
    end
    if t.Speed~=0 then w.prev=pos end
   end
  end
  if count then settle(now) else table.clear(events) table.clear(losses) end
  if expires and (not count or now>expires) then label.Visible=false expires=nil self.total=0 end
  if now<nextScan then return end
  nextScan=now+.2
  if expires then display() end
  local keep={}
  if count and h.RootPart then
   local function watchEnemy(enemy)
    if enemy and enemy~=h then
     keep[enemy]=true
     if not hp[enemy] then
      local prev=enemy.Health
      hp[enemy]={conn=enemy.HealthChanged:Connect(function(value)
       local before=prev
       prev=value
       damage(enemy,before,value)
      end)}
     end
    end
   end
   for _,target in pairs(api.registry.targets) do watchEnemy(target.humanoid) end
   local world=workspace:FindFirstChild("World")
   local entities=world and world:FindFirstChild("Entities")
   if entities then
    for _,actor in ipairs(entities:GetChildren()) do watchEnemy(actor:FindFirstChildOfClass("Humanoid")) end
   end
  end
  for enemy,w in pairs(hp) do if not keep[enemy] then w.conn:Disconnect() hp[enemy]=nil end end
 end
 self.stop=clear
 return self
end
return Combat

end
modules['Response'] = function()
local Response={}
-- Build 1353, capture 1798756024. Three paired parries at 332/333/337 ms
-- stopped the track at position .200. The later burn is already inside the grab.
Response.heatedId='105885520781405'
Response.heatedContact={200}
function Response.heatedApproach(track)
    -- Recorder precision is 1 ms. The grab slows to ~.033, a miss speeds up.
    return track.IsPlaying and not track.Looped and track.Priority==Enum.AnimationPriority.Action2
        and math.round(track.Speed*1000)==600 and track.TimePosition>=0
        and track.TimePosition*1000<Response.heatedContact[1]
end
-- Build 1328, captures 1798126694 / 1798127645. Animation time in ms.
Response.freeze={
    ['122448811740656']=200,['90904254724634']=200,['134802543745542']=200,['84480899035485']=200,
    ['133980024879316']=200,['138402579012853']=200,['106699847175089']=200,['114885965628069']=200,
    ['79550318979253']=200,['95544096191559']=200,['115384582499378']=300,['139313562097224']=183,
}
-- Earliest large local HP drop, not a replacement for the underlying asset markers.
-- Batto: 1054/1067/1071, Rending: 992/1004. Defense only, optional.
Response.delayed={['127944602337005']={1054},['105859478049882']={992}}
-- Build 1328 capture 1798130486, Kukuru Swordsman, track 78 (Hit keyframe).
Response.kukuru={['86658178559568']={383}}
-- Capture 1798132437 (1328). Ogi Batto: local HP loss at 1012 and 1017 ms.
Response.ogiBatto={1012}
local katanaStep={['133980024879316']=1,['138402579012853']=2,['106699847175089']=3,['114885965628069']=4}
function Response.step(id) return katanaStep[id] end
function Response.wideHit(v,d,dot,chain,ogi)
    if ogi and v.profile=="Ogi Zen'in" then
        -- Burst hit at dot -1. Critical hit after a facing rejection at 6.927 studs.
        -- The farthest rejected approach followed by damage was 15.92 studs.
        if v.id=='76378206596976' and d<=15.92 then return true end
        if v.id=='123960549713219' and d<=7 then return true end
    end
    if not chain or not katanaStep[v.id] or d>6 then return false end
    -- Only widen past the side plane for successive swings or a close charge release.
    return dot>=0 or (v.followUp and dot>=-.75) or (v.charged and d<=3 and dot>=-.1)
end
function Response.lateCut(id,profile)
    if profile=="Ogi Zen'in" and id=='127944602337005' then return Response.ogiBatto end
    -- Ogi took the normal Rending path (HP loss at 756, marker 757).
    if id=='105859478049882' and profile~="Maki Zen'in" then return nil end
    -- Swordsman track in 1798130486: F released 139 ms before isolated loss at 1054.
    if profile then return Response.delayed[id] end
end
function Response.closeSweep(id,reason,distance,dot)
    -- Kukuru Captain, 441.930: 4.356 studs, dot 0.121. Use the close melee cone.
    return id=='105859478049882' and reason=='facing' and distance<=6 and dot>=0
end
-- Policy margins in real milliseconds. Capture 1798130486 showed local
-- dash at +92 ms and Counter Kick windups at +82/+84/+93 ms.
function Response.budget(left,lead,guard,limited)
    if not guard then return true end
    return math.min(left,lead)>=(limited and 180 or 130)
end
-- These are the existing input debounce limits, not a server cooldown.
function Response.canPressF(at,lastPress,lastUp)
    return at-lastUp>=.016 and at-lastPress>.12
end
function Response.parryGap(now,left,lastPress,lastUp,assist)
    if not Response.canPressF(now+left/1000,lastPress,lastUp) then return 'q_f_gap' end
    if assist then return assist:parryRestriction() end
end
-- Build 1328 PvP captures 1798134398, 1798135500 and 1798136308.
-- Policies are choices, not claims about unblockable hits. Keep asset times intact.
local reactions={
    ['77614346729916']='F',['92432336078269']='F',['100221521555535']='Counter',['113083274222386']='F',
    ['81177407930567']='Q', -- Playful Cloud Critical
    ['88092119912221']='Counter',['97159266591450']='F',['129219825970806']='F',['97871419492813']='F',
    ['91054245077721']='Counter',['85365041191524']='Q', -- Tanto RunAttack / Critical
    ['111715596474174']='Q',['72773342431545']='F', -- Shade Step / Blade Flurry
    ['79550318979253']='Counter',['95544096191559']='F',['115384582499378']='F',['139313562097224']='F',
    ['122677797309770']='Counter',
}
-- Only these six policy IDs have matching contact markers in build 1347, capture 1798574739.
local verified1347={
    ['88092119912221']=true,['97159266591450']=true,['129219825970806']=true,
    ['85365041191524']=true,['111715596474174']=true,['72773342431545']=true,
}
function Response.supportsPolicy(version,id)
    return version==1328 or (version==1347 and verified1347[id]==true)
end
function Response.route(id,charged)
    local choice=reactions[id]
    if charged and choice=='Counter' and (id=='88092119912221' or id=='100221521555535') then return 'F' end
    return choice
end
function Response.pvpAngle(id,d,dot,charged)
    -- Only relax the cone inside the user's range and at close contact.
    if not reactions[id] then return false end
    if d<=6 and dot>=0 then return true end
    if id=='81177407930567' then return d<=3 and dot>=-.13 end
    if id=='77614346729916' then return d<=4.61 and dot>=-.93 end
    if id=='129219825970806' then return d<=4.05 and dot>=-.85 end
    if id=='88092119912221' and charged then return d<=1.55 and dot>=-.77 end
    return false
end
-- Extend the hold through observed late contact, without inventing extra hits.
-- Blade Flurry: block at 213/329/679/796, final parry at 1017 (track 4933).
local lastContact={['72773342431545']=1017,['85365041191524']=1285,['111715596474174']=854,['81177407930567']=1094}
function Response.extendHold(id,pos,speed,duration)
    local last=lastContact[id]
    if not last or speed<=0 then return duration end
    return math.max(duration,math.min((last-pos*1000)/speed+30,id=='72773342431545' and 1100 or 500))
end
function Response.advance(v,pos,speed,impact,now)
    if pos>=impact then v.pauseAt=nil; return false end
    if speed<=0 then
        v.pauseAt=v.pauseAt or now
        return false
    end
    if not v.pauseAt then return false end
    local duration=now-v.pauseAt
    v.pauseAt=nil
    if duration<.045 then return false end
    v.charged=true
    v.guardUntil=nil
    v.fired[1]=nil
    v.tried=nil
    v.failedQ=nil
    v.decisions=nil
    return true
end
function Response.kickWindow(id,route,left,guard,version)
    local reserve=guard and (left>=180 and 75 or 35) or 0
    if version==1347 then
        -- 1798574739: windups at +106/+124 ms led to kicks. The +206 ms
        -- windup came after the predicted contact. Keep a fallback for F.
        if guard and left>=180 then reserve=55 end
        return .135,reserve
    end
    if route=='Counter' then
        return id=='100221521555535' and .16 or .12,guard and (id=='100221521555535' and 25 or 35) or 0
    end
    return .105,reserve
end
function Response.ack(action,stamp,now,left)
    if stamp and stamp>=action.at then return 'confirmed' end
    if now>=action.deadline or left<=action.reserve then return 'missed' end
    return 'waiting'
end
return Response
end
modules['Duel'] = function()
local Duel={}
Duel.__index=Duel
local function weak() return setmetatable({},{__mode='k'}) end
local function mid(a)
    local b=table.clone(a)
    table.sort(b)
    return b[math.ceil(#b/2)]
end
-- Display only. Weapon cards, https://calamityrobloxguide.wiki/heavenly-restriction
local reaches={SplitSoul=9,InvertedSpear=7,PlayfulCloud=9,ThousandMiles=9.8,Kamutoke=8.5,DualPistols=78}
-- Build 1328: shortest repeated non-looped starts per player in the supplied
-- PvP logs (2437, 4398, 5500, 6308, 9511). These are repeat intervals, not server CDs.
local observed={
    ['98637520413602']={'Uproot',10.043},['124516460444724']={'Fist R',5.466},
    ['81177407930567']={'Cloud R',9.809},['119462565345744']={'Counter Kick',18.645},
    ['91054245077721']={'Tanto Run',8.799},['87354563021450']={'Viper Fang',13.158},
    ['85365041191524']={'Tanto R',7.271},['111715596474174']={'Shade Step',18.156},
    ['72773342431545']={'Blade Flurry',24.969},['95374094678404']={'Katana Run',6.378},
    ['122677797309770']={'Split Soul R',7.583},['139248688742108']={'Three Stroke',23.247},
    ['97698435476800']={'Full Moon',34.505},['73294739111751']={'Whirling Cut',21.564},
    ['92985618493313']={'Rising Cut',23.758}
}
local strokeContact={558,1258,1792}
local multi={['139248688742108']=true,['97698435476800']=true,['122844540249568']=true,['122677797309770']=true}
local keys={'F','Q','Counter'}
local function stats()
    return {parry=0,block=0,stun=0,hit=0,counter=0,dash=0,quick=0,heavy=0,charge=0,feint=0,burst=0}
end
function Duel.new(s)
    return setmetatable({s=s,totals=stats(),enemies=weak(),blockMisses=weak(),scores={},count=0,streak=0,failed=0,
        good=0,samples={},history={},untilKick=0,comboUntil=0,retreatUntil=0,chain=0,stunAt=-10,
        lastAnim=-10,lastSound=-10,lastPair=-10,lastKick=-10,recall=0},Duel)
end
function Duel:record(action,key,detail)
    if self.logger and self.s:get('recordAttacks') then self.logger(action,key,detail) end
end
function Duel:track(o,track,id,now,kind,existing)
    local spec=observed[id]
    -- Capture 1798150492, 120.686 / 132.672 / 140.747. An unnamed Action4
    -- is only evidence of stagger when the same actor also plays its parry cue.
    local stagger=game.PlaceVersion==1328 and id=='91811454074427' and track.Priority.Name=='Action4'
    local parry=kind=='Парирование' or (game.PlaceVersion==1328 and (id=='82976539199649' or id=='80452368756792'))
    if not spec and not kind and not stagger and not parry then return end
    local state=self.enemies[o]
    if not state then state={cd={}};self.enemies[o]=state end
    if kind then state.track=track;state.kind=kind end
    if not existing and not track.Looped then
        if kind=='Оглушение' then state.stun=track;state.stunAt=now end
        if parry then state.pairAt=now end
        if stagger then state.stagger=track;state.staggerAt=now end
    end
    if not spec or existing or track.Looped then return end
    local item=state.cd[id]
    if item and item.track==track and now-item.at<.1 then return end
    local interval=item and item.interval or (game.PlaceVersion==1328 and spec[2] or nil)
    if item and now-item.at>math.max(0,track.Length) then
        interval=math.min(interval or math.huge,now-item.at)
    end
    state.cd[id]={name=spec[1],at=now,interval=interval,track=track}
end
function Duel:stunTarget(source,stamp,now)
    if not stamp or now<stamp or now-stamp>.45 then return end
    local function evidence(o,state)
        if not state or not o.Parent then return end
        if state.stun and state.stun.IsPlaying and math.abs(state.stunAt-stamp)<=.10
            and (source or state.pairAt and math.abs(state.pairAt-stamp)<=.05) then return 'stun' end
        if state.stagger and state.stagger.IsPlaying and state.pairAt
            and math.abs(state.pairAt-stamp)<=.05 and math.abs(state.staggerAt-state.pairAt)<=.05 then
            return 'paired_stagger'
        end
    end
    if source then
        local kind=evidence(source,self.enemies[source])
        if kind then return source,kind end
        return
    end
    -- Manual F has no recorded attacker. Require one unambiguous paired target.
    local seen,kind
    for o,state in pairs(self.enemies) do
        local value=evidence(o,state)
        if value and self.valid(o) then
            if seen then return end
            seen,kind=o,value
        end
    end
    return seen,kind
end
function Duel:cooldowns(o,now)
    local state=self.enemies[o]
    if not state then return 'Повторы · нет данных' end
    local list={}
    for _,v in pairs(state.cd) do
        local t=v.interval and v.interval-(now-v.at)
        if t and t>0 then list[#list+1]={left=t,name=v.name} end
    end
    table.sort(list,function(a,b)return a.left<b.left end)
    local out={}
    for i=1,math.min(3,#list) do out[i]=string.format('%s ~%.1f с',list[i].name,list[i].left) end
    return #out>0 and table.concat(out,'   ') or 'Повторы · нет таймера'
end
function Duel:multi(v)
    return self.s:get('multiDefense') and game.PlaceVersion==1328 and multi[v.id] and not self.s:get('hitTimes')[v.id]
end
function Duel:hold(v,index,speed,raw,points,duration)
    local late=v.id=='139248688742108' and strokeContact[index]
    -- Latest observed contact in log 9511. Do not change the asset markers.
    local margin=late and math.max(0,(late-points[index])/speed) or 0
    return math.max(duration,math.min(1100,raw+margin+35))
end
function Duel:sample(id,key,value)
    if not self.s:get('learnDefense') then return end
    local row=self.scores[id]
    if not row then
        if self.count>=256 then return end
        self.count+=1;row={};self.scores[id]=row
    end
    local b=row[key] or {n=0,sum=0}
    if b.n>=8 then b.sum*=.875;b.n=7 end
    b.sum+=value;b.n+=1;row[key]=b
    self:record('outcome',id,key..' '..value)
end
function Duel:attempt(v,index,key,now,left)
    local learn=self.s:get('learnDefense') and v.player
    local fallback=self.s:get('dodgeFallbackOnly')
    if not (learn or fallback) or self.s:get('hitTimes')[v.id] then return end
    self:finish(now)
    local a={v=v,index=index,id=v.id,charged=v.charged,key=key,due=now+left/1000,learn=learn}
    if fallback and key=='Q' then self:blockResult(a,false) end
    self.trial=(learn or key=='F') and a or nil
end
function Duel:finish(now)
    local a=self.trial
    if a and now>a.due+.18 then
        if a.learn and a.started then self:sample(a.id,a.key,1) end
        self.trial=nil
    end
end
function Duel:miss(v,index)
    local a=self.trial
    if not a or a.v~=v or a.index~=index then return end
    if a.key=='F' then self:blockResult(a,true) end
    if a.learn then self:sample(a.id,a.key,0) end
    self.trial=nil
end
-- Separate normal and held contacts. A stun is evidence of a failed
-- defense, not an engine signal that the attack is unblockable.
local function contactSlot(index,charged)
    return charged and -index or index
end
function Duel:blockResult(a,miss)
    local enemy=a.v.o
    if not enemy or not self.s:get('dodgeFallbackOnly') then return end
    local row=self.blockMisses[enemy]
    if not row then
        if not miss then return end
        row={};self.blockMisses[enemy]=row
    end
    local hits=row[a.id]
    if not hits then
        if not miss then return end
        hits={};row[a.id]=hits
    end
    local slot=contactSlot(a.index,a.charged)
    hits[slot]=miss and math.min(2,(hits[slot] or 0)+1) or nil
end
function Duel:select(v,index,route,swing,heavy)
    local choice=self:policy(v,index,route,swing,heavy)
    local s=self.s
    if not s:get('autoParry') or not (s:get('dodgeFallbackOnly') or s:get('dodgeNoParry')) then return choice end
    if self:multi(v) and index>1 then return 'F' end
    local row=self.blockMisses[v.o]
    local hits=row and row[v.id]
    if hits and hits[contactSlot(index,v.charged)]==2 and s:get('autoDodge') and not s:get('hitTimes')[v.id] then
        return 'Q'
    end
    if s:get('autoCounter') and (choice=='Counter' or (heavy and not choice)) then return 'Counter' end
    return 'F'
end
function Duel:policy(v,index,route,swing,heavy)
    local s=self.s
    if not v.player or s:get('hitTimes')[v.id] then return route end
    if self:multi(v) and index>1 and s:get('autoParry') then return 'F' end
    if s:get('antiHR') then
        if swing and not heavy then route='F'
        elseif multi[v.id] and v.id~='122677797309770' then route='Q'
        elseif heavy then route='Counter' end
    end
    local row=s:get('learnDefense') and self.scores[v.id]
    if not row then return route end
    local choice,best=nil,-1
    for _,k in ipairs(keys) do
        local enabled=(k=='F' and s:get('autoParry')) or (k=='Q' and s:get('autoDodge')) or (k=='Counter' and s:get('autoCounter'))
        local b=row[k]
        if enabled then
            local score=b and (b.sum+1)/(b.n+2) or .5
            if k==route then score+=.08 end
            if score>best then choice,best=k,score end
        end
    end
    local evidence=false
    for _,b in pairs(row) do if b.n>=2 then evidence=true end end
    return evidence and choice or route
end
function Duel:loss(now)
    self.lossAt=now
    self:matchLoss()
end
function Duel:matchLoss()
    if not self.lossAt or self.countedStun==self.stunAt or math.abs(self.lossAt-self.stunAt)>.08 then return end
    self.totals.hit+=1
    self.countedStun=self.stunAt
    self.lossAt=nil
end
function Duel:signal(kind,now)
    self:finish(now)
    local a=self.trial
    local t=self.totals
    if kind=='parry' then self.lastAnim=now
    elseif kind=='parry_sound' then self.lastSound=now
    elseif kind=='stun' then
        if now-self.stunAt<.08 then return end
        self.chain=now-self.stunAt<=.9 and self.chain+1 or 1
        self.stunAt=now;t.stun+=1;self:matchLoss()
        if self.chain>=2 then
            if self.s:get('comboBreaker') then self.comboUntil=now+.75 end
            if self.s:get('disengage') then self.retreatUntil=now+.75 end
        end
    elseif kind=='block' then t.block+=1
    elseif kind=='dash' then t.dash+=1;self:escaped()
    elseif kind=='counter_kick' then t.counter+=1;self.lastKick=now;self:escaped() end
    if kind=='parry' or kind=='parry_sound' then
        if math.min(self.lastAnim,self.lastSound)<=self.lastPair or math.abs(self.lastAnim-self.lastSound)>.05 then return end
        self.lastPair=now;self:escaped()
        if now-self.lastKick<.05 or now<self.untilKick then return end
        t.parry+=1;kind='paired'
    end
    if not a then return end
    if (kind=='dash' and a.key=='Q') or (kind=='counter_kick' and a.key=='Counter') then a.started=true end
    if now<a.due-.14 then return end
    if kind=='stun' then self:miss(a.v,a.index)
    elseif a.key=='F' and (kind=='paired' or kind=='block') then
        self:blockResult(a,false)
        if a.learn then self:sample(a.id,a.key,kind=='paired' and 1 or .6) end
        self.trial=nil
    end
end
function Duel:escaped()
    self.chain=0;self.comboUntil=0;self.retreatUntil=0
end
function Duel:reset()
    table.clear(self.blockMisses)
    self:escaped();self.trial=nil;self.untilKick=0;self.stunAt=-10
    self.lossAt=nil;self.countedStun=nil;self.lastAnim=-10;self.lastSound=-10;self.lastPair=-10;self.lastKick=-10
    self.threat=nil;self.nextHit=nil;self.focus=nil;self.recall=0
    self:release(true)
end
function Duel:feint(v,first,ended)
    if not self.s:get('feints') or not first or v.cancelled then return false end
    local t=v.track
    if t.TimePosition*1000>=first or t.Looped then return false end
    -- Zero speed by itself is a charge, never a cancellation.
    if not ended and not (t.Speed>0 and t.WeightTarget==0 and t.WeightCurrent>0) then return false end
    v.cancelled=true;self.totals.feint+=1
    if self.trial and self.trial.v==v then self.trial=nil end
    self:record('cancelled_swing',v.id,math.round(t.TimePosition*1000))
    return true
end
function Duel:released(ms,elapsed,offset,now)
    if not (self.s:get('bfTracker') or self.s:get('bfCalibrate')) then return end
    local a={ms=ms,elapsed=elapsed,base=ms-offset,at=now}
    if self.latest and self.latest.base~=a.base then
        table.clear(self.samples);table.clear(self.history);self.streak=0
    end
    if self.latest and self.latest.hit==nil then self.streak=0 end
    self.tries=(self.tries or 0)+1
    self.latest=a
    if #self.history>=32 then table.remove(self.history,1) end
    table.insert(self.history,a)
    self:record('bf_release',ms,math.round(elapsed))
end
function Duel:mark(hit)
    local a=self.latest
    if not a or a.hit~=nil or not (self.s:get('bfTracker') or self.s:get('bfCalibrate')) then return false end
    a.hit=hit
    if hit then
        self.good+=1;self.streak+=1
        if self.s:get('bfCalibrate') and math.abs(a.elapsed-a.ms)<100 then
            if #self.samples>=9 then table.remove(self.samples,1) end
            table.insert(self.samples,a.elapsed-a.base)
        end
    else self.failed+=1;self.streak=0 end
    self:record(hit and 'bf_confirmed_manual' or 'bf_miss_manual',a.ms,math.round(a.elapsed))
    return true
end
function Duel:proposal()
    if #self.samples<3 then return end
    local drift={}
    for _,a in ipairs(self.history) do
        if math.abs(a.elapsed-a.ms)<100 then drift[#drift+1]=a.elapsed-a.ms end
    end
    if #drift>0 then return math.clamp(math.round((mid(self.samples)-mid(drift))/5)*5,-400,1600) end
end
function Duel:reserved(name)
    for k,val in pairs(self.s.values) do
        if val==name and (k=='hotkey' or k:sub(1,5)=='bind_') then return true end
    end
    return false
end
function Duel:tap(key,code,duration)
    if self.key or self:reserved(key) or self.input:IsKeyDown(Enum.KeyCode[key])
        or type(keypress)~='function' or type(keyrelease)~='function' then return false end
    local ok,result=pcall(keypress,code)
    if not ok or result==false then return false end
    self.key=code;self.up=os.clock()+duration;self.retry=0
    return true
end
function Duel:release(force)
    if not self.key then return end
    for _=1,force and 3 or 1 do
        local ok,result=pcall(keyrelease,self.key)
        if ok and result~=false then self.key=nil;return end
        self.retry+=1
        if self.retry>=3 then
            self.flash('Ошибка ввода · отпусти '..(self.key==0x52 and 'R' or 'S'))
            self.key=nil;return
        end
    end
end
function Duel:punish(source,ms,canR,now,stunned)
    if self.s:get('kickGuard') and now<self.untilKick then return 'skip' end
    if not self.s:get('smartPunish') then
        if self.s:get('parryFlash') then return stunned and 'charge' or 'skip' end
        return 'quick'
    end
    if not source or not self.valid(source) then return 'skip' end
    local gap=self.nextHit and self.nextHit-now or math.huge
    if gap<=.18 then return 'skip' end
    if gap<=.45 or now-self.stunAt<.75 then return 'quick' end
    if ms and stunned and gap>ms/1000+.12 then return 'charge' end
    if canR and gap>.55 then return 'R' end
    return 'quick'
end
function Duel:mount(api,hud,flash)
    local ctx,s=api.window,self.s
    local ui=ctx.ui
    self.input=game:GetService('UserInputService')
    self.flash=flash
    local page=ctx:tab('PvP')
    local function text(p,str)
        local l=ui:label(p,str,13)
        l.TextWrapped=true;l.AutomaticSize=Enum.AutomaticSize.Y
        return l
    end
    local p=ui:section(page,'ДУЭЛЬ  /  ПРОФИЛЬ')
    text(p,'Против игроков включи их учёт в «Защите». Профиль сохраняет твои настройки F, Q и Counter Kick.')
    ui:toggle(p,'Anti HR · быстрые противники','antiHR')
    text(p,'Профиль включается вручную. Приоритет F против обычных ударов, Counter Kick против тяжёлых, Q против серий катаны.')
    ui:toggle(p,'Smart Punish · M1, заряд или R','smartPunish')
    text(p,'Заменяет короткий клик после парирования. Для заряда включи заряженный M1 в «Защите».')
    ui:toggle(p,'Не совмещать M1 и Counter Kick','kickGuard')
    ui:toggle(p,'Распознавать отмену замаха','feints')
    ui:toggle(p,'Защита от серий катаны','multiDefense')
    ui:toggle(p,'Адаптивный выбор F / Q / Counter','learnDefense')
    text(p,'Выбор по исходам за текущую сессию. Действуют включённые способы защиты, лимиты дистанции и ручные тайминги.')
    ui:button(p,'Сбросить обучение защиты',function()
        self.trial=nil;table.clear(self.scores);table.clear(self.blockMisses);self.count=0;flash('Обучение сброшено')
    end)
    local b=ui:section(page,'ВЫХОД ИЗ СЕРИИ')
    ui:toggle(b,'Combo Breaker · искать окно Burst','comboBreaker')
    ui:toggle(b,'Smart Disengage · отойти через Q','disengage')
    ui:slider(b,'Дистанция отхода, studs','retreatRange',3,18,1)
    text(b,'После двух оглушений подряд. Нужны Auto Burst или Q в «Защите». При ручном движении направление не меняется.')
    local v=ui:section(page,'ПАНЕЛЬ БОЯ')
    ui:toggle(v,'Цель · имя, HP, оружие','targetHud')
    ui:toggle(v,'Состояние противника','enemyState')
    ui:toggle(v,'Перезарядки · оценка повторов','enemyCd')
    ui:toggle(v,'Дальность оружия цели','rangeHud')
    ui:toggle(v,'Направление угрозы','threatHud')
    ui:toggle(v,'Статистика боя','duelStats')
    text(v,'Приоритет цели — Lock-on, нападающий, ближайший игрок. Для игроков включи «Учитывать игроков». Знак ~ обозначает интервал между применениями. Неизвестные значения скрыты.')
    self.statLabel=text(v,'')
    ui:button(v,'Обнулить статистику боя',function() self.totals=stats() end)
    local f=ui:section(page,'BLACK FLASH  /  ПОДТВЕРЖДЕНИЕ')
    ui:toggle(f,'Счётчик попыток и серий','bfTracker')
    ui:toggle(f,'Калибровка по подтверждениям','bfCalibrate')
    text(f,'Отметь результат последнего отпускания M1 один раз. Учитываются ручные и автоматические заряды с таймером. Пропущенная отметка прерывает серию.')
    self.bfLabel=text(f,'')
    ui:button(f,'Была чёрная молния',function() self:confirm(true) end)
    ui:button(f,'Без чёрной молнии',function() self:confirm(false) end)
    ui:hotkey(f,'Подтвердить Black Flash','bind_bfYes')
    ui:hotkey(f,'Отметить промах','bind_bfNo')
    ui:button(f,'Применить рассчитанную поправку',function()
        local offset=self:proposal()
        if not s:get('bfCalibrate') or not offset then flash('Нужны три подтверждённых заряда');return end
        s:set('flashOffset',offset);flash('Поправка M1 · '..offset..' мс')
    end)
    ui:button(f,'Очистить историю зарядов',function()
        self.good,self.failed,self.streak,self.tries=0,0,0,0;self.latest=nil
        table.clear(self.samples);table.clear(self.history)
    end)
    self.box,self.label=hud('DuelReadout',0,.29,312,110)
    self.box.Position=UDim2.new(0,12,.29,0)
    self.label.TextTruncate=Enum.TextTruncate.AtEnd
    self.label.TextSize=14
    self.arrow,self.tip=hud('ThreatDirection',.5,.205,330,28)
    self.tip.TextXAlignment=Enum.TextXAlignment.Center
    self.tip.TextColor3=Color3.fromHex('FFBC74')
    self.tries=0
    s:subscribe(function(k)
        if k=='learnDefense' then self.trial=nil end
        if k=='dodgeFallbackOnly' or k=='autoParry' or k=='autoDodge' or k=='hitTimes' then
            table.clear(self.blockMisses);self.trial=nil
        end
        if k=='smartPunish' or k=='disengage' then self:release(true) end
        if k=='comboBreaker' then self.comboUntil=0 end
        if k=='disengage' then self.retreatUntil=0 end
    end)
end
function Duel:confirm(hit)
    if not self:mark(hit) then self.flash('Нет нового заряда M1');return end
    self.flash(hit and 'Black Flash отмечен' or 'Промах отмечен')
end
function Duel:trackTarget(o,now)
    if o then self.focus=o;self.recall=now+2 end
end
function Duel:render(now,api,root,players,target,party,active,direction)
    local s,t=self.s,self.totals
    local cam=workspace.CurrentCamera
    local v=self.threat
    local remain=self.nextHit and self.nextHit-now
    local part=v and v.o.Parent and v.o:FindFirstChild('HumanoidRootPart')
    self.arrow.Visible=false
    if s:get('threatHud') and cam and part and root and remain and remain>0 and v.track.IsPlaying then
        local diff=cam.CFrame:VectorToObjectSpace(part.Position-root.Position)
        self.tip.Text=string.format('%s  ·  %.0f мс  ·  %s',direction(diff.X,diff.Z),remain*1000,v.name)
        self.arrow.Visible=true
    end
    if now<(self.renderAt or 0) then return end
    self.renderAt=now+.1
    if not (s:get('targetHud') or s:get('enemyState') or s:get('enemyCd') or s:get('rangeHud')
        or s:get('duelStats') or s:get('bfTracker') or (api.window.window.Visible and s:get('tab')=='PvP')) then
        self.box.Visible=false;return
    end
    local lines={}
    local need=s:get('targetHud') or s:get('enemyState') or s:get('enemyCd') or s:get('rangeHud')
    if root and need then
        local o,h,d,title
        local function consider(obj,prefer)
            if not obj or not obj.Parent then return end
            local a=target(obj)
            if not a or party(a.player) or (a.category=='players' and not s:get('fightPlayers')) then return end
            local hum=a.humanoid
            if not hum or hum.Health<=0 or not hum.RootPart then return end
            local dist=(hum.RootPart.Position-root.Position).Magnitude
            if dist<=s:get('lockRange') and (prefer or not d or dist<d) then o,h,d,title=obj,hum,dist,a.name end
        end
        consider(api.lockOn and api.lockOn.target,true)
        if not o and now<self.recall then consider(self.focus,true) end
        if not o then for obj in pairs(players) do consider(obj,false) end end
        if o then
            local weapon=tostring(o:GetAttribute('Weapon') or '—')
            if s:get('targetHud') then
                table.insert(lines,string.format('%s  ·  %.0f / %.0f HP',title or o.Name,h.Health,h.MaxHealth))
                table.insert(lines,string.format('%s  ·  %.1f studs',weapon,d))
            end
            if s:get('enemyState') then
                local info=self.enemies[o]
                local state=info and info.track and info.track.IsPlaying and info.kind
                if not state then
                    for tr,a in pairs(active) do
                        if a.o==o and tr.IsPlaying and not a.cancelled and import('AttackTimings')[a.id] then
                            state=tr.Speed==0 and 'Заряд / пауза' or (a.charged and 'Заряженный удар' or 'Атака')
                            break
                        end
                    end
                end
                table.insert(lines,'Состояние · '..(state or 'нет сигнала'))
            end
            if s:get('rangeHud') then
                local reach=reaches[weapon]
                table.insert(lines,reach and string.format('M1 цели · %.1f st  /  %s %.1f',reach,d<=reach and 'внутри на' or 'за зоной на',math.abs(reach-d)) or 'M1 цели · дальность неизвестна')
            end
            if s:get('enemyCd') then table.insert(lines,self:cooldowns(o,now)) end
        end
    end
    local a=string.format('Парирования %d   Блоки %d   Пропущено ~%d',t.parry,t.block,t.hit)
    local b=string.format('Counter %d   Q %d   Ответы %d',t.counter,t.dash,t.quick+t.charge+t.heavy)
    if s:get('duelStats') then table.insert(lines,a);table.insert(lines,b) end
    local bf=string.format('BF %d / %d   Серия %d   Без BF %d',self.good,self.tries,self.streak,self.failed)
    if s:get('bfTracker') then table.insert(lines,bf) end
    if api.window.window.Visible and s:get('tab')=='PvP' then
        self.statLabel.Text=a..'\n'..b..string.format('\nM1 %d · заряд %d · R %d · Burst %d\nОглушения %d · отмены %d · атак %d\nПропуски по совпадению потери HP и оглушения.',t.quick,t.charge,t.heavy,t.burst,t.stun,t.feint,self.count)
        local last=self.latest
        local value=self:proposal()
        self.bfLabel.Text=bf..(last and string.format('\nПлан %d · факт %.0f мс · %s',last.ms,last.elapsed,last.hit==nil and 'ждёт отметки' or last.hit and 'BF' or 'промах') or '')..
            (value and '\nПоправка по медиане · '..value..' мс' or '\nДля расчёта нужны 3 подтверждения')
    end
    self.box.Visible=#lines>0
    if #lines>0 then
        self.label.Text=table.concat(lines,'\n')
        self.box.Size=UDim2.fromOffset(312,12+#lines*19)
        self.label.Size=UDim2.new(1,-18,1,-6)
    end
end
return Duel
end
modules['DefensePresets'] = function()
local Presets={}
local common={
    autoParry=true,parryMode='Новая',chainGuard=true,weaponGuard=true,assetTimings=true,
    interrupt=true,adaptiveM1=true,checkCharge=true,holdThroughHit=true,reserveParry=true,multiDefense=true,
    pvpLatency=true,fightPlayers=true,ogiDefense=true,delayedCuts=true,
    autoDodge=true,dodgeFallbackOnly=true,dodgeNoParry=true,dodgeHeavyOnly=false,dodgeQuickFallback=true,
    disengage=false,autoHeal=true,autoRCT=true,
}
local profiles={
    {name='Итадори',title='Итадори · F, Q, RCT, Counter Kick и Burst',
        settings={autoCounter=true,counterPriority=true,npcCounterLatency=true,heldCounter=true,kickGuard=true,autoBurst=true,comboBreaker=true}},
    {name='Другие билды',title='Другие билды · F, Q и RCT',
        settings={autoCounter=false,counterPriority=false,npcCounterLatency=false,heldCounter=false,kickGuard=true,autoBurst=false,comboBreaker=false}},
}
for _,profile in ipairs(profiles) do
    for k,v in pairs(common) do profile.settings[k]=v end
end
function Presets.mount(ui,page,s,flash)
    local panel=ui:section(page,'ПРЕСЕТЫ ЗАЩИТЫ')
    local status=ui:label(panel,'',13)
    local buttons={}
    local function refresh()
        local active='Свои настройки'
        for i,profile in ipairs(profiles) do
            local match=true
            for k,v in pairs(profile.settings) do
                if s:get(k)~=v then match=false;break end
            end
            if match then active=profile.name end
            ui:setButtonColor(buttons[i],match and ui.colors.accent or ui.colors.surface)
            buttons[i].TextColor3=match and ui.colors.onAccent or ui.colors.text
        end
        status.Text=active
    end
    for i,profile in ipairs(profiles) do
        buttons[i]=ui:button(panel,profile.title,function()
            for k,v in pairs(profile.settings) do
                if s:get(k)~=v then s:set(k,v) end
            end
            flash('Защита · '..profile.name)
        end)
    end
    ui:label(panel,'Q при недоступном парировании или после двух неудач F. Пороги RCT и тайминги сохраняются.',12)
    s:subscribe(function(k) if profiles[1].settings[k]~=nil then refresh() end end)
    table.insert(ui.skinControls,refresh)
    refresh()
end
return Presets
end
modules['Tools'] = function()
local Tools={}
local Response=import('Response')
local Recorder=import('Recorder')
local AttackTimings=import('AttackTimings')
local AttackWarnings=import('AttackWarnings')
local ProjectileTimings=import('ProjectileTimings')
local Selection=import('Selection')
local function clamp(v,a,b) return math.max(a,math.min(b,v)) end
local function finite(n) return type(n)=='number' and n==n and math.abs(n)<1e9 end
function Tools.projectileRemaining(track,point,distance,model)
    local left=Tools.remaining(track,point)
    if not left or distance<model.min or distance>model.max then return nil end
    return left+model.base+model.slope*distance
end
function Tools.holdDuration(configured,remaining,through)
    configured=clamp(configured,30,400)
    if through then return math.max(configured,clamp(remaining+80,30,400)) end
    return configured
end
function Tools.remaining(track,impact)
    if not track.IsPlaying or not finite(track.Speed) or not finite(track.TimePosition) or track.Speed<=0 or track.Looped then return nil end
    return (impact-track.TimePosition*1000)/track.Speed
end
local dirs={'впереди','справа впереди','справа','справа сзади','сзади','слева сзади','слева','слева впереди'}
function Tools.direction(x,z)
    return dirs[math.floor(math.atan2(x,-z)*4/math.pi+0.5)%8+1]
end
local stats={Level='Уровень',MaxHealth='Макс. HP',Strength='Сила',Defense='Защита',Agility='Ловкость',Intelligence='Интеллект',Barrier='Барьер',Reserves='Запасы',Output='Мощность',HealthScale='Множитель HP'}
function Tools.snapshot(player,translator)
    local t={}
    for k,v in pairs(player:GetAttributes()) do
        if finite(v) and (stats[k] or k:lower():find('stat',1,true)==1) then t[k]=v end
    end
    local h=player.Character and player.Character:FindFirstChildOfClass('Humanoid')
    if not t.MaxHealth and h then t.MaxHealth=h.MaxHealth end
    local gui=player:FindFirstChildOfClass('PlayerGui')
    local tree=gui and gui:FindFirstChild('TreeScreen')
    local root=tree and tree:FindFirstChild('Root')
    local canvas=root and root:FindFirstChild('Canvas')
    local graph=canvas and canvas:FindFirstChild('Tree')
    local items=graph and graph:FindFirstChild('Items')
    if items then
        local count,learned=0,0
        for _,node in ipairs(items:GetChildren()) do
            local label=node:FindFirstChild('Label')
            if label then
                count=count+1
                for _,o in ipairs(label:GetDescendants()) do
                    if o:IsA('TextLabel') then
                        local value=translator and translator.applied[o]==o.Text and translator.original[o] or o.Text
                        if value:gsub('%s',''):lower()=='learned' or value=='Изучено' then learned=learned+1;break end
                    end
                end
            end
        end
        if count>0 and learned>0 then t['Изучено видимых узлов']=learned;t['Узлов в дереве']=count end
    end
    return t
end
function Tools.report(t,base)
    local lines,top,highest={},nil,0
    for k,v in pairs(t) do
        local delta=base and base[k] and v-base[k]
        table.insert(lines,(stats[k] or k)..'  '..tostring(v)..(delta and delta~=0 and string.format('  (%+.2f)',delta) or ''))
    end
    table.sort(lines)
    for _,k in ipairs({'Strength','Defense','Agility','Intelligence','Barrier','Reserves'}) do
        if t[k] and t[k]>highest then top=k; highest=t[k] end
    end
    if top then table.insert(lines,1,'Наибольший показатель — '..stats[top]) end
    if t.Level and t.MaxHealth and t.Level>0 then table.insert(lines,string.format('Макс. HP / уровень  %.2f',t.MaxHealth/t.Level)) end
    if t.Output then table.insert(lines,'Чутьё · до 20 мощности осталось '..math.max(0,20-t.Output)) end
    if #lines==0 then return 'Нет доступных характеристик' end
    return table.concat(lines,'\n')
end
local Combat=import('Combat')
local binds={{'antiHR','Профиль Anti HR'},{'smartPunish','Smart Punish'},{'targetHud','Панель цели'},{'autoRun','Автоспринт W'},{'runForward','Бег вперёд'},{'autoParry','Парирование F'},{'autoDodge','Уклонение Q'},{'autoBurst','Auto Burst'},{'autoBlackFlash','Auto Black Flash'},{'autoCounter','Counter Kick'},{'autoClash','Auto clash'},{'autoVeilChant','Auto veil chant'},{'autoEat','Auto Eat'},{'autoHeal','Автолечение'},{'lockOn','Lock-on'},{'extendedRender','Extended Render'},{'streamCam','FreeCam Streaming'},{'freeCam','FreeCam'},{'interrupt','Ранний F'},{'smartClick','Контратака'},{'parryFlash','Заряженный M1 после парирования'},{'damageCounter','Урон'},{'lootRadar','Радар добычи'},{'attackWarn','Индикатор атак'},{'buildView','Анализ билда'},{'enabled','ESP'},{'fullbright','Fullbright'},{'translate','Перевод'},{'fovEnabled','FOV'},{'captureHits','Запись одного удара'},{'recordAttacks','Непрерывная запись'}}
Tools.binds=binds
function Tools.new(api)
    local ctx,s,registry=api.window,api.state,api.registry
    local ui=ctx.ui
    local me=game:GetService('Players').LocalPlayer
    local input=game:GetService('UserInputService')
    local run=game:GetService('RunService')
    local self={alive=true,metrics={presses=0,releases=0,observed=0,known=0}}
    local focused=true
    local function hud(name,x,y,w,h)
        local f=ui:make('Frame',{Name=name,Visible=false,BackgroundColor3=ui.colors.bg,BackgroundTransparency=.14,BorderSizePixel=0,AnchorPoint=Vector2.new(x,0),Position=UDim2.new(x,x==1 and -12 or 0,y,0),Size=UDim2.fromOffset(w,h),ZIndex=1},ctx.gui)
        ui:stroke(f)
        local label=ui:label(f,'',14)
        label.Position=UDim2.fromOffset(9,3); label.Size=UDim2.new(1,-18,1,-6); label.TextTruncate=Enum.TextTruncate.AtEnd
        return f,label
    end
    local radar,lootTitle=hud('LootRadar',1,.20,245,165)
    lootTitle.Size=UDim2.new(1,-18,0,22); lootTitle.TextColor3=Color3.fromHex('C49A58')
    local rows={}
    for i=1,6 do
        local label=ui:label(radar,'',13); label.Position=UDim2.fromOffset(9,22*i+3)
        label.Size=UDim2.new(1,-18,0,21); label.TextTruncate=Enum.TextTruncate.AtEnd; rows[i]=label
    end
    local alert,warning=hud('AttackIndicator',.5,.14,345,36)
    warning.TextXAlignment=Enum.TextXAlignment.Center
    local note,notice=hud('BindFeedback',.5,.07,320,30)
    notice.TextXAlignment=Enum.TextXAlignment.Center
    local untilTime=0
    local function flash(t)
        notice.Text=t; untilTime=os.clock()+2; note.Visible=true
    end
    local page=ctx:tab('Тактика')
    local defense=ctx:tab('Защита')
    import('DefensePresets').mount(ui,defense,s,flash)
    local recording=ctx:tab('Запись')
    local duel=import('Duel').new(s)
    duel:mount(api,hud,flash)
    self.duel=duel
    local ring={duel=duel}
    do
        local panel=ui:section(page,'AUTO BLACK FLASH')
        ui:toggle(panel,'Автоотпускание ручного M1','autoBlackFlash')
        ui:slider(panel,'Общая поправка, мс','flashOffset',-400,1600,5)
        local info=ui:label(panel,'',13)
        info.TextWrapped=true;info.AutomaticSize=Enum.AutomaticSize.Y
        local report=ui:label(panel,'После парирования · выкл',12)
        report.TextWrapped=true;report.AutomaticSize=Enum.AutomaticSize.Y
        local cfg
        local function readRing()
            local ok,value=pcall(function() return require(game.ReplicatedStorage.Titan.BlackFlashTree).K.Millionth end)
            cfg=ok and value or nil
        end
        readRing()
        local function owned()
            return (','..tostring(me:GetAttribute('TreeOwned'))..','):find(',bf_millionth,',1,true)~=nil
        end
        local function targetMs()
            if type(cfg)~='table' or type(cfg.Ready)~='number' or type(cfg.Close)~='number'
                or not (cfg.Ready>=0 and cfg.Close>0 and cfg.Ready+cfg.Close<math.huge) then return end
            local ms=math.round((cfg.Ready+cfg.Close)*1000)+s:get('flashOffset')
            if ms>=250 and ms<=2500 then return ms end
        end
        local held,releasing,fault
        local function refresh()
            local ms=targetMs()
            info.Text=not ms and 'Проверь данные кольца и поправку' or not owned() and 'Нужен The Millionth of a Second'
                or type(mouse1release)~='function' and 'Недоступно mouse1release'
                or string.format('Расчёт кольца %.0f мс · с поправкой %d мс',(cfg.Ready+cfg.Close)*1000,ms)
            report.Text=not s:get('parryFlash') and 'После парирования · выкл'
                or fault and 'Нажми и отпусти M1 вручную'
                or type(mouse1press)~='function' and 'Недоступно mouse1press'
                or (ms and owned() and type(mouse1release)=='function' and 'После парирования · ожидание' or 'Заряженный M1 недоступен')
        end
        ui:button(panel,'Перечитать тайминг кольца',function() readRing();refresh() end)
        function ring.log(action,ms,elapsed,reason,source)
            if self.recorder then self.recorder:charge(action,ms,elapsed,reason,source) end
            if action=='skipped' and reason=='timeout_or_ui' then report.Text='M1 пропущен · занята кнопка или открыт интерфейс' end
            if action=='skipped' and reason=='no_attacker_stun' then report.Text='Заряд пропущен · стан нападающего не подтверждён' end
            if action=='skipped' and reason=='busy_or_target' then report.Text='M1 пропущен · цель недоступна или идёт защита' end
        end
        local left=Enum.UserInputType.MouseButton1
        local function safe()
            return self.alive and focused and not ctx.captureKey and not input:GetFocusedTextBox()
                and not game.GuiService.MenuIsOpen and not me:GetAttribute('InMenu') and not me:GetAttribute('InDialogue') and not s:get('freeCam')
        end
        local function canCharge(o)
            local ch=me.Character
            local h=ch and ch:FindFirstChildOfClass('Humanoid')
            return s:get('parryFlash') and safe() and not ctx.window.Visible and h and h.Health>0
                and not ch:GetAttribute('Held') and not ch:GetAttribute('Grabbed') and not ch:GetAttribute('KnockedDown')
                and not input:IsKeyDown(Enum.KeyCode.Q) and not input:IsKeyDown(Enum.KeyCode.F)
                and ring.targetValid and ring.targetValid(o)
        end
        function ring.holding() return held~=nil end
        function ring.choose(source,now,stunned)
            if not s:get('smartPunish') then return duel:punish(source,nil,false,now,stunned) end
            if not safe() or held or duel.key or ctx.window.Visible or input:IsKeyDown(Enum.KeyCode.Q) then return 'skip' end
            local ms=s:get('parryFlash') and owned() and not fault and type(mouse1press)=='function' and type(mouse1release)=='function' and targetMs()
            local canR=type(keypress)=='function' and type(keyrelease)=='function' and not duel:reserved('R') and not input:IsKeyDown(Enum.KeyCode.R)
            return duel:punish(source,ms,canR,now,stunned)
        end
        local function lift(reason)
            local h=held
            if not h or releasing then return end
            releasing=true
            local elapsed=(os.clock()-h.start)*1000
            local ok,result=pcall(mouse1release)
            releasing=false
            if (not ok or result==false) and not h.ended then
                h.failures=(h.failures or 0)+1
                h.reason=reason
                if h.auto and h.failures<3 then return end
                held=nil
                if h.auto then
                    fault=true
                    ring.log('release_failed',h.ms,elapsed,reason)
                    flash('Ошибка M1 · отпусти кнопку вручную')
                end
                report.Text='Ошибка отпускания M1'
                return
            end
            held=nil
            if not reason then duel:released(h.ms,elapsed,h.offset or 0,os.clock()) end
            if h.auto then
                ring.log(reason and 'cancel' or 'release',h.ms,elapsed,reason)
                report.Text=reason and 'Заряд прерван' or string.format('M1 отпущена через %.0f мс · отклонение %+.0f мс',elapsed,elapsed-h.ms)
            else
                report.Text=string.format('Ручной M1 · отпускание через %.0f мс',elapsed)
            end
        end
        function ring.cancel(reason)
            if held and held.auto then lift(reason) end
        end
        function ring.start(o,stamp)
            local active,signal=duel:stunTarget(o,stamp,os.clock())
            if not o or active~=o then ring.log('skipped',nil,nil,'no_attacker_stun');return false end
            local ms=targetMs()
            if held or fault or not ms or not owned() or type(mouse1press)~='function' or type(mouse1release)~='function' then
                ring.log('skipped',ms,nil,'unavailable')
                refresh()
                return false
            end
            if not canCharge(o) or input:IsMouseButtonPressed(left) then
                ring.log('skipped',ms,nil,'busy_or_target')
                return false
            end
            -- Claim M1 before sending so the manual listener cannot arm a second timer.
            local h={start=os.clock(),ms=ms,offset=s:get('flashOffset'),ch=me.Character,auto=true,source=o}
            held=h
            local ok,result=pcall(mouse1press)
            if held~=h then return false end
            if not ok or result==false then
                if input:IsMouseButtonPressed(left) then lift('press_failed') else held=nil end
                ring.log('press_failed',ms)
                report.Text='Ошибка нажатия M1'
                return false
            end
            ring.log('press',ms,nil,signal,o)
            report.Text='Заряд M1 · '..ms..' мс'
            return true
        end
        local function reset(reason)
            if held and held.auto then lift(reason) else held=nil end
        end
        ctx:connect(input.InputBegan,function(i,used)
            if used or i.UserInputType~=left or held or fault or not s:get('autoBlackFlash') or not safe() or not owned() or type(mouse1release)~='function' then return end
            local ms=targetMs()
            if ctx.window.Visible then
                local p,a,b=i.Position,ctx.window.AbsolutePosition,ctx.window.AbsoluteSize
                if p.X>=a.X and p.Y>=a.Y and p.X<a.X+b.X and p.Y<a.Y+b.Y then return end
            end
            if ms and me.Character then held={start=os.clock(),ms=ms,offset=s:get('flashOffset'),ch=me.Character} end
        end)
        ctx:connect(input.InputEnded,function(i)
            if i.UserInputType~=left then return end
            if releasing then
                if held then held.ended=true end
                return
            end
            if held and held.auto then
                ring.log('input_ended',held.ms,(os.clock()-held.start)*1000)
                report.Text='M1 отпущена до срабатывания таймера'
            end
            held=nil
            if fault then fault=false;refresh() end
        end)
        ctx:connect(input.WindowFocusReleased,function() reset('focus') end)
        ctx:connect(me.CharacterRemoving,function() reset('character') end)
        ctx:connect(me:GetAttributeChangedSignal('TreeOwned'),function()
            if not owned() then reset('skill') end
            refresh()
        end)
        s:subscribe(function(k)
            if k=='parryFlash' and not s:get(k) or k=='smartPunish' then ring.cancel('disabled') end
            if k=='autoBlackFlash' and held and not held.auto then held=nil end
            if k=='flashOffset' then reset('timing') end
            if k=='autoBlackFlash' or k=='parryFlash' or k=='flashOffset' then refresh() end
        end)
        local function tickRing()
            local h=held
            if not h then return end
            if h.failures then lift(h.reason);return end
            if h.ch~=me.Character or not safe() then reset('context');return end
            if h.auto then
                if not canCharge(h.source) then lift('context');return end
            elseif not input:IsMouseButtonPressed(left) then held=nil;return end
            if (os.clock()-h.start)*1000>=h.ms then lift() end
        end
        ctx:connect(run.RenderStepped,tickRing)
        ctx:connect(run.Heartbeat,function() if held and held.auto then tickRing() end end)
        refresh()
    end
    local loot=ui:section(ctx:tab('Объекты'),'РАДАР ДОБЫЧИ')
    ui:toggle(loot,'Радар добычи','lootRadar')
    ui:slider(loot,'Радиус, studs','lootRange',25,5000,25)
    ui:input(loot,'Название или редкость','lootFilter',nil,true)
    ui:toggle(loot,'Включать проклятые сферы','lootOrbs')
    local fight=ui:section(defense,'ЗАЩИТА')
    ui:dropdown(fight,'Система парирования','parryMode',{'Старая','Новая'})
    local modeHint=ui:label(fight,'',12)
    modeHint.TextWrapped=true;modeHint.Size=UDim2.new(1,0,0,44)
    local function describeMode()
        modeHint.Text=s:get('parryMode')=='Старая' and '1.7.4 · Без приоритета F после оглушения. Общая очередь Q → Counter Kick → F.'
            or '1.7.5 · Приоритет F в серии можно включить ниже. Учитываются боковые удары катаны.'
    end
    describeMode()
    s:subscribe(function(k) if k=='parryMode' then describeMode() end end)
    ui:toggle(fight,'PvP · выбор защиты по оружию','weaponGuard')
    local weaponHint=ui:label(fight,'Playful Cloud, Tanto и Split Soul · отдельные реакции в обоих режимах. Выключи для общей очереди.',12)
    weaponHint.TextWrapped=true;weaponHint.Size=UDim2.new(1,0,0,44)
    ui:slider(fight,'Tanto · радиус с разбега','rushRange',4,30,1)
    ui:toggle(fight,'Уклонение Q','autoDodge')
    ui:toggle(fight,'Counter Kick','autoCounter')
    ui:toggle(fight,'Парирование F','autoParry')
    ui:toggle(fight,'Новая · приоритет F в серии','chainGuard')
    ui:toggle(fight,'Auto Burst после урона','autoBurst')
    ui:toggle(fight,'Индикатор атак','attackWarn')
    ui:toggle(fight,'Учитывать игроков','fightPlayers')
    ui:toggle(fight,'Пропускать союзников','partyCheck')
    ui:slider(fight,'Радиус защиты, studs','fightRange',4,80,1)
    local feedback=ui:label(fight,'',13)
    feedback.TextWrapped=true; feedback.Size=UDim2.new(1,0,0,58)
    local dodge=ui:section(defense,'УКЛОНЕНИЕ  /  Q')
    ui:toggle(dodge,'Q, если парирование недоступно','dodgeNoParry')
    ui:label(dodge,'M1–M4, R и зажатые удары. Не ждёт двух неудач, если парирование запрещено или до удара не успеть повторно нажать F. Действует и при фильтре «Только R». Удерживаемый блок сохраняется.',12)
    ui:toggle(dodge,'Q в запасе после двух неудач F','dodgeFallbackOnly')
    ui:label(dodge,'Если один и тот же удар противника дважды оглушил после F, при следующем повторе возможна попытка Q. Блок или парирование сбрасывает счётчик.',12)
    ui:toggle(dodge,'Только R и зажатые удары','dodgeHeavyOnly')
    ui:toggle(dodge,'Уклоняться от Burst','dodgeBurst')
    ui:slider(dodge,'Дистанция, studs','dodgeRange',4,30,1)
    ui:slider(dodge,'Опережение Q, мс','dodgeLead',25,300,5)
    ui:slider(dodge,'Удержание Q, мс','dodgeHold',25,90,1)
    ui:toggle(dodge,'Раньше перейти к F, если нет ввода Q','dodgeQuickFallback')
    ui:slider(dodge,'Пауза между Q, мс','dodgeCooldown',500,10000,50)
    local hint=ui:label(dodge,'С запасом на F опережение Q должно быть от 130 мс. Без сигнала ввода переход к F возможен через 60 мс. Направление задаёшь сам.',13)
    hint.TextWrapped=true; hint.Size=UDim2.new(1,0,0,62)
    local heavy=ui:section(defense,'СИЛЬНЫЕ УДАРЫ  /  R И УДЕРЖАНИЕ M1–M4')
    ui:toggle(heavy,'Отслеживать паузу замаха','checkCharge')
    ui:toggle(heavy,'Counter Kick после паузы','heldCounter')
    ui:slider(heavy,'Опережение F для R, мс','heavyLead',0,300,5)
    ui:slider(heavy,'Counter Kick для R, мс','heavyCounterLead',20,350,5)
    ui:toggle(heavy,'Поздний удар Batto и Rending · 1328','delayedCuts')
    ui:toggle(heavy,'Ogi · угол Burst и сильной атаки','ogiDefense')
    local kick=ui:section(defense,'COUNTER KICK')
    ui:hotkey(kick,'Клавиша Counter Kick','bind_autoCounter')
    ui:toggle(kick,'Приоритет Counter Kick против M1–M4','counterPriority')
    ui:toggle(kick,'Поправка на задержку · боссы и NPC','npcCounterLatency')
    ui:label(kick,'Приоритет действует при включённом Counter Kick. Если навык недоступен, остаётся обычная защита. В серии после оглушения или блока приоритет у F.',12)
    ui:slider(kick,'Радиус, studs','counterRange',4,18,1)
    ui:slider(kick,'Опережение, мс','counterLead',20,350,5)
    local parry=ui:section(defense,'ПАРИРОВАНИЕ  /  F')
    local chainHint=ui:label(parry,'Новая система · приоритет F действует 0,75 с после оглушения или блока и учитывает боковые удары катаны.',12)
    chainHint.TextWrapped=true;chainHint.Size=UDim2.new(1,0,0,48)
    ui:toggle(parry,'Запас на F после Q и Counter Kick','reserveParry')
    local reserveHint=ui:label(parry,'При замахе или окне короче 130 мс приоритет у F. После двух неподтверждённых попыток порог на 6 с вырастет до 180 мс.',12)
    reserveHint.TextWrapped=true; reserveHint.Size=UDim2.new(1,0,0,54)
    ui:slider(parry,'Опережение F, мс','leadMs',0,400,5)
    ui:slider(parry,'Держать F, мс','holdMs',30,400,5)
    ui:toggle(parry,'Держать F до попадания','holdThroughHit')
    ui:toggle(parry,'PvP · поправка на задержку','pvpLatency')
    ui:toggle(parry,'Тайминги из анимаций','assetTimings')
    ui:toggle(parry,'Uproot · при броске, тест','uprootDefense')
    ui:toggle(parry,'Blood Meteorite · эксперимент','projectilePredict')
    local heated=ui:section(defense,'HEATED BURST  /  DISASTER FLAMES')
    ui:toggle(heated,'Парировать захват через F','heatedBurstParry')
    ui:slider(heated,'Опережение F, мс','heatedBurstLead',0,300,5)
    ui:label(heated,'PvP · сборка 1353. Нужны «Парирование F», «Учитывать игроков» и тайминги из анимаций. Опережение отсчитывается от захвата. Ручной тайминг имеет приоритет.',12)
    local stats=ui:label(fight,'',12)
    stats.TextWrapped=true;stats.Size=UDim2.new(1,0,0,44)
    local pv={known=0,unknown=0,late=0,press=0,ms=0,unknownId='-'}
    self.pvp=pv
    local playerTargets={}
    function self:inParty(p)
        if not p or not s:get('partyCheck') then return false end
        local party=me:GetAttribute('Party')
        return type(party)=='string' and party~='' and party==p:GetAttribute('Party')
    end
    local function target(o) return playerTargets[o] or registry.targets[o] end
    local status=ui:label(fight,'',13)
    self.recorder=Recorder.new(api,recording,function() return self.metrics end)
    duel.logger=function(...) self.recorder:duelEvent(...) end
    local train=ui:section(recording,'КАЛИБРОВКА ПО ПОТЕРЕ HP')
    ui:toggle(train,'Записывать атаки','captureHits')
    local help=ui:label(train,'Получи одиночный удар рядом с противником. Проверь запись и подтверди её. Для каждого удара сохраняется позиция в анимации.',13)
    help.TextWrapped=true; help.Size=UDim2.new(1,0,0,49)
    local sample=ui:label(train,'Ожидание удара',13)
    sample.TextTruncate=Enum.TextTruncate.AtEnd
    local candidates,chosen={},1
    local function show()
        local c=candidates[chosen]
        sample.Text=c and string.format('%d/%d · %s · %d мс · %s',chosen,#candidates,c.id,c.ms,c.name) or 'Нет подходящей анимации'
    end
    ui:button(train,'Следующая анимация',function() if #candidates>0 then chosen=chosen%#candidates+1; show() end end)
    ui:button(train,'Подтвердить выбранный удар',function()
        local c=candidates[chosen]
        if not c then flash('Сначала запиши удар'); return end
        local db=table.clone(s:get('hitTimes')); db[c.id]=c.ms; s:set('hitTimes',db)
        flash('Сохранено · '..c.id..' / '..c.ms..' мс')
    end)
    ui:input(train,'ID анимации','manualId',function(t) return t:match('^%d+$') or (t=='' and '') end)
    ui:input(train,'Момент удара, мс','manualTime',function(t) return t:match('^%d+$') or (t=='' and '') end)
    ui:button(train,'Сохранить введённый тайминг',function()
        local id,ms=s:get('manualId'),tonumber(s:get('manualTime'))
        if not id:match('^%d+$') or not ms or ms<1 or ms>30000 then flash('Нужны ID и время от 1 до 30000 мс');return end
        local db=table.clone(s:get('hitTimes')); db[id]=ms;s:set('hitTimes',db);flash('Сохранено · '..id)
    end)
    local saved=ui:label(train,'',13);saved.TextWrapped=true;saved.AutomaticSize=Enum.AutomaticSize.Y
    ui:button(train,'Удалить тайминг по введённому ID',function()
        local db=table.clone(s:get('hitTimes'));local id=s:get('manualId')
        if not db[id] then flash('ID не найден');return end
        db[id]=nil;s:set('hitTimes',db);flash('Удалено · '..id)
    end)
    local build=ctx:tab('Билд')
    local box=ui:section(build,'BUILD ANALYZER')
    local detail=ui:label(box,'',15);detail.TextWrapped=true;detail.AutomaticSize=Enum.AutomaticSize.Y
    local function analyze()
        local base=s:get('buildBase')
        detail.Text=(next(base) and 'Сравнение с сохранённым билдом' or 'Текущие характеристики')..'\n\n'..Tools.report(Tools.snapshot(me,api.translator),base)
    end
    ui:button(box,'Запомнить текущий билд для сравнения',function() s:set('buildBase',Tools.snapshot(me,api.translator));analyze() end)
    ui:button(box,'Сбросить сравнение',function() s:set('buildBase',{});analyze() end)
    local keys=ctx:tab('Бинды')
    Combat.controls(ui,page,defense)
    local groups={
        {'PvP',{'antiHR','smartPunish','targetHud'}},
        {'БОЙ И ЗАЩИТА',{'autoParry','autoDodge','autoCounter','autoBurst','interrupt','smartClick','parryFlash','attackWarn','lockOn','autoBlackFlash','autoClash','autoVeilChant','autoHeal','autoEat','damageCounter'}},
        {'ДВИЖЕНИЕ',{'autoRun','runForward'}},
        {'ОБЗОР И МИР',{'enabled','lootRadar','extendedRender','streamCam','freeCam','fullbright','fovEnabled'}},
        {'ИНСТРУМЕНТЫ',{'buildView','translate','recordAttacks','captureHits'}},
    }
    local titles={}
    for _,b in ipairs(binds) do titles[b[1]]=b[2] end
    for _,group in ipairs(groups) do
        local kb=ui:section(keys,group[1])
        for _,key in ipairs(group[2]) do ui:hotkey(kb,titles[key],'bind_'..key) end
    end
    local function origin()
        local ch=me.Character
        local h=ch and ch:FindFirstChildOfClass('Humanoid')
        return h and h.Health>0 and ch:FindFirstChild('HumanoidRootPart') or nil,h
    end
    local function renderLoot(root)
        radar.Visible=s:get('lootRadar') and root~=nil
        if not radar.Visible then return end
        local list={}
        local filter=Selection.fold(s:get('lootFilter'))
        local cam=workspace.CurrentCamera
        local forward=cam and cam.CFrame.LookVector or root.CFrame.LookVector
        local flat=Vector3.new(forward.X,0,forward.Z)
        if flat.Magnitude<.001 then flat=Vector3.new(0,0,-1) end
        local basis=CFrame.lookAt(root.Position,root.Position+flat)
        for o,t in pairs(registry.targets) do
            if o.Parent and (t.category=='items' or (s:get('lootOrbs') and t.category=='curses' and not t.humanoid)) then
                local pos=registry:position(o)
                if pos then
                    local distance=(pos-root.Position).Magnitude
                    if distance<=s:get('lootRange') then
                        local rarity=o:GetAttribute('Rarity')
                        local title=(rarity and '['..tostring(rarity)..'] ' or '')..t.name
                        if filter=='' or Selection.fold(title):find(filter,1,true) then
                            list[#list+1]={d=distance,pos=pos,name=title}
                        end
                    end
                end
            end
        end
        table.sort(list,function(a,b) return a.d<b.d end)
        lootTitle.Text='ДОБЫЧА   '..#list..'  /  '..s:get('lootRange')..' студ.'
        for i,row in ipairs(rows) do
            local v=list[i]
            if v then local p=basis:PointToObjectSpace(v.pos);row.Text=string.format('%.0f · %s · %s',v.d,Tools.direction(p.X,p.Z),v.name)
            else row.Text='' end
        end
        radar.Size=UDim2.fromOffset(245,31+22*math.min(6,#list))
    end
    local active,connections={},{}
    local previousSwing=setmetatable({},{__mode='k'})
    local function timings(id,profile)
        local manual=s:get('hitTimes')[id]
        if manual then return {manual} end
        if s:get('assetTimings') and game.GameId==10771959469 and game.PlaceId==92364864530407 then
            if id==Response.heatedId and game.PlaceVersion==1353 and s:get('heatedBurstParry') then
                return Response.heatedContact
            end
            if game.PlaceVersion==1328 then
                if Response.kukuru[id] then return Response.kukuru[id] end
                local late=s:get('delayedCuts') and Response.lateCut(id,profile)
                if late then return late end
                if id=='98637520413602' and s:get('uprootDefense') then return AttackWarnings[id] end
            end
            return AttackTimings[id]
        end
    end
    local ownHum,healthConn,lastHp
    local function valid(o,root,maxRange,closeMelee)
        local t=target(o)
        if not t or not root or not o.Parent or (t.humanoid and t.humanoid.Health<=0) then return end
        if t.category=='players' and not s:get('fightPlayers') then return end
        local r=o:FindFirstChild('HumanoidRootPart') or (t.humanoid and t.humanoid.RootPart) or (o:IsA('Model') and o.PrimaryPart)
        if not r then return end
        local diff=root.Position-r.Position
        local d=diff.Magnitude
        if not (d<=(maxRange or s:get('fightRange'))) then return nil,'range',d end
        if d<.1 then return d end
        local dot=r.CFrame.LookVector:Dot(diff.Unit)
        if dot>.25 then return d end
        if closeMelee and t.category=='bosses' and d<=6 and dot>=0 then return d,'close_angle',d,dot end
        return nil,'facing',d,dot
    end
    local assets=import('DefenseAssets')
    local melee,critical=assets.melee,assets.critical
    -- Additional close-range strikes for Burst attribution and Q.
    local burstSkills={
        ['97698435476800']=true,['139248688742108']=true,['92985618493313']=true,
        ['75988948523640']=true,['105859478049882']=true,['73294739111751']=true,
        ['127944602337005']=true,['120284508523689']=true,['76522996093114']=true,
    }
    local burstDue,burstLock=-1,-1
    local pendingId,pendingLoss
    local function matchingStrike(root)
        if not root then return end
        local nearest,best=.251,nil
        for track,v in pairs(active) do
            if (melee[v.id] or burstSkills[v.id]) and v.o~=me.Character and v.o.Parent and target(v.o)
                and not self:inParty(playerTargets[v.o] and playerTargets[v.o].player) then
                local _,_,d=valid(v.o,root,12)
                if d and d<=12 then
                    local points=timings(v.id,v.profile)
                    if points and track.IsPlaying and not track.Looped then
                        for _,ms in ipairs(points) do
                            local delta=Tools.remaining(track,ms)
                            local lag=(v.id=='97698435476800' and ms==points[#points]) and 250 or 180
                            if delta and delta>=-lag and delta<=90 and math.abs(delta)/1000<nearest then
                                nearest=math.abs(delta)/1000;best=v.id
                            end
                        end
                    end
                end
            end
        end
        return best
    end
    local function capture(hp)
        if s:get('autoBurst') and ownHum and ownHum.Parent==me.Character and lastHp and hp>0 and hp<lastHp then
            local now=os.clock()
            local id=matchingStrike(origin())
            local loss=lastHp-hp
            if id and now>=burstLock then
                burstDue=now+.32;pendingId=id;pendingLoss=loss
                self.recorder:burst('local_damage',id,loss)
            else
                self.recorder:burst(id and 'burst_lock' or 'no_melee_match',id,loss)
            end
        end
        local lost=lastHp and hp<lastHp;lastHp=hp
        if lost then duel:loss(os.clock()) end
        if not lost or not s:get('captureHits') then return end
        local root=origin()
        candidates={};chosen=1
        for track,v in pairs(active) do
            local d=valid(v.o,root)
            local ms=math.floor(track.TimePosition*1000+.5)
            if d and track.IsPlaying and not track.Looped and ms>=1 and ms<=30000 then
                candidates[#candidates+1]={id=v.id,ms=ms,name=v.name,d=d}
            end
        end
        table.sort(candidates,function(a,b)return a.d<b.d end)
        show()
        if #candidates>0 then s:set('captureHits',false);flash('Удар записан · проверь во вкладке Запись') end
    end
    local function observe(o,track,existing)
        local anim=track.Animation
        local id=anim and anim.AnimationId:match('%d+')
        local t=target(o)
        if not t or not id then return end
        if self.combat and (s:get('enemyState') or s:get('enemyCd') or s:get('smartPunish') or s:get('parryFlash')) then
            duel:track(o,track,id,os.clock(),self.combat:enemyKind(id),existing)
        end
        if track.Looped then return end
        if t.category=='players' then
            if timings(id) then
                pv.known+=1
                local hits=timings(id)
                if track.TimePosition*1000>hits[#hits] then pv.late+=1 end
            elseif track.Priority.Name:match('^Action') then
                pv.unknown+=1;pv.unknownId=id
            end
        end
        if timings(id) or (s:get('projectilePredict') and ProjectileTimings[id]) or s:get('captureHits') or s:get('attackWarn') then
            local profile=o:GetAttribute('Boss') or (t.category=='bosses' and t.name)
            if id=='127944602337005' and o:GetAttribute('CurseUserName')=='Kukuru Swordsman' then
                profile='Kukuru Swordsman'
            end
            local now=os.clock()
            local v={track=track,o=o,id=id,name=t.name,profile=profile,started=now,fired={}}
            if t.category=='players' then
                v.player=true
                local weapon=o:GetAttribute('Weapon')
                if type(weapon)=='string' then v.weapon=weapon end
            end
            local step=Response.step(id)
            if step then
                local prev=previousSwing[o]
                v.followUp=prev~=nil and step==prev.step+1 and now-prev.at<=1.25
                previousSwing[o]={step=step,at=now}
            end
            active[track]=v
            self.metrics.observed+=1
            if timings(id,profile) then self.metrics.known+=1 end
        end
    end
    local function disconnect()
        for _,c in pairs(connections) do c:Disconnect() end
        table.clear(connections);table.clear(active);table.clear(previousSwing)
        if healthConn then healthConn:Disconnect();healthConn=nil end
        burstDue=-1;burstLock=-1;pendingId=nil
        ownHum=nil
    end
    local function scan(root,h)
        if not root or not (s:get('autoDodge') or s:get('autoParry') or s:get('autoCounter') or s:get('autoBurst') or s:get('attackWarn') or s:get('captureHits')
            or s:get('enemyState') or s:get('targetHud') or s:get('rangeHud') or s:get('enemyCd') or s:get('threatHud')
            or s:get('smartPunish') or s:get('parryFlash') or s:get('duelStats')) then disconnect();return end
        if h~=ownHum then
            disconnect();ownHum=h;lastHp=h.Health
            healthConn=h.HealthChanged:Connect(function(hp) if h==ownHum then capture(hp) end end)
        end
        local keep={}
        table.clear(playerTargets)
        if s:get('fightPlayers') then
            for _,p in ipairs(game:GetService('Players'):GetPlayers()) do
                local o=p.Character
                if p~=me and o and o.Parent then
                    playerTargets[o]={category='players',player=p,name=p.Name,humanoid=o:FindFirstChildOfClass('Humanoid')}
                end
            end
        end
        local function visit(o,t)
            local hum=t.humanoid
            if o:IsA('Model') and (not hum or hum.Health>0) and (t.category~='players' or s:get('fightPlayers')) then
                local part=(hum and hum.RootPart) or o.PrimaryPart
                if playerTargets[o] or part and (root.Position-part.Position).Magnitude<=math.max(s:get('fightRange'),(s:get('projectilePredict') or s:get('attackWarn')) and 50 or 0)+35 then
                    local function attach(animator)
                        if not animator then return end
                        keep[animator]=true
                        if not connections[animator] then
                            local model=o
                            connections[animator]=animator.AnimationPlayed:Connect(function(track) observe(model,track) end)
                            for _,track in ipairs(animator:GetPlayingAnimationTracks()) do observe(model,track,true) end
                        end
                    end
                    if hum then attach(hum:FindFirstChildOfClass('Animator')) end
                    if t.category=='curses' or t.category=='bosses' then
                        local beast=o:FindFirstChild('Beast') or o
                        for _,child in ipairs(beast:GetDescendants()) do
                            if child:IsA('AnimationController') then attach(child:FindFirstChildOfClass('Animator')) end
                        end
                    end
                end
            end
        end
        for o,t in pairs(playerTargets) do visit(o,t) end
        for o,t in pairs(registry.targets) do if not playerTargets[o] then visit(o,t) end end
        for animator,c in pairs(connections) do if not keep[animator] then c:Disconnect();connections[animator]=nil end end
    end
    local heldBy,heldIndex
    local down=false
    local releaseAt,lastPress,lastUp=0,-1,-1
    local sendDown,sendUp=keypress,keyrelease
    local capable=type(sendDown)=='function' and type(sendUp)=='function'
    local function release()
        if down then
            local ok,result=pcall(sendUp,0x46)
            ok=ok and result~=false
            down=not ok
            if ok then
                lastUp=os.clock(); self.metrics.releases+=1
                self.recorder:parry('release',self.metrics.lastId,nil,heldBy,heldIndex)
                heldBy,heldIndex=nil,nil
            end
            if not ok then capable=false;flash('Ошибка отпускания F') end
        end
    end
    local function ready()
        return self.alive and focused and not ctx.captureKey and not input:GetFocusedTextBox() and not game:GetService('GuiService').MenuIsOpen
    end
    local dashDown,dashUpAt,lastDash=false,0,-math.huge
    local pending,lockUntil=nil,0
    local qPulse,qFault,qReleaseFailures=nil,false,0
    local qInputReliable=true
    self.metrics.dodgeInputs,self.metrics.dodgeStarts=0,0
    local function logQ(action,pulse,processed)
        if not s:get('recordAttacks') then return end
        local movement=ownHum and ownHum.MoveDirection
        self.recorder:qInput(action,pulse,processed,movement and movement.Magnitude>0)
    end
    local function sampleQ()
        if qPulse and not qPulse.keyDown and input:IsKeyDown(Enum.KeyCode.Q) then
            qPulse.keyDown=true
            logQ('key_down',qPulse)
        end
    end
    local function observeQInput(began,used)
        local now,p=os.clock(),qPulse
        if began then
            if input:GetFocusedTextBox() or not focused or ctx.captureKey then return end
            if not used and self.combat then self.combat.qInputAt=now end
            if p and not p.began and not p.ended and now-p.at<=.105 and (not p.up or now-p.up<=.02) then
                p.began=true
                self.metrics.dodgeInputs+=1
                logQ('began',p,used)
            elseif not used then
                lastDash=now
                if not dashDown then qPulse=nil end
                logQ('standalone',nil,used)
            end
        elseif p and not p.ended and now-p.at<=.25 then
            p.ended=true
            logQ('ended',p,used)
        end
    end
    local function observeDash()
        local p=qPulse
        if not p or p.animation or os.clock()-p.at>.25 then return end
        p.animation=true
        self.metrics.dodgeStarts+=1
        logQ('animation',p)
        -- Some input backends may produce a dash without a visible key event.
        if not p.began and not p.keyDown and not input:IsKeyDown(Enum.KeyCode.Q) then qInputReliable=false end
    end
    local function releaseQ()
        if not dashDown then return end
        sampleQ()
        local ok,result=pcall(sendUp,0x51)
        if (ok and result~=false) or (qPulse and qPulse.ended and not input:IsKeyDown(Enum.KeyCode.Q)) then
            dashDown=false
            qReleaseFailures=0
            if qPulse then qPulse.up=os.clock();logQ('release',qPulse) end
            return
        end
        qReleaseFailures+=1
        if qReleaseFailures>=3 then
            dashDown=false
            qFault=true
            logQ('release_failed',qPulse)
            flash('Ошибка Q · нажми и отпусти Q вручную')
        else
            dashUpAt=0
        end
    end
    local misses,limitedUntil={counter=0,dodge=0},{counter=0,dodge=0}
    local function cancelAction(reason)
        local a=pending
        if a then
            pending=nil
            if a.kind=='dodge' then releaseQ() end
            self.recorder:decision(a.v,a.index,a.kind..'_'..reason)
        end
    end
    local function resetDefense()
        if self.combat then self.combat.qInputAt=nil end
        duel:reset()
        release()
        cancelAction('cancelled')
        releaseQ()
        qPulse=nil;lockUntil=0
        misses.counter,misses.dodge=0,0
        limitedUntil.counter,limitedUntil.dodge=0,0
    end
    ctx:connect(input.WindowFocusReleased,function() focused=false;resetDefense() end)
    ctx:connect(input.WindowFocused,function() focused=true end)
    ctx:connect(input.InputBegan,function(i,used)
        if i.KeyCode==Enum.KeyCode.Q then observeQInput(true,used) end
    end)
    ctx:connect(input.InputEnded,function(i,used)
        if i.KeyCode==Enum.KeyCode.Q then
            observeQInput(false,used)
            if not input:IsKeyDown(Enum.KeyCode.Q) then
                dashDown=false
                qFault=false
                qReleaseFailures=0
            end
        end
    end)
    ctx:connect(me.CharacterRemoving,function()
        resetDefense();lastDash=-math.huge;disconnect()
    end)
    local combat=Combat.new(api,ui,ready,release,function() return down end,flash,ring)
    self.combat=combat
    function self:defending(now)
        return down or dashDown or pending~=nil or now<burstLock or now<lockUntil or now<duel.untilKick
            or (duel.nextHit and duel.nextHit>=now and duel.nextHit-now<=.2)
    end
    function ring.targetValid(o)
        if dashDown or pending or down or os.clock()<burstLock then return false end
        if not o then return true end
        local t=target(o)
        if not t or not o.Parent or self:inParty(t.player) or (t.humanoid and t.humanoid.Health<=0) then return false end
        if t.category=='players' and (not s:get('fightPlayers') or not t.player or t.player.Character~=o) then return false end
        local root=origin()
        local enemy=o:FindFirstChild('HumanoidRootPart') or (t.humanoid and t.humanoid.RootPart) or (o:IsA('Model') and o.PrimaryPart)
        return root and enemy and (root.Position-enemy.Position).Magnitude<=s:get('fightRange')
    end
    function duel.valid(o)
        if not o or not ring.targetValid(o) then return false end
        local root=origin()
        local enemy=o:FindFirstChild('HumanoidRootPart') or o.PrimaryPart
        if not root or not enemy or me:GetAttribute('InMenu') or me:GetAttribute('InDialogue') or s:get('freeCam') then return false end
        local ch=me.Character
        if not ch or ch:GetAttribute('Grabbed') or ch:GetAttribute('Held') or ch:GetAttribute('KnockedDown')
            or ch:GetAttribute('busy') or (combat.stunTrack and combat.stunTrack.IsPlaying) then return false end
        local diff=enemy.Position-root.Position
        return diff.Magnitude<=s:get('counterRange') and (diff.Magnitude<.1 or root.CFrame.LookVector:Dot(diff.Unit)>0)
    end
    combat.onDefense=function(signal,id)
        local stamp=os.clock()
        duel:signal(signal,stamp)
        if signal=='counter_windup' or signal=='counter_kick' then duel.untilKick=stamp+.35 end
        self.recorder:signal(signal,id)
        local kind
        if signal=='dash' then kind='dodge';observeDash()
        elseif signal=='counter_windup' or signal=='counter_kick' then kind='counter' end
        if kind then misses[kind]=0;limitedUntil[kind]=0 end
    end
    self.metrics.resumed=0
    self.metrics.dodges=0
    self.metrics.fallbacks=0
    local function hasQBinding()
        for k,value in pairs(s.values) do
            if value=='Q' and (k=='hotkey' or k:sub(1,5)=='bind_') then return true end
        end
        return false
    end
    local qReserved=hasQBinding()
    s:subscribe(function(k)
        if k=='hotkey' or k:sub(1,5)=='bind_' then qReserved=hasQBinding() end
    end)
    local function dashRemaining(now)
        return math.max(0,s:get('dodgeCooldown')/1000-(now-math.max(lastDash,combat.dashAt or -math.huge)))
    end
    local function canDodge(now,distance,v,noParry)
        local ch=me.Character
        if not s:get('autoDodge') or not capable or qFault or not ch or distance>s:get('dodgeRange') then return false end
        if combat.stunTrack and combat.stunTrack.IsPlaying and s:get('reserveParry') and s:get('autoParry') then return false end
        if v.id=='76378206596976' then
            if not s:get('dodgeBurst') then return false end
        elseif not noParry and s:get('dodgeHeavyOnly') and not (critical[v.id] or v.charged) then return false end
        if dashRemaining(now)>0 or dashDown or qReserved or input:IsKeyDown(Enum.KeyCode.Q) then return false end
        return game.GameId==10771959469 and game.PlaceId==92364864530407
            and not ctx.window.Visible and not s:get('freeCam') and not me:GetAttribute('InDialogue')
            and not me:GetAttribute('InMenu') and not ch:GetAttribute('busy') and not ch:GetAttribute('Held')
            and not ch:GetAttribute('Grabbed') and not ch:GetAttribute('KnockedDown')
    end
    local function weaponPolicy(v)
        return playerTargets[v.o] and s:get('weaponGuard') and game.GameId==10771959469
            and game.PlaceId==92364864530407 and Response.supportsPolicy(game.PlaceVersion,v.id) and s:get('assetTimings')
            and not s:get('hitTimes')[v.id] and Response.route(v.id,v.charged) or nil
    end
    local function watchAction(kind,v,index,track,now,left,distance,guard,lead)
        v.tried=index
        if kind=='counter' then duel.untilKick=now+.35 end
        duel:attempt(v,index,kind=='counter' and 'Counter' or 'Q',now,left)
        local reserve=guard and (left>=180 and 75 or 35) or 0
        -- Build 1347: 128 ms from the input event plus up to 16 ms to dispatch.
        -- The F reserve still ends the wait early on regular dodges.
        local waitTime=game.PlaceVersion==1347 and .144 or .105
        if kind=='counter' then
            waitTime,reserve=Response.kickWindow(v.id,v.response,left,guard,game.PlaceVersion)
        end
        pending={kind=kind,v=v,index=index,track=track,at=now,reserve=reserve,deadline=now+waitTime,guard=guard,adjust=0}
        if playerTargets[v.o] and s:get('pvpLatency') then pending.adjust=pv.ms end
        self.recorder:decision(v,index,kind,left,distance,nil,nil,lead)
    end
    local function requestCounter(v,index,track,now,left,distance,guard,priority)
        local key=v.id
        local lead=s:get(critical[key] and 'heavyCounterLead' or 'counterLead')
        -- PvP already adjusts time to contact. For NPCs advance only the kick,
        -- leaving the F deadline and the recorded animation markers intact.
        if not v.player and s:get('npcCounterLatency') then lead+=pv.ms end
        -- Build 1351, capture 1798652866: fist Freeze 200 ms, Hit 350 ms.
        -- Applying the heavy policy's 155 ms gate here rejects every normal swing.
        local enough=priority or game.PlaceVersion==1347 or not (guard and v.response=='Counter')
            or math.min(left,lead)>=(key=='100221521555535' and 180 or 155)
        local skip=distance>s:get('counterRange') and 'range'
            or (combat.stunTrack and combat.stunTrack.IsPlaying) and 'stun'
            or (combat.kickAt and now-combat.kickAt<.35) and 'in_progress'
            or not combat:canKick(now) and 'conflict'
            or not (enough and Response.budget(left,lead,guard,now<limitedUntil.counter)) and 'reserve'
        if not skip then
            local result,why=api.assist:tryKick(left,lead)
            if result=='wait' then return true end
            if result then
                v.response='Counter'
                combat:interruptCharge('counter')
                watchAction('counter',v,index,track,now,left,distance,guard,lead)
                return true
            end
            skip=why
        end
        if skip and left<=lead and s:get('recordAttacks') then
            self.recorder:decision(v,index,'kick_skip_'..skip,left,distance,nil,nil,lead)
        end
        return false
    end
    local function checkAction(now,nextActor,nextIndex,nextLeft)
        local a=pending
        if not a then return false end
        local v,kind=a.v,a.kind
        local owner=target(v.o)
        if not ready() or not owner or (owner.humanoid and owner.humanoid.Health<=0) or self:inParty(owner.player)
            or not s:get(kind=='counter' and 'autoCounter' or 'autoDodge') then
            cancelAction('cancelled');return false
        end
        local points=timings(v.id,v.profile)
        local raw=active[a.track]==v and points and points[a.index] and Tools.remaining(a.track,points[a.index])
        local left=raw and raw-a.adjust or nil
        local stamp=combat.dashAt
        if kind=='counter' then stamp=combat.kickAt end
        local result=Response.ack(a,stamp,now,left or 0)
        if kind=='counter' and result=='waiting' and combat.stunTrack and combat.stunTrack.IsPlaying then
            result='interrupted'
        end
        if kind=='dodge' and result=='waiting' and a.guard and s:get('autoParry') and s:get('reserveParry') then
            if combat.stunTrack and combat.stunTrack.IsPlaying then
                result='interrupted'
            elseif s:get('dodgeQuickFallback') and qInputReliable and now-a.at>=.06 and qPulse and qPulse.at==a.at
                and not qPulse.began and not qPulse.keyDown and not input:IsKeyDown(Enum.KeyCode.Q) then
                result='no_input'
            end
        end
        if not left or left<0 then
            cancelAction(result=='confirmed' and 'confirmed' or 'ended')
            return false
        end
        local urgent=nextLeft and (nextActor~=v or nextIndex~=a.index) and nextLeft<left and nextLeft<=120
        if result=='waiting' then
            if not urgent then return true end
            cancelAction('preempted')
            return false
        end
        pending=nil
        if kind=='dodge' and (urgent or result~='confirmed') then releaseQ() end
        if result=='confirmed' then
            v.fired[a.index]=true
            if not urgent then lockUntil=now+math.min(left/1000,.25) end
        else
            duel:miss(v,a.index)
            self.metrics.fallbacks+=1
            if a.guard and result~='interrupted' then
                misses[kind]+=1
                if misses[kind]>=2 then misses[kind]=0;limitedUntil[kind]=now+6 end
            end
        end
        self.recorder:decision(v,a.index,kind..'_'..result,left,nil,nil,((result=='confirmed' and stamp or now)-a.at)*1000)
        return result=='confirmed' and not urgent
    end
    local function underPressure(now,v,left)
        if not v or not capable or not s:get('autoParry') or not combat:isSwing(v.id) then return false end
        if not (s:get('antiHR') and playerTargets[v.o]) and (s:get('parryMode')~='Новая' or not s:get('chainGuard')) then return false end
        -- Keep a chosen response stable through this swing if the grace window
        -- expires between the optional action and the F lead (capture 443.878).
        if v.guardUntil and now<=v.guardUntil then return true end
        if not combat.pressureAt or now-combat.pressureAt>.75 then return false end
        if left>0 and left<=220 then v.guardUntil=now+left/1000 end
        return true
    end
    local function escape(now,root,urgent)
        if now>=duel.comboUntil and now>=duel.retreatUntil then return false end
        if not ready() or ctx.window.Visible or s:get('freeCam') or urgent or now<duel.untilKick or input:IsKeyDown(Enum.KeyCode.Q)
            or input:IsKeyDown(Enum.KeyCode.F) or down or now-lastUp<.016 or duel.key then return false end
        local o=duel.focus
        local t=o and o.Parent and target(o)
        if now>duel.recall or not t or self:inParty(t.player) or (t.humanoid and t.humanoid.Health<=0)
            or (t.category=='players' and not s:get('fightPlayers')) then return false end
        local part=o:FindFirstChild('HumanoidRootPart') or (t.humanoid and t.humanoid.RootPart) or o.PrimaryPart
        if not part then return false end
        local diff=part.Position-root.Position
        if diff.Magnitude>s:get('fightRange') then return false end
        if now<duel.comboUntil and s:get('autoBurst') and api.assist then
            local can=api.assist:burstReady()
            if can then
                local sent,reason=api.assist:tryBurst()
                self.recorder:burst(reason,pendingId,pendingLoss)
                if sent then
                    combat:interruptCharge('burst')
                    duel:escaped();duel.totals.burst+=1;duel:record('combo_burst')
                    burstLock=now+.45;burstDue=-1
                    return true
                end
            end
        end
        if now>=duel.retreatUntil or not s:get('autoDodge') or not capable or qReserved or qFault
            or dashRemaining(now)>0 or diff.Magnitude>s:get('retreatRange') or not workspace.CurrentCamera
            or game.GameId~=10771959469 or game.PlaceId~=92364864530407 then return false end
        local ch=me.Character
        if not ch or ch:GetAttribute('busy') or ch:GetAttribute('Grabbed') or ch:GetAttribute('Held') or ch:GetAttribute('KnockedDown')
            or me:GetAttribute('InMenu') or me:GetAttribute('InDialogue') or (combat.stunTrack and combat.stunTrack.IsPlaying) then return false end
        if input:IsKeyDown(Enum.KeyCode.W) or input:IsKeyDown(Enum.KeyCode.S) or input:IsKeyDown(Enum.KeyCode.A)
            or input:IsKeyDown(Enum.KeyCode.D) or s:get('runForward') then return false end
        -- S moves relative to the camera. Do not dash towards a flank or rear attack.
        if diff.Magnitude<.1 or workspace.CurrentCamera.CFrame.LookVector:Dot(diff.Unit)<.5 then return false end
        if not duel:tap('S',0x53,(s:get('dodgeHold')+35)/1000) then return false end
        combat:interruptCharge('retreat')
        duel:escaped()
        qPulse={at=now}
        self.metrics.dodges+=1;logQ('retreat_attempt',qPulse)
        local ok,res=pcall(sendDown,0x51)
        if (ok and res~=false) or (qPulse and qPulse.began) or input:IsKeyDown(Enum.KeyCode.Q) then
            dashDown=true;dashUpAt=now+s:get('dodgeHold')/1000;lastDash=now
            duel:record('retreat_Q')
            return true
        end
        qPulse=nil;duel:release(true)
        return false
    end
    local function predict(now,root)
        local pressDistance,pressTrack,pressRaw
        if dashDown then sampleQ() end
        if dashDown and (now>=dashUpAt or not root or not ready() or ctx.window.Visible or s:get('freeCam')) then releaseQ() end
        if not root or not ownHum or ownHum.Health<=0 or ownHum.Parent~=me.Character then
            resetDefense();alert.Visible=false;return
        end
        if down and (now>=releaseAt or not ready()) then release()
        elseif down and heldBy and heldBy.extended then
            local owner=target(heldBy.o)
            if not heldBy.track.IsPlaying or active[heldBy.track]~=heldBy or not owner or not heldBy.o.Parent
                or (owner.humanoid and owner.humanoid.Health<=0) or self:inParty(owner.player) or (owner.category=='players' and not s:get('fightPlayers')) then
                release()
            end
        end
        local best,attacker,unknown,pressTime,pressActor,pressIndex,signalTime,signalActor
        for track,v in pairs(active) do
            if s:get('feints') and combat:isSwing(v.id) and not v.contacted and v.o.Parent and target(v.o) then
                local pts=timings(v.id,v.profile)
                if pts then
                    if track.TimePosition*1000>=pts[1] then v.contacted=true
                    elseif duel:feint(v,pts[1],not track.IsPlaying) then
                        if heldBy==v and down then release() end
                        if pending and pending.v==v then cancelAction('feint') end
                        self.recorder:decision(v,1,'feint')
                    end
                end
            end
            if v.cancelled or not track.IsPlaying or track.Looped or not v.o.Parent or not target(v.o) then
                if s:get('recordAttacks') and track.IsPlaying and not track.Looped and not v.fired[1] and melee[v.id] then
                    self.recorder:decision(v,1,'target_lost')
                end
                active[track]=nil
            else
                local impacts=timings(v.id,v.profile)
                if impacts==Response.heatedContact and (not v.player or not s:get('autoParry') or not Response.heatedApproach(track)) then
                    impacts=nil
                end
                local model=not impacts and s:get('assetTimings') and ProjectileTimings[v.id]
                local radius=s:get('fightRange')
                local limit=model and math.max(radius,model.max) or radius
                -- 1798134398 tracks 1730/2045: hit before crossing the normal 18-stud radius.
                if v.id=='91054245077721' and weaponPolicy(v) then limit=s:get('rushRange') end
                local batto=impacts and v.id=='127944602337005' and (impacts==Response.delayed[v.id] or impacts==Response.ogiBatto)
                local uproot=impacts and v.id=='98637520413602' and impacts==AttackWarnings[v.id]
                if uproot then limit=math.max(limit,28) end -- release at 25.365 and 27.748 studs
                local close=impacts and melee[v.id] and (s:get('autoParry') or s:get('autoDodge') or s:get('autoCounter'))
                local distance,reason,d,dot=valid(v.o,root,limit,close)
                if impacts and game.PlaceVersion==1328 and Response.closeSweep(v.id,reason,d,dot) then
                    distance,reason=d,nil
                end
                if batto then
                    -- Start 433, Teleport 767. A pass through the player reverses the facing test.
                    local pos=track.TimePosition*1000
                    if pos>=433 and pos<767 and (distance or d) and (distance or d)<=radius then v.approached=true end
                    if pos>=767 and v.approached and d and d<=math.max(radius,29) then
                        distance,reason=d,nil
                    end
                end
                if impacts and s:get('checkCharge') and combat:isSwing(v.id) then
                    if Response.advance(v,track.TimePosition*1000,track.Speed,impacts[1],now) then
                        self.metrics.resumed+=1
                        if pending and pending.v==v then cancelAction('resumed') end
                        self.recorder:decision(v,1,'resumed',Tools.remaining(track,impacts[1]),d or distance)
                    end
                end
                if impacts and reason=='facing' and ((game.PlaceVersion==1328 and Response.wideHit(v,d,dot,s:get('parryMode')=='Новая' and s:get('chainGuard') and s:get('autoParry'),s:get('ogiDefense')))
                        or (weaponPolicy(v) and Response.pvpAngle(v.id,d,dot,v.charged))) then
                    distance,reason=d,nil
                    if s:get('recordAttacks') then self.recorder:decision(v,1,'wide_hit',Tools.remaining(track,impacts[1]),d,dot) end
                end
                if impacts and s:get('recordAttacks') then
                    for i,ms in ipairs(impacts) do
                        local left=Tools.remaining(track,ms)
                        if left and left>=0 and left<=120 and not v.fired[i] then
                            local why=reason or (not distance and 'invalid_target') or (self:inParty(target(v.o).player) and 'party') or (now<lockUntil and 'action_lock') or (now<burstLock and 'burst_lock') or (not ready() and 'focus_or_menu') or (down and 'holding_F') or (now-lastPress<=.12 and 'press_gap') or (not capable and 'input_unavailable')
                            if why then self.recorder:decision(v,i,why,left,d or distance,dot) end
                        end
                    end
                end
                if distance then
                    if impacts or model then
                        local points=impacts or model.points
                        for index,impact in ipairs(points) do
                            local left
                            if model then left=Tools.projectileRemaining(track,impact,distance,model)
                            else left=Tools.remaining(track,impact) end
                            if left and left>=0 and left<=1200 then
                                local raw=left
                                if playerTargets[v.o] and s:get('pvpLatency') and not model then left=math.max(0,left-pv.ms) end
                                if model and not s:get('projectilePredict') then
                                    if not signalTime or left<signalTime then signalTime=left;signalActor=v end
                                else
                                    if not best or left<best then best=left;attacker=v end
                                    if not v.fired[index] and not self:inParty(target(v.o).player) and (not pressTime or left<pressTime) then
                                        pressTime,pressActor,pressIndex,pressDistance,pressTrack,pressRaw=left,v,index,distance,track,raw
                                    end
                                end
                            end
                        end
                    elseif s:get('assetTimings') and AttackWarnings[v.id] then
                        for _,point in ipairs(AttackWarnings[v.id]) do
                            local left=Tools.remaining(track,point)
                            if left and left>=0 and left<=1200 and (not signalTime or left<signalTime) then signalTime=left;signalActor=v end
                        end
                    elseif now-v.started<.45 and track.Priority.Name:match('^Action') then unknown=v end
                end
            end
        end
        duel.threat=pressActor
        duel.nextHit=pressTime and now+pressTime/1000 or nil
        if pressActor then duel:trackTarget(pressActor.o,now) end
        alert.Visible=s:get('attackWarn') and (best~=nil or signalTime~=nil or unknown~=nil)
        if alert.Visible then
            warning.TextColor3=best and Color3.fromHex('E47777') or Color3.fromHex('C49A58')
            warning.Text=best and string.format('УДАР   %.0f мс   /   %s',best,attacker.name) or (signalTime and string.format('СИГНАЛ · %.0f мс / %s',signalTime,signalActor.name) or 'Возможная атака · '..unknown.name)
        end
        local pressure=underPressure(now,pressActor,pressTime)
        if pressure and pending and not pending.noParry and pending.v==pressActor and pressTime<=180 then
            local stamp=combat.dashAt
            if pending.kind=='counter' then stamp=combat.kickAt end
            if not stamp or stamp<pending.at then
                cancelAction('chain_guard')
            end
        end
        if checkAction(now,pressActor,pressIndex,pressTime) or now<lockUntil or now<burstLock or dashDown then return end
        if escape(now,root,pressTime and pressTime<=120) then return end
        if pressure and pressTime<=180 and now<=burstDue then
            self.recorder:burst('chain_guard',pendingId,pendingLoss)
            burstDue=-1
        end
        if s:get('autoBurst') and now<=burstDue and api.assist and root and ownHum and ownHum.Parent==me.Character then
            local can,why=api.assist:burstReady()
            if not can then
                self.recorder:burst(why,pendingId,pendingLoss)
                burstDue=-1
            elseif down then release();return
            elseif not ready() or input:IsKeyDown(Enum.KeyCode.F) then
                self.recorder:burst('focus_or_manual_F',pendingId,pendingLoss)
                burstDue=-1
            elseif now-lastUp<.016 then return
            else
                burstDue=-1
                local sent,reason=api.assist:tryBurst()
                self.recorder:burst(reason,pendingId,pendingLoss)
                if sent then duel:escaped();duel.totals.burst+=1;combat:interruptCharge('burst');burstLock=now+.45;return end
            end
        end
        if not pressTime or not ready() or not pressTrack.IsPlaying or pressTrack.Speed<=0 then return end
        local key=pressActor.id
        local strong=critical[key]
        local held=pressActor.charged
        local heated=key==Response.heatedId and timings(key,pressActor.profile)==Response.heatedContact
        if heated and (ctx.window.Visible or s:get('freeCam') or input:IsKeyDown(Enum.KeyCode.Q)
            or me:GetAttribute('InMenu') or me:GetAttribute('InDialogue')) then return end
        local policy=weaponPolicy(pressActor)
        local route=heated and 'F' or duel:select(pressActor,pressIndex,policy,combat:isSwing(key),held or strong)
        local useWeaponTiming=policy or (route and not s:get('dodgeFallbackOnly') and not s:get('dodgeNoParry'))
        local series=duel:multi(pressActor)
        pressActor.response=route
        local beforeFreeze=s:get('checkCharge') and Response.freeze[key] and not held
            and pressTrack.TimePosition*1000<Response.freeze[key]
        if beforeFreeze and not s:get('hitTimes')[key] then return end
        local free=not down and not input:IsKeyDown(Enum.KeyCode.F)
        local manualQ=s:get('autoDodge') and not qFault and input:IsKeyDown(Enum.KeyCode.Q)
        if s:get('recordAttacks') and pressTime<=180 then
            local why=manualQ and 'q_down' or (not down and not free and 'f_down') or (pressure and 'chain_guard')
            if why then self.recorder:decision(pressActor,pressIndex,why,pressTime,pressDistance) end
        end
        if manualQ then return end
        local guard=s:get('reserveParry') and s:get('autoParry') and capable
        local prefer=route and capable and s:get('autoParry')
        if series and pressIndex>1 then pressure=true end
        local dodgeLead=s:get('dodgeLead')
        local noParry
        if free and capable and s:get('dodgeNoParry') and s:get('autoParry') and s:get('autoDodge')
            and (strong or held or combat:isSwing(key)) and pressTime>0 and pressTime<=400
            and pressActor.tried~=pressIndex and pressActor.failedQ~=pressIndex
            and not (combat.stunTrack and combat.stunTrack.IsPlaying) then
            noParry=Response.parryGap(now,pressTime,lastPress,lastUp,api.assist)
        end
        local optional=not pressure and free and pressActor.tried~=pressIndex and not (prefer and route=='F')
        if optional and guard and pressTime<=350 and (s:get('autoDodge') or s:get('autoCounter')) and combat:windingUp() then
            optional=false
            if pressTime<=180 then self.recorder:decision(pressActor,pressIndex,'own_windup',pressTime,pressDistance) end
        end
        local counterEnabled=s:get('autoCounter') and melee[key] and api.assist and (not held or s:get('heldCounter'))
        local priority=counterEnabled and s:get('counterPriority') and not strong and combat:isSwing(key)
            and not pressure and free and pressActor.tried~=pressIndex
        local emergencyQ=noParry and canDodge(now,pressDistance,pressActor,true)
        -- Only commit the new route after the tool was actually equipped.
        -- On cooldown or missing input keep the existing Q/F decision.
        if priority and not emergencyQ and not (guard and combat:windingUp())
            and requestCounter(pressActor,pressIndex,pressTrack,now,pressTime,pressDistance,guard,true) then return end
        local normalQ=optional and pressActor.failedQ~=pressIndex and not (prefer and route=='Counter')
            and (melee[key] or burstSkills[key] or key=='76378206596976' or Response.kukuru[key] or route=='Q')
            and Response.budget(pressTime,dodgeLead,guard,now<limitedUntil.dodge)
        -- Keep the normal route if Q itself is unavailable. A missing F window
        -- needs no time reserve for a second F and can override chain guard.
        if emergencyQ or (normalQ and canDodge(now,pressDistance,pressActor,false)) then
            if pressTime>dodgeLead then return end
            if noParry then
                pressActor.response='Q'
                self.recorder:decision(pressActor,pressIndex,noParry,pressTime,pressDistance)
            end
            combat:interruptCharge('dodge')
            -- InputBegan can run synchronously inside the keypress call.
            local sentAt=os.clock()
            qPulse={at=sentAt,v=pressActor,index=pressIndex}
            self.metrics.dodges+=1
            logQ('attempt',qPulse)
            local ok,result=pcall(sendDown,0x51)
            if (ok and result~=false) or (qPulse and qPulse.began) or input:IsKeyDown(Enum.KeyCode.Q) then
                lastDash=sentAt;dashDown=true;dashUpAt=sentAt+s:get('dodgeHold')/1000
                watchAction('dodge',pressActor,pressIndex,pressTrack,sentAt,pressTime,pressDistance,guard and not noParry)
                pending.noParry=noParry
                return
            end
            pressActor.response=route
            pressActor.failedQ=pressIndex
            qPulse=nil
            self.recorder:decision(pressActor,pressIndex,'dodge_failed',pressTime,pressDistance)
        end
        if not priority and optional and not (prefer and route=='Q') and counterEnabled
            and requestCounter(pressActor,pressIndex,pressTrack,now,pressTime,pressDistance,guard,false) then return end
        if optional and guard and pressTime<130 and s:get('recordAttacks') and (s:get('autoDodge') or s:get('autoCounter')) then
            self.recorder:decision(pressActor,pressIndex,'reserve_f',pressTime,pressDistance)
        end
        -- PvP latency is already deducted in pressTime. Do not add M1 offsets.
        local lead=heated and s:get('heatedBurstLead')
            or s:get(strong and 'heavyLead' or 'leadMs')+8+(pressure and 0 or combat:early())+combat:lead(key)
        if useWeaponTiming and key=='91054245077721' then
            -- Earliest near loss at 225 ms against the 333 ms RunAttack marker.
            lead=math.max(lead,(333-225)/pressTrack.Speed+35)
        end
        if pressTime<=math.max(8,lead) and s:get('autoParry') and capable then
            if down and held and pressActor==heldBy then
                releaseAt=math.max(releaseAt,now+(pressRaw+80)/1000)
                pressActor.fired[pressIndex]=true
                return
            end
            local chain=s:get('adaptiveM1') and combat:isSwing(key) and combat:isSwing(self.metrics.lastId) and pressTime<=75 and now-lastPress>.12
            if down and pressure and s:get('holdThroughHit') and pressTime<=75
                and (pressTime<=35 or now-lastPress<=.12) then
                -- A release + fresh keydown cannot reliably fit before this impact.
                releaseAt=math.max(releaseAt,now+(pressRaw+80)/1000)
                pressActor.fired[pressIndex]=true
                self.recorder:decision(pressActor,pressIndex,'chain_hold',pressTime,pressDistance)
                return
            end
            if down and chain and now>=releaseAt-.08 then release();return end
            if free and now-lastUp<.016 and s:get('recordAttacks') then
                self.recorder:decision(pressActor,pressIndex,'release_gap',pressTime,pressDistance)
            end
            if free and Response.canPressF(now,lastPress,lastUp) then
                combat:interruptCharge('defense')
                local ok,result=pcall(sendDown,0x46)
                if ok and result~=false then
                    pressActor.fired[pressIndex]=true
                    if playerTargets[pressActor.o] then pv.press+=1 end
                    duel:attempt(pressActor,pressIndex,'F',now,pressRaw)
                    combat:trackPress(key,pressRaw); combat:arm(pressActor.o)
                    self.metrics.presses+=1; self.metrics.lastId=key; self.metrics.lastTime=pressTime
                    self.recorder:parry('press',key,pressTime,pressActor,pressIndex)
                    down=true;heldBy=pressActor;heldIndex=pressIndex;lastPress=now
                    local duration=Tools.holdDuration(s:get('holdMs'),pressRaw,s:get('holdThroughHit'))
                    if useWeaponTiming and game.PlaceVersion~=1347 and s:get('holdThroughHit') then
                        local adjusted=Response.extendHold(key,pressTrack.TimePosition,pressTrack.Speed,duration)
                        pressActor.extended=adjusted>duration
                        duration=adjusted
                    end
                    if series then
                        duration=duel:hold(pressActor,pressIndex,pressTrack.Speed,pressRaw,timings(key,pressActor.profile),duration)
                        pressActor.extended=true
                    end
                    releaseAt=now+duration/1000
                else
                    self.recorder:decision(pressActor,pressIndex,'press_failed',pressTime,pressDistance)
                    capable=false;flash('Ошибка ввода F')
                end
            end
        end
    end
    local function refresh()
        local lines={}
        for id,ms in pairs(s:get('hitTimes')) do lines[#lines+1]=id..' · '..ms..' мс' end
        table.sort(lines);saved.Text=table.concat(lines,'\n')
        local count=0; if s:get('assetTimings') then for _ in pairs(AttackTimings) do count+=1 end end
        status.Text=not capable and 'Ввод F недоступен · нужны keypress и keyrelease' or ('Метки анимаций: '..count..' · вручную: '..#lines)
    end
    refresh()
    s:subscribe(function(k)
        if k=='parryMode' or k=='weaponGuard' or k=='antiHR' or k=='multiDefense' then
            resetDefense()
            for _,v in pairs(active) do v.response=nil end
        end
        if k=='chainGuard' or k=='parryMode' then
            combat.pressureAt=nil
            for _,v in pairs(active) do v.guardUntil=nil end
        end
        if k=='autoCounter' and not s:get(k) and pending and pending.kind=='counter' then cancelAction('cancelled') end
        if k=='autoDodge' and not s:get(k) then
            if pending and pending.kind=='dodge' then cancelAction('cancelled') else releaseQ() end
            qPulse=nil
        end
        if k=='heatedBurstParry' and not s:get(k) then
            if heldBy and heldBy.id==Response.heatedId and not s:get('hitTimes')[heldBy.id] then release() end
        end
        if k=='hitTimes' or k=='assetTimings' or k=='delayedCuts' or k=='uprootDefense' then
            table.clear(active)
            refresh()
        end
        if k=='autoBurst' then burstDue=-1;pendingId=nil end
        if k=='autoParry' then
            if not s:get('autoParry') then release() end
            if s:get(k) and not capable then flash('Нет keypress / keyrelease') end
        end
        if k=='captureHits' and s:get(k) then candidates={};sample.Text='Ожидание одиночного удара' end
        if k=='tab' and s:get('tab')=='Билд' then analyze() end
    end)
    ctx.onFeature=function(key)
        if not ready() then return end
        if key==s:get('bind_bfYes') or key==s:get('bind_bfNo') then duel:confirm(key==s:get('bind_bfYes'));return end
        for _,b in ipairs(binds) do
            if s:get('bind_'..b[1])==key then
                if (b[1]=='freeCam' or b[1]=='lockOn') and not s:get(b[1]) then ctx.window.Visible=false end
                if b[1]=='buildView' then
                    if ctx.window.Visible and s:get('tab')=='Билд' then ctx.window.Visible=false
                    else s:set('tab','Билд');ctx.window.Visible=true end
                    ctx:closePopup()
                else
                    s:set(b[1],not s:get(b[1]))
                    flash(b[2]..(s:get(b[1]) and ' · ВКЛ' or ' · ВЫКЛ'))
                end
                return
            end
        end
    end
    local function party(p) return self:inParty(p) end
    local timer,details=1,1
    ctx:connect(run.Heartbeat,function(dt)
        if not self.alive then return end
        local now=os.clock()
        if qPulse and now-qPulse.at>.25 and not dashDown then qPulse=nil end
        if duel.key and (now>=duel.up or not ready() or ctx.window.Visible) then duel:release() end
        duel:finish(now)
        combat:update(now)
        if note.Visible and now>untilTime then note.Visible=false end
        timer=timer+dt;details=details+dt
        if timer>=.2 then
            timer=0
            local root,h=origin()
            renderLoot(root);scan(root,h)
        end
        if details>=1 then
            details=0
            local ok,ping=pcall(function() return me:GetNetworkPing() end)
            local validPing=ok and finite(ping) and ping>=0
            self.recorder.pingMs=validPing and math.round(ping*1000) or nil
            pv.ms=validPing and math.clamp(math.round(ping*500),0,60) or 0
            local remaining=dashRemaining(now)
            local guard=s:get('autoParry') and s:get('reserveParry')
            local dashState=not s:get('autoDodge') and 'выкл' or qFault and 'отпусти Q вручную'
                or not capable and 'ввод недоступен' or qReserved and 'клавиша занята'
                or guard and s:get('dodgeLead')<130 and 'нужно от 130 мс'
                or guard and now<limitedUntil.dodge and s:get('dodgeLead')<180 and 'приоритет F'
                or remaining>0 and string.format('пауза %.1f с',remaining)
                or guard and s:get('dodgeQuickFallback') and not qInputReliable and 'полное ожидание' or 'готово'
            feedback.Text=string.format('Q · %s\nПопытки %d · InputBegan %d · рывки %d\nF %d · после паузы %d · без подтверждения %d',
                dashState,self.metrics.dodges,self.metrics.dodgeInputs,self.metrics.dodgeStarts,
                self.metrics.presses,self.metrics.resumed,self.metrics.fallbacks)
            stats.Text=string.format('PvP · известных %d · поздних %d · F %d · поправка %d мс\nНеизвестных Action %d · ID %s',pv.known,pv.late,pv.press,s:get('pvpLatency') and pv.ms or 0,pv.unknown,pv.unknownId)
            if ctx.window.Visible and s:get('tab')=='Билд' then analyze() end
            if not capable then refresh() end
        end
        if down or dashDown or pending or next(active) or now<=burstDue or alert.Visible or duel.threat
            or now<duel.comboUntil or now<duel.retreatUntil then predict(now,origin()) end
        if (duel.threat and s:get('threatHud')) or now>=(duel.renderAt or 0) then
            duel:render(now,api,origin(),playerTargets,target,party,active,Tools.direction)
        end
    end)
    function self:stop()
        self.alive=false;combat.stop();resetDefense()
        for _=1,2 do ring.cancel('shutdown') end
        for _=1,2 do if dashDown then releaseQ() end end
        self.recorder:stop('script_stop');disconnect()
    end
    return self
end
return Tools

end
modules['FreeCam'] = function()
local FreeCam={}
function FreeCam.new(s,ctx)
 local input=game:GetService("UserInputService")
 local run=game:GetService("RunService")
 local actions=game:GetService("ContextActionService")
 local player=game.Players.LocalPlayer
 local name="CalamityFreeCam"
 local self={}
 local old,pos,pitch,yaw
 local function mouse(active)
  input.MouseBehavior=active and Enum.MouseBehavior.LockCenter or Enum.MouseBehavior.Default
  input.MouseIconEnabled=not active
 end
 local function stop()
  if not old then return end
  run:UnbindFromRenderStep(name)
  actions:UnbindAction(name)
  if ctx.cursor then ctx.cursor:release() end
  input.MouseBehavior=old.mouse
  input.MouseIconEnabled=old.icon
  local cam=old.cam
  if cam.Parent then
   cam.CFrame=old.cf
   cam.Focus=old.focus
   if old.subject and old.subject.Parent then cam.CameraSubject=old.subject end
   cam.CameraType=old.kind
  end
  old=nil
 end
 local function key(k) return input:IsKeyDown(k) and 1 or 0 end
 local function step(dt)
  if not old then return end
  local cam=old.cam
  if cam~=workspace.CurrentCamera or not cam.Parent then s:set("freeCam",false) return end
  local active=not ctx.window.Visible and not input:GetFocusedTextBox() and not game:GetService("GuiService").MenuIsOpen
  -- The visible panel owns mouse capture, including while flight is paused.
  if not ctx.window.Visible then mouse(active) end
  cam.CameraType=Enum.CameraType.Scriptable
  if active then
   local d=input:GetMouseDelta()
   pitch=math.clamp(pitch-d.Y*.0025,-1.553,1.553)
   yaw-=d.X*.0025
   local k=Enum.KeyCode
   local axis=Vector3.new(key(k.D)-key(k.A),key(k.Space)-key(k.LeftControl),key(k.S)-key(k.W))
   local rot=CFrame.fromOrientation(pitch,yaw,0)
   if axis.Magnitude>0 then
    pos+=rot:VectorToWorldSpace(axis.Unit)*s:get("flySpeed")*(1+2*key(k.LeftShift))*math.min(dt,.1)
   end
  end
  cam.CFrame=CFrame.new(pos)*CFrame.fromOrientation(pitch,yaw,0)
  cam.Focus=cam.CFrame*CFrame.new(0,0,-24)
 end
 local function update()
  if not s:get("freeCam") then stop() return end
  local cam=workspace.CurrentCamera
  if not cam then s:set("freeCam",false) return end
  if old then return end
  if ctx.cursor then ctx.cursor:release() end
  old={cam=cam,cf=cam.CFrame,focus=cam.Focus,subject=cam.CameraSubject,kind=cam.CameraType,mouse=input.MouseBehavior,icon=input.MouseIconEnabled}
  pos=cam.CFrame.Position
  pitch,yaw=cam.CFrame:ToOrientation()
  actions:BindActionAtPriority(name,function() return Enum.ContextActionResult.Sink end,false,4000,unpack(Enum.PlayerActions:GetEnumItems()))
  player:Move(Vector3.zero)
  cam.CameraType=Enum.CameraType.Scriptable
  run:BindToRenderStep(name,Enum.RenderPriority.Camera.Value+10,function(dt)
   local ok,err=pcall(step,dt)
   if not ok then self.error=tostring(err) s:set("freeCam",false) end
  end)
 end
 s:subscribe(function(k) if k=="freeCam" then
  local ok,err=pcall(update)
  if not ok then self.error=tostring(err) stop() if s:get(k) then s:set(k,false) end end
 end end)
 local function leave() if old then s:set("freeCam",false) end end
 ctx:connect(player.CharacterRemoving,leave)
 ctx:connect(input.WindowFocusReleased,leave)
 self.stop=stop
 return self
end
return FreeCam

end
modules['Stream'] = function()
local Stream={}
function Stream.new(s,ctx,ui,page)
 local player=game:GetService("Players").LocalPlayer
 local self={alive=true,busy=false,requests=0,errors=0}
 local box=ui:section(page,"ПОДГРУЗКА МИРА")
 ui:toggle(box,"Extended Render","extendedRender")
 ui:slider(box,"Радиус вокруг игрока","streamRange",200,2000,50)
 ui:slider(box,"Направлений","streamDirs",1,12,1)
 ui:toggle(box,"FreeCam Streaming","streamCam")
 ui:slider(box,"Вперёд от камеры","streamAhead",0,1200,50)
 ui:slider(box,"Интервал, мс","streamMs",500,5000,250)
 ui:slider(box,"Тайм-аут, сек","streamTimeout",1,8,1)
 local status=ui:label(box,"",13)
 status.TextWrapped=true
 status.Size=UDim2.new(1,0,0,48)
 local index,nextTime=0,0
 local params=OverlapParams.new()
 params.MaxParts=1000
 local function sample(point)
  return #workspace:GetPartBoundsInRadius(point,100,params)
 end
 local function request(point,mode)
  self.busy=true
  self.requests+=1
  local timeout=s:get("streamTimeout")
  status.Text=mode.." · запрос "..self.requests
  task.spawn(function()
   local ok,res=pcall(function()
    local before=sample(point)
    player:RequestStreamAroundAsync(point,timeout)
    task.wait(.2)
    return string.format("%s · детали в 100 studs: %d → %d\nЗапросов: %d · ошибок: %d",mode,before,sample(point),self.requests,self.errors)
   end)
   self.busy=false
   if not self.alive then return end
   if not ok then
    self.errors+=1
    self.error=tostring(res)
    nextTime=os.clock()+5
   end
   status.Text=ok and res or ("Ошибка подгрузки: "..self.error)
  end)
 end
 local function reset(k)
  if k=="freeCam" or k=="extendedRender" or k:sub(1,6)=="stream" then
   index=0
   if not self.busy then status.Text="Ожидание" end
  end
 end
 s:subscribe(reset)
 status.Text="Подгрузка выключена"
 ctx:connect(game:GetService("RunService").Heartbeat,function()
  if not self.alive or self.busy or os.clock()<nextTime then return end
  local fly=s:get("freeCam") and s:get("streamCam")
  if not fly and not s:get("extendedRender") then
   status.Text=s:get("streamCam") and "Ожидание FreeCam" or "Подгрузка выключена"
   nextTime=os.clock()+.25
   return
  end
  nextTime=os.clock()+s:get("streamMs")/1000
  if not workspace.StreamingEnabled then status.Text="Стриминг игры отключён" return end
  local cam=workspace.CurrentCamera
  if not cam then return end
  if fly then
   local ahead=s:get("streamAhead")
   local offset=index%2==0 and 0 or ahead
   request(cam.CFrame.Position+cam.CFrame.LookVector*offset,"Камера +"..offset)
  else
   local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
   if not root then status.Text="Ожидание персонажа" return end
   local count=s:get("streamDirs")
   local look=cam.CFrame.LookVector
   local dir=Vector3.new(look.X,0,look.Z)
   if dir.Magnitude<.01 then dir=Vector3.new(0,0,-1) end
   local turn=CFrame.Angles(0,index%count*math.pi*2/count,0)
   request(root.Position+turn:VectorToWorldSpace(dir.Unit)*s:get("streamRange"),"Игрок "..(index%count+1).."/"..count)
  end
  index+=1
 end)
 function self:stop() self.alive=false end
 return self
end
return Stream

end
modules['LockOn'] = function()
local LockOn={}
function LockOn.follow(previous,current,goal,speed,dt)
    return (previous or current):Lerp(goal,1-math.exp(-speed*math.min(dt,.1)))
end
-- One switch per deliberate flick. Movement is accumulated for 220 ms,
-- then rearmed only after a short quiet period and the configured cooldown.
function LockOn.gesture(g,now,dx,dy,threshold,cooldown)
    if g.waiting then
        if math.abs(dx)<2 and math.abs(dy)<2 then
            g.quiet=g.quiet or now
            if now-g.quiet>=.08 and now>=g.untilTime then g.waiting=false end
        else g.quiet=nil end
        return
    end
    if math.abs(dx)<.5 then
        if g.started and now-g.started>.22 then g.total,g.started=0,nil end
        return
    end
    if math.abs(dy)>math.abs(dx)*1.2 then g.total,g.started=0,nil;return end
    if not g.started or now-g.started>.22 or (g.total or 0)*dx<0 then
        g.total,g.started=0,now
    end
    g.total+=dx
    if math.abs(g.total)>=threshold then
        local direction=g.total>0 and 1 or -1
        g.total,g.started,g.quiet=0,nil,nil
        g.waiting,g.untilTime=true,now+cooldown
        return direction
    end
end

function LockOn.sideScore(x,y,z,distance,direction)
    if z>=0 then return end
    local angle=math.atan2(x,-z)*direction
    if angle<math.rad(2.5) or angle>math.rad(72) then return end
    local vertical=math.abs(math.atan2(y,math.sqrt(x*x+z*z)))
    if vertical>math.rad(45) then return end
    return angle+.55*vertical+.0005*distance
end

function LockOn.new(api,ui,page)
    local state,ctx,registry=api.state,api.window,api.registry
    local players=game:GetService('Players')
    local me=players.LocalPlayer
    local input=game:GetService('UserInputService')
    local run=game:GetService('RunService')
    local guiService=game:GetService('GuiService')
    local self={target=nil}
    local binding='CalamityLockOn'
    local focused=true
    local lostAt=nil
    local gesture={}
    local section=ui:section(page,'LOCK-ON')
    ui:toggle(section,'Захват цели','lockOn')
    ui:hotkey(section,'Клавиша Lock-on','bind_lockOn')
    ui:toggle(section,'Игроки','lockPlayers')
    ui:toggle(section,'Мобы и боссы','lockMobs')
    ui:slider(section,'Радиус, studs','lockRange',10,250,5)
    ui:slider(section,'Плавность наведения','lockSmooth',2,25,1)
    ui:slider(section,'Подъём камеры, studs','lockHeight',0,12,.5)
    ui:toggle(section,'Смена цели движением мыши','lockSwitch')
    ui:slider(section,'Порог движения, px','lockSwitchPixels',20,200,5)
    ui:slider(section,'Пауза смены, мс','lockSwitchMs',150,1200,50)
    local status=ui:label(section,'',13)
    local marker=ui:make('TextLabel',{
        Name='LockOnStatus',BackgroundTransparency=1,
        AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,0,.5,-35),
        Size=UDim2.fromOffset(290,24),TextColor3=Color3.fromHex('E4E4E4'),
        TextStrokeTransparency=.25,TextSize=14,Font=Enum.Font.Code,
        Visible=false,AutoLocalize=false,Active=false,ZIndex=10,
    },ctx.gui)
    local ray=RaycastParams.new()
    ray.FilterType=Enum.RaycastFilterType.Exclude
    ray.RespectCanCollide=true
    local rotation,trackedCamera,lift
    local function clear()
        rotation,trackedCamera,lift=nil,nil,nil
        self.target=nil
        marker.Visible=false
        lostAt=nil
        table.clear(gesture)
    end
    local function root()
        local char=me.Character
        local hum=char and char:FindFirstChildOfClass('Humanoid')
        return hum and hum.Health>0 and (hum.RootPart or char.PrimaryPart)
    end
    local function inspect(o,origin)
        if not o or not o.Parent or not o:IsDescendantOf(workspace) or o==me.Character then return end
        local t=registry.targets[o]
        if not t then return end
        if t.category=='players' then
            if not state:get('lockPlayers') then return end
            local p=players:GetPlayerFromCharacter(o)
            local party=me:GetAttribute('Party')
            if not p or (type(party)=='string' and party~='' and p:GetAttribute('Party')==party) then return end
        elseif not state:get('lockMobs') or not (t.category=='hostile' or t.category=='curses' or t.category=='bosses') then
            return
        end
        local hum=t.humanoid
        if not hum or not hum.Parent or hum.Health<=0 then return end
        local part=hum.RootPart or o.PrimaryPart
        if not part or not part.Parent then return end
        local distance=(part.Position-origin.Position).Magnitude
        if distance>state:get('lockRange') then return end
        return part.Position,t.name or o.Name,distance
    end
    local function visible(cam,o,point)
        ray.FilterDescendantsInstances={me.Character,cam}
        local diff=point-cam.CFrame.Position
        if diff.Magnitude<.01 then return false end
        local hit=workspace:Raycast(cam.CFrame.Position,diff,ray)
        return not hit or hit.Instance:IsDescendantOf(o)
    end
    local function acquire()
        local origin,cam=root(),workspace.CurrentCamera
        if not origin or not cam then return end
        local best,bestScore=nil,-math.huge
        for o in pairs(registry.targets) do
            local point,_,distance=inspect(o,origin)
            if point then
                local diff=point-cam.CFrame.Position
                if diff.Magnitude>.01 then
                    local dot=cam.CFrame.LookVector:Dot(diff.Unit)
                    local _,onScreen=cam:WorldToViewportPoint(point)
                    local score=dot-distance*.0001
                    if onScreen and dot>=.65 and score>bestScore and visible(cam,o,point) then
                        best,bestScore=o,score
                    end
                end
            end
        end
        return best
    end
    function self:switchTarget(direction)
        if not state:get('lockOn') or (direction~=1 and direction~=-1) then return false end
        local origin,cam=root(),workspace.CurrentCamera
        if not origin or not cam or not self.target then return false end
        local anchor=inspect(self.target,origin)
        if not anchor or (anchor-cam.CFrame.Position).Magnitude<.1 then return false end
        local aim=CFrame.lookAt(cam.CFrame.Position,anchor)
        local best,bestScore=nil,math.huge
        for o in pairs(registry.targets) do
            if o~=self.target then
                local point,_,distance=inspect(o,origin)
                if point then
                    local relative=aim:PointToObjectSpace(point)
                    local score=LockOn.sideScore(relative.X,relative.Y,relative.Z,distance,direction)
                    local _,onScreen=cam:WorldToViewportPoint(point)
                    if score and score<bestScore and onScreen and visible(cam,o,point) then
                        best,bestScore=o,score
                    end
                end
            end
        end
        if not best then return false end
        self.target=best
        lostAt=nil
        status.Text='Цель переключена'
        return true
    end
    local function release(message)
        clear()
        if state:get('lockOn') then state:set('lockOn',false) end
        status.Text=message or 'Привязка выключена'
    end
    state:subscribe(function(k)
        if k=='freeCam' and state:get(k) and state:get('lockOn') then release('FreeCam включена') end
        if k~='lockOn' then return end
        if not state:get(k) then clear();status.Text='Привязка выключена';return end
        if state:get('freeCam') then state:set('freeCam',false) end
        self.target=acquire()
        if not self.target then release('Нет видимой цели');return end
        status.Text='Цель выбрана'
    end)
    ctx:connect(input.WindowFocusReleased,function() focused=false end)
    ctx:connect(input.WindowFocused,function() focused=true end)
    ctx:connect(me.CharacterRemoving,function() release() end)
    local shifted,output,base
    local function restore()
        if shifted and shifted==workspace.CurrentCamera and (shifted.CFrame.Position-output).Magnitude<.001 then
            shifted.CFrame=shifted.CFrame+(base-output)
        end
        shifted=nil
    end
    run:BindToRenderStep(binding..'Base',Enum.RenderPriority.Camera.Value-1,restore)
    local function step(dt)
        if not state:get('lockOn') then return end
        local origin,cam=root(),workspace.CurrentCamera
        if not origin or not cam or not self.target then release();return end
        local point,name,distance=inspect(self.target,origin)
        if not point then release('Цель недоступна');return end
        if not focused or ctx.window.Visible or input:GetFocusedTextBox() or guiService.MenuIsOpen then
            rotation,lift=nil,nil; marker.Visible=false; lostAt=nil; table.clear(gesture); return
        end
        if state:get('lockSwitch') and input.MouseBehavior~=Enum.MouseBehavior.Default then
            local delta=input:GetMouseDelta()
            local dir=LockOn.gesture(gesture,os.clock(),delta.X,delta.Y,state:get('lockSwitchPixels'),state:get('lockSwitchMs')/1000)
            if dir and self:switchTarget(dir) then
                point,name,distance=inspect(self.target,origin)
                if not point then release('Цель недоступна');return end
            end
        else table.clear(gesture) end
        if trackedCamera~=cam then trackedCamera,rotation,lift=cam,nil,nil end
        if not visible(cam,self.target,point) then
            marker.Visible=false
            lostAt=lostAt or os.clock()
            if os.clock()-lostAt>.6 then release('Цель скрылась');return end
        else
            lostAt=nil
        end
        if cam.CameraType==Enum.CameraType.Scriptable or (point-cam.CFrame.Position).Magnitude<.1 then
            rotation,lift=nil,nil
            marker.Visible=false
            return
        end
        local pos=cam.CFrame.Position
        local height=state:get('lockHeight')
        if height>0 then
            local ceiling=workspace:Raycast(pos,Vector3.new(0,height,0),ray)
            height=ceiling and math.max(0,ceiling.Distance-.3) or height
        end
        lift=math.min(height,(lift or 0)+(height-(lift or 0))*(1-math.exp(-12*dt)))
        base=cam.CFrame.Position
        pos+=Vector3.new(0,lift,0)
        if (point-pos).Magnitude<.1 then return end
        local goal=CFrame.lookAt(pos,point)
        rotation=LockOn.follow(rotation,cam.CFrame.Rotation,goal.Rotation,state:get('lockSmooth'),dt)
        cam.CFrame=CFrame.new(pos)*rotation
        shifted=cam; output=cam.CFrame.Position
        marker.Text=string.format('LOCK · %s · %.0f',name,distance)
        marker.Visible=true
    end
    run:BindToRenderStep(binding,Enum.RenderPriority.Last.Value-1,function(dt)
        local ok,e=pcall(step,dt)
        if not ok then self.error=tostring(e);release('Ошибка привязки') end
    end)
    function self:stop()
        run:UnbindFromRenderStep(binding)
        run:UnbindFromRenderStep(binding..'Base')
        restore()
        clear()
    end
    status.Text='Привязка выключена'
    return self
end
return LockOn

end
modules['DefenseAssets'] = function()
local melee,critical={},{}
melee['122448811740656']=true
melee['134802543745542']=true
melee['90904254724634']=true
melee['84480899035485']=true
melee['81261803191208']=true
melee['124516460444724']=true
critical['124516460444724']=true
melee['115682836985352']=true
melee['113845492952241']=true
melee['76666617193590']=true
melee['83079488772165']=true
melee['73729788843634']=true
melee['139548950640534']=true
critical['139548950640534']=true
melee['133980024879316']=true
melee['138402579012853']=true
melee['106699847175089']=true
melee['114885965628069']=true
melee['123960549713219']=true
critical['123960549713219']=true
melee['95374094678404']=true
melee['76738655875828']=true
melee['117263180337470']=true
melee['131264225104702']=true
melee['79149957583697']=true
melee['88092119912221']=true
melee['97159266591450']=true
melee['129219825970806']=true
melee['97871419492813']=true
melee['121027865171941']=true
melee['91054245077721']=true
melee['85365041191524']=true
critical['85365041191524']=true
critical['139865248758004']=true
melee['116036214859348']=true
melee['123212570763147']=true
melee['113221060146609']=true
melee['72079164539979']=true
melee['116313779610588']=true
melee['133885005498321']=true
melee['85837361060590']=true
melee['79203493319419']=true
melee['85179806198173']=true
critical['85179806198173']=true
melee['77614346729916']=true
melee['92432336078269']=true
melee['100221521555535']=true
melee['113083274222386']=true
melee['81177407930567']=true
critical['81177407930567']=true
melee['79550318979253']=true
melee['95544096191559']=true
melee['115384582499378']=true
melee['139313562097224']=true
melee['122677797309770']=true
critical['122677797309770']=true
melee['91689246956989']=true
melee['125533154447488']=true
melee['101881527397162']=true
melee['132824928477057']=true
melee['81118066680964']=true
critical['81118066680964']=true
critical['115817949566917']=true
melee['75398465664293']=true
critical['75398465664293']=true
-- Contact attacks with explicit impact markers, verified on build 1324.
for _,id in ipairs({
    '123273141313804','77073120802806','113219861686838','121507358005351','76853936056137', -- Mahoraga boss
    '124266843606231','99880351401811','111246535512635', -- Mahoraga summon
    '135198146086115','76088161360647','80158729694011', -- FlyHead / Serpent (no Spit)
    '74769367821449','106802717844798','118900049975677', -- Spider (no spray/web)
    '96976454821893','93560530128633','131402032639334', -- Centipede
    '117130273344805','111670069922598','119988279398477','136115627456617', -- Mantis
    '80059071345192', -- Rat
    '87354563021450','72773342431545', -- Tanto contact skills observed on Toji
}) do melee[id]=true end
return {melee=melee,critical=critical}

end
modules['AutoEat'] = function()
local AutoEat={}
-- Windows virtual-key codes: learn.microsoft.com/windows/win32/inputdev/virtual-key-codes
local slots={{'F1',0x70},{'F4',0x73},{'F5',0x74}}
local keys=Enum.KeyCode
local function number(n)
    return type(n)=='number' and n>=0 and n<math.huge
end
local function meter(obj)
    if not obj then return end
    local v=obj:GetAttribute('HungerPercent')
    if number(v) and v<=100 then return v,'HungerPercent' end
    local amount,limit=obj:GetAttribute('Hunger'),obj:GetAttribute('MaxHunger')
    if not number(amount) then
        local stat=obj:FindFirstChild('Hunger')
        if stat and (stat:IsA('NumberValue') or stat:IsA('IntValue')) then
            amount=stat.Value
            local cap=obj:FindFirstChild('MaxHunger')
            if cap and (cap:IsA('NumberValue') or cap:IsA('IntValue')) then limit=cap.Value end
        end
    end
    if number(amount) and number(limit) and limit>0 and amount<=limit then return amount*100/limit,'Hunger / MaxHunger' end
    return nil,nil,amount
end
function AutoEat.read(me,ch,scale)
    local v,src,a=meter(me)
    if v then return v,src end
    local other,label,b=meter(ch)
    if other then return other,label end
    local amount=number(a) and a or b
    if number(amount) then
        if scale=='0–100' and amount<=100 then return amount,'Hunger' end
        if scale=='0–1' and amount<=1 then return amount*100,'Hunger' end
    end
    local gui=me:FindFirstChildOfClass('PlayerGui')
    local bar=gui and gui:FindFirstChild('Hunger',true)
    if bar then
        local text=bar:IsA('TextLabel') and bar or bar:FindFirstChildWhichIsA('TextLabel',true)
        local pct=text and tonumber(text.Text:match('(%d+%.?%d*)%s*%%'))
        if pct and pct<=100 then return pct,'HUD' end
    end
    local hungry=me:GetAttribute('Hungry')
    if type(hungry)~='boolean' then hungry=ch:GetAttribute('Hungry') end
    if type(hungry)=='boolean' then return hungry and 0 or 100,'Hungry' end
    return nil,number(amount) and ('Hunger = '..amount..' · выбери шкалу') or 'Сытость недоступна · выбери HP или таймер'
end
function AutoEat.new(api,allowed)
    local s,ctx=api.state,api.window
    local input=game:GetService('UserInputService')
    local me=game:GetService('Players').LocalPlayer
    local ui=ctx.ui
    local p=ui:section(ctx:tab('Тактика'),'AUTO EAT  /  ЕДА')
    ui:toggle(p,'Использовать еду','autoEat')
    ui:dropdown(p,'Условие','eatMode',{'Сытость','HP','Таймер'})
    ui:slider(p,'При значении до, %','eatBelow',5,95,5)
    ui:dropdown(p,'Шкала без MaxHunger','eatScale',{'Авто','0–100','0–1'})
    ui:slider(p,'Интервал таймера, с','eatInterval',15,600,5)
    ui:toggle(p,'Пауза во время боя','eatPause')
    for _,slot in ipairs(slots) do ui:toggle(p,'Использовать '..slot[1],'eat'..slot[1]) end
    local hint=ui:label(p,'Положи еду только в выбранные слоты. По одному нажатию за раз. Режим HP учитывает любое восстановление здоровья.',12)
    hint.TextWrapped=true;hint.AutomaticSize=Enum.AutomaticSize.Y
    local info=ui:label(p,'Выключено',13)
    info.TextWrapped=true;info.AutomaticSize=Enum.AutomaticSize.Y
    local self={alive=true}
    local nextSlot,attempts,readyAt,quietAt,poll=1,0,0,0,0
    local held,upAt,retries,broken,previous,avatar,last,baseline,source,transferring
    local function lift()
        if not held then return end
        local ok,res=pcall(keyrelease,held)
        if ok and res~=false then held=nil;return end
        retries+=1
        if retries>=3 then held=nil;broken=true;info.Text='Ошибка отпускания · отпусти '..last..' вручную' end
    end
    local function release()
        for _=1,3 do if held then lift() end end
    end
    local function reset()
        release()
        attempts,baseline,source,previous,nextSlot=0,nil,nil,nil,1
        readyAt=os.clock()+(s:get('eatMode')=='Таймер' and s:get('eatInterval') or 1)
        if not broken then last=nil end
    end
    local function reserved(name)
        for k,val in pairs(s.values) do
            if val==name and (k=='hotkey' or k:sub(1,5)=='bind_') then return true end
        end
        return false
    end
    local function modified()
        return input:IsKeyDown(keys.LeftAlt) or input:IsKeyDown(keys.RightAlt)
            or input:IsKeyDown(keys.LeftControl) or input:IsKeyDown(keys.RightControl)
            or input:IsKeyDown(keys.LeftShift) or input:IsKeyDown(keys.RightShift)
    end
    local function pick()
        local count,chosen=0,nil
        for i=0,#slots-1 do
            local j=(nextSlot+i-1)%#slots+1
            local name=slots[j][1]
            if s:get('eat'..name) and not reserved(name) then
                count+=1;chosen=chosen or j
            end
        end
        return chosen,count
    end
    local function update(now)
        if not s:get('autoEat') then info.Text='Выключено';return end
        if broken or transferring then return end
        local ch=me.Character
        local h=ch and ch:FindFirstChildOfClass('Humanoid')
        if not h or h.Health<=0 or h.MaxHealth<=0 then info.Text='Ожидание персонажа';return end
        if ch~=avatar then avatar=ch;reset() end
        local mode=s:get('eatMode')
        local tools=api.tools
        if (previous and previous>h.Health) or ch:GetAttribute('DealtDamage')==true
            or (tools and tools.duel and tools.duel.threat) or me:GetAttribute('InCombat')==true or ch:GetAttribute('InCombat')==true then
            quietAt=now+5
        end
        previous=h.Health
        local value,origin
        if mode=='Сытость' then
            value,origin=AutoEat.read(me,ch,s:get('eatScale'))
            if not value then info.Text=origin;return end
        elseif mode=='HP' then value,origin=h.Health*100/h.MaxHealth,'HP' end
        local prefix=mode=='Таймер' and 'Таймер' or origin=='Hungry' and (value==0 and 'Голод' or 'Нет голода') or string.format('%s %.0f%%',origin,value)
        if last then prefix..=' · последнее нажатие '..last end
        if value and (value>s:get('eatBelow') or (baseline and source==origin and value>baseline)) then
            if baseline then readyAt=now+15 end
            attempts,baseline=0,nil
            if value>s:get('eatBelow') then info.Text=prefix;return end
        end
        local index,count=pick()
        if not index then info.Text='Нет свободных слотов · проверь бинды';return end
        if type(keypress)~='function' or type(keyrelease)~='function' then info.Text='Ввод недоступен';return end
        if now<readyAt then info.Text=prefix..' · пауза '..math.ceil(readyAt-now)..' с';return end
        if attempts>=count then
            attempts,baseline=0,nil;readyAt=now+60
            info.Text=prefix..' · нет роста, пауза 60 с';return
        end
        if s:get('eatPause') and now<quietAt then info.Text=prefix..' · пауза после боя';return end
        info.Text=prefix..' · далее '..slots[index][1]
        if not allowed() or s:get('freeCam') or ch:GetAttribute('busy') or ch:GetAttribute('KnockedDown')
            or ch:GetAttribute('Grabbed') or ch:GetAttribute('Held') or input:IsKeyDown(keys.F) or input:IsKeyDown(keys.Q)
            or input:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then return end
        for _,slot in ipairs(slots) do if input:IsKeyDown(keys[slot[1]]) then return end end
        local name,code=slots[index][1],slots[index][2]
        if modified() or me.Character~=ch or h.Health<=0 then return end
        local ok,result=pcall(keypress,code)
        if not ok or result==false then
            if input:IsKeyDown(keys[name]) then held,retries,last=code,0,name;release() end
            readyAt=now+5;info.Text='Не удалось нажать '..name;return
        end
        held,upAt,retries,last=code,now+.055,0,name
        nextSlot=index%#slots+1
        if value then
            attempts+=1;baseline,source=value,origin;readyAt=now+5
        else readyAt=now+s:get('eatInterval') end
    end
    s:subscribe(function(k)
        if k=='autoEat' or k:sub(1,3)=='eat' then reset() end
    end)
    ctx:connect(input.WindowFocusReleased,release)
    ctx:connect(input.InputEnded,function(i)
        if broken and last and i.KeyCode==keys[last] then broken=false;reset() end
    end)
    ctx:connect(me.CharacterRemoving,function() avatar=nil;reset() end)
    ctx:connect(me.OnTeleport,function(stage)
        transferring=stage~=Enum.TeleportState.Failed
        reset()
    end)
    ctx:connect(game:GetService('RunService').Heartbeat,function()
        if not self.alive then return end
        local now=os.clock()
        if held and (now>=upAt or modified() or not allowed()) then lift() end
        if now<poll or held then return end
        poll=now+.25
        update(now)
    end)
    function self:stop() self.alive=false;release() end
    return self
end
return AutoEat
end
modules['Assist'] = function()
local Assist={}
-- Accept only explicit boolean evidence. Absent flags and numeric values
-- have no assumed meaning across builds.
function Assist.parryFlags(canParry,ready,cooldown)
    if cooldown==true then return 'q_f_cooldown' end
    if canParry==false or ready==false then return 'q_f_disabled' end
end
local function parryAttributes(o)
    return Assist.parryFlags(o:GetAttribute('CanParry'),o:GetAttribute('ParryReady'),o:GetAttribute('ParryCooldown'))
end
local function entityParryFlags(module)
    local entity=module.Entity
    if type(entity)=='table' then
        return Assist.parryFlags(rawget(entity,'CanParry'),rawget(entity,'ParryReady'),rawget(entity,'ParryCooldown'))
    end
end
function Assist.healthWanted(active,hp,energy,efficiency,low,high,reserve)
    if energy<=reserve then return false end
    if active then return hp<math.max(low+1,high) end
    return hp<=low and (efficiency==nil or efficiency>0)
end
function Assist.new(api)
    local s,ctx,ui=api.state,api.window,api.window.ui
    local players=game:GetService('Players'); local me=players.LocalPlayer
    local rs=game:GetService('ReplicatedStorage'); local input=game:GetService('UserInputService')
    local guiService=game:GetService('GuiService'); local run=game:GetService('RunService')
    local self={alive=true,held={},lastSkill={},status='Готово',staffSeen={},pending={},stats={skills=0,chants=0,requests=0}}
    local titan=rs:FindFirstChild('Titan'); local remotes=titan and titan:FindFirstChild('Remotes')
    local supported=game.GameId==10771959469 and game.PlaceId==92364864530407
    local function loadModule(parent,name)
        local o=parent and parent:FindFirstChild(name); if not o then return end
        local ok,m=pcall(require,o); if ok then return m end
    end
    local replicator,replicatorSource,nextResolve,resolving=nil,nil,0,false
    local function resolveCooldowns()
        if resolving or os.clock()<nextResolve then return end
        nextResolve=os.clock()+1
        local entity=rs:FindFirstChild('Entity')
        local parent=entity and entity:FindFirstChild('Replicators')
        if not parent then return end
        resolving=true
        task.spawn(function()
            local source=parent:FindFirstChild('EntityReplicator')
            local module=source and loadModule(parent,'EntityReplicator')
            if self.alive and source and source.Parent==parent then
                replicator,replicatorSource=module,source
            end
            resolving=false
        end)
    end
    resolveCooldowns()
    local items=loadModule(titan,'Items'); local buffs=loadModule(titan,'GearBuffs')
    local craft=loadModule(titan,'Crafting')
    local function status(msg) self.status=msg; self.statusAt=os.clock() end
    local function notify(msg)
        status(msg); ctx.notice=msg; ctx.noticeUntil=os.clock()+8
        pcall(function() game:GetService('StarterGui'):SetCore('SendNotification',{Title='CALAMITY / OBSIDIAN',Text=msg,Duration=7}) end)
    end
    local p=ctx:tab('Инвентарь'); 
    local chant=ui:section(ctx:tab('Тактика'),'CLASH / VEIL')
    ui:toggle(chant,'Auto clash','autoClash'); ui:hotkey(chant,'Клавиша clash','bind_autoClash')
    ui:toggle(chant,'Auto veil chant','autoVeilChant'); ui:hotkey(chant,'Клавиша veil','bind_autoVeilChant'); ui:slider(chant,'Задержка клавиши, мс','chantDelay',80,500,10)
    local heal=ui:section(ctx:tab('Тактика'),'ВОССТАНОВЛЕНИЕ')
    ui:toggle(heal,'Автолечение','autoHeal'); ui:hotkey(heal,'Клавиша автолечения','bind_autoHeal')
    ui:slider(heal,'Лечить ниже HP %','healBelow',5,95,5); ui:slider(heal,'Лечить до HP %','healUntil',10,100,5)
    ui:toggle(heal,'Reversed Cursed Technique','autoRCT'); ui:slider(heal,'Остаток энергии %','rctEnergy',0,90,5)
    local info=ui:label(heal,'RCT · жду данные персонажа',12); info.TextWrapped=true; info.Size=UDim2.new(1,0,0,44)
    local gear=ui:section(p,'ЭКИПИРОВКА')
    ui:toggle(gear,'Подбирать лучшую экипировку','bestGear'); ui:dropdown(gear,'Основная характеристика','gearStat',{'Strength','Defense','Agility','Intelligence','Output','Barrier','Reserves'})
    local inv=ui:section(p,'БАНК')
    ui:input(inv,'ID предметов через запятую','bankItems'); ui:toggle(inv,'Складывать при заполнении','autoBank'); ui:slider(inv,'Свободных слотов не более','bankFree',0,20,1); ui:slider(inv,'Оставлять каждого','bankKeep',0,100,1)
    local craftUI=ui:section(p,'РАСХОДНИКИ')
    ui:toggle(craftUI,'Крафт бинтов из травы','autoBandages'); ui:slider(craftUI,'Минимальный запас бинтов','bandageStock',0,30,1)
    local invInfo=ui:label(craftUI,'',12); invInfo.Size=UDim2.new(1,0,0,32)
    local staff=ui:section(ctx:tab('Серверы'),'ПЕРСОНАЛ')
    ui:toggle(staff,'Уведомлять о персонале группы','staffNotify'); local staffInfo=ui:label(staff,'Группа 819859458 · ранг от 199',12)
    local focused=true; ctx:connect(input.WindowFocusReleased,function() focused=false end); ctx:connect(input.WindowFocused,function() focused=true end)
    local function allowed()
        return self.alive and supported and focused and not ctx.window.Visible and not ctx.captureKey and not input:GetFocusedTextBox() and not guiService.MenuIsOpen and not me:GetAttribute('InMenu') and not me:GetAttribute('InDialogue')
    end
    self.food=import('AutoEat').new(api,allowed)
    local function character() local ch=me.Character; local h=ch and ch:FindFirstChildOfClass('Humanoid'); if h and h.Health>0 then return ch,h end end
    function self:parryRestriction()
        local ch=me.Character
        if not supported or not ch then return end
        local reason=parryAttributes(ch) or parryAttributes(me)
        if reason then return reason end
        if replicator and replicatorSource and replicatorSource:IsDescendantOf(rs) then
            local ok,value=pcall(entityParryFlags,replicator)
            if ok then return value end
        else
            resolveCooldowns()
        end
    end
    local function cooling(name)
        if not replicator or not replicatorSource or not replicatorSource:IsDescendantOf(rs) then
            resolveCooldowns()
            return nil
        end
        local ok,v=pcall(function() return replicator.Entity[name] end)
        if ok then return v~=nil and v~=false end
        resolveCooldowns()
        return nil
    end
    local function findTool(name)
        local ch=me.Character; local bp=me:FindFirstChildOfClass('Backpack')
        local tool=(ch and ch:FindFirstChild(name)) or (bp and bp:FindFirstChild(name))
        return tool and tool:IsA('Tool') and tool:GetAttribute('TitanSkill')==true and tool or nil
    end
    function self:inspectSkill(name)
        local tool=findTool(name)
        local ok,list=pcall(game:GetService('HttpService').JSONDecode,game:GetService('HttpService'),me:GetAttribute('SkillList') or '[]')
        local known=false; if ok and type(list)=='table' then for _,skill in ipairs(list) do if skill.name==name and not skill.locked then known=true;break end end end
        return tool,known
    end
    local staging=false; local lastStage={}
    local function stageSkill(name)
        local _,known=self:inspectSkill(name); if staging or not known or not allowed() or os.clock()-(lastStage[name] or -100)<3 then return false end
        local remote=remotes and remotes:FindFirstChild('SetHotbar'); if not remote or not remote:IsA('RemoteFunction') then return false end
        local http=game:GetService('HttpService'); local attr='Hotbar2'; local barIndex=2
        if me:GetAttribute('BarNow')==2 then attr='Hotbar';barIndex=1 end
        local raw=me:GetAttribute(attr); local ok,original=pcall(http.JSONDecode,http,raw or '[]'); if not ok or type(original)~='table' then return false end
        local n=tonumber(me:GetAttribute('HotbarSlots')); if not n or n<1 or n>9 then return false end
        local modified=table.clone(original); local slot=n
        for i=1,n do if not modified[i] or modified[i]=='' then slot=i; break end end
        if table.find(modified,name) then return false end
        for i=1,n do if modified[i]==nil then modified[i]='' end end; modified[slot]=name
        local function sameBar()
            local success,v=pcall(http.JSONDecode,http,me:GetAttribute(attr) or '[]'); if not success or type(v)~='table' then return false end
            for i=1,n do if (v[i] or '')~=(modified[i] or '') then return false end end; return true
        end
        staging=true; lastStage[name]=os.clock()
        
        task.spawn(function()
            local success,result=pcall(remote.InvokeServer,remote,modified,barIndex==2 and 2 or nil)
            if success and result==true then
                local limit=os.clock()+1.5
                repeat task.wait(.03) until findTool(name) or os.clock()>=limit or not self.alive
                -- Only the live scheduler may cast. HP, energy or the target can
                -- change during the asynchronous hotbar update.
                if self.alive and sameBar() then task.wait(.65) end
                if sameBar() then local restored,accepted=pcall(remote.InvokeServer,remote,original,barIndex==2 and 2 or nil); if not restored or accepted~=true then status('Не удалось восстановить хотбар · проверь вручную') end end
            end
            staging=false
        end)
        return false -- Never count asynchronous slot assignment as a successful cast.
    end
    local function useSkill(ch,h,tool,name)
        if not allowed() or me.Character~=ch or h.Health<=0 or ch:GetAttribute('busy') then return false,'busy' end
        local equipped=tool.Parent==ch
        if equipped and name=='Counter Kick' then return false,'equipped' end
        if not tool.Parent or (not equipped and tool.Parent~=me:FindFirstChildOfClass('Backpack')) then return false,'missing_tool' end
        self.lastSkill[name]=os.clock()
        local ok=pcall(function()
            if equipped then h:UnequipTools() else h:EquipTool(tool) end
        end)
        if not ok or (tool.Parent==ch)==equipped then return false,'equip_failed' end
        self.stats.skills+=1
        return true
    end
    local function tap(vk,key,duration)
        if not allowed() or type(keypress)~='function' or type(keyrelease)~='function' or input:IsKeyDown(key) or self.held[vk] then return false end
        local ok,result=pcall(keypress,vk); if not ok or result==false then return false end
        self.held[vk]=true; task.delay(duration,function() if self.held[vk] then pcall(keyrelease,vk); self.held[vk]=nil end end); return true
    end
    function self:burstReady()
        local ch,h=character()
        if not h or h.Health<=0 or not allowed() then return false,'unavailable' end
        local cd=cooling('BurstCooldown')
        if cd~=false then return false,cd and 'cooldown' or 'unknown_cooldown' end
        local tool=findTool('Burst')
        if not tool then return false,'missing_tool' end
        if tool.Parent==ch then return false,'already_equipped' end
        if os.clock()-(self.lastSkill.Burst or -100)<.8 then return false,'retry_delay' end
        if ch:GetAttribute('Held') or ch:GetAttribute('Grabbed') or ch:GetAttribute('KnockedDown') then return false,'restrained' end
        return true,nil,ch,h,tool
    end
    function self:tryBurst()
        local can,why,ch,h,tool=self:burstReady()
        if not can then return false,why end
        local ok=pcall(h.EquipTool,h,tool)
        if not ok or tool.Parent~=ch then return false,'equip_failed' end
        self.lastSkill.Burst=os.clock()
        self.stats.skills+=1
        return true,'equipped'
    end
    local nextKickStage=0
    function self:tryKick(left,lead)
        local ch,h=character()
        if not h or not allowed() then return false,'unavailable' end
        if ch:GetAttribute('busy') then return false,'busy' end
        if ch:GetAttribute('Held') or ch:GetAttribute('Grabbed') or ch:GetAttribute('KnockedDown') then return false,'restrained' end
        if self.rctPending and self.rctPending.ch==ch and os.clock()-(self.lastSkill['Reversed Cursed Technique'] or -100)<.2 then return false,'rct_pending' end
        if os.clock()-(self.lastSkill['Counter Kick'] or -100)<.8 then return false,'retry_delay' end
        local cd=cooling('CounterKickCooldown')
        if cd~=false then return false,cd and 'cooldown' or 'unknown_cooldown' end
        local tool=findTool('Counter Kick')
        if not tool then
            if os.clock()>=nextKickStage then nextKickStage=os.clock()+.4; stageSkill('Counter Kick') end
            return false,'missing_tool'
        end
        if tool.Parent==ch then return false,'equipped' end
        if left>lead then return 'wait' end
        return useSkill(ch,h,tool,'Counter Kick')
    end
    local chantSerial=0
    for _,spec in ipairs({{'ClashChant','autoClash'},{'VeilChant','autoVeilChant'}}) do
        local remote=remotes and remotes:FindFirstChild(spec[1]); local setting=spec[2]
        if remote and remote:IsA('RemoteEvent') then ctx:connect(remote.OnClientEvent,function(token,letters,deadline)
            if type(token)~='string' then return end; chantSerial+=1; local serial=chantSerial
            if not s:get(setting) or not allowed() or type(letters)~='table' or #letters==0 or #letters>12 or type(deadline)~='number' then return end
            local sequence={}; for _,letter in ipairs(letters) do if type(letter)~='string' or not letter:match('^[A-Z]$') or not Enum.KeyCode[letter] then return end; table.insert(sequence,letter) end
            task.spawn(function()
                for _,letter in ipairs(sequence) do task.wait(s:get('chantDelay')/1000); if serial~=chantSerial or not s:get(setting) or not allowed() then return end
                    if not tap(letter:byte(),Enum.KeyCode[letter],.035) then return end; self.stats.chants+=1
                end
            end)
        end) end
    end
    local function counts() local bag=me:FindFirstChild('Inventory'); return bag and bag:GetAttributes() or {} end
    local busy=false
    local function request(name,...)
        if name=='UseItem' then
            local id=...
            if type(id)~='string' or id:lower():find('bandage',1,true) then return false end
            local d=items and items.Get and items.Get(id)
            if not d or not (d.Kind=='Shirt' or d.Kind=='Pants' or d.Kind=='Accessory') or not (d.Use and d.Use.Wear) then return false end
        end
        if busy or not self.alive or not supported then return false end
        local remote=remotes and remotes:FindFirstChild(name); if not remote or not remote:IsA('RemoteFunction') then status('Нет '..name); return false end
        local args=table.pack(...); busy=true
        task.spawn(function() local ok,result,why=pcall(remote.InvokeServer,remote,table.unpack(args,1,args.n)); busy=false; if not self.alive then return end
            self.stats.requests+=1; local accepted=ok and (result==true or type(result)=='table' and result.Ok==true); status(name..(accepted and ' · выполнено' or ' · отказ: '..tostring(ok and (type(result)=='table' and result.Why or why) or result)))
        end); return true
    end
    local function item(id) return items and items.Get and items.Get(id) end
    local function listBank() local result={} local seen={} for id in s:get('bankItems'):gmatch('[%w_]+') do if not seen[id] and item(id) then seen[id]=true; result[#result+1]=id end end return result end
    local queue={}
    ui:button(inv,'Положить выбранное в банк',function() for _,id in ipairs(listBank()) do table.insert(queue,{'put',id}) end end)
    ui:button(inv,'Забрать выбранное из банка',function() for _,id in ipairs(listBank()) do table.insert(queue,{'take',id}) end end)
    local function score(id) local ok,v=pcall(function() return buffs.For(me,id) end); return ok and type(v)=='table' and (tonumber(v[s:get('gearStat')]) or 0) or 0 end
    local function bestGear(bag)
        if not (items and buffs and buffs.WornIds and buffs.For) then return end
        local worn=buffs.WornIds(me); if type(worn)~='table' then return end
        local slots={Shirt={},Pants={},Accessory={}}
        for id,n in pairs(bag) do local d=type(n)=='number' and n>0 and item(id); if d and slots[d.Kind] and d.Use and d.Use.Wear then table.insert(slots[d.Kind],id) end end
        local function sort(t) table.sort(t,function(a,b) local x,y=score(a),score(b); return x==y and a<b or x>y end) end
        for _,kind in ipairs({'Shirt','Pants','Accessory'}) do sort(slots[kind]) end
        for _,spec in ipairs({{'Shirt','shirt'},{'Pants','pants'}}) do local id=slots[spec[1]][1]; if id and id~=worn[spec[2]] and score(id)>score(worn[spec[2]] or '') then return request('UseItem',id) end end
        -- Accessory slots have a game-side replacement policy; only fill empty slots automatically.
        local equipped=worn.gear or {}; if #equipped<3 then for _,id in ipairs(slots.Accessory) do if not table.find(equipped,id) and score(id)>0 then return request('UseItem',id) end end end
    end
    local function inspectStaff(p)
        if not self.alive or not s:get('staffNotify') or self.staffSeen[p.UserId] then return end
        self.staffSeen[p.UserId]=true
        task.spawn(function() local ok,rank=pcall(function() return p:GetRankInGroup(819859458) end); if self.alive and s:get('staffNotify') and p.Parent==players then if ok and rank>=199 then notify('Персонал: '..p.Name..' · ранг '..rank) elseif not ok then self.staffSeen[p.UserId]=nil end end end)
    end
    ctx:connect(players.PlayerAdded,inspectStaff); ctx:connect(players.PlayerRemoving,function(p) self.staffSeen[p.UserId]=nil end)
    s:subscribe(function(k) if k=='staffNotify' and s:get(k) then table.clear(self.staffSeen); for _,p in ipairs(players:GetPlayers()) do inspectStaff(p) end end end)
    if s:get('staffNotify') then for _,p in ipairs(players:GetPlayers()) do inspectStaff(p) end end
    local rctName='Reversed Cursed Technique'
    local rctLabels={
        off='выключено автолечение',disabled='выключена техника',ready='ожидание порога HP',
        energy='достигнут резерв энергии',no_energy='нет данных об энергии',efficiency='эффективность равна нулю',
        active='лечение активно',started='запуск подтверждён',stopped='остановка подтверждена',
        busy='персонаж занят',defense='сначала защита',cooldown='перезарядка',unknown_cooldown='ожидание данных о перезарядке',
        missing_tool='ожидание навыка на панели',start_request='ожидание запуска',stop_request='ожидание остановки',
        timeout='нет подтверждения, повторная проверка',equip_failed='не удалось переключить навык',
        retry='ожидание повторной попытки',restrained='персонаж обездвижен',invalid_hp='нет данных о здоровье',
        reset_tool='снят оставшийся в руке навык',waiting='ожидание персонажа',
    }
    local function number(value)
        local v=tonumber(value)
        if v and v==v and math.abs(v)<math.huge then return v end
    end
    local rctCharacter,lastStageCheck,retryAt,failures=nil,nil,0,0
    local function updateRCT(ch,h,now)
        if ch~=rctCharacter then
            rctCharacter=ch;self.rctPending=nil;self.lastSkill[rctName]=nil;lastStageCheck=nil;retryAt=0;failures=0
        end
        local active=ch and ch:GetAttribute('ReversedCursed')==true or false
        local hp=h and number(h.MaxHealth) and h.MaxHealth>0 and number(h.Health) and h.Health/h.MaxHealth*100 or nil
        local maxEnergy=number(me:GetAttribute('MaxCursedEnergy'))
        local current=number(me:GetAttribute('CursedEnergy'))
        local energy=maxEnergy and maxEnergy>0 and current and current/maxEnergy*100 or nil
        local efficiency=number(me:GetAttribute('RCTEfficiency'))
        local function report(reason)
            if self.rctReason~=reason then
                self.rctReason=reason
                info.Text='RCT · '..rctLabels[reason]
            end
            local recorder=api.tools and api.tools.recorder
            if recorder then recorder:rct(reason,active,hp,energy,efficiency) end
        end
        if not s:get('autoHeal') then self.rctPending=nil;return report('off') end
        if not s:get('autoRCT') then self.rctPending=nil;return report('disabled') end
        if not ch then return report('waiting') end
        if not hp then return report('invalid_hp') end
        local pending=self.rctPending
        if pending then
            if pending.wanted==active then
                self.rctPending=nil
                self.lastSkill[rctName]=nil;retryAt=0;failures=0
                report(active and 'started' or 'stopped')
            elseif now<pending.untilTime then
                return report(pending.wanted and 'start_request' or 'stop_request')
            else
                self.rctPending=nil
                failures=math.min(failures+1,4)
                retryAt=now+(failures-1)*.8
                report('timeout')
            end
        end
        local low,high,reserve=s:get('healBelow'),s:get('healUntil'),s:get('rctEnergy')
        if not energy and not (active and hp>=math.max(low+1,high)) then return report('no_energy') end
        local wanted=Assist.healthWanted(active,hp,energy or 0,efficiency,low,high,reserve)
        if wanted==active then
            retryAt=0;failures=0
            if active then return report('active') end
            if hp>low then return report('ready') end
            if energy<=reserve then return report('energy') end
            return report('efficiency')
        end
        if not allowed() then return end
        if ch:GetAttribute('busy') then return report('busy') end
        if ch:GetAttribute('Held') or ch:GetAttribute('Grabbed') or ch:GetAttribute('KnockedDown') then return report('restrained') end
        if api.tools and api.tools:defending(now) then return report('defense') end
        if now<retryAt or now-(self.lastSkill[rctName] or -100)<.8 then return report('retry') end
        if wanted then
            local cd=cooling('ReversedCursedTechniqueCooldown')
            if cd~=false then return report(cd and 'cooldown' or 'unknown_cooldown') end
        end
        -- A missing efficiency attribute is inconclusive. Still require an
        -- actual TitanSkill tool or a learned, unlocked skill for staging.
        local tool=findTool(rctName)
        if not tool then
            if not lastStageCheck or now-lastStageCheck>=1 then lastStageCheck=now;stageSkill(rctName) end
            return report('missing_tool')
        end
        local equipped=tool.Parent==ch
        local sent,reason=useSkill(ch,h,tool,rctName)
        if not sent then return report(reason) end
        if equipped and wanted then return report('reset_tool') end
        self.rctPending={ch=ch,wanted=wanted,untilTime=now+.8}
        report(wanted and 'start_request' or 'stop_request')
    end
    local lastPoll,lastInventory=0,0
    ctx:connect(run.Heartbeat,function()
        if not self.alive then return end; local now=os.clock(); if now-lastPoll<.2 then return end; lastPoll=now
        invInfo.Text=self.status
        local ch,h=character()
        updateRCT(ch,h,now)
        if not ch then return end
        if now-lastInventory<1.5 or busy then return end; lastInventory=now
        if not supported or not allowed() then return end
        local bag=counts()
        if s:get('autoBandages') and (bag.bandage or 0)<s:get('bandageStock') and (bag.herbs or 0)>=4 and (tonumber(me:GetAttribute('Yen')) or 0)>=50 then request('Crafting','make','bandage',1); return end
        if #queue>0 then local q=table.remove(queue,1); local amount=q[1]=='put' and math.max(0,(bag[q[2]] or 0)-s:get('bankKeep')) or 1; if amount>0 then request('Bank',q[1],q[2],amount) end; return end
        if s:get('autoBank') and items then local used=0; for id,n in pairs(bag) do local d=type(n)=='number' and n>0 and item(id); if d then used+=math.ceil(n/math.max(1,tonumber(d.Stack) or 1)) end end
            if (tonumber(me:GetAttribute('InventorySlots')) or math.huge)-used<=s:get('bankFree') then for _,id in ipairs(listBank()) do local n=(bag[id] or 0)-s:get('bankKeep'); if n>0 then request('Bank','put',id,n); return end end end end
        if s:get('bestGear') then pcall(bestGear,bag) end
    end)
    function self:stop() self.alive=false; self.food:stop(); chantSerial+=1; for vk in pairs(self.held) do pcall(keyrelease,vk) end; table.clear(self.held); table.clear(queue) end
    return self
end
return Assist

end
modules['Servers'] = function()
local Servers={}
local regions={['Все']='*',['Европа']='EU',['Северная Америка']='NA',['Южная Америка']='SA',['Азия']='AS',['Океания']='OC',['Ближний Восток']='ME',['Африка']='AF'}
function Servers.pick(data,region,job,buttons)
    local best
    for _,s in ipairs(data.Servers) do
        if s.Private==false and not s.Here and s.Job~=job and type(s.Job)=='string' and #s.Job>0
            and s.Mode==data.Mode and (region=='*' or s.Region==region)
            and type(s.Players)=='number' and type(s.Max)=='number' and s.Players>=0 and s.Players<s.Max
            and buttons[s.Code] and type(s.Code)=='string' and #s.Code>0 and (not best or s.Players<best.Players) then best=s end
    end
    return best
end
function Servers.buttons(rows)
    local buttons={}
    for _,row in ipairs(rows:GetChildren()) do
        local join=row:FindFirstChild('Join',true)
        if join and join.Active and join.Visible and row.Visible then
            for _,label in ipairs(row:GetChildren()) do
                if label:IsA('TextLabel') then
                    local code=label.Text:match('^(%x%x%x%x%x%x)%s')
                    if code then buttons[code]=buttons[code]==nil and join or false end
                end
            end
        end
    end
    return buttons
end
function Servers.mount(api,ui,page)
    local box=ui:section(page,'Серверы')
    ui:dropdown(box,'Регион','serverRegion',{'Все','Европа','Северная Америка','Южная Америка','Азия','Океания','Ближний Восток','Африка'})
    local button,busy
    button=ui:button(box,'Перейти на самый пустой сервер',function()
        if busy then return end
        busy=true
        button.Text='Поиск…'
        local region=regions[api.state:get('serverRegion')]
        local connection,opened,menu
        local ok,msg=pcall(function()
            local remote=game.ReplicatedStorage.Titan.Remotes.Servers
            local data
            connection=remote.OnClientEvent:Connect(function(kind,value)
                if kind=='list' and type(value)=='table' and type(value.Servers)=='table' then data=value end
            end)
            local gui=game.Players.LocalPlayer.PlayerGui
            menu=gui.ServerList
            opened=not menu.Enabled
            if opened then firesignal(gui.ServerStrip.Root.Strip.ServersButton.Activated)
            else firesignal(menu:FindFirstChild('Refresh',true).Activated) end
            local untilTime=os.clock()+8
            repeat task.wait(.1) until data or not api.alive or os.clock()>untilTime
            if not data then return 'Нет ответа от игры' end
            task.wait(.2)
            local buttons=Servers.buttons(menu:FindFirstChild('Rows',true))
            local best=Servers.pick(data,region,game.JobId,buttons)
            if not best then return 'Нет подходящих серверов' end
            
            local join=buttons[best.Code]
            if not join or not join.Active then return 'Сервер недоступен' end
            if not api.alive or region~=regions[api.state:get('serverRegion')] then return 'Поиск отменён' end
            firesignal(join.Activated) opened=false
            return string.format('Запрошен переход · %s · %d/%d',best.Code,best.Players,best.Max)
        end)
        if connection then connection:Disconnect() end
        if opened and menu.Enabled then pcall(function() firesignal(menu:FindFirstChild('Close',true).Activated) end) end
        if not api.alive then return end
        if not ok then warn('[Servers]',msg) end
        button.Text=ok and msg or 'Ошибка поиска'
        task.wait(4)
        busy=false
        if api.alive then button.Text='Перейти на самый пустой сервер' end
    end)
end
return Servers

end
modules['Transfer'] = function()
local Transfer={}
-- The destination VM may run the queue before Players.LocalPlayer is ready.
Transfer.source=[=[
if not game:IsLoaded() then game.Loaded:Wait() end
if game.GameId~=10771959469 then return end
local players=game:GetService('Players')
local limit=os.clock()+30
while not players.LocalPlayer and os.clock()<limit do task.wait(.1) end
if not players.LocalPlayer or not players.LocalPlayer:WaitForChild('PlayerGui',20) then return end
local env=(getgenv and getgenv()) or _G
local function running()
    local api=env.CalamityObsidian
    return api and api.alive and api.job==game.JobId
end
if running() or env.ObsidianStarting==game.JobId then return end
env.ObsidianStarting=game.JobId
local ok,err=pcall(function()
    local url='https://raw.githubusercontent.com/Gor1K349/translate/calamity-1.7.0/calamity.lua'
    local fn=assert(loadstring(game:HttpGet(url)))
    if not running() then fn() end
end)
env.ObsidianStarting=nil
if not ok then warn('[CalamityObsidian] Teleport reload failed',err) end
]=]
function Transfer.mount(api,ui,page)
    local state,ctx=api.state,api.window
    local box=ui:section(page,'ПЕРЕХОД МЕЖДУ СЕРВЕРАМИ')
    local queue=queue_on_teleport or queueonteleport
    local toggle=ui:toggle(box,'Автозапуск после перехода','autoTeleport')
    local info=ui:label(box,'',13)
    info.TextWrapped=true; info.Size=UDim2.new(1,0,0,40)
    if type(queue)~='function' or game.GameId~=10771959469 then
        info.Text='Автозапуск недоступен. Нужны Calamity и поддержка queue_on_teleport.'
        ui:disabled(toggle,info.Text)
        return
    end
    local queued=false
    local function refresh()
        info.Text=state:get('autoTeleport') and 'При переходе внутри Calamity загрузится версия 1.8.6 из GitHub.' or 'Автозапуск отключён.'
    end
    refresh()
    state:subscribe(function(k) if k=='autoTeleport' then refresh() end end)
    ctx:connect(game:GetService('Players').LocalPlayer.OnTeleport,function(stage)
        if stage==Enum.TeleportState.Failed then queued=false; refresh();return end
        if queued or not api.alive or not state:get('autoTeleport') then return end
        if stage~=Enum.TeleportState.Started and stage~=Enum.TeleportState.InProgress then return end
        queued=true
        local ok,result=pcall(queue,Transfer.source)
        if not ok or result==false then
            queued=false; info.Text='Не удалось поставить автозапуск в очередь.'
            return
        end
        state:save()
        info.Text='Автозапуск готов. Ожидание сервера…'
    end)
end
return Transfer
end
modules['AutoRun'] = function()
local AutoRun={}
local shift=0xA0 -- VK_LSHIFT
local forward=Vector3.new(0,0,-1)
local keys=Enum.KeyCode
function AutoRun.new(api)
    local ctx,s=api.window,api.state
    local ui=ctx.ui
    local input=game:GetService('UserInputService')
    local gui=game:GetService('GuiService')
    local run=game:GetService('RunService')
    local me=game:GetService('Players').LocalPlayer
    local section=ui:section(ctx:tab('Тактика'),'ДВИЖЕНИЕ  /  АВТОРАН')
    local sprint=ui:toggle(section,'Автоспринт при удержании W','autoRun')
    ui:toggle(section,'Бежать вперёд без W','runForward')
    ui:hotkey(section,'Включить или остановить бег','bind_runForward')
    local hint=ui:label(section,'',12)
    hint.TextWrapped=true;hint.Size=UDim2.new(1,0,0,50)
    local name='CalamityObsidianAutoRun'
    local press,lift=keypress,keyrelease
    local available=type(press)=='function' and type(lift)=='function'
    local focused,held,blocked,alive=true,false,false,true
    local transferring=false
    local moving
    local function refresh()
        blocked=false
        for key,value in pairs(s.values) do
            if value=='LeftShift' and (key=='hotkey' or key:sub(1,5)=='bind_') then blocked=true;break end
        end
        if not available then hint.Text='Спринт недоступен без keypress и keyrelease. Доступна ходьба вперёд.'
        elseif blocked then hint.Text='LeftShift занят биндом. Освободи его для спринта. Бег вперёд работает шагом.'
        else hint.Text='Спринт удерживает LeftShift. В режиме без W направляй камеру мышью. Для остановки нажми WASD или повтори бинд.' end
    end
    refresh()
    if not available then ui:disabled(sprint,hint.Text) end
    local function release()
        if not held then return end
        local ok,result=pcall(lift,shift)
        held=not ok or result==false
        if held then
            available=false
            hint.Text='Не удалось отпустить LeftShift. Нажми и отпусти его вручную.'
        end
    end
    local function stopMotion(manual)
        if moving then
            if not manual and moving.Parent then pcall(moving.Move,moving,Vector3.zero,false) end
            moving=nil
        end
        release()
    end
    local function cancel(manual)
        stopMotion(manual)
        if s:get('runForward') then s:set('runForward',false) end
    end
    local function step()
        if not alive or not api.alive then return end
        local auto=s:get('autoRun')
        local continuous=s:get('runForward')
        if not auto and not continuous then
            if held or moving then stopMotion() end
            return
        end
        if not focused or transferring or gui.MenuIsOpen or input:GetFocusedTextBox() or ctx.captureKey or s:get('freeCam')
            or me:GetAttribute('InMenu') or me:GetAttribute('InDialogue') then cancel();return end
        if ctx.window.Visible then
            if moving then cancel() else release() end
            return
        end
        local w=input:IsKeyDown(keys.W)
        local back=input:IsKeyDown(keys.S)
        if continuous and (w or back or input:IsKeyDown(keys.A) or input:IsKeyDown(keys.D)) then
            cancel(true);continuous=false
        end
        if not continuous and (not auto or not w or back) then stopMotion(true);return end
        local ch=me.Character
        local h=ch and ch:FindFirstChildOfClass('Humanoid')
        if not h or h.Health<=0 or h.Sit or h.PlatformStand or ch:GetAttribute('KnockedDown')
            or ch:GetAttribute('Held') or ch:GetAttribute('Grabbed') then cancel();return end
        if input:IsKeyDown(keys.F) or input:IsKeyDown(keys.Q) or ch:GetAttribute('busy') then cancel();return end
        if continuous then
            moving=h
            h:Move(forward,true)
        end
        if blocked or not available then release();return end
        if held or input:IsKeyDown(keys.LeftShift) then return end
        local ok,result=pcall(press,shift)
        held=ok and result~=false
        if not held then available=false;refresh() end
    end
    s:subscribe(function(k)
        if not alive then return end
        if k=='hotkey' or k:sub(1,5)=='bind_' then refresh();if blocked then release() end end
        if k=='freeCam' and s:get(k) then cancel()
        elseif k=='runForward' and not s:get(k) then stopMotion()
        elseif k=='autoRun' and not s:get(k) and not s:get('runForward') then release() end
    end)
    ctx:connect(input.WindowFocusReleased,function() focused=false;cancel() end)
    ctx:connect(input.WindowFocused,function() focused=true end)
    ctx:connect(input.TextBoxFocused,function() cancel() end)
    ctx:connect(me.CharacterRemoving,function() cancel() end)
    ctx:connect(me.OnTeleport,function(stage)
        if stage==Enum.TeleportState.Started or stage==Enum.TeleportState.InProgress then transferring=true;cancel()
        elseif stage==Enum.TeleportState.Failed then transferring=false end
    end)
    run:BindToRenderStep(name,Enum.RenderPriority.Character.Value+1,step)
    return {stop=function()
        if not alive then return end
        alive=false;run:UnbindFromRenderStep(name);cancel()
    end}
end
return AutoRun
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
state:set('recordAttacks',false)
state:set('freeCam',false)
state:set('lockOn',false)
local ctx=Window.new(state)
local selection=Selection.new(state)
local registry=Registry.new(state,ctx,selection)
local esp=ESP.new(state,ctx,registry,selection)
local world=World.new(state,ctx)
local translator=Translate.new(state,ctx)
local api={state=state,window=ctx,registry=registry,esp=esp,world=world,translator=translator,alive=true,job=game.JobId,version='1.8.6'}
api.freeCam=import('FreeCam').new(state,ctx)
api.selection=selection
env.CalamityObsidian=api
function api.stop()
    if not api.alive then return end
    if api.targetPicker then api.targetPicker.close() end
    if api.autoRun then api.autoRun.stop() end
    if api.tools then api.tools:stop() end
    if api.assist then api.assist:stop() end
    if api.lockOn then api.lockOn:stop() end; if api.stream then api.stream:stop() end; api.freeCam.stop(); api.alive=false; state:save(); ctx:destroy(); translator:stop(); world:stop(); esp:stop(); registry:stop()
    if env.CalamityObsidian==api then env.CalamityObsidian=nil end
end
local saveRevision=0
state:subscribe(function()
    saveRevision+=1; local revision=saveRevision
    task.delay(1.5,function() if api.alive and saveRevision==revision then state:save() end end)
end)
local ui=ctx.ui
local function message(t) ctx.notice=tostring(t); ctx.noticeUntil=os.clock()+7; ctx.status.Text='   '..tostring(t) end
local p=ctx:tab('ESP')
local main=ui:section(p,'ESP / ОТОБРАЖЕНИЕ')
ui:toggle(main,'Включить ESP','enabled')
ui:slider(main,'Дальность, studs','distance',0,20000,10)
ui:dropdown(main,'Режим','style',{'Box','Corners','Highlight'})
ui:colorField(main,'Общий цвет','color')
ui:toggle(main,'Цвета по категориям','useCategoryColors')
ui:slider(main,'Толщина 2D-линий','thickness',1,6,1)
ui:slider(main,'Прозрачность заливки','fill',0,1,0.05)
local note=ui:label(main,'Highlight: толщина контура задаётся движком.',12); note.TextColor3=ui.colors.muted
local categories=ui:section(p,'КАТЕГОРИИ')
for _,spec in ipairs({{'Игроки','players'},{'Предметы / ресурсы','items'},{'Квестовые NPC (привязки)','quest'},{'Нейтральные NPC','npc'},{'Агро NPC (KaisenAggro > 0)','hostile'},{'Боссы','bosses'},{'Проклятия / сферы','curses'},{'Места с проклятиями','zones'},{'Святилища','shrines'},{'Входы к боссам','bossGates'}}) do ui:toggle(categories,spec[1],spec[2],true) end
ui:toggle(categories,'Дальние игроки (PartyPos)','farPlayers',true)
api.targetPicker=TargetPicker.new(p,state,ctx,registry,selection)
local typography=ui:section(p,'ПОДПИСИ')
import('Nameplate').controls(ui,typography,state)
ui:toggle(typography,'Имена / ники','names',true)
ui:toggle(typography,'Расстояние','distances',true)
ui:toggle(typography,'Уровень игрока','levels',true)
ui:toggle(typography,'HP: текущее / максимум','health',true)
ui:toggle(typography,'Полоса здоровья','healthBar',true)
ui:slider(main,'Частота обновления ESP, Гц','espHz',10,60,5)
local categoryColors=ui:section(p,'ЦВЕТА КАТЕГОРИЙ')
for _,spec in ipairs({{'Игроки','players'},{'Предметы','items'},{'Квестовые NPC','quest'},{'Нейтральные NPC','npc'},{'Агро NPC','hostile'},{'Боссы','bosses'},{'Проклятия','curses'},{'Зоны','zones'},{'Святилища','shrines'},{'Входы к боссам','bossGates'}}) do
    ui:colorField(categoryColors,spec[1],'espColor_'..spec[2])
end
ui:button(categoryColors,'Восстановить цвета всех категорий',function()
    for _,name in ipairs(State.categories) do
        local key='espColor_'..name;state:set(key,State.defaults[key])
    end
    state:set('useCategoryColors',true)
end)
ui:dropdown(typography,'Шрифт','font',{'Code','Gotham','Arial','SourceSansBold'})
ui:slider(typography,'Размер шрифта','fontSize',10,30,1)
ui:toggle(typography,'Цвет текста = ESP','syncColor',true)
ui:colorField(typography,'Отдельный цвет текста','textColor')
p=ctx:tab('Мир')
local servers=ctx:tab('Серверы')
import('Servers').mount(api,ui,servers)
import('Transfer').mount(api,ui,servers)
local graphics=ui:section(p,'ГРАФИКА')
ui:toggle(graphics,'Fullbright','fullbright')
ui:slider(graphics,'Освещение теней','lightLevel',100,255,5)
local camera=ui:section(p,'КАМЕРА')
ui:toggle(camera,'FreeCam','freeCam')
ui:slider(camera,'Скорость полёта', 'flySpeed',5,250,5)
ui:toggle(camera,'Изменять FOV','fovEnabled')
ui:slider(camera,'Поле зрения, градусы','fov',30,120,1)

api.stream=import('Stream').new(state,ctx,ui,p)
local fog=ui:section(p,'ТУМАН')
ui:dropdown(fog,'Режим','fog',{'Game','Off','Custom'})
ui:slider(fog,'Начало, studs','fogStart',0,10000,10)
ui:slider(fog,'Конец, studs','fogEnd',10,20000,10)
local fogHelp=ui:label(fog,'Custom: FogEnd > FogStart; Atmosphere временно отключается.',12); fogHelp.TextWrapped=true; fogHelp.Size=UDim2.new(1,0,0,36)
api.lockOn=import('LockOn').new(api,ui,ctx:tab('Lock-on'))
p=ctx:tab('Перевод')
local translation=ui:section(p,'EN → RU / ЖИВОЙ ТЕКСТ')
ui:toggle(translation,'Включить перевод','translate')
ui:toggle(translation,'Онлайн-перевод Google','online')
local translationStatus=ui:label(translation,'',13)
task.spawn(function()
    while api.alive do
        local status='Перевод выключен'
        if state:get('translate') then
            status='Словарь EN → RU'
            if state:get('online') then
                status..=translator.lastError and (translator.lastError:find('429',1,true) and ' / Google: лимит 429, пауза 60 с' or ' / Google: ошибка запроса') or (' / Google: в очереди '..#translator.queue)
            end
        end
        translationStatus.Text=status
        task.wait(1)
    end
end)
local privacy=ui:label(translation,'Онлайн: английские строки GUI отправляются Google. Может включать чат. Ввод не читается. Без онлайн работает встроенный словарь.',13)
privacy.TextWrapped=true; privacy.Size=UDim2.new(1,0,0,68)
local translationHelp=ui:label(translation,'Исходный текст восстанавливается при выключении. Разметка сохраняется. Словарь работает и для подсказок действий.',12)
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
    ctx:pruneConnections()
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
api.autoRun=import('AutoRun').new(api)
api.assist=import('Assist').new(api)
api.tools=import('Tools').new(api)
p=ctx:tab('Настройки')
local guiSettings=ui:section(p,'ОКНО И ПРОФИЛЬ')
ui:dropdown(guiSettings,'Вид меню','skin',State.skins)
local skinHint=ui:label(guiSettings,'',13)
local descriptions={
    Obsidian='Боковое меню и тёмная палитра с бордовым акцентом.',
    Graphite='Компактная панель, узкая навигация и плотные строки.',
    Lagoon='Бирюзовая палитра и вкладки сверху.',
    Folio='Светлые панели. Открой «Все разделы» сверху. Две колонки при ширине от 780.',
    Signal='Вкладки внизу. Выбери секцию слева для работы с одной группой настроек.',
}
ui:bind('skin',function() skinHint.Text=descriptions[state:get('skin')] end)
skinHint.TextWrapped=true; skinHint.Size=UDim2.new(1,0,0,48)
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
ctx.onClose=api.stop
ctx:layout()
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
