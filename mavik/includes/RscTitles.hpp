#include "hud_defines.hpp"

class ctrlStaticPicture;
class ctrlStructuredText;
class ctrlControlsGroupNoScrollBars;
class RscMapControl;

class Mavic_HudPicture: ctrlStaticPicture
{
	idc = -1;
};
class Mavic_HudText: ctrlStructuredText
{
	idc = -1;
	class Attributes
	{
		font = "Mavic_RobotoMedium";
		align = "left";
		shadow = 2;
		shadowColor = "#47000000";
	};
};
class Mavic_HudTextCentre: Mavic_HudText
{
	class Attributes: Attributes
	{
		align = "center";
	};
};
class Mavic_HudValue: Mavic_HudText
{
	class Attributes: Attributes
	{
		font = "Mavic_RobotoBold";
	};
};
class Mavic_HudLabel: Mavic_HudText
{
	class Attributes: Attributes
	{
		font = "Mavic_Roboto";
	};
};

class RscTitles
{
	class Mavic_Interface
	{
		idd = -1;
		duration = 1e10;
		fadeIn = 0;
		fadeOut = 0;
		// drawn once here so the HUD is filled before its first frame
		onLoad = "uiNamespace setVariable ['DB_mavic_hud', _this # 0]; call mavic_fnc_drawHud";

		class controlsBackground
		{
			class ShadeTop: Mavic_HudPicture
			{
				text = "\mavik\interface\hud\shade_top_ca.paa";
				x = safeZoneX;
				y = HUD_T(0);
				w = safeZoneW;
				h = HUD_U(13);
			};
			class Grid: Mavic_HudPicture
			{
				idc = IDC_HUD_GRID;
				text = "\mavik\interface\hud\reticle_grid_ca.paa";
				x = safeZoneX;
				y = safeZoneY;
				w = safeZoneW;
				h = safeZoneH;
				show = 0;
			};
			class Vignette: Grid
			{
				idc = -1;
				onLoad = "uiNamespace setVariable ['DB_gradient_control', _this # 0]";
				text = "\mavik\interface\hud\vignette_ca.paa";
			};
		};

		class controls
		{
			class Back: Mavic_HudPicture
			{
				text = "\mavik\interface\hud\back_ca.paa";
				x = HUD_L(3.28);
				y = HUD_T(3.37);
				w = HUD_W(6.6);
				h = HUD_U(6.6);
			};
			class Mode: Mavic_HudText
			{
				idc = IDC_HUD_MODE;
				x = HUD_L(17.78) - HUD_TEXT_INSET;
				y = HUD_ON_BASE(HUD_T(8.33), 4.44);
				w = HUD_W(24);
				h = HUD_EM(4.44);
				size = HUD_EM(4.44);
			};
			class Divider: Mavic_HudPicture
			{
				text = "#(argb,8,8,3)color(1,1,1,1)";
				colorText[] = {1, 1, 1, 0.45};
				x = HUD_L(38.06);
				y = HUD_ROW_TOP - HUD_U(2.3);
				w = HUD_W(0.16);
				h = HUD_U(4.6);
			};
			class Status: Mode
			{
				idc = IDC_HUD_STATUS;
				x = HUD_L(42.38) - HUD_TEXT_INSET;
				w = HUD_W(60);
			};

