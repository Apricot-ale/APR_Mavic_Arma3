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
	private _create = {
		params ["_name", "_priority"];
		private _handle = -1;
		while {_handle = ppEffectCreate [_name, _priority]; _handle < 0} do {_priority = _priority + 1};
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
		DB_SIGNAL_PP_dynamic ppEffectEnable false;
		DB_SIGNAL_PP_dynamic ppEffectCommit 0;
		(uiNamespace getVariable ["DB_gradient_control", controlNull]) ctrlShow false;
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
