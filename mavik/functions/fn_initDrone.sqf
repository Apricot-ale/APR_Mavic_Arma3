/*
 * fn_initDrone.sqf
 * Server-authoritative grenade holder creation and attachment.
 * Arguments: [UAV, Magazine class, Caller]
 */
params ["_uav", "_grenade", ["_caller", objNull], ["_fromZeus", false]];
if (is3DEN || {isNull _uav} || {!alive _uav} || {_grenade isEqualTo ""}) exitWith {false};

if (!isServer) exitWith {
	["mavic_core_server_initDrone", [_uav, _grenade, _caller, _fromZeus]] call CBA_fnc_serverEvent;
	true
};

private _sendResult = {
	params ["_success", ["_consume", false]];
	if (!isNull _caller) then {
		["mavic_core_grenadeAttachResult", [_caller, _grenade, _success, _consume], _caller] call CBA_fnc_targetEvent;
	};
};

if !(_uav isKindOf "Mavic_drone_base_F") exitWith { [false] call _sendResult; false };
if (!isClass (configFile >> "CfgPatches" >> "Mavic_Drop")) exitWith { [false] call _sendResult; false };
if (!isClass (configFile >> "CfgMagazines" >> _grenade)) exitWith { [false] call _sendResult; false };
if !(Mavic_Drop_Setting_dropAllowed) exitWith { [false] call _sendResult; false };

private _allowed = missionNamespace getVariable ["Mavic_Drop_Setting_allowedGrenades", "['Mavic_M67','Mavic_V40','Mavic_F1','Mavic_VOG25','Mavic_TBG','Mavic_M433']"];
if (_allowed isEqualType "") then { _allowed = parseSimpleArray _allowed; };
if !(_allowed isEqualType []) then { _allowed = []; };
private _allowedUpper = _allowed apply { toUpperANSI _x };
if !((toUpperANSI _grenade) in _allowedUpper) exitWith { [false] call _sendResult; false };

if (isNull _caller || {!alive _caller}) exitWith { [false] call _sendResult; false };
private _requestOwner = remoteExecutedOwner;
if (_requestOwner > 2 && {owner _caller != _requestOwner}) exitWith { [false] call _sendResult; false };
private _isZeus = _fromZeus && {!isNull (getAssignedCuratorLogic _caller)};
if (_fromZeus && {!_isZeus}) exitWith { [false] call _sendResult; false };
private _callerValid = _isZeus;
if (!_isZeus) then {
	private _callerMagazines = magazines _caller;
	private _hasGrenade = _callerMagazines findIf {
		(toUpperANSI _x) isEqualTo (toUpperANSI _grenade)
	};
	_callerValid = (_caller distance _uav < 3)
		&& {!(isEngineOn _uav)}
		&& {abs (speed _uav) < 1}
		&& {_hasGrenade >= 0};
};
if (!_callerValid) exitWith { [false] call _sendResult; false };

private _attachedGrenades = +(_uav getVariable ["mavic_drop_var_grenadeList", []]);
if (count _attachedGrenades >= 2) exitWith { [false] call _sendResult; false };

private _grenadeAmmo = getText (configFile >> "CfgMagazines" >> _grenade >> "ammo");
if (_grenadeAmmo isEqualTo "") exitWith { [false] call _sendResult; false };
private _mass = getNumber (configFile >> "CfgAmmo" >> _grenadeAmmo >> "Mavic_weight");
if (_mass <= 0) then { _mass = getNumber (configFile >> "CfgMagazines" >> _grenade >> "mass"); };
if (_mass <= 0) then { _mass = 250; };
private _currentMass = 0;
{
	private _class = if (_x isEqualType "") then { _x } else { _x param [0, ""] };
	private _ammo = getText (configFile >> "CfgMagazines" >> _class >> "ammo");
	private _entryMass = getNumber (configFile >> "CfgAmmo" >> _ammo >> "Mavic_weight");
	if (_entryMass <= 0) then { _entryMass = getNumber (configFile >> "CfgMagazines" >> _class >> "mass"); };
	if (_entryMass <= 0) then { _entryMass = 250; };
	_currentMass = _currentMass + _entryMass;
} forEach _attachedGrenades;
if (_currentMass + _mass > 750) exitWith { [false] call _sendResult; false };

private _grenadeLive = getNumber (configFile >> "CfgAmmo" >> _grenadeAmmo >> "timeToLive");
private _slot = (count _attachedGrenades) min 1;
private _selectionAmmo = [[-0.02, 0, -0.06], [0.02, 0, -0.06]] select _slot;
private _selectionMagazine = [[-0.14, 0, 0.55], [-0.07, 0, 0.55]] select _slot;
private _holder = objNull;

if (_grenadeLive isEqualTo 1e+10) then {
	_holder = _grenadeAmmo createVehicle [0, 0, 1000];
	_holder allowDamage false;
	_holder enableSimulationGlobal false;
	["mavic_event_noCollision", [_holder, _uav]] call CBA_fnc_globalEvent;
	_holder attachTo [_uav, _selectionAmmo];
	_holder setVectorDirAndUp [[0, 0, -1], [0.1, 0.1, 1]];
} else {
	_holder = "GroundWeaponHolder_Scripted" createVehicle [0, 0, 1000];
	_holder addMagazineCargoGlobal [_grenade, 1];
	_holder lockInventory true;
	["mavic_event_noCollision", [_holder, _uav]] call CBA_fnc_globalEvent;
	_holder attachTo [_uav, _selectionMagazine];
	[_holder, _uav] spawn {
		params ["_target", "_vehicle"];
		waitUntil { sleep 1; isNull _target || {!alive _target} || {magazineCargo _target isEqualTo []} };
		if (!isNull _target && {alive _target}) then {
			private _entries = +(_vehicle getVariable ["mavic_drop_var_grenadeList", []]);
			_entries = _entries select {
				private _entryHolder = if (_x isEqualType []) then { _x param [1, objNull] } else { objNull };
				_entryHolder isNotEqualTo _target
			};
			_vehicle setVariable ["mavic_drop_var_grenadeList", _entries, true];
			deleteVehicle _target;
		};
	};
};

if (isNull _holder) exitWith { [false] call _sendResult; false };
_attachedGrenades pushBack [_grenade, _holder];
_uav setVariable ["mavic_drop_var_grenadeList", _attachedGrenades, true];
[true, !_isZeus] call _sendResult;
true;