			class Battery: Mavic_HudPicture
			{
				idc = IDC_HUD_BATTERY;
				text = "\mavik\interface\hud\battery_100_ca.paa";
				x = HUD_R(68.72);
				y = HUD_T(2.67);
				w = HUD_W(8);
				h = HUD_U(8);
			};
			class BatteryText: Mavic_HudTextCentre
			{
				idc = IDC_HUD_BATTERY_TEXT;
				x = HUD_R(70.72);
				y = HUD_ON_BASE(HUD_T(7.78), 3.33);
				w = HUD_W(12);
				h = HUD_EM(3.33);
				size = HUD_EM(3.33);
			};
			class FlightTime: Mode
			{
				idc = IDC_HUD_FLIGHT_TIME;
				x = HUD_R(59.72) - HUD_TEXT_INSET;
				w = HUD_W(22);
			};
			class Signal: Mavic_HudPicture
			{
				idc = IDC_HUD_SIGNAL;
				text = "\mavik\interface\hud\signal_5_ca.paa";
				x = HUD_R(45.71);
				y = HUD_T(4.91);
				w = HUD_W(7);
				h = HUD_U(3.5);
			};
			class Vision: Mavic_HudPicture
			{
				text = "\mavik\interface\hud\vision_ca.paa";
				x = HUD_R(37.39);
				y = HUD_T(2.96);
				w = HUD_W(7.4);
				h = HUD_U(7.4);
			};
			class Gps: Mavic_HudPicture
			{
				text = "\mavik\interface\hud\gps_ca.paa";
				x = HUD_R(27.77);
				y = HUD_T(3.89);
				w = HUD_W(5);
				h = HUD_U(5);
			};
			class GpsText: Mavic_HudText
			{
				idc = IDC_HUD_GPS_TEXT;
				x = HUD_R(22.78) - HUD_TEXT_INSET;
				y = HUD_ON_BASE(HUD_T(8.06), 3.33);
				w = HUD_W(12);
				h = HUD_EM(3.33);
				size = HUD_EM(3.33);
			};
			class Dots: Mavic_HudPicture
			{
				text = "\mavik\interface\hud\dots_ca.paa";
				x = HUD_R(HUD_COL_RIGHT + 3);
				y = HUD_T(3.67);
				w = HUD_W(6);
				h = HUD_U(6);
			};

			class Banner: Mavic_HudPicture
			{
				idc = IDC_HUD_BANNER;
				text = "\mavik\interface\hud\banner_ca.paa";
				x = HUD_MIDX - HUD_W(30);
				y = HUD_T(11.5);
				w = HUD_W(60);
				h = HUD_U(4);
				show = 0;
			};
			class BannerText: Mavic_HudTextCentre
			{
				idc = IDC_HUD_BANNER_TEXT;
				x = HUD_MIDX - HUD_W(45);
				y = HUD_ON_CENTRE(HUD_T(13.5), 2.8);
				w = HUD_W(90);
				h = HUD_EM(2.8);
				size = HUD_EM(2.8);
				show = 0;
			};

			#define GRID_W(num) ((num) * (pixelGridNoUIScale * pixelW * 2))
			#define GRID_H(num) ((num) * (pixelGridNoUIScale * pixelH * 2))
			class DetachGrenade: ctrlControlsGroupNoScrollBars
			{
				fade = 1;
				onLoad = "uiNamespace setVariable ['DB_DetachGrenade_group', _this # 0]";
				x = 0.5 - GRID_W(11) / 2;
				y = 0.5 - GRID_H(6) / 2;
				w = GRID_W(11);
				h = GRID_H(6);

				class controls
				{
					class Background: ctrlStaticPicture
					{
						text = "\mavik\interface\detach\big.paa";
						x = 0;
						y = 0;
						w = GRID_W(11);
						h = GRID_H(6);
					};
					class Text: ctrlStructuredText
					{
						class Attributes
						{
							align = "center";
							font = "PuristaMedium";
						};
						onLoad = "uiNamespace setVariable ['DB_DetachGrenade_text', _this # 0]";
						size = GRID_H(0.9);
						text = "$STR_Mavic_HUD_dropMessage";
						x = 0;
						y = GRID_H(6) - GRID_H(1) - GRID_H(0.9);
						w = GRID_W(11);
						h = GRID_H(1);
					};
				};
			};

			class Waypoint: Mavic_HudPicture
			{
				text = "\mavik\interface\hud\waypoint_ca.paa";
				x = HUD_L(3.3);
				y = HUD_M(38.66);
				w = HUD_W(6.6);
				h = HUD_U(6.6);
			};
			class Takeoff: Mavic_HudPicture
			{
				idc = IDC_HUD_TAKEOFF;
				text = "\mavik\interface\hud\takeoff_ca.paa";
				x = HUD_L(3.08);
				y = HUD_M(53.58);
				w = HUD_W(7.4);
				h = HUD_U(7.4);
			};
			class GimbalScale: Mavic_HudPicture
			{
				idc = IDC_HUD_GIMBAL_SCALE;
				text = "\mavik\interface\hud\gimbal_scale_ca.paa";
				x = HUD_L(13);
				y = HUD_GIMBAL_Y;
				w = HUD_W(1.4);
				h = HUD_GIMBAL_H;
				fade = 1;
			};
			class GimbalMarker: GimbalScale
			{
				idc = IDC_HUD_GIMBAL_MARKER;
				text = "\mavik\interface\hud\gimbal_marker_ca.paa";
				h = HUD_U(1.4);
			};
			class GimbalText: Mavic_HudText
			{
				idc = IDC_HUD_GIMBAL_TEXT;
				x = HUD_L(15);
				y = HUD_GIMBAL_Y;
				w = HUD_W(10);
				h = HUD_EM(2.6);
				size = HUD_EM(2.6);
				fade = 1;
			};

