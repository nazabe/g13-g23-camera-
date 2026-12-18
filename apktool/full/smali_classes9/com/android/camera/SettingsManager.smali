.class public Lcom/android/camera/SettingsManager;
.super Ljava/lang/Object;
.source "SettingsManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/SettingsManager$Listener;,
        Lcom/android/camera/SettingsManager$SettingState;,
        Lcom/android/camera/SettingsManager$Values;
    }
.end annotation


# static fields
.field public static final HEIF_FORMAT:I = 0x1

.field public static final JPEG_FORMAT:I = 0x0

.field public static final KEMENG_FUNC_KEY:Ljava/lang/String; = "kemeng_function_setting"

.field public static final KEY_20M_BACK:Ljava/lang/String; = "pref_camera2_20M_back_key"

.field public static final KEY_20M_FRONT:Ljava/lang/String; = "pref_camera2_20M_front_key"

.field public static final KEY_48M:Ljava/lang/String; = "pref_camera2_48M_key"

.field public static final KEY_AEC_ADRC_GAIN:Ljava/lang/String; = "pref_camera2_aec_adrc_gain"

.field public static final KEY_AEC_DARK_BOOST_GAIN:Ljava/lang/String; = "pref_camera2_aec_dark_boost_gain"

.field public static final KEY_AEC_LUX_INDEX:Ljava/lang/String; = "pref_camera2_aec_lux_index"

.field public static final KEY_AEC_SENSITIVITY_0:Ljava/lang/String; = "pref_camera2_aec_sensitivity_0"

.field public static final KEY_AEC_SENSITIVITY_1:Ljava/lang/String; = "pref_camera2_aec_sensitivity_1"

.field public static final KEY_AEC_SENSITIVITY_2:Ljava/lang/String; = "pref_camera2_aec_sensitivity_2"

.field public static final KEY_AF_MODE:Ljava/lang/String; = "pref_camera2_afmode_key"

.field public static final KEY_ANTI_BANDING_LEVEL:Ljava/lang/String; = "pref_camera2_anti_banding_level_key"

.field public static final KEY_AUDIO_ENCODER:Ljava/lang/String; = "pref_camera2_audioencoder_key"

.field public static final KEY_AUTO_HDR:Ljava/lang/String; = "pref_camera2_auto_hdr_key"

.field public static final KEY_AUTO_NIGHT_SCENE:Ljava/lang/String; = "pref_camera2_auto_night_scene_key"

.field public static final KEY_AWB_BAGIN_VALUE:Ljava/lang/String; = "pref_camera2_awb_cct_bgain_key"

.field public static final KEY_AWB_CCT_VALUE:Ljava/lang/String; = "pref_camera2_awb_cct_key"

.field public static final KEY_AWB_DECISION_AFTER_TC_0:Ljava/lang/String; = "pref_camera2_awb_decision_after_tc_0"

.field public static final KEY_AWB_DECISION_AFTER_TC_1:Ljava/lang/String; = "pref_camera2_awb_decision_after_tc_1"

.field public static final KEY_AWB_GAGIN_VALUE:Ljava/lang/String; = "pref_camera2_awb_cct_ggain_key"

.field public static final KEY_AWB_RAGIN_VALUE:Ljava/lang/String; = "pref_camera2_awb_cct_rgain_key"

.field public static final KEY_BEAUTY_CHANGE:Ljava/lang/String; = "pref_camera2_beauty_change_key"

.field public static final KEY_BEAUTY_SKIN:Ljava/lang/String; = "pref_camera2_beauty_skin_key"

.field public static final KEY_BOKEH_BEAUTY:Ljava/lang/String; = "pref_camera2_bokeh_beauty_key"

.field public static final KEY_BSGC_DETECTION:Ljava/lang/String; = "pref_camera2_bsgc_key"

.field public static final KEY_CAMERA_ID:Ljava/lang/String; = "pref_camera2_id_key"

.field public static final KEY_CAMERA_SAVEPATH:Ljava/lang/String; = "pref_camera2_savepath_key"

.field public static final KEY_CAPTURE_MFNR_VALUE:Ljava/lang/String; = "pref_camera2_capture_mfnr_key"

.field public static final KEY_CAPTURE_MFSR_VALUE:Ljava/lang/String; = "pref_camera2_capture_mfsr_key"

.field public static final KEY_CLEARSIGHT:Ljava/lang/String; = "pref_camera2_clearsight_key"

.field public static final KEY_COLOR_EFFECT:Ljava/lang/String; = "pref_camera2_coloreffect_key"

.field public static final KEY_DEEPPORTRAIT_VALUE:Ljava/lang/String; = "pref_camera2_deepportrait_key"

.field public static final KEY_DEVELOPER_MENU:Ljava/lang/String; = "pref_camera2_developer_menu_key"

.field public static final KEY_DIS:Ljava/lang/String; = "pref_camera2_dis_key"

.field public static final KEY_DUALVIEW_CAMERASWAP:Ljava/lang/String; = "pref_camera2_dualview_cameraswap_key"

.field public static final KEY_DUALVIEW_LAYOUTSWAP:Ljava/lang/String; = "pref_camera2_dualview_layoutswap_key"

.field public static final KEY_DUALVIEW_PIPSWAP:Ljava/lang/String; = "pref_camera2_dualview_pipswap_key"

.field public static final KEY_EIS_VALUE:Ljava/lang/String; = "pref_camera2_eis_key"

.field public static final KEY_ENLARGE_EYE:Ljava/lang/String; = "pref_camera2_enlarge_eye_key"

.field public static final KEY_EXPOSURE:Ljava/lang/String; = "pref_camera2_exposure_key"

.field public static final KEY_EXPOSURE_METERING_MODE:Ljava/lang/String; = "pref_camera2_exposure_metering_key"

.field public static final KEY_FACE_DETECTION:Ljava/lang/String; = "pref_camera2_facedetection_key"

.field public static final KEY_FILTER_MODE:Ljava/lang/String; = "pref_camera2_filter_mode_key"

.field public static final KEY_FILTER_MODE_BAR_SHOW:Ljava/lang/String; = "pref_camera2_filter_mode_bar_show_key"

.field public static final KEY_FIRST_CHECK_SAVE_PATH:Ljava/lang/String; = "first_check_save_path"

.field public static final KEY_FIRST_PREVIEW_FRAME:Ljava/lang/String; = "pref_camera2_first_preview_frame_key"

.field public static final KEY_FIRST_SET_EXTERNAL_LENS:Ljava/lang/String; = "first_set_external_lens"

.field public static final KEY_FIRST_SET_EXTERNAL_LENS_VIDEO:Ljava/lang/String; = "first_set_external_lens_video"

.field public static final KEY_FIRST_SET_FINGER_FESTURE:Ljava/lang/String; = "first_set_finger_gesture"

.field public static final KEY_FIRST_SET_KEY_AI:Ljava/lang/String; = "first_set_key_ai"

.field public static final KEY_FIRST_SET_SAVE_PATH:Ljava/lang/String; = "first_set_save_path"

.field public static final KEY_FLASH_MODE:Ljava/lang/String; = "pref_camera2_flashmode_key"

.field public static final KEY_FLASH_MODE_BAR_SHOW:Ljava/lang/String; = "pref_camera2_flash_mode_bar_show_key"

.field public static final KEY_FLASH_MODE_LAST:Ljava/lang/String; = "pref_camera2_flashmode_key_last"

.field public static final KEY_FLASH_MODE_RECOVERY:Ljava/lang/String; = "pref_camera2_flashmode_key_recovery"

.field public static final KEY_FOCUS_DISTANCE:Ljava/lang/String; = "pref_camera2_focus_distance_key"

.field public static final KEY_FOCUS_MODE:Ljava/lang/String; = "pref_camera2_focusmode_key"

.field public static final KEY_FOVC_VALUE:Ljava/lang/String; = "pref_camera2_fovc_key"

.field public static final KEY_FRONT_BOKEN:Ljava/lang/String; = "pref_camera2_front_boken_key"

.field public static final KEY_FRONT_BOKEN_STATE:Ljava/lang/String; = "pref_camera2_front_boken_state_key"

.field public static final KEY_FRONT_BOKEN_STATE_LAST:Ljava/lang/String; = "pref_camera2_front_boken_state_last_key"

.field public static final KEY_FRONT_PICTURE_SIZE:Ljava/lang/String; = "pref_camera2_front_picturesize_key"

.field public static final KEY_GOOGLE_LENS_AVAILABLE:Ljava/lang/String; = "pref_camera2_google_lens_available_key"

.field public static final KEY_GRID:Ljava/lang/String; = "pref_camera2_grid_key"

.field public static final KEY_HDR:Ljava/lang/String; = "pref_camera2_hdr_key"

.field public static final KEY_HDR_MODE_BAR_SHOW:Ljava/lang/String; = "pref_camera2_hdr_mode_bar_show_key"

.field public static final KEY_INSTANT_AEC:Ljava/lang/String; = "pref_camera2_instant_aec_key"

.field public static final KEY_INTENT_MODULE_CAMERA_ID:Ljava/lang/String; = "pref_camera2_intent_id_key"

.field public static final KEY_INTENT_PHOTO_FLASH_MODE:Ljava/lang/String; = "pref_camera2_intentphoto_flashmode_key"

.field public static final KEY_INTENT_VIDEO_MODULE_CAMERA_ID:Ljava/lang/String; = "pref_camera2_intent_video_id_key"

.field public static final KEY_ISO:Ljava/lang/String; = "pref_camera2_iso_key"

.field public static final KEY_ISO_INDEX:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final KEY_JPEG_QUALITY:Ljava/lang/String; = "pref_camera2_jpegquality_key"

.field public static final KEY_KEEP_MODE:Ljava/lang/String; = "pref_camera2_keep_mode_key"

.field public static final KEY_LAST_MODE:Ljava/lang/String; = "pref_camera2_last_mode_key"

.field public static final KEY_LEVELER:Ljava/lang/String; = "pref_camera2_level_key"

.field public static final KEY_LONGSHOT:Ljava/lang/String; = "pref_camera2_longshot_key"

.field public static final KEY_MACRO_FLASH_MODE:Ljava/lang/String; = "pref_camera2_macro_flashmode_key"

.field public static final KEY_MAKEUP:Ljava/lang/String; = "pref_camera2_makeup_key"

.field public static final KEY_MANUAL_EV_PROGRESS_VALUE:Ljava/lang/String; = "pref_camera2_app_ev_progress_key"

.field public static final KEY_MANUAL_EV_VALUE:Ljava/lang/String; = "pref_camera2_app_ev_key"

.field public static final KEY_MANUAL_EXPOSURE:Ljava/lang/String; = "pref_camera2_manual_exp_key"

.field public static final KEY_MANUAL_EXPOSURE_VALUE:Ljava/lang/String; = "pref_camera2_manual_exposure_key"

.field public static final KEY_MANUAL_EXPTIME_PROGRESS_VALUE:Ljava/lang/String; = "pref_camera2_app_exptime_progress_key"

.field public static final KEY_MANUAL_EXPTIME_VALUE:Ljava/lang/String; = "pref_camera2_app_exptime_key"

.field public static final KEY_MANUAL_FOCUS_PROGRESS_VALUE:Ljava/lang/String; = "pref_camera2_app_focus_progress_key"

.field public static final KEY_MANUAL_FOCUS_VALUE:Ljava/lang/String; = "pref_camera2_app_focus_key"

.field public static final KEY_MANUAL_GAINS_VALUE:Ljava/lang/String; = "pref_camera2_manual_gains_key"

.field public static final KEY_MANUAL_ISO_PROGRESS_VALUE:Ljava/lang/String; = "pref_camera2_app_iso_progress_key"

.field public static final KEY_MANUAL_ISO_VALUE:Ljava/lang/String; = "pref_camera2_app_iso_key"

.field public static final KEY_MANUAL_WB:Ljava/lang/String; = "pref_camera2_manual_wb_key"

.field public static final KEY_MANUAL_WB_B_GAIN:Ljava/lang/String; = "pref_camera2_manual_wb_b_gain"

.field public static final KEY_MANUAL_WB_G_GAIN:Ljava/lang/String; = "pref_camera2_manual_wb_g_gain"

.field public static final KEY_MANUAL_WB_PROGRESS_VALUE:Ljava/lang/String; = "pref_camera2_app_wb_progress_key"

.field public static final KEY_MANUAL_WB_R_GAIN:Ljava/lang/String; = "pref_camera2_manual_wb_r_gain"

.field public static final KEY_MANUAL_WB_TEMPERATURE_VALUE:Ljava/lang/String; = "pref_camera2_manual_temperature_key"

.field public static final KEY_MANUAL_WB_VALUE:Ljava/lang/String; = "pref_camera2_app_wb_key"

.field public static final KEY_MONO_ONLY:Ljava/lang/String; = "pref_camera2_mono_only_key"

.field public static final KEY_MONO_PREVIEW:Ljava/lang/String; = "pref_camera2_mono_preview_key"

.field public static final KEY_MOTO_ZOOM_STATE:Ljava/lang/String; = "pref_camera2_moto_zoom_state_key"

.field public static final KEY_MPO:Ljava/lang/String; = "pref_camera2_mpo_key"

.field public static final KEY_NOISE_REDUCTION:Ljava/lang/String; = "pref_camera2_noise_reduction_key"

.field public static final KEY_PANO_CAPTURE_KEY:Ljava/lang/String; = "pref_pano_capture_key"

.field public static final KEY_PHOTO_ASPECT_RATIO:Ljava/lang/String; = "pref_camera2_photo_aspect_ratio_key"

.field public static final KEY_PHOTO_FACE_BEAUTY_CONTROL:Ljava/lang/String; = "pref_camera2_photo_face_beauty_control_key"

.field public static final KEY_PHOTO_FORMAT:Ljava/lang/String; = "pref_camera2_photo_format_key"

.field public static final KEY_PICTURE_FORMAT:Ljava/lang/String; = "pref_camera2_picture_format_key"

.field public static final KEY_PICTURE_SIZE:Ljava/lang/String; = "pref_camera2_picturesize_key"

.field public static final KEY_PLAY_TUTORIAL:Ljava/lang/String; = "pref_camera2_playtutorial_key"

.field public static final KEY_PREVIEW_LINE:Ljava/lang/String; = "pref_camera2_preview_line_key"

