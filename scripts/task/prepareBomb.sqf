// Quest: move bomb and lure close to each other.
[{"findLure" call BIS_fnc_taskCompleted}, 1] call LCX_fnc_awaitTrue;
[{"findBomb" call BIS_fnc_taskCompleted}, 1] call LCX_fnc_awaitTrue;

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
