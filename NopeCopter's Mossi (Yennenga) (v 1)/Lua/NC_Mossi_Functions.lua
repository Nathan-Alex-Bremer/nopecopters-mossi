-- JFD_Civs_AfghanistanZahirShah_Functions
-- Author: JFD
-- DateCreated: 2/15/2014 6:33:36 PM
--==========================================================================================================================
-- INCLUDES
--==========================================================================================================================
------------------------------------------------------------------------------------------------------------------------
include("FLuaVector.lua")
include("PlotIterators.lua")
include("RouteConnections.lua")
include("IconSupport.lua")
WARN_NOT_SHARED = false; include( "SaveUtils" ); MY_MOD_NAME = "ncMossi";
--include("UniqueDiplomacyUtilsV2.lua")
--==========================================================================================================================
-- GLOBALS
--==========================================================================================================================
------------------------------------------------------------------------------------------------------------------------
local g_ConvertTextKey  = Locale.ConvertTextKey
local g_MapGetPlot		= Map.GetPlot
local g_MathCeil		= math.ceil
local g_MathFloor		= math.floor
local g_MathMax			= math.max
local g_MathMin			= math.min
				
local Players 			= Players
local HexToWorld 		= HexToWorld
local ToHexFromGrid 	= ToHexFromGrid
local Teams 			= Teams
--==========================================================================================================================
-- UTILITIES
--==========================================================================================================================
------------------------------------------------------------------------------------------------------------------------
-- CORE UTILITIES
------------------------------------------------------------------------------------------------------------------------
--HasTrait
function HasTrait(player, traitID)
	if Player.HasTrait then 
		return player:HasTrait(traitID)
	else
		local leaderType = GameInfo.Leaders[player:GetLeaderType()].Type
		local traitType  = GameInfo.Traits[traitID].Type
		for row in GameInfo.Leader_Traits("LeaderType = '" .. leaderType .. "' AND TraitType = '" .. traitType .. "'") do
			return true
		end
	end
	return false
end

----------------------------------------------------------------------------------------------------------------------------
-- JFD_IsCivilisationActive
function JFD_IsCivilizationActive(civilizationID)
	for iSlot = 0, GameDefines.MAX_MAJOR_CIVS-1, 1 do
		local slotStatus = PreGame.GetSlotStatus(iSlot)
		if (slotStatus == SlotStatus["SS_TAKEN"] or slotStatus == SlotStatus["SS_COMPUTER"]) then
			if PreGame.GetCivilization(iSlot) == civilizationID then
				return true
			end
		end
	end
	return false
end

function Neirai_GetNearestCity(pPlayer, pPlot)
    local distance = 9999
    local cNearestCity = nil
    for cCity in pPlayer:Cities() do
        local pCityPlot = cCity:Plot()
        local between = Map.PlotDistance(pCityPlot:GetX(), pCityPlot:GetY(), pPlot:GetX(), pPlot:GetY())
        if (between < distance) and (between > 0) then
            distance = between
            cNearestCity = cCity
        end
    end
    return cNearestCity
end

-- Adapted from TopHat's France, but hopefully not horribly bugged
function GetTraitPlayerFromTeam(teamID, traitID)
	local iTeam = 0
	for iPlayer = 0, GameDefines.MAX_MAJOR_CIVS-1, 1 do
		local pPlayer = Players[iPlayer]
		if pPlayer and pPlayer:GetCivilizationType() == civilizationID then -- TODO: If this doesn't work, bypass HasTrait entirely here
			iTeam = pPlayer:GetTeam()
			if iTeam == teamID then
				return pPlayer
			end
		end
	end
	return nil
end

function GetTradeRoutesFromCity(pCity)
	local pOwner = Players[pCity:GetOwner()]
	local tLocalRoutes = {}
	local iVal = 1
	for k, v in pairs(pOwner:GetTradeRoutes()) do
		if v.FromCity == pCity then
			tLocalRoutes[iVal] = v
			iVal = iVal + 1
		end
	end
	return tLocalRoutes
end

