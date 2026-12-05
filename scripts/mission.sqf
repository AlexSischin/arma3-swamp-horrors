// Gather intel at lab 1.
[
    playerGroup,
    "lab1",
    [
        "",
        "Gather intel from the Russian secret lab"
    ],
    getMarkerPos "lab_1_area",
    "ASSIGNED",
    100,
    true,
    "scout"
] call BIS_fnc_taskCreate;
spawn {
    lab1Intel addAction [
        "Gather Intelligence",
        {
            params ["_target", "_caller", "_actionId"];

            deleteVehicle _target;

            ["lab1", "SUCCEEDED", true] call BIS_fnc_taskSetState;
        }
    ];
    waitUntil {
        sleep 5;
        {
            if (_x inArea "lab_1_area") exitWith {true};
            false
        } forEach call LCX_fnc_getRenderSubjects;
    };
    waitUntil {
        sleep 1;
        {
            if (_x distance lab1 < 20) exitWith {true};
            false
        } forEach call LCX_fnc_getRenderSubjects;
    };
    ["lab1", lab1] call BIS_fnc_taskSetDestination;
    ["lab1", "search"] call BIS_fnc_taskSetType;

    waitUntil {
        sleep 0.5;
        {
            if (_x distance lab1Intel < 3) exitWith {true};
            false
        } forEach call LCX_fnc_getRenderSubjects;
    };
    ["lab1", lab1Intel] call BIS_fnc_taskSetDestination;
    ["lab1", "documents"] call BIS_fnc_taskSetType;

    waitUntil {
        sleep 1;
        "lab1" call BIS_fnc_taskCompleted;
    };

    // Gather intel at lab 2.
    "lab_2_area" setMarkerAlpha 1;
    "lab_2_icon" setMarkerAlpha 1;
    [
        playerGroup,
        "lab2",
        [
            "",
            "Gather intel from the second Russian secret lab"
        ],
        getMarkerPos "lab_2_area",
        "ASSIGNED",
        100,
        true,
        "scout"
    ] call BIS_fnc_taskCreate;
    spawn {
        lab2Intel addAction [
            "Gather Intelligence",
            {
                params ["_target", "_caller", "_actionId"];

                deleteVehicle _target;

                ["lab2", "SUCCEEDED", true] call BIS_fnc_taskSetState;
            }
        ];
        waitUntil {
            sleep 5;
            {
                if (_x inArea "lab_2_area") exitWith {true};
                false
            } forEach call LCX_fnc_getRenderSubjects;
        };
        waitUntil {
            sleep 1;
            {
                if (_x distance lab2 < 15) exitWith {true};
                false
            } forEach call LCX_fnc_getRenderSubjects;
        };
        ["lab2", lab2] call BIS_fnc_taskSetDestination;
        ["lab2", "search"] call BIS_fnc_taskSetType;

        waitUntil {
            sleep 0.5;
            {
                if (_x distance lab2Intel < 3) exitWith {true};
                false
            } forEach call LCX_fnc_getRenderSubjects;
        };
        ["lab2", lab2Intel] call BIS_fnc_taskSetDestination;
        ["lab2", "documents"] call BIS_fnc_taskSetType;

        waitUntil {
            sleep 1;
            "lab2" call BIS_fnc_taskCompleted;
        };

        // Show device.
        private _deviceSearchMakrers = [];
        call {
            private _searchAreaRadius = 500;
            private _searchAreaBrush = "Border";
            private _searchAreaColor = "Color1_FD_F";
            private _searchAreaIcon = "loc_search";
            private _searchAreaText = "Chemical Device";
            _deviceSearchMakrers = [getPos lure, _searchAreaRadius, _searchAreaBrush, _searchAreaColor, _searchAreaIcon, _searchAreaText] call LCX_fnc_createSearchAreaMarker;
        };

        // Show bomb truck.
        private _bombSearchMarkers = [];
        call {
            private _searchAreaRadius = 500;
            private _searchAreaBrush = "Border";
            private _searchAreaColor = "Color1_FD_F";
            private _searchAreaIcon = "loc_search";
            private _searchAreaText = "Doomsday Truck";
            _bombSearchMarkers = [getPos bomb, _searchAreaRadius, _searchAreaBrush, _searchAreaColor, _searchAreaIcon, _searchAreaText] call LCX_fnc_createSearchAreaMarker;
        };
        [
            playerGroup,
            "findBomb",
            [
                "",
                "Retrieve Doomsday Truck"
            ],
            getMarkerPos (_bombSearchMarkers # 0),
            "ASSIGNED",
            100,
            true,
            "scout"
        ] call BIS_fnc_taskCreate;
        [_deviceSearchMakrers] spawn {
            params ["_deviceSearchMakrers"];

            waitUntil {
                sleep 5;
                {
                    if (_x distance bomb < 100) exitWith {true};
                    false
                } forEach call LCX_fnc_getRenderSubjects;
            };
            waitUntil {
                sleep 1;
                {
                    if (_x distance bomb < 20) exitWith {true};
                    false
                } forEach call LCX_fnc_getRenderSubjects;
            };
            ["findBomb", bomb] call BIS_fnc_taskSetDestination;
            ["findBomb", "getin"] call BIS_fnc_taskSetType;

            waitUntil {
                sleep 0.5;
                {
                    if (_x in bomb) exitWith {true};
                    false
                } forEach call LCX_fnc_getRenderSubjects;
            };
            ["findBomb", "SUCCEEDED", true] call BIS_fnc_taskSetState;

            [
                playerGroup,
                "prepareBomb",
                [
                    "",
                    "Find Chemical Device"
                ],
                getMarkerPos (_deviceSearchMakrers # 0),
                "ASSIGNED",
                100,
                true,
                "scout"
            ] call BIS_fnc_taskCreate;
            spawn {
                waitUntil {
                    sleep 5;
                    {
                        if (_x distance lure < 100) exitWith {true};
                        false
                    } forEach call LCX_fnc_getRenderSubjects;
                };
                waitUntil {
                    sleep 1;
                    {
                        if (_x distance lure < 20) exitWith {true};
                        false
                    } forEach call LCX_fnc_getRenderSubjects;
                };
                ["prepareBomb", lure] call BIS_fnc_taskSetDestination;
                ["prepareBomb", "getout"] call BIS_fnc_taskSetType;
                ["prepareBomb", ["", "Park Doomsday Truck near Chemical Device", ""]] call BIS_fnc_taskSetDescription;

                waitUntil {
                    sleep 1;
                    (bomb distance lure < 10) && ({alive _x} count crew bomb isEqualTo 0)
                };
                ["prepareBomb", "SUCCEEDED", true] call BIS_fnc_taskSetState;

                [
                    playerGroup,
                    "detonateBomb",
                    [
                        "",
                        "Detonate the Doomsday Truck"
                    ],
                    getPos bomb,
                    "ASSIGNED",
                    100,
                    true,
                    "destroy"
                ] call BIS_fnc_taskCreate;
                spawn {
                    waitUntil {
                        sleep 1;
                        !(alive bomb);
                    };
                    ["detonateBomb", "SUCCEEDED", true] call BIS_fnc_taskSetState;
                    sleep 10;
                };
            };
        };
    };
};
