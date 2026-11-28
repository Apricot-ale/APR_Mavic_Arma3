#include "\a3\ui_f\hpp\defineDIKCodes.inc"

[
	"mavic_setting_showInterface",
	"CHECKBOX",
	["STR_mavic_setting_showInterface_displayName","STR_mavic_setting_showInterface_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Interface"],
	true,
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_vanillaInterface",
	"CHECKBOX",
	["STR_mavic_setting_vanillaInterface_displayName","STR_mavic_setting_vanillaInterface_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Interface"],
	false,
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudCrosshair",
	"LIST",
	["STR_mavic_setting_hudCrosshair_displayName","STR_mavic_setting_hudCrosshair_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Interface"],
	[[0, 1, 2, 3, 4, 5], ["STR_mavic_setting_hudCrosshair_0", "STR_mavic_setting_hudCrosshair_1", "STR_mavic_setting_hudCrosshair_2", "STR_mavic_setting_hudCrosshair_3", "STR_mavic_setting_hudCrosshair_4", "STR_mavic_setting_hudCrosshair_5"], 1],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudNav",
	"LIST",
	["STR_mavic_setting_hudNav_displayName","STR_mavic_setting_hudNav_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Interface"],
	[[0, 1], ["STR_mavic_setting_hudNav_0", "STR_mavic_setting_hudNav_1"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudVSpeedUnit",
	"LIST",
	["STR_mavic_setting_hudVSpeedUnit_displayName","STR_mavic_setting_hudVSpeedUnit_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Interface"],
	[[0, 1, 2, 3, 4], ["STR_Mavic_HUD_Speed", "STR_Mavic_HUD_Speed_KMH", "STR_Mavic_HUD_Speed_MPH", "STR_Mavic_HUD_Speed_KPH", "STR_Mavic_HUD_Speed_FPS"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudHSpeedUnit",
	"LIST",
	["STR_mavic_setting_hudHSpeedUnit_displayName","STR_mavic_setting_hudHSpeedUnit_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Interface"],
	[[0, 1, 2, 3, 4], ["STR_Mavic_HUD_Speed", "STR_Mavic_HUD_Speed_KMH", "STR_Mavic_HUD_Speed_MPH", "STR_Mavic_HUD_Speed_KPH", "STR_Mavic_HUD_Speed_FPS"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudHeading",
	"CHECKBOX",
	["STR_mavic_setting_hudHeading_displayName","STR_mavic_setting_hudHeading_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Interface"],
	false,
	0,
	{}
] call CBA_fnc_addSetting;


[
	"mavic_setting_hudHeightUnit",
	"LIST",
	["STR_mavic_setting_hudHeightUnit_displayName","STR_mavic_setting_hudHeightUnit_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Interface"],
	[[0, 1], ["STR_Mavic_HUD_Meters", "STR_Mavic_HUD_Feet"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudDistanceUnit",
	"LIST",
	["STR_mavic_setting_hudDistanceUnit_displayName","STR_mavic_setting_hudDistanceUnit_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Interface"],
	[[0, 1, 2, 3], ["STR_Mavic_HUD_Meters", "STR_Mavic_HUD_Feet", "STR_Mavic_HUD_Yard", "STR_Mavic_HUD_Mile"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_lightUIdisable",
	"CHECKBOX",
	["STR_mavic_setting_lightUIdisable_displayName","STR_mavic_setting_lightUIdisable_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Interface"],
	false,
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_enableConnectionDistance",
	"CHECKBOX",
	["STR_mavic_setting_enableConnectionDistance_displayName","STR_mavic_setting_enableConnectionDistance_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Options"],
	true,
	1,
	{ publicVariable "mavic_setting_enableConnectionDistance" },
	true
] call CBA_fnc_addSetting;

[
	"mavic_setting_maxConnectionDistance",
	"SLIDER",
	["STR_mavic_setting_maxConnectionDistance_displayName","STR_mavic_setting_maxConnectionDistance_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Options"],
	[1000,24000,6000,0],
	1,
	{ publicVariable "mavic_setting_maxConnectionDistance" },
	true
] call CBA_fnc_addSetting;

[
	"mavic_setting_landingProtection",
	"CHECKBOX",
	["STR_mavic_setting_landingProtection_displayName","STR_mavic_setting_landingProtection_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Options"],
	true,
	1,
	{ publicVariable "mavic_setting_landingProtection" },
	true
] call CBA_fnc_addSetting;

[
	"mavic_setting_lightAllowed",
	"CHECKBOX",
	["STR_mavic_setting_lightAllowed_displayName","STR_mavic_setting_lightAllowed_description"],
	["STR_mavic_setting_MOD", "STR_mavic_setting_Category_Options"],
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
["mavic_event_wreck", {_this call mavic_fnc_wreck}] call CBA_fnc_addEventHandler;
["mavic_event_hide", {(_this # 0) hideObjectGlobal (_this # 1)}] call CBA_fnc_addEventHandler;

/*################*/
/*### KEYBINDS ###*/
/*################*/

[
	"STR_mavic_setting_MOD",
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
	"STR_mavic_setting_MOD",
	"mavic_key_dropKey",
	["STR_Mavic_Key_dropKey_displayName","STR_Mavic_Key_dropKey_description"],
	{[player, 2] call Mavic_fnc_checkUAVGrenadeDrop},
	{},
	[DIK_G, [false, false, false]]
] call CBA_fnc_addKeybind;

[
	"STR_mavic_setting_MOD",
	"mavic_key_lightOnlyKey",
	["STR_Mavic_Key_lightOnlyKey_displayName","STR_Mavic_Key_lightOnlyKey_description"],
	{[player, 1] call Mavic_fnc_checkUAVGrenadeDrop},
	{},
	[0, [false, false, false]]
] call CBA_fnc_addKeybind;

[
	"STR_mavic_setting_MOD",
	"mavic_key_dropOnlyKey",
	["STR_Mavic_Key_dropOnlyKey_displayName","STR_Mavic_Key_dropOnlyKey_description"],
	{[player, 0] call Mavic_fnc_checkUAVGrenadeDrop},
	{},
	[0, [false, false, false]]
] call CBA_fnc_addKeybind;
