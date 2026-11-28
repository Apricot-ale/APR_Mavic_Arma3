if (!hasInterface) exitWith {true};

// a class handler survives respawn and Zeus remote control, with or without ACE
["CAManBase", "Put", { _this call Mavic_fnc_createMavicOnItemCheck }] call CBA_fnc_addClassEventHandler;

[missionNamespace, "mavic_EH_showMessage", {
	if (mavic_setting_lightUIdisable) exitWith {
		playSoundUI ["mavic_sound_beep"];
	};

	private _group = uiNameSpace getVariable ["DB_DetachGrenade_group", controlNull];
	if !(ctrlShown _group) exitWith {};

	private _controls = (allControls _group) + [_group];
	{
		_x ctrlSetFade 0;
		_x ctrlCommit 0.5;
	} forEach _controls;

	playSoundUI ["mavic_sound_beep"];

	[{
		_this params ["_controls"];
		{
			_x ctrlSetFade 1;
			_x ctrlCommit 0.0;
		} forEach _controls;
	}, [_controls], 1.5] call CBA_fnc_waitAndExecute;

}] call BIS_fnc_addScriptedEventHandler;

true
