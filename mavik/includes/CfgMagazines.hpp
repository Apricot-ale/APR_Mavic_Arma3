class CfgMagazines
{
	class CA_Magazine;
	class Item_Mavic: CA_Magazine
	{
		scope = 1;
		author = "$STR_Mavic_Author";
		descriptionShort = "Item Mavic (Mag) Base";
		displayName = "$STR_Mavic_Item_Mavic3_Magazine_displayName";
		model = "\mavik\mavik3.p3d";
		picture = "\mavik\interface\ui\mavic_icon_e_ca.paa";
		mass = 20;
		count = 100;
		ammo = "FakeAmmo";
        ACE_asItem = 1;
	};
	class Item_Mavic3: Item_Mavic
	{
		scope = 1;
		descriptionShort = "$STR_Mavic_Item_Mavic3_description";
		displayName = "$STR_Mavic_Item_Mavic3_Magazine_displayName";
		picture = "\mavik\interface\ui\mavic_icon_e_ca.paa";
	};
	class Item_Mavic3T: Item_Mavic
	{
		scope = 1;
		descriptionShort = "$STR_Mavic_Item_Mavic3T_description";
		displayName = "$STR_Mavic_Item_Mavic3T_Magazine_displayName";
		picture = "\mavik\interface\ui\mavic_icon_t_ca.paa";
	};
	class Item_Mavic3N: Item_Mavic
	{
		scope = 1;
		descriptionShort = "$STR_Mavic_Item_Mavic3N_description";
		displayName = "$STR_Mavic_Item_Mavic3N_Magazine_displayName";
		picture = "\mavik\interface\ui\mavic_icon_n_ca.paa";
	};
	class Item_Mavic3X: Item_Mavic
	{
		scope = 1;
		descriptionShort = "$STR_Mavic_Item_Mavic3X_description";
		displayName = "$STR_Mavic_Item_Mavic3X_Magazine_displayName";
		picture = "\mavik\interface\ui\mavic_icon_x_ca.paa";
	};
};
