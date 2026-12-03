/*
    mavic_fnc_drawHud
    Draws the DJI Fly style HUD: status, battery, link, speed, zoom and camera data.
    Author: DarkBall
*/

#include "\mavik\includes\hud_defines.hpp"

private _display = uiNamespace getVariable ["DB_mavic_hud", displayNull];
if (isNull _display) exitWith {};

private _player = missionNamespace getVariable ["bis_fnc_moduleRemoteControl_unit", player];
private _uav = cameraOn;
private _airborne = !isTouchingGround _uav;
// shadow=2 gives the thin outline, left alone the game adds a drop shadow
private _text = {parseText format ["<t shadow='2' shadowColor='#80000000'>%1</t>", _this]};

private _home = _uav getVariable ["DB_mavic_home", []];
if (_home isEqualTo []) then {
    _home = getPosASL _player;
    _uav setVariable ["DB_mavic_home", _home, true];
};
if (!_airborne) then {
    private _groundHome = getPosASL _uav;
    if (_home distance2D _groundHome > 0.5 || {abs ((_home # 2) - (_groundHome # 2)) > 0.5}) then {
        _home = _groundHome;
        _uav setVariable ["DB_mavic_home", _home, true];
    } else {
        _home = _groundHome;
    };
};

// the nav moves every frame, the texts only ten times a second
[_display, _uav, _player, _home] call mavic_fnc_drawNav;

private _cameraDir = _uav vectorModelToWorldVisual (getPilotCameraDirection _uav);
private _pitch = (asin ((_cameraDir # 2) max -1 min 1)) max -90 min 20;
private _gimbal = [IDC_HUD_GIMBAL_SCALE, IDC_HUD_GIMBAL_MARKER, IDC_HUD_GIMBAL_TEXT] apply {_display displayCtrl _x};
if (abs (_pitch - (_display getVariable ["DB_mavic_pitch", _pitch])) > 1) then {
    _display setVariable ["DB_mavic_pitchShownUntil", time + 2];
};
_display setVariable ["DB_mavic_pitch", _pitch];
private _gimbalVisible = time < (_display getVariable ["DB_mavic_pitchShownUntil", 0]);
private _wasVisible = _display getVariable "DB_mavic_gimbalVisible";
if (isNil "_wasVisible" || {_gimbalVisible isNotEqualTo _wasVisible}) then {
    _display setVariable ["DB_mavic_gimbalVisible", _gimbalVisible];
    {
        _x ctrlSetFade ([1, 0] select _gimbalVisible);
        _x ctrlCommit ([0, 0.3] select !isNil "_wasVisible");
    } forEach _gimbal;
};
if (_gimbalVisible) then {
    private _markerY = HUD_GIMBAL_Y + HUD_GIMBAL_H * (4 + (20 - _pitch) / 110 * 232) / 240;
    (_gimbal # 1) ctrlSetPositionY (_markerY - HUD_U(0.7));
    (_gimbal # 1) ctrlCommit 0;
    (_gimbal # 2) ctrlSetPositionY (_markerY - HUD_U(1.2));
    (_gimbal # 2) ctrlCommit 0;
    (_gimbal # 2) ctrlSetStructuredText (format ["%1°", round _pitch] call _text);
};

if (diag_tickTime < (_display getVariable ["DB_mavic_textsAt", 0])) exitWith {};
_display setVariable ["DB_mavic_textsAt", diag_tickTime + 0.1];

private _fuel = fuel _uav;
private _signal = [_player, _uav] call mavic_fnc_getSignal;
private _yellow = "#ffc30a";
private _red = "#ff453a";

private _state = switch (true) do {
    case (_signal < 0.05): {["STR_mavic_status_signalLost", _red, "STR_mavic_warn_signalLost", true]};
    case (_fuel < 0.15): {["STR_mavic_status_criticalBattery", _red, "STR_mavic_warn_criticalBattery", true]};
    case (_fuel < 0.3): {["STR_mavic_status_lowBattery", _yellow, "STR_mavic_warn_lowBattery", false]};
    case (_signal < 0.2): {["STR_mavic_status_weakSignal", _yellow, "STR_mavic_warn_weakSignal", false]};
    case (_airborne && {vectorMagnitude wind > 10.7}): {["STR_mavic_status_inFlight", "#ffffff", "STR_mavic_warn_wind", false]};
    case (_airborne): {["STR_mavic_status_inFlight", "#ffffff", "", false]};
    default {["STR_mavic_status_ready", "#ffffff", "", false]};
};
_state params ["_status", "_statusColour", "_warning", "_critical"];

if !(_display getVariable ["DB_mavic_labels", false]) then {
    _display setVariable ["DB_mavic_labels", true];
    {
        (_display displayCtrl (_x # 0)) ctrlSetStructuredText ((_x # 1) call _text);
    } forEach [[IDC_HUD_AF, "AF"], [IDC_HUD_STORAGE_LABEL, "Storage"], [IDC_HUD_RES_LABEL, "RES&amp;FPS"], [IDC_HUD_EV_LABEL, "EV"]];
};
(_display displayCtrl IDC_HUD_MODE) ctrlSetStructuredText (format ["%1 Mode", "CNS" select [missionNamespace getVariable ["DB_mavic_mode", 1], 1]] call _text);
(_display displayCtrl IDC_HUD_STATUS) ctrlSetStructuredText (format ["<t color='%2'>%1</t>", localize _status, _statusColour] call _text);

private _banner = _display displayCtrl IDC_HUD_BANNER;
private _bannerText = _display displayCtrl IDC_HUD_BANNER_TEXT;
_banner ctrlShow (_warning != "");
_bannerText ctrlShow (_warning != "");
if (_warning != "") then {
    _banner ctrlSetTextColor ([[1, 0.76, 0.04, 0.95], [1, 0.27, 0.23, 0.95]] select _critical);
    _bannerText ctrlSetStructuredText parseText format ["<t color='%2' shadow='0'>%1</t>", localize _warning, ["#1c1c1c", "#ffffff"] select _critical];
};

// 30 min on a full pack
private _batteryState = [0, 1] select (_fuel < 0.3);
if (_fuel < 0.15) then {_batteryState = 2};
private _battery = _display displayCtrl IDC_HUD_BATTERY;
_battery ctrlSetText format ["\mavik\interface\hud\battery_%1_ca.paa", round (_fuel * 10) * 10];
_battery ctrlSetTextColor ([[0.2, 0.85, 0.55, 1], [1, 0.76, 0.04, 1], [1, 0.27, 0.23, 1]] select _batteryState);
(_display displayCtrl IDC_HUD_BATTERY_TEXT) ctrlSetStructuredText (str floor (_fuel * 100) call _text);

private _secondsLeft = floor (_fuel * 1800);
(_display displayCtrl IDC_HUD_FLIGHT_TIME) ctrlSetStructuredText (format ["%1'%2""",
    floor (_secondsLeft / 60), [_secondsLeft mod 60, 2] call CBA_fnc_formatNumber] call _text);

(_display displayCtrl IDC_HUD_SIGNAL) ctrlSetText format ["\mavik\interface\hud\signal_%1_ca.paa", (ceil (_signal * 5)) max 0 min 5];
(_display displayCtrl IDC_HUD_GPS_TEXT) ctrlSetStructuredText (str (27 + round (2 + 2 * sin (time * 3))) call _text);

(_display displayCtrl IDC_HUD_TAKEOFF) ctrlSetText (["\mavik\interface\hud\takeoff_ca.paa", "\mavik\interface\hud\rth_ca.paa"] select _airborne);

// units are set apart for each value, as in the earlier Improved HUD
private _speeds = [[1, "STR_Mavic_HUD_Speed"], [3.6, "STR_Mavic_HUD_Speed_KMH"], [2.237, "STR_Mavic_HUD_Speed_MPH"], [1.944, "STR_Mavic_HUD_Speed_KPH"], [3.281, "STR_Mavic_HUD_Speed_FPS"]];
(_speeds select ((missionNamespace getVariable ["mavic_setting_hudVSpeedUnit", 0]) max 0 min 4)) params ["_moveK", "_moveUnit"];
(_speeds select ((missionNamespace getVariable ["mavic_setting_hudHSpeedUnit", 0]) max 0 min 4)) params ["_climbK", "_climbUnit"];
([[1, "STR_Mavic_HUD_Meters"], [3.281, "STR_Mavic_HUD_Feet"]] select ((missionNamespace getVariable ["mavic_setting_hudHeightUnit", 0]) max 0 min 1)) params ["_heightK", "_heightUnit"];
([[1, "STR_Mavic_HUD_Meters", 0], [3.281, "STR_Mavic_HUD_Feet", 0], [1.094, "STR_Mavic_HUD_Yard", 0], [1 / 1609.34, "STR_Mavic_HUD_Mile", 2]] select ((missionNamespace getVariable ["mavic_setting_hudDistanceUnit", 0]) max 0 min 3)) params ["_distanceK", "_distanceUnit", "_distanceDigits"];

private _posASL = getPosASL _uav;
private _posATL = getPosATL _uav;
private _playerPosASL = getPosASL _player;
private _velocity = velocity _uav;
private _heightReference = (missionNamespace getVariable ["mavic_setting_hudHeightReference", 0]) max 0 min 2;
private _heightBase = switch (_heightReference) do {
    case 1: {_playerPosASL # 2};
    case 2: {0};
    default {_home # 2};
};
private _heightRaw = if (_heightReference == 2) then {_posATL # 2} else {(_posASL # 2) - _heightBase};
private _height = _heightRaw * _heightK;
private _distanceReference = (missionNamespace getVariable ["mavic_setting_hudDistanceReference", 0]) max 0 min 1;
private _distancePosition = [_home, _playerPosASL] select (_distanceReference == 1);
private _climb = if (missionNamespace getVariable ["mavic_setting_hudHeading", false]) then {
    format ["%1 %2", localize "STR_Mavic_HUD_Heading", [round getDir _uav mod 360, 3] call CBA_fnc_formatNumber]
} else {
    format ["%1%2", ((_velocity # 2) * _climbK) toFixed 1, localize _climbUnit]
};
(_display displayCtrl IDC_HUD_TELE_VS) ctrlSetStructuredText (_climb call _text);
(_display displayCtrl IDC_HUD_TELE_HS) ctrlSetStructuredText (format ["%1%2", (vectorMagnitude [_velocity # 0, _velocity # 1, 0] * _moveK) toFixed 1, localize _moveUnit] call _text);
(_display displayCtrl IDC_HUD_TELE_H) ctrlSetStructuredText (format ["H %1 %2", _height toFixed ([0, 1] select (abs _height < 100)), localize _heightUnit] call _text);
(_display displayCtrl IDC_HUD_TELE_D) ctrlSetStructuredText (format ["D %1 %2", ((_posASL distance2D _distancePosition) * _distanceK) toFixed _distanceDigits, localize _distanceUnit] call _text);

private _maxFov = getNumber (configFile >> "CfgVehicles" >> (typeOf _uav) >> "PilotCamera" >> "OpticsIn" >> "Wide" >> "maxFov");
private _zoom = ((_maxFov / (getObjectFov _uav max 0.001)) max 1) min 28;
private _stop = [3, 7] findIf {_zoom < _x};
if (_stop < 0) then {_stop = 2};
private _stops = [[IDC_HUD_ZOOM_1, IDC_HUD_ZOOM_DOT_1, "1x", 50.14], [IDC_HUD_ZOOM_3, IDC_HUD_ZOOM_DOT_3, "3x", 40.58], [IDC_HUD_ZOOM_7, IDC_HUD_ZOOM_DOT_7, "7x", 31.02]];
(_display displayCtrl ((_stops # _stop) # 0)) ctrlSetStructuredText (format ["<t size='0.95'>%1x</t>", _zoom toFixed 1] call _text);
if (_stop != (_display getVariable ["DB_mavic_zoomStop", -1])) then {
    _display setVariable ["DB_mavic_zoomStop", _stop];
    {
        _x params ["_textIdc", "_dotIdc", "_label", "_centre"];
        if (_forEachIndex != _stop) then {(_display displayCtrl _textIdc) ctrlSetStructuredText (_label call _text)};
        private _size = [5.85, 7.29] select (_forEachIndex == _stop);
        private _dot = _display displayCtrl _dotIdc;
        _dot ctrlSetPosition [HUD_R(HUD_COL_ZOOM + _size / 2), HUD_M(_centre - _size / 2), HUD_W(_size), HUD_U(_size)];
        _dot ctrlSetTextColor [1, 1, 1, [0.45, 0.6] select (_forEachIndex == _stop)];
        _dot ctrlCommit 0;
    } forEach _stops;
};

private _light = (sunOrMoon * (1 - 0.5 * overcast)) max 0 min 1;
private _step = round ((1 - _light) * 6);
private _storage = floor (5400 - time mod 5400);
{
    (_display displayCtrl (_x # 0)) ctrlSetStructuredText ((_x # 1) call _text);
} forEach [
    [IDC_HUD_STORAGE, format ["%1:%2", [floor (_storage / 60), 2] call CBA_fnc_formatNumber, [_storage mod 60, 2] call CBA_fnc_formatNumber]],
    [IDC_HUD_RES, "4K 30"],
    [IDC_HUD_EV, ["0.0", "+0.7"] select (_step > 4)]
];

// Reticle: 0=None, 1=Cross, 2=Cross with Point, 3=Diagonal Cross, 4=Point.
private _reticle = missionNamespace getVariable ["mavic_setting_hudCrosshair", 1];
if !(_reticle in [0, 1, 2, 3, 4]) then {_reticle = 1;};
private _reticleTextures = [
    "",
    "\mavik\interface\hud\reticle_cross_pointless_ca.paa",
    "\mavik\interface\hud\reticle_cross_ca.paa",
    "\mavik\interface\hud\reticle_cross_diag_ca.paa",
    "\mavik\interface\hud\reticle_point_ca.paa"
];
private _reticleCtrl = _display displayCtrl IDC_HUD_RETICLE;
_reticleCtrl ctrlShow (_reticle != 0);
_reticleCtrl ctrlSetText (_reticleTextures # _reticle);
(_display displayCtrl IDC_HUD_GRID) ctrlShow (missionNamespace getVariable ["mavic_setting_showHudGrid", true]);

DB_PP_dynamic ppEffectEnable (_zoom > 7);
DB_PP_dynamic ppEffectAdjust [(_zoom - 7) / 21 * 0.35];
DB_PP_dynamic ppEffectCommit 0;
