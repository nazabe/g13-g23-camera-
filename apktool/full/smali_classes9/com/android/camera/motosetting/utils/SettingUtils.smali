.class public Lcom/android/camera/motosetting/utils/SettingUtils;
.super Ljava/lang/Object;
.source "SettingUtils.java"


# static fields
.field public static final MOTO_SETTINGS_FRONTRESOLUTION_HIGH:I = 0x0

.field public static final MOTO_SETTINGS_FRONTRESOLUTION_RECOMMEND:I = 0x1

.field public static final MOTO_SETTINGS_ITEM_COUNT:I = 0x6

.field public static final MOTO_SETTINGS_STORAGEPATH_PHONE:I = 0x1

.field public static final MOTO_SETTINGS_STORAGEPATH_SD:I = 0x0

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_ABOUT_DEBUG:I = 0x14

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_ABOUT_HELP:I = 0x13

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_ABOUT_LICENSE:I = 0x16

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_ABOUT_RESET:I = 0x15

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_ABOUT_TOTURIAL:I = 0x12

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_ABOUT_VERSION:I = 0x17

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_AI_GOOGLELENS:I = 0x4

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_AI_OPTIMIZATION:I = 0x3

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_AI_PLAMSHOT:I = 0x1

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_AI_SMARTCOMPOS:I = 0x2

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_AI_SMILESHOT:I = 0x0

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_CAPTURE_GRID:I = 0xd

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_CAPTURE_KEEPMODE:I = 0xf

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_CAPTURE_LEVELER:I = 0xe

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_CAPTURE_QUICKSHOT:I = 0xa

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_CAPTURE_QUICKSHOT_ID:I = 0x3e9

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_CAPTURE_SCREENSHOT:I = 0xb

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_CAPTURE_SHUTTERSOUND:I = 0xc

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_PHOTO_FRONTRERATIO:I = 0x1f5

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_PHOTO_FRONTRESOLUTION:I = 0x5

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_PHOTO_MIRROR:I = 0x6

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_PHOTO_WATERMARK:I = 0x7

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_PHOTO_WATERMARK_DEVICE:I = 0x2bd

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_PHOTO_WATERMARK_TIME:I = 0x2be

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_SAVE_LOCATION:I = 0x11

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_SAVE_STORAGE:I = 0x10

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_VIDEO_FORMAT:I = 0x8

.field public static final MOTO_SETTINGS_SUB_ITEM_ID_VIDEO_STABILIZATION:I = 0x9

.field public static final MOTO_SETTINGS_SUB_ITEM_MAX_COUNT:I = 0xa

.field public static final MOTO_SETTINGS_SUB_ITEM_TYPE_DIALOG:I = 0x1

.field public static final MOTO_SETTINGS_SUB_ITEM_TYPE_SUBSETTING:I = 0x2

.field public static final MOTO_SETTINGS_SUB_ITEM_TYPE_SWITCH:I = 0x0

.field public static final MOTO_SETTINGS_SUB_ITEM_TYPE_TUTORIAL:I = 0x3

.field public static final MOTO_SETTINGS_SUB_ITEM_TYPE_VERSION:I = 0x4

