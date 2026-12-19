// Quest: detonate bomb.
[
    playerGroup,
    "detonateBomb",
    [
        "",
        "Detonate the Doomsday Truck"
    ],
    getPos bomb,
    "ASSIGNED",
    100,
    true,
    "destroy"
] call BIS_fnc_taskCreate;
[{!alive bomb}, 1] call LCX_fnc_awaitTrue;
["detonateBomb", "SUCCEEDED", true] call BIS_fnc_taskSetState;

execVM "scripts\task\exfiltrate.sqf";
