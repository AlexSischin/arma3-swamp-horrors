if !(["lab2", 1] call LCX_fnc_awaitSucceeded) exitWith {};

// Quest: request explosives via airdrop.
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

if ([{(!isNil "LCX_airdropUsed") && {LCX_airdropUsed}}, 5, "airdrop"] call LCX_fnc_awaitTrue < 1) exitWith {};
["airdrop", "SUCCEEDED", true] call BIS_fnc_taskSetState;
