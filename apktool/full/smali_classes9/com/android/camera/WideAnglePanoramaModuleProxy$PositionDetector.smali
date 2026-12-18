.class Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;
.super Ljava/lang/Object;
.source "WideAnglePanoramaModuleProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/WideAnglePanoramaModuleProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PositionDetector"
.end annotation


# static fields
.field public static final COMPLETED:I = 0x1

.field private static final DIFF_FACTOR:I = 0x406

.field public static final ERROR_IDLE:I = -0x1

.field public static final ERROR_REVERSE:I = -0x2

.field private static final IDLE_THRES_RATIO:I = 0x2

.field private static final IDLE_TIME:J = 0xb2d05e00L

.field public static final OK:I = 0x0

.field private static final REVERSE_THRES_RATIO:I = 0x7

.field private static final SPEED_CHECK_CONTINUOUSLY_TIMES:I = 0x5

.field private static final SPEED_CHECK_IGNORE_TIMES:I = 0xf

.field private static final SPEED_CHECK_MODE:I = 0x1

.field private static final SPEED_CHECK_MODE_AVERAGE:I = 0x1

.field private static final SPEED_CHECK_MODE_CONTINUOUSLY:I = 0x0

.field private static final TOO_FAST_THRES_RATIO:D = 0.8

.field private static final TOO_SLOW_THRES_RATIO:D = 0.05

.field public static final WARNING_FAR_TO_CENTER:I = 0x4

.field public static final WARNING_TOO_FAST:I = 0x2

.field public static final WARNING_TOO_SLOW:I = 0x3


# instance fields
.field private centering_margin_left:I

.field private centering_margin_top:I

.field private count:J

.field private volatile cur_x:D

.field private volatile cur_x_angle:I

.field private volatile cur_y:D

.field private volatile cur_y_angle:I

.field private final direction:I

.field private final frame_rect:Landroid/graphics/RectF;

.field private idle_rect:Landroid/graphics/RectF;

.field private idle_start_time:J

.field private idle_thres:D

.field private final mDiffManager:Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;

.field private final output_height:I

.field private final output_width:I

.field private peak:D

.field private prev_x:D

.field private prev_x_angle:I

.field private prev_y:D

.field private prev_y_angle:I

.field private reset_idle_timer:Z

.field private reverse_thres:D

.field private reverse_thres2:D

.field final synthetic this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

.field private too_fast_count:I

.field private too_fast_thres:D

.field private too_slow_count:I

.field private too_slow_thres:D


