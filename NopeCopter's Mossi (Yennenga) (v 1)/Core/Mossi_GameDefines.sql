--=======================================================================================================================
-- MASTER TABLES
--=======================================================================================================================
------------------------------------------------------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS CustomModOptions(Name Text, Value INTEGER, Class INTEGER, DbUpdates INTEGER);
CREATE TABLE IF NOT EXISTS JFD_GlobalUserSettings (Type text, Value integer default 1);
--=======================================================================================================================
-- GAME DEFINES
--=======================================================================================================================


--==========================================================================================================================	
-- BUILDINGS
--==========================================================================================================================		
------------------------------------------------------------------------------------------------------------------------	
-- Buildings
------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Buildings 	
		(Type, 							BuildingClass,	Cost, Happiness, GoldMaintenance, PrereqTech,	Description, 						Help, 										Civilopedia, 							Strategy,								 	ArtDefineTag, MinAreaSize, NeverCapture, Espionage, EspionageModifier, HurryCostModifier, PortraitIndex, IconAtlas)
SELECT	'BUILDING_NC_NAABA_COURT',		BuildingClass,	Cost, Happiness, GoldMaintenance, PrereqTech,	'TXT_KEY_BUILDING_NC_NAABA_COURT',	'TXT_KEY_BUILDING_NC_NAABA_COURT_HELP',		'TXT_KEY_BUILDING_NC_NAABA_COURT_TEXT',	'TXT_KEY_BUILDING_NC_NAABA_COURT_STRATEGY',	ArtDefineTag, MinAreaSize, NeverCapture, Espionage, EspionageModifier, HurryCostModifier, 3, 			 'NC_MOSSI_ICON_ATLAS'
FROM Buildings WHERE Type = 'BUILDING_CIRCUS';	
------------------------------------------------------------------------------------------------------------------------	
-- Building_Flavors
------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Building_Flavors 	
		(BuildingType, 					FlavorType,		Flavor)
SELECT	'BUILDING_NC_NAABA_COURT',	FlavorType,		Flavor
FROM Building_Flavors WHERE BuildingType = 'BUILDING_CIRCUS';

INSERT INTO Building_Flavors 										 
		(BuildingType, 					FlavorType,					Flavor)
VALUES	('BUILDING_NC_NAABA_COURT',	'FLAVOR_HAPPINESS',			10),
		('BUILDING_NC_NAABA_COURT',	'FLAVOR_EXPANSION',  10);	
--------------------------------------------------------------------------------------------------------------------------
-- Building_YieldChanges 
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Building_YieldChanges 	
		(BuildingType, 				YieldType,		Yield)
SELECT	'BUILDING_NC_NAABA_COURT',	YieldType,		Yield
FROM Building_YieldChanges WHERE BuildingType = 'BUILDING_CIRCUS';

--==========================================================================================================================	
-- DUMMY BUILDINGS
--==========================================================================================================================	
------------------------------------------------------------------------------------------------------------------------
-- BuildingClasses
------------------------------------------------------------------------------------------------------------------------	
INSERT INTO BuildingClasses
		(Type, 											DefaultBuilding, 						Description)
VALUES	('BUILDINGCLASS_DUMMY_NC_MOSSI_PALACE',			'BUILDING_DUMMY_NC_MOSSI_PALACE',		'TXT_KEY_BUILDING_PALACE'),
		('BUILDINGCLASS_NC_MOSSI_CULTURE_DUMMY',		'BUILDING_NC_MOSSI_CULTURE_DUMMY',		'TXT_KEY_BUILDING_NC_MOSSI_CULTURE_DUMMY'),
		('BUILDINGCLASS_NC_MOSSI_PRODUCTION_DUMMY',		'BUILDING_NC_MOSSI_PRODUCTION_DUMMY',	'TXT_KEY_BUILDING_NC_MOSSI_PRODUCTION_DUMMY'),
		('BUILDINGCLASS_NC_MOSSI_FOOD_DUMMY',			'BUILDING_NC_MOSSI_FOOD_DUMMY',			'TXT_KEY_BUILDING_NC_MOSSI_FOOD_DUMMY'),
		('BUILDINGCLASS_NC_MOSSI_HAPPINESS_DUMMY',			'BUILDING_NC_MOSSI_HAPPINESS_DUMMY',			'TXT_KEY_BUILDING_NC_MOSSI_HAPPINESS_DUMMY'),
		('BUILDINGCLASS_DUMMY_NC_MOSSI_FOUNDER_HORSES',		'BUILDING_DUMMY_NC_MOSSI_FOUNDER_HORSES',	'TXT_KEY_BUILDING_DUMMY_NC_MOSSI_FOUNDER_HORSES');
