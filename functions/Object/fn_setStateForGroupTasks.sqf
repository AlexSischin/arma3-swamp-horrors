params [
    ["_group", grpNull],
    ["_newStatus", "FAILED"],
    ["_ifStatus", ["CREATED", "ASSIGNED", "AUTOASSIGNED"]]
];

if (isNull _group) exitWith {};

private _tasks = [];

{
    {
        _tasks pushBackUnique _x;
    } forEach (_x call BIS_fnc_tasksUnit);
} forEach (units _group);

{
    private _task = _x;
    private _currentStatus = _task call BIS_fnc_taskState;

    if (_currentStatus in _ifStatus) then {
        [_task, _newStatus] call BIS_fnc_taskSetState;
    };
} forEach _tasks;
