params [
    ["_condition", {true}],
    ["_checkInterval", 1],
    ["_task", ""]
];

[
    {
        params ["_condition"];

        private _subjects = call LCX_fnc_getSubjects;
        if (count _subjects == 0) exitWith {false};

        {
            if !(_x call _condition) exitWith {false};
            true
        } forEach _subjects
    },
    _checkInterval,
    _task,
    [_condition]
] call LCX_fnc_awaitTrue
