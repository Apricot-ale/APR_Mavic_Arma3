/*
 * fn_killed.sqf
 * Run mavic terminate scripts.
 *
 * Arguments:
 * 0: UAV <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [this] call mavic_fnc_killed;
 *
 * Public: No
 */
params ["_uav"];

["mavic_event_syncLight", [_uav, false]] call CBA_fnc_globalEvent;

{_x setDamage 1;} forEach (crew _uav);
