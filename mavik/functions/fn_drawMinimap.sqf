/*
    mavic_fnc_drawMinimap
    Draws the HUD map around the drone with its camera footprint, home point and pilot.
    Author: DarkBall
*/

#include "\mavik\includes\hud_defines.hpp"

params ["_map"];

private _uav = cameraOn;
private _player = missionNamespace getVariable ["bis_fnc_moduleRemoteControl_unit", player];
private _pos = getPosASLVisual _uav;

ctrlPosition _map params ["_x", "_y", "_w", "_h"];
private _span = (_map ctrlMapScreenToWorld [_x, _y + _h / 2]) distance2D (_map ctrlMapScreenToWorld [_x + _w, _y + _h / 2]);
private _scale = ctrlMapScale _map;
if (_span > 0) then {_scale = _scale * 600 / _span};
_map ctrlMapAnimAdd [0, _scale, _pos];
ctrlMapAnimCommit _map;

// The map counts icon size in 1/640 of the interface width.
private _u = 6.4 * (getResolution # 1) / (getResolution # 2);
private _cameraDir = _uav vectorModelToWorldVisual (getPilotCameraDirection _uav);
private _yaw = (_cameraDir # 0) atan2 (_cameraDir # 1);
private _half = (deg (getObjectFov _uav) * 0.6) min 60;
_map drawTriangle [[_pos, _pos getPos [180, _yaw - _half], _pos getPos [180, _yaw + _half]], [1, 1, 1, 0.14], "#(rgb,1,1,1)color(1,1,1,1)"];

// drawLine has a fixed visual width. Build a close-packed set of parallel lines
// so the configured width becomes a continuous-looking route rather than 3 stripes.
private _drawWideLine = {
    params ["_from", "_to", "_color", ["_width", 1.5]];
    private _dx = (_to # 0) - (_from # 0);
    private _dy = (_to # 1) - (_from # 1);
    if (abs _dx + abs _dy < 0.01) exitWith {};
    private _perpendicular = (_dx atan2 _dy) + 90;
    private _totalWidth = (_width max 0.1) * 2;
    private _lineCount = (ceil (_totalWidth / 0.15)) max 3 min 41;
    if (_lineCount mod 2 == 0) then {_lineCount = _lineCount + 1;};
    private _spacing = _totalWidth / (_lineCount - 1);
    private _makeOffset = {
        params ["_position", "_distance", "_direction"];
        [(_position # 0) + (_distance * sin _direction), (_position # 1) + (_distance * cos _direction), _position param [2, 0]]
    };
    for "_i" from 0 to (_lineCount - 1) do {
        private _offset = (_i - ((_lineCount - 1) / 2)) * _spacing;
        _map drawLine [
            [_from, _offset, _perpendicular] call _makeOffset,
            [_to, _offset, _perpendicular] call _makeOffset,
            _color
        ];
    };
};

private _lineWidth = missionNamespace getVariable ["mavic_setting_waypointLineWidth", 1.5];
private _showLines = missionNamespace getVariable ["mavic_setting_showWaypointLines", true];
private _showWaypoints = missionNamespace getVariable ["mavic_setting_showWaypoints", true];
private _showCustomWaypoint = missionNamespace getVariable ["mavic_setting_showCustomWaypoint", true];
private _routeBlue = [0.10, 0.42, 1.00, 0.92];
private _temporaryPink = [0.94, 0.0, 0.34, 1];
private _homeYellow = [1, 0.78, 0.08, 0.95];

private _home = _uav getVariable ["DB_mavic_home", []];
private _validWaypoints = [];
private _customWP = customWaypointPosition;
private _hasCustomWP = _customWP isEqualType [] && {count _customWP >= 2} && {(_customWP distance2D [0,0,0]) > 1};

// Collect remaining waypoints and renumber only the visible, uncompleted route.
private _uavGroup = group _uav;
if (!isNull _uavGroup) then {
    private _activeIndex = currentWaypoint _uavGroup;
    private _visibleNumber = 0;
    {
        private _wpPos = waypointPosition _x;
        private _wpIndex = _x # 1;
        if (_wpIndex >= _activeIndex && {_wpPos isNotEqualTo [0,0,0]} && {(_wpPos distance2D [0,0,0]) > 1}) then {
            _visibleNumber = _visibleNumber + 1;
            _validWaypoints pushBack [_wpIndex, _wpPos, (_visibleNumber min 20)];
        };
    } forEach (waypoints _uavGroup);
};

// Draw all route lines first. Icons are deliberately drawn afterward so they stay on top.
if (_showLines) then {
    if (_home isNotEqualTo []) then {[_home, _pos, _homeYellow, _lineWidth] call _drawWideLine;};
    // Normal waypoint lines follow the normal waypoint visibility setting.
    if (_showWaypoints) then {
        for "_i" from 0 to ((count _validWaypoints) - 2) do {
            private _from = (_validWaypoints # _i) # 1;
            private _to = (_validWaypoints # (_i + 1)) # 1;
            [_from, _to, _routeBlue, _lineWidth] call _drawWideLine;
        };
        if (_validWaypoints isNotEqualTo []) then {
            private _activeIndex = currentWaypoint _uavGroup;
            private _activeEntry = _validWaypoints select {(_x # 0) == _activeIndex};
            if (_activeEntry isNotEqualTo []) then {[_pos, (_activeEntry # 0) # 1, _routeBlue, _lineWidth] call _drawWideLine;};
        };
    };
    // The temporary waypoint line follows its own marker visibility setting.
    if (_hasCustomWP && {_showCustomWaypoint}) then {[_pos, _customWP, _temporaryPink, _lineWidth] call _drawWideLine;};
};

// Draw waypoint/home icons after the lines to keep the markers legible.
if (_home isNotEqualTo []) then {
    _map drawIcon ["\mavik\interface\hud\map_home_ca.paa", [1, 1, 1, 1], _home, 11.4 * _u, 11.4 * _u, 0];
};
if (_showWaypoints) then {
    {
        _x params ["_wpIndex", "_wpPos", "_visibleNumber"];
        private _icon = format ["\mavik\interface\hud\wp_blue_%1_ca.paa", if (_visibleNumber < 10) then {format ["0%1", _visibleNumber]} else {str _visibleNumber}];
        _map drawIcon [_icon, [1,1,1,1], _wpPos, 5.4 * _u, 5.4 * _u, 0];
    } forEach _validWaypoints;
};
if (_hasCustomWP && {_showCustomWaypoint}) then {
    _map drawIcon ["\mavik\interface\hud\wp_red_ca.paa", [1,1,1,1], _customWP, 5.4 * _u, 5.4 * _u, 0];
};

_map drawIcon ["\mavik\interface\hud\nav_pilot_ca.paa", [1, 1, 1, 1], getPosASLVisual _player, 5.6 * _u, 5.6 * _u, getDirVisual _player];
_map drawIcon ["\mavik\interface\hud\nav_drone_ca.paa", [1, 1, 1, 1], _pos, 5 * _u, 5 * _u, getDirVisual _uav];
