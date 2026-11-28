/*
    mavic_fnc_flightControl
    Flies the connected drone from the keyboard with DJI-style speeds, braking and landing.
    Author: DarkBall
*/

// EachFrame also runs while the game is paused or time is stopped (Splendid Camera)
// key-up is lost under pause, map, dialog or chat, so held keys are dropped
if (isGamePaused || {accTime == 0}) exitWith {DB_mavic_keysDown = []};
if (dialog || {visibleMap} || {!isNull findDisplay 49} || {!isNull findDisplay 24} || {!isGameFocused && {missionNamespace getVariable ["DB_mavic_focused", true]}}) then {DB_mavic_keysDown = []};
DB_mavic_focused = isGameFocused;
private _wasFlying = DB_mavic_flying;
DB_mavic_flying = false;
private _player = missionNamespace getVariable ["bis_fnc_moduleRemoteControl_unit", player];
private _uav = [_player] call mavic_fnc_getControlledMavic;
private _last = missionNamespace getVariable ["DB_mavic_lastUav", objNull];
if (_last isNotEqualTo _uav) then {
    if (!isNull _last) then {_last setVariable ["DB_mavic_flight", nil]};
    DB_mavic_lastUav = _uav;
};
if (isNull _uav) exitWith {};

// at the sticks through the terminal, or the drone's own pilot under Zeus remote control
private _driving = driver _uav == _player || {(UAVControl _uav) params ["_controller", "_role"]; _controller == _player && {_role == "DRIVER"}};
if (!_driving || {!local _uav} || {!canMove _uav} || {fuel _uav == 0}) exitWith {
    _uav setVariable ["DB_mavic_flight", nil];
};
DB_mavic_flying = true;
if (!_wasFlying) then {DB_mavic_keysDown = []};

