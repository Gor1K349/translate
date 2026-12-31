-- Calamity | personal build export 1.0. Local snapshot, no server requests or input simulation.
-- Source contracts: Calamity Obsidian 1.8.6 (Tools.snapshot, Assist, BlackFlash).
local players = game:GetService("Players")
local http = game:GetService("HttpService")
local storage = game:GetService("ReplicatedStorage")
local me = players.LocalPlayer
if game.GameId ~= 10771959469 or not me then
    warn("Calamity Build Export: start in Calamity on your character")
    return
end
local gui = me:WaitForChild("PlayerGui", 15)
if not gui then warn("Calamity Build Export: PlayerGui unavailable") return end

local function child(parent, name)
    return parent and parent:FindFirstChild(name)
end

local function treeParts()
    local screen = child(gui, "TreeScreen")
    local graph = child(child(child(screen, "Root"), "Canvas"), "Tree")
    local items = child(graph, "Items")
    if screen and not items then
        local alternate = screen:FindFirstChild("Tree", true)
        items = child(alternate, "Items")
    end
    return screen, items
end

local function normalize(s)
    return (s:lower():gsub("[^%w]", ""))
end

local function words(s)
    local t = {}
    for k in s:gmatch("%S+") do t[k] = true end
    return t
end

local fields = words([[
level grade race faction age clan yen xp experience curse curselevel cursepoints
cursepointsspent cursepointsearned cursepointsleft technique innatetechnique cursedtechnique
mainability mastery health maxhealth healthscale stamina maxstamina hunger maxhunger
strength defense agility intelligence barrier reserves output sense cursedenergy maxcursedenergy
rctefficiency weapon weapon2 shirt pants accessories accessory gear inventoryslots
hotbar hotbar2 barnow hotbarslots skilllist treeowned points equipment equipped
keystone keystones bloodline traits trait titles title buffs perks abilities moves
]])
local prefixes = {"stat", "skill", "ability", "tree", "vow", "mastery", "equipped",
    "worn", "gear", "weapon", "technique", "talent", "passive", "cursepoint", "hotbar", "keystone"}
