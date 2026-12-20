params [
    ["_task", ""],
    ["_checkInterval", 1]
];

([{false}, _checkInterval, _task] call LCX_fnc_awaitTrue) == -1
