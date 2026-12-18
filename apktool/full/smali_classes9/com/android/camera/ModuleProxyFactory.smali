.class public Lcom/android/camera/ModuleProxyFactory;
.super Ljava/lang/Object;
.source "ModuleProxyFactory.java"


# static fields
.field public static final MODULE_INDEX_END:I = 0x32

.field public static final MODULE_INDEX_START:I = 0x0

.field public static final MODULE_PHOTO_INDEX_END:I = 0x14

.field public static final MODULE_PHOTO_INDEX_START:I = 0x0

.field public static final MODULE_PROXY_MORE_INDEX:I = 0x33

.field public static final MODULE_PROXY_PHOTO_AUTO:I = 0x0

.field public static final MODULE_PROXY_PHOTO_BACK_BOKEH:I = 0xc

.field public static final MODULE_PROXY_PHOTO_DUALVIEW_CAPTURE:I = 0x15

.field public static final MODULE_PROXY_PHOTO_FILTER:I = 0x2

.field public static final MODULE_PROXY_PHOTO_FOUR_CELL:I = 0xe

.field public static final MODULE_PROXY_PHOTO_INTENT:I = 0x9

.field public static final MODULE_PROXY_PHOTO_MACRO_DISTANCE:I = 0x13

.field public static final MODULE_PROXY_PHOTO_MANUAL:I = 0x8

.field public static final MODULE_PROXY_PHOTO_NIGHT:I = 0xb

.field public static final MODULE_PROXY_PHOTO_ULTRA_WIDEANGLE:I = 0x14

.field public static final MODULE_PROXY_PHOTO_ULTRA_WIDEANGLE_VIDEO:I = 0x26

.field public static final MODULE_PROXY_VIDEO_DUAL:I = 0x23

.field public static final MODULE_PROXY_VIDEO_INTENT:I = 0x22

.field public static final MODULE_PROXY_VIDEO_MACRO_DISTANCE:I = 0x25

.field public static final MODULE_PROXY_VIDEO_NORMAL:I = 0x1e

.field public static final MODULE_PROXY_VIDEO_SLOWMOTION:I = 0x20

.field public static final MODULE_PROXY_VIDEO_TIMELAPS:I = 0x1f

.field public static final MODULE_PROXY_WIDE_ANGLE:I = 0x32

.field public static final MODULE_TOTAL_COUNT:I = 0x33

.field public static final MODULE_VIDEO_INDEX_END:I = 0x26