--------------------------------------------------------------------------------------------------------------------------
-- Buildings
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO Buildings 	
		(Type, 						 			BuildingClass, 							GreatWorkCount, Cost, FaithCost, PrereqTech, NeverCapture,	MinAreaSize,	Defense,	GreatWorkSlotType,					Description, 										Help,	IconAtlas,	PortraitIndex)
VALUES	('BUILDING_DUMMY_NC_MOSSI_PALACE', 		'BUILDINGCLASS_DUMMY_NC_MOSSI_PALACE', 	1, 				-1,   -1, 		 null, 		 1,				-1,				250,		'GREAT_WORK_SLOT_ART_ARTIFACT',		'TXT_KEY_BUILDING_DUMMY_NC_MOSSI_PALACE',			'TXT_KEY_BUILDING_DUMMY_NC_MOSSI_PALACE_HELP',	'BW_ATLAS_1',	19);


INSERT INTO Buildings 	
		(Type, 						 				BuildingClass, 									GreatWorkCount, Cost, FaithCost, PrereqTech, NeverCapture,	Happiness,	Description, 											Help)
VALUES	('BUILDING_NC_MOSSI_CULTURE_DUMMY', 		'BUILDINGCLASS_NC_MOSSI_CULTURE_DUMMY', 		-1, 			-1,   -1, 		 null, 		 1,				0,			'TXT_KEY_BUILDING_NC_MOSSI_CULTURE_DUMMY',				'TXT_KEY_BUILDING_NC_MOSSI_CULTURE_DUMMY_HELP'),
		('BUILDING_NC_MOSSI_PRODUCTION_DUMMY', 		'BUILDINGCLASS_NC_MOSSI_PRODUCTION_DUMMY', 		-1, 			-1,   -1, 		 null, 		 1,				0,			'TXT_KEY_BUILDING_NC_MOSSI_PRODUCTION_DUMMY',			'TXT_KEY_BUILDING_NC_MOSSI_PRODUCTION_DUMMY_HELP'),
		('BUILDING_NC_MOSSI_FOOD_DUMMY', 			'BUILDINGCLASS_NC_MOSSI_FOOD_DUMMY', 			-1, 			-1,   -1, 		 null, 		 1,				0,			'TXT_KEY_BUILDING_NC_MOSSI_FOOD_DUMMY',					'TXT_KEY_BUILDING_NC_MOSSI_FOOD_DUMMY_HELP'),
		('BUILDING_NC_MOSSI_HAPPINESS_DUMMY', 		'BUILDINGCLASS_NC_MOSSI_HAPPINESS_DUMMY', 		-1, 			-1,   -1, 		 null, 		 1,				1,			'TXT_KEY_BUILDING_NC_MOSSI_HAPPINESS_DUMMY',			'TXT_KEY_BUILDING_NC_MOSSI_HAPPINESS_DUMMY_HELP');

INSERT INTO Buildings 	
		(Type, 						 				BuildingClass, 									GreatWorkCount, Cost, FaithCost, PrereqTech, ConquestProb,	Description, 											Help)
VALUES	('BUILDING_DUMMY_NC_MOSSI_FOUNDER_HORSES', 	'BUILDINGCLASS_DUMMY_NC_MOSSI_FOUNDER_HORSES', 	-1, 			-1,   -1, 		 null, 		 100,			'TXT_KEY_BUILDING_DUMMY_NC_MOSSI_FOUNDER_HORSES',	'TXT_KEY_BUILDING_DUMMY_NC_MOSSI_FOUNDER_HORSES_HELP');

------------------------------------------------------------------------------------------------------------------------	
-- Building_YieldChanges
------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Building_YieldChanges 
		(BuildingType, 									YieldType,			  Yield)
VALUES	('BUILDING_DUMMY_NC_MOSSI_PALACE',			'YIELD_GOLD',			  3),
		('BUILDING_DUMMY_NC_MOSSI_PALACE',			'YIELD_PRODUCTION',		  3),
		('BUILDING_DUMMY_NC_MOSSI_PALACE',			'YIELD_SCIENCE',		  3),
		('BUILDING_DUMMY_NC_MOSSI_PALACE',			'YIELD_CULTURE',		  1),
		('BUILDING_NC_MOSSI_CULTURE_DUMMY',			'YIELD_CULTURE',		  1),
		('BUILDING_NC_MOSSI_PRODUCTION_DUMMY',		'YIELD_PRODUCTION',		  1),
		('BUILDING_NC_MOSSI_FOOD_DUMMY',			'YIELD_FOOD',			  1);
