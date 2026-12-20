if !(["prepareBomb", 1] call LCX_fnc_awaitSucceeded) exitWith {};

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

if ([{!alive bomb}, 1, "detonateBomb"] call LCX_fnc_awaitTrue < 1) exitWith {};
["detonateBomb", "SUCCEEDED", true] call BIS_fnc_taskSetState;
