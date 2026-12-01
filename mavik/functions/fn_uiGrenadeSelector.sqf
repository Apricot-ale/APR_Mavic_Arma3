#define GRID_W( num ) ( num * ( pixelGridNoUIScale * pixelW * 2 ))
#define GRID_H( num ) ( num * ( pixelGridNoUIScale * pixelH * 2 ))
/*
 * Opens the grenade selection UI from an addAction callback.
 * Arguments: [target, caller, actionId, arguments]
 */
params ["_target", "_caller", "_actionId", ["_arguments", []]];
if (isNull _target || {!alive _target} || {isNull _caller}) exitWith {};
if (!Mavic_Drop_Setting_dropAllowed) exitWith {};

private _allItems = [_caller, true, true, true, true, true, true] call CBA_fnc_uniqueUnitItems;

private _allowedGrenades = missionNamespace getVariable ["Mavic_Drop_Setting_allowedGrenades", "['Mavic_M67', 'Mavic_V40', 'Mavic_F1', 'Mavic_VOG25', 'Mavic_TBG', 'Mavic_M433']"];
if (_allowedGrenades isEqualType "") then { _allowedGrenades = parseSimpleArray _allowedGrenades; };
if !(_allowedGrenades isEqualType []) then { _allowedGrenades = []; };
_allowedGrenades = _allowedGrenades apply { toUpperANSI _x };
_allItems = _allItems select { (toUpperANSI _x) in _allowedGrenades };
if (_allItems isEqualTo []) exitWith { systemChat "There are no suitable grenades in inventory..." };

private _display = findDisplay 46 createDisplay "RscDisplayEmpty";
_display displayAddEventHandler ["Unload", { ["UNLOAD"] call Mavic_fnc_dynamicBlurToggle; }];
["ONLOAD"] call Mavic_fnc_dynamicBlurToggle;

private _mainText = _display ctrlCreate ["ctrlStructuredText", -1];
_mainText ctrlSetPosition [safeZoneXAbs, safeZoneY + GRID_H(3), safeZoneWAbs, GRID_H(3)];
_mainText ctrlSetStructuredText parseText "<t font='PuristaLight' align='center'>Attach Grenades</t>";
_mainText ctrlSetFontHeight (GRID_H(1.3));
_mainText ctrlCommit 0;

private _radius = GRID_H(8);
private _sizeW = GRID_W(3);
private _sizeH = GRID_H(3);
private _count = count _allItems;
for "_i" from 0 to (_count - 1) do {
	private _angle = deg (_i * (2 * pi / _count));
	private _grenadeClass = _allItems # _i;
	private _x = 0.5 + (_radius * cos _angle) - (_sizeW / 2);
	private _y = 0.5 + (_radius * sin _angle) - (_sizeH / 2);
	private _button = _display ctrlCreate ["ctrlButtonPictureKeepAspect", -1];
	_button ctrlSetText (getText (configFile >> "CfgMagazines" >> _grenadeClass >> "picture"));
	_button ctrlSetBackgroundColor [0,0,0,0];
	_button ctrlSetPosition [_x, _y, _sizeW, _sizeH];
	_button setVariable ["Mavic_grenadeUIData", [_target, _caller, _grenadeClass, _display]];
	_button ctrlAddEventHandler ["ButtonClick", {
		params ["_control"];
		private _data = _control getVariable ["Mavic_grenadeUIData", []];
		_data params ["_target", "_caller", "_grenadeClass", "_display"];
		if (isNull _target || {!alive _target} || {isNull _caller} || {!alive _caller}) exitWith {};
		private _attached = _target getVariable ["mavic_drop_var_grenadeList", []];
		private _massOf = {
			params ["_class"];
			private _ammo = getText (configFile >> "CfgMagazines" >> _class >> "ammo");
			private _mass = getNumber (configFile >> "CfgAmmo" >> _ammo >> "Mavic_weight");
			if (_mass <= 0) then { _mass = getNumber (configFile >> "CfgMagazines" >> _class >> "mass"); };
			if (_mass <= 0) then { _mass = 250; };
			_mass
		};
		private _totalMass = 0;
		{
			private _class = if (_x isEqualType "") then { _x } else { _x param [0, ""] };
			_totalMass = _totalMass + ([_class] call _massOf);
		} forEach _attached;
		if ((count _attached) >= 2 || {_totalMass + ([_grenadeClass] call _massOf) > 750}) exitWith {
			systemChat "Mavic: Payload capacity exceeded.";
		};
		private _callerMagazines = magazines _caller;
		private _hasGrenade = _callerMagazines findIf {
			(toUpperANSI _x) isEqualTo (toUpperANSI _grenadeClass)
		};
		if (_hasGrenade < 0) exitWith { systemChat "Mavic: The selected grenade is no longer in inventory."; };
		[_target, _grenadeClass, _caller] call Mavic_fnc_initDrone;
		_display closeDisplay 1;
	}];
	_button ctrlCommit 0;
	private _label = _display ctrlCreate ["ctrlStructuredText", -1];
	_label ctrlSetPosition [_x, _y + _sizeH + GRID_H(0.2), _sizeW, GRID_H(2)];
	_label ctrlSetStructuredText parseText format ["<t font='PuristaMedium' align='center'>%1</t>", getText (configFile >> "CfgMagazines" >> _grenadeClass >> "displayName")];
	_label ctrlSetFontHeight (GRID_H(0.8));
	_label ctrlCommit 0;
};