--=======================================================================================================================
-- UNITS
--=======================================================================================================================
------------------------------------------------------------------------------------------------------------------------
-- Units
------------------------------------------------------------------------------------------------------------------------
INSERT INTO Units 	
		(Type, 							Class, PrereqTech, Combat, RangedCombat, Cost, FaithCost, RequiresFaithPurchaseEnabled, Moves, CombatClass, Domain, DefaultUnitAI, MilitarySupport, MilitaryProduction, Pillage, ObsoleteTech, IgnoreBuildingDefense, GoodyHutUpgradeUnitClass, AdvancedStartCost, XPValueAttack, XPValueDefense, MoveRate, Description, 				Help, 								Strategy, 								Civilopedia, 						UnitArtInfo, 				UnitFlagAtlas,				  UnitFlagIconOffset,	 IconAtlas,							 PortraitIndex)
SELECT	'UNIT_NC_NAKOMBSE',				Class, PrereqTech, Combat, RangedCombat, Cost, FaithCost, RequiresFaithPurchaseEnabled, Moves, CombatClass, Domain, DefaultUnitAI, MilitarySupport, MilitaryProduction, Pillage, ObsoleteTech, IgnoreBuildingDefense, GoodyHutUpgradeUnitClass, AdvancedStartCost, XPValueAttack, XPValueDefense, MoveRate, 'TXT_KEY_UNIT_NC_NAKOMBSE',	'TXT_KEY_UNIT_NC_NAKOMBSE_HELP', 	'TXT_KEY_UNIT_NC_NAKOMBSE_STRATEGY', 	'TXT_KEY_UNIT_NC_NAKOMBSE_TEXT',	'ART_DEF_UNIT_NC_NAKOMBSE',	'NC_MOSSI_UNIT_FLAG_ATLAS',   0,					 'NC_MOSSI_ICON_ATLAS',				 2
FROM Units WHERE Type = 'UNIT_KNIGHT';	

INSERT INTO Units 	
		(Type, 							Class, Found, PrereqTech, Combat, RangedCombat, Cost, FaithCost, RequiresFaithPurchaseEnabled, Moves, CombatClass, Domain, DefaultUnitAI, MilitarySupport, MilitaryProduction, Pillage, ObsoleteTech, IgnoreBuildingDefense, GoodyHutUpgradeUnitClass, AdvancedStartCost, XPValueAttack, XPValueDefense, MoveRate, Description, 				Help, 								Strategy, 								Civilopedia, 						UnitArtInfo, 				UnitFlagAtlas,				  UnitFlagIconOffset,	 IconAtlas,							 PortraitIndex)
SELECT	'UNIT_NC_NAKOMBSE_SETTLE',		Class, 1,	  -1,		  Combat, RangedCombat, -1,	  -1,		 -1,						   Moves, CombatClass, Domain, DefaultUnitAI, MilitarySupport, MilitaryProduction, Pillage, -1,			  IgnoreBuildingDefense, GoodyHutUpgradeUnitClass, AdvancedStartCost, XPValueAttack, XPValueDefense, MoveRate, 'TXT_KEY_UNIT_NC_NAKOMBSE',	'TXT_KEY_UNIT_NC_NAKOMBSE_HELP', 	'TXT_KEY_UNIT_NC_NAKOMBSE_STRATEGY', 	'TXT_KEY_UNIT_NC_NAKOMBSE_TEXT',	'ART_DEF_UNIT_NC_NAKOMBSE',	'NC_MOSSI_UNIT_FLAG_ATLAS',   0,					 'NC_MOSSI_ICON_ATLAS',				 2
FROM Units WHERE Type = 'UNIT_KNIGHT';	
------------------------------------------------------------------------------------------------------------------------
-- Unit_AITypes
------------------------------------------------------------------------------------------------------------------------
INSERT INTO Unit_AITypes 	
		(UnitType, 						UnitAIType)
SELECT	'UNIT_NC_NAKOMBSE',	UnitAIType
FROM Unit_AITypes WHERE UnitType = 'UNIT_KNIGHT';

