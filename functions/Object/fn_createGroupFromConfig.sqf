params [
    ["_cfg", nil],
    ["_pos", nil],
    ["_side", nil],
    ["_randomSafePos", [0, 0, 0]]
];

private _group = [
    _randomSafePos,
    _side,
    _cfg
] call BIS_fnc_spawnGroup;
_group deleteGroupWhenEmpty true;

private _vehicles = [_group] call LCX_fnc_getGroupVehicleArray;
private _infantry = [_group] call LCX_fnc_getGroupInfantry;

private _nVehicles = count _vehicles;
private _nInfantry = count _infantry;
{
    private _unitPos = [_pos, _nInfantry, _nVehicles] call LCX_fnc_findSafePos;
    [_x] call LCX_fnc_protectFromCollisions;
    _x setPos _unitPos;
} forEach _infantry + _vehicles;
_group
