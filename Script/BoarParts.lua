-- =============================================================================
-- BoarParts.lua  -  Pig Breeds Pack for RLRM
-- A grown boar's testes and tusks, shown through RLRM's VisualAnimal and in the trailer.
--
-- The models: the grown boars (the BOAR_* subTypes from 6 months) have their own
-- models, pigBreedBoar*.i3d in models/pig, with the trailer copies next to them. Each
-- carries, on the same skeleton as the body:
--   boarSheath     the sheath (LOD0 + LOD1)   always shown: every male has one
--   boarScrotum    the testes (LOD0 + LOD1)   shown on males that aren't castrated
--   boarTusks      young tusks                shown on an entire boar from 12 months
--   boarTusksOld   grown tusks                shown on an entire boar from 24 months
-- The models ship with the testes shown and the tusks hidden; the ages are
-- PigBreedsData.boarTusks.
--
-- The state: none of our own. Gender, castration and age are RLRM's own animal fields
-- (animal.gender, animal.isCastrated, animal.age in months), saved by RLRM. The visual
-- is re-checked:
--   * when RLRM builds the animal's visual  - wraps VisualAnimal.load
--   * right after a castration              - wraps AnimalCastrateEvent.sendEvent and .run
--   * every new day                         - catches the rest: the herdsman castrating,
--                                             a boar growing into his tusks
--   * when the trailer loads its animals    - LivestockTrailer.updateAnimals notes which
--                                             animal each place holds, and the trailer's
--                                             load callback applies that animal's parts
--
-- The RLRM hooks go in at source time, like the Sheep Breeds pack's RamParts: a pen that
-- is ready on the first frame builds its visuals before any mod listener runs. If RLRM
-- isn't there yet, loadMap retries and sweeps the visuals that already exist. The trailer
-- hooks go in at source time too: the vehicle types take their functions after every
-- mod has loaded.
--
-- For other mods:
--   PigBoarParts.isEntire(animal)                      a male that isn't castrated
--   PigBoarParts.tuskStage(animal)                     0 none, 1 young tusks, 2 grown tusks
--   PigBoarParts.applyToNode(rootNode, entire, tusks)  apply to any copy of a boar model
-- Console:  pbBoarParts   re-check every pig now and report the counts
-- =============================================================================

PigBoarParts = {
    hooksInstalled = false,
    trailerHooksInstalled = false,
}

local TAG = "[PigBreedsRLRM] BoarParts:"
local SCROTUM = "boarScrotum"
local SHEATH = "boarSheath"
local TUSK_NODES = { boarTusks = 1, boarTusksOld = 2 }
local TILE_SOURCES = { pigSow_LOD0 = true, pigSow_LOD1 = true }
local TILE_PARAM = "atlasInvSizeAndOffsetUV"


local function tuskAges()
    local ages = PigBreedsData ~= nil and PigBreedsData.boarTusks or nil
    return (ages ~= nil and ages.young) or 12, (ages ~= nil and ages.old) or 24
end


--- Whether this RLRM animal is an uncastrated male.
function PigBoarParts.isEntire(animal)
    return animal ~= nil and animal.gender == "male" and not animal.isCastrated
end


--- The tusks this animal shows: 0 none, 1 the young ones, 2 the grown ones. Entire boars only.
function PigBoarParts.tuskStage(animal)
    if not PigBoarParts.isEntire(animal) then return 0 end
    local age = tonumber(animal.age) or 0
    local young, old = tuskAges()
    if age >= old then return 2 end
    if age >= young then return 1 end
    return 0
end


-- one number for what the visual should show, to tell when it is out of date
local function stateOf(animal)
    return (PigBoarParts.isEntire(animal) and 10 or 0) + PigBoarParts.tuskStage(animal)
end


-- Gather the boar nodes under a model root, plus the body to copy the coat tile from.
local function collectParts(node, parts)
    local name = getName(node)

    if name == SCROTUM then
        table.insert(parts.scrotum, node)
        table.insert(parts.coated, node)
    elseif name == SHEATH then
        table.insert(parts.coated, node)
    elseif TUSK_NODES[name] ~= nil then
        table.insert(parts.tusks, { node = node, stage = TUSK_NODES[name] })
    elseif TILE_SOURCES[name] and parts.tileSource == nil then
        parts.tileSource = node
    end

    for i = 0, getNumOfChildren(node) - 1 do
        collectParts(getChildAt(node, i), parts)
    end
end


function PigBoarParts.findParts(root)
    local parts = { scrotum = {}, coated = {}, tusks = {}, tileSource = nil }
    if root ~= nil and root ~= 0 then collectParts(root, parts) end
    parts.found = #parts.coated + #parts.tusks
    return parts
end