INSERT INTO Unit_AITypes 	
		(UnitType, 						UnitAIType)
SELECT	'UNIT_NC_NAKOMBSE_SETTLE',	UnitAIType
FROM Unit_AITypes WHERE UnitType = 'UNIT_KNIGHT';
------------------------------------------------------------------------------------------------------------------------	
-- Unit_ClassUpgrades
------------------------------------------------------------------------------------------------------------------------		
INSERT INTO Unit_ClassUpgrades 	
		(UnitType, 						UnitClassType)
SELECT	'UNIT_NC_NAKOMBSE',	UnitClassType
FROM Unit_ClassUpgrades WHERE UnitType = 'UNIT_KNIGHT';

INSERT INTO Unit_ClassUpgrades 	
		(UnitType, 						UnitClassType)
SELECT	'UNIT_NC_NAKOMBSE_SETTLE',	UnitClassType
FROM Unit_ClassUpgrades WHERE UnitType = 'UNIT_KNIGHT';
------------------------------------------------------------------------------------------------------------------------
-- Unit_Flavors
------------------------------------------------------------------------------------------------------------------------
INSERT INTO Unit_Flavors
		(UnitType, 						FlavorType, Flavor)
SELECT	'UNIT_NC_NAKOMBSE',	FlavorType, Flavor
FROM Unit_Flavors WHERE UnitType = 'UNIT_KNIGHT';

INSERT INTO Unit_Flavors 										 
		(UnitType, 					FlavorType,					Flavor)
VALUES	('UNIT_NC_NAKOMBSE',	'FLAVOR_EXPANSION',  10);	
------------------------------------------------------------------------------------------------------------------------
-- Unit_FreePromotions
------------------------------------------------------------------------------------------------------------------------
INSERT INTO Unit_FreePromotions 	
		(UnitType, 						PromotionType)
SELECT	'UNIT_NC_NAKOMBSE',	PromotionType
FROM Unit_FreePromotions WHERE UnitType = 'UNIT_KNIGHT';

INSERT INTO Unit_FreePromotions 	
		(UnitType, 						PromotionType)
VALUES	('UNIT_NC_NAKOMBSE',	'PROMOTION_FREE_PILLAGE_MOVES');

INSERT INTO Unit_FreePromotions 	
		(UnitType, 						PromotionType)
SELECT	'UNIT_NC_NAKOMBSE_SETTLE',	PromotionType
FROM Unit_FreePromotions WHERE UnitType = 'UNIT_KNIGHT';	

INSERT INTO Unit_FreePromotions 	
		(UnitType, 						PromotionType)
VALUES	('UNIT_NC_NAKOMBSE_SETTLE',	'PROMOTION_FREE_PILLAGE_MOVES');

--------------------------------------------------------------------------------------------------------------------------
-- Unit_ResourceQuantityRequirements
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO Unit_ResourceQuantityRequirements
		(UnitType, 						ResourceType, Cost)
SELECT	'UNIT_NC_NAKOMBSE',			ResourceType, Cost
FROM Unit_ResourceQuantityRequirements WHERE UnitType = 'UNIT_KNIGHT';

INSERT INTO Unit_ResourceQuantityRequirements
		(UnitType, 						ResourceType, Cost)
SELECT	'UNIT_NC_NAKOMBSE_SETTLE',			ResourceType, Cost
FROM Unit_ResourceQuantityRequirements WHERE UnitType = 'UNIT_KNIGHT';

------------------------------------------------------------------------------------------------------------------------
-- UnitGameplay2DScripts
------------------------------------------------------------------------------------------------------------------------
INSERT INTO UnitGameplay2DScripts 	
		(UnitType, 						SelectionSound, FirstSelectionSound)
SELECT	'UNIT_NC_NAKOMBSE',	SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE UnitType = 'UNIT_KNIGHT';	

INSERT INTO UnitGameplay2DScripts 	
		(UnitType, 						SelectionSound, FirstSelectionSound)
SELECT	'UNIT_NC_NAKOMBSE_SETTLE',	SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE UnitType = 'UNIT_KNIGHT';	
------------------------------------------------------------------------------------------------------------------------
-- UnitPromotions
------------------------------------------------------------------------------------------------------------------------	
INSERT INTO UnitPromotions 
		(Type, 									LostWithUpgrade,  Description, 									Help, 												Sound, 				CannotBeChosen, HasPostCombatPromotions, PortraitIndex, 	IconAtlas, 			PediaType, 			 PediaEntry)
