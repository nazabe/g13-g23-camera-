.class Lcom/android/camera/CaptureUI$DecodeTask;
.super Landroid/os/AsyncTask;
.source "CaptureUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DecodeTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private final mData:[B

.field private mOrientation:I

.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method public constructor <init>(Lcom/android/camera/CaptureUI;[BI)V
    .locals 0

    .line 4502
    iput-object p1, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 4503
    iput-object p2, p0, Lcom/android/camera/CaptureUI$DecodeTask;->mData:[B

    .line 4504
    iput p3, p0, Lcom/android/camera/CaptureUI$DecodeTask;->mOrientation:I

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;
    .locals 10

    .line 4509
    iget-object p1, p0, Lcom/android/camera/CaptureUI$DecodeTask;->mData:[B

    iget-object v0, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$5600(Lcom/android/camera/CaptureUI;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/camera/util/CameraUtil;->downSample([BI)Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 p1, -0x1

    if-eqz v1, :cond_2

    .line 4510
    iget-object v0, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isCaptureIntent()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    .line 4511
    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->isCameraInFloatWindow(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4512
    iget-object v0, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/util/CameraUtil;->getDisplayRotationFromId0(Landroid/content/Context;)I

    move-result v0

    .line 4513
    iget-object v2, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v2

    iget v2, v2, Lcom/android/camera/CaptureModule;->mImageIntentOrientation:I

    if-eq v2, v0, :cond_1

    iget-object v2, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v2

    iget v2, v2, Lcom/android/camera/CaptureModule;->mImageIntentOrientation:I

    if-ne v2, p1, :cond_0

    goto :goto_0

    .line 4516
    :cond_0
    iget-object p0, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    iget p0, p0, Lcom/android/camera/CaptureModule;->mImageIntentOrientation:I

    sub-int/2addr v0, p0

    invoke-static {v1, v0}, Lcom/android/camera/util/CameraUtil;->rotate(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 4514
    :cond_1
    :goto_0
    iget p0, p0, Lcom/android/camera/CaptureUI$DecodeTask;->mOrientation:I

    invoke-static {v1, p0}, Lcom/android/camera/util/CameraUtil;->rotate(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 4520
    :cond_2
    iget-object v0, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$300(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f050058

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    const/4 v2, 0x1

    const/16 v3, 0x10e

    const/high16 v4, 0x43870000    # 270.0f

    const/16 v5, 0x5a

    const/high16 v6, 0x42b40000    # 90.0f

    if-eqz v0, :cond_7

    if-eqz v1, :cond_3

    .line 4521
    iget-object p1, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p1

    if-nez p1, :cond_3

    .line 4522
    new-instance p0, Landroid/graphics/Matrix;

    invoke-direct {p0}, Landroid/graphics/Matrix;-><init>()V

    .line 4523
    invoke-virtual {p0, v6}, Landroid/graphics/Matrix;->preRotate(F)Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 4524
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v7, 0x0

    move-object v6, p0

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_3
    if-eqz v1, :cond_6

    .line 4525
    iget-object p1, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result p1

    if-ne p1, v2, :cond_6

    .line 4526
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 4527
    iget p0, p0, Lcom/android/camera/CaptureUI$DecodeTask;->mOrientation:I

    if-eq p0, v5, :cond_5

    if-ne p0, v3, :cond_4

    goto :goto_1

    .line 4530
    :cond_4
    invoke-virtual {p1, v6}, Landroid/graphics/Matrix;->preRotate(F)Z

    goto :goto_2

    .line 4528
    :cond_5
    :goto_1
    invoke-virtual {p1, v4}, Landroid/graphics/Matrix;->preRotate(F)Z

    :goto_2
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 4532
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v7, 0x0

    move-object v6, p1

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_6
    return-object v1

    :cond_7
    const/high16 v0, 0x43340000    # 180.0f

    const/16 v7, 0xb4

    const/4 v8, 0x0

    if-eqz v1, :cond_c

    .line 4535
    iget-object v9, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v9}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/camera/CaptureModule;->getCameraId()I

    move-result v9

    if-ne v9, v2, :cond_c

    .line 4536
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 4537
    iget-object v2, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v2

    iget v2, v2, Lcom/android/camera/CaptureModule;->mImageIntentOrientation:I

    if-ne v2, v5, :cond_8

    .line 4538
    invoke-virtual {p1, v4}, Landroid/graphics/Matrix;->preRotate(F)Z

    goto :goto_3

    .line 4539
    :cond_8
    iget-object v2, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v2

    iget v2, v2, Lcom/android/camera/CaptureModule;->mImageIntentOrientation:I

    if-nez v2, :cond_9

    .line 4540
    invoke-virtual {p1, v8}, Landroid/graphics/Matrix;->preRotate(F)Z

    goto :goto_3

    .line 4541
    :cond_9
    iget-object v2, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v2

    iget v2, v2, Lcom/android/camera/CaptureModule;->mImageIntentOrientation:I

    if-ne v2, v7, :cond_a

    .line 4542
    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->preRotate(F)Z

    goto :goto_3

    .line 4543
    :cond_a
    iget-object p0, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    iget p0, p0, Lcom/android/camera/CaptureModule;->mImageIntentOrientation:I

    if-ne p0, v3, :cond_b

    .line 4544
    invoke-virtual {p1, v6}, Landroid/graphics/Matrix;->preRotate(F)Z

    :cond_b
    :goto_3
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 4546
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v7, 0x0

    move-object v6, p1

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 4548
    :cond_c
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    .line 4549
    iget-object v2, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v2

    iget v2, v2, Lcom/android/camera/CaptureModule;->mImageIntentOrientation:I

    if-ne v2, v5, :cond_d

    .line 4550
    invoke-virtual {v9, v4}, Landroid/graphics/Matrix;->preRotate(F)Z

    goto :goto_5

    .line 4551
    :cond_d
    iget-object v2, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v2

    iget v2, v2, Lcom/android/camera/CaptureModule;->mImageIntentOrientation:I

    if-eqz v2, :cond_10

    iget-object v2, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v2}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object v2

    iget v2, v2, Lcom/android/camera/CaptureModule;->mImageIntentOrientation:I

    if-ne v2, p1, :cond_e

    goto :goto_4

    .line 4553
    :cond_e
    iget-object p1, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p1

    iget p1, p1, Lcom/android/camera/CaptureModule;->mImageIntentOrientation:I

    if-ne p1, v3, :cond_f

    .line 4554
    invoke-virtual {v9, v6}, Landroid/graphics/Matrix;->preRotate(F)Z

    goto :goto_5

    .line 4555
    :cond_f
    iget-object p0, p0, Lcom/android/camera/CaptureUI$DecodeTask;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$500(Lcom/android/camera/CaptureUI;)Lcom/android/camera/CaptureModule;

    move-result-object p0

    iget p0, p0, Lcom/android/camera/CaptureModule;->mImageIntentOrientation:I

    if-ne p0, v7, :cond_11

    .line 4556
    invoke-virtual {v9, v0}, Landroid/graphics/Matrix;->preRotate(F)Z

    goto :goto_5

    .line 4552
    :cond_10
    :goto_4
    invoke-virtual {v9, v8}, Landroid/graphics/Matrix;->preRotate(F)Z

    :cond_11
    :goto_5
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 4558
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v7, 0x0

    move-object v6, v9

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 4498
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI$DecodeTask;->doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 4498
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI$DecodeTask;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
