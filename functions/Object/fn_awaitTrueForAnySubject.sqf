params [
    ["_condition", {true}],
    ["_checkInterval", 1]
];

waitUntil {
    sleep _checkInterval;

    private _subjects = call LCX_fnc_getSubjects;
    if (count _subjects == 0) exitWith {false};

    {
        if (_x call _condition) exitWith {true};
        false
    } forEach _subjects
};