			class ModeIcon: Mavic_HudPicture
			{
				text = "\mavik\interface\hud\mode_video_ca.paa";
				x = HUD_R(HUD_COL_RIGHT + 3.4);
				y = HUD_M(27.71);
				w = HUD_W(6.8);
				h = HUD_U(6.8);
			};
			class Shutter: Mavic_HudPicture
			{
				text = "\mavik\interface\hud\shutter_video_ca.paa";
				x = HUD_R(HUD_COL_RIGHT + 6.5);
				y = HUD_M(43.5);
				w = HUD_W(13);
				h = HUD_U(13);
			};
			class Playback: ModeIcon
			{
				text = "\mavik\interface\hud\playback_ca.paa";
				y = HUD_M(65.49);
			};
			class ZoomPill: Mavic_HudPicture
			{
				text = "\mavik\interface\hud\zoom_pill_ca.paa";
				x = HUD_R(HUD_COL_ZOOM + 4.365);
				y = HUD_M(26.59);
				w = HUD_W(8.73);
				h = HUD_U(27.54);
			};
			// sized from script, see fn_drawHud
			class ZoomDot7: Mavic_HudPicture
			{
				idc = IDC_HUD_ZOOM_DOT_7;
				text = "\mavik\interface\hud\disc_ca.paa";
				colorText[] = {1, 1, 1, 0.45};
				x = HUD_R(HUD_COL_ZOOM + 2.925);
				y = HUD_M(31.02 - 2.925);
				w = HUD_W(5.85);
				h = HUD_U(5.85);
			};
			class ZoomDot3: ZoomDot7
			{
				idc = IDC_HUD_ZOOM_DOT_3;
				y = HUD_M(40.58 - 2.925);
			};
			class ZoomDot1: ZoomDot7
			{
				idc = IDC_HUD_ZOOM_DOT_1;
				y = HUD_M(50.14 - 2.925);
			};
			class Zoom7: Mavic_HudTextCentre
			{
				idc = IDC_HUD_ZOOM_7;
				x = HUD_R(HUD_COL_ZOOM + 6);
				y = HUD_ON_CENTRE(HUD_M(31.02), 3.3);
				w = HUD_W(12);
				h = HUD_EM(3.3);
				size = HUD_EM(3.3);
			};
			class Zoom3: Zoom7
			{
				idc = IDC_HUD_ZOOM_3;
				y = HUD_ON_CENTRE(HUD_M(40.58), 3.3);
			};
			class Zoom1: Zoom7
			{
				idc = IDC_HUD_ZOOM_1;
				y = HUD_ON_CENTRE(HUD_M(50.14), 3.3);
			};
			class AfDisc: ZoomDot7
			{
				idc = -1;
				colorText[] = {1, 1, 1, 0.32};
				x = HUD_R(HUD_COL_ZOOM + 4.465);
				y = HUD_M(59.63 - 4.465);
				w = HUD_W(8.93);
				h = HUD_U(8.93);
			};
			class Af: Zoom7
			{
				idc = IDC_HUD_AF;
				y = HUD_ON_CENTRE(HUD_M(59.63), 3.61);
				h = HUD_EM(3.61);
				size = HUD_EM(3.61);
			};

			class Reticle: Mavic_HudPicture
			{
				idc = IDC_HUD_RETICLE;
				text = "\mavik\interface\hud\reticle_point_ca.paa";
				x = HUD_MIDX - HUD_W(3);
				y = HUD_MIDY - HUD_U(3);
				w = HUD_W(6);
				h = HUD_U(6);
			};

			// the crosshairs of the earlier Improved HUD, at their own size
			class ReticleOld: Mavic_HudPicture
			{
				idc = IDC_HUD_RETICLE_OLD;
				text = "\mavik\interface\main\kross_x.paa";
				x = 0.5 - GRID_W(5) / 2;
				y = 0.5 - GRID_H(5) / 2;
				w = GRID_W(5);
				h = GRID_H(5);
				show = 0;
			};

