--=======================================================================================================================
-- ART DEFINES
--=======================================================================================================================	
------------------------------------------------------------------------------------------------------------------------
-- ArtDefine_StrategicView
------------------------------------------------------------------------------------------------------------------------
INSERT INTO ArtDefine_StrategicView 
		(StrategicViewType, 						TileType,	Asset)
VALUES	('ART_DEF_UNIT_NC_NAKOMBSE',		'Unit', 	'MossiFlagSV.dds');
------------------------------------------------------------------------------------------------------------------------
-- ArtDefine_UnitInfos
------------------------------------------------------------------------------------------------------------------------			
INSERT INTO ArtDefine_UnitInfos 
		(Type, 										DamageStates,	Formation)
SELECT	'ART_DEF_UNIT_NC_NAKOMBSE', 		DamageStates, 	Formation
FROM ArtDefine_UnitInfos WHERE Type = 'ART_DEF_UNIT_U_SONGHAI_MUSLIMCAVALRY'; 
------------------------------------------------------------------------------------------------------------------------
-- ArtDefine_UnitInfos
------------------------------------------------------------------------------------------------------------------------	
INSERT INTO ArtDefine_UnitInfoMemberInfos 	
		(UnitInfoType,								UnitMemberInfoType,								NumMembers)
SELECT	'ART_DEF_UNIT_NC_NAKOMBSE', 		'ART_DEF_UNIT_MEMBER_NC_NAKOMBSE', 	NumMembers
FROM ArtDefine_UnitInfoMemberInfos WHERE UnitInfoType = 'ART_DEF_UNIT_U_SONGHAI_MUSLIMCAVALRY';
------------------------------------------------------------------------------------------------------------------------
-- ArtDefine_UnitInfos
------------------------------------------------------------------------------------------------------------------------
INSERT INTO ArtDefine_UnitMemberCombats 
		(UnitMemberType,								EnableActions, DisableActions, MoveRadius, ShortMoveRadius, ChargeRadius, AttackRadius, RangedAttackRadius, MoveRate, ShortMoveRate, TurnRateMin, TurnRateMax, TurnFacingRateMin, TurnFacingRateMax, RollRateMin, RollRateMax, PitchRateMin, PitchRateMax, LOSRadiusScale, TargetRadius, TargetHeight, HasShortRangedAttack, HasLongRangedAttack, HasLeftRightAttack, HasStationaryMelee, HasStationaryRangedAttack, HasRefaceAfterCombat, ReformBeforeCombat, HasIndependentWeaponFacing, HasOpponentTracking, HasCollisionAttack, AttackAltitude, AltitudeDecelerationDistance, OnlyTurnInMovementActions, RushAttackFormation)
SELECT	'ART_DEF_UNIT_MEMBER_NC_NAKOMBSE',	EnableActions, DisableActions, MoveRadius, ShortMoveRadius, ChargeRadius, AttackRadius, RangedAttackRadius, MoveRate, ShortMoveRate, TurnRateMin, TurnRateMax, TurnFacingRateMin, TurnFacingRateMax, RollRateMin, RollRateMax, PitchRateMin, PitchRateMax, LOSRadiusScale, TargetRadius, TargetHeight, HasShortRangedAttack, HasLongRangedAttack, HasLeftRightAttack, HasStationaryMelee, HasStationaryRangedAttack, HasRefaceAfterCombat, ReformBeforeCombat, HasIndependentWeaponFacing, HasOpponentTracking, HasCollisionAttack, AttackAltitude, AltitudeDecelerationDistance, OnlyTurnInMovementActions, RushAttackFormation
FROM ArtDefine_UnitMemberCombats WHERE UnitMemberType = 'ART_DEF_UNIT_MEMBER_U_SONGHAI_MUSLIMCAVALRY';
------------------------------------------------------------------------------------------------------------------------
-- ArtDefine_UnitMemberCombatWeapons
------------------------------------------------------------------------------------------------------------------------
INSERT INTO ArtDefine_UnitMemberCombatWeapons	
		(UnitMemberType,								"Index", SubIndex, ID, VisKillStrengthMin, VisKillStrengthMax, ProjectileSpeed, ProjectileTurnRateMin, ProjectileTurnRateMax, HitEffect, HitEffectScale, HitRadius, ProjectileChildEffectScale, AreaDamageDelay, ContinuousFire, WaitForEffectCompletion, TargetGround, IsDropped, WeaponTypeTag, WeaponTypeSoundOverrideTag)
SELECT	'ART_DEF_UNIT_MEMBER_NC_NAKOMBSE',	"Index", SubIndex, ID, VisKillStrengthMin, VisKillStrengthMax, ProjectileSpeed, ProjectileTurnRateMin, ProjectileTurnRateMax, HitEffect, HitEffectScale, HitRadius, ProjectileChildEffectScale, AreaDamageDelay, ContinuousFire, WaitForEffectCompletion, TargetGround, IsDropped, WeaponTypeTag, WeaponTypeSoundOverrideTag
FROM ArtDefine_UnitMemberCombatWeapons WHERE UnitMemberType = 'ART_DEF_UNIT_MEMBER_U_SONGHAI_MUSLIMCAVALRY';
------------------------------------------------------------------------------------------------------------------------
-- ArtDefine_UnitInfos
------------------------------------------------------------------------------------------------------------------------	
INSERT INTO ArtDefine_UnitMemberInfos 	
		(Type, 											Scale, ZOffset, Domain, Model, 						MaterialTypeTag, MaterialTypeSoundOverrideTag)
