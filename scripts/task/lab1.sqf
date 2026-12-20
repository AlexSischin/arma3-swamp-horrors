// Quest: gather intel at lab 1.
[
    playerGroup,
    "lab1",
    [
        "",
        "Gather intel from the Russian secret lab"
    ],
    getMarkerPos "lab_1",
    "ASSIGNED",
    100,
    true,
    "search"
] call BIS_fnc_taskCreate;

if ([{_this distance lab1 < 100}, 5, "lab1"] call LCX_fnc_awaitTrueForAnySubject < 1) exitWith {};
if ([{_this distance lab1 < 20}, 1, "lab1"] call LCX_fnc_awaitTrueForAnySubject < 1) exitWith {};
["lab1", lab1] call BIS_fnc_taskSetDestination;

if ([{_this distance lab1Intel < 3}, 0.5, "lab1"] call LCX_fnc_awaitTrueForAnySubject < 1) exitWith {};
private _action = lab1Intel addAction [
    "Gather Intelligence",
    {
        params ["_target", "_caller", "_actionId"];

        deleteVehicle _target;

        ["lab1", "SUCCEEDED", true] call BIS_fnc_taskSetState;
    }
];
["lab1", lab1Intel] call BIS_fnc_taskSetDestination;
["lab1", "documents"] call BIS_fnc_taskSetType;

if ([{false}, 1, "lab1"] call LCX_fnc_awaitTrue != -1) exitWith {
    lab1Intel removeAction _action;
};

execVM "scripts\task\lab2.sqf";
