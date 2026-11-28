params [
    ["_unit", objNull],
    ["_duration", 5],
    ["_delay", 1]
];

if (isNull _unit) exitWith {};

[_unit, _duration, _delay] spawn {
    params ["_unit", "_duration", "_delay"];

    // Stores currently active action IDs, indexed by magazine class.
    private _actions = createHashMap;

    private _magazineParamsMap = createHashMap;

    while {!isNull _unit && {alive _unit}} do {

        // Update magazine params and count magazines that can be potentially repacked.
        private _repackableMagazineCounts = createHashMap;
        {
            _x params ["_magClass", "_ammo", "_isLoaded"];

            // Update magazine params.
            if !(_magClass in _magazineParamsMap) then {
                private _capacity = getNumber (configFile >> "CfgMagazines" >> _magClass >> "count");
                private _displayName = getText (configFile >> "CfgMagazines" >> _magClass >> "displayName");
                private _magazineParams = [_capacity, _displayName];
                _magazineParamsMap set [_magClass, _magazineParams];
            };

            // Count magazines that can be repacked.
            private _magazineParams = _magazineParamsMap get _magClass;
            private _capacity = _magazineParams # 0;
            if (!_isLoaded && {_ammo < _capacity} && {_capacity > 0}) then {
                private _magCount = _repackableMagazineCounts getOrDefault [_magClass, 0];
                _repackableMagazineCounts set [_magClass, _magCount + 1]
            };
        } forEach magazinesAmmoFull _unit;

        // Collect magazines that are ready to be repacked.
        private _repackableMagazines = createHashMap;
        {
            if (_y > 1) then {
                private _magazineParams = _magazineParamsMap get _x;
                _repackableMagazines set [_x, _magazineParams];
            };
        } forEach _repackableMagazineCounts;

        // Remove outdated actions.
        {
            if !(_x in _repackableMagazines) then {
                [_unit, _y] call BIS_fnc_holdActionRemove;
                _actions deleteAt _x;
            };
        } forEach _actions;

        // Filter only the mags which have no action assigned for them yet.
        private _magazinesToAddActionsFor = createHashMap;
        {
            if !(_x in _actions) then {
                _magazinesToAddActionsFor set [_x, _y];
            };
        } forEach _repackableMagazines;

        // Create an individual action for each magazine type.
        {
            private _actionId = [
                _unit,
                format ["<t color='#FFD700'>Repack magazines:</t> %1", _y # 1],
                "\a3\ui_f\data\igui\cfg\actions\reload_ca.paa",
                "\a3\ui_f\data\igui\cfg\actions\reload_ca.paa",
                "_target == _this",
                "true",
                {(_this # 1) forceWalk true},
                {},
                {
                    params ["_target", "_caller", "_actionId", "_params"];
                    _params params ["_magClass", "_magParams", "_actions"];
                    _magParams params ["_capacity", "_displayName"];

                    _caller forceWalk false;

                    _actions deleteAt _magClass;

                    private _magazineAmmoArray = [];
                    private _magazineLocationCountMap = createHashMap;
                    {
                        _x params ["_class", "_ammo", "_isLoaded", "_type", "_location"];

                        if ((_class isEqualTo _magClass) && {!_isLoaded}) then {
                            _magazineAmmoArray pushBack _ammo;
                            private _locationCount = _magazineLocationCountMap getOrDefault [_location, 0];
                            _magazineLocationCountMap set [_location, _locationCount + 1];
                        };
                    } forEach magazinesAmmoFull _target;

                    if (({_x < _capacity} count _magazineAmmoArray) >= 2) then {
                        private _totalAmmo = 0;
                        {_totalAmmo = _totalAmmo + _x} forEach _magazineAmmoArray;

                        // Count full magazines and remaining ammo.
                        private _fullMagazines = floor (_totalAmmo / _capacity);
                        private _remainingAmmo = _totalAmmo % _capacity;

                        // Remove old magazines and add new ones.
                        _target removeMagazines _magClass;
                        if (_fullMagazines > 0) then {
                            private _remainingFullMagazines = _fullMagazines;
                            {
                                for [{private _m = 0}, {(_m < _y) && (_remainingFullMagazines > 0)}, {_m = _m + 1}] do {
                                    switch (_x) do {
                                        case "Uniform": {_target addItemToUniform _magClass};
                                        case "Vest": {_target addItemToVest _magClass};
                                        case "Backpack": {_target addItemToBackpack _magClass};
                                        default {_target addMagazine _magClass};
                                    };
                                    _remainingFullMagazines = _remainingFullMagazines - 1;
                                };
                            } forEach _magazineLocationCountMap;
                        };
                        if (_remainingAmmo > 0) then {
                            _target addMagazine [_magClass, _remainingAmmo];
                        };
                    };
                },
                {(_this # 1) forceWalk false},
                [_x, _y, _actions],
                _duration,
                0,
                true,
                false,
                false
            ] call BIS_fnc_holdActionAdd;
            _actions set [_x, _actionId];
        } forEach _magazinesToAddActionsFor;

        sleep _delay;
    };

    if !(isNull _unit) then {
        {
            _unit removeAction (_actions get _x);
        } forEach (keys _actions);
    };
};
