-- Run once from the Studio client Command Bar during Play.
local run = game:GetService("RunService")
assert(run:IsStudio() and run:IsRunning() and run:IsClient(), "Use Studio Play, Client")
local http = game:GetService("HttpService")
local encoding = game:GetService("EncodingService")
local roots = {"Workspace","Players","ReplicatedStorage","ReplicatedFirst","StarterGui",
    "StarterPack","StarterPlayer","Lighting","LocalizationService","SoundService",
    "TextChatService","Teams","MaterialService"}
local fields = {
    GuiBase2d = "AbsoluteSize AbsolutePosition AutoLocalize RootLocalizationTable",
    GuiObject = "Visible ZIndex Size Position",
    LayerCollector = "Enabled",
    ScreenGui = "DisplayOrder IgnoreGuiInset",
    TextLabel = "Text ContentText RichText TextSize TextScaled",
    TextButton = "Text ContentText RichText TextSize TextScaled",
    TextBox = "PlaceholderText",
    ProximityPrompt = "ActionText ObjectText",
    LocalizationService = "RobloxLocaleId SystemLocaleId",
    LocalizationTable = "SourceLocaleId Root",
    Camera = "FieldOfView FieldOfViewMode DiagonalFieldOfView MaxAxisFieldOfView ViewportSize CameraType CameraSubject CFrame Focus",
    Lighting = "ClockTime Ambient OutdoorAmbient Brightness ExposureCompensation GlobalShadows ShadowSoftness FogStart FogEnd FogColor EnvironmentDiffuseScale EnvironmentSpecularScale LightingStyle",
    Atmosphere = "Density Offset Color Decay Glare Haze",
    Sky = "SkyboxBk SkyboxDn SkyboxFt SkyboxLf SkyboxRt SkyboxUp StarCount CelestialBodiesShown",
    Clouds = "Cover Density Color Enabled",
    PostEffect = "Enabled",
    BloomEffect = "Intensity Size Threshold",
    BlurEffect = "Size",
    SunRaysEffect = "Intensity Spread",
    ColorCorrectionEffect = "Brightness Contrast Saturation TintColor",
    ColorGradingEffect = "TonemapperPreset",
    DepthOfFieldEffect = "FarIntensity FocusDistance InFocusRadius NearIntensity",
    Model = "PrimaryPart ModelStreamingMode",
    Player = "Character CameraMode CameraMinZoomDistance CameraMaxZoomDistance",
    Humanoid = "Health MaxHealth RigType WalkSpeed JumpHeight JumpPower UseJumpPower HipHeight RootPart Sit",
    Workspace = "StreamingEnabled CurrentCamera Gravity",
}
for class, list in pairs(fields) do fields[class] = list:split(" ") end
local report = {schema=1, place=tostring(game.PlaceId), universe=tostring(game.GameId),
    version=game.PlaceVersion, started=os.time(), nodes={}, remotes={}, errors={}, errorCount=0}
local function issue(id, field, message)
    report.errorCount += 1
    if #report.errors < 100 then
        table.insert(report.errors, {id=id, field=field, message=tostring(message)})
    end
end
local objects, ids = {}, {}
local function add(obj)
    if ids[obj] then return end
    if #objects >= 100000 then report.truncated = true return end
    table.insert(objects, obj)
    ids[obj] = #objects
end
for _, name in ipairs(roots) do
    local ok, root = pcall(game.GetService, game, name)
    if ok then add(root) else issue(0,name,root) end
end
local i = 1
while i <= #objects and not report.truncated do
    for _, child in ipairs(objects[i]:GetChildren()) do add(child) end
    i += 1
    if i % 500 == 0 then task.wait() end
end
local function convert(v)
    local kind = typeof(v)
    if kind == "Instance" then return {ref=ids[v], path=not ids[v] and v:GetFullName() or nil} end
    if kind == "number" then
        if math.abs(v) < math.huge then return v end
        return tostring(v)
    end
    if kind == "boolean" then return v end
    if kind == "string" then
        if utf8.len(v) then return v end
        return {base64=buffer.tostring(encoding:Base64Encode(buffer.fromstring(v)))}
    end
    if kind == "table" then
        local out = {}
        for k, value in pairs(v) do out[k] = convert(value) end
        return out
    end
    if kind == "CFrame" then return convert({v:GetComponents()}) end
    if kind == "Vector3" then return convert({v.X,v.Y,v.Z}) end
    if kind == "Vector2" then return convert({v.X,v.Y}) end
    if kind == "Color3" then return convert({v.R,v.G,v.B}) end
    return tostring(v)
end
local cache = {}
for id, obj in ipairs(objects) do
    local class = obj.ClassName
    local row = {id=id, parent=ids[obj.Parent] or 0, name=convert(obj.Name), class=class}
    report.nodes[id] = row
    if not obj:IsDescendantOf(game) then
        row.removed = true
        continue
    end
    local function read(key, getter)
        local ok, result = pcall(function() return convert(getter()) end)
        if ok then row[key] = result else issue(id,key,result) end
    end
    read("attributes",function() return obj:GetAttributes() end)
    read("tags",function() return obj:GetTags() end)
    if not cache[class] then
        local keys = {}
        for base, names in pairs(fields) do
            if obj:IsA(base) then
                for _, key in ipairs(names) do table.insert(keys,key) end
            end
        end
        cache[class] = keys
    end
    for _, key in ipairs(cache[class]) do read(key,function() return obj[key] end) end
    if class == "LocalizationTable" then read("entries",function() return obj:GetEntries() end) end
    if obj:IsA("Model") then read("pivot",function() return obj:GetPivot() end) end
    if class == "Humanoid" then read("state",function() return obj:GetState() end) end
    if class == "RemoteEvent" or class == "RemoteFunction" or class == "UnreliableRemoteEvent" then
        table.insert(report.remotes,id)
    end
    if id % 250 == 0 then task.wait() end
end
local ok, quality = pcall(function() return UserSettings():GetService("UserGameSettings").SavedQualityLevel end)
if ok then report.quality = tostring(quality) else issue(0,"quality",quality) end
report.finished = os.time()
local json = http:JSONEncode(report)
local token = http:GenerateGUID(false)
local count = math.ceil(#json / 1200)
for index = 1, count do
    local bytes = buffer.fromstring(json:sub((index-1)*1200+1,index*1200))
    print(("CSNAP|%s|%d|%d|%s|"):format(token,index,count,buffer.tostring(encoding:Base64Encode(bytes))))
    if index % 12 == 0 then task.wait(0.1) end
end
print(("CSNAP_DONE|%s|%d|%d|"):format(token,count,#json))
