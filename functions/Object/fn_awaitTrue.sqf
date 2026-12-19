params [
    ["_condition", {true}],
    ["_checkInterval", 1],
    ["_task", ""],
    ["_args", []]
];

private _status = 0;
while {_status == 0} do {
    sleep _checkInterval;

    if !(_task isEqualTo "") then {
        private _taskStatus = _task call BIS_fnc_taskState;

        switch (_taskStatus) do {
            case "SUCCEEDED": {
                _status = -1;
            };
            case "CANCELED": {
                _status = -2;
            };
            case "FAILED": {
                _status = -3;
            };
        };
    };

    if (_status == 0) then {
        private _result = _args call _condition;
        if (!isNil "_result" && {_result}) exitWith {
            _status = 1;
        };
    };
};
_status
