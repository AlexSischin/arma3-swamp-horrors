[{isNull bomb}, 5] call LCX_fnc_awaitTrue;

if (isNull lure) exitWith {};

[playerGroup] call LCX_fnc_setStateForGroupTasks;

// Quest: retreat after momb was lost.
[
    playerGroup,
    "retreatAfterBombLoss",
    [
        "",
        "Retreat"
    ],
    getMarkerPos "exfiltration_zone",
    "ASSIGNED",
    100,
    true,
    "exit"
] call BIS_fnc_taskCreate;

if ([{_this inArea "exfiltration_zone"}, 5, "retreatAfterBombLoss"] call LCX_fnc_awaitTrueForAllSubjects < 1) exitWith {};
["retreatAfterBombLoss", "SUCCEEDED", true] call BIS_fnc_taskSetState;
["bombLost", true, true] remoteExec ["BIS_fnc_endMission", 0, true];
