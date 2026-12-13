// Global variables
blackZoneArray = ["side_right", "side_left", "side_top", "side_bottom"];
islandArray = ["island_1", "island_2"];

// Spawn objects.
call compile preprocessFileLineNumbers "scripts\lure.sqf";
call compile preprocessFileLineNumbers "scripts\bombTruck.sqf";
call compile preprocessFileLineNumbers "scripts\cargoTruck.sqf";
call compile preprocessFileLineNumbers "scripts\minefield.sqf";

// Mission tasks
call compile preprocessFileLineNumbers "scripts\mission.sqf";

// Spawn monsters.
execVM "scripts\runMonsterBoomers.sqf";
// execVM "scripts\runMonsterLeapers.sqf";
execVM "scripts\runMonsterCorrupted.sqf";
execVM "scripts\runMonsterRussians.sqf";
execVM "scripts\runMonsterBosses.sqf";

// Spawn Russians.
execVM "scripts\runRussians.sqf";

// Set mission params.
setTimeMultiplier 24;
call LCX_fnc_enableMagazineRepack;
