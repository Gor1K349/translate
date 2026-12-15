-- Pass true to allow Google to receive UI strings, including custom chat.
-- TextBox input is never read. Run getgenv().TranslateRU.stop() to restore.
local online = ... == true
local env = getgenv()
local http = game:GetService("HttpService")
local player = game:GetService("Players").LocalPlayer
local gui = player:WaitForChild("PlayerGui")
local send = request or http_request or (syn and syn.request)
if env.TranslateRU then env.TranslateRU.stop() end
local api = {}
env.TranslateRU = api
local words = {
    play="Играть", settings="Настройки", close="Закрыть", open="Открыть",
    shop="Магазин", inventory="Инвентарь", back="Назад", cancel="Отмена",
    confirm="Подтвердить", claim="Забрать", rewards="Награды", equip="Экипировать",
    unequip="Снять", buy="Купить", sell="Продать", quests="Задания",
    resume="Продолжить", leave="Выйти", skip="Пропустить", loading="Загрузка",
    ["daily rewards"]="Ежедневные награды", ["open inventory"]="Открыть инвентарь",
    ["on"]="Вкл.", off="Выкл.", yes="Да", no="Нет", retry="Повторить",
}
local panel = Instance.new("ScreenGui")
panel.Name = "TranslateRU"
panel.ResetOnSpawn = false
panel.DisplayOrder = 1000
panel.AutoLocalize = false
local button = Instance.new("TextButton")
button.Name = "Toggle"
button.AnchorPoint = Vector2.new(1,0)
button.Position = UDim2.new(1,-14,0,14)
button.Size = UDim2.fromOffset(190,44)
button.BackgroundColor3 = Color3.fromRGB(20,24,34)
button.BorderSizePixel = 0
button.Font = Enum.Font.GothamBold
button.TextSize = 15
button.Parent = panel
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,12)
corner.Parent = button
local border = Instance.new("UIStroke")
border.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
border.Parent = button

