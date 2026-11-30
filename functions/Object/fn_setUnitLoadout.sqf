params ["_unit", "_class"];

removeAllItemsWithMagazines _unit;
removeAllAssignedItems _unit;
removeAllWeapons _unit;
removeBackpackGlobal _unit;
removeUniform _unit;
removeVest _unit;
removeHeadgear _unit;
removeGoggles _unit;
_unit setUnitLoadout _class;
