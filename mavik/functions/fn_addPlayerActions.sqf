/* Add player-view remote controls and proximity-only ground interactions. */
params ["_unit"];
if (!hasInterface || {isNull _unit} || {!local _unit}) exitWith {};
if (_unit getVariable ["mavic_var_playerActionsAdded", false]) exitWith {};
_unit setVariable ["mavic_var_playerActionsAdded", true];

//Attach,Detach
_unit addAction [
	format ["<t color='#FF0000'>%1</t>", localize "STR_Mavic_UserAction_Drop_Attach"],
	{params ["_target", "_caller", "_actionId", ["_arguments", []]]; private _near = nearestObjects [_caller, ["Mavic_drone_base_F"], 5]; private _idx = _near findIf {alive _x && {abs (speed _x) < 1} && {!(isEngineOn _x)} && {count (_x getVariable ["mavic_drop_var_grenadeList", []]) < 2}}; if (_idx >= 0) then {[_near # _idx, _caller, _actionId, _arguments] call Mavic_fnc_uiGrenadeSelector;};}, nil, -2, true, true, "",
	"Mavic_Drop_Setting_dropAllowed && {cameraOn isEqualTo player} && {private _near = nearestObjects [player, ['Mavic_drone_base_F'], 5]; (_near findIf {alive _x && {abs (speed _x) < 1} && {!(isEngineOn _x)} && {count (_x getVariable ['mavic_drop_var_grenadeList', []]) < 2}}) >= 0}", 5
];
_unit addAction [
	format ["<t color='#00FF00'>%1</t>", localize "STR_Mavic_UserAction_Drop_Detach"],
	{params ["_target", "_caller"]; private _near = nearestObjects [_caller, ["Mavic_drone_base_F"], 5]; private _idx = _near findIf {alive _x && {abs (speed _x) < 1} && {!(isEngineOn _x)} && {count (_x getVariable ["mavic_drop_var_grenadeList", []]) > 0}}; if (_idx >= 0) then {[_near # _idx] call Mavic_fnc_detach_uiGrenadeSelector;};}, nil, -2, true, true, "",
	"Mavic_Drop_Setting_dropAllowed && {cameraOn isEqualTo player} && {private _near = nearestObjects [player, ['Mavic_drone_base_F'], 5]; (_near findIf {alive _x && {abs (speed _x) < 1} && {!(isEngineOn _x)} && {count (_x getVariable ['mavic_drop_var_grenadeList', []]) > 0}}) >= 0}", 5
];

// RTH
_unit addAction [
	localize "STR_Mavic_UserAction_RTH",
	{[player] call Mavic_fnc_returnHome;}, nil, -2, true, true, "",
	"cameraOn isEqualTo player && {private _uav = getConnectedUAV player; !isNull _uav && {_uav isKindOf 'Mavic_drone_base_F'} && {!(_uav getVariable ['mavic_var_rthActive', false])}}", 1
];

_unit addAction [
	localize "STR_Mavic_UserAction_CancelRTH",
	{private _uav = getConnectedUAV player; if (!isNull _uav) then {["mavic_event_cancelRTH", [_uav]] call CBA_fnc_globalEvent;}}, nil, -2, true, true, "",
	"cameraOn isEqualTo player && {private _uav = getConnectedUAV player; !isNull _uav && {_uav isKindOf 'Mavic_drone_base_F'} && {_uav getVariable ['mavic_var_rthActive', false]}}", 1
];

// Collision Light On
_unit addAction [
	localize "STR_Mavic_UserAction_RemoteCollisionLightOn",
	{private _uav = getConnectedUAV player; if (!isNull _uav) then {["mavic_event_setCollisionLight", [_uav, true]] call CBA_fnc_globalEvent;}}, nil, -2, true, true, "",
	"cameraOn isEqualTo player && {private _uav = getConnectedUAV player; !isNull _uav && {_uav isKindOf 'Mavic_drone_base_F'} && {!(_uav getVariable ['mavic_var_collisionLight', true])}}", 1
];

_unit addAction [
	localize "STR_Mavic_UserAction_RemoteCollisionLightOff",
	{private _uav = getConnectedUAV player; if (!isNull _uav) then {["mavic_event_setCollisionLight", [_uav, false]] call CBA_fnc_globalEvent;}}, nil, -2, true, true, "",
	"cameraOn isEqualTo player && {private _uav = getConnectedUAV player; !isNull _uav && {_uav isKindOf 'Mavic_drone_base_F'} && {_uav getVariable ['mavic_var_collisionLight', true]}}", 1
];

// Light On
_unit addAction [
	localize "STR_Mavic_UserAction_RemoteLightOn",
	{private _uav = getConnectedUAV player; if (!isNull _uav) then {["mavic_event_toggleLight", [_uav]] call CBA_fnc_globalEvent;}}, nil, -2, true, true, "",
	"mavic_setting_lightAllowed && {cameraOn isEqualTo player} && {private _uav = getConnectedUAV player; !isNull _uav && {_uav isKindOf 'Mavic_drone_base_F'} && {!((_uav getVariable ['mavic_var_lightStatus', [objNull, false]]) select 1)}}", 1
];

_unit addAction [
	localize "STR_Mavic_UserAction_RemoteLightOff",
	{private _uav = getConnectedUAV player; if (!isNull _uav) then {["mavic_event_toggleLight", [_uav]] call CBA_fnc_globalEvent;}}, nil, -2, true, true, "",
	"mavic_setting_lightAllowed && {cameraOn isEqualTo player} && {private _uav = getConnectedUAV player; !isNull _uav && {_uav isKindOf 'Mavic_drone_base_F'} && {(_uav getVariable ['mavic_var_lightStatus', [objNull, false]]) select 1}}", 1
];