.field public static final MODULE_VIDEO_INDEX_START:I = 0x1e


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createModuleProxy(Lcom/android/camera/CameraActivity;I)Lcom/android/camera/IModuleProxy;
    .locals 4

    const-string v0, "on"

    .line 43
    invoke-static {p1}, Lcom/android/camera/ModuleProxyFactory;->getClassName(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 47
    :try_start_0
    const-class v3, Lcom/android/camera/ModuleProxyFactory;

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    .line 48
    invoke-virtual {v3, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 49
    invoke-virtual {v1}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v1

    const/4 v3, 0x0

    aget-object v1, v1, v3
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_5

    .line 51
    :try_start_1
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/IModuleProxy;
    :try_end_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_7
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_5

    .line 52
    :try_start_2
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "pref_camera2_keep_mode_key"

    .line 53
    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 54
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x22

    if-eq p1, v0, :cond_0

    const/16 v0, 0x9

    if-eq p1, v0, :cond_0

    .line 57
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pref_camera2_last_mode_key"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/InstantiationException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    move-object v2, v1

    goto :goto_4

    :catch_0
    move-exception p0

    move-object v2, v1

    goto :goto_1

    :catch_1
    move-exception p0

    move-object v2, v1

    goto :goto_2

    :catch_2
    move-exception p0

    move-object v2, v1

    goto :goto_3

    :catch_3
    move-exception p0

    move-object v2, v1

    goto :goto_0

    :catch_4
    move-exception p0

    .line 61
    :goto_0
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V
    :try_end_3
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3 .. :try_end_3} :catch_7
    .catch Ljava/lang/InstantiationException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/lang/IllegalAccessException; {:try_start_3 .. :try_end_3} :catch_5

    goto :goto_4

    :catch_5
    move-exception p0

    .line 68
    :goto_1
    invoke-virtual {p0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_4

    :catch_6
    move-exception p0

    .line 66
    :goto_2
    invoke-virtual {p0}, Ljava/lang/InstantiationException;->printStackTrace()V

    goto :goto_4

    :catch_7
    move-exception p0

    .line 64
    :goto_3
    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    :cond_1
    :goto_4
    return-object v2
.end method

.method public static getClassName(I)Ljava/lang/String;
    .locals 2

    .line 0
    const-string v0, "com.android.camera.AutoPhotoModuleProxy"

    if-eqz p0, :cond_b

    const/4 v1, 0x2

    if-eq p0, v1, :cond_a

    const/16 v1, 0xe

    if-eq p0, v1, :cond_9

    const/16 v1, 0x32

    if-eq p0, v1, :cond_8

    const/16 v1, 0x8

    if-eq p0, v1, :cond_7

    const/16 v1, 0x9

    if-eq p0, v1, :cond_6

    const/16 v1, 0xb

    if-eq p0, v1, :cond_5

    const/16 v1, 0xc

    if-eq p0, v1, :cond_4

    const/16 v1, 0x22

    if-eq p0, v1, :cond_3

    const/16 v1, 0x23

    if-eq p0, v1, :cond_2

    const/16 v1, 0x25

    if-eq p0, v1, :cond_1

    const/16 v1, 0x26

    if-eq p0, v1, :cond_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    goto :goto_0

    :pswitch_0
    const-string v0, "com.android.camera.SlowMotionVideoModuleProxy"

    goto :goto_0

    :pswitch_1
    const-string v0, "com.android.camera.TimeLapsVideoModuleProxy"

    goto :goto_0

    :pswitch_2
    const-string v0, "com.android.camera.AutoVideoModuleProxy"

    goto :goto_0

    :pswitch_3
    const-string v0, "com.android.camera.DualViewCaptureModuleProxy"

    goto :goto_0

    :pswitch_4
    const-string v0, "com.android.camera.UltraWideAnglePhotoModuleProxy"

    goto :goto_0

    :pswitch_5
    const-string v0, "com.android.camera.MacroDistancePhotoModuleProxy"

    goto :goto_0

    :cond_0
    const-string v0, "com.android.camera.UltraWideAngleVideoModuleProxy"

    goto :goto_0

    :cond_1
    const-string v0, "com.android.camera.MacroDistanceVideoModuleProxy"

    goto :goto_0

    :cond_2
    const-string v0, "com.android.camera.DualViewVideoModuleProxy"

    goto :goto_0

    :cond_3
    const-string v0, "com.android.camera.IntentVideoModuleProxy"

    goto :goto_0

    :cond_4
    const-string v0, "com.android.camera.BackBokehModuleProxy"

    goto :goto_0

    :cond_5
    const-string v0, "com.android.camera.NightPhotoModuleProxy"

    goto :goto_0

    :cond_6
    const-string v0, "com.android.camera.IntentPhotoModuleProxy"

    goto :goto_0

    :cond_7
    const-string v0, "com.android.camera.ManualPhotoModuleProxy"

    goto :goto_0

    :cond_8
    const-string v0, "com.android.camera.WideAnglePanoramaModuleProxy"

    goto :goto_0

    :cond_9
    const-string v0, "com.android.camera.FourCellModuleProxy"

    goto :goto_0

    :cond_a
    const-string v0, "com.android.camera.FilterPhotoMeisheModuleProxy"

    :cond_b
    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1e
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static isSupportModuleProxy(I)Z
    .locals 1

    .line 75
    invoke-static {p0}, Lcom/android/camera/ModuleProxyFactory;->getClassName(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 78
    :try_start_0
    const-class v0, Lcom/android/camera/ModuleProxyFactory;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 79
    invoke-virtual {v0, p0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_0
    const/4 p0, 0x0

    return p0
.end method
