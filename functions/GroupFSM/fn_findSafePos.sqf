params ["_groupWorldPos", "_nInfantry", "_nVehicles"];

private _safePosParams = [_nInfantry, _nVehicles] call LCX_fnc_calculateSafePosParams;
private _radius = _safePosParams select 0;
private _objDist = _safePosParams select 1;
private _innerSquareSize = _radius / sqrt 2;
private _defaultPos = [
    random (2 * _innerSquareSize) - _innerSquareSize,
    random (2 * _innerSquareSize) - _innerSquareSize,
    0
];
_pos = [_groupWorldPos, 0, _radius, _objDist, 1, 0, 0, [], [_defaultPos, _defaultPos]] call BIS_fnc_findSafePos;
_pos
