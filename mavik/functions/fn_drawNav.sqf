/*
    mavic_fnc_drawNav
    Turns the attitude indicator, compass, home and pilot markers on the HUD.
    Author: DarkBall
*/

#include "\mavik\includes\hud_defines.hpp"

params ["_display", "_uav", "_player", "_home"];

if (isNil {missionNamespace getVariable "DB_mavic_mapMode"}) then {
    missionNamespace setVariable ["DB_mavic_mapMode", (missionNamespace getVariable ["mavic_setting_hudNav", 0]) == 1];
};
if (isNil {_display getVariable "DB_mavic_mapMode"}) then {
    _display setVariable ["DB_mavic_mapMode", missionNamespace getVariable ["DB_mavic_mapMode", false]];
};
private _mapMode = _display getVariable ["DB_mavic_mapMode", false];
if (_mapMode isNotEqualTo (_display getVariable ["DB_mavic_mapModeApplied", !_mapMode])) then {
    _display setVariable ["DB_mavic_mapModeApplied", _mapMode];
    {(_display displayCtrl _x) ctrlShow !_mapMode} forEach [IDC_HUD_NAV_PANEL, IDC_HUD_NAV_DISC, IDC_HUD_NAV_RINGS,
        IDC_HUD_NAV_COMPASS, IDC_HUD_NAV_FOV, IDC_HUD_NAV_HOME, IDC_HUD_NAV_PILOT, IDC_HUD_NAV_DRONE, IDC_HUD_NAV_CUSTOMWP];
    {(_display displayCtrl _x) ctrlShow _mapMode} forEach [IDC_HUD_MAP, IDC_HUD_MAP_FRAME];

    private _left = 2.4 + ([HUD_NAV_SIZE, HUD_MAP_WIDTH] select _mapMode) + HUD_TELE_GAP;
    {
        _x params ["_idc", "_offset"];
        private _ctrl = _display displayCtrl _idc;
        _ctrl ctrlSetPositionX (HUD_L(_left + _offset) - HUD_TEXT_INSET);
        _ctrl ctrlCommit 0;
    } forEach [[IDC_HUD_TELE_H, 0], [IDC_HUD_TELE_D, HUD_TELE_D], [IDC_HUD_TELE_VS, HUD_TELE_NUMBER], [IDC_HUD_TELE_HS, HUD_TELE_D + HUD_TELE_NUMBER_D]];
};
if (_mapMode) exitWith {};

(_uav call BIS_fnc_getPitchBank) params ["_pitch", "_bank"];
private _disc = _display displayCtrl IDC_HUD_NAV_DISC;
_disc ctrlSetText format ["\mavik\interface\hud\nav_disc_%1_ca.paa", round (((_pitch max -40 min 40) + 40) / 10)];
_disc ctrlSetAngle [-_bank, 0.5, 0.5];

private _heading = getDirVisual _uav;
(_display displayCtrl IDC_HUD_NAV_COMPASS) ctrlSetAngle [-_heading, 0.5, 0.5];
private _cameraDir = _uav vectorModelToWorldVisual (getPilotCameraDirection _uav);
(_display displayCtrl IDC_HUD_NAV_FOV) ctrlSetAngle [((_cameraDir # 0) atan2 (_cameraDir # 1)) - _heading, 0.5, 0.5];

private _pos = getPosASLVisual _uav;
private _pilot = getPosASLVisual _player;
private _customWP = customWaypointPosition;
private _hasCustomWP = _customWP isEqualType [] && {count _customWP >= 2} && {(_customWP distance2D [0,0,0]) > 1} && {missionNamespace getVariable ["mavic_setting_showCustomWaypoint", true]};
private _far = ((_pos distance2D _home) max (_pos distance2D _pilot));
if (_hasCustomWP && {missionNamespace getVariable ["mavic_setting_showCustomWaypoint", true]}) then {_far = _far max (_pos distance2D _customWP);};
_far = _far * 1.15;
private _steps = [50, 100, 200, 500, 1000, 2000, 5000, 10000];
private _range = _steps param [_steps findIf {_x >= _far}, 10000];
{
    _x params ["_idc", "_point"];
    private _ctrl = _display displayCtrl _idc;
    private _radius = ((_pos distance2D _point) / _range * 9.6) min 9.6;
    private _bearing = (_pos getDir _point) - _heading;
    _ctrl ctrlSetPosition [
        HUD_NAV_CX + HUD_W(_radius * sin _bearing - 1.7),
        HUD_NAV_CY - HUD_U(_radius * cos _bearing + 1.7)
    ];
    _ctrl ctrlCommit 0;
} forEach [[IDC_HUD_NAV_HOME, _home], [IDC_HUD_NAV_PILOT, _pilot]];
(_display displayCtrl IDC_HUD_NAV_PILOT) ctrlSetAngle [getDirVisual _player - _heading, 0.5, 0.5];

private _customCtrl = _display displayCtrl IDC_HUD_NAV_CUSTOMWP;
if (_hasCustomWP) then {
    private _radius = ((_pos distance2D _customWP) / _range * 9.6) min 9.6;
    private _bearing = (_pos getDir _customWP) - _heading;
    _customCtrl ctrlSetPosition [
        HUD_NAV_CX + HUD_W(_radius * sin _bearing - 1.1),
        HUD_NAV_CY - HUD_U(_radius * cos _bearing + 1.1),
        HUD_W(2.2), HUD_U(2.2)
    ];
    _customCtrl ctrlSetText "\mavik\interface\hud\wp_nav_temporary_ca.paa";
    _customCtrl ctrlSetTextColor [1, 1, 1, 1];
    _customCtrl ctrlShow true;
    _customCtrl ctrlCommit 0;
} else {
    _customCtrl ctrlShow false;
};
