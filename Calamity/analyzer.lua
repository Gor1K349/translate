-- Calamity client diagnostics v1. Run once, open menus for 60 seconds.
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Http = game:GetService("HttpService")
local player = assert(Players.LocalPlayer, "Client required")
local gui = assert(player:WaitForChild("PlayerGui", 10), "No PlayerGui")
if gui:FindFirstChild("CalamityDiagnostics") then
    warn("Calamity: окно уже открыто")
    return
end
local function create(class,parent,props)
    local inst = Instance.new(class)
    for key,value in pairs(props) do inst[key]=value end
    inst.Parent=parent
    return inst
end
local screen=create("ScreenGui",gui,{Name="CalamityDiagnostics",ResetOnSpawn=false,DisplayOrder=500})
local rgb=Color3.fromRGB
local mint=rgb(99,231,197)
local panel=create("Frame",screen,{Position=UDim2.fromOffset(10,10),
    Size=UDim2.fromOffset(320,222),BackgroundColor3=rgb(19,25,37),BorderSizePixel=0})
create("UICorner",panel,{CornerRadius=UDim.new(0,12)})
create("UIStroke",panel,{Color=rgb(56,73,89)})
local scale=create("UIScale",panel,{})
local function resize()
    scale.Scale=math.min(1,math.max(0.1,(screen.AbsoluteSize.X-20)/320),
        math.max(0.1,(screen.AbsoluteSize.Y-20)/222))
end
screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
resize()
local function line(label,y,h,size,color,button)
    local obj=create(button and "TextButton" or "TextLabel",panel,{
        Position=UDim2.fromOffset(14,y),Size=UDim2.fromOffset(292,h),
        BackgroundTransparency=button and 0 or 1,BackgroundColor3=mint,
        Text=label,TextColor3=color,TextSize=size,TextWrapped=true,
        TextXAlignment=button and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
        Font=Enum.Font.GothamMedium})
    if button then create("UICorner",obj,{CornerRadius=UDim.new(0,8)}) end
    return obj
end
local title=line("CALAMITY   /   Анализатор",6,32,15,mint)
title.Size=UDim2.fromOffset(245,32)
local toggle=line("−",6,32,20,mint,true)
toggle.BackgroundColor3=rgb(37,49,66)
toggle.Position=UDim2.fromOffset(272,6)
toggle.Size=UDim2.fromOffset(34,32)
local status=line("Подготовка…",44,48,14,rgb(237,242,250))
local track=create("Frame",panel,{Position=UDim2.fromOffset(14,99),Size=UDim2.fromOffset(292,4),
    BorderSizePixel=0,BackgroundColor3=rgb(48,60,78)})
local bar=create("Frame",track,{Size=UDim2.fromScale(0,1),BorderSizePixel=0,BackgroundColor3=mint})
local stats=line("",110,52,13,rgb(179,198,220))
local action=line("Начать сбор",170,38,15,rgb(12,32,36),true)
toggle.Activated:Connect(function()
    local show=not status.Visible
    for _,obj in ipairs({status,track,stats,action}) do obj.Visible=show end
    panel.Size=UDim2.fromOffset(320,show and 222 or 44)
    toggle.Text=show and "−" or "+"
end)
local phase="ready"
local stop=false
local remaining=60
local function refreshTitle()
    title.Text="CALAMITY   /   "..(phase=="running" and (remaining.." с") or
        phase=="done" and "Сохранено" or phase=="failed" and "Ошибка" or "Анализатор")
