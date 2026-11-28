/*
 * fn_changeBattery.sqf
 * Refuel UAV with Laserbatteries. This not used if ACE is loading.
 *
 * Arguments:
 * 0: UAV <OBJECT>
 * 1: Player <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [this, player] call mavic_fnc_changeBattery;
 *
 * Public: Yes
 */
params ["_uav", "_player"];

_player removeItem "Laserbatteries";

["DB_mavic_setFuel", [_uav, 1], _uav] call CBA_fnc_targetEvent;