			class NavPanel: Mavic_HudPicture
			{
				idc = IDC_HUD_NAV_PANEL;
				text = "\mavik\interface\hud\nav_panel_ca.paa";
				x = HUD_NAV_X;
				y = HUD_NAV_Y;
				w = HUD_W(HUD_NAV_SIZE);
				h = HUD_U(HUD_NAV_SIZE);
			};
			class NavDisc: Mavic_HudPicture
			{
				idc = IDC_HUD_NAV_DISC;
				text = "\mavik\interface\hud\nav_disc_4_ca.paa";
				x = HUD_NAV_CX - HUD_W(11.3);
				y = HUD_NAV_CY - HUD_U(11.3);
				w = HUD_W(22.6);
				h = HUD_U(22.6);
			};
			class NavRings: NavDisc
			{
				idc = IDC_HUD_NAV_RINGS;
				text = "\mavik\interface\hud\nav_rings_ca.paa";
			};
			class NavCompass: NavDisc
			{
				idc = IDC_HUD_NAV_COMPASS;
				text = "\mavik\interface\hud\nav_compass_ca.paa";
			};
			class NavFov: Mavic_HudPicture
			{
				idc = IDC_HUD_NAV_FOV;
				text = "\mavik\interface\hud\nav_fov_ca.paa";
				x = HUD_NAV_CX - HUD_W(6);
				y = HUD_NAV_CY - HUD_U(6);
				w = HUD_W(12);
				h = HUD_U(12);
			};
			class NavHome: Mavic_HudPicture
			{
				idc = IDC_HUD_NAV_HOME;
				text = "\mavik\interface\hud\nav_home_ca.paa";
				x = HUD_NAV_CX;
				y = HUD_NAV_CY;
				w = HUD_W(3.4);
				h = HUD_U(3.4);
			};
			class NavPilot: NavHome
			{
				idc = IDC_HUD_NAV_PILOT;
				text = "\mavik\interface\hud\nav_pilot_ca.paa";
			};
			class NavDrone: Mavic_HudPicture
			{
				idc = IDC_HUD_NAV_DRONE;
				text = "\mavik\interface\hud\nav_drone_ca.paa";
				x = HUD_NAV_CX - HUD_W(2.1);
				y = HUD_NAV_CY - HUD_U(2.1);
				w = HUD_W(4.2);
				h = HUD_U(4.2);
			};

			class Minimap: RscMapControl
			{
				idc = IDC_HUD_MAP;
				onLoad = "(_this # 0) ctrlAddEventHandler ['Draw', { _this call mavic_fnc_drawMinimap }]";
				x = HUD_NAV_X;
				y = HUD_NAV_Y;
				w = HUD_W(HUD_MAP_WIDTH);
				h = HUD_U(HUD_NAV_SIZE);
				show = 0;
				showMarkers = 0;
				maxSatelliteAlpha = 1;
				alphaFadeStartScale = 10;
				alphaFadeEndScale = 10;
				colorBackground[] = {0.12, 0.14, 0.12, 1};
				colorOutside[] = {0.06, 0.07, 0.06, 1};
				colorSea[] = {0.2, 0.35, 0.5, 0.35};
				colorForest[] = {0, 0, 0, 0};
				colorRocks[] = {0, 0, 0, 0};
				colorLevels[] = {0, 0, 0, 0};
				colorMainCountlines[] = {0, 0, 0, 0};
				colorCountlines[] = {0, 0, 0, 0};
				colorMainCountlinesWater[] = {0, 0, 0, 0};
				colorCountlinesWater[] = {0, 0, 0, 0};
				colorGrid[] = {0, 0, 0, 0};
				colorGridMap[] = {0, 0, 0, 0};
				colorTracks[] = {0, 0, 0, 0};
				colorTracksFill[] = {0.9, 0.85, 0.75, 0.25};
				colorTrails[] = {0, 0, 0, 0};
				colorTrailsFill[] = {0, 0, 0, 0};
				colorRoads[] = {0, 0, 0, 0};
				colorRoadsFill[] = {1, 1, 1, 0.35};
				colorMainRoads[] = {0, 0, 0, 0};
				colorMainRoadsFill[] = {1, 0.85, 0.55, 0.5};
				colorPowerLines[] = {0, 0, 0, 0};
				colorRailWay[] = {0, 0, 0, 0};

