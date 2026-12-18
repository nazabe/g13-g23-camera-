.class Lcom/android/camera/ManualPhotoUI$6;
.super Ljava/lang/Object;
.source "ManualPhotoUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ManualPhotoUI;->removeContentContainer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ManualPhotoUI;


# direct methods
.method constructor <init>(Lcom/android/camera/ManualPhotoUI;)V
    .locals 0

    .line 338
    iput-object p1, p0, Lcom/android/camera/ManualPhotoUI$6;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 340
    iget-object v0, p0, Lcom/android/camera/ManualPhotoUI$6;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {v0}, Lcom/android/camera/ManualPhotoUI;->access$900(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 341
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI$6;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-static {p0}, Lcom/android/camera/ManualPhotoUI;->access$900(Lcom/android/camera/ManualPhotoUI;)Landroid/widget/FrameLayout;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->removeAllViews()V

    :cond_0
    return-void
.end method