local function buildKey(name)
    local k = normalize(name)
    if fields[k] then return true end
    for _, p in ipairs(prefixes) do
        if k:sub(1, #p) == p then return true end
    end
    return false
end

-- Never call tree functions. Follow only plain data returned by definition modules.
local function collector()
    local warnings, noted = {}, {}
    local function note(s)
        if not noted[s] and #warnings < 200 then
            noted[s] = true
            table.insert(warnings, s)
        end
    end
    local function plain(value, source)
        local stack, count, bytes = {}, 0, 0
        local function visit(v, depth)
            count += 1
            local kind = typeof(v)
            if kind == "number" then
                if v == v and math.abs(v) < math.huge then return v end
                return tostring(v)
            elseif kind == "string" then
                if not utf8.len(v) then note(source .. ": non-UTF8 string omitted") return nil end
                bytes += #v
                return v
            elseif kind == "boolean" then
                return v
            elseif kind == "Instance" then
                return {class = v.ClassName, name = v.Name}
            elseif kind == "function" or kind == "thread" or kind == "nil" then
                return nil
            elseif kind ~= "table" then
                return tostring(v)
            end
            if depth >= 24 or count > 100000 or bytes > 4000000 then
                note(source .. ": data limit")
                return nil
            end
            if stack[v] then note(source .. ": cycle skipped") return nil end
            stack[v] = true
            local output, array, n = {}, true, 0
            for k, item in next, v do
                if count > 100000 or bytes > 4000000 then note(source .. ": data limit") break end
                if type(k) == "string" or type(k) == "number" or type(k) == "boolean" then
                    local key = tostring(k)
                    if utf8.len(key) then
                        local data = visit(item, depth + 1)
                        if data ~= nil then
                            if type(k) ~= "number" or k < 1 or k % 1 ~= 0 then array = false end
                            if output[key] ~= nil then
                                note(source .. ": converted key collision")
                                key = type(k) .. ":" .. key
                            end
                            n += 1
                            output[key] = data
                        end
                    else note(source .. ": invalid key") end
                else
                    count += 1
                    note(source .. ": unsupported key")
                end
            end
            stack[v] = nil
            if array and n > 0 then
                local list = {}
                for i = 1, n do
                    if output[tostring(i)] == nil then return output end
                    list[i] = output[tostring(i)]
                end
                return list
            end
            return output
        end
        return visit(value, 0)
    end
    local function decode(v, source)
        if type(v) == "string" and v:match("^%s*[%[{]") then
            local ok, parsed = pcall(http.JSONDecode, http, v)
            if ok then return plain(parsed, source) end
            note(source .. ": invalid JSON, kept as text")
        end
        return plain(v, source)
    end
    local function attributes(o, filtered)
        local info = {}
        if o then
            for k, v in pairs(o:GetAttributes()) do
                if not filtered or buildKey(k) then info[k] = decode(v, k) end
            end
        end
        return info
    end
    local function path(o, root)
        local parts = {}
        while o and o ~= root and #parts < 48 do
            table.insert(parts, 1, o.Name)
            o = o.Parent
        end
        return table.concat(parts, "/")
    end
    local function inspect(root, includeUI, limit)
        local rows = {}
        if not root then return rows end
        for index, o in ipairs(root:GetDescendants()) do
            if index > limit then note(root.Name .. ": descendant limit") break end
            if index % 400 == 0 then task.wait() end
            local row = {}
            if o:IsA("ValueBase") and not o:IsA("ObjectValue") then
                local ok, v = pcall(function() return o.Value end)
                if ok then row.value = decode(v, o.Name) end
            end
            if includeUI and (o:IsA("TextLabel") or o:IsA("TextButton")) and o.Text ~= "" then
                row.text = o.Text
                row.order = o.LayoutOrder
                row.visible = o.Visible
                row.x, row.y = o.AbsolutePosition.X, o.AbsolutePosition.Y
            elseif includeUI and (o:IsA("ImageLabel") or o:IsA("ImageButton")) and o.Image ~= "" then
                row.image = o.Image
            end
            local a = attributes(o)
            if next(a) then row.attributes = a end
            if next(row) then
                row.path, row.class = path(o, root), o.ClassName
                table.insert(rows, row)
            end
        end
        return rows
    end
    return warnings, note, plain, decode, attributes, inspect
end

local moduleKinds = words("tree trees skilltree skilltrees skilltreedata treedata skilldata skillsdata skilldefinitions skillcatalog abilitycatalog abilitydata abilitiesdata abilitydefinitions treenodes skillnodes passivesdata vowsdata")
local function definitions(note, alive)
    local titan = child(storage, "Titan")
    local modules, state = {}, {}
    if not titan then note("Titan unavailable") return modules, state end
    local pending, started, active = 0, 0, true
    local function load(o, key)
        if started >= 64 then note("Definition module limit") return end
        pending += 1
        started += 1
        state[key] = "timeout"
        task.spawn(function()
            local ok, result = pcall(require, o)
            if not active then return end
            if ok and type(result) == "table" then
                modules[key], state[key] = result, "loaded"
            else
                state[key] = ok and "no_table" or "unavailable"
            end
            pending -= 1
        end)
    end
    -- Restrict discovery to the game's shared catalog and its data folders.
    local folders = words("trees skilltrees data definitions skills tree skilltree treedata")
    local function scan(parent, prefix, depth)
        for i, o in ipairs(parent:GetChildren()) do
            if i > 2000 then note("Titan child limit") break end
            local n = normalize(o.Name)
            if o:IsA("ModuleScript") then
                if (depth == 0 and (o.Name == "Items" or o.Name == "GearBuffs"))
                    or moduleKinds[n] or n:match("tree$") or n:match("treedata$")
                    or (depth > 0 and (normalize(parent.Name):match("trees$") or normalize(parent.Name) == "treedata")) then
                    load(o, prefix .. o.Name)
                end
            elseif depth < 2 and o:IsA("Folder") and
                folders[n] then
                scan(o, prefix .. o.Name .. "/", depth + 1)
            end
        end
    end
    scan(titan, "", 0)
    local deadline = os.clock() + 5
    while pending > 0 and os.clock() < deadline and alive() do task.wait(0.05) end
    active = false
    for k, status in pairs(state) do
        if status ~= "loaded" then note(k .. ": " .. status) end
    end
    return modules, state
end

-- Keep references into the original definitions instead of copying their contents.
-- A matching name alone never proves that the character learned a node.
local function indexDefinitions(tree, coverage, ownedSet, note)
    local keys = {
        id = words("id nodeid skillid key uid"),
        name = words("name displayname title label skillname"),
        description = words("description desc whatitdoes effect effects summary details tooltip text body"),
        requirements = words("requires requirement requirements req reqs prerequisites prereqs prereq needs need requiresall parent parents required"),
        cost = words("cost price cursepoints pointcost points sp"),
        level = words("level curselevel minlevel requiredlevel levelreq"),
    }
    local roles = {}
    for field, names in pairs(keys) do for k in pairs(names) do roles[k] = field end end
    local function escape(k)
        return (tostring(k):gsub("~", "~0"):gsub("/", "~1"))
    end
    local matches, index, count, descriptions, visited = {}, {}, 0, 0, 0
    local function walk(v, key, pointer)
        if type(v) ~= "table" then return end
        visited += 1
        if visited > 60000 or count >= 12000 then note("Definition index limit") return end
        local fields = {}
        for k, value in pairs(v) do
            local role = type(k) == "string" and roles[normalize(k)]
            if role and not fields[role] then fields[role] = k end
        end
        local id = fields.id and v[fields.id]
        local title = fields.name and v[fields.name]
        local match
        if type(id) == "string" and ownedSet[id] then match = id
        elseif type(key) == "string" and ownedSet[key] then match = key end
        if match or fields.description or fields.requirements or fields.cost or fields.name or fields.id then
            count += 1
            local row = {pointer = pointer, fields = fields, ownedId = match}
            if type(title) == "string" then row.name = title end
            if type(id) == "string" or type(id) == "number" then row.id = id end
            if match then matches[match] = true end
            if fields.description then descriptions += 1 end
            table.insert(index, row)
        end
        for k, childData in pairs(v) do
            if type(childData) == "table" then walk(childData, k, pointer .. "/" .. escape(k)) end
        end
    end
    for name, data in pairs(tree.definitions) do
        walk(data, name, "/tree/definitions/" .. escape(name))
    end
    table.sort(index, function(a, b) return a.pointer < b.pointer end)
    tree.definitionIndex = index
    tree.ownedWithoutDefinition = {}
    for _, id in ipairs(tree.owned) do
        if not matches[id] then table.insert(tree.ownedWithoutDefinition, id) end
    end
    coverage.indexedRecords = #index
    coverage.recordsWithDescriptionField = descriptions
    coverage.ownedWithoutDefinition = #tree.ownedWithoutDefinition
    if descriptions == 0 then note("No structured description fields detected; check graph labels") end
    if #tree.ownedWithoutDefinition > 0 then note("Some owned IDs had no exact definition match") end
end

local function snapshot(alive, progress)
    local warnings, note, plain, decode, attributes, inspect = collector()
    local out = {
        schema = "calamity.personal-build/1", utc = os.time(), universe = game.GameId,
        place = game.PlaceId, version = game.PlaceVersion, warnings = warnings,
        tree = {nodes = {}, definitions = {}}, skills = {}, inventory = {entries = {}},
        equipment = {}, screens = {}, coverage = {},
    }
    local tree, skills, inventory, coverage = out.tree, out.skills, out.inventory, out.coverage
    local function section(name, fn)
        if not alive() then error("cancelled") end
        local ok, err = pcall(fn)
        if not ok then
            note(name .. ": read failed")
            warn("Calamity Build Export", name, err)
        end
    end
    progress("Читаю справочники навыков…")
    local mods, statuses = definitions(note, alive)
    coverage.modules = statuses
    local numDefs = 0
    for name, data in pairs(mods) do
        if name ~= "Items" and name ~= "GearBuffs" then
            section(name, function()
                local t = plain(data, name)
                if t and next(t) then tree.definitions[name] = t; numDefs += 1
                else note(name .. ": no readable data fields") end
            end)
            task.wait()
        end
    end
    coverage.definitionTables = numDefs
    if numDefs == 0 then note("No shared tree definitions available") end

    progress("Жду загрузки дерева…")
    local deadline, previous, since = os.clock() + 5, -1, os.clock()
    repeat
        local _, items = treeParts()
        local size = items and #items:GetChildren() or 0
        if size ~= previous then since, previous = os.clock(), size end
        if size > 0 and os.clock() - since > 0.55 then break end
        task.wait(0.15)
    until not alive() or os.clock() > deadline

    local char = me.Character
    out.player = attributes(me, true)
    out.character = attributes(char, true)
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if humanoid then
        out.health = plain({current = humanoid.Health, max = humanoid.MaxHealth}, "health")
    else note("No character health") end
    local initialOwned = me:GetAttribute("TreeOwned")
    local owned = out.player.TreeOwned
    tree.owned = {}
    local ownedSet = {}
    local function addOwned(id)
        if type(id) ~= "string" then return end
        id = id:match("^%s*(.-)%s*$")
        if id ~= "" and not ownedSet[id] then
            ownedSet[id] = true
            table.insert(tree.owned, id)
        end
    end
    if type(owned) == "string" then
        for id in owned:gmatch("[^,]+") do addOwned(id) end
    elseif type(owned) == "table" then
        for k, v in pairs(owned) do
            if type(k) == "number" then addOwned(v) elseif v == true then addOwned(k) end
        end
    else note("TreeOwned unavailable") end
    table.sort(tree.owned)
    coverage.ownedIds = #tree.owned
    coverage.ownershipReadable = type(owned) == "table" or type(owned) == "string"
    section("Definition index", function() indexDefinitions(tree, coverage, ownedSet, note) end)
    skills.list, skills.hotbar, skills.hotbar2 = out.player.SkillList, out.player.Hotbar, out.player.Hotbar2
    skills.activeBar, skills.slots = out.player.BarNow, out.player.HotbarSlots
    coverage.skillListReadable = type(skills.list) == "table"
    if not coverage.skillListReadable then note("SkillList unavailable or undecoded") end
    skills.tools = {}
    section("Tools", function()
        local function tools(root, location)
            if not root then return end
            for i, tool in ipairs(root:GetChildren()) do
                if i > 2000 then note(location .. ": child limit") break end
                if tool:IsA("Tool") then
                    table.insert(skills.tools, {name = tool.Name, location = location,
                        tooltip = tool.ToolTip, attributes = attributes(tool)})
                end
            end
        end
        tools(me:FindFirstChildOfClass("Backpack"), "Backpack")
        tools(char, "Character")
    end)
    progress("Собираю узлы и требования…")
    section("TreeScreen", function()
        local screen, items = treeParts()
        coverage.treeScreen = screen ~= nil
        if not items then note("TreeScreen graph missing: open Skill Tree and retry") return end
        local nodes = items:GetChildren()
        coverage.graphChildren = #nodes
        local labels = 0
        for index, node in ipairs(nodes) do
            if index > 5000 then note("Tree node limit") break end
            if index % 45 == 0 then
                if not alive() then return end
                progress(("Узлы дерева · %d / %d"):format(index, #nodes))
                task.wait()
            end
            if node:IsA("GuiObject") or child(node, "Label") or node:IsA("Folder") then
                local a = attributes(node)
                local record = {name = node.Name, index = index, attributes = a, fields = inspect(node, true, 800)}
                if node:IsA("GuiObject") then
                    record.position = tostring(node.Position)
                    record.visible = node.Visible
                    if node:IsA("TextLabel") or node:IsA("TextButton") then record.text = node.Text end
                    if node:IsA("ImageLabel") or node:IsA("ImageButton") then record.image = node.Image end
                end
                if child(node, "Label") then labels += 1 end
                for _, id in pairs({node.Name, a.Id, a.ID, a.NodeId, a.SkillId, a.Key}) do
                    if ownedSet[id] then record.ownedId = id; break end
                end
                table.insert(tree.nodes, record)
            end
        end
        coverage.labelledNodes = labels
        if #tree.nodes == 0 then note("No loaded tree nodes") end
        if items.Parent == nil or #items:GetChildren() ~= #nodes then note("Tree changed during read: retry") end
    end)
    coverage.graphRecords = #tree.nodes
    section("Screens", function()
        for _, name in ipairs({"StatsScreen", "StatisticsScreen", "VowsScreen", "InventoryScreen", "SkillsScreen", "EquipmentScreen", "BankScreen"}) do
            local screen = child(gui, name)
            if screen then out.screens[name] = inspect(screen, true, 6000) end
        end
        local screen = child(gui, "TreeScreen")
        local root = child(screen, "Root")
        if root then
            out.screens.TreeScreen = {}
            for _, panel in ipairs(root:GetChildren()) do
                if panel.Name ~= "Canvas" then
                    local row = {name = panel.Name, fields = inspect(panel, true, 1500)}
                    if panel:IsA("TextLabel") or panel:IsA("TextButton") then row.text = panel.Text end
                    table.insert(out.screens.TreeScreen, row)
                end
            end
        end
    end)
    progress("Читаю инвентарь и бонусы экипировки…")
    section("Inventory", function()
        local bag = child(me, "Inventory")
        coverage.inventory = bag ~= nil
        if not bag then note("Inventory unavailable") end
        inventory.capacity = out.player.InventorySlots
        inventory.attributes = attributes(bag)
        inventory.children = inspect(bag, false, 5000)
        local items, buffs = mods.Items, mods.GearBuffs
        local function query(module, key, ...)
            if not module or type(module[key]) ~= "function" then return nil end
            local ok, result = pcall(module[key], ...)
            if not ok then note(key .. ": some lookups failed") return nil end
            return result
        end
        local worn = query(buffs, "WornIds", me)
        out.equipment.worn = plain(worn, "WornIds")
        if not worn then note("GearBuffs.WornIds unavailable") end
        local ids = {}
        for id, quantity in pairs(inventory.attributes) do
            if type(quantity) == "number" and quantity > 0 then ids[id] = quantity end
        end
        if type(worn) == "table" then
            local function include(id)
                if type(id) == "string" and id ~= "" and not ids[id] then ids[id] = 0 end
            end
            include(worn.shirt)
            include(worn.pants)
            if type(worn.gear) == "table" then for _, id in pairs(worn.gear) do include(id) end end
        end
        local unknown = 0
        for id, count in pairs(ids) do
            if #inventory.entries >= 4000 then note("Inventory entry limit") break end
            local item = query(items, "Get", id)
            local entry = {id = id, bagCount = count}
            if type(item) == "table" then
                entry.definition = plain(item, "Items.Get")
                if item.Kind == "Shirt" or item.Kind == "Pants" or item.Kind == "Accessory" then
                    entry.bonuses = plain(query(buffs, "For", me, id), "GearBuffs.For")
                end
            else unknown += 1 end
            table.insert(inventory.entries, entry)
            if #inventory.entries % 50 == 0 then task.wait() end
        end
        table.sort(inventory.entries, function(a, b) return a.id < b.id end)
        coverage.unresolvedItems = unknown
        if unknown > 0 then note("Some inventory IDs lack item definitions") end
    end)
    coverage.inventoryIds = #inventory.entries
    section("Local data", function()
        out.containers = {}
        for _, o in ipairs(me:GetChildren()) do
            if o:IsA("Folder") and (buildKey(o.Name) or o.Name == "Bank" or o.Name == "leaderstats") then
                out.containers[o.Name] = {attributes = attributes(o), fields = inspect(o, false, 6000)}
            elseif o:IsA("ValueBase") and not o:IsA("ObjectValue") and buildKey(o.Name) then
                out.containers[o.Name] = decode(o.Value, o.Name)
            end
        end
    end)
    section("Skill catalog", function()
        local folder = child(child(storage, "Animations"), "Skills")
        if not folder then note("Animations.Skills unavailable") return end
        -- Asset names are a supplemental catalog, never proof of ownership.
        local names, seen = {}, {}
        for i, a in ipairs(folder:GetDescendants()) do
            if i > 20000 then note("Skill asset limit") break end
            if a:IsA("Animation") then
                local path, p = {}, a
                while p and p ~= folder and #path < 24 do
                    table.insert(path, 1, p.Name)
                    p = p.Parent
                end
                local name = table.concat(path, "/", 1, math.min(2, #path))
                if not seen[name] then seen[name] = true; table.insert(names, name) end
            end
            if i % 500 == 0 then task.wait() end
        end
        table.sort(names)
        skills.assetCatalog = names
    end)
    if me.Character ~= char or me:GetAttribute("TreeOwned") ~= initialOwned then
        note("Character or build changed during capture: retry")
    end
    coverage.scope = "Loaded client data only. Graph records can include decoration. Missing ownership, locked state, descriptions or requirements are unknown."
    return out
end

local function persist(json)
    if type(writefile) ~= "function" then return nil, "writefile unavailable" end
    local name = "build_" .. tostring(os.time()) .. "_" .. http:GenerateGUID(false):sub(1, 8) .. ".json"
    local paths = {name}
    if type(makefolder) == "function" or type(isfolder) == "function" then
        pcall(function()
            if type(isfolder) ~= "function" or not isfolder("CalamityRecorder") then
                makefolder("CalamityRecorder")
            end
        end)
        table.insert(paths, 1, "CalamityRecorder/" .. name)
    end
    for _, path in ipairs(paths) do
        local ok, problem = pcall(function()
            writefile(path, json)
            if type(readfile) == "function" then
                assert(readfile(path) == json, "file verification failed")
            end
        end)
        if ok then return path end
        warn("Calamity Build Export", path, problem)
    end
    return nil, "write failed"
end

local old = child(gui, "CalamityBuildExport")
if old and old:GetAttribute("CalamityExport") then old:Destroy() end
local screen = Instance.new("ScreenGui")
screen.Name = "CalamityBuildExport"
screen.ResetOnSpawn = false
screen.DisplayOrder = 3200
screen.AutoLocalize = false
screen:SetAttribute("CalamityExport", true)
screen:SetAttribute("ObsidianOwned", true)
local function create(kind, parent, props)
    local o = Instance.new(kind)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end
local function rounded(o, radius)
    create("UICorner", o, {CornerRadius = UDim.new(0, radius)})
end
local panel = create("Frame", screen, {
    Size = UDim2.fromOffset(304, 148), AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 12, 1, -12), BorderSizePixel = 0,
    BackgroundColor3 = Color3.fromRGB(21, 23, 30)
})
rounded(panel, 9)
local white = Color3.fromRGB(241, 243, 248)
local mint = Color3.fromRGB(131, 227, 194)
local gold = Color3.fromRGB(255, 197, 113)
local function label(y, h, text, size, color)
    return create("TextLabel", panel, {
        Position = UDim2.fromOffset(12, y), Size = UDim2.fromOffset(278, h),
        Text = text, TextSize = size, Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
        BackgroundTransparency = 1, TextColor3 = color
    })
end
label(5, 24, "CALAMITY   /   ЭКСПОРТ БИЛДА", 12, mint)
local status = label(31, 49, "Загрузка…", 13, white)
local counts = label(80, 22, "", 12, Color3.fromRGB(189, 196, 215))
local function button(x, y, width, title)
    local b = create("TextButton", panel, {
        Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, 30),
        Text = title, TextColor3 = white, Font = Enum.Font.GothamMedium, TextSize = 13,
        BackgroundColor3 = Color3.fromRGB(48, 55, 70), BorderSizePixel = 0,
    })
    rounded(b, 6)
    return b
end
local close = button(266, 3, 32, "×")
local run = button(12, 107, 134, "Сохранить ещё")
local copy = button(154, 107, 138, "Копировать JSON")
screen.Parent = gui

local busy, latest, generation = false, nil, 0
local function start()
    if busy or not screen.Parent then return end
    busy, latest, generation = true, nil, generation + 1
    local current = generation
    local function alive() return screen.Parent == gui and generation == current end
    local function progress(msg)
        if alive() then status.Text, status.TextColor3 = msg, white end
    end
    counts.Text, run.Text, copy.Text = "", "Сбор…", "Подожди…"
    task.spawn(function()
        local ok, err = pcall(function()
            local data = snapshot(alive, progress)
            if not alive() then return end
            progress("Сохраняю JSON…")
            local encoded = http:JSONEncode(data)
            if not alive() then return end
            latest = encoded
            local path = persist(encoded)
            if not alive() then return end
            local c = data.coverage
            counts.Text = ("Дерево %d  ·  Изучено %s  ·  ID вещей %d"):format(
                c.graphRecords, c.ownershipReadable and tostring(c.ownedIds) or "?", c.inventoryIds)
            if path then
                local hint = #data.warnings > 0 and "Замечаний в JSON: " .. #data.warnings or "Файл сохранён"
                if c.graphRecords == 0 then hint = "Открой Skill Tree и сохрани ещё раз" end
                status.Text = path .. "\n" .. hint
                status.TextColor3 = #data.warnings > 0 and gold or mint
                print("[Calamity Build Export] " .. path .. " (" .. #encoded .. " bytes)")
            else
                status.Text, status.TextColor3 = "Записи в файл нет. Скопируй JSON кнопкой.", gold
            end
            for _, msg in ipairs(data.warnings) do warn("[Calamity Build Export] " .. msg) end
        end)
        if not alive() then return end
        if not ok then
            status.Text, status.TextColor3 = "Ошибка сбора. Подробности в консоли.", gold
            warn("Calamity Build Export", err)
        end
        busy, run.Text, copy.Text = false, "Сохранить ещё", "Копировать JSON"
    end)
end
run.Activated:Connect(start)
close.Activated:Connect(function() generation += 1; latest = nil; screen:Destroy() end)
copy.Activated:Connect(function()
    if busy or not latest then return end
    local ok = type(setclipboard) == "function" and pcall(setclipboard, latest)
    copy.Text = ok and "Скопировано" or "Буфер недоступен"
end)
start()