				class Tree
				{
					icon = "\A3\ui_f\data\map\mapcontrol\bush_ca.paa";
					color[] = {0, 0, 0, 0};
					size = 12;
					importance = "0.9 * 16 * 0.05";
					coefMin = 0.25;
					coefMax = 4;
				};
				class SmallTree: Tree {};
				class Bush: Tree {};
				class Rock: Tree {};
				class busstop: Tree {};
				class fuelstation: Tree {};
				class hospital: Tree {};
				class church: Tree {};
				class lighthouse: Tree {};
				class power: Tree {};
				class powersolar: Tree {};
				class powerwave: Tree {};
				class powerwind: Tree {};
				class quay: Tree {};
				class transmitter: Tree {};
				class watertower: Tree {};
				class Cross: Tree {};
				class Chapel: Tree {};
				class Shipwreck: Tree {};
				class Bunker: Tree {};
				class Fortress: Tree {};
				class Fountain: Tree {};
				class Ruin: Tree {};
				class Stack: Tree {};
				class Tourism: Tree {};
				class ViewTower: Tree {};
			};
			class MapFrame: Mavic_HudPicture
			{
				idc = IDC_HUD_MAP_FRAME;
				text = "\mavik\interface\hud\map_frame_ca.paa";
				x = HUD_NAV_X;
				y = HUD_NAV_Y;
				w = HUD_W(HUD_MAP_WIDTH);
				h = HUD_U(HUD_NAV_SIZE);
				show = 0;
			};

			// moved from script with the panel, see fn_drawNav
			class TeleVS: Mavic_HudText
			{
				idc = IDC_HUD_TELE_VS;
				x = HUD_L(2.4 + HUD_NAV_SIZE + HUD_TELE_GAP + HUD_TELE_NUMBER) - HUD_TEXT_INSET;
				y = HUD_ON_BASE(HUD_BASE_TELE_SMALL, 3.88);
				w = HUD_W(20);
				h = HUD_EM(3.88);
				size = HUD_EM(3.88);
			};
			class TeleHS: TeleVS
			{
				idc = IDC_HUD_TELE_HS;
				x = HUD_L(2.4 + HUD_NAV_SIZE + HUD_TELE_GAP + HUD_TELE_D + HUD_TELE_NUMBER_D) - HUD_TEXT_INSET;
			};
			class TeleH: Mavic_HudValue
			{
				idc = IDC_HUD_TELE_H;
				x = HUD_L(2.4 + HUD_NAV_SIZE + HUD_TELE_GAP) - HUD_TEXT_INSET;
				y = HUD_ON_BASE(HUD_BASE_TELE, 4.71);
				w = HUD_W(26);
				h = HUD_EM(4.71);
				size = HUD_EM(4.71);
			};
			class TeleD: TeleH
			{
				idc = IDC_HUD_TELE_D;
				x = HUD_L(2.4 + HUD_NAV_SIZE + HUD_TELE_GAP + HUD_TELE_D) - HUD_TEXT_INSET;
			};

			class StorageLabel: Mavic_HudLabel
			{
				idc = IDC_HUD_STORAGE_LABEL;
				x = HUD_R(56.22) - HUD_TEXT_INSET;
				y = HUD_ON_BASE(HUD_BASE_LABEL, 3.4);
				w = HUD_W(20);
				h = HUD_EM(3.4);
				size = HUD_EM(3.4);
			};
			class ResLabel: StorageLabel
			{
				idc = IDC_HUD_RES_LABEL;
				x = HUD_R(41.14) - HUD_TEXT_INSET;
			};
			class EvLabel: StorageLabel
			{
				idc = IDC_HUD_EV_LABEL;
				x = HUD_R(25.03) - HUD_TEXT_INSET;
				w = HUD_W(16);
			};
			class Storage: Mavic_HudValue
			{
				idc = IDC_HUD_STORAGE;
				x = HUD_R(56.22) - HUD_TEXT_INSET;
				y = HUD_ON_BASE(HUD_BASE_VALUE, 4.42);
				w = HUD_W(20);
				h = HUD_EM(4.42);
				size = HUD_EM(4.42);
			};
			class Res: Storage
			{
				idc = IDC_HUD_RES;
				x = HUD_R(41.14) - HUD_TEXT_INSET;
			};
			class Ev: Storage
			{
				idc = IDC_HUD_EV;
				x = HUD_R(25.03) - HUD_TEXT_INSET;
				w = HUD_W(16);
			};
			class StorageCard: Mavic_HudPicture
			{
				text = "\mavik\interface\hud\sd_ca.paa";
				x = HUD_R(60.43);
				y = HUD_B(5.46);
				w = HUD_W(4);
				h = HUD_U(4);
			};
			class CameraMode: Mavic_HudPicture
			{
				text = "\mavik\interface\hud\camera_auto_ca.paa";
				x = HUD_R(14.17);
				y = HUD_B(11.17);
				w = HUD_W(8);
				h = HUD_U(8);
			};

