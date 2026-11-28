/*
 * fn_onExit.sqf
 * Removes the HUD and its effects after leaving the Mavic camera.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call mavic_fnc_onExit;
 *
 * Public: No
 */
("mavic_rscLayer_interface" call BIS_fnc_rscLayer) cutText ["", "PLAIN"];
private _prevHUD = missionNamespace getVariable ["mavic_var_prevHud", shownHUD];
showHUD _prevHUD;
(uiNamespace getVariable ["DB_gradient_control", controlNull]) ctrlShow false;
{
	_x ppEffectEnable false;
	_x ppEffectCommit 0;
} forEach [DB_PP_dynamic, DB_SIGNAL_PP_dynamic];
