// 1 unit = 1 % of the screen height, measured on the 16:9 DJI Fly view in the Mavic 3 manual
#define HUD_PX (((safeZoneH / pixelH) min (safeZoneW / pixelW * 9 / 16)) / 100)
#define HUD_U(n) ((n) * HUD_PX * pixelH)
#define HUD_W(n) ((n) * HUD_PX * pixelW)
#define HUD_L(n) (safeZoneX + HUD_W(n))
#define HUD_R(n) (safeZoneX + safeZoneW - HUD_W(n))
#define HUD_T(n) (safeZoneY + HUD_U(n))
#define HUD_B(n) (safeZoneY + safeZoneH - HUD_U(n))
#define HUD_MIDX (safeZoneX + safeZoneW / 2)
#define HUD_MIDY (safeZoneY + safeZoneH / 2)
#define HUD_M(n) (HUD_MIDY + HUD_U((n) - 50))

// Roboto: the baseline is 1.056 em below the control top, caps are 0.72 em high
#define HUD_EM(e) HUD_U((e) * 1.342)
#define HUD_ON_BASE(y, e) ((y) - HUD_U((e) * 1.056))
#define HUD_ON_CENTRE(y, e) ((y) - HUD_U((e) * 0.696))
// a text starts this far inside its control at any interface size
#define HUD_TEXT_INSET 0.0097

#define HUD_ROW_TOP HUD_T(6.67)
#define HUD_COL_LEFT 6.6
#define HUD_COL_RIGHT 10
#define HUD_COL_ZOOM 26.68
#define HUD_BASE_TELE_SMALL HUD_B(8.06)
#define HUD_BASE_TELE HUD_B(1.11)
#define HUD_BASE_LABEL HUD_B(8.12)
#define HUD_BASE_VALUE HUD_B(1.76)

#define HUD_NAV_SIZE 24
#define HUD_MAP_WIDTH 35
#define HUD_NAV_X HUD_L(2.4)
#define HUD_NAV_Y HUD_B(26.6)
#define HUD_NAV_CX (HUD_NAV_X + HUD_W(12))
#define HUD_NAV_CY (HUD_NAV_Y + HUD_U(12))
#define HUD_TELE_GAP 2.36
#define HUD_TELE_D 22.78
#define HUD_TELE_NUMBER 4.73
#define HUD_TELE_NUMBER_D 4.45

#define HUD_GIMBAL_Y (HUD_MIDY - HUD_U(12))
#define HUD_GIMBAL_H HUD_U(24)

#define IDC_HUD_STATUS 9101
#define IDC_HUD_MODE 9102
#define IDC_HUD_GPS_TEXT 9105
#define IDC_HUD_SIGNAL 9106
#define IDC_HUD_BATTERY 9107
#define IDC_HUD_BATTERY_TEXT 9108
#define IDC_HUD_FLIGHT_TIME 9109
#define IDC_HUD_BANNER 9110
#define IDC_HUD_BANNER_TEXT 9111
#define IDC_HUD_TAKEOFF 9120
#define IDC_HUD_ZOOM_7 9133
#define IDC_HUD_ZOOM_3 9134
#define IDC_HUD_ZOOM_1 9135
#define IDC_HUD_ZOOM_DOT_7 9136
#define IDC_HUD_ZOOM_DOT_3 9137
#define IDC_HUD_ZOOM_DOT_1 9138
#define IDC_HUD_AF 9139
#define IDC_HUD_RETICLE 9140
#define IDC_HUD_GRID 9141
#define IDC_HUD_GIMBAL_SCALE 9150
#define IDC_HUD_GIMBAL_MARKER 9151
#define IDC_HUD_GIMBAL_TEXT 9152
#define IDC_HUD_MAP 9160
#define IDC_HUD_MAP_FRAME 9161
#define IDC_HUD_NAV_PANEL 9162
#define IDC_HUD_NAV_DISC 9164
#define IDC_HUD_NAV_RINGS 9165
#define IDC_HUD_NAV_FOV 9166
#define IDC_HUD_NAV_DRONE 9167
#define IDC_HUD_NAV_HOME 9168
#define IDC_HUD_NAV_PILOT 9169
#define IDC_HUD_NAV_CUSTOMWP 9174
#define IDC_HUD_NAV_COMPASS 9190
#define IDC_HUD_TELE_H 9170
#define IDC_HUD_TELE_D 9171
#define IDC_HUD_TELE_VS 9172
#define IDC_HUD_TELE_HS 9173
#define IDC_HUD_STORAGE 9181
#define IDC_HUD_RES 9182
#define IDC_HUD_EV 9183
#define IDC_HUD_STORAGE_LABEL 9184
#define IDC_HUD_RES_LABEL 9185
#define IDC_HUD_EV_LABEL 9186