			// kept loaded: the game stops drawing the whole HUD while a picture new to it loads
			class KeepBattery0: Battery
			{
				idc = -1;
				colorText[] = {1, 1, 1, 0.003};
				text = "\mavik\interface\hud\battery_0_ca.paa";
			};
			class KeepBattery10: KeepBattery0 { text = "\mavik\interface\hud\battery_10_ca.paa"; };
			class KeepBattery20: KeepBattery0 { text = "\mavik\interface\hud\battery_20_ca.paa"; };
			class KeepBattery30: KeepBattery0 { text = "\mavik\interface\hud\battery_30_ca.paa"; };
			class KeepBattery40: KeepBattery0 { text = "\mavik\interface\hud\battery_40_ca.paa"; };
			class KeepBattery50: KeepBattery0 { text = "\mavik\interface\hud\battery_50_ca.paa"; };
			class KeepBattery60: KeepBattery0 { text = "\mavik\interface\hud\battery_60_ca.paa"; };
			class KeepBattery70: KeepBattery0 { text = "\mavik\interface\hud\battery_70_ca.paa"; };
			class KeepBattery80: KeepBattery0 { text = "\mavik\interface\hud\battery_80_ca.paa"; };
			class KeepBattery90: KeepBattery0 { text = "\mavik\interface\hud\battery_90_ca.paa"; };
			class KeepSignal0: Signal
			{
				idc = -1;
				colorText[] = {1, 1, 1, 0.003};
				text = "\mavik\interface\hud\signal_0_ca.paa";
			};
			class KeepSignal1: KeepSignal0 { text = "\mavik\interface\hud\signal_1_ca.paa"; };
			class KeepSignal2: KeepSignal0 { text = "\mavik\interface\hud\signal_2_ca.paa"; };
			class KeepSignal3: KeepSignal0 { text = "\mavik\interface\hud\signal_3_ca.paa"; };
			class KeepSignal4: KeepSignal0 { text = "\mavik\interface\hud\signal_4_ca.paa"; };
			class KeepRth: Takeoff
			{
				idc = -1;
				colorText[] = {1, 1, 1, 0.003};
				text = "\mavik\interface\hud\rth_ca.paa";
			};
			class KeepCross: Reticle
			{
				idc = -1;
				colorText[] = {1, 1, 1, 0.003};
				text = "\mavik\interface\hud\reticle_cross_ca.paa";
			};
			class KeepBanner: Banner
			{
				idc = -1;
				colorText[] = {1, 1, 1, 0.003};
				show = 1;
			};
			class KeepDisc0: NavDisc
			{
				idc = -1;
				colorText[] = {1, 1, 1, 0.003};
				text = "\mavik\interface\hud\nav_disc_0_ca.paa";
			};
			class KeepDisc1: KeepDisc0 { text = "\mavik\interface\hud\nav_disc_1_ca.paa"; };
			class KeepDisc2: KeepDisc0 { text = "\mavik\interface\hud\nav_disc_2_ca.paa"; };
			class KeepDisc3: KeepDisc0 { text = "\mavik\interface\hud\nav_disc_3_ca.paa"; };
			class KeepDisc5: KeepDisc0 { text = "\mavik\interface\hud\nav_disc_5_ca.paa"; };
			class KeepDisc6: KeepDisc0 { text = "\mavik\interface\hud\nav_disc_6_ca.paa"; };
			class KeepDisc7: KeepDisc0 { text = "\mavik\interface\hud\nav_disc_7_ca.paa"; };
			class KeepDisc8: KeepDisc0 { text = "\mavik\interface\hud\nav_disc_8_ca.paa"; };
			class KeepOldBig: ReticleOld
			{
				idc = -1;
				colorText[] = {1, 1, 1, 0.003};
				text = "\mavik\interface\main\kross_big.paa";
				show = 1;
			};
		};
	};
};
