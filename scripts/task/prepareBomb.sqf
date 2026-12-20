if !(["lab2", 1] call LCX_fnc_awaitSucceeded) exitWith {};
if !(["findLure", 1] call LCX_fnc_awaitSucceeded) exitWith {};
if !(["findBomb", 1] call LCX_fnc_awaitSucceeded) exitWith {};

// Quest: move bomb and lure close to each other.
[
    playerGroup,
    "prepareBomb",
    [
        "",
        "Bring together Doomsday Truck and Chemical Device"
    ],
    objNull,
    "ASSIGNED",
    100,
    true,
    "scout"
] call BIS_fnc_taskCreate;

if ([{bomb distance lure < 20}, 1, "prepareBomb"] call LCX_fnc_awaitTrue < 1) exitWith {};
["prepareBomb", "SUCCEEDED", true] call BIS_fnc_taskSetState;

execVM "scripts\task\detonateBomb.sqf";
