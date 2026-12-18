.class Lcom/android/camera/CaptureModule$8;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule;->detectASDScene(Landroid/hardware/camera2/CaptureResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureModule;

.field final synthetic val$targetSceneForUI:I


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1434
    iput-object p1, p0, Lcom/android/camera/CaptureModule$8;->this$0:Lcom/android/camera/CaptureModule;

    iput p2, p0, Lcom/android/camera/CaptureModule$8;->val$targetSceneForUI:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1437
    iget v0, p0, Lcom/android/camera/CaptureModule$8;->val$targetSceneForUI:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3

    const/4 v3, 0x4

    if-eq v0, v3, :cond_2

    const/16 v2, 0x26

    if-eq v0, v2, :cond_1

    const/16 v2, 0x1f

    if-eq v0, v2, :cond_0

    const/16 v2, 0x20

    if-eq v0, v2, :cond_0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    packed-switch v0, :pswitch_data_2

    const/4 v0, 0x0

    goto :goto_0

    :pswitch_0
    const/16 v0, 0x11

    goto :goto_0

    :pswitch_1
    const/16 v0, 0x10

    goto :goto_0

    :pswitch_2
    const/16 v0, 0xf

    goto :goto_0

    :pswitch_3
    add-int/lit8 v0, v0, -0xb

    goto :goto_0

    :pswitch_4
    add-int/lit8 v0, v0, -0x5

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, -0x13

    goto :goto_0

    :cond_1
    const/16 v0, 0xe

    goto :goto_0

    :cond_2
    sub-int/2addr v0, v2

    goto :goto_0

    :cond_3
    sub-int/2addr v0, v1

    .line 1478
    :goto_0
    iget-object v2, p0, Lcom/android/camera/CaptureModule$8;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {v2}, Lcom/android/camera/CaptureModule;->access$1900(Lcom/android/camera/CaptureModule;)I

    move-result v2

    const/16 v3, 0x14

    if-lt v2, v3, :cond_4

    .line 1479
    iget-object p0, p0, Lcom/android/camera/CaptureModule$8;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1600(Lcom/android/camera/CaptureModule;)Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Lcom/android/camera/CaptureUI;->showASDLabel(IZ)V

    goto :goto_1

    .line 1481
    :cond_4
    iget-object p0, p0, Lcom/android/camera/CaptureModule$8;->this$0:Lcom/android/camera/CaptureModule;

    invoke-static {p0}, Lcom/android/camera/CaptureModule;->access$1908(Lcom/android/camera/CaptureModule;)I

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x13
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x2f
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
