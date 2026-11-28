/*
 * fn_checkUAVGrenadeDrop.sqf
 * Check the player is controlling a Mavic (UAV terminal OR Zeus remote control),
 * then change the light state and/or drop munitions.
 *
 * Arguments:
 * 0: Player <OBJECT>
 * 1: Light or Drop or Both <NUMBER>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, 0] call mavic_fnc_checkUAVGrenadeDrop;
 *
 * Public: Yes
 */
params ["_player", ["_switch", 0]];

private _uav = [_player] call mavic_fnc_getControlledMavic;
if (isNull _uav) exitWith {};

private _lightStatus = _uav getVariable ["mavic_var_lightStatus", [objNull, false]];
private _lightObj = _lightStatus #0;
private _lightOn = _lightStatus #1;
// the light is made on the server, a client gets it on its next press
if ((isNull _lightObj) && mavic_setting_lightAllowed) then {
	_lightObj = [_uav] call mavic_fnc_createLight;
	if (isNil "_lightObj") then { _lightObj = objNull };
};
if (_lightOn) then {
	private _text = uiNameSpace getVariable ["DB_DetachGrenade_text", controlNull];
	_text ctrlSetStructuredText parseText localize "STR_Mavic_HUD_DropMessage_Off";
	_uav setVariable ["mavic_var_lightStatus", [_lightObj, false], true];
} else {
	private _text = uiNameSpace getVariable ["DB_DetachGrenade_text", controlNull];
	_text ctrlSetStructuredText parseText localize "STR_Mavic_HUD_DropMessage";
	_uav setVariable ["mavic_var_lightStatus", [_lightObj, true], true];
};
[missionNamespace, "mavic_EH_showMessage", []] call BIS_fnc_callScriptedEventHandler;

switch (_switch) do {
	case 0: {
		[_uav, true] call mavic_drop_fnc_dropGrenade;
	};
	case 1: {
		if (mavic_setting_lightAllowed) then {
			if (_lightOn) then {
				["mavic_event_hide", [_lightObj, true]] call CBA_fnc_serverEvent;
			} else {
				["mavic_event_hide", [_lightObj, false]] call CBA_fnc_serverEvent;
			};
		};
	};
	case 2: {
		[_uav, true] call mavic_drop_fnc_dropGrenade;
		if (mavic_setting_lightAllowed) then {
			if (_lightOn) then {
				["mavic_event_hide", [_lightObj, true]] call CBA_fnc_serverEvent;
			} else {
				["mavic_event_hide", [_lightObj, false]] call CBA_fnc_serverEvent;
			};
		};
	};
	default {};
};
