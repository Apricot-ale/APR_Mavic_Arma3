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

// Remove the cargo before spawning. A duplicate Put callback then finds no matching item,
// while two distinct Mavic items can still be unpacked in quick succession.
private _fuelReal = 1;
private _ammoRestore = -1;
if (isClass (configFile >> "CfgMagazines" >> _item)) then {
	private _index = (magazinesAmmoCargo _container) findIf { (_x # 0) == _item };
	if (_index < 0) exitWith { _fuelReal = -1 };
	private _ammo = ((magazinesAmmoCargo _container) # _index) # 1;
    _ammoRestore = _ammo;
	_fuelReal = (_ammo / 100) max 0 min 1;
	_container addMagazineAmmoCargo [_item, -1, _ammo];
} else {
	if !(_item in (itemCargo _container)) exitWith { _fuelReal = -1 };
	_container addItemCargoGlobal [_item, -1];
};
if (_fuelReal < 0) exitWith {};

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

// The Mavic is about 2.4 m across. Only use a candidate with clear geometry,
// ground below it, and enough room from nearby vehicles (including other Mavics).
private _from = (getPosASL _unit) vectorAdd [0, 0, 0.7];
private _dir = getDir _unit;
private _bearings = [0, 45, -45, 90, -90, 135, -135, 180] apply {_dir + _x};
private _candidate = [];
{
    private _bearing = _x;
    private _spotATL = (getPosATL _unit) vectorAdd [2.65 * sin _bearing, 2.65 * cos _bearing, 0];
    private _spotASL = ATLToASL _spotATL;
    private _rayStart = _spotASL vectorAdd [0,0,1.0];
    private _rayEnd = _spotASL vectorAdd [0,0,-1.5];
    private _groundHits = lineIntersectsSurfaces [_rayStart, _rayEnd, _unit, _container, true, 1, "GEOM", "NONE"];
    private _groundOK = (_groundHits isNotEqualTo []) && {!surfaceIsWater _spotATL};
    private _approachHits = lineIntersectsSurfaces [_from, _rayStart, _unit, _container, true, 1, "GEOM", "NONE"];
    private _approachOK = _approachHits isEqualTo [];
    private _nearVehicles = nearestObjects [_spotATL, ["AllVehicles"], 4.5, true];
    private _vehicleClear = (_nearVehicles findIf {
        if (_x isEqualTo _unit || {_x isEqualTo _container} || {!alive _x}) then {false} else {
            private _bb = boundingBoxReal _x;
            private _bbMin = _bb # 0;
            private _bbMax = _bb # 1;
            private _radius = ((abs ((_bbMax # 0) - (_bbMin # 0))) max (abs ((_bbMax # 1) - (_bbMin # 1)))) * 0.5;
            (_x distance2D _spotATL) < (1.35 + _radius)
        }
    }) < 0;
    if (_groundOK && {_approachOK} && {_vehicleClear}) exitWith {_candidate = [_spotATL, _bearing]};
} forEach _bearings;

if (_candidate isEqualTo []) exitWith {
    // No safe deployment position: put the exact item (and magazine charge) back.
    if (isNull _container) then {
        private _restoreHolder = createVehicle ["GroundWeaponHolder", getPosATL _unit, [], 0, "CAN_COLLIDE"];
        if (isClass (configFile >> "CfgMagazines" >> _item)) then {
            _restoreHolder addMagazineAmmoCargo [_item, 1, _ammoRestore max 0];
        } else {
            _restoreHolder addItemCargoGlobal [_item, 1];
        };
    } else {
        if (isClass (configFile >> "CfgMagazines" >> _item)) then {
            _container addMagazineAmmoCargo [_item, 1, _ammoRestore max 0];
        } else {
            _container addItemCargoGlobal [_item, 1];
        };
    };
    systemChat "Mavic: No safe space nearby. Deployment cancelled; the item was returned.";
};

_candidate params ["_spot", "_bearing"];
private _Mavic = createVehicle [_uavClass, _spot, [], 0, "CAN_COLLIDE"];
_Mavic setDir _bearing;
_Mavic setVariable ["DB_mavic_home", getPosASL _unit, true];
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
