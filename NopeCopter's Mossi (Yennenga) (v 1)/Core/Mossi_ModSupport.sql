--=======================================================================================================================
-- CIVILIZATIONS
--=======================================================================================================================
------------------------------------------------------------------------------------------------------------------------
-- Civilizations_YnAEMP
------------------------------------------------------------------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_YnAEMP(CivilizationType, MapPrefix, X, Y, CapitalName, AltX, AltY, AltCapitalName);
INSERT INTO Civilizations_YnAEMP
		(CivilizationType,							MapPrefix,				X,		Y,		AltX,	AltY,	AltCapitalName)
VALUES	('CIVILIZATION_NC_MOSSI',	'AfriAsiaAust',			16,		46,		null,	null,	null),
		('CIVILIZATION_NC_MOSSI',	'AfricaLarge',			16,		47,		null,	null,	null),
		('CIVILIZATION_NC_MOSSI',		'AfriSouthEuro',		25,		43,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',	'Americas',				0,		0,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',	'Apennine',				17,		50,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',	'Asia',					0,		0,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',	'BritishIsles',			0,		0,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',	'Caribbean',			0,		0,		null,	null,	null),
		('CIVILIZATION_NC_MOSSI',		'Cordiform',			32,		15,		null,	null,	null),
		('CIVILIZATION_NC_MOSSI',		'EarthMk3',				18,		56,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',	'EastAsia',				0,		0,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',		'EuroLarge',			32,		36,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',		'EuroLargeNew',			34,		29,		null,	null,	null),
		('CIVILIZATION_NC_MOSSI',		'GreatestEarth',		17,		32,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',	'IndianOcean',			0,		0,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',		'Mediterranean',		36,		50,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',	'Mesopotamia',			0,		0,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',		'NorthAtlantic',		93,		23,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',	'NorthEastAsia',		0,		0,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',	'NorthWestEurope',		0,		0,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',		'Orient',				7,		79,		null,	null,	null),
		-- ('CIVILIZATION_NC_MOSSI',	'SouthPacific',			0,		0,		null,	null,	null),
		('CIVILIZATION_NC_MOSSI',		'Yagem',				12,		37,		null,	null,	null),
		('CIVILIZATION_NC_MOSSI',		'Yahem',				58,		38,		null,	null,	null);
------------------------------------------------------------------------------------------------------------------------	
-- Civilizations_YnAEMPRequestedResources
------------------------------------------------------------------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilizations_YnAEMPRequestedResources(CivilizationType, MapPrefix, Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4, Req5, Yield5, Req6, Yield6);
INSERT INTO Civilizations_YnAEMPRequestedResources
		(CivilizationType,						MapPrefix, Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4, Req5, Yield5, Req6, Yield6)
SELECT	'CIVILIZATION_NC_MOSSI',	MapPrefix, Req1, Yield1, Req2, Yield2, Req3, Yield3, Req4, Yield4, Req5, Yield5, Req6, Yield6
FROM Civilizations_YnAEMPRequestedResources WHERE CivilizationType = 'CIVILIZATION_SONGHAI';
------------------------------------------------------------------------------------------------------------------------
-- Civilization_JFD_CultureTypes
------------------------------------------------------------------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilization_JFD_CultureTypes(CivilizationType, CultureType, SubCultureType, ArtDefineTag, DecisionsTag, DefeatScreenEarlyTag, DefeatScreenMidTag, DefeatScreenLateTag, IdealsTag, SplashScreenTag,	SoundtrackTag, UnitDialogueTag);
INSERT INTO Civilization_JFD_CultureTypes
		(CivilizationType,						ArtDefineTag, CultureType, DefeatScreenEarlyTag, DefeatScreenMidTag, DefeatScreenLateTag, IdealsTag, SplashScreenTag, SoundtrackTag, UnitDialogueTag)
SELECT	'CIVILIZATION_NC_MOSSI',	ArtDefineTag, CultureType, DefeatScreenEarlyTag, DefeatScreenMidTag, DefeatScreenLateTag, IdealsTag, SplashScreenTag, SoundtrackTag, UnitDialogueTag
FROM Civilization_JFD_CultureTypes WHERE CivilizationType = 'CIVILIZATION_SONGHAI';
	
UPDATE Civilizations 
SET SoundtrackTag = (SELECT SoundtrackTag FROM Civilization_JFD_CultureTypes WHERE CivilizationType = 'CIVILIZATION_NC_MOSSI')
WHERE Type = 'CIVILIZATION_NC_MOSSI'
AND EXISTS (SELECT SoundID FROM Audio_Sounds WHERE SoundID = 'SND_JFD_ABORIGINAL_PEACE_01');
------------------------------------------------------------------------------------------------------------------------	
-- Civilization_JFD_Governments
------------------------------------------------------------------------------------------------------------------------	
CREATE TABLE IF NOT EXISTS Civilization_JFD_Governments(CivilizationType, GovernmentType, Weight);
INSERT INTO Civilization_JFD_Governments
		(CivilizationType, 						GovernmentType,				 Weight)
VALUES	('CIVILIZATION_NC_MOSSI',	'GOVERNMENT_JFD_MONARCHY',	 70);
--=======================================================================================================================
--=======================================================================================================================
