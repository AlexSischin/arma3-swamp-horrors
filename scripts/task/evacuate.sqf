private _lureOutcome = [[{!alive lure}, {isNull lure}], 5] call LCX_fnc_awaitTrueForAny;
private _chemicalsDestroyed = _lureOutcome # 1;

if (_chemicalsDestroyed) exitWith {};

[playerGroup] call LCX_fnc_setStateForGroupTasks;

// Quest: evacuate.
[
    playerGroup,
    "evacuate",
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

[{_this inArea "exfiltration_zone"}, 5] call LCX_fnc_awaitTrueForAllSubjects;
["evacuate", "SUCCEEDED", true] call BIS_fnc_taskSetState;
["abort", true, true] remoteExec ["BIS_fnc_endMission", 0, true];
