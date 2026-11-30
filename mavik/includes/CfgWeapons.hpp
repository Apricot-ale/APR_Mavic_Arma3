class CfgWeapons
{
    class CBA_MiscItem;
    class CBA_MiscItem_ItemInfo;
	class ItemMavic: CBA_MiscItem
	{
		author = "$STR_Mavic_Author";
		scope = 1;
		displayName = "Item Mavic (Wpn) Base";
		picture = "\mavik\interface\ui\mavic_icon_e_ca.paa";
		model = "\mavik\mavik3.p3d";
		descriptionShort = "$STR_Mavic_Item_Mavic3_description";
		ACE_asItem = 1;
		class ItemInfo: CBA_MiscItem_ItemInfo
		{
			mass = 20;
		};
	};
	class ItemMavic3: ItemMavic
	{
		scope = 2;
		displayName = "$STR_Mavic_Item_Mavic3_displayName";
		descriptionShort = "$STR_Mavic_Item_Mavic3_description";
		picture = "\mavik\interface\ui\mavic_icon_e_ca.paa";
	};
	class ItemMavic3T: ItemMavic
	{
		scope = 2;
		displayName = "$STR_Mavic_Item_Mavic3T_displayName";
		descriptionShort = "$STR_Mavic_Item_Mavic3T_description";
		picture = "\mavik\interface\ui\mavic_icon_t_ca.paa";
	};
	class ItemMavic3N: ItemMavic
	{
		scope = 2;
		displayName = "$STR_Mavic_Item_Mavic3N_displayName";
		descriptionShort = "$STR_Mavic_Item_Mavic3N_description";
		picture = "\mavik\interface\ui\mavic_icon_n_ca.paa";
	};
	class ItemMavic3X: ItemMavic
	{
		scope = 2;
		displayName = "$STR_Mavic_Item_Mavic3X_displayName";
		descriptionShort = "$STR_Mavic_Item_Mavic3X_description";
		picture = "\mavik\interface\ui\mavic_icon_x_ca.paa";
	};
};
