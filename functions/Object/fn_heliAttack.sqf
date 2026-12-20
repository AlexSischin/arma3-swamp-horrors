params [
    ["_classNames", []],
    ["_side", nil],
    ["_targetPos", nil],
    ["_radius", 1000],
    ["_spawnPos", [0,0,0]],
    ["_azimuth", 0],
    ["_spacing", 100]
];

private _group = createGroup [_side, true];

private _helicopters = [];

{
    private _index = _forEachIndex;

    private _lateral = 0;
    private _longitudinal = 0;

    if (_index > 0) then {
        private _rank = ceil (_index / 2);

        _lateral = (if (_index % 2 == 1) then {-1} else {1}) * _rank * _spacing;
        _longitudinal = -_rank * _spacing;
    };

    private _offsetX =
        (_lateral * cos _azimuth) +
        (_longitudinal * sin _azimuth);

    private _offsetY =
        (-_lateral * sin _azimuth) +
        (_longitudinal * cos _azimuth);

    private _heliPos = [
        (_spawnPos select 0) + _offsetX,
        (_spawnPos select 1) + _offsetY,
        _spawnPos select 2
    ];

    private _heli = createVehicle [
        _x,
        _heliPos,
        [],
        0,
        "FLY"
    ];

    _heli setDir _azimuth;

    createVehicleCrew _heli;

    {
        [_x] joinSilent _group;
    } forEach (crew _heli);

    _helicopters pushBack _heli;

} forEach _classNames;

_group setFormation "VEE";
_group setBehaviour "COMBAT";
_group setCombatMode "RED";
_group setSpeedMode "FULL";

private _wp = _group addWaypoint [_targetPos, 0];

_wp setWaypointType "SAD";
_wp setWaypointCompletionRadius _radius;
_wp setWaypointBehaviour "COMBAT";
_wp setWaypointCombatMode "RED";
_wp setWaypointSpeed "FULL";

_group