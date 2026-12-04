params [
    "_targetPos",
    ["_radius", 500],
    ["_count", 300],
    ["_delay", 1],
    ["_ammo", "Sh_155mm_AMOS"]
];

[_targetPos, _radius, _count, _delay, _ammo] spawn {
    params ["_targetPos", "_radius", "_count", "_delay", "_ammo"];

    for "_i" from 1 to _count do {

        private _hitPoint = [_radius, _targetPos] call LCX_fnc_randomCirclePoint;
        private _pos = [_hitPoint # 0, _hitPoint # 1, 250];
        private _shell = _ammo createVehicle _pos;
        _shell setVectorDirAndUp [
            [0, 0, -1],
            [0, 1, 0]
        ];
        _shell setVelocity [0, 0, -150];
        sleep _delay;
    };
};