.field public static final KEY_QCFA:Ljava/lang/String; = "pref_camera2_qcfa_key"

.field public static final KEY_QUICK_CAPTURE:Ljava/lang/String; = "pref_camera2_quick_shot_key"

.field public static final KEY_QUICK_CAPTURE_CAMERA_ID:Ljava/lang/String; = "pref_camera2_quick_shot_id_key"

.field public static final KEY_QUICK_ZOOM:Ljava/lang/String; = "pref_camera2_quick_zoom_key"

.field public static final KEY_RECORD_LOCATION:Ljava/lang/String; = "pref_camera2_recordlocation_key"

.field public static final KEY_REDEYE_REDUCTION:Ljava/lang/String; = "pref_camera2_redeyereduction_key"

.field public static final KEY_RELIGHT_TYPE:Ljava/lang/String; = "pref_camera2_relight_type"

.field public static final KEY_RESTORE_DEFAULT:Ljava/lang/String; = "pref_camera2_restore_default_key"

.field public static final KEY_RESTORE_SETTINGS:Ljava/lang/String; = "pref_camera2_restore_setting_key"

.field public static final KEY_RULER_VIEW:Ljava/lang/String; = "pref_camera2_ruler_view_key"

.field public static final KEY_SATURATION_LEVEL:Ljava/lang/String; = "pref_camera2_saturation_level_key"

.field public static final KEY_SAVERAW:Ljava/lang/String; = "pref_camera2_saveraw_key"

.field public static final KEY_SCEND_MODE_INSTRUCTIONAL:Ljava/lang/String; = "pref_camera2_scenemode_instructional"

.field public static final KEY_SCENE_MODE:Ljava/lang/String; = "pref_camera2_scenemode_key"

.field public static final KEY_SCENE_MODE_VALUE:Ljava/lang/String; = "pref_camera2_scenemode_value_key"

.field public static final KEY_SCENE_RECOGNITION:Ljava/lang/String; = "pref_camera2_scene_recognition_key"

.field public static final KEY_SCENE_RECOGNITION_LAST:Ljava/lang/String; = "pref_camera2_scene_recognition_last_key"

.field public static final KEY_SCREEN_CAPTURE:Ljava/lang/String; = "pref_camera2_screen_capture_key"

.field public static final KEY_SELFIEMIRROR:Ljava/lang/String; = "pref_camera2_selfiemirror_key"

.field public static final KEY_SELFIE_FLASH:Ljava/lang/String; = "pref_selfie_flash_key"

.field private static final KEY_SETTINGS_INIT:Ljava/lang/String; = "pref_camera2_settings_init_state"

.field public static final KEY_SHARPNESS_CONTROL_MODE:Ljava/lang/String; = "pref_camera2_sharpness_control_key"

.field public static final KEY_SHUTTER_SOUND:Ljava/lang/String; = "pref_camera2_shutter_sound_key"

.field public static final KEY_SLENDER_FACE:Ljava/lang/String; = "pref_camera2_slender_face_key"

.field public static final KEY_SMART_COMPOSITION:Ljava/lang/String; = "pref_camera2_composition_key"

.field public static final KEY_SMILE_CAPTURE:Ljava/lang/String; = "pref_camera2_smile_capture_key"

.field public static final KEY_SPECIAL_CAMERA_POUP:Ljava/lang/String; = "pref_special_poup_key"

.field public static final KEY_STATS_VISUALIZER_VALUE:Ljava/lang/String; = "pref_camera2_stats_visualizer_key"

.field public static final KEY_SWITCH_CAMERA:Ljava/lang/String; = "pref_camera2_switch_camera_key"

.field public static final KEY_TIMELAPSE_VALUE:Ljava/lang/String; = "pref_camera2_timelapse_value_key"

.field public static final KEY_TIMER:Ljava/lang/String; = "pref_camera2_timer_key"

.field public static final KEY_TIME_WATERMARK:Ljava/lang/String; = "pref_camera2_time_watermark_key"

.field public static final KEY_VGESTURE_CAPTURE:Ljava/lang/String; = "pref_camera2_vgesture_capture_key"

.field public static final KEY_VIDEO_ARCEIS:Ljava/lang/String; = "pref_camera2_video_arceis_key"

.field public static final KEY_VIDEO_ASPECT_RATIO:Ljava/lang/String; = "pref_camera2_video_aspect_ratio_key"

.field public static final KEY_VIDEO_BEAUTY:Ljava/lang/String; = "pref_camera2_video_beauty_key"

.field public static final KEY_VIDEO_DURATION:Ljava/lang/String; = "pref_camera2_video_duration_key"

.field public static final KEY_VIDEO_ENCODER:Ljava/lang/String; = "pref_camera2_videoencoder_key"

.field public static final KEY_VIDEO_ENCODER_PROFILE:Ljava/lang/String; = "pref_camera2_videoencoderprofile_key"

.field public static final KEY_VIDEO_FACE_BEAUTY_CONTROL:Ljava/lang/String; = "pref_camera2_video_face_beauty_control_key"

.field public static final KEY_VIDEO_FLASH_MODE:Ljava/lang/String; = "pref_camera2_video_flashmode_key"

.field public static final KEY_VIDEO_FORMAT:Ljava/lang/String; = "pref_camera2_video_format_key"

.field public static final KEY_VIDEO_FPS:Ljava/lang/String; = "pref_camera2_fps_key"

.field public static final KEY_VIDEO_HDR_VALUE:Ljava/lang/String; = "pref_camera2_video_hdr_key"

.field public static final KEY_VIDEO_HIGH_FRAME_RATE:Ljava/lang/String; = "pref_camera2_hfr_key"

.field public static final KEY_VIDEO_MIC:Ljava/lang/String; = "pref_camera2_mic_key"

.field public static final KEY_VIDEO_QUALITY:Ljava/lang/String; = "pref_camera2_video_quality_key"

.field public static final KEY_VIDEO_ROTATION:Ljava/lang/String; = "pref_camera2_video_rotation_key"

.field public static final KEY_VIDEO_TIME_LAPSE_FRAME_INTERVAL:Ljava/lang/String; = "pref_camera2_video_time_lapse_frame_interval_key"

.field public static final KEY_WATERMARK:Ljava/lang/String; = "pref_camera2_watermark_key"

.field public static final KEY_WATERMARK_SIGNATURE:Ljava/lang/String; = "pref_camera2_signature_watermark_key"

.field public static final KEY_WHITE_BALANCE:Ljava/lang/String; = "pref_camera2_whitebalance_key"

.field public static final KEY_WIDE_ANGLE_STATE:Ljava/lang/String; = "pref_camera2_wide_angle_state_key"

.field public static final KEY_ZOOM:Ljava/lang/String; = "pref_camera2_zoom_key"

.field public static final KEY_ZSL:Ljava/lang/String; = "pref_camera2_zsl_key"

.field public static final MAUNAL_ABSOLUTE_ISO_VALUE:Ljava/lang/String; = "absolute"

.field private static final MTK_MULTI_CAM_FEATURE_AVAILABLE_MODE:Ljava/lang/String; = "com.mediatek.multicamfeature.availableMultiCamFeatureMode"

.field private static MTK_MULTI_CAM_FEATURE_MODE_DUAL_ZOOM:I = 0x0

.field private static MTK_MULTI_CAM_FEATURE_MODE_VSDOF:I = 0x0

.field public static final RESOURCE_TYPE_LARGEICON:I = 0x1

.field public static final RESOURCE_TYPE_THUMBNAIL:I = 0x0

.field public static final SCENE_MODE_AUTO_INT:I = 0x0

.field public static final SCENE_MODE_BESTPICTURE_INT:I = 0x67

.field public static final SCENE_MODE_BLURBUSTER_INT:I = 0x6a

.field public static final SCENE_MODE_CHROMAFLASH_INT:I = 0x69

.field public static final SCENE_MODE_CUSTOM_START:I = 0x64

.field public static final SCENE_MODE_DEEPPORTRAIT_INT:I = 0x6f

.field public static final SCENE_MODE_DEEPZOOM_INT:I = 0x6e

.field public static final SCENE_MODE_DUAL_INT:I = 0x64

.field public static final SCENE_MODE_DUAL_STRING:Ljava/lang/String; = "100"

.field public static final SCENE_MODE_LANDSCAPE_STRING:Ljava/lang/String; = "4"

.field public static final SCENE_MODE_NIGHT_INT:I = 0x5

.field public static final SCENE_MODE_OPTIZOOM_INT:I = 0x65

.field public static final SCENE_MODE_PANORAMA_INT:I = 0x68

.field public static final SCENE_MODE_PROMODE_INT:I = 0x6d

.field public static final SCENE_MODE_SHARPSHOOTER_INT:I = 0x6b

.field public static final SCENE_MODE_SUNSET_STRING:Ljava/lang/String; = "10"

.field public static final SCENE_MODE_TRACKINGFOCUS_INT:I = 0x6c

.field public static final SCENE_MODE_UBIFOCUS_INT:I = 0x66

.field private static final TAG:Ljava/lang/String; = "CAM_SettingsManager"

.field private static final VIDEO_4K:I = 0x2

.field private static VIDEO_ENCODER_PROFILE_TABLE:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final VSDOF_KEY:Ljava/lang/String; = "com.mediatek.multicamfeature.multiCamFeatureMode"

.field private static lock:Ljava/lang/Object;

.field private static mActivity:Lcom/android/camera/CameraActivity;

.field private static mCameraCallback:Landroid/hardware/camera2/CameraManager$AvailabilityCallback;

.field private static mDualBokehId:Ljava/lang/String;

.field private static mDualZoomId:Ljava/lang/String;

.field private static mInitialized:Z

.field private static sInstance:Lcom/android/camera/SettingsManager;


# instance fields
.field private isRestoreSettings:Z

