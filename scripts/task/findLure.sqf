if !(["lab2", 1] call LCX_fnc_awaitSucceeded) exitWith {};

// Quest: find lure.
private _searchAreaRadius = 500;
private _searchAreaBrush = "Border";
private _searchAreaColor = "Color1_FD_F";
private _searchAreaIcon = "loc_search";
private _searchAreaText = "Chemical Device";
private _deviceSearchMakrers = [getPos lure, _searchAreaRadius, _searchAreaBrush, _searchAreaColor, _searchAreaIcon, _searchAreaText] call LCX_fnc_createSearchAreaMarker;

[
    playerGroup,
    "findLure",
    [
        "",
        "Find Chemical Device"
    ],
    getMarkerPos (_deviceSearchMakrers # 0),
    "CREATED",
    100,
    true,
    "scout"
] call BIS_fnc_taskCreate;

if ([{_this distance lure < 100}, 5, "findLure"] call LCX_fnc_awaitTrueForAnySubject < 1) exitWith {};
if ([{_this distance lure < 20}, 1, "findLure"] call LCX_fnc_awaitTrueForAnySubject < 1) exitWith {};
["findLure", "SUCCEEDED", true] call BIS_fnc_taskSetState;
