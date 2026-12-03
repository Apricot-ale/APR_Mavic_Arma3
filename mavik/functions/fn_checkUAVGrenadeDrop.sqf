/*
 * Checks whether the player controls a Mavic and executes the selected action.
 * _switch: 0 = drop only, 1 = light only, 2 = drop and light.
 */
params ["_player", ["_switch", 0]];
if (isNull _player || {!(_switch in [0,1,2])}) exitWith {};
private _uav = [_player] call Mavic_fnc_getControlledMavic;
if (isNull _uav || {!alive _uav} || {cameraOn isNotEqualTo _uav}) exitWith {};

if (_switch in [0,2]) then {
	if (Mavic_Drop_Setting_dropAllowed) then {
		[_player] call Mavic_fnc_dropGrenade;
	};
};

if (_switch in [1,2]) then {
    if (mavic_setting_lightAllowed) then {
        ["mavic_event_toggleLight", [_uav]] call CBA_fnc_globalEvent;
    };
};
