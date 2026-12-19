params ["_unit"];

if (!alive _unit) exitWith {};

_unit addEventHandler ["Fired", {
    params ["_unit", "_weapon", "_muzzle", "_mode", "_ammo", "_magazine", "_projectile"];

    if (_ammo isEqualTo "PHEN_FSPLUS_ChemGrenade_NovaGasGrenade") then {
        [_projectile] spawn {
            params ["_grenade"];

            sleep 3;

            if (isNull _grenade) exitWith {};
            private _pos = getPosATL _grenade, 
            [_pos, 25, 60, 4] spawn CBRN_fnc_spawnMist;
            private _soundCfg = configFile >> "CfgSounds" >> "phen_gas_grenade_4"; 
            private _soundFile = getArray (_soundCfg >> "sound") select 0;
            playSound3D [_soundFile, objNull, true, _pos];
        };
    };
}];
[coward, "PHEN_FSPLUS_ChemGrenade_NovaGasGrenade"] call BIS_fnc_fire;