.field private keysNeedCameraID:[Ljava/lang/String;

.field private mCameraId:I

.field private mCharacteristics:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/hardware/camera2/CameraCharacteristics;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mExtendedHFRSize:[I

.field private mHasBackCamera:Z

.field private mHasFrontCamera:Z

.field private mInitConditionVariable:Landroid/os/ConditionVariable;

.field private mListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/SettingsManager$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

.field private mPreferences:Lcom/android/camera/ComboPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 210
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/camera/SettingsManager;->KEY_ISO_INDEX:Ljava/util/HashMap;

    .line 331
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/android/camera/SettingsManager;->lock:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 339
    sput-boolean v1, Lcom/android/camera/SettingsManager;->mInitialized:Z

    const/4 v2, 0x1

    .line 347
    sput v2, Lcom/android/camera/SettingsManager;->MTK_MULTI_CAM_FEATURE_MODE_VSDOF:I

    .line 348
    sput v1, Lcom/android/camera/SettingsManager;->MTK_MULTI_CAM_FEATURE_MODE_DUAL_ZOOM:I

    const/4 v3, 0x0

    .line 350
    sput-object v3, Lcom/android/camera/SettingsManager;->mDualBokehId:Ljava/lang/String;

    .line 351
    sput-object v3, Lcom/android/camera/SettingsManager;->mDualZoomId:Ljava/lang/String;

    .line 353
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Lcom/android/camera/SettingsManager;->VIDEO_ENCODER_PROFILE_TABLE:Ljava/util/Map;

    const-string v3, "auto"

    .line 357
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "deblur"

    .line 358
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    .line 359
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "100"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x3

    .line 360
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "200"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x4

    .line 361
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "400"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x5

    .line 362
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "800"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x6

    .line 363
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "1600"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x7

    .line 364
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "3200"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x8

    .line 365
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "absolute"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const-string v1, "HEVCProfileMain10"

    .line 367
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "HEVCProfileMain10HDR10"

    .line 368
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 369
    sget-object v1, Lcom/android/camera/SettingsManager;->VIDEO_ENCODER_PROFILE_TABLE:Ljava/util/Map;

    const-string v2, "h265"

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 12

    .line 372
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 332
    iput-object v0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 337
    iput-boolean v0, p0, Lcom/android/camera/SettingsManager;->mHasBackCamera:Z

    .line 338
    iput-boolean v0, p0, Lcom/android/camera/SettingsManager;->mHasFrontCamera:Z

    .line 340
    new-instance v1, Landroid/os/ConditionVariable;

    invoke-direct {v1}, Landroid/os/ConditionVariable;-><init>()V

    iput-object v1, p0, Lcom/android/camera/SettingsManager;->mInitConditionVariable:Landroid/os/ConditionVariable;

    .line 1123
    iput-boolean v0, p0, Lcom/android/camera/SettingsManager;->isRestoreSettings:Z

    const-string v2, "pref_camera2_picturesize_key"

    const-string v3, "pref_camera2_filter_mode_key"

    const-string v4, "pref_camera2_beauty_skin_key"

    const-string v5, "pref_camera2_enlarge_eye_key"

    const-string v6, "pref_camera2_slender_face_key"

    const-string v7, "pref_camera2_video_beauty_key"

    const-string v8, "pref_camera2_bokeh_beauty_key"

    const-string v9, "pref_camera2_front_boken_key"

    const-string v10, "pref_camera2_manual_exposure_key"

    const-string v11, "pref_camera2_video_quality_key"

    .line 2406
    filled-new-array/range {v2 .. v11}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/camera/SettingsManager;->keysNeedCameraID:[Ljava/lang/String;

    .line 373
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/SettingsManager;->mListeners:Ljava/util/ArrayList;

    .line 374
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    .line 375
    iput-object p1, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    .line 376
    invoke-static {p1}, Lcom/android/camera/ComboPreferences;->get(Landroid/content/Context;)Lcom/android/camera/ComboPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/android/camera/SettingsManager;->mPreferences:Lcom/android/camera/ComboPreferences;

    if-nez p1, :cond_0

    .line 378
    new-instance p1, Lcom/android/camera/ComboPreferences;

    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-direct {p1, v1}, Lcom/android/camera/ComboPreferences;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/camera/SettingsManager;->mPreferences:Lcom/android/camera/ComboPreferences;

    .line 379
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v1, v0}, Lcom/android/camera/ComboPreferences;->setLocalId(Landroid/content/Context;I)V

    .line 381
    :cond_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mInitConditionVariable:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->close()V

    return-void
.end method

.method private buildCameraId()V
    .locals 7

    .line 1315
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1316
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buildCameraId numOfCameras = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_SettingsManager"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1317
    new-array v1, v0, [Ljava/lang/CharSequence;

    .line 1318
    new-array v3, v0, [Ljava/lang/CharSequence;

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_1

    .line 1320
    iget-object v5, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "front"

    goto :goto_1

    :cond_0
    const-string v5, "back"

    .line 1323
    :goto_1
    aput-object v5, v3, v4

    .line 1324
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v4

    .line 1325
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "add "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v3, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v1, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1327
    :cond_1
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v0, "pref_camera2_id_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object p0

    .line 1328
    invoke-virtual {p0, v1}, Lcom/android/camera/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 1329
    invoke-virtual {p0, v3}, Lcom/android/camera/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    return-void
.end method

.method private buildExposureCompensation(I)V
    .locals 11

    .line 1181
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    .line 1183
    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1184
    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v2, "pref_camera2_exposure_key"

    if-nez v0, :cond_0

    if-nez v1, :cond_0

    .line 1186
    iget-object p1, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-direct {p0, p1, v2}, Lcom/android/camera/SettingsManager;->removePreference(Lcom/android/camera/PreferenceGroup;Ljava/lang/String;)Z

    return-void

    .line 1189
    :cond_0
    iget-object v3, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-virtual {v3, v2}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v2

    .line 1190
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_STEP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Rational;

    .line 1192
    invoke-virtual {p0}, Landroid/util/Rational;->doubleValue()D

    move-result-wide p0

    const/4 v3, 0x1

    :goto_0
    sub-int v4, v1, v0

    .line 1194
    div-int/2addr v4, v3

    const/16 v5, 0xa

    if-le v4, v5, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-gez v0, :cond_2

    .line 1199
    :goto_1
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v4

    rem-int/2addr v4, v3

    if-eqz v4, :cond_2

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    move v5, v0

    move v6, v4

    :goto_2
    if-gt v5, v1, :cond_3

    add-int/lit8 v6, v6, 0x1

    add-int/2addr v5, v3

    goto :goto_2

    .line 1205
    :cond_3
    new-array v5, v6, [Ljava/lang/CharSequence;

    .line 1206
    new-array v6, v6, [Ljava/lang/CharSequence;

    :goto_3
    if-gt v0, v1, :cond_5

    .line 1209
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    .line 1210
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    if-lez v0, :cond_4

    const/16 v8, 0x2b

    .line 1211
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1212
    :cond_4
    new-instance v8, Ljava/text/DecimalFormat;

    const-string v9, "#.##"

    invoke-direct {v8, v9}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    int-to-double v9, v0

    mul-double/2addr v9, p0

    .line 1213
    invoke-virtual {v8, v9, v10}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v4

    add-int/2addr v0, v3

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 1215
    :cond_5
    invoke-virtual {v2, v5}, Lcom/android/camera/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 1216
    invoke-virtual {v2, v6}, Lcom/android/camera/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    return-void
.end method

.method private clearFlashState([Ljava/lang/String;)V
    .locals 4

    if-eqz p1, :cond_1

    .line 568
    array-length v0, p1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "CAM_SettingsManager"

    const-string v1, "clearFlashState"

    .line 569
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 570
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 571
    aget-object v1, p1, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v2, "pref_camera2_video_flashmode_key"

    const-string v3, "off"

    .line 574
    invoke-virtual {p0, v2, v3, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private clearPerCameraPreferences()V
    .locals 6

    .line 2155
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/camera/ComboPreferences;->getSharedPreferencesNames(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    .line 2156
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 2157
    iget-object v5, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    .line 2158
    invoke-virtual {v5, v4, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 2159
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 2160
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2163
    :cond_0
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "request_permission"

    .line 2164
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 2165
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    .line 2166
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 2167
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 2168
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 2169
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static createInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;
    .locals 2

    .line 386
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createInstance sInstance = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/android/camera/SettingsManager;->sInstance:Lcom/android/camera/SettingsManager;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_SettingsManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 396
    sput-boolean v0, Lcom/android/camera/SettingsManager;->mInitialized:Z

    .line 397
    instance-of v0, p0, Lcom/android/camera/CameraActivity;

    if-eqz v0, :cond_0

    .line 398
    move-object v0, p0

    check-cast v0, Lcom/android/camera/CameraActivity;

    sput-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 402
    :cond_0
    new-instance v0, Lcom/android/camera/SettingsManager;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/camera/SettingsManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/android/camera/SettingsManager;->sInstance:Lcom/android/camera/SettingsManager;

    return-object v0
.end method

.method public static destroyInstance()V
    .locals 1

    .line 428
    sget-object v0, Lcom/android/camera/SettingsManager;->sInstance:Lcom/android/camera/SettingsManager;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 429
    sput-object v0, Lcom/android/camera/SettingsManager;->sInstance:Lcom/android/camera/SettingsManager;

    :cond_0
    return-void
.end method

.method private filterChromaflashPictureSizeOptions()V
    .locals 0

    .line 0
    return-void
.end method

.method private filterSimilarPictureSize(Lcom/android/camera/PreferenceGroup;Lcom/android/camera/ListPreference;)Z
    .locals 2

    .line 1911
    invoke-virtual {p2}, Lcom/android/camera/ListPreference;->filterDuplicated()V

    .line 1912
    invoke-virtual {p2}, Lcom/android/camera/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v0

    array-length v0, v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    .line 1913
    invoke-virtual {p2}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/camera/SettingsManager;->removePreference(Lcom/android/camera/PreferenceGroup;Ljava/lang/String;)Z

    return v1

    .line 1916
    :cond_0
    invoke-direct {p0, p2}, Lcom/android/camera/SettingsManager;->resetIfInvalid(Lcom/android/camera/ListPreference;)V

    const/4 p0, 0x0

    return p0
.end method

.method private filterUnsupportedOptions(Lcom/android/camera/ListPreference;Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/camera/ListPreference;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    if-nez p2, :cond_0

    .line 2095
    iget-object p2, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/camera/SettingsManager;->removePreference(Lcom/android/camera/PreferenceGroup;Ljava/lang/String;)Z

    return v0

    :cond_0
    if-eqz p1, :cond_1

    .line 2098
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->print()V

    .line 2099
    :cond_1
    invoke-virtual {p1, p2}, Lcom/android/camera/ListPreference;->filterUnsupported(Ljava/util/List;)V

    .line 2100
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object p2

    array-length p2, p2

    if-gtz p2, :cond_2

    .line 2101
    iget-object p2, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/camera/SettingsManager;->removePreference(Lcom/android/camera/PreferenceGroup;Ljava/lang/String;)Z

    return v0

    .line 2105
    :cond_2
    invoke-direct {p0, p1}, Lcom/android/camera/SettingsManager;->resetIfInvalid(Lcom/android/camera/ListPreference;)V

    const/4 p0, 0x0

    return p0
.end method

.method private filterVideoEncoderOptions()V
    .locals 2

    .line 1333
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v1, "pref_camera2_videoencoder_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1336
    invoke-virtual {v0}, Lcom/android/camera/ListPreference;->reloadInitialEntriesAndEntryValues()V

    .line 1338
    invoke-direct {p0}, Lcom/android/camera/SettingsManager;->getSupportedVideoEncoders()Ljava/util/List;

    move-result-object v1

    .line 1337
    invoke-direct {p0, v0, v1}, Lcom/android/camera/SettingsManager;->filterUnsupportedOptions(Lcom/android/camera/ListPreference;Ljava/util/List;)Z

    :cond_0
    return-void
.end method

.method private filterVideoEncoderProfileOptions()V
    .locals 3

    .line 1357
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v1, "pref_camera2_videoencoderprofile_key"

    .line 1358
    invoke-virtual {v0, v1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v0

    .line 1359
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v2, "pref_camera2_videoencoder_key"

    invoke-virtual {v1, v2}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 1361
    invoke-virtual {v1}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 1362
    invoke-virtual {v0}, Lcom/android/camera/ListPreference;->reloadInitialEntriesAndEntryValues()V

    .line 1364
    invoke-virtual {p0, v1}, Lcom/android/camera/SettingsManager;->getSupportedVideoEncoderProfile(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1363
    invoke-direct {p0, v0, v1}, Lcom/android/camera/SettingsManager;->filterUnsupportedOptions(Lcom/android/camera/ListPreference;Ljava/util/List;)Z

    :cond_0
    return-void
.end method

.method public static getCaptureModule()Lcom/android/camera/CaptureModule;
    .locals 1

    .line 2375
    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    return-object v0
.end method

.method public static getDualBokehId()Ljava/lang/String;
    .locals 1

    .line 525
    sget-object v0, Lcom/android/camera/SettingsManager;->mDualBokehId:Ljava/lang/String;

    return-object v0
.end method

.method public static getDualZoomId()Ljava/lang/String;
    .locals 1

    .line 533
    sget-object v0, Lcom/android/camera/SettingsManager;->mDualZoomId:Ljava/lang/String;

    return-object v0
.end method

.method public static getInstance()Lcom/android/camera/SettingsManager;
    .locals 2

    .line 407
    sget-object v0, Lcom/android/camera/SettingsManager;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 408
    :try_start_0
    sget-object v1, Lcom/android/camera/SettingsManager;->sInstance:Lcom/android/camera/SettingsManager;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 409
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;
    .locals 2

    .line 414
    sget-object v0, Lcom/android/camera/SettingsManager;->lock:Ljava/lang/Object;

    monitor-enter v0

    if-nez p0, :cond_0

    .line 415
    :try_start_0
    sget-object v1, Lcom/android/camera/SettingsManager;->sInstance:Lcom/android/camera/SettingsManager;

    if-nez v1, :cond_0

    .line 416
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 419
    :cond_0
    sget-object v1, Lcom/android/camera/SettingsManager;->sInstance:Lcom/android/camera/SettingsManager;

    if-nez v1, :cond_1

    .line 420
    invoke-static {p0}, Lcom/android/camera/SettingsManager;->createInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    .line 422
    :cond_1
    sget-object p0, Lcom/android/camera/SettingsManager;->sInstance:Lcom/android/camera/SettingsManager;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 423
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static getSupportedAudioEncoders([Ljava/lang/CharSequence;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/CharSequence;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1869
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1870
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    .line 1871
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1872
    invoke-static {v3}, Lcom/android/camera/util/SettingTranslation;->getAudioEncoder(Ljava/lang/String;)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    .line 1873
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getSupportedChromaFlashPictureSize()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1370
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    const/16 v0, 0x100

    .line 1372
    invoke-virtual {p0, v0}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object v1

    .line 1373
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/16 v3, 0x120

    const/16 v4, 0x160

    const/4 v5, 0x0

    if-eqz v1, :cond_1

    move v6, v5

    .line 1375
    :goto_0
    array-length v7, v1

    if-ge v6, v7, :cond_1

    .line 1376
    aget-object v7, v1, v6

    invoke-virtual {v7}, Landroid/util/Size;->getWidth()I

    move-result v7

    if-le v7, v4, :cond_0

    aget-object v7, v1, v6

    invoke-virtual {v7}, Landroid/util/Size;->getHeight()I

    move-result v7

    if-le v7, v3, :cond_0

    .line 1377
    aget-object v7, v1, v6

    invoke-virtual {v7}, Landroid/util/Size;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1382
    :cond_1
    invoke-virtual {p0, v0}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getHighResolutionOutputSizes(I)[Landroid/util/Size;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 1384
    :goto_1
    array-length v0, p0

    if-ge v5, v0, :cond_3

    .line 1385
    aget-object v0, v1, v5

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    if-le v0, v4, :cond_2

    aget-object v0, v1, v5

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    if-le v0, v3, :cond_2

    .line 1386
    aget-object v0, p0, v5

    invoke-virtual {v0}, Landroid/util/Size;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    return-object v2
.end method

.method private getSupportedFlashModes(I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1780
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    .line 1782
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1783
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p0, v1

    .line 1784
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method private getSupportedHighFrameRate()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1399
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "1280x720"

    .line 1410
    invoke-direct {p0, v1}, Lcom/android/camera/SettingsManager;->parseSize(Ljava/lang/String;)Landroid/util/Size;

    move-result-object v1

    const/4 v2, 0x0

    .line 1412
    :try_start_0
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result v3

    invoke-virtual {p0, v3, v1}, Lcom/android/camera/SettingsManager;->getSupportedHighSpeedVideoFPSRange(ILandroid/util/Size;)[Landroid/util/Range;

    move-result-object v3

    .line 1413
    array-length v4, v3

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    .line 1416
    invoke-virtual {v6}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v6}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v7, v8, :cond_0

    .line 1419
    invoke-virtual {v6}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :catch_0
    move-exception v3

    .line 1423
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HFR is not supported for this resolution "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CAM_SettingsManager"

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1425
    :cond_1
    iget-object v3, p0, Lcom/android/camera/SettingsManager;->mExtendedHFRSize:[I

    if-eqz v3, :cond_3

    array-length v3, v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_3

    .line 1426
    :goto_1
    iget-object v3, p0, Lcom/android/camera/SettingsManager;->mExtendedHFRSize:[I

    array-length v3, v3

    if-ge v2, v3, :cond_3

    .line 1428
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/camera/SettingsManager;->mExtendedHFRSize:[I

    add-int/lit8 v6, v2, 0x2

    aget v5, v5, v6

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1429
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 1430
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v5

    iget-object v7, p0, Lcom/android/camera/SettingsManager;->mExtendedHFRSize:[I

    aget v7, v7, v2

    if-gt v5, v7, :cond_2

    .line 1431
    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v5

    iget-object v7, p0, Lcom/android/camera/SettingsManager;->mExtendedHFRSize:[I

    add-int/lit8 v8, v2, 0x1

    aget v7, v7, v8

    if-gt v5, v7, :cond_2

    .line 1432
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1434
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/camera/SettingsManager;->mExtendedHFRSize:[I

    aget v4, v4, v6

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x3

    goto :goto_1

    :cond_3
    return-object v0
.end method

.method private getSupportedIso(I)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1809
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_SENSITIVITY_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Range;

    .line 1811
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const-string v0, "auto"

    .line 1812
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p0, :cond_1

    .line 1815
    invoke-virtual {p0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x32

    :goto_0
    if-gt v1, v0, :cond_2

    .line 1818
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1819
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x32

    goto :goto_0

    :cond_1
    const-string p0, "CAM_SettingsManager"

    const-string v0, "Supported ISO range is null."

    .line 1824
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object p1
.end method

.method private getSupportedRedeyeReduction(I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1735
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    .line 1737
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    .line 1738
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    .line 1739
    aget v1, p0, v0

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    const-string p0, "off"

    .line 1740
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p0, "on"

    .line 1741
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-object p1
.end method

.method private getSupportedVideoEncoders()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1854
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1856
    invoke-static {}, Landroid/media/EncoderCapabilities;->getVideoEncoders()Ljava/util/List;

    move-result-object v1

    .line 1857
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/EncoderCapabilities$VideoEncoderCap;

    .line 1858
    iget v3, v2, Landroid/media/EncoderCapabilities$VideoEncoderCap;->mCodec:I

    invoke-static {v3}, Lcom/android/camera/util/SettingTranslation;->getVideoEncoder(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 1860
    invoke-direct {p0, v2}, Lcom/android/camera/SettingsManager;->isCurrentVideoResolutionSupportedByEncoder(Landroid/media/EncoderCapabilities$VideoEncoderCap;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1861
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getSupportedVideoSize(I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1686
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1687
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 1689
    :cond_0
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 1691
    const-class p1, Landroid/media/MediaRecorder;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object p0

    const/4 p1, 0x0

    .line 1692
    :goto_0
    array-length v1, p0

    if-ge p1, v1, :cond_2

    .line 1694
    sget-object v1, Lcom/android/camera/CameraSettings;->VIDEO_QUALITY_TABLE:Ljava/util/HashMap;

    aget-object v2, p0, p1

    invoke-virtual {v2}, Landroid/util/Size;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1695
    aget-object v2, p0, p1

    invoke-virtual {v2}, Landroid/util/Size;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_1

    .line 1697
    aget-object v1, p0, p1

    invoke-virtual {v1}, Landroid/util/Size;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1702
    invoke-virtual {p0}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    :cond_2
    :goto_1
    return-object v0
.end method

.method private getSupportedWhiteBalanceModes(I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1767
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AWB_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    .line 1769
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1770
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p0, v1

    .line 1771
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p1

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getSupportedZoomLevel(I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1892
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_AVAILABLE_MAX_DIGITAL_ZOOM:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    .line 1894
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_0
    int-to-float v1, v0

    cmpg-float v1, v1, p0

    if-gtz v1, :cond_0

    .line 1896
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method private initFlashState()V
    .locals 3

    const-string v0, "CAM_SettingsManager"

    const-string v1, "initFlashState"

    .line 581
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v0

    const-string v1, "pref_camera2_flashmode_key"

    invoke-virtual {p0, v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "auto"

    if-nez v0, :cond_0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v0

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 583
    :cond_0
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getFacingFrontCameraId()I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getFacingFrontCameraId()I

    move-result v0

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 584
    :cond_1
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "off"

    if-nez v0, :cond_2

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v0

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 585
    :cond_2
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v0

    const-string v1, "pref_camera2_video_flashmode_key"

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 586
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getFacingFrontCameraId()I

    move-result v0

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 587
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v0

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    return-void
.end method

.method private initSavePathPreference()V
    .locals 5

    .line 2184
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v1, "pref_camera2_savepath_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v0

    .line 2185
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-virtual {p0}, Lcom/android/camera/CameraPreference;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "1"

    const-string v3, "0"

    if-eqz p0, :cond_2

    .line 2188
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isOverseaProduct()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2189
    invoke-static {}, Lcom/android/camera/Storage;->isWriteable()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 2190
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 2192
    :cond_0
    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 2195
    :cond_1
    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    const-string v1, "CAM_SettingsManager"

    const/4 v4, 0x0

    if-eqz v0, :cond_4

    .line 2198
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 2201
    invoke-static {}, Lcom/android/camera/SDCard;->instance()Lcom/android/camera/SDCard;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/SDCard;->isWriteable()Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "set Sdcard as save path."

    .line 2202
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    .line 2203
    invoke-virtual {v0, p0}, Lcom/android/camera/ListPreference;->setValueIndex(I)V

    .line 2204
    invoke-static {p0}, Lcom/android/camera/Storage;->setSaveSDCard(Z)V

    goto :goto_1

    :cond_3
    const-string p0, "set Phone as save path when sdCard is unavailable."

    .line 2206
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2207
    invoke-virtual {v0, v4}, Lcom/android/camera/ListPreference;->setValueIndex(I)V

    .line 2208
    invoke-static {v4}, Lcom/android/camera/Storage;->setSaveSDCard(Z)V

    goto :goto_1

    :cond_4
    if-eqz v0, :cond_5

    .line 2210
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    const-string p0, "set Phone as save path."

    .line 2211
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2212
    invoke-virtual {v0, v4}, Lcom/android/camera/ListPreference;->setValueIndex(I)V

    .line 2213
    invoke-static {v4}, Lcom/android/camera/Storage;->setSaveSDCard(Z)V

    :cond_5
    :goto_1
    return-void
.end method

.method public static isApkExit(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 1624
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1625
    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1626
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x1

    :cond_0
    return p1
.end method

.method private isCurrentVideoResolutionSupportedByEncoder(Landroid/media/EncoderCapabilities$VideoEncoderCap;)Z
    .locals 3

    .line 1831
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v1, "pref_camera2_video_quality_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1833
    :cond_0
    invoke-virtual {v0}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1835
    invoke-direct {p0, v0}, Lcom/android/camera/SettingsManager;->parseSize(Ljava/lang/String;)Landroid/util/Size;

    move-result-object p0

    .line 1837
    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result v0

    iget v2, p1, Landroid/media/EncoderCapabilities$VideoEncoderCap;->mMaxFrameWidth:I

    if-gt v0, v2, :cond_2

    .line 1838
    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result v0

    iget v2, p1, Landroid/media/EncoderCapabilities$VideoEncoderCap;->mMinFrameWidth:I

    if-lt v0, v2, :cond_2

    .line 1839
    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result v0

    iget v2, p1, Landroid/media/EncoderCapabilities$VideoEncoderCap;->mMaxFrameHeight:I

    if-gt v0, v2, :cond_2

    .line 1840
    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result p0

    iget v0, p1, Landroid/media/EncoderCapabilities$VideoEncoderCap;->mMinFrameHeight:I

    if-ge p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_1

    .line 1841
    :cond_2
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Codec = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/media/EncoderCapabilities$VideoEncoderCap;->mCodec:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", capabilities: mMinFrameWidth = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/media/EncoderCapabilities$VideoEncoderCap;->mMinFrameWidth:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " , mMinFrameHeight = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/media/EncoderCapabilities$VideoEncoderCap;->mMinFrameHeight:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " , mMaxFrameWidth = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/media/EncoderCapabilities$VideoEncoderCap;->mMaxFrameWidth:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " , mMaxFrameHeight = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/media/EncoderCapabilities$VideoEncoderCap;->mMaxFrameHeight:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_SettingsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    return v1
.end method

.method private isFlashAvailable(I)Z
    .locals 0

    .line 1790
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private notifyListeners(Ljava/lang/String;)V
    .locals 2

    .line 868
    sget-object v0, Lcom/android/camera/SettingsManager;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 869
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/SettingsManager$Listener;

    .line 870
    invoke-interface {v1, p1}, Lcom/android/camera/SettingsManager$Listener;->onSettingsChanged(Ljava/lang/String;)V

    goto :goto_0

    .line 872
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private parseSize(Ljava/lang/String;)Landroid/util/Size;
    .locals 1

    const/16 p0, 0x78

    .line 826
    invoke-virtual {p1, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    const/4 v0, 0x0

    .line 827
    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 p0, p0, 0x1

    .line 828
    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 829
    new-instance p1, Landroid/util/Size;

    invoke-direct {p1, v0, p0}, Landroid/util/Size;-><init>(II)V

    return-object p1
.end method

.method private removePreference(Lcom/android/camera/PreferenceGroup;Ljava/lang/String;)Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method private resetIfInvalid(Lcom/android/camera/ListPreference;)V
    .locals 1

    .line 1903
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object p0

    .line 1904
    invoke-virtual {p1, p0}, Lcom/android/camera/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    const/4 p0, 0x0

    .line 1905
    invoke-virtual {p1, p0}, Lcom/android/camera/ListPreference;->setValueIndex(I)V

    :cond_0
    return-void
.end method

.method private runTimeUpdateDependencyOptions(Lcom/android/camera/ListPreference;)V
    .locals 2

    .line 1170
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pref_camera2_video_quality_key"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1171
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->filterHFROptions()V

    .line 1172
    invoke-direct {p0}, Lcom/android/camera/SettingsManager;->filterVideoEncoderOptions()V

    goto :goto_0

    .line 1173
    :cond_0
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pref_camera2_scenemode_key"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1174
    invoke-direct {p0}, Lcom/android/camera/SettingsManager;->filterChromaflashPictureSizeOptions()V

    goto :goto_0

    .line 1175
    :cond_1
    invoke-virtual {p1}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object p1

    const-string v0, "pref_camera2_videoencoder_key"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1176
    invoke-direct {p0}, Lcom/android/camera/SettingsManager;->filterVideoEncoderProfileOptions()V

    :cond_2
    :goto_0
    return-void
.end method

.method private setFocusValue(Ljava/lang/String;F)Z
    .locals 2

    .line 926
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/android/camera/SettingsManager;->mCameraId:I

    invoke-static {v0, v1}, Lcom/android/camera/ComboPreferences;->getLocalSharedPreferencesName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 927
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const/high16 v0, 0x3f000000    # 0.5f

    .line 929
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    cmpl-float v0, v0, p2

    if-eqz v0, :cond_0

    .line 931
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 932
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 933
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private setIsoPref(Ljava/lang/String;I)Z
    .locals 3

    .line 948
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    .line 949
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/camera/ComboPreferences;->getLocalSharedPreferencesName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 948
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "100"

    .line 951
    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-eq v1, p2, :cond_0

    .line 953
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-virtual {v1, p1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    .line 954
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 955
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 956
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 957
    invoke-direct {p0, p1}, Lcom/android/camera/SettingsManager;->updateMapAndNotify(Ljava/lang/String;)V

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

.method private setLocalIdAndInitialize(I)V
    .locals 2

    .line 602
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferences:Lcom/android/camera/ComboPreferences;

    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1, p1}, Lcom/android/camera/ComboPreferences;->setLocalId(Landroid/content/Context;I)V

    .line 603
    iput p1, p0, Lcom/android/camera/SettingsManager;->mCameraId:I

    .line 604
    invoke-direct {p0}, Lcom/android/camera/SettingsManager;->initSavePathPreference()V

    .line 605
    iget-object p1, p0, Lcom/android/camera/SettingsManager;->mPreferences:Lcom/android/camera/ComboPreferences;

    invoke-virtual {p1}, Lcom/android/camera/ComboPreferences;->getLocal()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-static {p1}, Lcom/android/camera/CameraSettings;->upgradeLocalPreferences(Landroid/content/SharedPreferences;)V

    .line 613
    invoke-direct {p0}, Lcom/android/camera/SettingsManager;->filterChromaflashPictureSizeOptions()V

    .line 614
    invoke-direct {p0}, Lcom/android/camera/SettingsManager;->storeValueToFile()V

    const/16 p1, 0x1e

    .line 615
    invoke-virtual {p0, p1}, Lcom/android/camera/SettingsManager;->filterVideoSizePreferences(I)V

    return-void
.end method

.method private storeValueToFile()V
    .locals 12

    .line 635
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/camera/ComboPreferences;->getGlobalSharedPreferencesName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 636
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v3, "pref_camera2_settings_init_state"

    .line 638
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "pref_camera2_picturesize_key"

    if-eqz v1, :cond_0

    .line 639
    invoke-virtual {p0, v4, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    return-void

    .line 640
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "storeValueToFile in KEY_PICTURE_SIZE = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "CAM_SettingsManager"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    move v1, v2

    .line 642
    :goto_0
    iget-object v6, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-virtual {v6}, Lcom/android/camera/PreferenceGroup;->size()I

    move-result v6

    if-ge v1, v6, :cond_1

    .line 643
    iget-object v6, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-virtual {v6, v1}, Lcom/android/camera/PreferenceGroup;->get(I)Lcom/android/camera/CameraPreference;

    move-result-object v6

    check-cast v6, Lcom/android/camera/ListPreference;

    .line 644
    invoke-virtual {v6}, Lcom/android/camera/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v7

    .line 645
    invoke-virtual {v6}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v6

    .line 647
    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 648
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 651
    :cond_1
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    move v6, v2

    :goto_1
    if-ge v6, v1, :cond_5

    .line 653
    invoke-virtual {p0, v6}, Lcom/android/camera/SettingsManager;->getSupportedPictureSize(I)Ljava/util/List;

    move-result-object v7

    const/4 v8, 0x4

    const/4 v9, 0x3

    .line 654
    invoke-virtual {p0, v8, v9, v7}, Lcom/android/camera/SettingsManager;->getMaxRatioPicturesize(IILjava/util/List;)Ljava/lang/String;

    move-result-object v7

    .line 655
    invoke-direct {p0, v6}, Lcom/android/camera/SettingsManager;->getSupportedVideoSize(I)Ljava/util/List;

    move-result-object v8

    .line 659
    invoke-virtual {p0, v4, v7, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    const/16 v7, 0x500

    const/16 v9, 0x2d0

    .line 660
    invoke-virtual {p0, v7, v9, v8}, Lcom/android/camera/SettingsManager;->isVideosizeSupported(IILjava/util/List;)Ljava/lang/String;

    move-result-object v7

    .line 661
    sget-object v9, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v10, "pref_camera2_video_quality_key"

    if-eqz v9, :cond_3

    invoke-virtual {v9}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v11, 0x7f05007f

    invoke-virtual {v9, v11}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    if-eqz v9, :cond_3

    const/16 v9, 0x780

    const/16 v11, 0x438

    .line 662
    invoke-virtual {p0, v9, v11, v8}, Lcom/android/camera/SettingsManager;->isVideosizeSupported(IILjava/util/List;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "null"

    .line 663
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2

    .line 664
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "storeValueToFile in KEY_PICTURE_SIZE 223 = "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 665
    invoke-virtual {p0, v10, v8, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    const/4 v7, 0x2

    .line 666
    invoke-virtual {p0, v10, v7}, Lcom/android/camera/SettingsManager;->setValueIndex(Ljava/lang/String;I)V

    goto :goto_2

    .line 668
    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "storeValueToFile in KEY_PICTURE_SIZE 22 = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 669
    invoke-virtual {p0, v10, v7, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    goto :goto_2

    .line 672
    :cond_3
    invoke-virtual {p0, v10, v7, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    :goto_2
    const-string v7, "pref_camera2_filter_mode_key"

    const-string v8, "-1"

    .line 673
    invoke-virtual {p0, v7, v8, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    const-string v7, "pref_camera2_hfr_key"

    const-string v8, "120"

    .line 674
    invoke-virtual {p0, v7, v8}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 676
    iget-object v7, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v8, "pref_camera2_beauty_skin_key"

    invoke-virtual {v7, v8}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v8, v7, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 677
    iget-object v7, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v8, "pref_camera2_enlarge_eye_key"

    invoke-virtual {v7, v8}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v8, v7, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 678
    iget-object v7, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v8, "pref_camera2_slender_face_key"

    invoke-virtual {v7, v8}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v8, v7, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    const-string v7, "pref_camera2_beauty_change_key"

    .line 679
    invoke-virtual {p0, v7, v6}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_4

    const-string v8, "on"

    .line 680
    :cond_4
    invoke-virtual {p0, v7, v8, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 682
    iget-object v7, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v8, "pref_camera2_video_beauty_key"

    invoke-virtual {v7, v8}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v8, v7, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 683
    iget-object v7, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v8, "pref_camera2_bokeh_beauty_key"

    invoke-virtual {v7, v8}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v8, v7, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 684
    iget-object v7, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v8, "pref_camera2_front_boken_key"

    invoke-virtual {v7, v8}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v8, v7, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 685
    iget-object v7, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v8, "pref_camera2_manual_exposure_key"

    invoke-virtual {v7, v8}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v8, v7, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 687
    iget-object v7, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v8, "pref_special_poup_key"

    invoke-virtual {v7, v8}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v8, v7, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 688
    iget-object v7, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v8, "pref_camera2_timelapse_value_key"

    invoke-virtual {v7, v8}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v8, v7, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    const-string v7, "pref_camera2_app_focus_key"

    const-string v8, "0"

    .line 690
    invoke-virtual {p0, v7, v8, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    const-string v7, "pref_camera2_app_wb_key"

    .line 691
    invoke-virtual {p0, v7, v8, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    const-string v7, "pref_camera2_app_exptime_key"

    .line 692
    invoke-virtual {p0, v7, v8, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    const-string v7, "pref_camera2_app_iso_key"

    .line 693
    invoke-virtual {p0, v7, v8, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    const-string v7, "pref_camera2_app_ev_key"

    .line 694
    invoke-virtual {p0, v7, v8, v6}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    const-string v7, "pref_camera2_flashmode_key"

    const-string v8, "off"

    .line 695
    invoke-virtual {p0, v7, v8, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1

    :cond_5
    const-string p0, "1"

    .line 697
    invoke-interface {v0, v3, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 698
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private updateMapAndNotify(Ljava/lang/String;)V
    .locals 1

    .line 1125
    iget-boolean v0, p0, Lcom/android/camera/SettingsManager;->isRestoreSettings:Z

    if-eqz v0, :cond_0

    return-void

    .line 1126
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/camera/SettingsManager;->notifyListeners(Ljava/lang/String;)V

    return-void
.end method

.method private upgradeCameraId(Landroid/content/SharedPreferences;I)V
    .locals 0

    .line 445
    invoke-static {p1, p2}, Lcom/android/camera/CameraSettings;->writePreferredCameraId(Landroid/content/SharedPreferences;I)V

    return-void
.end method

.method private upgradeGlobalPreferences(Landroid/content/SharedPreferences;Landroid/content/Context;)V
    .locals 0

    .line 441
    invoke-static {p1, p2}, Lcom/android/camera/CameraSettings;->upgradeOldVersion(Landroid/content/SharedPreferences;Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public CameraSettingNotifyListeners(Ljava/lang/String;)V
    .locals 0

    .line 879
    invoke-direct {p0, p1}, Lcom/android/camera/SettingsManager;->notifyListeners(Ljava/lang/String;)V

    return-void
.end method

.method public clearHDRState([Ljava/lang/String;)V
    .locals 5

    if-eqz p1, :cond_4

    .line 550
    array-length v0, p1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_2

    :cond_0
    const-string v0, "CAM_SettingsManager"

    const-string v2, "clearHDRState"

    .line 551
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 552
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_4

    .line 553
    aget-object v2, p1, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_1

    if-eq v2, v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "pref_camera2_flashmode_key"

    .line 555
    invoke-virtual {p0, v3, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    const-string v4, "off"

    .line 556
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "auto"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    const-string v3, "pref_camera2_hdr_key"

    .line 562
    invoke-static {v2}, Lcom/android/camera/util/CameraUtil;->getRatioCameraId(I)I

    move-result v2

    invoke-virtual {p0, v3, v4, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    :cond_3
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    return-void
.end method

.method public disAbleFlashWhenLowBattery()V
    .locals 3

    .line 592
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v0

    const-string v1, "pref_camera2_flashmode_key"

    const-string v2, "off"

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 593
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getFacingFrontCameraId()I

    move-result v0

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 594
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v0

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 595
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v0

    const-string v1, "pref_camera2_video_flashmode_key"

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 596
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getFacingFrontCameraId()I

    move-result v0

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 597
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMacroDistanceCameraId()I

    move-result v0

    invoke-virtual {p0, v1, v2, v0}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    return-void
.end method

.method public filterHFROptions()V
    .locals 2

    .line 1347
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v1, "pref_camera2_hfr_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1349
    invoke-virtual {v0}, Lcom/android/camera/ListPreference;->reloadInitialEntriesAndEntryValues()V

    .line 1351
    invoke-direct {p0}, Lcom/android/camera/SettingsManager;->getSupportedHighFrameRate()Ljava/util/List;

    move-result-object v1

    .line 1350
    invoke-direct {p0, v0, v1}, Lcom/android/camera/SettingsManager;->filterUnsupportedOptions(Lcom/android/camera/ListPreference;Ljava/util/List;)Z

    :cond_0
    return-void
.end method

.method public filterPictureSizePreferences()V
    .locals 11

    .line 702
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v1, "pref_camera2_picturesize_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 704
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 705
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 706
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 707
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/android/camera/SettingsManager;->getSupportedPictureSize(I)Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x0

    move v7, v6

    .line 708
    :goto_0
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    const-string v9, "CAM_SettingsManager"

    if-ge v7, v8, :cond_0

    .line 709
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "SupportedPictureSize = "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v7, 0x4

    const/4 v8, 0x3

    .line 711
    invoke-virtual {p0, v7, v8, v5}, Lcom/android/camera/SettingsManager;->getMaxRatioPicturesize(IILjava/util/List;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x1

    .line 712
    invoke-virtual {p0, v7, v7, v5}, Lcom/android/camera/SettingsManager;->getMaxRatioPicturesize(IILjava/util/List;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v7, 0x10

    const/16 v8, 0x9

    .line 713
    invoke-virtual {p0, v7, v8, v5}, Lcom/android/camera/SettingsManager;->getMaxRatioPicturesize(IILjava/util/List;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 714
    sget-object v7, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v7, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result v7

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getWideAngleCameraId()I

    move-result v8

    if-eq v7, v8, :cond_1

    .line 715
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result v7

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getConfigMacroDistanceCameraId()I

    move-result v8

    if-eq v7, v8, :cond_1

    .line 716
    sget-object v7, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v7}, Lcom/android/camera/CameraActivity;->getScreenHeight()I

    move-result v7

    sget-object v8, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v8}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result v8

    invoke-virtual {p0, v7, v8, v5}, Lcom/android/camera/SettingsManager;->getMaxRatioPicturesize(IILjava/util/List;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 719
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result v5

    if-eqz v5, :cond_2

    const v5, 0x7f03007e

    goto :goto_1

    :cond_2
    const v5, 0x7f03007d

    .line 721
    :goto_1
    iget-object v7, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    .line 722
    array-length v7, v5

    if-gtz v7, :cond_3

    .line 723
    iget-object v5, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f03007c

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    .line 725
    :cond_3
    invoke-virtual {v0, v5}, Lcom/android/camera/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 726
    invoke-virtual {v0}, Lcom/android/camera/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v5

    move v7, v6

    .line 727
    :goto_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_5

    const-string v8, "null"

    .line 728
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 729
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "pictureSize_key\'s : \'"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v5, v7

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, "\' is not supported"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 732
    :cond_4
    aget-object v8, v5, v7

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 733
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 735
    :cond_5
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/CharSequence;

    .line 736
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/CharSequence;

    .line 737
    :goto_4
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_6

    .line 738
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    aput-object v7, v5, v6

    .line 739
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    aput-object v7, v2, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 741
    :cond_6
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result v3

    invoke-virtual {p0, v1, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 742
    invoke-virtual {v0, p0}, Lcom/android/camera/ListPreference;->setValue(Ljava/lang/String;)V

    .line 743
    invoke-virtual {v0, v5}, Lcom/android/camera/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 744
    invoke-virtual {v0, v2}, Lcom/android/camera/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method public filterVideoSizePreferences(I)V
    .locals 10

    .line 749
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v1, "pref_camera2_video_quality_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 751
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 752
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 753
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 754
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result v5

    invoke-direct {p0, v5}, Lcom/android/camera/SettingsManager;->getSupportedVideoSize(I)Ljava/util/List;

    move-result-object v5

    .line 755
    sget-object v6, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    const-string v7, "null"

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x7f05007b

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v6

    if-nez v6, :cond_0

    .line 756
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const/16 v6, 0x280

    const/16 v8, 0x1e0

    .line 758
    invoke-virtual {p0, v6, v8, v5}, Lcom/android/camera/SettingsManager;->isVideosizeSupported(IILjava/util/List;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_0
    const/16 v6, 0x500

    const/16 v8, 0x2d0

    .line 760
    invoke-virtual {p0, v6, v8, v5}, Lcom/android/camera/SettingsManager;->isVideosizeSupported(IILjava/util/List;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v6, 0x20

    if-ne p1, v6, :cond_1

    .line 761
    sget-object v8, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v8, :cond_1

    invoke-virtual {v8}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f050027

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v8

    if-nez v8, :cond_1

    .line 762
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    const/16 v8, 0x780

    const/16 v9, 0x438

    .line 764
    invoke-virtual {p0, v8, v9, v5}, Lcom/android/camera/SettingsManager;->isVideosizeSupported(IILjava/util/List;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    if-eq p1, v6, :cond_3

    const/16 v6, 0x1f

    if-eq p1, v6, :cond_3

    .line 766
    sget-object p1, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz p1, :cond_2

    .line 768
    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v6, 0x7f05007c

    invoke-virtual {p1, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    const/16 p1, 0xf00

    const/16 v6, 0x870

    .line 771
    invoke-virtual {p0, p1, v6, v5}, Lcom/android/camera/SettingsManager;->isVideosizeSupported(IILjava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 769
    :cond_3
    :goto_2
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 773
    :goto_3
    iget-object p1, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v5, 0x7f0300bc

    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/camera/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 775
    invoke-virtual {v0}, Lcom/android/camera/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object p1

    const/4 v5, 0x0

    move v6, v5

    .line 776
    :goto_4
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v6, v8, :cond_5

    .line 777
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 778
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "videoqulity_key\'s : \'"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v9, p1, v6

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, "\' is not supported"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "CAM_SettingsManager"

    invoke-static {v9, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 781
    :cond_4
    aget-object v8, p1, v6

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 782
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 784
    :cond_5
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/CharSequence;

    .line 785
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/CharSequence;

    .line 786
    :goto_6
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_6

    .line 787
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    aput-object v6, v2, v5

    .line 788
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    aput-object v6, p1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 790
    :cond_6
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result v3

    invoke-virtual {p0, v1, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 791
    invoke-virtual {v0, p0}, Lcom/android/camera/ListPreference;->setValue(Ljava/lang/String;)V

    .line 792
    invoke-virtual {v0, v2}, Lcom/android/camera/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 793
    invoke-virtual {v0, p1}, Lcom/android/camera/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method public getActiveArraySize(I)Landroid/graphics/Rect;
    .locals 0

    .line 2396
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Rect;

    return-object p0
.end method

.method public getCurrentCameraId()I
    .locals 1

    .line 883
    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 884
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p0

    return p0

    :cond_0
    const-string v0, "pref_camera2_id_key"

    .line 885
    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getCurrentModuleProxyIndex()I
    .locals 0

    .line 2400
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result p0

    return p0
.end method

.method public getDeepportraitEnabled()Z
    .locals 1

    const-string v0, "pref_camera2_scenemode_key"

    .line 1951
    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1952
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/16 v0, 0x6f

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getEntries(Ljava/lang/String;)[Ljava/lang/CharSequence;
    .locals 0

    .line 1134
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    if-eqz p0, :cond_0

    .line 1135
    invoke-virtual {p0, p1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1137
    invoke-virtual {p0}, Lcom/android/camera/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getEntryValues(Ljava/lang/String;)[Ljava/lang/CharSequence;
    .locals 0

    .line 1144
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-virtual {p0, p1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1146
    invoke-virtual {p0}, Lcom/android/camera/ListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getEvStep(I)D
    .locals 0

    .line 1759
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_STEP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Rational;

    .line 1761
    invoke-virtual {p0}, Landroid/util/Rational;->doubleValue()D

    move-result-wide p0

    return-wide p0
.end method

.method public getExposureCompensationEntries()[Ljava/lang/CharSequence;
    .locals 1

    .line 1220
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v0, "pref_camera2_exposure_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1222
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public getExposureCompensationEntryValues()[Ljava/lang/CharSequence;
    .locals 1

    .line 1226
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v0, "pref_camera2_exposure_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1228
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ListPreference;->getEntryValues()[Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public getExposureRangeValues(I)[J
    .locals 6

    const-string v0, "CAM_SettingsManager"

    const/4 v1, 0x2

    new-array v1, v1, [J

    .line 1266
    :try_start_0
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isMediaTekPlatform()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 1267
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_EXPOSURE_TIME_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Range;

    .line 1268
    invoke-virtual {p0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const/4 p1, 0x0

    aput-wide v4, v1, p1

    .line 1269
    invoke-virtual {p0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    aput-wide p0, v1, v3

    .line 1270
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "mtk exposure range is "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-wide v2, v1, v3

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 1272
    :cond_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Lcom/android/camera/CaptureModule;->EXPOSURE_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [J
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2

    .line 1273
    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "qcom exposure range is "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-wide v1, p0, v3

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v1, p0

    goto :goto_2

    :catch_0
    move-object v1, p0

    goto :goto_0

    :catch_1
    move-object v1, p0

    goto :goto_1

    :catch_2
    :goto_0
    const-string p0, "IllegalArgumentException Supported exposure range modes is null."

    .line 1282
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :catch_3
    :goto_1
    const-string p0, "Supported exposure range modes is null."

    .line 1280
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-object v1
.end method

.method public getFocalLengths(I)[F
    .locals 0

    .line 2384
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    return-object p0
.end method

.method public getFocusValue(Ljava/lang/String;)F
    .locals 2

    .line 940
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/android/camera/SettingsManager;->mCameraId:I

    invoke-static {v0, v1}, Lcom/android/camera/ComboPreferences;->getLocalSharedPreferencesName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 941
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const/high16 v0, 0x3f000000    # 0.5f

    .line 943
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p0

    return p0
.end method

.method public getHighSpeedVideoConfigs(I)[I
    .locals 0

    .line 845
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Lcom/android/camera/CaptureModule;->highSpeedVideoConfigs:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 848
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getHighSpeedVideoEncoderBitRate(Landroid/media/CamcorderProfile;I)I
    .locals 3

    .line 1721
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, p1, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "x"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1722
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Landroid/media/CamcorderProfile;->videoCodec:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1723
    sget-object v1, Lcom/android/camera/CameraSettings;->VIDEO_ENCODER_BITRATE:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1724
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    .line 1725
    :cond_0
    invoke-virtual {v1, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1726
    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    .line 1728
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No pre-defined bitrate for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_SettingsManager"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1729
    iget p0, p1, Landroid/media/CamcorderProfile;->videoBitRate:I

    mul-int/2addr p0, p2

    iget p1, p1, Landroid/media/CamcorderProfile;->videoFrameRate:I

    div-int/2addr p0, p1

    :goto_0
    return p0
.end method

.method public getInitialCameraId(Landroid/content/SharedPreferences;)I
    .locals 1

    const-string p0, "pref_camera2_id_key"

    const-string v0, "0"

    .line 1163
    invoke-interface {p1, p0, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1164
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getIsSupportedQcfa(I)Z
    .locals 1

    const/4 v0, 0x0

    .line 1961
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Lcom/android/camera/CaptureModule;->IS_SUPPORT_QCFA_SENSOR:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Byte;

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move p0, v0

    :goto_0
    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    move v0, p1

    :cond_0
    return v0
.end method

.method public getIsoRangeValues(I)[I
    .locals 3

    const-string v0, "CAM_SettingsManager"

    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 1291
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_SENSITIVITY_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Range;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1296
    :cond_0
    invoke-virtual {p0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v2, 0x0

    aput p1, v1, v2

    .line 1297
    invoke-virtual {p0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 p1, 0x1

    aput p0, v1, p1
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "IllegalArgumentException Supported iso range is null."

    .line 1301
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_1
    const-string p0, "Supported iso range is null."

    .line 1299
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-object v1
.end method

.method public getMaxRatioPicturesize(IILjava/util/List;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 799
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 800
    invoke-direct {p0, v0}, Lcom/android/camera/SettingsManager;->parseSize(Ljava/lang/String;)Landroid/util/Size;

    move-result-object v1

    .line 801
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v2, v1

    int-to-float v1, p1

    int-to-float v3, p2

    div-float/2addr v1, v3

    sub-float/2addr v2, v1

    .line 803
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3bc49ba6    # 0.006f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    goto :goto_0

    :cond_1
    const-string v0, "null"

    .line 809
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "getMaxRatioSize numerator = "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ";denominator = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ";SizeValue = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_SettingsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public getMaxZoom(I)F
    .locals 3

    .line 1464
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hsh id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_SettingsManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1467
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_AVAILABLE_MAX_DIGITAL_ZOOM:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 1470
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "id = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Lcom/android/camera/util/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1472
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "hsh getMaxZoom = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/high16 p1, 0x41000000    # 8.0f

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p1
.end method

.method public getMaxZoom(Ljava/util/List;)F
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)F"
        }
    .end annotation

    .line 1483
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1484
    invoke-virtual {p0, v1}, Lcom/android/camera/SettingsManager;->getMaxZoom(I)F

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_0

    :cond_0
    return v0
.end method

.method public getMinimumFocusDistance(I)F
    .locals 0

    .line 1749
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_MINIMUM_FOCUS_DISTANCE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 1750
    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public getPhysicalSize(I)Landroid/util/SizeF;
    .locals 0

    .line 2388
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PHYSICAL_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/SizeF;

    return-object p0
.end method

.method public getPixelArraySize(I)Landroid/util/Size;
    .locals 0

    .line 2392
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PIXEL_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Size;

    return-object p0
.end method

.method public getPreferenceGroup()Lcom/android/camera/PreferenceGroup;
    .locals 0

    .line 1130
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    return-object p0
.end method

.method public getQcfaPrefEnabled()Z
    .locals 1

    .line 1942
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v0, "pref_camera2_qcfa_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object p0

    .line 1943
    invoke-virtual {p0}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "enable"

    .line 1944
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getQcfaSupportSize()Landroid/util/Size;
    .locals 1

    .line 1985
    iget v0, p0, Lcom/android/camera/SettingsManager;->mCameraId:I

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getSupportedQcfaDimension(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1987
    iget v0, p0, Lcom/android/camera/SettingsManager;->mCameraId:I

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getSupportedQcfaDimension(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/camera/SettingsManager;->parseSize(Ljava/lang/String;)Landroid/util/Size;

    move-result-object p0

    return-object p0

    .line 1989
    :cond_0
    new-instance p0, Landroid/util/Size;

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Landroid/util/Size;-><init>(II)V

    return-object p0
.end method

.method public getResource(Ljava/lang/String;I)[I
    .locals 0

    .line 1152
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-virtual {p0, p1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object p0

    check-cast p0, Lcom/android/camera/IconListPreference;

    if-eqz p2, :cond_1

    const/4 p1, 0x1

    if-eq p2, p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1157
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/IconListPreference;->getLargeIconIds()[I

    move-result-object p0

    return-object p0

    .line 1155
    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/IconListPreference;->getThumbnailIds()[I

    move-result-object p0

    return-object p0
.end method

.method public getSavePictureFormat()I
    .locals 1

    const-string v0, "pref_camera2_picture_format_key"

    .line 2063
    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 2065
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getSensorActiveArraySize(I)Landroid/graphics/Rect;
    .locals 0

    .line 1477
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Rect;

    return-object p0
.end method

.method public getSensorModeTable(I)[I
    .locals 0

    .line 835
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Lcom/android/camera/CaptureModule;->sensorModeTable:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 837
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getSensorOrientation(I)I
    .locals 0

    .line 2380
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getStreamConfigurationMap(I)Landroid/hardware/camera2/params/StreamConfigurationMap;
    .locals 0

    .line 1794
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 1795
    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    return-object p0
.end method

.method public getSupportedAntiBandingLevelAvailableModes(I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2002
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_ANTIBANDING_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    .line 2004
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 2005
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p0, v1

    .line 2006
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public getSupportedColorEffects(I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1799
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AVAILABLE_EFFECTS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    .line 1801
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1802
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p0, v1

    .line 1803
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public getSupportedEvRange(I)Landroid/util/Range;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1754
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 1755
    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Range;

    return-object p0
.end method

.method public getSupportedHdrAvailableModes(I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string p0, "enable"

    const-string p1, "disable"

    .line 2027
    filled-new-array {p0, p1}, [Ljava/lang/String;

    move-result-object p0

    .line 2028
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    .line 2029
    aget-object v1, p0, v0

    .line 2030
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public getSupportedHighSpeedVideoFPSRange(ILandroid/util/Size;)[Landroid/util/Range;
    .locals 0

    .line 1714
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 1716
    invoke-virtual {p0, p2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getHighSpeedVideoFpsRangesFor(Landroid/util/Size;)[Landroid/util/Range;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedHighSpeedVideoSize(I)[Landroid/util/Size;
    .locals 0

    .line 1708
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 1710
    invoke-virtual {p0}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getHighSpeedVideoSizes()[Landroid/util/Size;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedInstantAecAvailableModes(I)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "Supported instant aec modes is null."

    const-string v1, "CAM_SettingsManager"

    .line 1921
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1924
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Lcom/android/camera/CaptureModule;->InstantAecAvailableModes:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1929
    :cond_0
    array-length p1, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p1, :cond_1

    aget v4, p0, v3

    .line 1930
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1935
    :catch_0
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 1933
    :catch_1
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-object v2
.end method

.method public getSupportedNoiseReductionModes(I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1879
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->NOISE_REDUCTION_AVAILABLE_NOISE_REDUCTION_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    .line 1881
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_1

    .line 1883
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget v2, p0, v1

    .line 1884
    invoke-static {v2}, Lcom/android/camera/util/SettingTranslation;->getNoiseReduction(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1885
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method public getSupportedOutputSize(II)[Landroid/util/Size;
    .locals 0

    .line 1674
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 1676
    invoke-virtual {p0, p2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedOutputSize(ILjava/lang/Class;)[Landroid/util/Size;
    .locals 0

    .line 1680
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 1682
    invoke-virtual {p0, p2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedPictureSize(I)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "CAM_SettingsManager"

    .line 1631
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1633
    :try_start_0
    iget-object v2, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v2, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/camera2/params/StreamConfigurationMap;

    const/16 v3, 0x100

    .line 1635
    invoke-virtual {v2, v3}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object v4

    .line 1637
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getDeepportraitEnabled()Z

    move-result v5

    .line 1639
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getQcfaPrefEnabled()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {p0, p1}, Lcom/android/camera/SettingsManager;->getIsSupportedQcfa(I)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1640
    invoke-virtual {p0, p1}, Lcom/android/camera/SettingsManager;->getSupportedQcfaDimension(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1642
    :cond_0
    invoke-virtual {v2, v3}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getHighResolutionOutputSizes(I)[Landroid/util/Size;

    move-result-object p0

    .line 1643
    sget-object v2, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    if-eqz p0, :cond_1

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v6, 0x7f050049

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    if-eqz v2, :cond_1

    move v2, v3

    .line 1644
    :goto_0
    array-length v6, p0

    if-ge v2, v6, :cond_1

    .line 1645
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "supported highResSizes"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, p0, v2

    invoke-virtual {v7}, Landroid/util/Size;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1646
    aget-object v6, p0, v2

    invoke-virtual {v6}, Landroid/util/Size;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz v4, :cond_4

    .line 1650
    :goto_1
    array-length p0, v4

    if-ge v3, p0, :cond_4

    if-eqz v5, :cond_2

    .line 1652
    aget-object p0, v4, v3

    .line 1653
    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result p0

    aget-object v2, v4, v3

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-static {p0, v2}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v2, 0x2d0

    if-lt p0, v2, :cond_3

    aget-object p0, v4, v3

    .line 1654
    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result p0

    aget-object v2, v4, v3

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-static {p0, v2}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/16 v2, 0x400

    if-gt p0, v2, :cond_2

    goto :goto_2

    .line 1658
    :cond_2
    aget-object p0, v4, v3

    invoke-virtual {p0}, Landroid/util/Size;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catch_0
    move-exception p0

    .line 1662
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cameraId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Lcom/android/camera/util/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4
    return-object v1
.end method

.method public getSupportedQcfaDimension(I)Ljava/lang/String;
    .locals 2

    .line 1969
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Lcom/android/camera/CaptureModule;->QCFA_SUPPORT_DIMENSION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 1974
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    .line 1975
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_2

    .line 1976
    aget v1, p0, v0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-nez v0, :cond_1

    const-string v1, "x"

    .line 1978
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1981
    :cond_2
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedSaturationLevelAvailableModes(I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/16 p0, 0xb

    new-array p1, p0, [I

    .line 1993
    fill-array-data p1, :array_0

    .line 1994
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_0

    .line 1995
    aget v2, p1, v1

    .line 1996
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
    .end array-data
.end method

.method public getSupportedStatsVisualizerAvailableModes(I)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 p0, 0x2

    const/4 p1, 0x3

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 2012
    filled-new-array {v0, v1, p0, p1}, [I

    move-result-object p0

    .line 2019
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    .line 2020
    aget v1, p0, v0

    .line 2021
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public getSupportedThumbnailSizes(I)[Landroid/util/Size;
    .locals 0

    .line 1669
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->JPEG_AVAILABLE_THUMBNAIL_SIZES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/util/Size;

    return-object p0
.end method

.method public getSupportedVideoEncoderProfile(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2036
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const-string v0, "off"

    .line 2037
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2038
    sget-object v0, Lcom/android/camera/SettingsManager;->VIDEO_ENCODER_PROFILE_TABLE:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2039
    sget-object v0, Lcom/android/camera/SettingsManager;->VIDEO_ENCODER_PROFILE_TABLE:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-object p0
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "pref_camera2_id_key"

    .line 889
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 890
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    if-eqz v0, :cond_0

    .line 891
    invoke-virtual {v0, p1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 893
    invoke-virtual {v0}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 898
    :cond_0
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/camera/ComboPreferences;->getGlobalSharedPreferencesName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 899
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, 0x0

    .line 901
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValue(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 905
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/android/camera/ComboPreferences;->getLocalSharedPreferencesName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    .line 906
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 p2, 0x0

    .line 908
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValueIndex(Ljava/lang/String;)I
    .locals 0

    .line 912
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-virtual {p0, p1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 921
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/ListPreference;->getCurrentIndex()I

    move-result p0

    return p0
.end method

.method public getWBColorTemperatureRangeValues(I)[I
    .locals 2

    const-string v0, "CAM_SettingsManager"

    const/4 v1, 0x0

    .line 1234
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Lcom/android/camera/CaptureModule;->WB_COLOR_TEMPERATURE_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2

    if-nez p0, :cond_0

    :try_start_1
    const-string p1, "Supported exposure range get null."

    .line 1236
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    :catch_0
    move-object v1, p0

    goto :goto_0

    :catch_1
    move-object v1, p0

    goto :goto_1

    :catch_2
    :goto_0
    const-string p0, "Supported exposure range modes occur IllegalArgumentException."

    .line 1242
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :catch_3
    :goto_1
    const-string p0, "Supported exposure range modes is null."

    .line 1240
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    move-object p0, v1

    :cond_0
    return-object p0
.end method

.method public getWBGainsRangeValues(I)[F
    .locals 2

    const-string v0, "CAM_SettingsManager"

    const/4 v1, 0x0

    .line 1250
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Lcom/android/camera/CaptureModule;->WB_RGB_GAINS_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2

    if-nez p0, :cond_0

    :try_start_1
    const-string p1, "Supported gains range get null."

    .line 1252
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    :catch_0
    move-object v1, p0

    goto :goto_0

    :catch_1
    move-object v1, p0

    goto :goto_1

    :catch_2
    :goto_0
    const-string p0, "Supported gains range modes occur IllegalArgumentException."

    .line 1258
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :catch_3
    :goto_1
    const-string p0, "Supported gains range modes is null."

    .line 1256
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    move-object p0, v1

    :cond_0
    return-object p0
.end method

.method public hasBackCamera()Z
    .locals 0

    .line 1307
    iget-boolean p0, p0, Lcom/android/camera/SettingsManager;->mHasBackCamera:Z

    return p0
.end method

.method public hasFrontCamera()Z
    .locals 0

    .line 1311
    iget-boolean p0, p0, Lcom/android/camera/SettingsManager;->mHasFrontCamera:Z

    return p0
.end method

.method public init()V
    .locals 9

    const-string v0, "SettingsManager init"

    const-string v1, "CAM_SettingsManager"

    .line 465
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferences:Lcom/android/camera/ComboPreferences;

    invoke-virtual {v0}, Lcom/android/camera/ComboPreferences;->getGlobal()Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0, v2}, Lcom/android/camera/SettingsManager;->upgradeGlobalPreferences(Landroid/content/SharedPreferences;Landroid/content/Context;)V

    .line 467
    new-instance v0, Lcom/android/camera/PreferenceInflater;

    iget-object v2, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/android/camera/PreferenceInflater;-><init>(Landroid/content/Context;)V

    const v2, 0x7f150001

    .line 469
    invoke-virtual {v0, v2}, Lcom/android/camera/PreferenceInflater;->inflate(I)Lcom/android/camera/CameraPreference;

    move-result-object v0

    check-cast v0, Lcom/android/camera/PreferenceGroup;

    iput-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    .line 471
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    const-string v2, "camera"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 472
    sget-object v2, Lcom/android/camera/SettingsManager;->mCameraCallback:Landroid/hardware/camera2/CameraManager$AvailabilityCallback;

    if-eqz v2, :cond_0

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/CameraManager;->unregisterAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;)V

    :cond_0
    const/4 v2, 0x1

    .line 487
    :try_start_0
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v3

    .line 488
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cameraIdList size ="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v5, v3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x0

    .line 489
    :goto_0
    array-length v5, v3

    if-ge v4, v5, :cond_3

    .line 490
    aget-object v5, v3, v4

    .line 491
    invoke-virtual {v0, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v6

    .line 492
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-nez v7, :cond_1

    const-string v8, "1"

    .line 493
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 494
    iput-boolean v2, p0, Lcom/android/camera/SettingsManager;->mHasFrontCamera:Z

    goto :goto_1

    :cond_1
    if-ne v7, v2, :cond_2

    const-string v7, "0"

    .line 495
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 496
    iput-boolean v2, p0, Lcom/android/camera/SettingsManager;->mHasBackCamera:Z

    .line 497
    iget-object v5, p0, Lcom/android/camera/SettingsManager;->mPreferences:Lcom/android/camera/ComboPreferences;

    invoke-virtual {v5}, Lcom/android/camera/ComboPreferences;->getGlobal()Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-direct {p0, v5, v4}, Lcom/android/camera/SettingsManager;->upgradeCameraId(Landroid/content/SharedPreferences;I)V

    .line 500
    :cond_2
    :goto_1
    iget-object v5, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 503
    :cond_3
    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-nez v0, :cond_4

    .line 505
    invoke-direct {p0, v3}, Lcom/android/camera/SettingsManager;->clearFlashState([Ljava/lang/String;)V

    .line 507
    :cond_4
    invoke-direct {p0}, Lcom/android/camera/SettingsManager;->initFlashState()V

    .line 508
    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v0, :cond_5

    iget-boolean v3, p0, Lcom/android/camera/SettingsManager;->mHasFrontCamera:Z

    if-eqz v3, :cond_5

    iget-boolean v3, p0, Lcom/android/camera/SettingsManager;->mHasBackCamera:Z

    if-eqz v3, :cond_5

    invoke-virtual {v0, v2}, Lcom/android/camera/CameraActivity;->setSwitcherImageVisible(Z)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 510
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    .line 512
    :cond_5
    :goto_2
    sput-boolean v2, Lcom/android/camera/SettingsManager;->mInitialized:Z

    .line 513
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mInitConditionVariable:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    .line 514
    invoke-direct {p0}, Lcom/android/camera/SettingsManager;->buildCameraId()V

    .line 515
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferences:Lcom/android/camera/ComboPreferences;

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getInitialCameraId(Landroid/content/SharedPreferences;)I

    move-result v0

    .line 516
    invoke-direct {p0, v0}, Lcom/android/camera/SettingsManager;->setLocalIdAndInitialize(I)V

    const-string p0, "SettingsManager init end"

    .line 517
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public initVideoRatio(Ljava/lang/String;I)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 1010
    :cond_0
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/android/camera/ComboPreferences;->getLocalSharedPreferencesName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    .line 1011
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 1013
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p2, "pref_camera2_video_aspect_ratio_key"

    .line 1014
    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1015
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public initialized()Z
    .locals 0

    .line 537
    sget-boolean p0, Lcom/android/camera/SettingsManager;->mInitialized:Z

    return p0
.end method

.method public isAutoExposureRegionSupported(I)Z
    .locals 0

    .line 1531
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_0

    .line 1533
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isAutoExposureRegionSupported(Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 1503
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1504
    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->isAutoExposureRegionSupported(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public isAutoFocusRegionSupported(I)Z
    .locals 0

    .line 1537
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AF:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_0

    .line 1539
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isAutoFocusRegionSupported(Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 1495
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1496
    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->isAutoFocusRegionSupported(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public isBackBokehSupported()Z
    .locals 1

    .line 1588
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f050033

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xc

    .line 1589
    invoke-static {p0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isBsgcAvailable(I)Z
    .locals 3

    const/4 v0, 0x0

    .line 1567
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v1, Lcom/android/camera/CaptureModule;->bsgcAvailable:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Byte;

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    move v0, p1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1570
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "CAM_SettingsManager"

    invoke-static {v1, p1, p0}, Lcom/android/camera/util/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return v0
.end method

.method public isCamera2HDRSupport()Z
    .locals 1

    const-string v0, "pref_camera2_hdr_key"

    .line 2058
    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "enable"

    .line 2059
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isDeveloperEnabled()Z
    .locals 2

    .line 2173
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    .line 2174
    invoke-static {p0}, Lcom/android/camera/ComboPreferences;->getGlobalSharedPreferencesName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 2173
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "pref_camera2_developer_menu_key"

    .line 2176
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public isFaceDetectionSupported(I)Z
    .locals 4

    .line 1553
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->STATISTICS_INFO_AVAILABLE_FACE_DETECT_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 1554
    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    .line 1556
    array-length v0, p0

    move v1, p1

    :goto_0
    if-ge v1, v0, :cond_1

    aget v2, p0, v1

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    return v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return p1
.end method

.method public isFacingFront(I)Z
    .locals 3

    const/4 v0, 0x0

    .line 1579
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    move v0, p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1581
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "id = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "CAM_SettingsManager"

    invoke-static {v1, p1, p0}, Lcom/android/camera/util/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return v0
.end method

.method public isFixedFocus(I)Z
    .locals 0

    .line 1543
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_MINIMUM_FOCUS_DISTANCE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    if-eqz p0, :cond_1

    .line 1545
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    const/4 p1, 0x0

    cmpl-float p0, p0, p1

    if-eqz p0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->getZoomValue()F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public isFlashSupported(I)Z
    .locals 1

    .line 1615
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1617
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "id = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_SettingsManager"

    invoke-static {p1, p0}, Lcom/android/camera/util/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isFrontBokehSupported()Z
    .locals 1

    .line 1593
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f050041

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xc

    .line 1594
    invoke-static {p0}, Lcom/android/camera/ModuleProxyFactory;->isSupportModuleProxy(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isFrontSoftLightSupported()Z
    .locals 2

    .line 1598
    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v0, :cond_1

    .line 1599
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1600
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1601
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1602
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0xe

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1603
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1604
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x1e

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1605
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const/16 v1, 0x1f

    if-ne v0, v1, :cond_1

    :cond_0
    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1606
    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 1607
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isFrontSoftLightSupported = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_SettingsManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public isHighFrameRateNeedChangeSize(Ljava/lang/String;)Z
    .locals 0

    const-string p0, "1920x1080"

    .line 1394
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "3840x2160"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 1395
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 p1, 0x20

    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public isStatsVisualizerSupport()I
    .locals 1

    const-string v0, "pref_camera2_stats_visualizer_key"

    .line 2045
    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 2051
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public isSupportAIScene()Z
    .locals 0

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isSupportMartProperty()Z
    .locals 1

    .line 2234
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f050085

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isSupportMixedZoom()Z
    .locals 1

    .line 2252
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->isSupportMixedZoomModule()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 2253
    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSupportMixedZoomModule()Z
    .locals 1

    .line 2260
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2261
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2262
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0xb

    if-eq p0, v0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2263
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0x1e

    if-eq p0, v0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2264
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0x8

    if-eq p0, v0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2265
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0x1f

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public isSupportPicauto()Z
    .locals 1

    .line 2222
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->isSupportAIScene()Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2223
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f05004a

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public isSupportRestoreSettings()Z
    .locals 1

    .line 2245
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f05005e

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSupportSetting48M()Z
    .locals 1

    .line 2238
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f05002a

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSupportTimeWaterMark()Z
    .locals 1

    .line 2230
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f05006d

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public isSupportWideAngleModule()Z
    .locals 3

    .line 2345
    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result v0

    const-string v1, "pref_camera2_id_key"

    .line 2346
    invoke-virtual {p0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 2347
    sget-object v2, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2348
    sget-object v1, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    .line 2349
    :cond_0
    invoke-virtual {p0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    return v1

    :cond_1
    if-eqz v0, :cond_3

    const/16 p0, 0x1e

    if-eq v0, p0, :cond_3

    const/16 p0, 0x8

    if-eq v0, p0, :cond_3

    const/16 p0, 0x1f

    if-eq v0, p0, :cond_3

    const/16 p0, 0x9

    if-ne v0, p0, :cond_2

    goto :goto_0

    :cond_2
    return v1

    :cond_3
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public isSupportZoom()Z
    .locals 1

    .line 2294
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->isSupportZoomViewModule()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->isSupportZoomModule()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public isSupportZoomModule()Z
    .locals 2

    .line 2272
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0x13

    if-eq p0, v0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2273
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0x8

    if-eq p0, v0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2274
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0x1f

    if-eq p0, v0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2275
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0x25

    if-eq p0, v0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2276
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0x32

    if-eq p0, v0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2277
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0xc

    if-eq p0, v0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2278
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v0, 0x9

    if-eq p0, v0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2279
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2280
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2281
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->isDeepZoom()Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2282
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->isModePopupShow()Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2283
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/IModuleProxy;->isSettingPopupShow()Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2284
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModule()Lcom/android/camera/CaptureModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureModule;->isTakingPicture()Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2285
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2286
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v1, 0xe

    if-eq p0, v1, :cond_1

    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 2287
    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndex()I

    move-result p0

    const/16 v1, 0x1e

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    return v0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSupportZoomViewModule()Z
    .locals 2

    .line 2299
    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v0

    const-string v1, "pref_camera2_id_key"

    .line 2300
    invoke-virtual {p0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 2301
    invoke-virtual {p0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    return v1

    :cond_0
    if-eqz v0, :cond_2

    const/16 p0, 0x1e

    if-eq v0, p0, :cond_2

    const/16 p0, 0x8

    if-eq v0, p0, :cond_2

    const/16 p0, 0x1f

    if-eq v0, p0, :cond_2

    const/16 p0, 0x9

    if-eq v0, p0, :cond_2

    const/4 p0, 0x2

    if-ne v0, p0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public isSupportedVideoArceis()Z
    .locals 6

    .line 2362
    sget-object p0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f050084

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 2363
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    sget-object v1, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v1}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxy()Lcom/android/camera/IModuleProxy;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/IModuleProxy;->getCameraID()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/camera/SettingsManager;->isFacingFront(I)Z

    move-result p0

    .line 2364
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v2, "pref_camera2_wide_angle_state_key"

    invoke-virtual {v1, v2}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2366
    sget-object v2, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Lcom/android/camera/CameraActivity;->getCurrentModuleProxyIndexForQuick()I

    move-result v2

    const/16 v3, 0x1e

    const/4 v4, 0x1

    if-eq v2, v3, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    move v2, v0

    .line 2367
    :goto_0
    sget-object v3, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f05007c

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2368
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    const-string v5, "pref_camera2_video_quality_key"

    invoke-virtual {v3, v5}, Lcom/android/camera/SettingsManager;->getValueIndex(Ljava/lang/String;)I

    move-result v3

    const/4 v5, 0x2

    if-ne v3, v5, :cond_2

    move v3, v4

    goto :goto_1

    :cond_2
    move v3, v0

    :goto_1
    or-int/2addr v2, v3

    .line 2369
    sget-object v3, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v3}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f05001a

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "on"

    .line 2370
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    if-eqz p0, :cond_4

    :cond_3
    move v0, v4

    :cond_4
    or-int/2addr v2, v0

    :cond_5
    xor-int/lit8 p0, v2, 0x1

    return p0
.end method

.method public isVideosizeSupported(IILjava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 815
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 816
    invoke-direct {p0, v0}, Lcom/android/camera/SettingsManager;->parseSize(Ljava/lang/String;)Landroid/util/Size;

    move-result-object v1

    .line 817
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v2

    if-ne p1, v2, :cond_0

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    if-ne p2, v1, :cond_0

    goto :goto_0

    :cond_1
    const-string v0, "null"

    .line 822
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "getVideosizeSupported numerator = "

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ";denominator = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ";SizeValue = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "CAM_SettingsManager"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public isZSLInAppEnabled()Z
    .locals 2

    const-string v0, "pref_camera2_zsl_key"

    .line 2079
    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2080
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    const v1, 0x7f120425

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    if-eqz v0, :cond_0

    .line 2081
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 2083
    :cond_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v0, "pref_camera2_scenemode_key"

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "10"

    .line 2082
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 2085
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "4"

    .line 2084
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public isZSLInHALEnabled()Z
    .locals 2

    const-string v0, "pref_camera2_zsl_key"

    .line 2069
    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2070
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    const v1, 0x7f120427

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    if-eqz v0, :cond_0

    .line 2071
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isZZHDRSupported()Z
    .locals 1

    .line 1521
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object v0, Lcom/android/camera/CaptureModule;->support_video_hdr_modes:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 1522
    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1524
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "cannot find vendor tag: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/android/camera/CaptureModule;->support_video_hdr_modes:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 1525
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCharacteristics$Key;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CAM_SettingsManager"

    .line 1524
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_0

    .line 1527
    array-length p0, p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public isZoomSupported(I)Z
    .locals 0

    .line 1490
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraCharacteristics;

    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_AVAILABLE_MAX_DIGITAL_ZOOM:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    cmpl-float p0, p0, p1

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isZoomSupported(Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 1511
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1512
    invoke-virtual {p0, v0}, Lcom/android/camera/SettingsManager;->isZoomSupported(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public keyNeedRemainCameraID(Ljava/lang/String;)Z
    .locals 4

    .line 628
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->keysNeedCameraID:[Ljava/lang/String;

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    .line 629
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public registerListener(Lcom/android/camera/SettingsManager$Listener;)V
    .locals 1

    .line 854
    sget-object v0, Lcom/android/camera/SettingsManager;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 855
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 856
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public reinit(I)V
    .locals 2

    .line 545
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SettingsManager reinit "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CAM_SettingsManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    invoke-direct {p0, p1}, Lcom/android/camera/SettingsManager;->setLocalIdAndInitialize(I)V

    return-void
.end method

.method public replaceInstance(Lcom/android/camera/SettingsManager;Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 434
    sget-object p0, Lcom/android/camera/SettingsManager;->lock:Ljava/lang/Object;

    monitor-enter p0

    .line 435
    :try_start_0
    sput-object p1, Lcom/android/camera/SettingsManager;->sInstance:Lcom/android/camera/SettingsManager;

    .line 436
    sput-object p2, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    .line 437
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public resetCountDownTime()V
    .locals 4

    .line 2142
    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1206ee

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getMainCameraId()I

    move-result v2

    const-string v3, "pref_camera2_timer_key"

    invoke-virtual {p0, v3, v0, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    .line 2143
    sget-object v0, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getFacingFrontCameraId()I

    move-result v1

    invoke-virtual {p0, v3, v0, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    return-void
.end method

.method public resetSettingsOnResume()V
    .locals 4

    const-string v0, "CAM_SettingsManager"

    const-string v1, "resetSettingsOnResume"

    .line 2147
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2148
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 2150
    sget-object v2, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f12071f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera2_video_flashmode_key"

    invoke-virtual {p0, v3, v2, v1}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public restoreSettings()V
    .locals 1

    const/4 v0, 0x1

    .line 2134
    iput-boolean v0, p0, Lcom/android/camera/SettingsManager;->isRestoreSettings:Z

    .line 2135
    invoke-direct {p0}, Lcom/android/camera/SettingsManager;->clearPerCameraPreferences()V

    .line 2136
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->init()V

    const/4 v0, 0x0

    .line 2137
    iput-boolean v0, p0, Lcom/android/camera/SettingsManager;->isRestoreSettings:Z

    return-void
.end method

.method public setFocusDistance(Ljava/lang/String;ZFF)V
    .locals 0

    const/4 p2, 0x0

    cmpl-float p2, p3, p2

    if-ltz p2, :cond_0

    mul-float/2addr p3, p4

    .line 1099
    invoke-direct {p0, p1, p3}, Lcom/android/camera/SettingsManager;->setFocusValue(Ljava/lang/String;F)Z

    :cond_0
    return-void
.end method

.method public setIsoValue(Ljava/lang/String;ZFI)V
    .locals 0

    const/4 p2, 0x0

    cmpl-float p2, p3, p2

    if-ltz p2, :cond_0

    int-to-float p2, p4

    mul-float/2addr p3, p2

    float-to-int p2, p3

    .line 1113
    invoke-direct {p0, p1, p2}, Lcom/android/camera/SettingsManager;->setIsoPref(Ljava/lang/String;I)Z

    :cond_0
    return-void
.end method

.method public setPictureSizeForLogicalCam(I)V
    .locals 7

    .line 1030
    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 1031
    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1035
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result v1

    .line 1036
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setPictureSizeForLogicalCam curId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CAM_SettingsManager"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1037
    invoke-static {}, Lcom/android/camera/CameraHolder;->instance()Lcom/android/camera/CameraHolder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraHolder;->getBackCameraId()I

    move-result v2

    if-eq v1, v2, :cond_0

    if-eq v1, v0, :cond_0

    return-void

    .line 1038
    :cond_0
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 1039
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setPictureSizeForLogicalCam backCameraId = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/camera/CameraHolder;->instance()Lcom/android/camera/CameraHolder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/CameraHolder;->getBackCameraId()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ";backLogicalId = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_6

    .line 1041
    invoke-static {}, Lcom/android/camera/CameraHolder;->instance()Lcom/android/camera/CameraHolder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/CameraHolder;->getBackCameraId()I

    move-result v4

    if-eq v2, v4, :cond_1

    if-eq v2, v0, :cond_1

    goto :goto_2

    .line 1042
    :cond_1
    invoke-virtual {p0, v2}, Lcom/android/camera/SettingsManager;->getSupportedPictureSize(I)Ljava/util/List;

    move-result-object v4

    if-eqz p1, :cond_5

    const/4 v5, 0x1

    if-eq p1, v5, :cond_4

    const/4 v5, 0x2

    if-eq p1, v5, :cond_3

    .line 1055
    sget-object v5, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Lcom/android/camera/CameraActivity;->getScreenHeight()I

    move-result v5

    sget-object v6, Lcom/android/camera/SettingsManager;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {v6}, Lcom/android/camera/CameraActivity;->getScreenWidth()I

    move-result v6

    invoke-virtual {p0, v5, v6, v4}, Lcom/android/camera/SettingsManager;->getMaxRatioPicturesize(IILjava/util/List;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_2
    const-string v4, ""

    goto :goto_1

    :cond_3
    const/16 v5, 0x10

    const/16 v6, 0x9

    .line 1052
    invoke-virtual {p0, v5, v6, v4}, Lcom/android/camera/SettingsManager;->getMaxRatioPicturesize(IILjava/util/List;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 1049
    :cond_4
    invoke-virtual {p0, v5, v5, v4}, Lcom/android/camera/SettingsManager;->getMaxRatioPicturesize(IILjava/util/List;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_5
    const/4 v5, 0x4

    const/4 v6, 0x3

    .line 1046
    invoke-virtual {p0, v5, v6, v4}, Lcom/android/camera/SettingsManager;->getMaxRatioPicturesize(IILjava/util/List;)Ljava/lang/String;

    move-result-object v4

    .line 1058
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setPictureSizeForLogicalCam i = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ";value = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v5, "pref_camera2_picturesize_key"

    .line 1059
    invoke-virtual {p0, v5, v4, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method

.method public setValue(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 967
    :cond_0
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1, p1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, v2

    .line 968
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setValue key = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", value = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", pref = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CAM_SettingsManager"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, "pref_camera2_id_key"

    .line 970
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_2

    const-string p2, "0"

    :cond_2
    const/4 v3, 0x1

    if-nez v1, :cond_4

    .line 972
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/camera/ComboPreferences;->getGlobalSharedPreferencesName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 973
    iget-object v4, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 975
    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 976
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 977
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 978
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 979
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 980
    invoke-direct {p0, p1}, Lcom/android/camera/SettingsManager;->updateMapAndNotify(Ljava/lang/String;)V

    return v3

    :cond_3
    return v0

    .line 985
    :cond_4
    invoke-virtual {v1}, Lcom/android/camera/ListPreference;->reloadValue()V

    .line 986
    invoke-virtual {v1}, Lcom/android/camera/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    return v3

    .line 987
    :cond_5
    invoke-virtual {v1, p2}, Lcom/android/camera/ListPreference;->setValue(Ljava/lang/String;)V

    .line 988
    invoke-direct {p0, p1}, Lcom/android/camera/SettingsManager;->updateMapAndNotify(Ljava/lang/String;)V

    return v3
.end method

.method public setValue(Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    .line 994
    :cond_0
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-static {v1, p3}, Lcom/android/camera/ComboPreferences;->getLocalSharedPreferencesName(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p3

    .line 995
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p3, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p3

    const/4 v1, 0x0

    .line 997
    invoke-interface {p3, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 998
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 999
    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    .line 1000
    invoke-interface {p3, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1001
    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1002
    invoke-direct {p0, p1}, Lcom/android/camera/SettingsManager;->updateMapAndNotify(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method public setValueIndex(Ljava/lang/String;I)V
    .locals 1

    .line 1019
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    invoke-virtual {v0, p1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1021
    invoke-virtual {v0, p2}, Lcom/android/camera/ListPreference;->setValueIndex(I)V

    .line 1022
    invoke-virtual {p0, p1}, Lcom/android/camera/SettingsManager;->keyNeedRemainCameraID(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 1025
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/camera/SettingsManager;->updateMapAndNotify(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public setVideoQualityForLogicalCam(I)V
    .locals 7

    .line 1064
    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1065
    invoke-static {}, Lcom/android/camera/SettingsManager;->getDualZoomId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1069
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result v1

    .line 1070
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setVideoQualityForLogicalCam curId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CAM_SettingsManager"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1071
    invoke-static {}, Lcom/android/camera/CameraHolder;->instance()Lcom/android/camera/CameraHolder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/CameraHolder;->getBackCameraId()I

    move-result v2

    if-eq v1, v2, :cond_0

    if-eq v1, v0, :cond_0

    return-void

    .line 1072
    :cond_0
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mCharacteristics:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 1073
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setVideoQualityForLogicalCam backCameraId = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/camera/CameraHolder;->instance()Lcom/android/camera/CameraHolder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/CameraHolder;->getBackCameraId()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ";backLogicalId = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    .line 1075
    invoke-static {}, Lcom/android/camera/CameraHolder;->instance()Lcom/android/camera/CameraHolder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/camera/CameraHolder;->getBackCameraId()I

    move-result v4

    if-eq v2, v4, :cond_1

    if-eq v2, v0, :cond_1

    goto :goto_2

    .line 1076
    :cond_1
    invoke-direct {p0, v2}, Lcom/android/camera/SettingsManager;->getSupportedVideoSize(I)Ljava/util/List;

    move-result-object v4

    if-eqz p1, :cond_4

    const/4 v5, 0x1

    if-eq p1, v5, :cond_3

    const/4 v5, 0x2

    if-eq p1, v5, :cond_2

    const/16 v5, 0xf00

    const/16 v6, 0x870

    .line 1089
    invoke-virtual {p0, v5, v6, v4}, Lcom/android/camera/SettingsManager;->isVideosizeSupported(IILjava/util/List;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_2
    const/16 v5, 0x780

    const/16 v6, 0x438

    .line 1086
    invoke-virtual {p0, v5, v6, v4}, Lcom/android/camera/SettingsManager;->isVideosizeSupported(IILjava/util/List;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_3
    const/16 v5, 0x500

    const/16 v6, 0x2d0

    .line 1083
    invoke-virtual {p0, v5, v6, v4}, Lcom/android/camera/SettingsManager;->isVideosizeSupported(IILjava/util/List;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_4
    const/16 v5, 0x280

    const/16 v6, 0x1e0

    .line 1080
    invoke-virtual {p0, v5, v6, v4}, Lcom/android/camera/SettingsManager;->isVideosizeSupported(IILjava/util/List;)Ljava/lang/String;

    move-result-object v4

    .line 1092
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setVideoQualityForLogicalCam i = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ";value = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v5, "pref_camera2_video_quality_key"

    .line 1093
    invoke-virtual {p0, v5, v4, v2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;I)Z

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method public settingsStored()Z
    .locals 3

    .line 619
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/camera/ComboPreferences;->getGlobalSharedPreferencesName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 620
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "pref_camera2_settings_init_state"

    const/4 v2, 0x0

    .line 622
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public unregisterListener(Lcom/android/camera/SettingsManager$Listener;)V
    .locals 1

    .line 861
    sget-object v0, Lcom/android/camera/SettingsManager;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 862
    :try_start_0
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 863
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public updateQcfaPictureSize()V
    .locals 3

    .line 449
    iget-object v0, p0, Lcom/android/camera/SettingsManager;->mPreferenceGroup:Lcom/android/camera/PreferenceGroup;

    const-string v1, "pref_camera2_picturesize_key"

    invoke-virtual {v0, v1}, Lcom/android/camera/PreferenceGroup;->findPreference(Ljava/lang/String;)Lcom/android/camera/ListPreference;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 451
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f03007c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 453
    iget-object v1, p0, Lcom/android/camera/SettingsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f03007f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/camera/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 456
    invoke-virtual {p0}, Lcom/android/camera/SettingsManager;->getCurrentCameraId()I

    move-result v1

    .line 455
    invoke-virtual {p0, v1}, Lcom/android/camera/SettingsManager;->getSupportedPictureSize(I)Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/camera/SettingsManager;->filterUnsupportedOptions(Lcom/android/camera/ListPreference;Ljava/util/List;)Z

    :cond_0
    return-void
.end method

.method public waitInitialized()V
    .locals 2

    .line 541
    iget-object p0, p0, Lcom/android/camera/SettingsManager;->mInitConditionVariable:Landroid/os/ConditionVariable;

    const-wide/16 v0, 0x1f4

    invoke-virtual {p0, v0, v1}, Landroid/os/ConditionVariable;->block(J)Z

    return-void
.end method