.field private static final TAG:Ljava/lang/String; = "CAM_SettingUtils"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildSettingsList(Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 316
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 317
    new-instance v8, Lcom/android/camera/motosetting/entity/SettingEntity;

    invoke-direct {v8}, Lcom/android/camera/motosetting/entity/SettingEntity;-><init>()V

    const v2, 0x7f080343

    .line 319
    invoke-static {v0, v2}, Lcom/android/camera/motosetting/utils/SettingUtils;->getDrawableFromIcon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 320
    new-instance v15, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    const v4, 0x7f12084b

    const v5, 0x7f120845

    const v6, 0x7f080343

    move-object v2, v15

    move-object v3, v8

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity;IIILandroid/graphics/drawable/Drawable;)V

    .line 322
    new-instance v2, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const v13, 0x7f120860

    const v14, 0x7f080190

    const v3, 0x7f12085b

    const-string v16, "off"

    move-object v9, v2

    move-object v10, v15

    move-object v7, v15

    move v15, v3

    invoke-direct/range {v9 .. v16}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 329
    new-instance v9, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/4 v11, 0x1

    const v13, 0x7f12085d

    const v14, 0x7f08022c

    const v15, 0x7f120859

    const-string v16, "off"

    move-object v10, v7

    invoke-direct/range {v9 .. v16}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 336
    new-instance v9, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/4 v11, 0x2

    const v13, 0x7f12085c

    const v14, 0x7f0803bf

    const v15, 0x7f120858

    const-string v16, "off"

    invoke-direct/range {v9 .. v16}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 343
    new-instance v9, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/4 v11, 0x3

    const v13, 0x7f12085f

    const v14, 0x7f080343

    const v15, 0x7f12085a

    const-string v16, "off"

    invoke-direct/range {v9 .. v16}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 350
    new-instance v3, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/4 v11, 0x4

    const v13, 0x7f12085e

    const v14, 0x7f08022e

    const/4 v15, 0x0

    const-string v16, "on"

    move-object v9, v3

    invoke-direct/range {v9 .. v16}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 357
    invoke-virtual {v7, v2}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 361
    invoke-virtual {v7, v3}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    const v2, 0x7f0801b9

    .line 363
    invoke-static {v0, v2}, Lcom/android/camera/motosetting/utils/SettingUtils;->getDrawableFromIcon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    .line 364
    new-instance v15, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    const v4, 0x7f12084d

    const v5, 0x7f120847

    const v6, 0x7f0801b9

    move-object v2, v15

    move-object v3, v8

    move-object v14, v7

    move-object v7, v9

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity;IIILandroid/graphics/drawable/Drawable;)V

    .line 366
    new-instance v2, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/4 v12, 0x5

    const/4 v13, 0x1

    const v3, 0x7f120883

    const v4, 0x7f080321

    const v16, 0x7f12087c

    const-string v17, ""

    move-object v10, v2

    move-object v11, v15

    move-object v9, v14

    move v14, v3

    move-object v7, v15

    move v15, v4

    invoke-direct/range {v10 .. v17}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 373
    new-instance v3, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/4 v12, 0x6

    const/4 v13, 0x0

    const v14, 0x7f120881

    const v15, 0x7f08036f

    const/16 v16, 0x0

    const-string v17, "on"

    move-object v10, v3

    move-object v11, v7

    invoke-direct/range {v10 .. v17}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 380
    new-instance v4, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/4 v12, 0x7

    const/4 v13, 0x2

    const v14, 0x7f120887

    const v15, 0x7f080431

    const v16, 0x7f120877

    const-string v17, ""

    move-object v10, v4

    invoke-direct/range {v10 .. v17}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 387
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->isHighConfigDevice()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v7, v2}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 388
    :cond_0
    invoke-virtual {v7, v3}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 389
    invoke-virtual {v7, v4}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    const v2, 0x7f08042e

    .line 391
    invoke-static {v0, v2}, Lcom/android/camera/motosetting/utils/SettingUtils;->getDrawableFromIcon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    .line 392
    new-instance v15, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    const v4, 0x7f12084f

    const v5, 0x7f120849

    const v6, 0x7f08042e

    move-object v2, v15

    move-object v3, v8

    move-object v14, v7

    move-object v7, v10

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity;IIILandroid/graphics/drawable/Drawable;)V

    .line 394
    new-instance v2, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v13, 0x8

    const/4 v3, 0x0

    const v4, 0x7f12088d

    const v16, 0x7f08042c

    const v17, 0x7f12088c

    const-string v18, "off"

    move-object v11, v2

    move-object v12, v15

    move-object v10, v14

    move v14, v3

    move-object v7, v15

    move v15, v4

    invoke-direct/range {v11 .. v18}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 401
    new-instance v3, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v13, 0x9

    const/4 v14, 0x0

    const v15, 0x7f12088e

    const v16, 0x7f0803c7

    const/16 v17, 0x0

    const-string v18, "on"

    move-object v11, v3

    move-object v12, v7

    invoke-direct/range {v11 .. v18}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 408
    invoke-virtual {v7, v2}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 409
    invoke-virtual {v7, v3}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    const v2, 0x7f08022c

    .line 411
    invoke-static {v0, v2}, Lcom/android/camera/motosetting/utils/SettingUtils;->getDrawableFromIcon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    .line 412
    new-instance v15, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    const v4, 0x7f12084c

    const v5, 0x7f120846

    const v6, 0x7f08022c

    move-object v2, v15

    move-object v3, v8

    move-object v14, v7

    move-object v7, v11

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity;IIILandroid/graphics/drawable/Drawable;)V

    .line 414
    new-instance v2, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v3, 0xa

    const/4 v4, 0x2

    const v16, 0x7f12086e

    const v17, 0x7f080329

    const v18, 0x7f120862

    const-string v19, ""

    move-object v12, v2

    move-object v13, v15

    move-object v11, v14

    move v14, v3

    move-object v7, v15

    move v15, v4

    invoke-direct/range {v12 .. v19}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 421
    new-instance v3, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v14, 0xb

    const/4 v15, 0x0

    const v16, 0x7f12086f

    const v17, 0x7f0803df

    const v18, 0x7f120863

    const-string v19, "off"

    move-object v12, v3

    move-object v13, v7

    invoke-direct/range {v12 .. v19}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 428
    new-instance v4, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v14, 0xc

    const v16, 0x7f120870

    const v17, 0x7f0803c6

    const/16 v18, 0x0

    const-string v19, "on"

    move-object v12, v4

    invoke-direct/range {v12 .. v19}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 435
    new-instance v5, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v14, 0xd

    const v16, 0x7f12086b

    const v17, 0x7f080232

    const-string v19, "off"

    move-object v12, v5

    invoke-direct/range {v12 .. v19}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 442
    new-instance v6, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v14, 0xe

    const v16, 0x7f12086d

    const v17, 0x7f08026c

    const-string v19, "off"

    move-object v12, v6

    invoke-direct/range {v12 .. v19}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 449
    new-instance v15, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v14, 0xf

    const/16 v16, 0x0

    const v17, 0x7f12086c

    const v18, 0x7f080337

    const v19, 0x7f120861

    const-string v20, "off"

    move-object v12, v15

    move-object/from16 v21, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    move-object/from16 v19, v20

    invoke-direct/range {v12 .. v19}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 456
    invoke-virtual {v7, v2}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 457
    invoke-virtual {v7, v3}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 458
    invoke-virtual {v7, v4}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 459
    invoke-virtual {v7, v5}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 460
    invoke-virtual {v7, v6}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    move-object/from16 v2, v21

    .line 461
    invoke-virtual {v7, v2}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    const v2, 0x7f080339

    .line 464
    invoke-static {v0, v2}, Lcom/android/camera/motosetting/utils/SettingUtils;->getDrawableFromIcon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    .line 465
    new-instance v15, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    const v4, 0x7f12084e

    const v5, 0x7f120848

    const v6, 0x7f080339

    move-object v2, v15

    move-object v3, v8

    move-object v14, v7

    move-object v7, v12

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity;IIILandroid/graphics/drawable/Drawable;)V

    .line 467
    new-instance v2, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v3, 0x10

    const/16 v16, 0x1

    const v17, 0x7f12088b

    const v18, 0x7f0803c9

    const v19, 0x7f120888

    const-string v20, ""

    move-object v13, v2

    move-object v12, v14

    move-object v14, v15

    move-object v7, v15

    move v15, v3

    invoke-direct/range {v13 .. v20}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 474
    new-instance v3, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v15, 0x11

    const/16 v16, 0x0

    const v17, 0x7f12088a

    const v18, 0x7f08027d

    const/16 v19, 0x0

    const-string v20, "on"

    move-object v13, v3

    move-object v14, v7

    invoke-direct/range {v13 .. v20}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 481
    invoke-virtual {v7, v2}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 482
    invoke-virtual {v7, v3}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    const v2, 0x7f0801d7

    .line 484
    invoke-static {v0, v2}, Lcom/android/camera/motosetting/utils/SettingUtils;->getDrawableFromIcon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 485
    new-instance v15, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;

    const v4, 0x7f12084a

    const v5, 0x7f120844

    const v6, 0x7f0801d7

    move-object v2, v15

    move-object v3, v8

    move-object v8, v7

    move-object v7, v0

    invoke-direct/range {v2 .. v7}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity;IIILandroid/graphics/drawable/Drawable;)V

    .line 487
    new-instance v0, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v2, 0x12

    const/16 v16, 0x3

    const v17, 0x7f120857

    const/16 v18, 0x0

    const-string v20, ""

    move-object v13, v0

    move-object v14, v15

    move-object v3, v15

    move v15, v2

    invoke-direct/range {v13 .. v20}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 494
    new-instance v13, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v15, 0x13

    const/16 v16, 0x2

    const v17, 0x7f120854

    const-string v20, ""

    move-object v14, v3

    invoke-direct/range {v13 .. v20}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 501
    new-instance v13, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v15, 0x14

    const v17, 0x7f120853

    const-string v20, ""

    invoke-direct/range {v13 .. v20}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 508
    new-instance v2, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v15, 0x15

    const v17, 0x7f120856

    const-string v20, ""

    move-object v13, v2

    invoke-direct/range {v13 .. v20}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 515
    new-instance v4, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v15, 0x16

    const v17, 0x7f120855

    const-string v20, ""

    move-object v13, v4

    invoke-direct/range {v13 .. v20}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 522
    new-instance v5, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;

    const/16 v15, 0x17

    const/16 v16, 0x4

    const/16 v17, 0x0

    const v19, 0x7f120850

    const-string v20, ""

    move-object v13, v5

    invoke-direct/range {v13 .. v20}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;-><init>(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;IIIIILjava/lang/String;)V

    .line 529
    invoke-virtual {v3, v0}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 532
    invoke-virtual {v3, v2}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 533
    invoke-virtual {v3, v4}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 534
    invoke-virtual {v3, v5}, Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity;->addTagInfoToEntity(Lcom/android/camera/motosetting/entity/SettingEntity$TagsEntity$TagInfo;)V

    .line 536
    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 537
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 538
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 539
    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 540
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 541
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v1
.end method

