params ["_unit"];

if (!alive _unit) exitWith {};

_unit addEventHandler ["Fired", {
    params ["_unit", "_weapon", "_muzzle", "_mode", "_ammo", "_magazine", "_projectile"];

    if (_ammo isEqualTo "PHEN_FSPLUS_ChemGrenade_NovaGasGrenade") then {
        [_projectile] spawn {
            params ["_grenade"];

            sleep 3;

            if (isNull _grenade) exitWith {};

            private _pos = getPosASL _grenade;

            private _chemicalProjectile =
                "Sh_82mm_AMOS_Chem_Type4" createVehicle [0,0,0];

            _chemicalProjectile setPosASL _pos;
            _chemicalProjectile setVelocity [0,0,0];

            _chemicalProjectile call CBRN_fnc_handleProjectile;
        };
    };
}];
[coward, "PHEN_FSPLUS_ChemGrenade_NovaGasGrenade"] call BIS_fnc_fire;
