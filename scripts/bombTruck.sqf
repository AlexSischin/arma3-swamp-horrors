private _chunkSize = 25;
private _color = "Color1_FD_F";
private _markersEnabled = false;
private _chunkMap = [
    _chunkSize,
    [
        {
            params ["_pos", "_chunkSize"];
            1 * ([_pos, 20] call LCX_fnc_scoreRoad)
        },
        {
            params ["_pos", "_chunkSize"];
            -16 * ([_pos, blackZoneArray] call LCX_fnc_scoreMarker)
        }
    ]
] call LCX_fnc_buildChunkMap;
if (_markersEnabled) then {
    [_chunkMap, _color] call LCX_fnc_visualizeChunkMap;
};

private _placementRadius = 50;
private _objectDistance = 10;
private _chunkGrid = _chunkMap # 1;
private _chunkSize = _chunkMap # 2;
private _spawnIndexPos = ([_chunkGrid, {_this # 1}] call LCX_fnc_selectRandomWeightedFromHashMap) # 0;
private _spawnIndexPosCenter = [_spawnIndexPos, _chunkSize] call LCX_fnc_getPosForIndex;
private _spawnWorldPos = [_spawnIndexPosCenter, 0, _placementRadius, _objectDistance, 1, 0, 0, [], [_spawnIndexPosCenter, _spawnIndexPosCenter]] call BIS_fnc_findSafePos;
[bomb] call LCX_fnc_protectFromCollisions;
if !(bomb setVehiclePosition [_spawnWorldPos, [], 0]) then {
    bomb setPos _spawnWorldPos;
};
bomb setDir random 360;
bomb enableVehicleCargo false;

if (_markersEnabled) then {
    [bomb, _color, "loc_destroy"] call LCX_fnc_visualizeObject;
};

spawn {
    waitUntil {
        sleep 2;
        !alive bomb
    };

    private _bombPos = getPos bomb;
    {deleteVehicle _x} forEach (getVehicleCargo bomb);
    deleteVehicle bomb;

    private _chemicalAnnihilationRadius = 50;
    private _lurePos = getPos lure;
    if ((_bombPos distance2D _lurePos) <= _chemicalAnnihilationRadius) then {
        deleteVehicle lure;
    };

    private _bombPower = 2000;
    [_bombPos, _bombPower] call RHS_fnc_ss21_nuke;
};
