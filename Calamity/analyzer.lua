-- User URL place; universe from apis.roblox.com/universes/v1/places/113191753203169/universe.
-- Run on client. Auto-save after 120 seconds. Early finish: getgenv().CalamityScan.stop()
-- Local JSON only. Review custom UI text for private information before sharing.
local config = {place = 113191753203169, universe = 10771959469, seconds = 120, maxRows = 5000, maxWidgets = 6000}
if game.PlaceId ~= config.place or game.GameId ~= config.universe then return warn("Calamity: unexpected place", game.PlaceId) end
local players = game:GetService("Players")
local gui = players.LocalPlayer:WaitForChild("PlayerGui", 15)
if not gui then return warn("PlayerGui missing") end
local light = game:GetService("Lighting")
local stats = game:GetService("Stats")
local http = game:GetService("HttpService")
local env = getgenv and getgenv() or shared
if env.CalamityScan then env.CalamityScan.stop() end
local start = os.clock()
local function timeMs() return math.floor((os.clock()-start)*1000) end
local report = {
    schema = 1, place = tostring(game.PlaceId), version = game.PlaceVersion,
    universe = tostring(game.GameId), utc = os.time(), streaming = workspace.StreamingEnabled,
    ui = {}, samples = {}, unavailable = {}, dropped = 0, truncated = 0
}
local active, seen, listeners, links = true, {}, {}, {}
local count = 0
local api = {report = report}
local function clip(s)
    if not utf8.len(s) then return "[invalid UTF-8]" end
    if #s <= 512 then return s end
    report.truncated += 1
    return s:sub(1,utf8.offset(s,0,513)-1)
end
local function record(w)
    if not active or not w:IsDescendantOf(gui) then return end
    local parent = w
    while parent and parent ~= gui do
        if parent:IsA("TextBox") or parent.Name:lower():find("chat",1,true) then return end
        parent = parent.Parent
    end
    if not w.Text:find("%a") then return end
    local path, value = clip(w:GetFullName()), clip(w.Text)
    local key = tostring(#path).."|"..path..value
    local row = seen[key]
    if row then
        row.lastMs = timeMs()
        row.hits += 1
        return
    end
    if #report.ui >= config.maxRows then report.dropped += 1 return end
    row = {path=path, text=value, class=w.ClassName, rich=w.RichText, hits=1,
        firstMs=timeMs(), lastMs=timeMs(), size=tostring(w.AbsoluteSize), fits=w.TextFits}
    seen[key] = row
    table.insert(report.ui,row)
end
local function watch(w)
    if not active or listeners[w] or not (w:IsA("TextLabel") or w:IsA("TextButton")) then return end
    if count >= config.maxWidgets then report.dropped += 1 return end
    listeners[w] = w:GetPropertyChangedSignal("Text"):Connect(function() record(w) end)
    count += 1
    record(w)
end
local function remove(w)
    if listeners[w] then
        listeners[w]:Disconnect()
        listeners[w] = nil
        count -= 1
    end
end
local function read(obj,fields)
    local result = {}
    if not obj then return result end
    for name in fields:gmatch("%S+") do
        local ok,v = pcall(function() return obj[name] end)
        if not ok then
            report.unavailable[obj.ClassName.."."..name] = true
        elseif type(v) == "boolean" or (type(v) == "number" and math.abs(v)<math.huge) then
            result[name] = v
        else
            result[name] = tostring(v)
        end
    end
    return result
end
local effects = {
    Atmosphere="Density Offset Haze Glare Color Decay",
    BloomEffect="Enabled Intensity Size Threshold", BlurEffect="Enabled Size",
    ColorCorrectionEffect="Enabled Brightness Contrast Saturation TintColor",
    DepthOfFieldEffect="Enabled FarIntensity NearIntensity FocusDistance InFocusRadius",
    SunRaysEffect="Enabled Intensity Spread", Sky="StarCount CelestialBodiesShown"
}
local function sample()
    local camera = workspace.CurrentCamera
    local row = {ms=timeMs(), effects={}, widgets=count,
        camera=read(camera,"FieldOfView FieldOfViewMode DiagonalFieldOfView ViewportSize CameraType"),
        lighting=read(light,"FogStart FogEnd FogColor Brightness ClockTime Ambient OutdoorAmbient GlobalShadows ExposureCompensation"),
        stats=read(stats,"DataReceiveKbps DataSendKbps PhysicsReceiveKbps PhysicsSendKbps InstanceCount PrimitivesCount MovingPrimitivesCount ContactsCount")}
    for _,root in ipairs({light,camera}) do
        for _,obj in ipairs(root:GetChildren()) do
            local fields = effects[obj.ClassName]
            if fields then
                if #row.effects >= 64 then report.dropped += 1 break end
                table.insert(row.effects,{root=root.ClassName,class=obj.ClassName,values=read(obj,fields)})
            end
        end
    end
    table.insert(report.samples,row)
end
function api.save()
    report.durationMs = timeMs()
    local json = http:JSONEncode(report)
    api.json = json
    local name = "Calamity_"..report.utc.."_"..http:GenerateGUID(false)..".json"
    if writefile then
        local ok,err = pcall(writefile,name,json)
        if ok then print("Calamity saved",name,#json) return name end
        warn(err)
    end
    warn("JSON in CalamityScan.json in getgenv() or shared")
    return json
end
function api.stop()
    if not active then return api.json end
    active = false
    for _,link in ipairs(links) do link:Disconnect() end
    for w in pairs(listeners) do remove(w) end
    table.clear(seen)
    return api.save()
end
env.CalamityScan = api
links[1] = gui.DescendantAdded:Connect(watch)
links[2] = gui.DescendantRemoving:Connect(remove)
task.spawn(function()
    local ok,err = pcall(function()
        sample()
        for i,w in ipairs(gui:GetDescendants()) do
            if not active then return end
            if w:IsDescendantOf(gui) then watch(w) end
            if i%400 == 0 then task.wait() end
        end
        for _ = 1,config.seconds do
            task.wait(1)
            if not active then return end
            sample()
            if timeMs() >= config.seconds*1000 then break end
        end
    end)
    if not ok then report.error = tostring(err) warn(err) end
    if active then api.stop() end
end)
return api