VALUES	('PROMOTION_NC_MOSSI_FROM_HORSE_CITY',	0,				  'TXT_KEY_PROMOTION_NC_MOSSI_FROM_HORSE_CITY',	'TXT_KEY_PROMOTION_NC_MOSSI_FROM_HORSE_CITY_HELP', 	'AS2D_IF_LEVELUP', 	1,				0, 						 59, 				'ABILITY_ATLAS', 	'PEDIA_ATTRIBUTES',  'TXT_KEY_PROMOTION_NC_MOSSI_FROM_HORSE_CITY');
--=======================================================================================================================	
-- LEADERS
--=======================================================================================================================	
------------------------------------------------------------------------------------------------------------------------
-- Leaders
------------------------------------------------------------------------------------------------------------------------			
INSERT INTO Leaders 
		(Type, 								Description, 								Civilopedia, 									CivilopediaTag, 										ArtDefineTag, 						IconAtlas, 								PortraitIndex)
VALUES	('LEADER_NC_MOSSI', 	'TXT_KEY_LEADER_NC_MOSSI',	'TXT_KEY_LEADER_NC_MOSSI_PEDIA', 	'TXT_KEY_CIVILOPEDIA_LEADERS_NC_MOSSI', 	'Yennenga.xml',	'NC_MOSSI_ICON_ATLAS',    1);

UPDATE Leaders
SET VictoryCompetitiveness = 6,
WonderCompetitiveness = 3,
MinorCivCompetitiveness = 4,
Boldness = 10,
DiploBalance = 6,
WarmongerHate = 7,
DenounceWillingness = 7,
DoFWillingness = 5,
Loyalty = 6,
Neediness = 4,
Forgiveness = 6,
Chattiness = 7,
Meanness = 7
WHERE Type = 'LEADER_NC_MOSSI';
------------------------------------------------------------------------------------------------------------------------
-- Leader_MajorCivApproachBiases
------------------------------------------------------------------------------------------------------------------------				
INSERT INTO Leader_MajorCivApproachBiases 
		(LeaderType, 						MajorCivApproachType, 				Bias)
VALUES	('LEADER_NC_MOSSI', 	'MAJOR_CIV_APPROACH_WAR', 			4),
		('LEADER_NC_MOSSI', 	'MAJOR_CIV_APPROACH_HOSTILE', 		5),
		('LEADER_NC_MOSSI', 	'MAJOR_CIV_APPROACH_DECEPTIVE', 	7),
		('LEADER_NC_MOSSI', 	'MAJOR_CIV_APPROACH_GUARDED', 		8),
		('LEADER_NC_MOSSI', 	'MAJOR_CIV_APPROACH_AFRAID', 		2),
		('LEADER_NC_MOSSI', 	'MAJOR_CIV_APPROACH_FRIENDLY', 		4),
		('LEADER_NC_MOSSI', 	'MAJOR_CIV_APPROACH_NEUTRAL', 		4);
------------------------------------------------------------------------------------------------------------------------
-- Leader_MinorCivApproachBiases
------------------------------------------------------------------------------------------------------------------------ 				
INSERT INTO Leader_MinorCivApproachBiases 
		(LeaderType, 						MinorCivApproachType, 				Bias)
VALUES	('LEADER_NC_MOSSI', 	'MINOR_CIV_APPROACH_IGNORE', 		5),
		('LEADER_NC_MOSSI', 	'MINOR_CIV_APPROACH_FRIENDLY', 		5),
		('LEADER_NC_MOSSI', 	'MINOR_CIV_APPROACH_PROTECTIVE', 	4),
		('LEADER_NC_MOSSI', 	'MINOR_CIV_APPROACH_CONQUEST', 		8),
		('LEADER_NC_MOSSI', 	'MINOR_CIV_APPROACH_BULLY', 		6);
------------------------------------------------------------------------------------------------------------------------ 
-- Leader_Flavors
------------------------------------------------------------------------------------------------------------------------				
INSERT INTO Leader_Flavors 
		(LeaderType, 						FlavorType, 						Flavor)
