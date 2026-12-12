params [
    ["_condition", {true}],
    ["_checkInterval", 1]
];

waitUntil {
    sleep _checkInterval;
    private _result = call _condition;
    if (isNil "_result") exitWith {false};
    _result
};
