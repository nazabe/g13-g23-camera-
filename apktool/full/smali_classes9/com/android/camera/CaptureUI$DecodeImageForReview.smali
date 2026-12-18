.class Lcom/android/camera/CaptureUI$DecodeImageForReview;
.super Lcom/android/camera/CaptureUI$DecodeTask;
.source "CaptureUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DecodeImageForReview"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method public constructor <init>(Lcom/android/camera/CaptureUI;[BI)V
    .locals 0

    .line 4570
    iput-object p1, p0, Lcom/android/camera/CaptureUI$DecodeImageForReview;->this$0:Lcom/android/camera/CaptureUI;

    .line 4571
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/CaptureUI$DecodeTask;-><init>(Lcom/android/camera/CaptureUI;[BI)V

    return-void
.end method


# virtual methods
.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 4576
    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4579
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI$DecodeImageForReview;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$1800(Lcom/android/camera/CaptureUI;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 4580
    iget-object p1, p0, Lcom/android/camera/CaptureUI$DecodeImageForReview;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p1}, Lcom/android/camera/CaptureUI;->access$1800(Lcom/android/camera/CaptureUI;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 4581
    iget-object p0, p0, Lcom/android/camera/CaptureUI$DecodeImageForReview;->this$0:Lcom/android/camera/CaptureUI;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/camera/CaptureUI;->access$5702(Lcom/android/camera/CaptureUI;Lcom/android/camera/CaptureUI$DecodeImageForReview;)Lcom/android/camera/CaptureUI$DecodeImageForReview;

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 4569
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/android/camera/CaptureUI$DecodeImageForReview;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
