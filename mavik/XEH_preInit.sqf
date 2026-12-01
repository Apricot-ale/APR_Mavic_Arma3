#include "\a3\ui_f\hpp\defineDIKCodes.inc"

// Grenade payload settings belong to Core; the optional Mavic_Drop addon supplies only assets/config.
if (isClass (configFile >> "CfgPatches" >> "Mavic_Drop")) then {
	[
		"Mavic_Drop_Setting_dropAllowed",
		"CHECKBOX",
		["STR_Mavic_Drop_Setting_dropAllowed_displayName","STR_Mavic_Drop_Setting_dropAllowed_description"],
		["STR_Mavic_Setting_MOD", "STR_Mavic_Drop_setting_Category_Grenades"],
		true,
		1,
		{ publicVariable "Mavic_Drop_Setting_dropAllowed" },
		true
	] call CBA_fnc_addSetting;

	[
		"Mavic_Drop_Setting_windCoef",
		"SLIDER",
		["STR_Mavic_Drop_Setting_windCoef_displayName","STR_Mavic_Drop_Setting_windCoef_description"],
		["STR_Mavic_Setting_MOD", "STR_Mavic_Drop_setting_Category_Grenades"],
		[0, 0.4, 0.11, 2],
		1,
		{ publicVariable "Mavic_Drop_Setting_windCoef" },
		true
	] call CBA_fnc_addSetting;

	[
		"Mavic_Drop_Setting_allowedGrenades",
		"EDITBOX",
		["STR_Mavic_Drop_Setting_allowedGrenades_displayName", "STR_Mavic_Drop_Setting_allowedGrenades_description"],
		["STR_Mavic_Setting_MOD", "STR_Mavic_Drop_setting_Category_Grenades"],
		"['Mavic_M67', 'Mavic_V40', 'Mavic_F1', 'Mavic_VOG25', 'Mavic_TBG', 'Mavic_M433']",
		1,
		{ publicVariable "Mavic_Drop_Setting_allowedGrenades" },
		true
	] call CBA_fnc_addSetting;
};

// Server-authoritative grenade attachment and light state handling.
["mavic_core_server_initDrone", { _this call Mavic_fnc_initDrone; }] call CBA_fnc_addEventHandler;
["mavic_core_grenadeAttachResult", {
	params ["_unit", "_grenade", "_success", ["_consume", false]];
	if (!hasInterface || {isNull _unit} || {!local _unit}) exitWith {};
	if (_success && {_consume}) then { _unit removeMagazineGlobal _grenade; };
	if (!_success) then { systemChat "Mavic: Grenade attachment was rejected by the server."; };
}] call CBA_fnc_addEventHandler;
["mavic_event_toggleLight", { _this call Mavic_fnc_toggleLight; }] call CBA_fnc_addEventHandler;
["mavic_drop_moduleClient", { _this call Mavic_fnc_moduleAttachGrenadeClient; }] call CBA_fnc_addEventHandler;
["mavic_drop_curatorHint", { _this call BIS_fnc_curatorHint; }] call CBA_fnc_addEventHandler;


