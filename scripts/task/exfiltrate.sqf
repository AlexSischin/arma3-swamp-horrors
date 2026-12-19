// Quest: exfiltrate.
[
    playerGroup,
    "exfiltrate",
    [
        "",
        "Exfiltrate"
    ],
    getMarkerPos "exfiltration_zone",
    "ASSIGNED",
    100,
    true,
    "exit"
] call BIS_fnc_taskCreate;

[{_this inArea "exfiltration_zone"}, 3] call LCX_fnc_awaitTrueForAllSubjects;
["exfiltrate", "SUCCEEDED", true] call BIS_fnc_taskSetState;
["success", true, true] remoteExec ["BIS_fnc_endMission", 0, true];
