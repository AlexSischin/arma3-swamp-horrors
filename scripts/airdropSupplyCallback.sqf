params ["_caller", "_pos", "_target", "_is3D", "_id"];

if !(_pos inArea "airdrop_zone") exitWith {
    "Target point is out of boundary. Choose a target closer to the map center." remoteExec ["hint", _caller];
};

if (LCX_airdropUsed || LCX_russiansAttack) exitWith {};
LCX_airdropUsed = true;
publicVariable "LCX_airdropUsed";

private _flyHeight = 300;
private _startPos = [1024, -3000, _flyHeight];
private _targetPos = _pos;
_targetPos set [2, _flyHeight];
private _finishPos = [1024, 3000, _flyHeight];
private _vehicleClass = "RHS_C130J";

supplyBox enableSimulationGlobal true;
supplyBox hideObject false;
private _cargoArray = [supplyBox];

[_startPos, _targetPos, _finishPos, _vehicleClass, _cargoArray] call LCX_fnc_airdrop;
