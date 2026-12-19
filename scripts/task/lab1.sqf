// Quest: gather intel at lab 1.
[
    playerGroup,
    "lab1",
    [
        "",
        "Gather intel from the Russian secret lab"
    ],
    getMarkerPos "lab_1_area",
    "ASSIGNED",
    100,
    true,
    "scout"
] call BIS_fnc_taskCreate;

lab1Intel addAction [
    "Gather Intelligence",
    {
        params ["_target", "_caller", "_actionId"];

        deleteVehicle _target;

        ["lab1", "SUCCEEDED", true] call BIS_fnc_taskSetState;
    }
];
[{_this inArea "lab_1_area"}, 5] call LCX_fnc_awaitTrueForAnySubject;
[{_this distance lab1 < 20}, 1] call LCX_fnc_awaitTrueForAnySubject;
["lab1", lab1] call BIS_fnc_taskSetDestination;
["lab1", "search"] call BIS_fnc_taskSetType;

[{_this distance lab1Intel < 3}, 0.5] call LCX_fnc_awaitTrueForAnySubject;
["lab1", lab1Intel] call BIS_fnc_taskSetDestination;
["lab1", "documents"] call BIS_fnc_taskSetType;

[{"lab1" call BIS_fnc_taskCompleted}, 1] call LCX_fnc_awaitTrue;

execVM "scripts\task\lab2.sqf";
