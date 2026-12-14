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
    [{_this inArea "lab_1_area"}, 5] call LCX_fnc_awaitTrueForAnySubject;
    [{_this distance lab1 < 20}, 1] call LCX_fnc_awaitTrueForAnySubject;
    ["lab1", lab1] call BIS_fnc_taskSetDestination;
    ["lab1", "search"] call BIS_fnc_taskSetType;

    [{_this distance lab1Intel < 3}, 0.5] call LCX_fnc_awaitTrueForAnySubject;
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
        [{_this inArea "lab_2_area"}, 5] call LCX_fnc_awaitTrueForAnySubject;
        [{_this distance lab2 < 15}, 1] call LCX_fnc_awaitTrueForAnySubject;
        ["lab2", lab2] call BIS_fnc_taskSetDestination;
        ["lab2", "search"] call BIS_fnc_taskSetType;

        [{_this distance lab2Intel < 3}, 0.5] call LCX_fnc_awaitTrueForAnySubject;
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
                "Find Doomsday Truck"
            ],
            getMarkerPos (_bombSearchMarkers # 0),
            "ASSIGNED",
            100,
            true,
            "scout"
        ] call BIS_fnc_taskCreate;
        spawn {

            [{_this distance bomb < 100}, 5] call LCX_fnc_awaitTrueForAnySubject;
            [{_this distance bomb < 20}, 1] call LCX_fnc_awaitTrueForAnySubject;
            ["findBomb", "SUCCEEDED", true] call BIS_fnc_taskSetState;
        };

        // Quest: find lure.
        [
            playerGroup,
            "findLure",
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
            [{_this distance lure < 100}, 5] call LCX_fnc_awaitTrueForAnySubject;
            [{_this distance lure < 20}, 1] call LCX_fnc_awaitTrueForAnySubject;
            ["findLure", "SUCCEEDED", true] call BIS_fnc_taskSetState;
        };

        // Quest: request airdrop.
        execVM "scripts\airdropSupply.sqf";
        [
            playerGroup,
            "airdrop",
            [
                "",
                "Request explosives"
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

        // Quest: move bomb and lure close to each other.
        [{"findLure" call BIS_fnc_taskCompleted}, 1] call LCX_fnc_awaitTrue;
        [{"findBomb" call BIS_fnc_taskCompleted}, 1] call LCX_fnc_awaitTrue;
        spawn {
            [
                playerGroup,
                "prepareBomb",
                [
                    "",
                    "Bring together Doomsday Truck and Chemical Device"
                ],
                objNull,
                "ASSIGNED",
                100,
                true,
                "scout"
            ] call BIS_fnc_taskCreate;
            spawn {
                [{bomb distance lure < 20}, 1] call LCX_fnc_awaitTrue;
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

                    // Quest: exfiltrate.
                    [
                        playerGroup,
                        "exfiltrate",
                        [
                            "",
                            "Exfiltrate"
                        ],
                        getMarkerPos "exfiltration_zone",
                        "ASSIGNED",
                        100,
                        true,
                        "exit"
                    ] call BIS_fnc_taskCreate;
                    spawn {
                        [{_this inArea "exfiltration_zone"}, 3] call LCX_fnc_awaitTrueForAllSubjects;
                        ["exfiltrate", "SUCCEEDED", true] call BIS_fnc_taskSetState;
                        ["success", true, true] remoteExec ["BIS_fnc_endMission", 0, true];
                    };
                };
            };
        };
    };
};

spawn {
    private _lureOutcome = [[{!alive lure}, {isNull lure}], 5] call LCX_fnc_awaitTrueForAny;
    private _chemicalsReleased = _lureOutcome # 0;

    if !(_chemicalsReleased) exitWith {};

    [playerGroup] call LCX_fnc_setStateForGroupTasks;

    // Quest: evacuate.
    [
        playerGroup,
        "evacuate",
        [
            "",
            "Evacuate"
        ],
        getMarkerPos "exfiltration_zone",
        "ASSIGNED",
        100,
        true,
        "exit"
    ] call BIS_fnc_taskCreate;
    spawn {
        [{_this inArea "exfiltration_zone"}, 5] call LCX_fnc_awaitTrueForAllSubjects;
        ["evacuate", "SUCCEEDED", true] call BIS_fnc_taskSetState;
        ["abort", true, true] remoteExec ["BIS_fnc_endMission", 0, true];
    };
};
