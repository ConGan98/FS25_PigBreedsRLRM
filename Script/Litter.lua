-- =============================================================================
-- Litter.lua  -  Pig Breeds Pack for RLRM
-- Litter size per breed.
--
-- RLRM draws a litter in AnimalReproduction.generateRandomOffspring(mother) from the
-- animal TYPE's pregnancy data (every pig breed: average 12, most 16). For a sow of one
-- of the pack's breeds, the draw is made from that breed's own data instead
-- (PigBreedsData.litters, built with RLRM's own RLMapBridge.buildPregnancyData, so the
-- spread is RLRM's: most litters are the average, a few are smaller or larger). The
-- type's data is put back straight after, so every other animal is drawn as before.
--
-- RLRM's tables live in RLRM's own mod environment, FS25_RealisticLivestockRM: another
-- mod doesn't see them as globals (4 Dec: looked up as globals, the hook never went in
-- in the game - the sim runs RLRM in the global table, so it passed there). Mods load
-- in name order, this one before RLRM, so the hook goes in at loadMap; at source time
-- only when RLRM is already there.
-- =============================================================================

PigBreedsLitter = {
    installed = false,
    pregnancies = {},   -- subtype name -> pregnancy data
}

local TAG = "[PigBreedsRLRM] Litter:"


-- RLRM's AnimalReproduction and RLMapBridge: in RLRM's mod environment in the game, globals in the sim
local function rlrmTables()
    local env = FS25_RealisticLivestockRM
    local reproduction = env ~= nil and env.AnimalReproduction or AnimalReproduction
    local bridge = env ~= nil and env.RLMapBridge or RLMapBridge
    return reproduction, bridge
end


-- the breed's pregnancy data for this sow, or nil when she isn't one of the pack's sows
function PigBreedsLitter.pregnancyFor(animal)
    if animal == nil or animal.subTypeIndex == nil or g_currentMission == nil then return nil end
    local animalSystem = g_currentMission.animalSystem
    local subType = animalSystem ~= nil and animalSystem:getSubTypeByIndex(animal.subTypeIndex) or nil
    local name = subType ~= nil and subType.name or nil
    local litter = name ~= nil and PigBreedsData.litters[name] or nil
    if litter == nil then return nil end

    local pregnancy = PigBreedsLitter.pregnancies[name]
    if pregnancy == nil then
        pregnancy = PigBreedsLitter.bridge.buildPregnancyData(litter[1], litter[2])
        PigBreedsLitter.pregnancies[name] = pregnancy
    end
    return pregnancy
end


function PigBreedsLitter.install()
    if PigBreedsLitter.installed then return true end
    local reproduction, bridge = rlrmTables()
    if reproduction == nil or reproduction.generateRandomOffspring == nil or bridge == nil
        or bridge.buildPregnancyData == nil then
        return false
    end
    PigBreedsLitter.bridge = bridge

    -- RLRM's Animal:generateRandomOffspring looks this up on every draw, so replacing it here is enough
    local original = reproduction.generateRandomOffspring
    reproduction.generateRandomOffspring = function(animal, ...)
        local found, pregnancy = pcall(PigBreedsLitter.pregnancyFor, animal)
        if not found or pregnancy == nil then
            return original(animal, ...)
        end

        local animalType = g_currentMission.animalSystem:getTypeByIndex(animal.animalTypeIndex)
        if animalType == nil then
            return original(animal, ...)
        end

        local typePregnancy = animalType.pregnancy
        animalType.pregnancy = pregnancy
        local ok, children = pcall(original, animal, ...)
        animalType.pregnancy = typePregnancy
        if not ok then
            error(children, 0)
        end
        return children
    end

    PigBreedsLitter.installed = true
    print(TAG .. " litter sizes per breed installed")
    return true
end


PigBreedsLitter.install()

addModEventListener({
    loadMap = function()
        if not PigBreedsLitter.install() then
            print(TAG .. " RLRM's AnimalReproduction not found: litters stay RLRM's")
        end
    end,
})
