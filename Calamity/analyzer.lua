-- Calamity client diagnostics v1. Run once, open menus for 60 seconds.
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Http = game:GetService("HttpService")
local player = assert(Players.LocalPlayer, "Client required")
local gui = assert(player:WaitForChild("PlayerGui", 10), "No PlayerGui")
assert(type(writefile) == "function" and type(readfile) == "function", "Requires writefile and readfile")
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
local function run()
    guarded(sample)
    for _,root in ipairs({gui,workspace}) do
        table.insert(connections,root.DescendantAdded:Connect(function(obj) guarded(observe,obj) end))
        local counts = {}
        report.scene[root.ClassName] = counts
        for i,obj in ipairs(root:GetDescendants()) do
            if i > 250000 then report.skipped[root.ClassName.."Limit"]=true break end
            counts[obj.ClassName]=(counts[obj.ClassName] or 0)+1
            guarded(observe,obj)
            if i%1500 == 0 then task.wait() end
        end
    end
    print("Calamity: open menus and dialogs for 60 seconds")
    local finish = os.clock()+60
    repeat
        task.wait(1)
        guarded(sample)
    until os.clock() >= finish
end
local ok,err = pcall(run)
for _,c in ipairs(connections) do c:Disconnect() end
if not ok then report.incomplete=true warn(err) end
report.durationMs=elapsed()
local file="Calamity_"..game.PlaceId.."_"..Http:GenerateGUID(false)..".json"
local data=Http:JSONEncode(report)
writefile(file,data)
assert(readfile(file)==data,"JSON readback mismatch")
print("Calamity:",file,#data,"bytes",#report.texts,"texts",report.errors,"errors")
