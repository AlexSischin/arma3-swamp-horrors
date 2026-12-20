if !(["lab2", 1] call LCX_fnc_awaitSucceeded) exitWith {};

// Quest: find bomb truck.
private _searchAreaRadius = 500;
private _searchAreaBrush = "Border";
private _searchAreaColor = "Color1_FD_F";
private _searchAreaIcon = "loc_search";
private _searchAreaText = "Doomsday Truck";
private _bombSearchMarkers = [getPos bomb, _searchAreaRadius, _searchAreaBrush, _searchAreaColor, _searchAreaIcon, _searchAreaText] call LCX_fnc_createSearchAreaMarker;

[
    playerGroup,
    "findBomb",
    [
        "",
        "Find Doomsday Truck"
    ],
    getMarkerPos (_bombSearchMarkers # 0),
    "CREATED",
    100,
    true,
    "scout"
] call BIS_fnc_taskCreate;

if ([{_this distance bomb < 100}, 5, "findBomb"] call LCX_fnc_awaitTrueForAnySubject < 1) exitWith {};
if ([{_this distance bomb < 20}, 1, "findBomb"] call LCX_fnc_awaitTrueForAnySubject < 1) exitWith {};
["findBomb", "SUCCEEDED", true] call BIS_fnc_taskSetState;
