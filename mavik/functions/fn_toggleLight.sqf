/* Toggle the Mavic search light on the server; visuals are local client objects. */
params ["_uav"];
if (isNull _uav || {!(_uav isKindOf "Mavic_drone_base_F")} || {!alive _uav} || {!mavic_setting_lightAllowed}) exitWith {};
if (!local _uav) exitWith {};
private _status = _uav getVariable ["mavic_var_lightStatus", [objNull, false]];
private _newState = !(_status param [1, false]);
_uav setVariable ["mavic_var_lightStatus", [objNull, _newState], true];
["mavic_event_syncLight", [_uav, _newState]] call CBA_fnc_globalEvent;
["mavic_event_showLightMessage", [_uav, _newState]] call CBA_fnc_globalEvent;
