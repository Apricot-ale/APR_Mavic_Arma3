#include "\a3\ui_f\hpp\defineDIKCodes.inc"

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
	[[0, 1, 2, 3, 4], ["STR_Mavic_Setting_hudCrosshair_0", "STR_Mavic_Setting_hudCrosshair_1", "STR_Mavic_Setting_hudCrosshair_2", "STR_Mavic_Setting_hudCrosshair_3", "STR_Mavic_Setting_hudCrosshair_4"], 1],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_showHudGrid",
	"CHECKBOX",
	["STR_Mavic_Setting_showHudGrid", "STR_Mavic_Setting_showHudGrid_desc"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Interface"],
	true,
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudNav",
	"LIST",
	["STR_mavic_setting_hudNav_displayName","STR_mavic_setting_hudNav_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Navigation"],
	[[0, 1], ["STR_mavic_setting_hudNav_0", "STR_mavic_setting_hudNav_1"], 0],
	0,
	{}
 ] call CBA_fnc_addSetting;

[
	"mavic_setting_showWaypoints",
	"CHECKBOX",
	["STR_Mavic_Setting_showWaypoints", "STR_Mavic_Setting_showWaypoints_desc"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Navigation"],
	true,
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_showCustomWaypoint",
	"CHECKBOX",
	["STR_Mavic_Setting_showCustomWaypoint", "STR_Mavic_Setting_showCustomWaypoint_desc"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Navigation"],
	true,
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_showWaypointLines",
	"CHECKBOX",
	["STR_Mavic_Setting_showWaypointLines", "STR_Mavic_Setting_showWaypointLines_desc"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Navigation"],
	true,
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_waypointLineWidth",
	"SLIDER",
	["STR_Mavic_Setting_waypointLineWidth", "STR_Mavic_Setting_waypointLineWidth_desc"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Navigation"],
	[0.5, 15, 7.5, 1],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudVSpeedUnit",
	"LIST",
	["STR_Mavic_Setting_hudVSpeedUnit_displayName","STR_Mavic_Setting_hudVSpeedUnit_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_UnitReference"],
	[[0, 1, 2, 3, 4], ["STR_Mavic_HUD_Speed", "STR_Mavic_HUD_Speed_KMH", "STR_Mavic_HUD_Speed_MPH", "STR_Mavic_HUD_Speed_KPH", "STR_Mavic_HUD_Speed_FPS"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudHSpeedUnit",
	"LIST",
	["STR_Mavic_Setting_hudHSpeedUnit_displayName","STR_Mavic_Setting_hudHSpeedUnit_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_UnitReference"],
	[[0, 1, 2, 3, 4], ["STR_Mavic_HUD_Speed", "STR_Mavic_HUD_Speed_KMH", "STR_Mavic_HUD_Speed_MPH", "STR_Mavic_HUD_Speed_KPH", "STR_Mavic_HUD_Speed_FPS"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudHeading",
	"CHECKBOX",
	["STR_Mavic_Setting_hudHeading_displayName","STR_Mavic_Setting_hudHeading_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_UnitReference"],
	false,
	0,
	{}
] call CBA_fnc_addSetting;


[
	"mavic_setting_hudHeightUnit",
	"LIST",
	["STR_Mavic_Setting_hudHeightUnit_displayName","STR_Mavic_Setting_hudHeightUnit_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_UnitReference"],
	[[0, 1], ["STR_Mavic_HUD_Meters", "STR_Mavic_HUD_Feet"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudDistanceUnit",
	"LIST",
	["STR_Mavic_Setting_hudDistanceUnit_displayName","STR_Mavic_Setting_hudDistanceUnit_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_UnitReference"],
	[[0, 1, 2, 3], ["STR_Mavic_HUD_Meters", "STR_Mavic_HUD_Feet", "STR_Mavic_HUD_Yard", "STR_Mavic_HUD_Mile"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudHeightReference",
	"LIST",
	["STR_Mavic_Setting_hudHeightReference_displayName", "STR_Mavic_Setting_hudHeightReference_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_UnitReference"],
	[[0,1,2], ["STR_Mavic_Setting_Reference_Home", "STR_Mavic_Setting_Reference_Player", "STR_Mavic_Setting_Reference_AGL"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_hudDistanceReference",
	"LIST",
	["STR_Mavic_Setting_hudDistanceReference_displayName", "STR_Mavic_Setting_hudDistanceReference_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_UnitReference"],
	[[0,1], ["STR_Mavic_Setting_Reference_Home", "STR_Mavic_Setting_Reference_Player"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_rthDestination",
	"LIST",
	["STR_Mavic_Setting_rthDestination_displayName", "STR_Mavic_Setting_rthDestination_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_UnitReference"],
	[[0,1], ["STR_Mavic_Setting_Reference_Home", "STR_Mavic_Setting_Reference_Player"], 0],
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_lightAllowed",
	"CHECKBOX",
	["STR_Mavic_Setting_lightAllowed_displayName","STR_Mavic_Setting_lightAllowed_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Features"],
	true,
	0,
	{ publicVariable "mavic_setting_lightAllowed" },
	true
] call CBA_fnc_addSetting;

[
	"mavic_setting_lightUIdisable",
	"CHECKBOX",
	["STR_mavic_setting_lightUIdisable_displayName","STR_mavic_setting_lightUIdisable_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Features"],
	false,
	0,
	{}
] call CBA_fnc_addSetting;

[
	"mavic_setting_enableConnectionDistance",
	"CHECKBOX",
	["STR_Mavic_Setting_enableConnectionDistance_displayName","STR_Mavic_Setting_enableConnectionDistance_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Features"],
	true,
	1,
	{ publicVariable "mavic_setting_enableConnectionDistance" },
	true
] call CBA_fnc_addSetting;

[
	"mavic_setting_maxConnectionDistance",
	"SLIDER",
	["STR_Mavic_Setting_maxConnectionDistance_displayName","STR_Mavic_Setting_maxConnectionDistance_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Features"],
	[1000,24000,8000,0],
	1,
	{ publicVariable "mavic_setting_maxConnectionDistance" },
	true
] call CBA_fnc_addSetting;

[
	"mavic_setting_landingProtection",
	"CHECKBOX",
	["STR_Mavic_Setting_landingProtection_displayName","STR_Mavic_Setting_landingProtection_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Features"],
	true,
	1,
	{ publicVariable "mavic_setting_landingProtection" },
	true
] call CBA_fnc_addSetting;

[
	"Mavic_Drop_Setting_dropAllowed",
	"CHECKBOX",
	["STR_Mavic_Setting_dropAllowed_displayName","STR_Mavic_Setting_dropAllowed_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Drop"],
	true,
	1,
	{ publicVariable "Mavic_Drop_Setting_dropAllowed" },
	true
] call CBA_fnc_addSetting;

[
	"Mavic_Drop_Setting_windCoef",
	"SLIDER",
	["STR_Mavic_Setting_windCoef_displayName","STR_Mavic_Setting_windCoef_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Drop"],
	[0, 0.4, 0.11, 2],
	1,
	{ publicVariable "Mavic_Drop_Setting_windCoef" },
	true
] call CBA_fnc_addSetting;

[
	"Mavic_Drop_Setting_allowedGrenades",
	"EDITBOX",
	["STR_Mavic_Setting_allowedGrenades_displayName", "STR_Mavic_Setting_allowedGrenades_description"],
	["STR_Mavic_Setting_MOD", "STR_Mavic_Setting_Category_Drop"],
	"['Mavic_M67', 'Mavic_V40', 'Mavic_F1', 'Mavic_VOG25', 'Mavic_TBG', 'Mavic_M433']",
	1,
	{ publicVariable "Mavic_Drop_Setting_allowedGrenades" },
	true
] call CBA_fnc_addSetting;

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
    "mavic_key_toggleHudMap",
    ["STR_Mavic_Key_toggleHudMap_displayName", "STR_Mavic_Key_toggleHudMap_description"],
    {
        private _display = uiNamespace getVariable ["DB_mavic_hud", displayNull];
        if (isNull _display) exitWith {false};
        private _current = _display getVariable ["DB_mavic_mapMode", (missionNamespace getVariable ["mavic_setting_hudNav", 0]) == 1];
        _display setVariable ["DB_mavic_mapMode", !_current];
        missionNamespace setVariable ["DB_mavic_mapMode", !_current];
        true
    },
    {},
    [DIK_M, [false, true, false]],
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
	[DIK_L, [false, false, false]]
] call CBA_fnc_addKeybind;

[
	"STR_Mavic_Setting_MOD",
	"mavic_key_dropOnlyKey",
	["STR_Mavic_Key_dropOnlyKey_displayName","STR_Mavic_Key_dropOnlyKey_description"],
	{[player, 0] call Mavic_fnc_checkUAVGrenadeDrop},
	{},
	[DIK_G, [false, true, false]]
] call CBA_fnc_addKeybind;



["mavic_drop_dropGrenade", {
	params ["_uav", ["_force", false]];
	if (missionNamespace getVariable ["Mavic_Drop_Setting_dropAllowed", false]) then { [_uav, true] call Mavic_fnc_dropGrenade; };
}] call CBA_fnc_addEventHandler;

// Server-authoritative grenade attachment and light state handling.
["mavic_core_server_initDrone", { _this call Mavic_fnc_initDrone; }] call CBA_fnc_addEventHandler;
["mavic_core_grenadeAttachResult", {
	params ["_unit", "_grenade", "_success", ["_consume", false]];
	if (!hasInterface || {isNull _unit} || {!local _unit}) exitWith {};
	if (_success && {_consume}) then { _unit removeMagazineGlobal _grenade; };
	if (!_success) then { systemChat "Mavic: Grenade attachment was rejected by the server."; };
}] call CBA_fnc_addEventHandler;
["mavic_event_toggleLight", { _this call Mavic_fnc_toggleLight; }] call CBA_fnc_addEventHandler;
["mavic_event_showLightMessage", {
    params ["_uav", "_enabled"];
    if (!hasInterface || {isNull _uav} || {isNull player}) exitWith {};
    if (mavic_setting_lightUIdisable) exitWith {};
    if ((getConnectedUAV player) isNotEqualTo _uav && {cameraOn isNotEqualTo _uav}) exitWith {};
    private _text = uiNameSpace getVariable ["DB_DetachGrenade_text", controlNull];
    if (!isNull _text) then {
        _text ctrlSetStructuredText parseText localize (if (_enabled) then {"STR_Mavic_HUD_dropMessage"} else {"STR_Mavic_HUD_dropMessage_off"});
    };
    [missionNamespace, "mavic_EH_showMessage", []] call BIS_fnc_callScriptedEventHandler;
}] call CBA_fnc_addEventHandler;
["mavic_event_setCollisionLight", {
    params ["_uav", "_enabled"];
    if (isNull _uav || {!local _uav}) exitWith {};
    _uav setCollisionLight _enabled;
    _uav setVariable ["mavic_var_collisionLight", _enabled, true];
    if (!isNull driver _uav) then {
        if (_enabled) then {driver _uav enableAI "LIGHTS";} else {driver _uav disableAI "LIGHTS";};
    };
}] call CBA_fnc_addEventHandler;
["mavic_event_syncLight", {
    params ["_uav", "_enabled"];
    if (!hasInterface || {isNull _uav}) exitWith {};

    // Keep one local light object attached to the UAV. attachTo lets the
    // engine carry both its position and orientation with the airframe.
    private _localLight = _uav getVariable ["mavic_var_localLight", objNull];
    if (isNull _localLight) then {
        _localLight = "#lightreflector" createVehicleLocal [0,0,0];
        _localLight attachTo [_uav, [0, 0, -0.08]];
        _localLight setVectorDirAndUp [
            _uav vectorModelToWorld [0, 0, -1],
            _uav vectorModelToWorld [0, 1, 0]
        ];
        _localLight setLightColor [1,1,1];
        _localLight setLightAmbient [0.002,0.002,0.002];
        // Ground illumination reaches roughly 75m. The visual beam volume is
        // intentionally omitted; only the distant flare remains visible.
        _localLight setLightAttenuation [0,1,0,0.01,0,37,75];
        _localLight setLightConePars [30,9,1];
        _localLight setLightDayLight false;
        _localLight setLightUseFlare false;
        _localLight setLightFlareSize 0.11;
        _localLight setLightFlareMaxDistance 150;
        _uav setVariable ["mavic_var_localLight", _localLight];
    };

    if (_enabled) then {
        _localLight setLightIntensity 1200;
        _localLight setLightUseFlare true;
    } else {
        _localLight setLightIntensity 0;
        _localLight setLightUseFlare false;
    };
}] call CBA_fnc_addEventHandler;
["mavic_drop_moduleClient", { _this call Mavic_fnc_moduleAttachGrenadeClient; }] call CBA_fnc_addEventHandler;
["mavic_drop_curatorHint", { _this call BIS_fnc_curatorHint; }] call CBA_fnc_addEventHandler;

["mavic_event_executeRTH", {
    params ["_uav", "_targetASL"];
    if (isNull _uav || {!local _uav} || {!alive _uav}) exitWith {};
    if (_uav getVariable ["mavic_var_rthActive", false]) exitWith {};
    _uav setVariable ["mavic_var_rthActive", true, true];

    // Remove the existing flight plan before issuing RTH. Otherwise the UAV may resume it after landing.
    private _group = group _uav;
    if (!isNull _group) then {
        {deleteWaypoint _x} forEachReversed waypoints _group;
        _uav setVariable ["mavic_var_rthWaypoint", [], true];
    };

    // Arma 3 2.20+ supports landing a helicopter at an arbitrary world position.
    // putOnSurface=true resolves the target altitude to the terrain/structure surface.
    private _accepted = _uav landAt [_targetASL, "Land", -1, true];
    if (_accepted) exitWith {
        [_uav] spawn {
            params ["_uav"];
            private _deadline = time + 900;
            waitUntil {sleep 1; isNull _uav || {!alive _uav} || {!(_uav getVariable ["mavic_var_rthActive", false])} || {isTouchingGround _uav} || {time > _deadline}};
            if (!isNull _uav) then {_uav setVariable ["mavic_var_rthActive", false, true];};
        };
    };

    // Fallback for UAV classes that reject landAt: fly to the target, then land in place.
    if (isNull _group) exitWith {_uav setVariable ["mavic_var_rthActive", false, true];};
    private _targetATL = ASLToATL _targetASL;
    private _moveWP = _group addWaypoint [_targetATL, 0];
    _moveWP setWaypointType "MOVE";
    _moveWP setWaypointBehaviour "CARELESS";
    _moveWP setWaypointSpeed "NORMAL";
    _moveWP setWaypointCompletionRadius 8;
    _uav setVariable ["mavic_var_rthWaypoint", [_group, _moveWP # 1], true];
    _uav flyInHeight 20;
    [_uav, _group, _targetATL] spawn {
        params ["_uav", "_group", "_targetATL"];
        private _deadline = time + 600;
        waitUntil {
            sleep 1;
            isNull _uav || {!alive _uav} || {!(_uav getVariable ["mavic_var_rthActive", false])}
            || {(getPosATL _uav) distance2D _targetATL <= 12}
            || {time > _deadline}
        };
        if (isNull _uav || {!alive _uav} || {!(_uav getVariable ["mavic_var_rthActive", false])} || {time > _deadline}) exitWith {
            if (!isNull _uav) then {_uav setVariable ["mavic_var_rthActive", false, true];};
        };
        {deleteWaypoint _x} forEachReversed waypoints _group;
        _uav setVariable ["mavic_var_rthWaypoint", [], true];
        _uav land "LAND";
        waitUntil {sleep 1; isNull _uav || {!alive _uav} || {isTouchingGround _uav}};
        if (!isNull _uav) then {_uav setVariable ["mavic_var_rthActive", false, true];};
    };
}] call CBA_fnc_addEventHandler;

["mavic_event_cancelRTH", {
    params ["_uav"];
    if (isNull _uav || {!local _uav}) exitWith {};
    if !(_uav getVariable ["mavic_var_rthActive", false]) exitWith {};
    _uav setVariable ["mavic_var_rthActive", false, true];
    _uav landAt [getPosWorld _uav, "None"];
    _uav land "NONE";
    private _wpData = _uav getVariable ["mavic_var_rthWaypoint", []];
    if (_wpData isNotEqualTo []) then {
        _wpData params ["_group", "_index"];
        if (!isNull _group) then {
            private _wp = [_group, _index];
            if (_wp in (waypoints _group)) then {deleteWaypoint _wp;};
        };
        _uav setVariable ["mavic_var_rthWaypoint", [], true];
    };
}] call CBA_fnc_addEventHandler;

// CBA events, not remoteExec: a strict CfgRemoteExec would block the commands
["DB_mavic_setFuel", {(_this # 0) setFuel (_this # 1)}] call CBA_fnc_addEventHandler;
["DB_mavic_allowDamage", {(_this # 0) allowDamage (_this # 1)}] call CBA_fnc_addEventHandler;
["DB_mavic_shotParents", {(_this # 0) setShotParents (_this # 1)}] call CBA_fnc_addEventHandler;
["mavic_event_noCollision", {(_this # 0) disableCollisionWith (_this # 1)}] call CBA_fnc_addEventHandler;
