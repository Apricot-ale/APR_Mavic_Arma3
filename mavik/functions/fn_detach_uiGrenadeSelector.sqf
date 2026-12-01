#define GRID_W( num ) ( num * ( pixelGridNoUIScale * pixelW * 2 ))
#define GRID_H( num ) ( num * ( pixelGridNoUIScale * pixelH * 2 ))
/*
 * fn_detach_uiGrenadeSelector.sqf
 * Description
 *
 * Arguments:
 * 0: UAV <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [this] call Mavic_fnc_detach_uiGrenadeSelector;
 *
 * Public: No
 */
params ["_target"];

private _iterationGreandes = _target getVariable ["mavic_drop_var_grenadeList", []];

private _display = findDisplay 46 createDisplay "RscDisplayEmpty";
_display displayAddEventHandler ["Unload", { ["UNLOAD"] call Mavic_fnc_dynamicBlurToggle; }];

["ONLOAD"] call Mavic_fnc_dynamicBlurToggle;

private _mainText = _display ctrlCreate ["ctrlStructuredText", -1];
_mainText ctrlSetPosition [safeZoneXAbs, safeZoneY + GRID_H(3), safeZoneWAbs, GRID_H(3)];
_mainText ctrlSetStructuredText parseText "<t font='PuristaLight' align='center'>Detach Grenades</t>";
_mainText ctrlSetFontHeight (GRID_H(1.3));
_mainText ctrlCommit 0.0;

private _radius = GRID_H(8);
private _sizeW = GRID_W(3);
private _sizeH = GRID_H(3);

private _count = count _iterationGreandes;
for "_i" from 0 to _count - 1 do {
    private _angle = deg(_i * (2 * pi / _count));
    private _entry = _iterationGreandes select _i;
    private _grenade = if (_entry isEqualType "") then { _entry } else { _entry param [0, ""] };
    private _holder = if (_entry isEqualType []) then { _entry param [1, objNull] } else { objNull };

    private _x = 0.5 + (_radius * cos(_angle)) - (_sizeW / 2);
    private _y = 0.5 + (_radius * sin(_angle)) - (_sizeH / 2);

    private _pictureButton = _display ctrlCreate ["ctrlButtonPictureKeepAspect", -1];
    _pictureButton ctrlSetText (getText(configFile >> "CfgMagazines" >> _grenade >> "picture"));
    _pictureButton ctrlSetBackgroundColor [0, 0, 0, 0];
    _pictureButton ctrlSetPosition [_x, _y, _sizeW, _sizeH];
    _pictureButton setVariable ["mavic_drop_var_grenadeUIdata", [_target, _holder, _grenade, _display]];
    _pictureButton ctrlAddEventHandler ["ButtonClick", {
        params ["_control"];

        private _data = _control getVariable ["mavic_drop_var_grenadeUIdata", []];
        private _player = missionNamespace getVariable ["bis_fnc_moduleRemoteControl_unit", player];

        _data params ["_target", "_holder", "_grenadeMagazine", "_display"];

        private _mavic_drop_var_grenadeList = +(_target getVariable ["mavic_drop_var_grenadeList", []]);
        private _entryIndex = -1;
        if (!isNull _holder) then {
            _entryIndex = _mavic_drop_var_grenadeList findIf {
                _x isEqualType [] && {(_x param [1, objNull]) isEqualTo _holder}
            };
        };
        if (_entryIndex < 0) then {
            _entryIndex = _mavic_drop_var_grenadeList findIf {
                if (_x isEqualType "") then {
                    _x isEqualTo _grenadeMagazine
                } else {
                    (_x param [0, ""]) isEqualTo _grenadeMagazine
                }
            };
        };
        if (_entryIndex < 0) exitWith { _display closeDisplay 1; };

        // With a full inventory it goes on the ground instead of being lost.
        if (_player canAdd _grenadeMagazine) then {
            _player addMagazineGlobal _grenadeMagazine;
        } else {
            private _ground = createVehicle ["GroundWeaponHolder", _player modelToWorld [0, 0.8, 0], [], 0, "CAN_COLLIDE"];
            _ground addMagazineCargoGlobal [_grenadeMagazine, 1];
        };

        _mavic_drop_var_grenadeList deleteAt _entryIndex;
        if (!isNull _holder) then { deleteVehicle _holder; };
        _target setVariable ["mavic_drop_var_grenadeList", _mavic_drop_var_grenadeList, true];
        _display closeDisplay 1;
    }];

    _pictureButton ctrlCommit 0;

    private _pictureText = _display ctrlCreate ["ctrlStructuredText", -1];
    _pictureText ctrlSetPosition [_x, _y + _sizeH + GRID_H(0.2), _sizeW, GRID_H(2)];
    _pictureText ctrlSetStructuredText parseText format ["<t font='PuristaMedium' align='center'>%1</t>", getText(configFile >> "CfgMagazines" >> _grenade >> "displayName")];
    _pictureText ctrlSetFontHeight (GRID_H(0.8));
    _pictureText ctrlCommit 0.0;
};