params ["_pos", "_radius", "_k"];

private _nearHouses = nearestObjects [_pos, ["house"], _radius, true];

private _score = count _nearHouses;
_score = [_score, _k] call LCX_fnc_positiveSigmoid;
_score
