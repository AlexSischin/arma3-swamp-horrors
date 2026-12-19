// Quest: gather intel at lab 2.
"lab_2_area" setMarkerAlpha 1;
"lab_2_icon" setMarkerAlpha 1;
[
    playerGroup,
    "lab2",
    [
        "",
        "Gather intel from the second Russian secret lab"
    ],
    getMarkerPos "lab_2_area",
    "ASSIGNED",
    100,
    true,
    "scout"
] call BIS_fnc_taskCreate;

lab2Intel addAction [
    "Gather Intelligence",
    {
        params ["_target", "_caller", "_actionId"];

        deleteVehicle _target;

        ["lab2", "SUCCEEDED", true] call BIS_fnc_taskSetState;
    }
];
[{_this inArea "lab_2_area"}, 5] call LCX_fnc_awaitTrueForAnySubject;
[{_this distance lab2 < 15}, 1] call LCX_fnc_awaitTrueForAnySubject;
["lab2", lab2] call BIS_fnc_taskSetDestination;
["lab2", "search"] call BIS_fnc_taskSetType;

[{_this distance lab2Intel < 3}, 0.5] call LCX_fnc_awaitTrueForAnySubject;
["lab2", lab2Intel] call BIS_fnc_taskSetDestination;
["lab2", "documents"] call BIS_fnc_taskSetType;

[{"lab2" call BIS_fnc_taskCompleted}, 1] call LCX_fnc_awaitTrue;

execVM "scripts\task\findBomb.sqf";
execVM "scripts\task\findLure.sqf";
execVM "scripts\task\prepareBomb.sqf";
execVM "scripts\task\requestAirdrop.sqf";