local function start()
    local active = true
    local function fetch(s)
        local url = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=ru&dt=t&q=" .. http:UrlEncode(s)
        local body
        if send then
            local response = send({Url=url, Method="GET"})
            assert(response.StatusCode == 200)
            body = response.Body
        else
            body = game:HttpGet(url)
        end
        assert(type(body) == "string" and #body < 262144)
        local data = http:JSONDecode(body)
        local result = {}
        for _,segment in ipairs(data[1]) do
            if type(segment[1]) == "string" then table.insert(result,segment[1]) end
        end
        local out = table.concat(result)
        assert(out ~= "" and utf8.len(out))
        return out
    end

    local cache, pending, ring = {}, {}, {}
    local slot, nextRequest, nextWarning, busy = 0, 0, 0, 0
    local function translate(s, valid)
        if words[s:lower()] then return words[s:lower()] end
        if not online or #s > 1400 or not utf8.len(s) or not s:find("[%a\128-\255]") then return s end
        if not s:find("%a") and not s:gsub("[\208\209][\128-\191]",""):find("[\194-\244]") then return s end
        while active and valid() do
            local hit = cache[s]
            if hit and hit.untilTime > os.clock() then return hit.value end
            if busy < 3 and not pending[s] and os.clock() >= nextRequest then
                busy += 1
                pending[s] = true
                nextRequest = os.clock() + 0.28
                local ok, value = pcall(fetch,s)
                busy -= 1
                pending[s] = nil
                if not ok then
                    nextRequest = os.clock() + 3
                    if os.clock() >= nextWarning then
                        warn("[TranslateRU] HTTP/JSON failed. Keeping original text.")
                        nextWarning = os.clock()+30
                    end
                end
                slot = slot%1500+1
                if ring[slot] then cache[ring[slot]] = nil end
                ring[slot] = s
                cache[s] = {value=ok and value or s, untilTime=ok and math.huge or os.clock()+30}
                return cache[s].value
            end
            task.wait(0.15)
        end
        return s
    end

    local function render(source,rich,valid)
        local function part(s)
            local left,core,right = s:match("^(%s*)(.-)(%s*)$")
            if core == "" then return s end
            local out = translate(core,valid)
            if rich and out ~= core then
                out = out:gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;")
            end
            return left..out..right
        end
        if not rich then return part(source) end
        local pieces, pos = {}, 1
        while pos <= #source do
            local a,b = source:find("<[^>]+>",pos)
            local c,d = source:find("&[%w#]+;",pos)
            if c and (not a or c<a) then a,b=c,d end
            if not a then table.insert(pieces,part(source:sub(pos))) break end
            table.insert(pieces,part(source:sub(pos,a-1)))
            table.insert(pieces,source:sub(a,b))
            pos=b+1
        end
        return table.concat(pieces)
    end

    local tracked, connections = {}, {}
    local function detach(obj)
        local state = tracked[obj]
        if not state then return end
        tracked[obj] = nil
        for _,connection in ipairs(state.links) do connection:Disconnect() end
        for key,field in pairs(state.fields) do
            pcall(function()
                if field.output and obj[key] == field.output then obj[key] = field.source end
            end)
        end
    end
    local function watch(obj)
        if not active or tracked[obj] or obj:IsDescendantOf(panel) then return end
        local keys
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then keys={"Text"}
        elseif obj:IsA("TextBox") then keys={"PlaceholderText"}
        elseif obj:IsA("ProximityPrompt") then keys={"ActionText","ObjectText"}
        elseif obj:IsA("Tool") then keys={"ToolTip"}
        elseif obj:IsA("Hint") or obj:IsA("Message") then keys={"Text"}
        else return end
        local state = {links={},fields={}}
        tracked[obj] = state
        for _,key in ipairs(keys) do
            local field = {version=0}
            state.fields[key] = field
            local function changed()
                if tracked[obj] ~= state then return end
                local s = obj[key]
                if s == field.output then return end
                field.version = field.version+1
                field.source,field.output = s,nil
                if s == "" then return end
                local version = field.version
                local function valid()
                    return active and tracked[obj]==state and field.version==version and obj[key]==s
                end
                task.delay(0.32,function()
                    if not valid() then return end
                    local rich = key=="Text" and obj:IsA("GuiObject") and obj.RichText
                    local result = render(s,rich,valid)
                    if valid() and result ~= s then
                        field.output = result
                        obj[key] = result
                    end
                end)
            end
            table.insert(state.links,obj:GetPropertyChangedSignal(key):Connect(changed))
            changed()
        end
    end
    local function disable()
        if not active then return end
        active = false
        for _,connection in ipairs(connections) do connection:Disconnect() end
        for obj in pairs(tracked) do detach(obj) end

    end
    local function attach(root)
        table.insert(connections,root.DescendantAdded:Connect(watch))
        table.insert(connections,root.DescendantRemoving:Connect(detach))
        for _,obj in ipairs(root:GetDescendants()) do watch(obj) end
    end
    attach(gui)
    attach(workspace)
    local backpack = player:FindFirstChildOfClass("Backpack")
    if backpack then attach(backpack) end
    table.insert(connections,player.ChildAdded:Connect(function(child)
        if active and child:IsA("Backpack") then attach(child) end
    end))
    return disable
end

local disable
local function toggle()
    if disable then
        disable()
        disable = nil
    else
        disable = start()
    end
    button.Text = disable and "Перевод   •   ВКЛ" or "Перевод   •   ВЫКЛ"
    button.TextColor3 = disable and Color3.fromRGB(108,242,189) or Color3.fromRGB(255,157,150)
    border.Color = button.TextColor3
end
local click = button.Activated:Connect(toggle)
function api.stop()
    if env.TranslateRU ~= api then return end
    click:Disconnect()
    if disable then disable() end
    panel:Destroy()
    env.TranslateRU = nil
end
toggle()
panel.Parent = gui
if not online then warn("[TranslateRU] Offline dictionary only. Pass true for Google translation.") end
return api