if (diag_tickTime > (missionNamespace getVariable ["DB_mavic_bindsAt", 0])) then {
    DB_mavic_bindsAt = diag_tickTime + 3;
    DB_mavic_binds = [
        ["HeliCyclicForward", "HeliForward"], ["HeliCyclicBack", "HeliBack"], ["HeliCyclicRight"], ["HeliCyclicLeft"],
        ["HeliRudderRight"], ["HeliRudderLeft"],
        ["HeliCollectiveRaise", "HeliUp", "HeliCollectiveRaiseCont"], ["HeliCollectiveLower", "HeliDown", "HeliCollectiveLowerCont"]
    ] apply {
        private _keys = [];
        private _analog = [];
        {
            private _codes = actionKeys _x;
            _keys append (_codes select {_x < 0x10000});
            if (_codes findIf {_x >= 0x100000 && {_x < 0x110000}} < 0) then {_analog pushBack _x};
        } forEach _x;
        [_keys, _analog]
    };
    DB_mavic_flightKeys = [];
    {DB_mavic_flightKeys append (_x # 0)} forEach DB_mavic_binds;
};
(DB_mavic_binds apply {
    _x params ["_keys", "_analog"];
    private _value = [0, 1] select (_keys findIf {_x in DB_mavic_keysDown} >= 0);
    {_value = _value max (inputAction _x min 1)} forEach _analog;
    _value
}) params ["_fore", "_aft", "_starboard", "_port", "_clockwise", "_counter", "_raise", "_lower"];
private _forward = _fore - _aft;
private _sideways = _starboard - _port;
private _turn = _clockwise - _counter;
private _climb = _raise - _lower;
private _stick = vectorMagnitude [_forward, _sideways, 0];
if (_stick > 1) then {
    _forward = _forward / _stick;
    _sideways = _sideways / _stick;
};

private _height = (getPos _uav) # 2;
private _grounded = _height < 0.4 && {vectorMagnitude velocity _uav < 1};
if (!isEngineOn _uav) exitWith {
    _uav setVariable ["DB_mavic_flight", nil];
    if (_climb > 0) then {_uav engineOn true} else {
        if (_grounded) then {_uav setVelocity [0, 0, -1]};
    };
};
if (_grounded && {_climb <= 0}) exitWith {
    _uav setVariable ["DB_mavic_flight", nil];
    _uav setVelocity [0, 0, -0.5];
    if (_climb < 0) then {
        if (time - (_uav getVariable ["DB_mavic_landedAt", time]) > 1) then {_uav engineOn false};
        _uav setVariable ["DB_mavic_landedAt", _uav getVariable ["DB_mavic_landedAt", time]];
    } else {
        _uav setVariable ["DB_mavic_landedAt", nil];
    };
};
_uav setVariable ["DB_mavic_landedAt", nil];

if (time < (_uav getVariable ["DB_mavic_hitUntil", 0])) exitWith {
    _uav setVariable ["DB_mavic_flight", nil];
};

private _g = 9.81;
private _state = _uav getVariable "DB_mavic_flight";
if (isNil "_state") then {
    private _camera = getPilotCameraDirection _uav;
    private _world = _uav vectorModelToWorldVisual _camera;
    private _heading = getDirVisual _uav;
    private _pan = 0;
    if (abs (_world # 2) < 0.97) then {_pan = ((((_world # 0) atan2 (_world # 1)) - _heading + 540) mod 360) - 180};
    private _tilt = asin (((vectorDirVisual _uav) # 2) max -0.6 min 0.6);
    _state = [velocity _uav, [sin _heading, cos _heading, 0] vectorMultiply (-_g * tan _tilt), 0, _heading,
        asin ((_world # 2) max -1 min 1), _pan max -27 min 27, _camera, [], []];
};
_state params ["_velocity", "_thrust", "_yawRate", "_heading", "_gimbalPitch", "_gimbalPan", "_cameraSet", "_lastDir", "_lastUp"];

([[5, 1, 1, 25, 45], [15, 6, 6, 30, 90], [21, 8, 6, 35, 150]] select (missionNamespace getVariable ["DB_mavic_mode", 1]))
    params ["_speed", "_climbSpeed", "_descentSpeed", "_tiltMax", "_turnMax"];
private _response = 0.45;
private _dt = (diag_deltaTime * accTime) min 0.1;

private _turnWanted = _turn * _turnMax;
_yawRate = _yawRate + (_turnWanted - _yawRate) * (1 - exp (-_dt / ([0.25, 0.1] select (abs _turnWanted < abs _yawRate))));
_heading = _heading + _yawRate * _dt;
private _ahead = [sin _heading, cos _heading, 0];
private _right = [cos _heading, -(sin _heading), 0];

// the drag constant gives 21 m/s at 35 degrees, keep it
private _flat = [_velocity # 0, _velocity # 1, 0];
private _air = _flat vectorDiff [wind # 0, wind # 1, 0];
private _drag = _air vectorMultiply (0.0156 * vectorMagnitude _air);
private _target = (_ahead vectorMultiply (_forward * _speed)) vectorAdd (_right vectorMultiply (_sideways * _speed));
private _want = ((_target vectorDiff _flat) vectorMultiply (1 / _response)) vectorAdd _drag;
private _limit = _g * tan _tiltMax;
if (vectorMagnitude _want > _limit) then {_want = (vectorNormalized _want) vectorMultiply _limit};
private _step = (_want vectorDiff _thrust) vectorMultiply (1 - exp (-_dt / 0.2));
if (vectorMagnitude _step > 25 * _dt) then {_step = (vectorNormalized _step) vectorMultiply (25 * _dt)};
_thrust = _thrust vectorAdd _step;
_flat = _flat vectorAdd ((_thrust vectorDiff _drag) vectorMultiply _dt);

// the collision box is far wider than the airframe, so room shrinks over slopes
private _posASL = getPosASL _uav;
private _normal = surfaceNormal _posASL;
private _room = (_height min (_posASL # 2)) - 1.2 * (sqrt (1 - (((_normal # 2) ^ 2) min 1))) / ((_normal # 2) max 0.5);

// it sets down from a hover only, skimming the ground would wreck it
private _climbTarget = _climb * ([_descentSpeed, _climbSpeed] select (_climb > 0));
_climbTarget = _climbTarget max -((_room - 0.3) max 0.7);
private _moving = (vectorMagnitude _flat - 1) max 0 min 1;
if (_moving > 0) then {
    private _rise = ((getTerrainHeightASL (_posASL vectorAdd (_flat vectorMultiply 0.7))) max 0) - ((getTerrainHeightASL _posASL) max 0);
    _climbTarget = _climbTarget max (((0.6 * _moving - _room + (_rise max 0)) * 3) min _climbSpeed);
};
private _vertical = (_velocity # 2) + ((((_climbTarget - (_velocity # 2)) / 0.35) max -5 min 5) * _dt);
_velocity = [_flat # 0, _flat # 1, _vertical];

private _camera = getPilotCameraDirection _uav;
if (_camera vectorDistance _cameraSet > 0.0001) then {
    _gimbalPitch = _gimbalPitch + (asin ((_camera # 2) max -1 min 1)) - (asin ((_cameraSet # 2) max -1 min 1));
    if (abs (_camera # 2) < 0.97 && {abs (_cameraSet # 2) < 0.97}) then {
        _gimbalPan = _gimbalPan + ((((_camera # 0) atan2 (_camera # 1)) - ((_cameraSet # 0) atan2 (_cameraSet # 1)) + 540) mod 360) - 180;
    };
};
_gimbalPitch = _gimbalPitch max -90 min 35;
_gimbalPan = _gimbalPan max -27 min 27;

// the camera cannot look past straight down under the airframe, so the nose follows it
private _pitch = -atan ((_thrust vectorDotProduct _ahead) / _g);
private _pitchMax = asin (((_room - 0.35) / 1.25) max 0 min 1);
_pitch = _pitch max -_pitchMax min _pitchMax;
private _noseUp = _gimbalPitch + 85;
if (_pitch > _noseUp - 8) then {_pitch = _noseUp - 8 * exp ((_noseUp - 8 - _pitch) / 8)};
// a frame turns it only as far as the physics follow without swinging past
if (_lastDir isNotEqualTo []) then {
    private _was = asin ((_lastDir # 2) max -1 min 1);
    private _most = 2 min (120 * _dt);
    _pitch = _pitch max (_was - _most) min (_was + _most);
};
private _dir = [(sin _heading) * cos _pitch, (cos _heading) * cos _pitch, sin _pitch];
private _up = [-(sin _heading) * sin _pitch, -(cos _heading) * sin _pitch, cos _pitch];
if (_lastDir isEqualTo []) then {
    _lastDir = _dir;
    _lastUp = _up;
};

private _hits = (lineIntersectsSurfaces [_posASL, _posASL vectorAdd (_velocity vectorMultiply _dt) vectorAdd ((vectorNormalized _velocity) vectorMultiply 0.4), _uav, objNull, true, 3, "GEOM", "NONE"])
    select {((_x # 1) vectorDotProduct _velocity) < 0 && {attachedTo (_x # 2) != _uav}};
if (_hits isNotEqualTo []) exitWith {
    _uav setVariable ["DB_mavic_flight", nil];
    if (_climb < 0 && {_velocity # 2 < 0} && {vectorMagnitude _velocity < 2.5}) then {
        _uav setVelocity [0, 0, -0.5];
    } else {
        _uav setVariable ["DB_mavic_hitUntil", time + 1];
    };
};

// pushed rather than set: setting outright leaves attached grenades a frame behind
private _push = _velocity vectorDiff velocity _uav;
private _most = 0.2 + 30 * _dt;
if (vectorMagnitude _push > _most) then {
    _push = (vectorNormalized _push) vectorMultiply _most;
    _velocity = velocity _uav;
};
private _mass = getMass _uav;
_uav addForce [_push vectorMultiply _mass, getCenterOfMass _uav];
// Arma's angular velocity turns the other way round
private _turnBetween = {
    params ["_d0", "_u0", "_d1", "_u1"];
    ((_d0 vectorCrossProduct _d1) vectorAdd (_u0 vectorCrossProduct _u1)
        vectorAdd ((_d0 vectorCrossProduct _u0) vectorCrossProduct (_d1 vectorCrossProduct _u1))) vectorMultiply 0.5
};
private _spin = ([vectorDir _uav, vectorUp _uav, _dir, _up] call _turnBetween) vectorMultiply (1 / (0.1 max (3 * _dt)));
if (vectorMagnitude _spin > 2.5) then {_spin = (vectorNormalized _spin) vectorMultiply 2.5};
_spin = _spin vectorAdd (([_lastDir, _lastUp, _dir, _up] call _turnBetween) vectorMultiply (1 / (_dt max 0.001)));
if (vectorMagnitude _spin > 6) then {_spin = (vectorNormalized _spin) vectorMultiply 6};
// addTorque shows in angularVelocity two frames later, keep the gain
_uav addTorque ((_spin vectorAdd angularVelocity _uav) vectorMultiply (-0.366 * _mass));

// stay inside what the camera can turn, what Arma cuts off would read as mouse input
private _yaw = _heading + _gimbalPan;
private _model = _uav vectorWorldToModelVisual [(sin _yaw) * cos _gimbalPitch, (cos _yaw) * cos _gimbalPitch, sin _gimbalPitch];
private _elevation = (asin ((_model # 2) max -1 min 1)) max -88.5 min 69.5;
private _bearing = ((_model # 0) atan2 (_model # 1)) max -26.8 min 26.8;
_uav setPilotCameraDirection [(sin _bearing) * cos _elevation, (cos _bearing) * cos _elevation, sin _elevation];

_uav setVariable ["DB_mavic_flight", [_velocity, _thrust, _yawRate, _heading, _gimbalPitch, _gimbalPan, getPilotCameraDirection _uav, _dir, _up]];
