/*
 * fn_dropGrenade.sqf
 * Drops the next attached munition from the drone, on the machine where the drone is simulated,
 * so the grenade starts right under the real airframe.
 *
 * Arguments:
 * 0: Caller (player) OR UAV when _isForce is true <OBJECT>
 * 1: isForce <BOOLEAN> — if true, arg 0 is the UAV
 *
 * Return Value:
 * Boolean
 *
 * Example:
 * [player] call Mavic_fnc_dropGrenade;
 * [uav, true] call Mavic_fnc_dropGrenade;
 *
 * Public: No
 */
params [["_caller", objNull], ["_isForce", false]];
private _uav = if (_isForce) then { _caller } else { [_caller] call mavic_fnc_getControlledMavic };
if (isNull _uav || {!(_uav isKindOf "Mavic_drone_base_F")} || {!_isForce && {!alive _uav}}) exitWith { false };
if (!_isForce && {!Mavic_Drop_Setting_dropAllowed}) exitWith { false };
if (!local _uav) exitWith {
	["mavic_drop_dropGrenade", [_uav, true], _uav] call CBA_fnc_targetEvent;
	true
};
private _attachedGrenades = +(_uav getVariable ["mavic_drop_var_grenadeList", []]);
if (_attachedGrenades isEqualTo []) exitWith { false };
// LIFO — drop the last attached munition
private _dropGrenade = _attachedGrenades deleteAt ((count _attachedGrenades) - 1);
private _grenade = if (_dropGrenade isEqualType "") then { _dropGrenade } else { _dropGrenade param [0, ""] };
private _holder = if (_dropGrenade isEqualType []) then { _dropGrenade param [1, objNull] } else { objNull };
_uav setVariable ["mavic_drop_var_grenadeList", _attachedGrenades, true];
if (!isNull _holder) then {
	detach _holder;
	deleteVehicle _holder;
};
private _grenadeAmmo = getText (configFile >> "CfgMagazines" >> _grenade >> "ammo");
if (_grenadeAmmo isEqualTo "") exitWith { false };

private _windEffectMultiplier = missionNamespace getVariable ["Mavic_Drop_Setting_windCoef", 0.11];
private _grenadeMass = (getNumber (configFile >> "CfgAmmo" >> _grenadeAmmo >> "Mavic_weight") / 1000) max 0.2;
private _wind = wind;
private _scaledWind = [
	(_wind select 0) * _windEffectMultiplier / _grenadeMass,
	(_wind select 1) * _windEffectMultiplier / _grenadeMass
];
private _uavVelocity = velocity _uav;

private _projectile = _grenadeAmmo createVehicle [0, 0, 1000];
// kills count for the pilot, only the server can set the shot parents
private _instigator = (UAVControl _uav) param [0, objNull];
if (isNull _instigator && {!_isForce}) then { _instigator = _caller };
["DB_mavic_shotParents", [_projectile, [_uav, _instigator]]] call CBA_fnc_serverEvent;
// Arma's blast falloff destroys the drone far past the grenade's radius, and HandleDamage cannot stop it
_projectile setVariable ["mavic_drop_var_uav", _uav];
_projectile addEventHandler ["Explode", {
	params ["_projectile", "_pos"];
	private _uav = _projectile getVariable ["mavic_drop_var_uav", objNull];
	if (!alive _uav || {!isDamageAllowed _uav} || {(getPosASL _uav) vectorDistance _pos <= getNumber (configFile >> "CfgAmmo" >> typeOf _projectile >> "indirectHitRange")}) exitWith {};
	_uav allowDamage false;
	[{_this allowDamage true}, _uav] call CBA_fnc_execNextFrame;
}];
_projectile disableCollisionWith _uav;
// it falls a frame late, so it spawns further down the drone's axis to stay clear of it
private _closing = (-(_uavVelocity vectorDotProduct vectorUp _uav)) max 0;
_projectile setPosASL (_uav modelToWorldWorld [0, 0, -0.3 - _closing * ((2 * diag_deltaTime * accTime) max 0.05 min 0.2)]);
_projectile setVectorDirAndUp [[0, 0, -1], [0.1, 0.1, 1]];
_projectile setVelocity [
	(_uavVelocity select 0) + (_scaledWind select 0),
	(_uavVelocity select 1) + (_scaledWind select 1),
	((_uavVelocity select 2) min 0) - 3
];
true
