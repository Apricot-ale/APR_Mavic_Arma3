/* Initialize the synchronized light state. Visual light objects are client-local,
   so they do not participate in server-side AI pathfinding or collision. */
params ["_uav"];
if (!isServer || {isNull _uav}) exitWith {objNull};
private _status = _uav getVariable ["mavic_var_lightStatus", [objNull, false]];
private _enabled = _status param [1, false];
_uav setVariable ["mavic_var_lightStatus", [objNull, _enabled], true];
["mavic_event_syncLight", [_uav, _enabled]] call CBA_fnc_globalEvent;
objNull
