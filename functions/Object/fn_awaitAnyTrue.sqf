params [
    ["_conditionArray", [{true}]],
    ["_checkInterval", 1]
];

private _conditionNumber = count _conditionArray;
private _resultArray = [];
_conditionArray resize [_conditionNumber, false];
private _hasTrue = false;

while {!_hasTrue} do {
    sleep _checkInterval;

    for [{private _c = 0}, {_c < _conditionNumber}, {_c = _c + 1}] do {
        private _condition = _conditionArray # _c;

        private _result = call _condition;
        if (isNil "_result") then {
            _result = false;
        };

        _resultArray set [_c, _result];
        _hasTrue = _hasTrue || _result;
    };
};
_resultArray