--- Show the parts under rootNode for an animal that is entire or not, with tusk stage 0-2.
--- Returns false when the model has no boar parts.
--- @param parts table|nil  a cached PigBoarParts.findParts(rootNode) result
function PigBoarParts.applyToNode(rootNode, entire, tusks, parts)
    if rootNode == nil or rootNode == 0 then return false end

    parts = parts or PigBoarParts.findParts(rootNode)
    if parts.found == 0 then return false end

    for _, node in ipairs(parts.scrotum) do setVisibility(node, entire == true) end
    for _, tusk in ipairs(parts.tusks) do setVisibility(tusk.node, tusk.stage == tusks) end

    -- the sheath and testes wear the body's coat tile
    local source = parts.tileSource
    if source ~= nil and getHasShaderParameter(source, TILE_PARAM) then
        local x, y, z, w = getShaderParameter(source, TILE_PARAM)
        for _, node in ipairs(parts.coated) do
            if getHasShaderParameter(node, TILE_PARAM) then
                setShaderParameter(node, TILE_PARAM, x, y, z, w, false)
            end
        end
    end

    return true
end


--- Apply the animal's parts to its RLRM VisualAnimal (its engine node subtree).
function PigBoarParts.applyVisual(visualAnimal)
    if visualAnimal == nil or visualAnimal.nodes == nil then return end

    local root = visualAnimal.nodes.root
    if root == nil or root == 0 then return end

    if visualAnimal.pbBoarParts == nil or visualAnimal.pbBoarParts.root ~= root then
        visualAnimal.pbBoarParts = PigBoarParts.findParts(root)
        visualAnimal.pbBoarParts.root = root
    end

    local animal = visualAnimal.animal
    local parts = visualAnimal.pbBoarParts
    if parts.found == 0 then
        if animal ~= nil then animal.pbBoarState = nil end
        return
    end

    if animal ~= nil then animal.pbBoarState = stateOf(animal) end
    PigBoarParts.applyToNode(root, PigBoarParts.isEntire(animal), PigBoarParts.tuskStage(animal), parts)
end


function PigBoarParts.refresh(animal)
    if animal ~= nil and animal.visualAnimal ~= nil then PigBoarParts.applyVisual(animal.visualAnimal) end
end


-- refresh an animal whose visual shows parts that are out of date
local function refreshIfStale(animal)
    if animal ~= nil and animal.pbBoarState ~= nil and animal.pbBoarState ~= stateOf(animal) then
        PigBoarParts.refresh(animal)
    end
end


local function guarded(fn, ...)
    local ok, err = pcall(fn, ...)
    if not ok then print(TAG .. " " .. tostring(err)) end
end


-- fn(animal) for every animal of every pig pen with a cluster system
local function forEachPig(fn)
    local husbandrySystem = g_currentMission ~= nil and g_currentMission.husbandrySystem or nil
    if husbandrySystem == nil or AnimalType == nil then return end

    for _, placeable in ipairs(husbandrySystem.placeables) do
        local clusterSystem = placeable.getClusterSystem ~= nil and placeable:getClusterSystem() or nil
        local isPigPen = placeable.getAnimalTypeIndex ~= nil and placeable:getAnimalTypeIndex() == AnimalType.PIG

        if clusterSystem ~= nil and isPigPen and clusterSystem.animals ~= nil then
            for _, animal in ipairs(clusterSystem.animals) do fn(animal) end
        end
    end
end


-- ---------------------------------------------------------------------------
-- RLRM hooks
-- ---------------------------------------------------------------------------

