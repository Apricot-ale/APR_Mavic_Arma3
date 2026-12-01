/* Remove the Mavic HUD and post-processing effects safely. */
("mavic_rscLayer_interface" call BIS_fnc_rscLayer) cutText ["", "PLAIN"];
private _prevHUD = missionNamespace getVariable ["mavic_var_prevHud", shownHUD];
showHUD _prevHUD;
private _gradient = uiNamespace getVariable ["DB_gradient_control", controlNull];
if (!isNull _gradient) then { _gradient ctrlShow false; };
{
	private _handle = missionNamespace getVariable [_x, -1];
	if (_handle >= 0) then {
		_handle ppEffectEnable false;
		_handle ppEffectCommit 0;
	};
} forEach ["DB_PP_dynamic", "DB_SIGNAL_PP_dynamic"];