function GetNumTradeRoutesFromCity(pCity)
	local pOwner = Players[pCity:GetOwner()]
	local iVal = 1
	for k, v in pairs(pOwner:GetTradeRoutes()) do
		if v.FromCity == pCity then
			iVal = iVal + 1
		end
	end
	return iVal
end

------------------------------------------------------------------------------------------------------------------------
-- GetPlayerByCivilization
------------------------------------------------------------------------------------------------------------------------
function GetPlayerByCivilization(civilizationType)
	for _, pPlayer in pairs(Players) do
		if pPlayer and pPlayer:GetCivilizationType() == civilizationType then 
			return pPlayer
		end
	end
end
------------------------------------------------------------------------------------------------------------------------
-- MOD UTILITIES
------------------------------------------------------------------------------------------------------------------------
--Game_IsCPActive
function Game_IsCPActive()
	for _, mod in pairs(Modding.GetActivatedMods()) do
		if mod.ID == "d1b6328c-ff44-4b0d-aad7-c657f83610cd" then
			return true
		end
	end
	return false
end
local g_IsCPActive = (Game_IsCPActive() and Player.HasStateReligion)
------------------------------------------------------------------------------------------------------------------------
--Game_IsVMCActive
function Game_IsVMCActive()
	for _, mod in pairs(Modding.GetActivatedMods()) do
		if mod.ID == "d1b6328c-ff44-4b0d-aad7-c657f83610cd" then
			return true
		end
	end
	return false
end
local g_IsVMCActive = Game_IsVMCActive()
--==========================================================================================================================
-- GAME DEFINES
--==========================================================================================================================
------------------------------------------------------------------------------------------------------------------------
local defineMaxMajorCivs = GameDefines["MAX_MAJOR_CIVS"]
local defineMaxMinorCivs = GameDefines["MAX_MINOR_CIVS"]
--==========================================================================================================================
-- UNIQUE FUNCTIONS
--==========================================================================================================================
------------------------------------------------------------------------------------------------------------------------
-- GLOBALS
------------------------------------------------------------------------------------------------------------------------
local civilizationBarbarianID = 63
local civilizationID = GameInfoTypes["CIVILIZATION_NC_MOSSI"]
local bIsActive = JFD_IsCivilizationActive(civilizationID)
local traitMossiID = GameInfoTypes["TRAIT_NC_MOSSI"]

local buildingNaabaCourtID = GameInfoTypes["BUILDING_NC_NAABA_COURT"]
local buildingPalaceDummyID = GameInfoTypes["BUILDING_DUMMY_NC_MOSSI_PALACE"]
local buildingFounderHadHorsesID = GameInfoTypes["BUILDING_DUMMY_NC_MOSSI_FOUNDER_HORSES"]

local unitCombatMountedID = GameInfoTypes["UNITCOMBAT_MOUNTED"]

local iSettler = GameInfoTypes["UNIT_SETTLER"]

local iHorses = GameInfoTypes["RESOURCE_HORSE"]


local promotionFromHorseCityID = GameInfoTypes["PROMOTION_NC_MOSSI_FROM_HORSE_CITY"]

local unitNakombseID = GameInfoTypes["UNIT_NC_NAKOMBSE"]
local unitNakombseSettleID = GameInfoTypes["UNIT_NC_NAKOMBSE_SETTLE"]

local iPracticalNumCivs = (GameDefines.MAX_MAJOR_CIVS - 1)
------------------------------------------------------------------------------------------------------------------------
-- FUNCTIONS
------------------------------------------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------------------------------------------
-- UA: Mounted units generate Culture when built, promoted, or killed
----------------------------------------------------------------------------------------------------------------------------