# direct methods
.method public constructor <init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;III)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    .line 823
    iput-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v5, 0x0

    .line 798
    iput v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x_angle:I

    .line 799
    iput v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y_angle:I

    .line 800
    iput v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x_angle:I

    .line 801
    iput v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y_angle:I

    const/4 v6, 0x0

    .line 814
    iput-object v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->idle_rect:Landroid/graphics/RectF;

    .line 817
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->frame_rect:Landroid/graphics/RectF;

    .line 821
    new-instance v6, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;

    invoke-direct {v6, v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;-><init>(Lcom/android/camera/WideAnglePanoramaModuleProxy;)V

    iput-object v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->mDiffManager:Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;

    const-wide/16 v6, 0x0

    .line 824
    iput-wide v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->count:J

    .line 825
    iput v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    .line 826
    iput v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    .line 827
    iput v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    const/4 v6, 0x1

    .line 828
    iput-boolean v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reset_idle_timer:Z

    .line 829
    iput v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_fast_count:I

    iput v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_slow_count:I

    const-wide/16 v7, 0x0

    .line 830
    iput-wide v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    iput-wide v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x:D

    iput-wide v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    iput-wide v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    .line 831
    iput v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->centering_margin_top:I

    iput v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->centering_margin_left:I

    const-wide v10, 0x3f40624dd2f1a9fcL    # 5.0E-4

    const v5, 0x3ca3d70a    # 0.02f

    const v12, 0x3f4ccccd    # 0.8f

    const v13, 0x3d8f5c29    # 0.07f

    const/16 v14, 0xb4

    const/16 v9, 0x5a

    if-eqz v2, :cond_9

    if-eq v2, v6, :cond_6

    const/4 v3, 0x2

    if-eq v2, v3, :cond_3

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    goto/16 :goto_8

    .line 870
    :cond_0
    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v2

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v3

    add-int/2addr v2, v3

    rem-int/lit16 v2, v2, 0x168

    if-eq v2, v9, :cond_2

    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v2

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v1

    add-int/2addr v2, v1

    rem-int/lit16 v2, v2, 0x168

    if-ne v2, v14, :cond_1

    goto :goto_0

    :cond_1
    int-to-double v1, v4

    .line 873
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    goto :goto_1

    .line 871
    :cond_2
    :goto_0
    iput-wide v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    :goto_1
    int-to-float v1, v4

    mul-float/2addr v13, v1

    float-to-double v2, v13

    .line 875
    iput-wide v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reverse_thres:D

    mul-float/2addr v12, v1

    float-to-double v2, v12

    .line 876
    iput-wide v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reverse_thres2:D

    mul-float/2addr v1, v5

    float-to-double v1, v1

    .line 877
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->idle_thres:D

    int-to-double v1, v4

    mul-double/2addr v10, v1

    .line 878
    iput-wide v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_slow_thres:D

    const-wide v3, 0x3f80624dd2f1a9fcL    # 0.008

    mul-double/2addr v1, v3

    .line 879
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_fast_thres:D

    goto/16 :goto_8

    .line 858
    :cond_3
    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v2

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v3

    add-int/2addr v2, v3

    rem-int/lit16 v2, v2, 0x168

    if-eq v2, v9, :cond_5

    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v2

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v1

    add-int/2addr v2, v1

    rem-int/lit16 v2, v2, 0x168

    if-ne v2, v14, :cond_4

    goto :goto_2

    .line 861
    :cond_4
    iput-wide v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    goto :goto_3

    :cond_5
    :goto_2
    int-to-double v1, v4

    .line 859
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    :goto_3
    int-to-float v1, v4

    mul-float/2addr v13, v1

    float-to-double v2, v13

    .line 863
    iput-wide v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reverse_thres:D

    mul-float/2addr v12, v1

    float-to-double v2, v12

    .line 864
    iput-wide v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reverse_thres2:D

    mul-float/2addr v1, v5

    float-to-double v1, v1

    .line 865
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->idle_thres:D

    int-to-double v1, v4

    mul-double/2addr v10, v1

    .line 866
    iput-wide v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_slow_thres:D

    const-wide v3, 0x3f80624dd2f1a9fcL    # 0.008

    mul-double/2addr v1, v3

    .line 867
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_fast_thres:D

    goto/16 :goto_8

    .line 846
    :cond_6
    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v2

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v4

    add-int/2addr v2, v4

    rem-int/lit16 v2, v2, 0x168

    if-eq v2, v9, :cond_8

    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v2

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v1

    add-int/2addr v2, v1

    rem-int/lit16 v2, v2, 0x168

    if-ne v2, v14, :cond_7

    goto :goto_4

    :cond_7
    int-to-double v1, v3

    .line 849
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    goto :goto_5

    .line 847
    :cond_8
    :goto_4
    iput-wide v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    :goto_5
    int-to-float v1, v3

    mul-float/2addr v13, v1

    float-to-double v6, v13

    .line 851
    iput-wide v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reverse_thres:D

    mul-float/2addr v12, v1

    float-to-double v6, v12

    .line 852
    iput-wide v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reverse_thres2:D

    mul-float/2addr v1, v5

    float-to-double v1, v1

    .line 853
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->idle_thres:D

    int-to-double v1, v3

    mul-double/2addr v10, v1

    .line 854
    iput-wide v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_slow_thres:D

    const-wide v3, 0x3f80624dd2f1a9fcL    # 0.008

    mul-double/2addr v1, v3

    .line 855
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_fast_thres:D

    goto :goto_8

    .line 834
    :cond_9
    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v2

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v4

    add-int/2addr v2, v4

    rem-int/lit16 v2, v2, 0x168

    if-eq v2, v9, :cond_b

    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v2

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    invoke-static/range {p1 .. p1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v1

    add-int/2addr v2, v1

    rem-int/lit16 v2, v2, 0x168

    if-ne v2, v14, :cond_a

    goto :goto_6

    .line 837
    :cond_a
    iput-wide v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    goto :goto_7

    :cond_b
    :goto_6
    int-to-double v1, v3

    .line 835
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    :goto_7
    int-to-float v1, v3

    mul-float/2addr v13, v1

    float-to-double v6, v13

    .line 839
    iput-wide v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reverse_thres:D

    mul-float/2addr v12, v1

    float-to-double v6, v12

    .line 840
    iput-wide v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reverse_thres2:D

    mul-float/2addr v1, v5

    float-to-double v1, v1

    .line 841
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->idle_thres:D

    int-to-double v1, v3

    mul-double/2addr v10, v1

    .line 842
    iput-wide v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_slow_thres:D

    const-wide v3, 0x3f80624dd2f1a9fcL    # 0.008

    mul-double/2addr v1, v3

    .line 843
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_fast_thres:D

    :goto_8
    return-void
.end method

.method private checkSpeed()I
    .locals 8

    .line 1324
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    const/4 v1, 0x3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    if-eq v0, v1, :cond_0

    .line 1328
    iget-wide v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    .line 1329
    iget-wide v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x:D

    goto :goto_0

    .line 1333
    :cond_0
    iget-wide v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    .line 1334
    iget-wide v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    :goto_0
    sub-double/2addr v3, v5

    .line 1338
    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    .line 1341
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->mDiffManager:Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;

    invoke-virtual {v0, v3, v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->add(D)V

    const-wide/16 v3, 0xf

    .line 1342
    iget-wide v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->count:J

    cmp-long v0, v3, v5

    const/4 v3, 0x0

    if-gez v0, :cond_2

    .line 1343
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->mDiffManager:Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;

    invoke-virtual {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->getDiff()D

    move-result-wide v4

    iget-wide v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_slow_thres:D

    cmpg-double v0, v4, v6

    if-gez v0, :cond_1

    goto :goto_1

    .line 1345
    :cond_1
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->mDiffManager:Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;

    invoke-virtual {v0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$DiffManager;->getDiff()D

    move-result-wide v0

    iget-wide v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_fast_thres:D

    cmpl-double v0, v0, v4

    if-lez v0, :cond_2

    move v1, v2

    goto :goto_1

    :cond_2
    move v1, v3

    .line 1349
    :goto_1
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_slow_count:I

    if-lez v0, :cond_3

    iput v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_slow_count:I

    .line 1350
    :cond_3
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_fast_count:I

    if-lez v0, :cond_4

    iput v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->too_fast_count:I

    :cond_4
    return v1
.end method

.method private isComplete()Z
    .locals 6

    .line 1398
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    .line 1402
    iget-wide v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    .line 1403
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    .line 1404
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3900(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result p0

    div-int/2addr p0, v1

    goto :goto_0

    .line 1408
    :cond_0
    iget-wide v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    .line 1409
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    .line 1410
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$4000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result p0

    div-int/2addr p0, v1

    .line 1413
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cur = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, ", half_size = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", max = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "CAM_WidePanoModule"

    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    int-to-double v4, p0

    cmpg-double v1, v2, v4

    if-ltz v1, :cond_2

    sub-int/2addr v0, p0

    int-to-double v0, v0

    cmpl-double p0, v2, v0

    if-lez p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 p0, 0x1

    :goto_2
    return p0
.end method

.method private isIdle()Z
    .locals 11

    .line 1373
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 1374
    iget-boolean v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reset_idle_timer:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 1375
    iput-boolean v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reset_idle_timer:Z

    .line 1376
    iput-wide v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->idle_start_time:J

    .line 1378
    :cond_0
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->idle_rect:Landroid/graphics/RectF;

    if-nez v2, :cond_1

    .line 1379
    iget-wide v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->idle_thres:D

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v6

    .line 1380
    new-instance v2, Landroid/graphics/RectF;

    iget-wide v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    sub-double/2addr v6, v4

    double-to-float v6, v6

    iget-wide v7, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    sub-double/2addr v7, v4

    double-to-float v7, v7

    iget-wide v8, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    add-double/2addr v8, v4

    double-to-float v8, v8

    iget-wide v9, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    add-double/2addr v9, v4

    double-to-float v4, v9

    invoke-direct {v2, v6, v7, v8, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->idle_rect:Landroid/graphics/RectF;

    .line 1383
    :cond_1
    iget-wide v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->idle_start_time:J

    sub-long/2addr v0, v4

    const-wide v4, 0xb2d05e00L

    cmp-long v0, v4, v0

    const/4 v1, 0x1

    if-gez v0, :cond_2

    return v1

    .line 1387
    :cond_2
    iget-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->idle_rect:Landroid/graphics/RectF;

    iget-wide v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    double-to-float v2, v4

    iget-wide v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    double-to-float v4, v4

    invoke-virtual {v0, v2, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1388
    iput-boolean v1, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reset_idle_timer:Z

    const/4 v0, 0x0

    .line 1389
    iput-object v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->idle_rect:Landroid/graphics/RectF;

    :cond_3
    return v3
.end method

.method private isReverse()Z
    .locals 11

    .line 1421
    iget v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    const/4 v1, 0x2

    const/4 v2, 0x3

    if-eq v0, v1, :cond_0

    if-eq v0, v2, :cond_0

    .line 1425
    iget-wide v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    .line 1426
    iget-wide v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x:D

    .line 1427
    iget v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    goto :goto_0

    .line 1431
    :cond_0
    iget-wide v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    .line 1432
    iget-wide v3, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    .line 1433
    iget v5, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    .line 1438
    :goto_0
    iget v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eq v6, v7, :cond_2

    if-eq v6, v2, :cond_2

    .line 1442
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v2

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget-object v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v6

    add-int/2addr v2, v6

    rem-int/lit16 v2, v2, 0x168

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v2

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget-object v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v6

    add-int/2addr v2, v6

    rem-int/lit16 v2, v2, 0x168

    const/16 v6, 0x10e

    if-ne v2, v6, :cond_3

    :cond_1
    :goto_1
    move v2, v8

    goto :goto_2

    .line 1448
    :cond_2
    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v2

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget-object v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v6

    add-int/2addr v2, v6

    rem-int/lit16 v2, v2, 0x168

    const/16 v6, 0x5a

    if-eq v2, v6, :cond_1

    iget-object v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v2

    iget v2, v2, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget-object v6, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v6

    add-int/2addr v2, v6

    rem-int/lit16 v2, v2, 0x168

    const/16 v6, 0xb4

    if-ne v2, v6, :cond_3

    goto :goto_1

    :cond_3
    move v2, v7

    :goto_2
    if-eqz v2, :cond_7

    sub-double/2addr v3, v0

    .line 1454
    iget-wide v9, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reverse_thres2:D

    cmpl-double v2, v3, v9

    if-lez v2, :cond_4

    goto :goto_3

    .line 1457
    :cond_4
    iget-wide v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    cmpg-double v2, v0, v2

    if-gez v2, :cond_5

    .line 1458
    iput-wide v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    :cond_5
    int-to-double v2, v5

    cmpl-double v2, v0, v2

    if-lez v2, :cond_6

    goto :goto_3

    .line 1462
    :cond_6
    iget-wide v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    sub-double/2addr v0, v2

    iget-wide v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reverse_thres:D

    cmpl-double p0, v0, v2

    if-lez p0, :cond_b

    goto :goto_3

    :cond_7
    sub-double v2, v0, v3

    .line 1467
    iget-wide v4, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reverse_thres2:D

    cmpl-double v2, v2, v4

    if-lez v2, :cond_8

    goto :goto_3

    .line 1470
    :cond_8
    iget-wide v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    cmpl-double v2, v0, v2

    if-lez v2, :cond_9

    .line 1471
    iput-wide v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    :cond_9
    const-wide/16 v2, 0x0

    cmpg-double v2, v0, v2

    if-gez v2, :cond_a

    goto :goto_3

    .line 1475
    :cond_a
    iget-wide v2, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->peak:D

    sub-double/2addr v2, v0

    iget-wide v0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->reverse_thres:D

    cmpl-double p0, v2, v0

    if-lez p0, :cond_b

    goto :goto_3

    :cond_b
    move v7, v8

    :goto_3
    return v7
.end method

.method private updateFrame()V
    .locals 20

    move-object/from16 v0, p0

    .line 1097
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$2600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 1100
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 1101
    iget-object v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v2}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/camera/WideAnglePanoramaUI;->getPreviewFramLayout()Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 1102
    :cond_1
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    if-gtz v2, :cond_2

    return-void

    .line 1110
    :cond_2
    iget v2, v1, Landroid/graphics/Rect;->left:I

    .line 1111
    iget v3, v1, Landroid/graphics/Rect;->top:I

    .line 1114
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v4

    iget v4, v4, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    const-string v5, "CAM_WidePanoModule"

    const/4 v6, 0x3

    const/4 v7, 0x2

    const v8, 0x3f4ccccd    # 0.8f

    const/4 v10, 0x0

    const/4 v11, 0x0

    const v12, 0x3e4ccccc    # 0.19999999f

    const/high16 v13, 0x40000000    # 2.0f

    if-eqz v4, :cond_14

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v4

    iget v4, v4, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    const/16 v14, 0xb4

    if-ne v4, v14, :cond_3

    goto/16 :goto_c

    .line 1212
    :cond_3
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v4

    iget v4, v4, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget-object v15, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v15}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v15

    add-int/2addr v4, v15

    rem-int/lit16 v4, v4, 0x168

    if-ne v4, v14, :cond_4

    const/4 v4, 0x1

    goto :goto_0

    :cond_4
    move v4, v10

    .line 1213
    :goto_0
    iget v14, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    if-eq v14, v7, :cond_c

    if-eq v14, v6, :cond_c

    if-eqz v4, :cond_5

    .line 1218
    iget-wide v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    double-to-float v4, v6

    .line 1219
    iget-wide v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    double-to-float v6, v6

    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    int-to-float v14, v7

    mul-float/2addr v14, v12

    div-float/2addr v14, v13

    sub-float/2addr v6, v14

    .line 1220
    iget-object v14, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v14}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v14

    iget v14, v14, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    sub-int/2addr v7, v14

    int-to-float v7, v7

    goto :goto_1

    .line 1222
    :cond_5
    iget v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    int-to-float v4, v4

    iget-wide v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    double-to-float v6, v6

    sub-float/2addr v4, v6

    .line 1223
    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    int-to-float v6, v6

    iget-wide v14, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    double-to-float v7, v14

    sub-float/2addr v6, v7

    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v7

    iget v7, v7, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v7, v7

    mul-float/2addr v7, v12

    :goto_1
    div-float/2addr v7, v13

    sub-float/2addr v6, v7

    .line 1225
    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    if-nez v7, :cond_7

    float-to-double v14, v4

    .line 1226
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v16

    cmpg-double v7, v14, v16

    if-gez v7, :cond_6

    :goto_2
    const/4 v9, 0x1

    goto :goto_3

    :cond_6
    move v9, v10

    goto :goto_3

    :cond_7
    float-to-double v14, v4

    .line 1228
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v16

    cmpl-double v7, v14, v16

    if-lez v7, :cond_6

    goto :goto_2

    :goto_3
    if-eqz v9, :cond_8

    .line 1231
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v7

    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v9

    float-to-double v14, v4

    sub-double/2addr v9, v14

    double-to-float v4, v9

    invoke-virtual {v7, v4, v11}, Landroid/graphics/PointF;->set(FF)V

    .line 1232
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v9

    double-to-float v4, v9

    goto :goto_4

    .line 1234
    :cond_8
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v7

    invoke-virtual {v7, v11, v11}, Landroid/graphics/PointF;->set(FF)V

    .line 1237
    :goto_4
    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    int-to-float v9, v7

    mul-float/2addr v9, v12

    div-float/2addr v9, v13

    int-to-float v10, v7

    mul-float/2addr v10, v8

    div-float/2addr v10, v13

    int-to-float v7, v7

    .line 1239
    iget-object v11, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v11}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v11

    iget v11, v11, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v11, v11

    div-float/2addr v7, v11

    mul-float/2addr v7, v6

    sub-float v11, v10, v7

    .line 1240
    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    cmpg-float v9, v9, v11

    if-gez v9, :cond_a

    cmpg-float v7, v7, v10

    if-gez v7, :cond_9

    .line 1242
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v7

    iget v7, v7, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v7, v7

    mul-float/2addr v7, v12

    div-float/2addr v7, v13

    add-float/2addr v6, v7

    goto :goto_5

    .line 1244
    :cond_9
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v7

    iget v7, v7, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v7, v7

    mul-float/2addr v7, v12

    div-float/2addr v7, v13

    sub-float/2addr v6, v7

    goto :goto_5

    .line 1247
    :cond_a
    iget-object v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v6

    iget v6, v6, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v6, v6

    mul-float/2addr v6, v8

    div-float/2addr v6, v13

    .line 1250
    :goto_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "output_width-->"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", mPreviewFitAngle-->"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v8, ", GOAL_ANGLE-->"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3700()F

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1251
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/WideAnglePanoramaUI;->getPreviewFramLayout()Landroid/widget/FrameLayout;

    move-result-object v7

    invoke-virtual {v7}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v7

    int-to-float v7, v7

    iget v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    int-to-double v8, v8

    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v10}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v10

    mul-double/2addr v8, v10

    invoke-static {}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3700()F

    move-result v10

    float-to-double v10, v10

    div-double/2addr v8, v10

    double-to-float v8, v8

    div-float/2addr v7, v8

    .line 1252
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "ratio-->"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1253
    iget-object v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v8

    iget v8, v8, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v8, v8

    div-float/2addr v8, v13

    mul-float/2addr v8, v7

    .line 1254
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v13

    mul-float/2addr v4, v7

    mul-float/2addr v6, v7

    .line 1257
    iget v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    if-nez v9, :cond_b

    .line 1258
    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v9

    iget v9, v9, Landroid/graphics/PointF;->x:F

    add-float/2addr v4, v9

    .line 1260
    :cond_b
    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v9

    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v10}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v10

    iget v10, v10, Landroid/graphics/PointF;->x:F

    mul-float/2addr v10, v7

    iget-object v11, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v11}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v11

    iget v11, v11, Landroid/graphics/PointF;->y:F

    mul-float/2addr v11, v7

    invoke-virtual {v9, v10, v11}, Landroid/graphics/PointF;->set(FF)V

    goto/16 :goto_18

    :cond_c
    if-eqz v4, :cond_d

    .line 1266
    iget-wide v14, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    double-to-float v4, v14

    iget-object v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v6

    iget v6, v6, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v6, v6

    mul-float/2addr v6, v12

    div-float/2addr v6, v13

    sub-float/2addr v4, v6

    .line 1267
    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    iget-object v14, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v14}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v14

    iget v14, v14, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    sub-int/2addr v6, v14

    int-to-float v6, v6

    div-float/2addr v6, v13

    sub-float/2addr v4, v6

    .line 1268
    iget-wide v14, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    double-to-float v6, v14

    goto :goto_6

    .line 1270
    :cond_d
    iget v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    int-to-float v4, v4

    iget-wide v14, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    double-to-float v6, v14

    sub-float/2addr v4, v6

    iget-object v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v6

    iget v6, v6, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v6, v6

    mul-float/2addr v6, v12

    div-float/2addr v6, v13

    sub-float/2addr v4, v6

    .line 1271
    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    int-to-float v6, v6

    iget-wide v14, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    double-to-float v14, v14

    sub-float/2addr v6, v14

    .line 1273
    :goto_6
    iget v14, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    if-ne v14, v7, :cond_f

    float-to-double v14, v6

    .line 1274
    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v17

    cmpg-double v9, v14, v17

    if-gez v9, :cond_e

    :goto_7
    const/4 v9, 0x1

    goto :goto_8

    :cond_e
    move v9, v10

    goto :goto_8

    :cond_f
    float-to-double v14, v6

    .line 1276
    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v17

    cmpl-double v9, v14, v17

    if-lez v9, :cond_e

    goto :goto_7

    :goto_8
    if-eqz v9, :cond_10

    .line 1279
    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v9

    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v10}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v14

    float-to-double v7, v6

    sub-double/2addr v14, v7

    double-to-float v6, v14

    invoke-virtual {v9, v11, v6}, Landroid/graphics/PointF;->set(FF)V

    .line 1280
    iget-object v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_9

    .line 1282
    :cond_10
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v7

    invoke-virtual {v7, v11, v11}, Landroid/graphics/PointF;->set(FF)V

    .line 1285
    :goto_9
    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    int-to-float v8, v7

    mul-float/2addr v8, v12

    div-float/2addr v8, v13

    int-to-float v9, v7

    const v10, 0x3f4ccccd    # 0.8f

    mul-float/2addr v9, v10

    div-float/2addr v9, v13

    int-to-float v7, v7

    .line 1287
    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v10}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v10

    iget v10, v10, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v10, v10

    div-float/2addr v7, v10

    mul-float/2addr v7, v4

    sub-float v10, v9, v7

    .line 1288
    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpg-float v8, v8, v10

    if-gez v8, :cond_12

    cmpg-float v7, v7, v9

    if-gez v7, :cond_11

    .line 1290
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v7

    iget v7, v7, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v7, v7

    mul-float/2addr v7, v12

    div-float/2addr v7, v13

    add-float/2addr v4, v7

    goto :goto_a

    .line 1292
    :cond_11
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v7

    iget v7, v7, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v7, v7

    mul-float/2addr v7, v12

    div-float/2addr v7, v13

    sub-float/2addr v4, v7

    goto :goto_a

    .line 1295
    :cond_12
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v4

    iget v4, v4, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v4, v4

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v4, v7

    div-float/2addr v4, v13

    .line 1299
    :goto_a
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/WideAnglePanoramaUI;->getPreviewFramLayout()Landroid/widget/FrameLayout;

    move-result-object v7

    invoke-virtual {v7}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v7

    int-to-float v7, v7

    iget v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    int-to-double v8, v8

    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v10}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v10

    mul-double/2addr v8, v10

    invoke-static {}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3700()F

    move-result v10

    float-to-double v10, v10

    div-double/2addr v8, v10

    double-to-float v8, v8

    div-float/2addr v7, v8

    .line 1300
    iget-object v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v8

    iget v8, v8, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v8, v8

    div-float/2addr v8, v13

    mul-float/2addr v8, v7

    .line 1301
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v13

    mul-float/2addr v4, v7

    mul-float/2addr v6, v7

    .line 1304
    iget v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    const/4 v10, 0x2

    if-ne v9, v10, :cond_13

    .line 1305
    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v9

    iget v9, v9, Landroid/graphics/PointF;->y:F

    add-float/2addr v6, v9

    .line 1307
    :cond_13
    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v9

    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v10}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v10

    iget v10, v10, Landroid/graphics/PointF;->x:F

    mul-float/2addr v10, v7

    iget-object v11, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v11}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v11

    iget v11, v11, Landroid/graphics/PointF;->y:F

    mul-float/2addr v11, v7

    invoke-virtual {v9, v10, v11}, Landroid/graphics/PointF;->set(FF)V

    :goto_b
    move/from16 v19, v8

    move v8, v1

    move/from16 v1, v19

    goto/16 :goto_18

    .line 1116
    :cond_14
    :goto_c
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v4

    iget v4, v4, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v7

    add-int/2addr v4, v7

    rem-int/lit16 v4, v4, 0x168

    const/16 v7, 0x5a

    if-ne v4, v7, :cond_15

    const/4 v4, 0x1

    goto :goto_d

    :cond_15
    move v4, v10

    .line 1117
    :goto_d
    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    const/4 v8, 0x2

    if-eq v7, v8, :cond_1d

    if-eq v7, v6, :cond_1d

    if-eqz v4, :cond_16

    .line 1122
    iget v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    int-to-float v4, v4

    iget-wide v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    double-to-float v6, v6

    sub-float/2addr v4, v6

    iget-object v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v6

    iget v6, v6, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v6, v6

    mul-float/2addr v6, v12

    div-float/2addr v6, v13

    sub-float/2addr v4, v6

    .line 1123
    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v7

    iget v7, v7, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    sub-int/2addr v6, v7

    int-to-float v6, v6

    div-float/2addr v6, v13

    sub-float/2addr v4, v6

    .line 1124
    iget-wide v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    double-to-float v6, v6

    goto :goto_e

    .line 1126
    :cond_16
    iget-wide v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    double-to-float v4, v6

    iget-object v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v6

    iget v6, v6, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v6, v6

    mul-float/2addr v6, v12

    div-float/2addr v6, v13

    sub-float/2addr v4, v6

    .line 1127
    iget v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    int-to-float v6, v6

    iget-wide v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    double-to-float v7, v7

    sub-float/2addr v6, v7

    .line 1129
    :goto_e
    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    if-nez v7, :cond_18

    float-to-double v7, v6

    .line 1130
    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v14

    cmpg-double v7, v7, v14

    if-gez v7, :cond_17

    :goto_f
    const/4 v9, 0x1

    goto :goto_10

    :cond_17
    move v9, v10

    goto :goto_10

    :cond_18
    float-to-double v7, v6

    .line 1132
    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v14

    cmpl-double v7, v7, v14

    if-lez v7, :cond_17

    goto :goto_f

    :goto_10
    if-eqz v9, :cond_19

    .line 1135
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v7

    iget-object v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v8

    float-to-double v14, v6

    sub-double/2addr v8, v14

    double-to-float v6, v8

    invoke-virtual {v7, v11, v6}, Landroid/graphics/PointF;->set(FF)V

    .line 1136
    iget-object v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_11

    .line 1138
    :cond_19
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v7

    invoke-virtual {v7, v11, v11}, Landroid/graphics/PointF;->set(FF)V

    .line 1141
    :goto_11
    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    int-to-float v8, v7

    mul-float/2addr v8, v12

    div-float/2addr v8, v13

    int-to-float v9, v7

    const v10, 0x3f4ccccd    # 0.8f

    mul-float/2addr v9, v10

    div-float/2addr v9, v13

    int-to-float v7, v7

    .line 1143
    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v10}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v10

    iget v10, v10, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v10, v10

    div-float/2addr v7, v10

    mul-float/2addr v7, v4

    sub-float v10, v9, v7

    .line 1144
    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpg-float v8, v8, v10

    if-gez v8, :cond_1b

    cmpg-float v7, v7, v9

    if-gez v7, :cond_1a

    .line 1146
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v7

    iget v7, v7, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v7, v7

    mul-float/2addr v7, v12

    div-float/2addr v7, v13

    add-float/2addr v4, v7

    goto :goto_12

    .line 1148
    :cond_1a
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v7

    iget v7, v7, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v7, v7

    mul-float/2addr v7, v12

    div-float/2addr v7, v13

    sub-float/2addr v4, v7

    goto :goto_12

    .line 1151
    :cond_1b
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v4

    iget v4, v4, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v4, v4

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v4, v7

    div-float/2addr v4, v13

    .line 1154
    :goto_12
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/camera/WideAnglePanoramaUI;->getPreviewFramLayout()Landroid/widget/FrameLayout;

    move-result-object v7

    invoke-virtual {v7}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v7

    int-to-float v7, v7

    iget v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    int-to-double v8, v8

    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v10}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v10

    mul-double/2addr v8, v10

    invoke-static {}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3700()F

    move-result v10

    float-to-double v10, v10

    div-double/2addr v8, v10

    double-to-float v8, v8

    div-float/2addr v7, v8

    .line 1155
    iget-object v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v8

    iget v8, v8, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v8, v8

    div-float/2addr v8, v13

    mul-float/2addr v8, v7

    .line 1156
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v13

    mul-float/2addr v4, v7

    mul-float/2addr v6, v7

    .line 1159
    iget v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    if-nez v9, :cond_1c

    .line 1160
    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v9

    iget v9, v9, Landroid/graphics/PointF;->y:F

    add-float/2addr v6, v9

    .line 1162
    :cond_1c
    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v9

    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v10}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v10

    iget v10, v10, Landroid/graphics/PointF;->x:F

    mul-float/2addr v10, v7

    iget-object v11, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v11}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v11

    iget v11, v11, Landroid/graphics/PointF;->y:F

    mul-float/2addr v11, v7

    invoke-virtual {v9, v10, v11}, Landroid/graphics/PointF;->set(FF)V

    goto/16 :goto_b

    :cond_1d
    if-eqz v4, :cond_1e

    .line 1168
    iget v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    int-to-float v4, v4

    iget-wide v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    double-to-float v7, v7

    sub-float/2addr v4, v7

    .line 1169
    iget-wide v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    double-to-float v7, v7

    iget-object v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v8

    iget v8, v8, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v8, v8

    mul-float/2addr v8, v12

    div-float/2addr v8, v13

    sub-float/2addr v7, v8

    .line 1170
    iget v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v9

    iget v9, v9, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    sub-int/2addr v8, v9

    int-to-float v8, v8

    goto :goto_13

    .line 1172
    :cond_1e
    iget-wide v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    double-to-float v4, v7

    .line 1173
    iget v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    int-to-float v7, v7

    iget-wide v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    double-to-float v8, v8

    sub-float/2addr v7, v8

    iget-object v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v8

    iget v8, v8, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v8, v8

    mul-float/2addr v8, v12

    :goto_13
    div-float/2addr v8, v13

    sub-float/2addr v7, v8

    .line 1175
    iget v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    if-ne v8, v6, :cond_20

    float-to-double v8, v4

    .line 1176
    iget-object v14, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v14}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v14

    cmpg-double v8, v8, v14

    if-gez v8, :cond_1f

    :goto_14
    const/4 v9, 0x1

    goto :goto_15

    :cond_1f
    move v9, v10

    goto :goto_15

    :cond_20
    float-to-double v8, v4

    .line 1178
    iget-object v14, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v14}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v14

    cmpl-double v8, v8, v14

    if-lez v8, :cond_1f

    goto :goto_14

    :goto_15
    if-eqz v9, :cond_21

    .line 1181
    iget-object v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v8

    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v9

    float-to-double v14, v4

    sub-double/2addr v9, v14

    double-to-float v4, v9

    invoke-virtual {v8, v4, v11}, Landroid/graphics/PointF;->set(FF)V

    .line 1182
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v8

    double-to-float v4, v8

    goto :goto_16

    .line 1184
    :cond_21
    iget-object v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v8

    invoke-virtual {v8, v11, v11}, Landroid/graphics/PointF;->set(FF)V

    .line 1187
    :goto_16
    iget v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_width:I

    int-to-float v9, v8

    mul-float/2addr v9, v12

    div-float/2addr v9, v13

    int-to-float v10, v8

    const v11, 0x3f4ccccd    # 0.8f

    mul-float/2addr v10, v11

    div-float/2addr v10, v13

    int-to-float v8, v8

    .line 1189
    iget-object v11, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v11}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v11

    iget v11, v11, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v11, v11

    div-float/2addr v8, v11

    mul-float/2addr v8, v7

    sub-float v11, v10, v8

    .line 1190
    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    cmpg-float v9, v9, v11

    if-gez v9, :cond_23

    cmpg-float v8, v8, v10

    if-gez v8, :cond_22

    .line 1192
    iget-object v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v8

    iget v8, v8, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v8, v8

    mul-float/2addr v8, v12

    div-float/2addr v8, v13

    add-float/2addr v7, v8

    goto :goto_17

    .line 1194
    :cond_22
    iget-object v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v8

    iget v8, v8, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v8, v8

    mul-float/2addr v8, v12

    div-float/2addr v8, v13

    sub-float/2addr v7, v8

    goto :goto_17

    .line 1197
    :cond_23
    iget-object v7, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v7}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v7

    iget v7, v7, Lcom/morphoinc/app/sdk/InitParam;->input_width:I

    int-to-float v7, v7

    const v8, 0x3f4ccccd    # 0.8f

    mul-float/2addr v7, v8

    div-float/2addr v7, v13

    .line 1200
    :goto_17
    iget-object v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v8}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/camera/WideAnglePanoramaUI;->getPreviewFramLayout()Landroid/widget/FrameLayout;

    move-result-object v8

    invoke-virtual {v8}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v8

    int-to-float v8, v8

    iget v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->output_height:I

    int-to-double v9, v9

    iget-object v11, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v11}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)D

    move-result-wide v11

    mul-double/2addr v9, v11

    invoke-static {}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3700()F

    move-result v11

    float-to-double v11, v11

    div-double/2addr v9, v11

    double-to-float v9, v9

    div-float/2addr v8, v9

    .line 1201
    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v9

    iget v9, v9, Lcom/morphoinc/app/sdk/InitParam;->input_height:I

    int-to-float v9, v9

    div-float/2addr v9, v13

    mul-float/2addr v9, v8

    .line 1202
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v13

    mul-float/2addr v4, v8

    mul-float/2addr v7, v8

    .line 1205
    iget v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    if-ne v10, v6, :cond_24

    .line 1206
    iget-object v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3800(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v6

    iget v6, v6, Landroid/graphics/PointF;->x:F

    add-float/2addr v4, v6

    .line 1208
    :cond_24
    iget-object v6, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v6}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v6

    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v10}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v10

    iget v10, v10, Landroid/graphics/PointF;->x:F

    mul-float/2addr v10, v8

    iget-object v11, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v11}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/graphics/PointF;

    move-result-object v11

    iget v11, v11, Landroid/graphics/PointF;->y:F

    mul-float/2addr v11, v8

    invoke-virtual {v6, v10, v11}, Landroid/graphics/PointF;->set(FF)V

    move v6, v7

    move v8, v9

    .line 1311
    :goto_18
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "left_margin-->"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", frame_cx-->"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v9, ", frame_w-->"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1312
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "top_margin-->"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", frame_cy-->"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v9, ", frame_h-->"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1313
    iget-object v0, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->frame_rect:Landroid/graphics/RectF;

    int-to-float v2, v2

    add-float/2addr v2, v4

    sub-float v4, v2, v8

    int-to-float v3, v3

    add-float/2addr v3, v6

    sub-float v5, v3, v1

    add-float/2addr v2, v8

    add-float/2addr v3, v1

    invoke-virtual {v0, v4, v5, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method


# virtual methods
.method public detect(DD)I
    .locals 18

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    .line 887
    iget-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->count:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    iput-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->count:J

    .line 888
    iget-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    const-wide/16 v7, 0x0

    cmpl-double v5, v5, v7

    if-nez v5, :cond_0

    iget-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x:D

    cmpl-double v5, v5, v7

    if-nez v5, :cond_0

    .line 889
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x:D

    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    goto :goto_0

    .line 891
    :cond_0
    iget-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    iput-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x:D

    .line 892
    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    .line 894
    :goto_0
    iget-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    cmpl-double v1, v1, v7

    if-nez v1, :cond_1

    iget-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    cmpl-double v1, v1, v7

    if-nez v1, :cond_1

    .line 895
    iput-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    iput-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    goto :goto_1

    .line 897
    :cond_1
    iget-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    iput-wide v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    .line 898
    iput-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    .line 901
    :goto_1
    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x_angle:I

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_2

    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x_angle:I

    int-to-float v1, v1

    cmpl-float v1, v1, v2

    if-nez v1, :cond_2

    .line 902
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3100(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/panoramagp31/RoundDetector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree0Base()I

    move-result v1

    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x_angle:I

    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x_angle:I

    goto :goto_2

    .line 904
    :cond_2
    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x_angle:I

    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x_angle:I

    .line 905
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3100(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/panoramagp31/RoundDetector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree0Base()I

    move-result v1

    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x_angle:I

    .line 907
    :goto_2
    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y_angle:I

    int-to-float v1, v1

    cmpl-float v1, v1, v2

    if-nez v1, :cond_3

    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y_angle:I

    int-to-float v1, v1

    cmpl-float v1, v1, v2

    if-nez v1, :cond_3

    .line 908
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3100(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/panoramagp31/RoundDetector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree0Base()I

    move-result v1

    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y_angle:I

    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y_angle:I

    goto :goto_3

    .line 910
    :cond_3
    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y_angle:I

    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y_angle:I

    .line 911
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3100(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/panoramagp31/RoundDetector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree0Base()I

    move-result v1

    iput v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y_angle:I

    .line 914
    :goto_3
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3100(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/panoramagp31/RoundDetector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->currentDegree0Base()I

    move-result v1

    .line 916
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "prev_x = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x:D

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v3, ", cur_x = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v3, ", mMaxWidth = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", cur_deg = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CAM_WidePanoModule"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 918
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v1

    iget v1, v1, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v3

    add-int/2addr v1, v3

    rem-int/lit16 v1, v1, 0x168

    const/16 v3, 0x5a

    const/16 v4, 0x10e

    if-eq v1, v3, :cond_5

    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    .line 919
    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v1

    iget v1, v1, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3000(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v3

    add-int/2addr v1, v3

    rem-int/lit16 v1, v1, 0x168

    if-ne v1, v4, :cond_4

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    goto :goto_5

    :cond_5
    :goto_4
    const/4 v1, 0x1

    .line 920
    :goto_5
    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    const/16 v8, 0x3f5

    const/high16 v11, 0x43b40000    # 360.0f

    const-wide/high16 v12, 0x4000000000000000L    # 2.0

    const/4 v14, 0x3

    const/4 v15, 0x2

    if-nez v3, :cond_7

    if-nez v1, :cond_6

    .line 923
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 929
    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x_angle:I

    iget v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x_angle:I

    sub-int/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    mul-int/lit16 v3, v3, 0x406

    int-to-float v3, v3

    div-float/2addr v3, v11

    .line 930
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "new diff method, diffx = "

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v8, "panwei"

    invoke-static {v8, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 932
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v4

    invoke-virtual {v4, v14}, Lcom/android/camera/WideAnglePanoramaUI;->getBgHeight(I)I

    move-result v4

    div-int/2addr v4, v15

    int-to-double v5, v4

    iget-wide v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    .line 933
    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v4

    div-int/2addr v4, v15

    int-to-double v7, v4

    sub-double/2addr v9, v7

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v4

    invoke-virtual {v4, v14}, Lcom/android/camera/WideAnglePanoramaUI;->getBgHeight(I)I

    move-result v4

    int-to-double v7, v4

    mul-double/2addr v9, v7

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v4

    int-to-double v7, v4

    div-double/2addr v9, v7

    mul-double/2addr v9, v12

    sub-double/2addr v5, v9

    double-to-int v4, v5

    .line 934
    new-instance v5, Landroid/os/Message;

    invoke-direct {v5}, Landroid/os/Message;-><init>()V

    .line 935
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, v5, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 936
    iput v4, v5, Landroid/os/Message;->arg2:I

    const/16 v3, 0x3ea

    .line 937
    iput v3, v5, Landroid/os/Message;->what:I

    .line 938
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_6

    .line 941
    :cond_6
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v3

    const/16 v4, 0x451

    invoke-virtual {v3, v4}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 946
    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x_angle:I

    iget v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x_angle:I

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    mul-int/lit16 v3, v3, 0x406

    int-to-float v3, v3

    div-float/2addr v3, v11

    .line 947
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/android/camera/WideAnglePanoramaUI;->getBgWidth(I)I

    move-result v4

    div-int/2addr v4, v15

    int-to-double v6, v4

    iget-wide v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    .line 948
    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v4

    div-int/2addr v4, v15

    int-to-double v14, v4

    sub-double/2addr v9, v14

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v4

    invoke-virtual {v4, v5}, Lcom/android/camera/WideAnglePanoramaUI;->getBgWidth(I)I

    move-result v4

    int-to-double v4, v4

    mul-double/2addr v9, v4

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v4

    int-to-double v4, v4

    div-double/2addr v9, v4

    mul-double/2addr v9, v12

    sub-double/2addr v6, v9

    double-to-int v4, v6

    .line 949
    new-instance v5, Landroid/os/Message;

    invoke-direct {v5}, Landroid/os/Message;-><init>()V

    .line 950
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, v5, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 951
    iput v4, v5, Landroid/os/Message;->arg2:I

    const/16 v3, 0x3f1

    .line 952
    iput v3, v5, Landroid/os/Message;->what:I

    .line 953
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 957
    :cond_7
    :goto_6
    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    const/16 v6, 0x3f6

    const/4 v10, 0x1

    if-ne v3, v10, :cond_9

    if-nez v1, :cond_8

    .line 960
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 965
    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x_angle:I

    iget v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x_angle:I

    sub-int/2addr v3, v10

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    mul-int/lit16 v3, v3, 0x406

    int-to-float v3, v3

    div-float/2addr v3, v11

    .line 966
    iget-object v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v10}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v10

    const/4 v11, 0x3

    invoke-virtual {v10, v11}, Lcom/android/camera/WideAnglePanoramaUI;->getBgHeight(I)I

    move-result v10

    const/4 v14, 0x2

    div-int/2addr v10, v14

    int-to-double v6, v10

    iget-wide v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    .line 967
    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v4

    div-int/2addr v4, v14

    move-wide/from16 v16, v6

    int-to-double v5, v4

    sub-double/2addr v8, v5

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v4

    invoke-virtual {v4, v11}, Lcom/android/camera/WideAnglePanoramaUI;->getBgHeight(I)I

    move-result v4

    int-to-double v4, v4

    mul-double/2addr v8, v4

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v4

    int-to-double v4, v4

    div-double/2addr v8, v4

    mul-double/2addr v8, v12

    sub-double v6, v16, v8

    double-to-int v4, v6

    .line 968
    new-instance v5, Landroid/os/Message;

    invoke-direct {v5}, Landroid/os/Message;-><init>()V

    .line 969
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, v5, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 970
    iput v4, v5, Landroid/os/Message;->arg2:I

    const/16 v3, 0x3e9

    .line 971
    iput v3, v5, Landroid/os/Message;->what:I

    .line 972
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_7

    .line 975
    :cond_8
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v3

    const/16 v4, 0x452

    invoke-virtual {v3, v4}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 980
    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_x_angle:I

    iget v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x_angle:I

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    mul-int/lit16 v3, v3, 0x406

    int-to-float v3, v3

    div-float/2addr v3, v11

    .line 982
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/android/camera/WideAnglePanoramaUI;->getBgWidth(I)I

    move-result v4

    const/4 v6, 0x2

    div-int/2addr v4, v6

    int-to-double v7, v4

    iget-wide v10, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    .line 983
    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v9

    div-int/2addr v9, v6

    int-to-double v14, v9

    sub-double/2addr v10, v14

    iget-object v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v9}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v9

    invoke-virtual {v9, v5}, Lcom/android/camera/WideAnglePanoramaUI;->getBgWidth(I)I

    move-result v9

    int-to-double v14, v9

    mul-double/2addr v10, v14

    iget-object v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v5}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v5

    int-to-double v14, v5

    div-double/2addr v10, v14

    mul-double/2addr v10, v12

    sub-double/2addr v7, v10

    double-to-int v5, v7

    .line 984
    new-instance v7, Landroid/os/Message;

    invoke-direct {v7}, Landroid/os/Message;-><init>()V

    .line 985
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, v7, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 986
    iput v5, v7, Landroid/os/Message;->arg2:I

    const/16 v3, 0x3f2

    .line 987
    iput v3, v7, Landroid/os/Message;->what:I

    .line 988
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 992
    :cond_9
    :goto_7
    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    const-wide v7, 0x4090180000000000L    # 1030.0

    const/4 v5, 0x2

    if-ne v3, v5, :cond_d

    .line 993
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    const/4 v5, 0x1

    invoke-static {v3, v5}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3302(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I

    if-nez v1, :cond_b

    .line 996
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v3

    const/16 v4, 0x451

    invoke-virtual {v3, v4}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 997
    iget-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    iget-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    sub-double/2addr v3, v5

    mul-double/2addr v3, v7

    iget-object v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v5}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v5

    int-to-double v5, v5

    div-double/2addr v3, v5

    double-to-float v3, v3

    .line 998
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v4

    iget v4, v4, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    const/16 v5, 0x10e

    if-ne v4, v5, :cond_a

    .line 999
    iget-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    iget-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    sub-double/2addr v3, v5

    mul-double/2addr v3, v7

    iget-object v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v5}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v5

    int-to-double v5, v5

    div-double/2addr v3, v5

    double-to-float v3, v3

    .line 1002
    :cond_a
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/android/camera/WideAnglePanoramaUI;->getBgWidth(I)I

    move-result v4

    const/4 v6, 0x2

    div-int/2addr v4, v6

    int-to-double v9, v4

    iget-wide v14, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    .line 1003
    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v4

    div-int/2addr v4, v6

    int-to-double v7, v4

    sub-double/2addr v14, v7

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v4

    invoke-virtual {v4, v5}, Lcom/android/camera/WideAnglePanoramaUI;->getBgWidth(I)I

    move-result v4

    int-to-double v4, v4

    mul-double/2addr v14, v4

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v4

    int-to-double v4, v4

    div-double/2addr v14, v4

    mul-double/2addr v14, v12

    sub-double/2addr v9, v14

    double-to-int v4, v9

    .line 1004
    new-instance v5, Landroid/os/Message;

    invoke-direct {v5}, Landroid/os/Message;-><init>()V

    .line 1005
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, v5, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1006
    iput v4, v5, Landroid/os/Message;->arg2:I

    const/16 v3, 0x3f1

    .line 1007
    iput v3, v5, Landroid/os/Message;->what:I

    .line 1008
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_8

    .line 1011
    :cond_b
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v3

    const/16 v4, 0x3f6

    invoke-virtual {v3, v4}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1012
    iget-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    iget-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    sub-double/2addr v3, v5

    const-wide v5, 0x4090180000000000L    # 1030.0

    mul-double/2addr v3, v5

    iget-object v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v5}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v5

    int-to-double v5, v5

    div-double/2addr v3, v5

    double-to-float v3, v3

    .line 1013
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v4

    iget v4, v4, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    const/16 v5, 0xb4

    if-ne v4, v5, :cond_c

    .line 1014
    iget-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    iget-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    sub-double/2addr v3, v5

    const-wide v5, 0x4090180000000000L    # 1030.0

    mul-double/2addr v3, v5

    iget-object v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v5}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v5

    int-to-double v5, v5

    div-double/2addr v3, v5

    double-to-float v3, v3

    .line 1017
    :cond_c
    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v4

    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Lcom/android/camera/WideAnglePanoramaUI;->getBgHeight(I)I

    move-result v4

    const/4 v6, 0x2

    div-int/2addr v4, v6

    int-to-double v7, v4

    iget-wide v9, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    .line 1018
    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v4

    div-int/2addr v4, v6

    int-to-double v14, v4

    sub-double/2addr v9, v14

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v4

    invoke-virtual {v4, v5}, Lcom/android/camera/WideAnglePanoramaUI;->getBgHeight(I)I

    move-result v4

    int-to-double v4, v4

    mul-double/2addr v9, v4

    iget-object v4, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v4

    int-to-double v4, v4

    div-double/2addr v9, v4

    mul-double/2addr v9, v12

    sub-double/2addr v7, v9

    double-to-int v4, v7

    .line 1019
    new-instance v5, Landroid/os/Message;

    invoke-direct {v5}, Landroid/os/Message;-><init>()V

    .line 1020
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, v5, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1021
    iput v4, v5, Landroid/os/Message;->arg2:I

    const/16 v3, 0x3e9

    .line 1022
    iput v3, v5, Landroid/os/Message;->what:I

    .line 1023
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1027
    :cond_d
    :goto_8
    iget v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_11

    .line 1028
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3302(Lcom/android/camera/WideAnglePanoramaModuleProxy;I)I

    if-nez v1, :cond_f

    .line 1031
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v1

    const/16 v3, 0x452

    invoke-virtual {v1, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1032
    iget-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    iget-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    sub-double/2addr v3, v5

    const-wide v5, 0x4090180000000000L    # 1030.0

    mul-double/2addr v3, v5

    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v1

    int-to-double v5, v1

    div-double/2addr v3, v5

    double-to-float v1, v3

    .line 1033
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v3

    iget v3, v3, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    const/16 v4, 0x10e

    if-ne v3, v4, :cond_e

    .line 1034
    iget-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    iget-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    sub-double/2addr v3, v5

    const-wide v5, 0x4090180000000000L    # 1030.0

    mul-double/2addr v3, v5

    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v1

    int-to-double v5, v1

    div-double/2addr v3, v5

    double-to-float v1, v3

    .line 1037
    :cond_e
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/android/camera/WideAnglePanoramaUI;->getBgWidth(I)I

    move-result v3

    const/4 v5, 0x2

    div-int/2addr v3, v5

    int-to-double v6, v3

    iget-wide v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    .line 1038
    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v3

    div-int/2addr v3, v5

    int-to-double v10, v3

    sub-double/2addr v8, v10

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v3

    invoke-virtual {v3, v4}, Lcom/android/camera/WideAnglePanoramaUI;->getBgWidth(I)I

    move-result v3

    int-to-double v3, v3

    mul-double/2addr v8, v3

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v3

    int-to-double v3, v3

    div-double/2addr v8, v3

    mul-double/2addr v8, v12

    sub-double/2addr v6, v8

    double-to-int v3, v6

    .line 1039
    new-instance v4, Landroid/os/Message;

    invoke-direct {v4}, Landroid/os/Message;-><init>()V

    .line 1040
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, v4, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1041
    iput v3, v4, Landroid/os/Message;->arg2:I

    const/16 v1, 0x3f2

    .line 1042
    iput v1, v4, Landroid/os/Message;->what:I

    .line 1043
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_9

    .line 1046
    :cond_f
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v1

    const/16 v3, 0x3f5

    invoke-virtual {v1, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1047
    iget-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    iget-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    sub-double/2addr v3, v5

    const-wide v5, 0x4090180000000000L    # 1030.0

    mul-double/2addr v3, v5

    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v1

    int-to-double v5, v1

    div-double/2addr v3, v5

    double-to-float v1, v3

    .line 1048
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/sdk/InitParam;

    move-result-object v3

    iget v3, v3, Lcom/morphoinc/app/sdk/InitParam;->output_rotation:I

    const/16 v4, 0x10e

    if-ne v3, v4, :cond_10

    .line 1049
    iget-wide v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->prev_y:D

    iget-wide v5, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_y:D

    sub-double/2addr v3, v5

    const-wide v5, 0x4090180000000000L    # 1030.0

    mul-double/2addr v3, v5

    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1600(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v1

    int-to-double v5, v1

    div-double/2addr v3, v5

    double-to-float v1, v3

    .line 1052
    :cond_10
    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v3

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Lcom/android/camera/WideAnglePanoramaUI;->getBgHeight(I)I

    move-result v3

    const/4 v5, 0x2

    div-int/2addr v3, v5

    int-to-double v6, v3

    iget-wide v8, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->cur_x:D

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    .line 1053
    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v3

    div-int/2addr v3, v5

    int-to-double v10, v3

    sub-double/2addr v8, v10

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$400(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/android/camera/WideAnglePanoramaUI;

    move-result-object v3

    invoke-virtual {v3, v4}, Lcom/android/camera/WideAnglePanoramaUI;->getBgHeight(I)I

    move-result v3

    int-to-double v3, v3

    mul-double/2addr v8, v3

    iget-object v3, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v3}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$1500(Lcom/android/camera/WideAnglePanoramaModuleProxy;)I

    move-result v3

    int-to-double v3, v3

    div-double/2addr v8, v3

    mul-double/2addr v8, v12

    sub-double/2addr v6, v8

    double-to-int v3, v6

    .line 1054
    new-instance v4, Landroid/os/Message;

    invoke-direct {v4}, Landroid/os/Message;-><init>()V

    .line 1055
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, v4, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1056
    iput v3, v4, Landroid/os/Message;->arg2:I

    const/16 v1, 0x3ea

    .line 1057
    iput v1, v4, Landroid/os/Message;->what:I

    .line 1058
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3200(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1063
    :cond_11
    :goto_9
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->isReverse()Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v0, "detect-> isReverse"

    .line 1064
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x2

    return v0

    .line 1071
    :cond_12
    iget-object v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->this$0:Lcom/android/camera/WideAnglePanoramaModuleProxy;

    invoke-static {v1}, Lcom/android/camera/WideAnglePanoramaModuleProxy;->access$3100(Lcom/android/camera/WideAnglePanoramaModuleProxy;)Lcom/morphoinc/app/panoramagp31/RoundDetector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/morphoinc/app/panoramagp31/RoundDetector;->detect()Z

    move-result v1

    if-eqz v1, :cond_14

    iget v1, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    const/4 v3, 0x1

    if-eq v1, v3, :cond_13

    if-nez v1, :cond_14

    .line 1072
    :cond_13
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "detect-> mRoundDetector.detect(), direction = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->direction:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    return v0

    .line 1075
    :cond_14
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->isIdle()Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v0, "detect-> isIdle"

    .line 1076
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x1

    return v0

    .line 1079
    :cond_15
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->checkSpeed()I

    move-result v1

    .line 1080
    invoke-direct/range {p0 .. p0}, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->updateFrame()V

    return v1
.end method

.method public getFrameRect()Landroid/graphics/RectF;
    .locals 0

    .line 1093
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->frame_rect:Landroid/graphics/RectF;

    return-object p0
.end method

.method public getPreviewCenteringMarginLeft()I
    .locals 0

    .line 1085
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->centering_margin_left:I

    return p0
.end method

.method public getPreviewCenteringMarginTop()I
    .locals 0

    .line 1089
    iget p0, p0, Lcom/android/camera/WideAnglePanoramaModuleProxy$PositionDetector;->centering_margin_top:I

    return p0
.end method
