/*
 * Checks whether the player controls a Mavic and executes the selected action.
 * _switch: 0 = drop only, 1 = light only, 2 = drop and light.
 */
params ["_player", ["_switch", 0]];
if (isNull _player || {!(_switch in [0,1,2])}) exitWith {};
private _hasDropAddon = isClass (configFile >> "CfgPatches" >> "Mavic_Drop");
private _uav = [_player] call Mavic_fnc_getControlledMavic;
if (isNull _uav || {!alive _uav}) exitWith {};

if (_switch in [0,2] && {_hasDropAddon}) then {
	if (Mavic_Drop_Setting_dropAllowed) then {
		[_player] call Mavic_fnc_dropGrenade;
	};
};

if (_switch in [1,2] && {mavic_setting_lightAllowed}) then {
	private _status = _uav getVariable ["mavic_var_lightStatus", [objNull, false]];
	private _lightOn = _status param [1, false];
	["mavic_event_toggleLight", [_uav]] call CBA_fnc_serverEvent;
	private _text = uiNameSpace getVariable ["DB_DetachGrenade_text", controlNull];
	if (!isNull _text) then {
		_text ctrlSetStructuredText parseText localize (if (_lightOn) then {"STR_Mavic_HUD_dropMessage_off"} else {"STR_Mavic_HUD_dropMessage"});
	};
	[missionNamespace, "mavic_EH_showMessage", []] call BIS_fnc_callScriptedEventHandler;
};
