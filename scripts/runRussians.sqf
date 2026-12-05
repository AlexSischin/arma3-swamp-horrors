private _chunkSize = 25;
private _minSpawnDistance = 500;
private _delay = 1;
private _color = "ColorOPFOR";
private _markersEnabled = false;
private _chunkMap = [
    _chunkSize,
    [
        {0.2},
        {
            params ["_pos", "_chunkSize"];
            1 * ([_pos, 50, 1] call LCX_fnc_scoreHouse)
        },
        {
            params ["_pos", "_chunkSize"];
            0.4 * ([_pos, 20] call LCX_fnc_scoreRoad)
        },
        {
            params ["_pos", "_chunkSize"];
            0.05 * ([_pos, 0.1] call LCX_fnc_scoreHeight)
        },
        {
            params ["_pos", "_chunkSize"];
            -1 * ([_pos, 0.0001] call LCX_fnc_scoreVegetation)
        },
        {
            params ["_pos", "_chunkSize"];
            -10 * ([_pos, _chunkSize, 1] call LCX_fnc_scoreWaterThresholdDepth)
        },
        {
            params ["_pos", "_chunkSize"];
            -16 * ([_pos, blackZoneArray + islandArray] call LCX_fnc_scoreMarker)
        }
    ]
] call LCX_fnc_buildChunkMap;
if (_markersEnabled) then {
    [_chunkMap, _color] call LCX_fnc_visualizeChunkMap;
};

private _daylyConfigArray = [
    [
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_infantry_recon" >> "rhs_group_rus_vdv_infantry_recon_squad",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_infantry_recon" >> "rhs_group_rus_vdv_infantry_recon_squad_2mg",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_infantry_recon" >> "rhs_group_rus_vdv_infantry_recon_squad_mg_sniper",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_infantry_recon" >> "rhs_group_rus_vdv_infantry_recon_squad_sniper"
    ],
    [
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_bmd4" >> "rhs_group_rus_vdv_bmd4_squad",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_bmd4m" >> "rhs_group_rus_vdv_bmd4m_squad_sniper",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_bmd4ma" >> "rhs_group_rus_vdv_bmd4ma_squad_mg_sniper",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_BTR80a" >> "rhs_group_rus_vdv_BTR80a_squad_2mg",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_msv" >> "rhs_group_rus_MSV_BMP3" >> "rhs_group_rus_MSV_BMP3_squad_2mg",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_msv" >> "rhs_group_rus_MSV_bmp3m" >> "rhs_group_rus_MSV_bmp3m_squad_mg_sniper",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_tv" >> "rhs_group_rus_tv_90" >> "RHS_T90Section",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_tv" >> "rhs_group_rus_tv_90" >> "RHS_T90SASection"
    ]
];

private _chunkGrid = _chunkMap # 1;
private _chunkSize = _chunkMap # 2;
for [{private _n = 0}, {_n < count _daylyConfigArray}, {_n = _n + 1}] do {
    waitUntil {
        sleep _delay;
        sunOrMoon <= 0.001
    };

    private _daylyConfig = _daylyConfigArray # _n;

    private _currentChunkGrid = createHashMap;
    private _subjectArray = call LCX_fnc_getRenderSubjects;
    {
        private _center = [_x, _chunkSize] call LCX_fnc_getPosForIndex;
        private _isFarAway = true;
        for [{private _s = 0}, {_s < count _subjectArray}, {_s = _s + 1}] do {
            private _subject = _subjectArray # _s;

            if (_subject distance2D _center < _minSpawnDistance) exitWith {_isFarAway = false};
        };
        if (_isFarAway) then {
            _currentChunkGrid set [_x, _y];
        };
    } forEach _chunkGrid;

    private _groupConfig = selectRandom _daylyConfig;
    private _groupIndexPos = ([_currentChunkGrid, {_this # 1}] call LCX_fnc_selectRandomWeightedFromHashMap) # 0;
    private _groupChunkCenterPos = [_groupIndexPos, _chunkSize] call LCX_fnc_getPosForIndex;
    private _groupWorldPos = [_groupChunkCenterPos, 0, 3] call LCX_fnc_findSafePos;

    private _group = [
        _groupWorldPos,
        east,
        _groupConfig,
        [],
        [],
        [],
        [],
        [-1, 1],
        random 360,
        false
    ] call BIS_fnc_spawnGroup;
    _group deleteGroupWhenEmpty true;

    private _params = createHashMap;
    // Map parameters.
    _params set ["_chunkMap", _chunkMap];
    _params set ["_chunkMapId", _chunkMap # 0];
    _params set ["_chunkGrid", _chunkMap # 1];
    _params set ["_chunkSize", _chunkMap # 2];
    // Identity parameters.
    _params set ["_side", east];
    _params set ["_group", _group];
    // Placement parameters.
    _params set ["_housePosWeight", 4];
    _params set ["_roadPosWeight", 1];
    _params set ["_otherPosWeight", 1];
    // Render parameters.
    _params set ["_showDistanceMin", 50];
    _params set ["_showDistanceMax", 500];
    _params set ["_hideDistanceMin", 600];
    // Migration parameters.
    _params set ["_migrationMaxDistance", 40];
    _params set ["_speedKmH", 40];
    _params set ["_pathfindingMode", "NORMAL"];
    _params set ["_checkpointCompletionDistance", 50];
    _params set ["_checkpointMaxDistance", 200];
    _params set ["_fnDestination", {}];
    _params set ["_checkpointMode", "WAYPOINT"];
    // Performance parameters.
    _params set ["_delay", 2];
    // Marker parameters.
    _params set ["_markersEnabled", _markersEnabled];
    _params set ["_markerColor", _color];

    [_params] spawn LCX_fnc_execFSMNormal;

    waitUntil {
        sleep _delay;
        sunOrMoon >= 0.999
    };
};
