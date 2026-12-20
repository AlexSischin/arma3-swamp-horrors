if !(["detonateBomb", 5] call LCX_fnc_awaitSucceeded) exitWith {};
if !(["destroyHeli", 5] call LCX_fnc_awaitSucceeded) exitWith {};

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

if ([{_this inArea "exfiltration_zone"}, 3, "exfiltrate"] call LCX_fnc_awaitTrueForAllSubjects < 1) exitWith {};
["exfiltrate", "SUCCEEDED", true] call BIS_fnc_taskSetState;
["success", true, true] remoteExec ["BIS_fnc_endMission", 0, true];
