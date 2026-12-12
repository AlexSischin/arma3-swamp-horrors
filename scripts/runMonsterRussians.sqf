private _chunkSize = 25;
private _color = "Color2_FD_F";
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

private _groupNumber = 15;
private _groupSizeDistribution = [1, 5, 10];
private _className = "Zombie_G_Shooter_FIA";
private _loadoutClassNameArray = [
    "rhs_vdv_aa",
    "rhs_vdv_at",
    "rhs_vdv_arifleman_rpk",
    "rhs_vdv_arifleman",
    "rhs_vdv_crew",
    "rhs_vdv_armoredcrew",
    "rhs_vdv_combatcrew",
    "rhs_vdv_crew_commander",
    "rhs_vdv_driver",
    "rhs_vdv_driver_armored",
    "rhs_vdv_efreitor",
    "rhs_vdv_engineer",
    "rhs_vdv_grenadier_rpg",
    "rhs_vdv_strelok_rpg_assist",
    "rhs_vdv_junior_sergeant",
    "rhs_vdv_machinegunner",
    "rhs_vdv_machinegunner_assistant",
    "rhs_vdv_marksman",
    "rhs_vdv_marksman_asval",
    "rhs_vdv_medic",
    "rhs_vdv_officer",
    "rhs_vdv_officer_armored",
    "rhs_vdv_rifleman",
    "rhs_vdv_rifleman_asval",
    "rhs_vdv_grenadier",
    "rhs_vdv_grenadier_alt",
    "rhs_vdv_rifleman_lite",
    "rhs_vdv_LAT",
    "rhs_vdv_RShG2",
    "rhs_vdv_rifleman_alt",
    "rhs_vdv_sergeant"
];
private _unitInitFn = {
    params ["_unit", "_args"];
    _args params ["_loadoutClassNameArray"];

    private _loadout = selectRandom _loadoutClassNameArray;

    [_unit, _loadout] spawn {
        params ["_unit", "_loadout"];

        sleep 1;
        [_unit, _loadout] call LCX_fnc_setUnitLoadout;
        _unit setVehicleAmmo random [0, 0.5, 1];
    };
};
_unitInitFnArgs = [_loadoutClassNameArray];
for [{private _g = 0}, {_g < _groupNumber}, {_g = _g + 1}] do {

    private _groupSize = floor random _groupSizeDistribution;
    private _unitArray = [];
    _unitArray resize [_groupSize, _className];

    private _params = createHashMap;
    // Map parameters.
    _params set ["_chunkMap", _chunkMap];
    _params set ["_chunkMapId", _chunkMap # 0];
    _params set ["_chunkGrid", _chunkMap # 1];
    _params set ["_chunkSize", _chunkMap # 2];
    // Identity parameters.
    _params set ["_side", independent];
    _params set ["_unitArray", _unitArray];
    _params set ["_unitInitFn", _unitInitFn];
    _params set ["_unitInitFnArgs", _unitInitFnArgs];
    // Placement parameters.
    _params set ["_housePosWeight", 4];
    _params set ["_roadPosWeight", 1];
    _params set ["_otherPosWeight", 1];
    // Render parameters.
    _params set ["_showDistanceMin", 100];
    _params set ["_showDistanceMax", 400];
    _params set ["_hideDistanceMin", 500];
    // Migration parameters.
    _params set ["_migrationMaxDistance", 4];
    _params set ["_speedKmH", 1];
    _params set ["_pathfindingMode", "SIMPLE"];
    _params set ["_checkpointCompletionDistance", 10];
    _params set ["_checkpointMaxDistance", 100];
    _params set ["_fnDestination", {}];
    _params set ["_checkpointMode", "DOMOVE"];
    // Performance parameters.
    _params set ["_delay", 5];
    // Marker parameters.
    _params set ["_markersEnabled", _markersEnabled];
    _params set ["_markerColor", _color];
    [_params] spawn LCX_fnc_execFSMLight;
};