VALUES	('LEADER_NC_MOSSI', 	'FLAVOR_OFFENSE', 					7),
		('LEADER_NC_MOSSI', 	'FLAVOR_DEFENSE', 					6),
		('LEADER_NC_MOSSI', 	'FLAVOR_CITY_DEFENSE', 				5),
		('LEADER_NC_MOSSI', 	'FLAVOR_MILITARY_TRAINING', 		4),
		('LEADER_NC_MOSSI', 	'FLAVOR_RECON', 					5),
		('LEADER_NC_MOSSI', 	'FLAVOR_RANGED', 					5),
		('LEADER_NC_MOSSI', 	'FLAVOR_MOBILE', 					11),
		('LEADER_NC_MOSSI', 	'FLAVOR_NAVAL', 					3),
		('LEADER_NC_MOSSI', 	'FLAVOR_NAVAL_RECON', 				4),
		('LEADER_NC_MOSSI', 	'FLAVOR_NAVAL_GROWTH', 				3),
		('LEADER_NC_MOSSI', 	'FLAVOR_NAVAL_TILE_IMPROVEMENT', 	2),
		('LEADER_NC_MOSSI', 	'FLAVOR_AIR', 						6),
		('LEADER_NC_MOSSI', 	'FLAVOR_EXPANSION', 				10),
		('LEADER_NC_MOSSI', 	'FLAVOR_GROWTH', 					6),
		('LEADER_NC_MOSSI', 	'FLAVOR_TILE_IMPROVEMENT', 			4),
		('LEADER_NC_MOSSI', 	'FLAVOR_INFRASTRUCTURE', 			6),
		('LEADER_NC_MOSSI', 	'FLAVOR_PRODUCTION', 				6),
		('LEADER_NC_MOSSI', 	'FLAVOR_GOLD', 						5),
		('LEADER_NC_MOSSI', 	'FLAVOR_SCIENCE', 					5),
		('LEADER_NC_MOSSI', 	'FLAVOR_CULTURE', 					8),
		('LEADER_NC_MOSSI', 	'FLAVOR_HAPPINESS', 				9),
		('LEADER_NC_MOSSI', 	'FLAVOR_GREAT_PEOPLE', 				5),
		('LEADER_NC_MOSSI', 	'FLAVOR_WONDER', 					3),
		('LEADER_NC_MOSSI', 	'FLAVOR_RELIGION', 					4),
		('LEADER_NC_MOSSI', 	'FLAVOR_DIPLOMACY', 				4),
		('LEADER_NC_MOSSI', 	'FLAVOR_SPACESHIP', 				3),
		('LEADER_NC_MOSSI', 	'FLAVOR_WATER_CONNECTION', 			2),
		('LEADER_NC_MOSSI', 	'FLAVOR_NUKE', 						6),
		('LEADER_NC_MOSSI', 	'FLAVOR_USE_NUKE', 					6),
		('LEADER_NC_MOSSI', 	'FLAVOR_ESPIONAGE', 				7),
		('LEADER_NC_MOSSI', 	'FLAVOR_AIRLIFT', 					5),
		('LEADER_NC_MOSSI', 	'FLAVOR_I_TRADE_DESTINATION', 		5),
		('LEADER_NC_MOSSI', 	'FLAVOR_I_TRADE_ORIGIN', 			7),
		('LEADER_NC_MOSSI', 	'FLAVOR_I_SEA_TRADE_ROUTE', 		5),
		('LEADER_NC_MOSSI', 	'FLAVOR_I_LAND_TRADE_ROUTE', 		7),
		('LEADER_NC_MOSSI', 	'FLAVOR_ARCHAEOLOGY', 				5),
		('LEADER_NC_MOSSI', 	'FLAVOR_AIR_CARRIER', 				5);
--------------------------------------------------------------------------------------------------------------------------
-- Diplomacy_Responses
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO Diplomacy_Responses
		(LeaderType, 		ResponseType, 							 			Response, 																Bias)
