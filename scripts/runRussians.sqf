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
            -10 * ([_pos, _chunkSize, 0.5] call LCX_fnc_scoreWaterThresholdDepth)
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

private _fnSpawnGroup = {
    params ["_spawnChunkMap", "_walkChunkMap", "_markerProps", "_config"];

    _spawnChunkMap params ["_spawnChunkMapId", "_spawnChunkGrid", "_spawnChunkSize"];
    _walkChunkMap params ["_walkChunkMapId", "_walkChunkGrid", "_walkChunkSize"];
    _markerProps params ["_markersEnabled", "_color"];
    _config params ["_configArray", "_number"];

    for [{private _i = 0}, {_i < _number}, {_i = _i + 1}] do {
        private _groupConfig = selectRandom _configArray;
        private _groupIndexPos = ([_spawnChunkGrid, {_this # 1}] call LCX_fnc_selectRandomWeightedFromHashMap) # 0;
        private _groupChunkCenterPos = [_groupIndexPos, _spawnChunkSize] call LCX_fnc_getPosForIndex;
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
        _params set ["_chunkMap", _walkChunkMap];
        _params set ["_chunkMapId", _walkChunkMapId];
        _params set ["_chunkGrid", _walkChunkGrid];
        _params set ["_chunkSize", _walkChunkSize];
        // Identity parameters.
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
    };
};

private _daylyConfigArray = [
    [
        [
            configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_infantry_recon" >> "rhs_group_rus_vdv_infantry_recon_squad",
            configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_infantry_recon" >> "rhs_group_rus_vdv_infantry_recon_squad_2mg",
            configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_infantry_recon" >> "rhs_group_rus_vdv_infantry_recon_squad_mg_sniper",
            configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_infantry_recon" >> "rhs_group_rus_vdv_infantry_recon_squad_sniper"
        ],
        3
    ],
    [
        [
            configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_bmd4" >> "rhs_group_rus_vdv_bmd4_squad",
            configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_bmd4m" >> "rhs_group_rus_vdv_bmd4m_squad_sniper",
            configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_bmd4ma" >> "rhs_group_rus_vdv_bmd4ma_squad_mg_sniper",
            configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_BTR80a" >> "rhs_group_rus_vdv_BTR80a_squad_2mg",
            configfile >> "CfgGroups" >> "East" >> "rhs_faction_msv" >> "rhs_group_rus_MSV_BMP3" >> "rhs_group_rus_MSV_BMP3_squad_2mg",
            configfile >> "CfgGroups" >> "East" >> "rhs_faction_msv" >> "rhs_group_rus_MSV_bmp3m" >> "rhs_group_rus_MSV_bmp3m_squad_mg_sniper",
            configfile >> "CfgGroups" >> "East" >> "rhs_faction_tv" >> "rhs_group_rus_tv_90" >> "RHS_T90Section",
            configfile >> "CfgGroups" >> "East" >> "rhs_faction_tv" >> "rhs_group_rus_tv_90" >> "RHS_T90SASection"
        ],
        2
    ]
];

[_chunkMap, _fnSpawnGroup] spawn {
    params ["_chunkMap", "_fnSpawnGroup"];
    _chunkMap params ["_chunkMapId", "_chunkGrid", "_chunkSize"];

    LCX_russiansAttack = false;
    publicVariable "LCX_russiansAttack";

    waitUntil {
        sleep 1;
        (!alive bomb) || (!alive lure) || ((!isNil "LCX_airdropUsed") && {LCX_airdropUsed})
    };
    LCX_russiansAttack = true;
    publicVariable "LCX_russiansAttack";

    sleep 30;
    private _shells = 200;
    private _delay = 0.3;
    [getMarkerPos "infiltration_point", 200, _shells, _delay] call LCX_fnc_artillery;
    sleep _shells * _delay;

    private _color = "ColorOPFOR";
    private _markersEnabled = false;
    private _biasedChunkMap = [
        _chunkSize,
        [
            {
                params ["_pos", "_chunkSize", "_args"];
                _args params ["_chunkGrid"];

                private _index = [_pos, _chunkSize] call LCX_fnc_getIndexForPos;
                private _chunk = _chunkGrid getOrDefault [_index, []];
                if (_chunk isEqualTo []) exitWith {0};
                private _baseScore = _chunk # 1;

                private _infiltrationPoint = getMarkerPos "infiltration_point";
                private _distance = _infiltrationPoint distance2D _pos;
                private _scoreMultiplier = 1 - ([_distance, 0.01, 100] call LCX_fnc_positiveSigmoid);

                _baseScore * _scoreMultiplier
            }
        ],
        [_chunkGrid]
    ] call LCX_fnc_buildChunkMap;
    if (_markersEnabled) then {
        [_biasedChunkMap, _color] call LCX_fnc_visualizeChunkMap;
    };

    private _waveConfig = [[
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_bmd4" >> "rhs_group_rus_vdv_bmd4_squad",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_bmd4m" >> "rhs_group_rus_vdv_bmd4m_squad_sniper",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_bmd4ma" >> "rhs_group_rus_vdv_bmd4ma_squad_mg_sniper",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_vdv" >> "rhs_group_rus_vdv_BTR80a" >> "rhs_group_rus_vdv_BTR80a_squad_2mg",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_msv" >> "rhs_group_rus_MSV_BMP3" >> "rhs_group_rus_MSV_BMP3_squad_2mg",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_msv" >> "rhs_group_rus_MSV_bmp3m" >> "rhs_group_rus_MSV_bmp3m_squad_mg_sniper",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_tv" >> "rhs_group_rus_tv_90" >> "RHS_T90Section",
        configfile >> "CfgGroups" >> "East" >> "rhs_faction_tv" >> "rhs_group_rus_tv_90" >> "RHS_T90SASection"
    ], 5];

    [_biasedChunkMap, _chunkMap, [_markersEnabled, _color], _waveConfig] call _fnSpawnGroup;
};

for [{private _n = 0}, {_n < count _daylyConfigArray}, {_n = _n + 1}] do {
    waitUntil {
        sleep _delay;
        sunOrMoon <= 0.001
    };

    private _daylyConfig = _daylyConfigArray # _n;

    [_chunkMap, _chunkMap, [_markersEnabled, _color], _daylyConfig] call _fnSpawnGroup;

    waitUntil {
        sleep _delay;
        sunOrMoon >= 0.999
    };
};
