/*
 * fn_handleConnect.sqf
 * Sets up key handling, flight control and the HUD, and watches the link to the controlled Mavic:
 * connection range, signal loss and the HUD in the camera view.
 * Supports UAV terminal link and Zeus remote control (no terminal required).
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call mavic_fnc_handleConnect;
 *
 * Public: No
 */

if (!hasInterface) exitWith {};

/*
 * Recover the local player from a Mavic that was destroyed while connected.
 * UAV terminal links and Zeus Remote Control are separate systems, so both
 * are explicitly released when a destroyed/deleted Mavic is detected.
 */
[] spawn {
	private _wasControllingMavic = false;
	private _trackedMavic = objNull;
    private _hiddenActionUnit = objNull;

	while {hasInterface} do {
		private _currentMavic = objNull;

		// Standard UAV Terminal connection.
		private _linkedUAV = getConnectedUAV player;
		if (!isNull _linkedUAV && {_linkedUAV isKindOf "Mavic_drone_base_F"}) then {
			_currentMavic = _linkedUAV;
		};

		// Camera-based Mavic control, including Zeus Remote Control.
		if (isNull _currentMavic) then {
			private _cameraObject = cameraOn;
			if (!isNull _cameraObject && {_cameraObject isKindOf "Mavic_drone_base_F"}) then {
				_currentMavic = _cameraObject;
			};
		};

		// Zeus Remote Control may target the UAV itself or a unit inside it.
		if (isNull _currentMavic) then {
			private _remoteTarget = remoteControlled player;
			if (!isNull _remoteTarget) then {
				private _remoteVehicle = vehicle _remoteTarget;
				if (_remoteTarget isKindOf "Mavic_drone_base_F") then {
					_currentMavic = _remoteTarget;
				} else {
					if (_remoteVehicle isKindOf "Mavic_drone_base_F") then {
						_currentMavic = _remoteVehicle;
					};
				};
			};
		};

		// Also account for the unit tracked by BIS' Zeus Remote Control module.
		if (isNull _currentMavic) then {
			private _zeusTarget = missionNamespace getVariable ["bis_fnc_moduleRemoteControl_unit", objNull];
			if (!isNull _zeusTarget) then {
				private _zeusVehicle = vehicle _zeusTarget;
				if (_zeusTarget isKindOf "Mavic_drone_base_F") then {
					_currentMavic = _zeusTarget;
				} else {
					if (_zeusVehicle isKindOf "Mavic_drone_base_F") then {
						_currentMavic = _zeusVehicle;
					};
				};
			};
		};

		if (!isNull _currentMavic) then {
			_wasControllingMavic = true;
			_trackedMavic = _currentMavic;
            if (!isNull _hiddenActionUnit && {_hiddenActionUnit isNotEqualTo player}) then {
                hideActions [false, [68, 69]];
                _hiddenActionUnit = objNull;
            };
            if (isNull _hiddenActionUnit) then {
                _hiddenActionUnit = player;
                hideActions [true, [68, 69]];
            };
        } else {
            if (!isNull _hiddenActionUnit) then {
                hideActions [false, [68, 69]];
                _hiddenActionUnit = objNull;
            };
		};

		// The object can either remain as a dead wreck or be deleted/replaced.
		private _mavicWasDestroyed =
			_wasControllingMavic
			&& {isNull _currentMavic}
			&& {isNull _trackedMavic || {!alive _trackedMavic}};

		if (
			_wasControllingMavic
			&& {!isNull _currentMavic}
			&& {!alive _currentMavic}
		) then {
			_mavicWasDestroyed = true;
		};

		if (_mavicWasDestroyed) then {
			// Do not disturb a different UAV/unit the player may already be controlling.
			private _connectedAtCleanup = getConnectedUAV player;
			if (isNull _connectedAtCleanup || {_connectedAtCleanup isKindOf "Mavic_drone_base_F"}) then {
				player connectTerminalToUAV objNull;
			};

			private _remoteAtCleanup = remoteControlled player;
			private _remoteVehicleAtCleanup = if (isNull _remoteAtCleanup) then {objNull} else {vehicle _remoteAtCleanup};
			private _remoteIsMavic =
				(!isNull _remoteAtCleanup && {_remoteAtCleanup isKindOf "Mavic_drone_base_F"})
				|| {!isNull _remoteVehicleAtCleanup && {_remoteVehicleAtCleanup isKindOf "Mavic_drone_base_F"}};

			if (isRemoteControlling player && {isNull _remoteAtCleanup || {_remoteIsMavic}}) then {
				player remoteControl objNull;
			};

			private _cameraAtCleanup = cameraOn;
			if (
				(isNull _cameraAtCleanup || {_cameraAtCleanup isKindOf "Mavic_drone_base_F"})
				&& {isNull _remoteAtCleanup || {_remoteIsMavic}}
			) then {
				player switchCamera "INTERNAL";
			};
			call Mavic_fnc_onExit;

			_wasControllingMavic = false;
			_trackedMavic = objNull;
		} else {
			// A live tracked UAV with no current control means the player exited normally.
			if (_wasControllingMavic && {isNull _currentMavic} && {!isNull _trackedMavic} && {alive _trackedMavic}) then {
				_wasControllingMavic = false;
				_trackedMavic = objNull;
			};
		};

		sleep 0.1;
	};
    if (!isNull _hiddenActionUnit) then {hideActions [false, [68, 69]];};
};