VALUES 	('LEADER_NC_MOSSI',	'RESPONSE_AI_DOF_BACKSTAB', 			 			'TXT_KEY_LEADER_NC_MOSSI_DENOUNCE_FRIEND%', 			 				500),
		('LEADER_NC_MOSSI',	'RESPONSE_ATTACKED_HOSTILE', 			 			'TXT_KEY_LEADER_NC_MOSSI_ATTACKED_HOSTILE%', 			 				500),
		('LEADER_NC_MOSSI',	'RESPONSE_DEFEATED', 					 			'TXT_KEY_LEADER_NC_MOSSI_DEFEATED%', 					 				500),
		('LEADER_NC_MOSSI',	'RESPONSE_DOW_GENERIC', 				 			'TXT_KEY_LEADER_NC_MOSSI_DOW_GENERIC%', 				 				500),
		('LEADER_NC_MOSSI',	'RESPONSE_FIRST_GREETING', 				 			'TXT_KEY_LEADER_NC_MOSSI_FIRSTGREETING%', 				 				500),
		('LEADER_NC_MOSSI',	'RESPONSE_RESPONSE_TO_BEING_DENOUNCED',  			'TXT_KEY_LEADER_NC_MOSSI_RESPONSE_TO_BEING_DENOUNCED%',   				500),
		('LEADER_NC_MOSSI',	'RESPONSE_WORK_AGAINST_SOMEONE', 		 			'TXT_KEY_LEADER_NC_MOSSI_DENOUNCE%', 					  				500),
		('LEADER_NC_MOSSI',	'RESPONSE_INFLUENTIAL_ON_AI',  						'TXT_KEY_LEADER_NC_MOSSI_INFLUENTIAL_ON_AI%',   						500),
		('LEADER_NC_MOSSI',	'RESPONSE_INFLUENTIAL_ON_HUMAN', 		 			'TXT_KEY_LEADER_NC_MOSSI_INFLUENTIAL_ON_HUMAN%', 					  	500),
		('LEADER_NC_MOSSI',	'RESPONSE_WORK_WITH_US', 				 			'TXT_KEY_LEADER_NC_MOSSI_DEC_FRIENDSHIP%', 			  	  				500);
------------------------------------------------------------------------------------------------------------------------ 
-- Leader_Traits
------------------------------------------------------------------------------------------------------------------------ 
INSERT INTO Leader_Traits 
		(LeaderType, 						TraitType)
VALUES	('LEADER_NC_MOSSI',		'TRAIT_NC_MOSSI');
------------------------------------------------------------------------------------------------------------------------ 
-- Traits
------------------------------------------------------------------------------------------------------------------------ 
INSERT INTO Traits 
		(Type, 								Description, 							ShortDescription)
VALUES	('TRAIT_NC_MOSSI', 		'TXT_KEY_TRAIT_NC_MOSSI',	'TXT_KEY_TRAIT_NC_MOSSI_SHORT');
--=======================================================================================================================	
-- CIVILIZATIONS
--=======================================================================================================================	
------------------------------------------------------------------------------------------------------------------------ 
-- Civilizations
------------------------------------------------------------------------------------------------------------------------ 	
INSERT INTO Civilizations 	
		(Type, 									DerivativeCiv,						SoundtrackTag,  MapImage, 							DawnOfManQuote, 								DawnOfManImage,					Description,								ShortDescription,								Adjective,										Civilopedia,												CivilopediaTag,										DefaultPlayerColor,						ArtDefineTag, ArtStyleType, ArtStyleSuffix, ArtStylePrefix, IconAtlas,							PortraitIndex,	AlphaIconAtlas)
SELECT	'CIVILIZATION_NC_MOSSI',	'TXT_KEY_CIV_TAL_NC_MOSSI_DESC',	'Songhai', 		'MossiMap.dds',	'TXT_KEY_CIV_DAWN_NC_MOSSI_TEXT',	'MossiDOM.dds',	'TXT_KEY_CIV_NC_MOSSI_DESC', 	'TXT_KEY_CIV_NC_MOSSI_SHORT_DESC',	'TXT_KEY_CIV_NC_MOSSI_ADJECTIVE',	'TXT_KEY_CIVILOPEDIA_CIVS_NC_MOSSI_TEXT_1',		'TXT_KEY_CIVILOPEDIA_CIVS_NC_MOSSI',	'PLAYERCOLOR_NC_MOSSI',		ArtDefineTag, ArtStyleType, ArtStyleSuffix, ArtStylePrefix, 'NC_MOSSI_ICON_ATLAS',	0,				'NC_MOSSI_ALPHA_ATLAS'
FROM Civilizations WHERE Type = 'CIVILIZATION_SONGHAI';
------------------------------------------------------------------------------------------------------------------------ 
-- Civilization_CityNames
------------------------------------------------------------------------------------------------------------------------ 	
INSERT INTO Civilization_CityNames 
		(CivilizationType, 						CityName)