end
local start = os.clock()
local function elapsed() return math.floor((os.clock()-start)*1000) end
local report = {
    schema = 1, placeId = game.PlaceId, universeId = game.GameId,
    placeVersion = game.PlaceVersion, utc = os.time(),
    texts = {}, frames = {}, scene = {}, skipped = {}, errors = 0
}
local function path(obj)
    local parts = {}
    while obj and obj ~= game and obj ~= gui and #parts < 32 do
        local name = obj.Name
        if obj:IsA("Player") then name = "<player>" end
        table.insert(parts, 1, (#name <= 100 and name or "<long name>"))
        obj = obj.Parent
    end
    return table.concat(parts, "/")
end
local function private(obj)
    local p = obj
    while p and p ~= game do
        if p:IsA("TextBox") or p.Name:lower():find("chat",1,true) then return true end
        p = p.Parent
    end
    return false
end
local seen, connections, bytes = {}, {}, 0
local function capture(obj)
    if not obj:IsDescendantOf(game) or private(obj) then return end
    local value = obj.Text
    if not value:find("%a") then return end
    local location = path(obj)
    local key = location.."\0"..value
    if seen[key] then return end
    if #value > 8192 or bytes+#key > 3000000 or #report.texts >= 10000 then
        report.skipped.textLimit = true
        return
    end
    seen[key] = true
    bytes = bytes+#key
    table.insert(report.texts, {ms=elapsed(), path=location, class=obj.ClassName,
        text=value, rich=obj.RichText, visible=obj.Visible, autoLocalize=obj.AutoLocalize})
end
local function guarded(fn, ...)
    local ok, err = pcall(fn, ...)
    if not ok then
        report.errors = report.errors+1
        if report.errors <= 3 then warn(err) end
    end
end
local watched = {}
local function observe(obj)
    if obj:IsDescendantOf(screen) then return end
    if not (obj:IsA("TextLabel") or obj:IsA("TextButton")) or watched[obj] then return end
    if #connections >= 12000 then report.skipped.watchLimit = true return end
    watched[obj] = true
    table.insert(connections, obj:GetPropertyChangedSignal("Text"):Connect(function()
        guarded(capture, obj)
    end))
    capture(obj)
end
local function properties(obj, names)
    local row = {class=obj.ClassName, path=path(obj)}
    for name in names:gmatch("%S+") do
        local ok, v = pcall(function() return obj[name] end)
        if ok and v ~= nil then
            local t = typeof(v)
            if t == "Color3" then row[name] = {v.R,v.G,v.B}
            elseif t == "Vector2" then row[name] = {v.X,v.Y}
            elseif t == "number" or t == "boolean" then row[name] = v
            else row[name] = tostring(v) end
        elseif not ok then report.skipped[obj.ClassName.."."..name] = true end
    end
    return row
end
local effects = {
    Atmosphere="Density Offset Color Decay Glare Haze",
    BloomEffect="Enabled Intensity Size Threshold",
    BlurEffect="Enabled Size",
    ColorCorrectionEffect="Enabled Brightness Contrast Saturation TintColor",
    DepthOfFieldEffect="Enabled FarIntensity FocusDistance InFocusRadius NearIntensity",
    SunRaysEffect="Enabled Intensity Spread",
    Sky="CelestialBodiesShown StarCount SkyboxBk SkyboxDn SkyboxFt SkyboxLf SkyboxRt SkyboxUp"
}
local previous
local function sample()
    local cam = workspace.CurrentCamera
    local frame = {lighting=properties(Lighting,
        "FogStart FogEnd FogColor Brightness Ambient OutdoorAmbient ClockTime GlobalShadows ExposureCompensation EnvironmentDiffuseScale EnvironmentSpecularScale"),
        effects={}}
    if cam then frame.camera = properties(cam,"CameraType FieldOfView FieldOfViewMode DiagonalFieldOfView MaxAxisFieldOfView ViewportSize") end
    for _,root in ipairs({Lighting,cam}) do
        for _,obj in ipairs(root:GetChildren()) do
            local names = effects[obj.ClassName]
            if names then
                if #frame.effects >= 64 then report.skipped.effectLimit=true break end
                table.insert(frame.effects,properties(obj,names))
            end
        end
    end
    local encoded = Http:JSONEncode(frame)
    if encoded ~= previous then
        previous = encoded
        frame.ms = elapsed()
        table.insert(report.frames,frame)
    end
end
local function updateStats()
    stats.Text=string.format("Тексты  %d     Снимки настроек  %d\nОшибки  %d     %s",
        #report.texts,#report.frames,report.errors,
        report.incomplete and "Сбор прерван" or next(report.skipped) and "Есть пропуски" or "")
end
local function run()
    guarded(sample)
    for _,root in ipairs({gui,workspace}) do
        table.insert(connections,root.DescendantAdded:Connect(function(obj) guarded(observe,obj) end))
        local counts = {}
        report.scene[root.ClassName] = counts
        for i,obj in ipairs(root:GetDescendants()) do
            if i > 250000 then report.skipped[root.ClassName.."Limit"]=true break end
            if stop then report.skipped.sceneScan=true return end
            if obj:IsDescendantOf(screen) then continue end
            counts[obj.ClassName]=(counts[obj.ClassName] or 0)+1
            guarded(observe,obj)
            if i%1500 == 0 then task.wait() end
        end
    end
    local finish = os.clock()+60
    local nextSample = os.clock()+1
    while not stop and os.clock()<finish do
        local now=os.clock()
        remaining=math.ceil(math.max(0,finish-now))
        refreshTitle()
        status.Text="Открывай меню и диалоги.\nДо сохранения "..remaining.." с"
        bar.Size=UDim2.fromScale(math.clamp(1-(finish-now)/60,0,1),1)
        updateStats()
        if now>=nextSample then
            guarded(sample)
            nextSample=now+1
        end
        task.wait(0.2)
    end
    guarded(sample)
end
local file="Calamity_"..game.PlaceId.."_"..Http:GenerateGUID(false)..".json"
local function save()
    phase="saving"
    status.Text="Запись JSON…"
    action.Text="Сохранение…"
    refreshTitle()
    local ok,err=pcall(function()
        local data=Http:JSONEncode(report)
        writefile(file,data)
        assert(readfile(file)==data,"JSON readback mismatch")
        print("Calamity:",file,#data,"bytes",#report.texts,"texts",report.errors,"errors")
    end)
    if ok then
        phase="done"
        status.Text=file
        status.TextScaled=true
        create("UITextSizeConstraint",status,{MaxTextSize=14})
        action.Text="Закрыть"
        bar.Size=UDim2.fromScale(1,1)
    else
        warn(err)
        phase="failed"
        status.Text="Ошибка записи или проверки JSON.\nПодробности в консоли."
        action.Text="Повторить сохранение"
    end
    refreshTitle()
end
local function begin()
    if phase~="ready" then return end
    phase="running"
    start=os.clock()
    report.utc=os.time()
    action.Text="Завершить и сохранить"
    status.Text="Проверяю сцену и интерфейс…"
    refreshTitle()
    local ok,err=pcall(run)
    for _,c in ipairs(connections) do c:Disconnect() end
    table.clear(connections)
    table.clear(watched)
    table.clear(seen)
    if not ok then report.incomplete=true warn(err) end
    report.durationMs=elapsed()
    report.stoppedEarly=stop
    updateStats()
    save()
end
action.Activated:Connect(function()
    if phase=="ready" then begin()
    elseif phase=="running" then stop=true action.Text="Завершение…"
    elseif phase=="failed" then save()
    elseif phase=="done" or phase=="unsupported" then screen:Destroy() end
end)
if type(writefile)~="function" or type(readfile)~="function" then
    phase="unsupported"
    status.Text="Для экспорта нужны writefile и readfile."
    action.Text="Закрыть"
else
    updateStats()
    status.Text="Сбор запустится автоматически через 3 с."
    task.delay(3,begin)
end
