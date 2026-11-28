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

// the map counts icon size in 1/640 of the interface width
private _u = 6.4 * (getResolution # 1) / (getResolution # 2);

private _cameraDir = _uav vectorModelToWorldVisual (getPilotCameraDirection _uav);
private _yaw = (_cameraDir # 0) atan2 (_cameraDir # 1);
private _half = (deg (getObjectFov _uav) * 0.6) min 60;
_map drawTriangle [[_pos, _pos getPos [180, _yaw - _half], _pos getPos [180, _yaw + _half]], [1, 1, 1, 0.14], "#(rgb,1,1,1)color(1,1,1,1)"];

private _home = _uav getVariable ["DB_mavic_home", []];
if (_home isNotEqualTo []) then {
	_map drawLine [_home, _pos, [1, 1, 1, 0.55]];
	_map drawIcon ["\mavik\interface\hud\map_home_ca.paa", [1, 1, 1, 1], _home, 11.4 * _u, 11.4 * _u, 0];
};

_map drawIcon ["\mavik\interface\hud\nav_pilot_ca.paa", [1, 1, 1, 1], getPosASLVisual _player, 5.6 * _u, 5.6 * _u, getDirVisual _player];
_map drawIcon ["\mavik\interface\hud\nav_drone_ca.paa", [1, 1, 1, 1], _pos, 5 * _u, 5 * _u, getDirVisual _uav];