-- Taken from Canaan
function NC_Mossi_UA_CityTrained(iPlayerID, iCity, iUnit, bGold)
	-- print("NC_Mossi_UA_CityTrained: Running...")
	
	local pPlayer = Players[iPlayerID]
	
	if not pPlayer or not pPlayer:IsAlive() then return end
	if pPlayer:GetCivilizationType() == civilizationID then
		local iEra = pPlayer:GetCurrentEra()
		local pCity = pPlayer:GetCityByID(iCity)
		local pUnit = pPlayer:GetUnitByID(iUnit)
		if not pUnit then return end
		if pUnit:GetUnitCombatType() == unitCombatMountedID then
			-- print("NC_Mossi_UA_CityTrained: Mounted unit built")
			
			pPlayer:ChangeJONSCulture(5 * (iEra + 1))
		end
		
		-- UB: Setting up has Horses promotion
		-- TODO: Give promotion if constructing city has Horses (just loop over tiles, maintaining a tracker isn't worth it)
		if pUnit:GetUnitType() == iSettler or pUnit:GetUnitType() == unitNakombseID then
			for i = 0, pCity:GetNumCityPlots() - 1, 1 do
				local cityPlot = pCity:GetCityIndexPlot(i)
				
				if cityPlot:GetWorkingCity() == pCity and (cityPlot:GetResourceType() == iHorses) then
					-- print("NC_Mossi_UA_CityTrained: City has Horses and unit type is valid, giving bonuses")
					pUnit:SetHasPromotion(promotionFromHorseCityID, true)
					break
				end
			end
		end
	end
end

function NC_Mossi_UA_UnitPromoted(playerID, unitID, promotionID)
	-- print("NC_Mossi_UA_UnitPromoted: Running...")
	local pPlayer = Players[playerID]
	local pUnit = pPlayer:GetUnitByID(unitID)
	local iEra = pPlayer:GetCurrentEra()
	if pPlayer:GetCivilizationType() == civilizationID then
		if pUnit:GetUnitCombatType() == unitCombatMountedID then
			-- print("NC_Mossi_UA_UnitPromoted: Mounted unit promoted")
			
			pPlayer:ChangeJONSCulture(5 * (iEra + 1))
		end
	end
end

function NC_Mossi_UA_UnitPrekill(unitOwnerID, unitID, unitType, plotX, plotY, isDelay, killingPlayerID)
	-- print("NC_Mossi_UA_UnitPrekill: Running...")
	local pPlayer = Players[unitOwnerID]
	local iEra = pPlayer:GetCurrentEra()
	if unitOwnerID == killingPlayerID then return end
	if (not pPlayer) then return end
	if (not pPlayer:IsAlive()) then return end

	if not isDelay then return end

	-- print("NC_Mossi_UA_UnitPrekill: Running for real...")
	
	local pUnit = pPlayer:GetUnitByID(unitID)
	if pPlayer:GetCivilizationType() == civilizationID then
		if pUnit:GetUnitCombatType() == unitCombatMountedID then
			-- print("NC_Mossi_UA_UnitPrekill: Mounted unit killed")
			
			pPlayer:ChangeJONSCulture(10 * (iEra + 1))
		end
	end
end

if bIsActive then
	GameEvents.CityTrained.Add(NC_Mossi_UA_CityTrained)
	GameEvents.UnitPromoted.Add(NC_Mossi_UA_UnitPromoted)
	GameEvents.UnitPrekill.Add(NC_Mossi_UA_UnitPrekill)
end

----------------------------------------------------------------------------------------------------------------------------------------------------------------
-- UA: City Connections provide Culture and another bonus to both your capital and the connected city - Production if the city is a capital, and Food otherwise
----------------------------------------------------------------------------------------------------------------------------------------------------------------

local buildingMossiCultureDummyID = GameInfoTypes["BUILDING_NC_MOSSI_CULTURE_DUMMY"]
local buildingMossiProductionDummyID = GameInfoTypes["BUILDING_NC_MOSSI_PRODUCTION_DUMMY"]
local buildingMossiFoodDummyID = GameInfoTypes["BUILDING_NC_MOSSI_FOOD_DUMMY"]
local buildingMossiHappinessDummyID = GameInfoTypes["BUILDING_NC_MOSSI_HAPPINESS_DUMMY"]

function NC_Mossi_UA_PlayerDoTurn(playerID)
	-- print("NC_Mossi_UA_PlayerDoTurn: Running...")
	local pPlayer = Players[playerID]
    if (pPlayer:IsAlive() and pPlayer:GetCivilizationType() == civilizationID) then 
		local pCapital = pPlayer:GetCapitalCity()
		for city in pPlayer:Cities() do
		
			-- Remove dummies
			-- print("NC_Mossi_UA_PlayerDoTurn: Removing dummies")
			city:SetNumRealBuilding(buildingMossiCultureDummyID, 0)
			city:SetNumRealBuilding(buildingMossiProductionDummyID, 0)
			city:SetNumRealBuilding(buildingMossiFoodDummyID, 0)
			
			-- Reapply dummies
			if (city:GetID() ~= pCapital:GetID()) then
				if (isCityConnected(pPlayer, pPlayer:GetCapitalCity(), city, "Road", false, false, nil)) then
					-- print("NC_Mossi_UA_PlayerDoTurn: City is connected to capital, providing Culture bonus")
					city:SetNumRealBuilding(buildingMossiCultureDummyID, 1) 
					pCapital:SetNumRealBuilding(buildingMossiCultureDummyID, (pCapital:GetNumRealBuilding(buildingMossiCultureDummyID) + 1))
					
					if (city:IsOriginalCapital() or city:GetNumRealBuilding(buildingPalaceDummyID) > 0) then
						city:SetNumRealBuilding(buildingMossiProductionDummyID, 1) 
						pCapital:SetNumRealBuilding(buildingMossiProductionDummyID, (pCapital:GetNumRealBuilding(buildingMossiProductionDummyID) + 1))
						-- print("NC_Mossi_UA_PlayerDoTurn: City is Capital, providing Production bonus")
					else
						city:SetNumRealBuilding(buildingMossiFoodDummyID, 1) 
						pCapital:SetNumRealBuilding(buildingMossiFoodDummyID, (pCapital:GetNumRealBuilding(buildingMossiFoodDummyID) + 1))
						-- print("NC_Mossi_UA_PlayerDoTurn: City is NOT Capital, providing Food bonus")
					end
				end
			end
		end
	end
end

if bIsActive then
	GameEvents.PlayerDoTurn.Add(NC_Mossi_UA_PlayerDoTurn)
end

----------------------------------------------------------------------------------------------------------------------------
-- UU: At Level 4, may be expended to found a city with a (fake) Palace, or to build a (fake) Palace in another city
----------------------------------------------------------------------------------------------------------------------------
-- Mostly stolen from Visigoths

function promotionCulture(ownerId, unitId, ePromotion)
	-- print("promotionCulture: Running...")
	local player = Players[ownerId]
	local unit = player:GetUnitByID(unitId)
	if unit:GetUnitType() == unitNakombseID or unit:GetUnitType() == unitNakombseSettleID then
		-- print("promotionCulture: Unit is valid")
		if unit:GetLevel() == 4 then
			-- print("promotionCulture: Unit is Level 4, becoming settler version...")
			settler = player:InitUnit(unitNakombseSettleID, unit:GetX(), unit:GetY())
			settler:Convert(unit)
		end
	end
end
GameEvents.UnitPromoted.Add(promotionCulture)

function militaryBuildings(playerID, unitID, unitTypeID, unitX, unitY, isDelay, killingPlayerID)
	-- print("militaryBuildings: Running...")
	local player = Players[playerID]
	local plot = Map.GetPlot(unitX, unitY)

	if (not player) then return end
	if (not player:IsAlive()) then return end

	if not isDelay then return end

	if unitTypeID == unitNakombseSettleID then
		-- print("militaryBuildings: unit is Nakombse Settler, adding Palace")
		if plot:GetPlotCity() then
			local city = plot:GetPlotCity()
			if load(plot,"cityCheck") == nil then
				city:SetNumRealBuilding(buildingPalaceDummyID, 1)
				save(plot,"cityCheck", true)
			end
		end
	elseif unitTypeID == iSettler then
		-- print("militaryBuildings: City founded by Settler, no Palace for you")
		if plot:GetPlotCity() then
			save(plot,"cityCheck", true)
		end
	end
	local pUnit = player:GetUnitByID(unitID)
	
	-- UB: Adding Has Horse promotion if host city had Horses
	if pUnit:IsHasPromotion(promotionFromHorseCityID) then
		local city = plot:GetPlotCity()
		if city and city:GetOwner() == playerID then
			-- print("militaryBuildings: Founder from a city with Horses, adding Horse dummy")
			city:SetNumRealBuilding(buildingFounderHadHorsesID, 1)
		end
	end
end
GameEvents.UnitPrekill.Add(militaryBuildings)

-- The button code (oh no)

-----------------------------------------------------------------------------
-- Mossi UU can place a Palace in a city (Button Code)
-----------------------------------------------------------------------------
function NC_Mossi_IsPalacePossible(unit)
	local pBool = false;
	local pPlayer = Players[unit:GetOwner()]
	local pCap = pPlayer:GetCapitalCity()
	if pPlayer:GetCivilizationType() == civilizationID then
		if unit:GetUnitType() == unitNakombseSettleID then -- TODO: Replace with variable
			-- print("NC_Mossi_IsPalacePossible: Mossi has a Nakombse Settler")
			local pPlot = unit:GetPlot();
			if unit:MovesLeft() <= 1 then return pBool end
			if pPlot then
				if (pPlot:IsOwned()) and (pPlot:GetOwner() == unit:GetOwner()) then	
					-- print("NC_Mossi_IsPalacePossible: Nakombse Settler on own land")
					if pPlot:IsCity() then
						-- print("NC_Mossi_IsPalacePossible: Nakombse Settler in city")
						local pPlotOwner = Players[pPlot:GetOwner()]
						local targetCity = pPlot:GetPlotCity()
						
						if (targetCity:GetOwner() == pPlot:GetOwner()) and (not targetCity:IsHasBuilding(buildingPalaceDummyID)) and (not targetCity:IsOriginalCapital()) then
							-- print("NC_Mossi_IsPalacePossible: Everything checks out")
							pBool = true;
						end
					end
				end
			end
		end
	end
	return pBool
end

function NC_Mossi_MakeCityIntoCapital(iPlayer, pUnit)
	-- print("NC_Mossi_MakeCityIntoCapital: Running...")
	local pPlayer = Players[iPlayer]
	local pUnitPlot = pUnit:GetPlot();
	local pCity = pUnitPlot:GetPlotCity()
	pCity:SetNumRealBuilding(buildingPalaceDummyID, 1)
	pUnit:Kill()

	if pPlayer:IsHuman() then
		Events.GameplayAlertMessage(pCity:GetName() .. "has been given a Mossi Palace!")
	end

end

function MakeCityIntoCapital_UnitActionButton()
	local pUnit = UI.GetHeadSelectedUnit();
	local iPlayer = Game.GetActivePlayer()
	NC_Mossi_MakeCityIntoCapital(iPlayer, pUnit)
end

function NC_Mossi_SerialEventUnitInfoDirty()
	local pUnit = UI.GetHeadSelectedUnit();
	if (not pUnit) then return end
	if NC_Mossi_IsPalacePossible(pUnit) then
		Controls.UnitActionButton:SetHide(false)
	else
		Controls.UnitActionButton:SetHide(true)
	end
	
	local buildCityButtonActive = pUnit:IsFound();
				
	local primaryStack = ContextPtr:LookUpControl("/InGame/WorldView/UnitPanel/PrimaryStack")
	local primaryStretchy = ContextPtr:LookUpControl("/InGame/WorldView/UnitPanel/PrimaryStretchy")
	primaryStack:CalculateSize();
	primaryStack:ReprocessAnchoring();

	local stackSize = primaryStack:GetSize();
	local stretchySize = primaryStretchy:GetSize();
	local buildCityButtonSize = 0
	if buildCityButtonActive then
		if OptionsManager.GetSmallUIAssets() and not UI.IsTouchScreenEnabled() then
			buildCityButtonSize = 36;
		else
			buildCityButtonSize = 60;
		end
	end
	primaryStretchy:SetSizeVal( stretchySize.x, stackSize.y + buildCityButtonSize + 348 );
end

local function NC_Mossi_MakeCity_UpdateUnitInfoPanel()
	if (not OptionsManager.GetSmallUIAssets()) then
		Controls.UnitActionButton:SetSizeVal(50,50)
		Controls.UnitActionIcon:SetSizeVal(64,64)
		Controls.UnitActionIcon:SetTexture("BedouinsCampFlag45.dds")
	else
		Controls.UnitActionButton:SetSizeVal(36,36)
		Controls.UnitActionIcon:SetSizeVal(45,45)
		Controls.UnitActionIcon:SetTexture("BedouinsCampFlag45.dds")
	end
	Controls.UnitActionIcon:LocalizeAndSetToolTip("TXT_KEY_UNIT_NC_MOSSI_FOUND_PALACE_HELP")
	Controls.UnitActionButton:ChangeParent(ContextPtr:LookUpControl("/InGame/WorldView/UnitPanel/PrimaryStack"))
end

local function Mossi_MakePalace_Initialize()	
	Events.LoadScreenClose.Add(NC_Mossi_MakeCity_UpdateUnitInfoPanel);
	Events.SerialEventUnitInfoDirty.Add(NC_Mossi_SerialEventUnitInfoDirty);
end


-----------------------------------------------------------------------------
-- AI Functionality
-----------------------------------------------------------------------------
function NC_Mossi_AIDoTurn(playerID)
	local pPlayer = Players[playerID]
	local pCap = pPlayer:GetCapitalCity()
	local pPlayerTeam = Teams[pPlayer:GetTeam()]
	
	if not pPlayer:IsHuman() then
		if pPlayer:GetCivilizationType() == civilizationID then
			if pPlayer:HasUnitOfClassType(unitSettlerClassID) then -- TODO: FIX
				-- print("NC_Mossi_AIDoTurn: Mossi has Nakombse Settler")
			
				for pUnit in pPlayer:Units() do
					if NC_Mossi_IsPalacePossible(pUnit) then
						-- print("NC_Mossi_AIDoTurn: Mossi unit can create a city")
						local pPlot = pUnit:GetPlot()
						if JFD_GetRandom(1, 100) >= 75 then
							-- print("NC_Mossi_AIDoTurn: Rolled a success, expending unit for Palace...")
							local pUnitPlot = pUnit:GetPlot();
							local pCity = pUnitPlot:GetPlotCity()
							pCity:SetNumRealBuilding(buildingFakePalaceID, 1)
							pUnit:Kill()
							
						end
						-- end
						--end
					end
				end
			end
			
		end
	end
	
end

-----------------------------------------------------------------------------
if bIsActive then	
	Controls.UnitActionButton:RegisterCallback(Mouse.eLClick, MakeCityIntoCapital_UnitActionButton);
	IconHookup(0, 45, "NC_MOSSI_PALACE_FLAG", Controls.UnitActionIcon)
	Mossi_MakePalace_Initialize();

	GameEvents.PlayerDoTurn.Add(NC_Mossi_AIDoTurn)
end

----------------------------------------------------------------------------------------------------------------------------
-- UB: Creates a source of Horses if the city was founded by a unit from a city with Horses
----------------------------------------------------------------------------------------------------------------------------

function NC_Mossi_UB_CityConstructed(playerID, cityID, buildingID)
	-- print("NC_Mossi_UB_CityConstructed: Running...")
	local pPlayer = Players[playerID]
	local team = Teams[pPlayer:GetTeam()]
	if not pPlayer:GetCivilizationType() == civilizationID then return end
	local pCity = pPlayer:GetCityByID(cityID)
	
	if buildingID == buildingNaabaCourtID then
		-- print("NC_Mossi_UB_CityConstructed: Building Naaba Court")
		if pCity:IsHasBuilding(buildingFounderHadHorsesID) then
			-- print("NC_Mossi_UB_CityConstructed: Founder of city had Horses")
			
			for i = 0, pCity:GetNumCityPlots() - 1, 1 do
				local cityPlot = pCity:GetCityIndexPlot(i)
				
				if cityPlot:GetWorkingCity() == pCity then
					if (cityPlot:GetImprovementType() == -1) and (cityPlot:GetResourceType() == -1) and (cityPlot:CanHaveResource(iHorses)) then
						cityPlot:SetResourceType(iHorses, 2)
						break
					end
				end
			end
			
			-- Remove dummy building to avoid farming Horses
			pCity:SetNumRealBuilding(buildingFounderHadHorsesID, 0)
		end
	end
end

if bIsActive then
	GameEvents.CityConstructed.Add(NC_Mossi_UB_CityConstructed)
end	

-----------------------------------------------------------------------------------------------------------------------------------------------------------
-- UB: When connected to your original capital, provides +1 Happiness to this city, and +1/3 Happiness to the capital and any other capitals connected to your original capital
-----------------------------------------------------------------------------------------------------------------------------------------------------------

function NC_Mossi_UB_PlayerDoTurn(playerID)
	-- print("NC_Mossi_UB_PlayerDoTurn: Running...")
	local pPlayer = Players[playerID]
    if (pPlayer:IsAlive() and pPlayer:GetCivilizationType() == civilizationID) then 
	
		local pCapital = pPlayer:GetCapitalCity()
		local connectedUBCount = 0
		for pCity in pPlayer:Cities() do
			-- print("NC_Mossi_UB_PlayerDoTurn: Checking city (counting UBs)")
		
			-- Remove dummies
			pCity:SetNumRealBuilding(buildingMossiHappinessDummyID, 0)
			
			-- Count UBs connected to capital
			if (pCity:GetID() ~= pCapital:GetID()) then
				if pCity:IsHasBuilding(buildingNaabaCourtID) then
					-- print("NC_Mossi_UB_PlayerDoTurn: City has UB")
					if (isCityConnected(pPlayer, pPlayer:GetCapitalCity(), pCity, "Road", false, false, nil)) then
						-- print("NC_Mossi_UB_PlayerDoTurn: City has UB and is connected to capital, adding dummy and updating count")
						connectedUBCount = connectedUBCount + 1
						
						pCity:SetNumRealBuilding(buildingMossiHappinessDummyID, 1)
					end
				end
			end
		end

		-- print("NC_Mossi_UB_PlayerDoTurn: UB count is " .. connectedUBCount)
		
		-- Apply dummies
		for pCity in pPlayer:Cities() do
			
			-- print("NC_Mossi_UB_PlayerDoTurn: Checking city (applying bonuses to capitals)")
		
			
			-- Reapply dummies
			if (pCity:GetID() == pCapital:GetID()) then
				-- print("NC_Mossi_UB_PlayerDoTurn: City is Mossi capital, providing bonus Happiness")
				pCity:SetNumRealBuilding(buildingMossiHappinessDummyID, math.ceil(connectedUBCount / 3))
			elseif (isCityConnected(pPlayer, pPlayer:GetCapitalCity(), pCity, "Road", false, false, nil)) then				
				if (pCity:IsOriginalCapital() or pCity:GetNumRealBuilding(buildingPalaceDummyID) > 0) then
					-- print("NC_Mossi_UB_PlayerDoTurn: City is captured capital or fake capital, providing bonus Happiness")
					-- Subtract one dummy from the count if the city has a UB
					local minusOwnUB = 0
					if pCity:IsHasBuilding(buildingNaabaCourtID) then
						minusOwnUB = 1
					end
					pCity:SetNumRealBuilding(buildingMossiHappinessDummyID, pCity:GetNumRealBuilding(buildingMossiHappinessDummyID) + math.ceil(connectedUBCount / 3) - minusOwnUB)
				end
			end
		end
	end
end

if bIsActive then
	GameEvents.PlayerDoTurn.Add(NC_Mossi_UB_PlayerDoTurn)
end

print("MossiFunctions.lua loaded!")