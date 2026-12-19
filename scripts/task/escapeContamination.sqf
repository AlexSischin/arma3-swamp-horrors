[{!alive lure}, 5] call LCX_fnc_awaitTrue;

if (isNull lure) exitWith {};

[playerGroup] call LCX_fnc_setStateForGroupTasks;

// Quest: escape contamination.
[
    playerGroup,
    "escapeContamination",
    [
        "",
        "Evacuate"
    ],
    getMarkerPos "exfiltration_zone",
    "ASSIGNED",
    100,
    true,
    "exit"
] call BIS_fnc_taskCreate;

if ([{_this inArea "exfiltration_zone"}, 5, "escapeContamination"] call LCX_fnc_awaitTrueForAllSubjects < 1) exitWith {};
["escapeContamination", "SUCCEEDED", true] call BIS_fnc_taskSetState;
["chemicalsReleased", true, true] remoteExec ["BIS_fnc_endMission", 0, true];
