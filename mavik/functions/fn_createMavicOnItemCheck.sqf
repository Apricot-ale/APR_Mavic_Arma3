/*
 * fn_createMavicOnItemCheck.sqf
 * Unpacks a Mavic in a free spot in front of a unit that puts the drone item on the ground.
 * The battery charge comes from the item when it was packed as a magazine.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: GroundWeaponHolder <OBJECT>
 * 2: UAV Item <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, Box_Dummy, "ItemMavic3T"] call mavic_fnc_createMavicOnItemCheck;
 *
 * Public: No
 */
params ["_unit", "_container", "_item"];
if !(local _unit) exitWith {};
if ((typeOf _container) != "GroundWeaponHolder") exitWith {};
if !(_item in ["ItemMavic", "ItemMavic3", "ItemMavic3N", "ItemMavic3T", "ItemMavic3X", "Item_Mavic", "Item_Mavic3", "Item_Mavic3T", "Item_Mavic3N", "Item_Mavic3X"]) exitWith {};

// a put can be reported twice, two drones in one spot wreck each other
if (time - (_unit getVariable ["mavic_var_madeAt", -1]) < 0.5) exitWith {};

private _fuelReal = 1;
if (isClass (configFile >> "CfgMagazines" >> _item)) then {
	private _index = (magazinesAmmoCargo _container) findIf { (_x # 0) == _item };
	if (_index < 0) exitWith { _fuelReal = -1 };
	private _ammo = ((magazinesAmmoCargo _container) # _index) # 1;
	_fuelReal = (_ammo / 100) max 0 min 1;
	_container addMagazineAmmoCargo [_item, -1, _ammo];
} else {
	if !(_item in (itemCargo _container)) exitWith { _fuelReal = -1 };
	_container addItemCargoGlobal [_item, -1];
};
if (_fuelReal < 0) exitWith {};
_unit setVariable ["mavic_var_madeAt", time];

private _uavType = switch (_item) do {
	case "ItemMavic3X": { "Mavic_3X" };
	case "ItemMavic3N": { "Mavic_3N" };
	case "ItemMavic3T": { "Mavic_3T" };
	case "Item_Mavic3X": { "Mavic_3X" };
	case "Item_Mavic3N": { "Mavic_3N" };
	case "Item_Mavic3T": { "Mavic_3T" };
	default { "Mavic_3" };
};
// group side: a captive unit reports civilian
private _uavClass = switch (side group _unit) do {
	case EAST: { _uavType + "_OPF" };
	case WEST: { _uavType + "_BLU" };
	case RESISTANCE: { _uavType + "_IND" };
	default { _uavType + "_CIV" };
};

// the collision box is 2.4 m across, so the spot in front must be clear
private _from = (getPosASL _unit) vectorAdd [0, 0, 1];
private _dir = getDir _unit;
private _bearings = [0, 45, -45, 90, -90, 135, -135, 180] apply { _dir + _x };
private _reaches = _bearings apply {
	private _to = _from vectorAdd [3.7 * sin _x, 3.7 * cos _x, 0];
	private _hits = lineIntersectsSurfaces [_from, _to, _unit, _container, true, 1, "GEOM", "NONE"];
	if (_hits isNotEqualTo []) then {
		_from distance2D ((_hits # 0) # 0)
	} else {
		private _spot = _from vectorAdd [2.4 * sin _x, 2.4 * cos _x, 0];
		private _floor = lineIntersectsSurfaces [_spot, _spot vectorAdd [0, 0, -2.5], _unit, _container, true, 1, "GEOM", "NONE"];
		[3.7, 0] select (_floor isEqualTo [])
	};
};
private _best = _reaches findIf { _x >= 3.7 };
if (_best < 0) then { _best = _reaches find (selectMax _reaches) };
private _bearing = _bearings # _best;
private _distance = ((_reaches # _best) - 1.3) max 0.8 min 2.4;

private _spot = (getPosATL _unit) vectorAdd [_distance * sin _bearing, _distance * cos _bearing, 0];
private _Mavic = createVehicle [_uavClass, _spot, [], 0, "CAN_COLLIDE"];
// Drongo's Drone Tweaks takes over drones without this flag
_Mavic setVariable ["ddtTasked", true, true];
_Mavic allowDamage false;
[{
	params ["_mavic"];
	if (isNull _mavic) exitWith {};
	["DB_mavic_allowDamage", [_mavic, true], _mavic] call CBA_fnc_targetEvent;
}, [_Mavic], 2] call CBA_fnc_waitAndExecute;
createVehicleCrew _Mavic;
_Mavic setFuel _fuelReal;
