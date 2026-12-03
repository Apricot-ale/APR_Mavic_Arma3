/* Start a manual Return-To-Home sequence without disconnecting the operator. */
params [["_player", player]];
if (isNull _player || {!(_player isKindOf "Man")}) exitWith {};
private _uav = [_player] call Mavic_fnc_getControlledMavic;
if (isNull _uav || {!alive _uav}) exitWith {};
private _home = _uav getVariable ["DB_mavic_home", []];
if (_home isEqualTo []) then {_home = getPosASL _player;};
private _destination = (missionNamespace getVariable ["mavic_setting_rthDestination", 0]) max 0 min 1;
private _target = [_home, getPosASL _player] select (_destination == 1);
["mavic_event_executeRTH", [_uav, _target]] call CBA_fnc_globalEvent;
true
