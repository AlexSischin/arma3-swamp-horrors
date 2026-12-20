params ["_group"];

private _units = [_group] call LCX_fnc_getGroupUnits;
_units select {_x == vehicle _x};