VALUES	('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_01'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_02'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_03'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_04'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_05'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_06'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_07'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_08'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_09'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_10'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_11'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_12'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_13'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_14'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_15'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_16'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_17'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_18'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_19'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_20'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_21'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_22'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_23'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_24'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_25'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_26'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_27'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_28'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_29'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_30'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_31'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_32'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_33'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_34'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_35'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_36'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_37'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_38'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_CITY_NAME_NC_MOSSI_39');
------------------------------------------------------------------------------------------------------------------------ 
-- Civilization_FreeBuildingClasses
------------------------------------------------------------------------------------------------------------------------ 		
INSERT INTO Civilization_FreeBuildingClasses 
		(CivilizationType, 						BuildingClassType)
SELECT	'CIVILIZATION_NC_MOSSI', 	BuildingClassType
FROM Civilization_FreeBuildingClasses WHERE CivilizationType = 'CIVILIZATION_SONGHAI';
------------------------------------------------------------------------------------------------------------------------ 
-- Civilization_FreeTechs
------------------------------------------------------------------------------------------------------------------------ 	
INSERT INTO Civilization_FreeTechs 
		(CivilizationType, 						TechType)
SELECT	'CIVILIZATION_NC_MOSSI', 	TechType
FROM Civilization_FreeTechs WHERE CivilizationType = 'CIVILIZATION_SONGHAI';
------------------------------------------------------------------------------------------------------------------------ 
-- Civilization_FreeUnits
------------------------------------------------------------------------------------------------------------------------ 	
INSERT INTO Civilization_FreeUnits 
		(CivilizationType, 						UnitClassType, Count, UnitAIType)
SELECT	'CIVILIZATION_NC_MOSSI', 	UnitClassType, Count, UnitAIType
FROM Civilization_FreeUnits WHERE CivilizationType = 'CIVILIZATION_SONGHAI';
------------------------------------------------------------------------------------------------------------------------ 
-- Civilization_Leaders
------------------------------------------------------------------------------------------------------------------------ 		
INSERT INTO Civilization_Leaders 
		(CivilizationType, 						LeaderheadType)
VALUES	('CIVILIZATION_NC_MOSSI',	'LEADER_NC_MOSSI');
------------------------------------------------------------------------------------------------------------------------ 
-- Civilization_BuildingClassOverrides 
------------------------------------------------------------------------------------------------------------------------ 	
INSERT INTO Civilization_BuildingClassOverrides 
		(CivilizationType, 						BuildingClassType, 			BuildingType)
VALUES	('CIVILIZATION_NC_MOSSI',	'BUILDINGCLASS_CIRCUS', 	'BUILDING_NC_NAABA_COURT');
------------------------------------------------------------------------------------------------------------------------ 
-- Civilization_UnitClassOverrides 
------------------------------------------------------------------------------------------------------------------------ 	
INSERT INTO Civilization_UnitClassOverrides 
		(CivilizationType, 						UnitClassType, 				UnitType)
VALUES	('CIVILIZATION_NC_MOSSI',	'UNITCLASS_KNIGHT', 	'UNIT_NC_NAKOMBSE');
------------------------------------------------------------------------------------------------------------------------ 
-- Civilization_Religions
------------------------------------------------------------------------------------------------------------------------ 	
INSERT INTO Civilization_Religions 
		(CivilizationType, 						ReligionType)
VALUES	('CIVILIZATION_NC_MOSSI',	'RELIGION_ISLAM');
------------------------------------------------------------------------------------------------------------------------ 
-- Civilization_SpyNames
------------------------------------------------------------------------------------------------------------------------ 	
INSERT INTO Civilization_SpyNames 
		(CivilizationType, 						SpyName)
VALUES	('CIVILIZATION_NC_MOSSI',	'TXT_KEY_SPY_NAME_NC_MOSSI_0'),	
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_SPY_NAME_NC_MOSSI_1'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_SPY_NAME_NC_MOSSI_2'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_SPY_NAME_NC_MOSSI_3'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_SPY_NAME_NC_MOSSI_4'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_SPY_NAME_NC_MOSSI_5'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_SPY_NAME_NC_MOSSI_6'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_SPY_NAME_NC_MOSSI_7'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_SPY_NAME_NC_MOSSI_8'),
		('CIVILIZATION_NC_MOSSI',	'TXT_KEY_SPY_NAME_NC_MOSSI_9');
------------------------------------------------------------------------------------------------------------------------	
-- Civilization_Start_Region_Priority
------------------------------------------------------------------------------------------------------------------------			
INSERT INTO Civilization_Start_Region_Priority
		(CivilizationType, 							RegionType)
VALUES	('CIVILIZATION_NC_MOSSI',	'REGION_PLAINS');
--=======================================================================================================================
--=======================================================================================================================