[{!isNil "LCX_heliGroup"}, 5] call LCX_fnc_awaitTrue;

private _heliArray = [LCX_heliGroup] call LCX_fnc_getGroupVehicleArray;

sleep 30;

[
    playerGroup,
    "destroyHeli",
    [
        "",
        "Destroy helicopters"
    ],
    _heliArray # 0,
    "ASSIGNED",
    100,
    true,
    "attack"
] call BIS_fnc_taskCreate;

if ([{
    params ["_heliArray"];

    private _heliWithAliveCrew = objNull;
    for [{private _h = 0}, {_h < count _heliArray}, {_h = _h + 1}] do {
        private _heli = _heliArray # _h;

        private _aliveCrewNumber = {alive _x} count (crew _heli);
        if (_aliveCrewNumber > 0) exitWith {
            _heliWithAliveCrew = _heli;
        };
    };
    if !(isNull _heliWithAliveCrew) then {
        "destroyHeli" setSimpleTaskTarget [_heli, true];
    };
    isNull _heliWithAliveCrew;
}, 5, "destroyHeli", [_heliArray]] call LCX_fnc_awaitTrue < 1) exitWith {};

["destroyHeli", "SUCCEEDED", true] call BIS_fnc_taskSetState;