// hideActions is reset when a save is loaded; reapply it if a Mavic is still being controlled.
addMissionEventHandler ["Loaded", {
    [] spawn {
        uiSleep 0.1;
        if (!isNull ([player] call Mavic_fnc_getControlledMavic)) then {
            hideActions [true, [68, 69]];
        };
    };
}];

// the sticks' keys go to the flight control only, the helicopter model would shake the drone
DB_mavic_keysDown = [];
DB_mavic_flying = false;
DB_mavic_flightKeys = [];
// through CBA, which restores the handlers after a saved game is loaded
[] spawn {
	waitUntil {!isNull (uiNamespace getVariable ["CBA_missionDisplay", displayNull])};
	["KeyDown", {
		DB_mavic_keysDown pushBackUnique (_this # 1);
		DB_mavic_flying && {(_this # 1) in DB_mavic_flightKeys}
	}] call CBA_fnc_addDisplayHandler;
	["KeyUp", {DB_mavic_keysDown = DB_mavic_keysDown - [_this # 1]; false}] call CBA_fnc_addDisplayHandler;
};
addMissionEventHandler ["EachFrame", { call mavic_fnc_flightControl }];

// priorities no other mod uses, a taken one makes ppEffectCreate return another effect or -1
private _createEffects = {
	{
		private _oldHandle = missionNamespace getVariable [_x, -1];
		if (_oldHandle >= 0) then { ppEffectDestroy _oldHandle; };
	} forEach ["DB_PP_dynamic", "DB_SIGNAL_PP_dynamic"];
	private _create = {
		params ["_name", "_priority"];
		private _handle = -1;
		while {_handle < 0 && {_priority < 10000}} do {
			_handle = ppEffectCreate [_name, _priority];
			if (_handle < 0) then { _priority = _priority + 1; };
		};
		_handle
	};
	DB_PP_dynamic = ["DynamicBlur", 713] call _create;
	DB_SIGNAL_PP_dynamic = ["DynamicBlur", 714] call _create;
};
call _createEffects;
addMissionEventHandler ["Loaded", _createEffects];

[] spawn {
	while {true} do {
		private _player = missionNamespace getVariable ["bis_fnc_moduleRemoteControl_unit", player];
		if (mavic_setting_enableConnectionDistance) then {
			private _uavs = allUnitsUAV select {typeOf _x isKindOf "Mavic_drone_base_F"};
			private _uavsNear = _player nearEntities ["Mavic_drone_base_F", mavic_setting_maxConnectionDistance];
			{
				_player disableUAVConnectability [_x, true];
			} forEach (_uavs - _uavsNear);
			{
				private _signal = [_player, _x] call Mavic_fnc_getSignal;
				if (_signal < 0.05) then {
					_player disableUAVConnectability [_x, true];
					_x enableUAVWaypoints false;
				};
				if (_signal > 0.1) then {
					_player enableUAVConnectability [_x, true];
					_x enableUAVWaypoints true;
				};
			} forEach _uavsNear;
		};
		private _uav = [_player] call mavic_fnc_getControlledMavic;
		private _isZeusRC = !isNull (missionNamespace getVariable ["bis_fnc_moduleRemoteControl_unit", objNull]);
		// Mavic HUD in the camera view for terminal link OR Zeus remote control, hidden while the map is open
		if (
			!isNull _uav
			&& {cameraOn isEqualTo _uav || {_isZeusRC && {cameraOn isKindOf "Mavic_drone_base_F"}}}
			&& {cameraView == "GUNNER"}
			&& {!visibleMap}
		) then {
			private _ehId = -1;
			if !(mavic_setting_vanillaInterface) then {
				if (mavic_setting_showInterface) then {
					("mavic_rscLayer_interface" call BIS_fnc_rscLayer) cutRsc ["Mavic_Interface", "PLAIN"];
					_ehId = addMissionEventHandler ["Draw3D", { call Mavic_fnc_drawHud }];
				};
				missionNamespace setVariable ["mavic_var_prevHud", shownHUD];
				showHUD [true, false];
			};
			waitUntil {
				private _current = [_player] call mavic_fnc_getControlledMavic;
				(_current isNotEqualTo _uav)
				|| {isNull _current}
				|| {!(cameraOn isKindOf "Mavic_drone_base_F")}
				|| {cameraView != "GUNNER"}
				|| {!alive _uav}
				|| {visibleMap}
			};
			if (_ehId >= 0) then {removeMissionEventHandler ["Draw3D", _ehId]};
			call Mavic_fnc_onExit;
		};
		sleep 0.1;
	};
};

[] spawn {
	private _signalDropTime = -1;
	private _clear = {
		private _signalEffect = missionNamespace getVariable ["DB_SIGNAL_PP_dynamic", -1];
		if (_signalEffect >= 0) then {
			_signalEffect ppEffectEnable false;
			_signalEffect ppEffectCommit 0;
		};
		private _gradient = uiNamespace getVariable ["DB_gradient_control", controlNull];
		if (!isNull _gradient) then { _gradient ctrlShow false; };
	};
	while {true} do {
		private _player = missionNamespace getVariable ["bis_fnc_moduleRemoteControl_unit", player];
		private _uav = getConnectedUAV _player;
		private _isZeusRC = !isNull (missionNamespace getVariable ["bis_fnc_moduleRemoteControl_unit", objNull]);
		// Zeus remote control: skip terminal signal/disconnect logic
		if (_isZeusRC || {!mavic_setting_enableConnectionDistance} || {!(typeOf _uav isKindOf "Mavic_drone_base_F")}) then {
			if (_signalDropTime != -1) then {call _clear};
			_signalDropTime = -1;
		} else {
			private _uavSignal = [_player, _uav] call Mavic_fnc_getSignal;
			if (_uavSignal < 0.05) then {
				if (_signalDropTime == -1) then {
					_signalDropTime = time;
				} else {
					DB_SIGNAL_PP_dynamic ppEffectEnable ((cameraOn isEqualTo _uav) && {cameraView == "GUNNER"});
					DB_SIGNAL_PP_dynamic ppEffectAdjust [0.8];
					DB_SIGNAL_PP_dynamic ppEffectCommit 0;
					private _currentTime = time - _signalDropTime;
					if (_currentTime > 5 && {_currentTime <= 10}) then {
						(uiNamespace getVariable ["DB_gradient_control", controlNull]) ctrlShow true;
					};
					// lost for good: the drone comes back towards the pilot on its own
					if (_currentTime > 15) then {
						_player connectTerminalToUAV objNull;
						private _uavGroup = group _uav;
						{ deleteWaypoint _x } forEachReversed waypoints _uavGroup;
						_uav move getPosATL _player;
						_uav flyInHeight 100;
						_player disableUAVConnectability [_uav, true];
						_signalDropTime = -1;
						call _clear;
					};
				};
			} else {
				if (_signalDropTime != -1) then {call _clear};
				_signalDropTime = -1;
			};
		};
		sleep 0.1;
	};
};
