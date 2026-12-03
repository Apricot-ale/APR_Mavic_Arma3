/*
 * fn_makeGrenadeDrone.sqf
 * Registers payload drop behavior when the drone is destroyed.
 *
 * Arguments:
 * 0: UAV <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [this] call Mavic_fnc_makeGrenadeDrone;
 *
 * Public: No
 */
params ["_uav"];

// Drop payload on death where the drone is local: Killed fires only there, and for a flown drone that is the pilot
if !(_uav getVariable ["mavic_drop_eh_killed", false]) then {
	_uav setVariable ["mavic_drop_eh_killed", true];
	_uav addEventHandler ["Killed", {
		params ["_unit"];
		private _grenades = _unit getVariable ["mavic_drop_var_grenadeList", []];
		private _count = count _grenades;
		for "_i" from 0 to (_count - 1) do {
			[_unit, true] call Mavic_fnc_dropGrenade;
		};
	}];
};

// Interaction actions are attached to the player by Mavic_fnc_addPlayerActions.
// Keeping them player-local avoids the grenade holder blocking direct UAV interaction
// and prevents the actions from appearing while the player is controlling the Mavic.
