// Quest: gather intel at lab 1.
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
    [{_this inArea "lab_1_area"}, 5] call LCX_fnc_awaitTrueForEachSubject;
    [{_this distance lab1 < 20}, 1] call LCX_fnc_awaitTrueForEachSubject;
    ["lab1", lab1] call BIS_fnc_taskSetDestination;
    ["lab1", "search"] call BIS_fnc_taskSetType;

    [{_this distance lab1Intel < 3}, 0.5] call LCX_fnc_awaitTrueForEachSubject;
    ["lab1", lab1Intel] call BIS_fnc_taskSetDestination;
    ["lab1", "documents"] call BIS_fnc_taskSetType;

    [{"lab1" call BIS_fnc_taskCompleted}, 1] call LCX_fnc_awaitTrue;

    // Quest: gather intel at lab 2.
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
        [{_this inArea "lab_2_area"}, 5] call LCX_fnc_awaitTrueForEachSubject;
        [{_this distance lab2 < 15}, 1] call LCX_fnc_awaitTrueForEachSubject;
        ["lab2", lab2] call BIS_fnc_taskSetDestination;
        ["lab2", "search"] call BIS_fnc_taskSetType;

        [{_this distance lab2Intel < 3}, 0.5] call LCX_fnc_awaitTrueForEachSubject;
        ["lab2", lab2Intel] call BIS_fnc_taskSetDestination;
        ["lab2", "documents"] call BIS_fnc_taskSetType;

        [{"lab2" call BIS_fnc_taskCompleted}, 1] call LCX_fnc_awaitTrue;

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

        // Quest: find bomb.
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

            [{_this distance bomb < 100}, 5] call LCX_fnc_awaitTrueForEachSubject;
            [{_this distance bomb < 20}, 1] call LCX_fnc_awaitTrueForEachSubject;
            ["findBomb", bomb] call BIS_fnc_taskSetDestination;
            ["findBomb", "getin"] call BIS_fnc_taskSetType;

            [{_this in bomb}, 0.5] call LCX_fnc_awaitTrueForEachSubject;
            ["findBomb", "SUCCEEDED", true] call BIS_fnc_taskSetState;

            // Quest: request airdrop.
            execVM "scripts\airdropSupply.sqf";
            [
                playerGroup,
                "airdrop",
                [
                    "",
                    "Request explosives air delivery"
                ],
                objNull,
                "CREATED",
                -1,
                true,
                "airdrop"
            ] call BIS_fnc_taskCreate;
            spawn {
                [{(!isNil "LCX_airdropUsed") && {LCX_airdropUsed}}, 5] call LCX_fnc_awaitTrue;
                ["airdrop", "SUCCEEDED", true] call BIS_fnc_taskSetState;
            };

            // Quest: find lure and move bomb near the lure.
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
                [{_this distance lure < 100}, 5] call LCX_fnc_awaitTrueForEachSubject;
                [{_this distance lure < 20}, 1] call LCX_fnc_awaitTrueForEachSubject;
                ["prepareBomb", lure] call BIS_fnc_taskSetDestination;
                ["prepareBomb", "getout"] call BIS_fnc_taskSetType;
                ["prepareBomb", ["", "Park Doomsday Truck near Chemical Device", ""]] call BIS_fnc_taskSetDescription;

                [{(bomb distance lure < 10) && (({alive _x} count crew bomb) isEqualTo 0)}, 1] call LCX_fnc_awaitTrue;
                ["prepareBomb", "SUCCEEDED", true] call BIS_fnc_taskSetState;

                // Quest: detonate bomb.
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
                    [{!alive bomb}, 1] call LCX_fnc_awaitTrue;
                    ["detonateBomb", "SUCCEEDED", true] call BIS_fnc_taskSetState;
                    sleep 10;
                };
            };
        };
    };
};