.method public static getCaptureModule()Lcom/android/camera/CaptureModule;
    .locals 1

    .line 545
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    invoke-static {}, Lcom/android/camera/SettingsManager;->getCaptureModule()Lcom/android/camera/CaptureModule;

    move-result-object v0

    return-object v0
.end method

.method public static getDrawableFromIcon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 0

    if-eqz p1, :cond_0

    .line 77
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getSettingValueByItemID(Landroid/content/Context;I)Ljava/lang/String;
    .locals 7

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eq p1, v0, :cond_3

    const/16 v0, 0x9

    if-eq p1, v0, :cond_2

    const/16 v0, 0x2bd

    if-eq p1, v0, :cond_1

    const/16 v0, 0x2be

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    move-object v0, v1

    goto :goto_0

    :pswitch_0
    const-string v0, "pref_camera2_playtutorial_key"

    goto :goto_0

    :pswitch_1
    const-string v0, "pref_camera2_recordlocation_key"

    goto :goto_0

    :pswitch_2
    const-string v0, "pref_camera2_savepath_key"

    goto :goto_0

    :pswitch_3
    const-string v0, "pref_camera2_level_key"

    goto :goto_0

    :pswitch_4
    const-string v0, "pref_camera2_grid_key"

    goto :goto_0

    :pswitch_5
    const-string v0, "pref_camera2_shutter_sound_key"

    goto :goto_0

    :pswitch_6
    const-string v0, "pref_camera2_screen_capture_key"

    goto :goto_0

    :pswitch_7
    const-string v0, "pref_camera2_selfiemirror_key"

    goto :goto_0

    :pswitch_8
    const-string v0, "pref_camera2_front_picturesize_key"

    goto :goto_0

    :pswitch_9
    const-string v0, "pref_camera2_google_lens_available_key"

    goto :goto_0

    :pswitch_a
    const-string v0, "pref_camera2_scene_recognition_key"

    goto :goto_0

    :pswitch_b
    const-string v0, "pref_camera2_composition_key"

    goto :goto_0

    :pswitch_c
    const-string v0, "pref_camera2_vgesture_capture_key"

    goto :goto_0

    :pswitch_d
    const-string v0, "pref_camera2_smile_capture_key"

    goto :goto_0

    :cond_0
    const-string v0, "pref_camera2_time_watermark_key"

    goto :goto_0

    :cond_1
    const-string v0, "pref_camera2_watermark_key"

    goto :goto_0

    :cond_2
    const-string v0, "pref_camera2_dis_key"

    goto :goto_0

    :cond_3
    const-string v0, "pref_camera2_video_format_key"

    .line 173
    :goto_0
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    const/4 v3, 0x1

    if-nez v2, :cond_4

    .line 174
    invoke-static {p0}, Lcom/android/camera/SettingsManager;->createInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    .line 175
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->init()V

    move v2, v3

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    .line 178
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getSettingValueByItemID, isNeedCreateSettingsManager= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "CAM_SettingUtils"

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v4

    if-eqz v4, :cond_5

    if-eqz v0, :cond_5

    .line 181
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_5
    const/16 v4, 0xf

    if-ne p1, v4, :cond_6

    .line 184
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v4, "pref_camera2_keep_mode_key"

    const-string v6, "off"

    .line 185
    invoke-interface {v1, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_6
    const/16 v4, 0x1f5

    if-ne p1, v4, :cond_7

    .line 188
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v4, "pref_camera2_photo_aspect_ratio_key"

    invoke-virtual {v1, v4, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :cond_7
    const/16 v3, 0xa

    if-ne p1, v3, :cond_8

    .line 191
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "camera_quickshot_enable"

    invoke-static {v1, v3}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_8

    .line 193
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v1

    const-string v3, "pref_camera2_quick_shot_key"

    invoke-virtual {v1, v3}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_8
    const/16 v3, 0x3e9

    if-ne p1, v3, :cond_9

    .line 197
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "camera_quickshot_choice"

    invoke-static {p0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_9

    .line 199
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object p0

    const-string v1, "pref_camera2_quick_shot_id_key"

    invoke-virtual {p0, v1}, Lcom/android/camera/SettingsManager;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_9
    if-eqz v2, :cond_a

    .line 204
    invoke-static {}, Lcom/android/camera/SettingsManager;->destroyInstance()V

    .line 206
    :cond_a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSettingValueByItemID, id = "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", key = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", value = "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xb
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x10
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getVersionName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 84
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 87
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 90
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static isEmpty(Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<D:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TD;>;)Z"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 72
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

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

.method public static setSettingValueByItemID(Landroid/content/Context;II)V
    .locals 0

    .line 211
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;ILjava/lang/String;)V

    return-void
.end method

.method public static setSettingValueByItemID(Landroid/content/Context;ILjava/lang/String;)V
    .locals 6

    const/16 v0, 0x2bd

    const/16 v1, 0x3e9

    if-eq p1, v0, :cond_2

    const/16 v0, 0x2be

    if-eq p1, v0, :cond_1

    if-eq p1, v1, :cond_0

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    const/4 v0, 0x0

    goto :goto_0

    :pswitch_0
    const-string v0, "pref_camera2_playtutorial_key"

    goto :goto_0

    :pswitch_1
    const-string v0, "pref_camera2_recordlocation_key"

    goto :goto_0

    :pswitch_2
    const-string v0, "pref_camera2_savepath_key"

    goto :goto_0

    :pswitch_3
    const-string v0, "pref_camera2_level_key"

    goto :goto_0

    :pswitch_4
    const-string v0, "pref_camera2_grid_key"

    goto :goto_0

    :pswitch_5
    const-string v0, "pref_camera2_shutter_sound_key"

    goto :goto_0

    :pswitch_6
    const-string v0, "pref_camera2_screen_capture_key"

    goto :goto_0

    :pswitch_7
    const-string v0, "pref_camera2_quick_shot_key"

    goto :goto_0

    :pswitch_8
    const-string v0, "pref_camera2_dis_key"

    goto :goto_0

    :pswitch_9
    const-string v0, "pref_camera2_video_format_key"

    goto :goto_0

    :pswitch_a
    const-string v0, "pref_camera2_selfiemirror_key"

    goto :goto_0

    :pswitch_b
    const-string v0, "pref_camera2_front_picturesize_key"

    goto :goto_0

    :pswitch_c
    const-string v0, "pref_camera2_google_lens_available_key"

    goto :goto_0

    :pswitch_d
    const-string v0, "pref_camera2_scene_recognition_key"

    goto :goto_0

    :pswitch_e
    const-string v0, "pref_camera2_composition_key"

    goto :goto_0

    :pswitch_f
    const-string v0, "pref_camera2_vgesture_capture_key"

    goto :goto_0

    :pswitch_10
    const-string v0, "pref_camera2_smile_capture_key"

    goto :goto_0

    :cond_0
    const-string v0, "pref_camera2_quick_shot_id_key"

    goto :goto_0

    :cond_1
    const-string v0, "pref_camera2_time_watermark_key"

    goto :goto_0

    :cond_2
    const-string v0, "pref_camera2_watermark_key"

    .line 288
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setSettingValueByItemID, id = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", key = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", value = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CAM_SettingUtils"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    if-nez v2, :cond_3

    .line 290
    invoke-static {p0}, Lcom/android/camera/SettingsManager;->createInstance(Landroid/content/Context;)Lcom/android/camera/SettingsManager;

    .line 291
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/SettingsManager;->init()V

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    .line 294
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setSettingValueByItemID, isNeedCreateSettingsManager= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    if-eqz v3, :cond_4

    if-eqz v0, :cond_4

    .line 297
    invoke-static {}, Lcom/android/camera/SettingsManager;->getInstance()Lcom/android/camera/SettingsManager;

    move-result-object v3

    invoke-virtual {v3, v0, p2}, Lcom/android/camera/SettingsManager;->setValue(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_4
    const/16 v0, 0xf

    if-ne p1, v0, :cond_5

    .line 300
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 301
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "pref_camera2_keep_mode_key"

    invoke-interface {v0, v3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_5
    const/16 v0, 0xa

    if-ne p1, v0, :cond_6

    .line 304
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "camera_quickshot_enable"

    invoke-static {v0, v3, p2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    :cond_6
    if-ne p1, v1, :cond_7

    .line 307
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "camera_quickshot_choice"

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    :cond_7
    if-eqz v2, :cond_8

    .line 310
    invoke-static {}, Lcom/android/camera/SettingsManager;->destroyInstance()V

    :cond_8
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x8
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x10
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
