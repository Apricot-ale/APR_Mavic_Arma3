/*
 * Prevents model-based damage during takeoff and landing.
 * One background worker is maintained per UAV and exits when it is destroyed.
 */
params ["_uav"];
if (isNull _uav || {!alive _uav}) exitWith {};
if (_uav getVariable ["mavic_landingProtectionRunning", false]) exitWith {};
_uav setVariable ["mavic_landingProtectionRunning", true];
[_uav] spawn {
	params ["_uav"];
	waitUntil {
		sleep 0.1;
		isNull _uav || {!alive _uav} || {mavic_setting_landingProtection && {isDamageAllowed _uav}}
	};
	if (isNull _uav || {!alive _uav}) exitWith {
		if (!isNull _uav) then { _uav setVariable ["mavic_landingProtectionRunning", false]; };
	};

	private _lastStatus = [];
	private _protectionApplied = false;
	while {!isNull _uav && {alive _uav}} do {
		if (mavic_setting_landingProtection) then {
			private _engineOn = isEngineOn _uav;
			private _touchingGround = isTouchingGround _uav;
			private _lowAltitude = ((getPosATL _uav) # 2) <= 3;
			private _isSlowEnough = abs (speed _uav) <= 5;
			private _currentStatus = [_engineOn, _touchingGround, _lowAltitude, _isSlowEnough];
			if (_currentStatus isNotEqualTo _lastStatus) then {
				_lastStatus = _currentStatus;
				private _shouldProtect = _engineOn && (_touchingGround || {_lowAltitude && _isSlowEnough});
				_uav allowDamage (!_shouldProtect);
				_protectionApplied = _shouldProtect;
			};
		} else {
			if (_protectionApplied) then { _uav allowDamage true; };
			_protectionApplied = false;
			_lastStatus = [];
		};
		sleep 0.1;
	};
	if (!isNull _uav) then {
		if (_protectionApplied && {alive _uav}) then { _uav allowDamage true; };
		_uav setVariable ["mavic_landingProtectionRunning", false];
	};
};
