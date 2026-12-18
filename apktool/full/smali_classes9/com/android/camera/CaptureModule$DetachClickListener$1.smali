.class Lcom/android/camera/CaptureModule$DetachClickListener$1;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnWindowAttachListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureModule$DetachClickListener;->clearOnDetach(Landroid/app/AlertDialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureModule$DetachClickListener;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureModule$DetachClickListener;)V
    .locals 0

    .line 2653
    iput-object p1, p0, Lcom/android/camera/CaptureModule$DetachClickListener$1;->this$1:Lcom/android/camera/CaptureModule$DetachClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onWindowAttached()V
    .locals 0

    .line 0
    return-void
.end method

.method public onWindowDetached()V
    .locals 1

    .line 2660
    iget-object p0, p0, Lcom/android/camera/CaptureModule$DetachClickListener$1;->this$1:Lcom/android/camera/CaptureModule$DetachClickListener;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/camera/CaptureModule$DetachClickListener;->access$6202(Lcom/android/camera/CaptureModule$DetachClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method
