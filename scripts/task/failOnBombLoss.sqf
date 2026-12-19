[{isNull bomb}, 5] call LCX_fnc_awaitTrue;

if (isNull lure) exitWith {};

[playerGroup] call LCX_fnc_setStateForGroupTasks;

["bombLost", true, true] remoteExec ["BIS_fnc_endMission", 0, true];