function PigBoarParts:installHooks()
    if self.hooksInstalled then return true end

    local rlrm = FS25_RealisticLivestockRM
    if rlrm == nil or rlrm.VisualAnimal == nil then return false end

    local loadVisual = rlrm.VisualAnimal.load
    rlrm.VisualAnimal.load = function(visualAnimal, ...)
        local result = loadVisual(visualAnimal, ...)
        guarded(PigBoarParts.applyVisual, visualAnimal)
        return result
    end

    -- Castration: the player who did it mutates the animal, then calls sendEvent; every
    -- other machine (and the server, for a client's request) gets it through run().
    local castrate = rlrm.AnimalCastrateEvent
    if castrate ~= nil then
        local sendEvent = castrate.sendEvent
        castrate.sendEvent = function(object, animal, ...)
            local result = sendEvent(object, animal, ...)
            guarded(PigBoarParts.refresh, animal)
            return result
        end

        local run = castrate.run
        castrate.run = function(event, ...)
            local result = run(event, ...)
            guarded(function()
                local clusterSystem = event.object ~= nil and event.object.getClusterSystem ~= nil and event.object:getClusterSystem() or nil
                if clusterSystem ~= nil and clusterSystem.animals ~= nil then
                    for _, animal in ipairs(clusterSystem.animals) do refreshIfStale(animal) end
                end
            end)
            return result
        end
    end

    self.hooksInstalled = true
    return true
end


-- ---------------------------------------------------------------------------
-- The livestock trailer
-- ---------------------------------------------------------------------------

--- Note on each trailer place which animal it is about to hold, in the order the base game fills them.
function PigBoarParts.onUpdateAnimals(trailer)
    local spec = trailer.spec_livestockTrailer
    if spec == nil or spec.clusterSystem == nil or spec.animalTypeIndexToPlaces == nil then return end

    local animalType = trailer.getCurrentAnimalType ~= nil and trailer:getCurrentAnimalType() or nil
    local places = animalType ~= nil and spec.animalTypeIndexToPlaces[animalType.typeIndex] or nil
    if places == nil or places.slots == nil then return end

    for _, slot in ipairs(places.slots) do slot.pbBoarAnimal = nil end

    local index = 1
    for _, cluster in ipairs(spec.clusterSystem:getClusters()) do
        for _ = 1, cluster:getNumAnimals() do
            local slot = places.slots[index]
            if slot ~= nil then slot.pbBoarAnimal = cluster end
            index = index + 1
        end
    end
end


--- The trailer loaded a place's model: give it that animal's parts.
function PigBoarParts.onTrailerAnimalLoaded(node, args)
    if node == nil or node == 0 or type(args) ~= "table" or args.slot == nil then return end
    local animal = args.slot.pbBoarAnimal
    if animal == nil then return end
    PigBoarParts.applyToNode(node, PigBoarParts.isEntire(animal), PigBoarParts.tuskStage(animal))
end


function PigBoarParts:installTrailerHooks()
    if self.trailerHooksInstalled then return true end
    if LivestockTrailer == nil or LivestockTrailer.updateAnimals == nil or LivestockTrailer.onAnimalLoaded == nil then return false end

    LivestockTrailer.updateAnimals = Utils.prependedFunction(LivestockTrailer.updateAnimals, function(trailer)
        guarded(PigBoarParts.onUpdateAnimals, trailer)
    end)

    -- the loader calls back (trailer, node, failedReason, args)
    LivestockTrailer.onAnimalLoaded = Utils.appendedFunction(LivestockTrailer.onAnimalLoaded, function(_, node, _, args)
        guarded(PigBoarParts.onTrailerAnimalLoaded, node, args)
    end)

    self.trailerHooksInstalled = true
    return true
end


-- ---------------------------------------------------------------------------
-- Mod event listener
-- ---------------------------------------------------------------------------

function PigBoarParts:loadMap(_)
    if not self.trailerHooksInstalled then
        print(TAG .. " the base game's LivestockTrailer was not found - boars in trailers show the model's defaults")
    end

    if not self.hooksInstalled then
        if self:installHooks() then
            print(TAG .. " hooks installed late (loadMap) - RLRM loaded after this mod")
            forEachPig(function(animal) guarded(PigBoarParts.refresh, animal) end)
        else
            print(TAG .. " FS25_RealisticLivestockRM not found - boar parts in pens disabled")
            return
        end
    end

    g_messageCenter:subscribe(MessageType.DAY_CHANGED, self.onDayChanged, self)

    addConsoleCommand("pbBoarParts", "Re-check the boar parts on every pig now and report the counts", "consoleCommandBoarParts", self)
    self.consoleCommandAdded = true
end


function PigBoarParts:deleteMap()
    if g_messageCenter ~= nil then g_messageCenter:unsubscribeAll(self) end
    if self.consoleCommandAdded then
        removeConsoleCommand("pbBoarParts")
        self.consoleCommandAdded = false
    end
end


--- Catch anything that changed without passing our hooks (the herdsman castrating, a birthday).
function PigBoarParts:onDayChanged()
    forEachPig(function(animal) guarded(refreshIfStale, animal) end)
end


function PigBoarParts:consoleCommandBoarParts()
    local entire, young, old, castrated, female, noModel, noVisual = 0, 0, 0, 0, 0, 0, 0

    forEachPig(function(animal)
        if animal.visualAnimal == nil then
            noVisual = noVisual + 1
            return
        end

        guarded(PigBoarParts.refresh, animal)
        if animal.gender ~= "male" then
            female = female + 1
        elseif animal.pbBoarState == nil then
            noModel = noModel + 1     -- a boar piglet or grower: those models have no boar parts
        elseif animal.isCastrated then
            castrated = castrated + 1
        else
            entire = entire + 1
            local stage = PigBoarParts.tuskStage(animal)
            if stage == 1 then young = young + 1 elseif stage == 2 then old = old + 1 end
        end
    end)

    return string.format("BoarParts: %d entire boars (%d with young tusks, %d with grown tusks); %d castrated; "
        .. "%d sows and gilts; %d young males (no boar model); %d pigs without a visual",
        entire, young, old, castrated, female, noModel, noVisual)
end


if not PigBoarParts:installHooks() then
    print(TAG .. " RLRM not loaded yet at source time - retrying in loadMap")
end
PigBoarParts:installTrailerHooks()

addModEventListener(PigBoarParts)
