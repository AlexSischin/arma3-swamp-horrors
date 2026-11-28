params [
    ["_cargo", objNull, [objNull]],
    ["_actionRadius", 10, 0],
    ["_vehicleRaius", 10, 0],
    ["_duration", 10],
    ["_delay", 1]
];

if (isNull _cargo) exitWith {};

[_cargo, _actionRadius, _vehicleRaius, _duration, _delay] spawn {
    params ["_cargo", "_actionRadius", "_vehicleRaius", "_duration", "_delay"];

    private _actionId = -1;

    while {!isNull _cargo && {alive _cargo}} do {

        private _allVehicles = nearestObjects [
            _cargo,
            ["LandVehicle", "Air", "Ship"],
            _vehicleRaius,
            true
        ];

        private _cargoVehicles = _allVehicles
            select {_x != _cargo}
            select {alive _x}
            select {vehicleCargoEnabled _x}
            select {(_x canVehicleCargo _cargo) # 0};
        if (count _cargoVehicles >= 1) then {
            if (_actionId == -1) then {
                private _vehicle = _cargoVehicles # 0;
                private _vehicleName = getText (configFile >> "CfgVehicles" >> typeOf _vehicle >> "displayName");
                _actionId = [
                    _cargo,
                    format ["<t color='#FFD700'>Load into:</t> %1", _vehicleName],
                    "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_loaddevice_ca.paa",
                    "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_loaddevice_ca.paa",
                    "true",
                    "true",
                    {(_this # 1) forceWalk true},
                    {},
                    {
                        params ["_target", "_caller", "_actionId", "_params"];
                        _params params ["_vehicle"];

                        _caller forceWalk false;

                        _vehicle setVehicleCargo _target;
                    },
                    {(_this # 1) forceWalk false},
                    [_vehicle],
                    _duration,
                    1000,
                    false,
                    false,
                    true,
                    _actionRadius
                ] call BIS_fnc_holdActionAdd;
            };
        } else {
            if (_actionId != -1) then {
                _cargo removeAction _actionId;
                _actionId = -1;
            };
        };

        sleep _delay;
    };

    if (!(isNull _cargo) && (_actionId != -1)) then {
        _cargo removeAction _actionId;
    };
};
