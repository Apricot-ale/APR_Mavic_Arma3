/* Toggle the Mavic search light on the server. */
params ["_uav"];
if (isNull _uav || {!(_uav isKindOf "Mavic_drone_base_F")} || {!alive _uav} || {!mavic_setting_lightAllowed}) exitWith {};
if (!isServer) exitWith { ["mavic_event_toggleLight", [_uav]] call CBA_fnc_serverEvent; };
private _status = _uav getVariable ["mavic_var_lightStatus", [objNull, false]];
private _lightObj = _status param [0, objNull];
private _lightOn = _status param [1, false];
if (isNull _lightObj) then {
	_lightObj = [_uav] call Mavic_fnc_createLight;
};
if (isNull _lightObj) exitWith {};
private _newState = !_lightOn;
_lightObj hideObjectGlobal (!_newState);
_uav setVariable ["mavic_var_lightStatus", [_lightObj, _newState], true];