[
	"mavic_setting_showInterface",
	"CHECKBOX",
	["STR_Mavic_Setting_showInterface_displayName","STR_Mavic_Setting_showInterface_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Interface"],
	true,
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_vanillaInterface",
	"CHECKBOX",
	["STR_Mavic_Setting_vanillaInterface_displayName","STR_Mavic_Setting_vanillaInterface_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Interface"],
	false,
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudCrosshair",
	"LIST",
	["STR_Mavic_Setting_hudCrosshair_displayName","STR_Mavic_Setting_hudCrosshair_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Interface"],
	[[0, 1, 2, 3, 4, 5], ["STR_Mavic_Setting_hudCrosshair_0", "STR_Mavic_Setting_hudCrosshair_1", "STR_Mavic_Setting_hudCrosshair_2", "STR_Mavic_Setting_hudCrosshair_3", "STR_mavic_setting_hudCrosshair_4", "STR_mavic_setting_hudCrosshair_5"], 1],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudNav",
	"LIST",
	["STR_mavic_setting_hudNav_displayName","STR_mavic_setting_hudNav_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Interface"],
	[[0, 1], ["STR_mavic_setting_hudNav_0", "STR_mavic_setting_hudNav_1"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudVSpeedUnit",
	"LIST",
	["STR_Mavic_Setting_hudVSpeedUnit_displayName","STR_Mavic_Setting_hudVSpeedUnit_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Interface"],
	[[0, 1, 2, 3, 4], ["STR_Mavic_HUD_Speed", "STR_Mavic_HUD_Speed_KMH", "STR_Mavic_HUD_Speed_MPH", "STR_Mavic_HUD_Speed_KPH", "STR_Mavic_HUD_Speed_FPS"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudHSpeedUnit",
	"LIST",
	["STR_Mavic_Setting_hudHSpeedUnit_displayName","STR_Mavic_Setting_hudHSpeedUnit_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Interface"],
	[[0, 1, 2, 3, 4], ["STR_Mavic_HUD_Speed", "STR_Mavic_HUD_Speed_KMH", "STR_Mavic_HUD_Speed_MPH", "STR_Mavic_HUD_Speed_KPH", "STR_Mavic_HUD_Speed_FPS"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudHeading",
	"CHECKBOX",
	["STR_Mavic_Setting_hudHeading_displayName","STR_Mavic_Setting_hudHeading_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Interface"],
	false,
	0,
	{}
] call CBA_fnc_addSetting;


[
	"mavic_setting_hudHeightUnit",
	"LIST",
	["STR_Mavic_Setting_hudHeightUnit_displayName","STR_Mavic_Setting_hudHeightUnit_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Interface"],
	[[0, 1], ["STR_Mavic_HUD_Meters", "STR_Mavic_HUD_Feet"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudDistanceUnit",
	"LIST",
	["STR_Mavic_Setting_hudDistanceUnit_displayName","STR_Mavic_Setting_hudDistanceUnit_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Interface"],
	[[0, 1, 2, 3], ["STR_Mavic_HUD_Meters", "STR_Mavic_HUD_Feet", "STR_Mavic_HUD_Yard", "STR_Mavic_HUD_Mile"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_lightUIdisable",
	"CHECKBOX",
	["STR_mavic_setting_lightUIdisable_displayName","STR_mavic_setting_lightUIdisable_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Interface"],
	false,
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_enableConnectionDistance",
	"CHECKBOX",
	["STR_Mavic_Setting_enableConnectionDistance_displayName","STR_Mavic_Setting_enableConnectionDistance_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Options"],
	true,
	1,
	{ publicVariable "mavic_setting_enableConnectionDistance" },
	true
] call CBA_fnc_addSetting;

[
	"mavic_setting_maxConnectionDistance",
	"SLIDER",
	["STR_Mavic_Setting_maxConnectionDistance_displayName","STR_Mavic_Setting_maxConnectionDistance_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Options"],
	[1000,24000,6000,0],
	1,
	{ publicVariable "mavic_setting_maxConnectionDistance" },
	true
] call CBA_fnc_addSetting;

[
	"mavic_setting_landingProtection",
	"CHECKBOX",
	["STR_Mavic_Setting_landingProtection_displayName","STR_Mavic_Setting_landingProtection_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Options"],
	true,
	1,
	{ publicVariable "mavic_setting_landingProtection" },
	true
] call CBA_fnc_addSetting;

[
	"mavic_setting_lightAllowed",
	"CHECKBOX",
	["STR_Mavic_Setting_lightAllowed_displayName","STR_Mavic_Setting_lightAllowed_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Options"],
	false,
	0,
	{ publicVariable "mavic_setting_lightAllowed" },
	true
] call CBA_fnc_addSetting;

// CBA events, not remoteExec: a strict CfgRemoteExec would block the commands
["DB_mavic_setFuel", {(_this # 0) setFuel (_this # 1)}] call CBA_fnc_addEventHandler;
["DB_mavic_allowDamage", {(_this # 0) allowDamage (_this # 1)}] call CBA_fnc_addEventHandler;
["DB_mavic_shotParents", {(_this # 0) setShotParents (_this # 1)}] call CBA_fnc_addEventHandler;
["mavic_event_noCollision", {(_this # 0) disableCollisionWith (_this # 1)}] call CBA_fnc_addEventHandler;

/*################*/
/*### KEYBINDS ###*/
/*################*/

[
	"STR_Mavic_Setting_MOD",
	"mavic_key_flightMode",
	["STR_Mavic_Key_flightMode_displayName","STR_Mavic_Key_flightMode_description"],
	{
		if !(missionNamespace getVariable ["DB_mavic_flying", false]) exitWith {false};
		DB_mavic_mode = ((missionNamespace getVariable ["DB_mavic_mode", 1]) + 1) mod 3;
		true
	},
	{},
	[DIK_C, [false, true, false]],
	false
] call CBA_fnc_addKeybind;

[
	"STR_Mavic_Setting_MOD",
	"mavic_key_dropKey",
	["STR_Mavic_Key_dropKey_displayName","STR_Mavic_Key_dropKey_description"],
	{[player, 2] call Mavic_fnc_checkUAVGrenadeDrop},
	{},
	[DIK_G, [false, false, false]]
] call CBA_fnc_addKeybind;

[
	"STR_Mavic_Setting_MOD",
	"mavic_key_lightOnlyKey",
	["STR_Mavic_Key_lightOnlyKey_displayName","STR_Mavic_Key_lightOnlyKey_description"],
	{[player, 1] call Mavic_fnc_checkUAVGrenadeDrop},
	{},
	[0, [false, false, false]]
] call CBA_fnc_addKeybind;

[
	"STR_Mavic_Setting_MOD",
	"mavic_key_dropOnlyKey",
	["STR_Mavic_Key_dropOnlyKey_displayName","STR_Mavic_Key_dropOnlyKey_description"],
	{[player, 0] call Mavic_fnc_checkUAVGrenadeDrop},
	{},
	[0, [false, false, false]]
] call CBA_fnc_addKeybind;

["mavic_drop_dropGrenade", {
	params ["_uav", ["_force", false]];
	if (isClass (configFile >> "CfgPatches" >> "Mavic_Drop") && {missionNamespace getVariable ["Mavic_Drop_Setting_dropAllowed", false]}) then { [_uav, true] call Mavic_fnc_dropGrenade; };
}] call CBA_fnc_addEventHandler;