SELECT	'ART_DEF_UNIT_MEMBER_NC_NAKOMBSE',	Scale, ZOffset, Domain, Model,	MaterialTypeTag, MaterialTypeSoundOverrideTag
FROM ArtDefine_UnitMemberInfos WHERE Type = 'ART_DEF_UNIT_MEMBER_U_SONGHAI_MUSLIMCAVALRY';	
--=======================================================================================================================
-- AUDIO
--=======================================================================================================================	
------------------------------------------------------------------------------------------------------------------------
-- Audio_Sounds
------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Audio_Sounds 
		(SoundID, 										 Filename, 						LoadType)
VALUES	('SND_LEADER_MUSIC_NC_MOSSI_PEACE',	 'Hommage_a_Mama_Konate', 	'DynamicResident'),
		('SND_LEADER_MUSIC_NC_MOSSI_WAR', 	 'Song_for_Toomba', 	'DynamicResident');			
------------------------------------------------------------------------------------------------------------------------
-- Audio_2DSounds
------------------------------------------------------------------------------------------------------------------------
INSERT INTO Audio_2DSounds 
		(ScriptID, 												SoundID, 										SoundType, 		TaperSoundtrackVolume,	MinVolume, 	MaxVolume,  IsMusic, Looping)
VALUES	('AS2D_LEADER_MUSIC_NC_MOSSI_PEACE',		'SND_LEADER_MUSIC_NC_MOSSI_PEACE',	'GAME_MUSIC',	-1.0,					45, 		45, 		1, 		 0),
		('AS2D_LEADER_MUSIC_NC_MOSSI_WAR', 			'SND_LEADER_MUSIC_NC_MOSSI_WAR', 	'GAME_MUSIC',	-1.0,					45, 		45, 		1,		 0);
--=======================================================================================================================
-- COLOURS
--=======================================================================================================================	
------------------------------------------------------------------------------------------------------------------------
-- Colors
------------------------------------------------------------------------------------------------------------------------		
INSERT INTO Colors 
		(Type, 												Red, 	Green, 	Blue, 	Alpha)
VALUES	('COLOR_PLAYER_NC_MOSSI_ICON', 			0.788,	0.643,	0.396, 	1),
		('COLOR_PLAYER_NC_MOSSI_BACKGROUND',	0.039,	0.020,	0.161, 	1);
------------------------------------------------------------------------------------------------------------------------
-- PlayerColors
------------------------------------------------------------------------------------------------------------------------				
INSERT INTO PlayerColors 
		(Type, 									PrimaryColor, 								SecondaryColor, 									TextColor)
VALUES	('PLAYERCOLOR_NC_MOSSI',	'COLOR_PLAYER_NC_MOSSI_ICON',	'COLOR_PLAYER_NC_MOSSI_BACKGROUND', 	'COLOR_PLAYER_WHITE_TEXT');
--=======================================================================================================================
-- ICON ATLASES
--=======================================================================================================================	
------------------------------------------------------------------------------------------------------------------------
-- IconTextureAtlases
------------------------------------------------------------------------------------------------------------------------
INSERT INTO IconTextureAtlases 
		(Atlas, 									IconSize, 	Filename, 										IconsPerRow, 	IconsPerColumn)
VALUES	('NC_MOSSI_ALPHA_ATLAS', 		256, 		'MossiAlpha_256.dds',		1, 				1),
		('NC_MOSSI_ALPHA_ATLAS', 		128, 		'MossiAlpha_128.dds',		1, 				1),
		('NC_MOSSI_ALPHA_ATLAS', 		64, 		'MossiAlpha_64.dds',		1, 				1),
		('NC_MOSSI_ALPHA_ATLAS', 		48, 		'MossiAlpha_48.dds',		1, 				1),
		('NC_MOSSI_ALPHA_ATLAS', 		32, 		'MossiAlpha_32.dds',		1, 				1),
		('NC_MOSSI_ALPHA_ATLAS', 		24, 		'MossiAlpha_24.dds',		1, 				1),
		('NC_MOSSI_ICON_ATLAS', 		256, 		'MossiAtlas_256.dds',		2, 				2),
		('NC_MOSSI_ICON_ATLAS', 		128, 		'MossiAtlas_128.dds',		2, 				2),
		('NC_MOSSI_ICON_ATLAS', 		80, 		'MossiAtlas_80.dds',			2, 				2),
		('NC_MOSSI_ICON_ATLAS', 		64, 		'MossiAtlas_64.dds',			2, 				2),
		('NC_MOSSI_ICON_ATLAS', 		45, 		'MossiAtlas_45.dds',			2, 				2),
		('NC_MOSSI_ICON_ATLAS', 		32, 		'MossiAtlas_32.dds',			2, 				2),
		('NC_MOSSI_UNIT_FLAG_ATLAS',	32, 		'MossiFlag32.dds',		1, 				1),
		('NC_MOSSI_PALACE_FLAG',		45,			'BedouinsCampFlag45.dds',		1,				1),
		('NC_MOSSI_PALACE_FLAG',		80,			'BedouinsCampFlag80.dds',		1,				1);
--=======================================================================================================================	
--=======================================================================================================================	
