.class Lcom/android/camera/CaptureUI$9;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->setRulerBackgroundVisible(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 794
    iput-object p1, p0, Lcom/android/camera/CaptureUI$9;->this$0:Lcom/android/camera/CaptureUI;

    iput-boolean p2, p0, Lcom/android/camera/CaptureUI$9;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 797
    iget-object v0, p0, Lcom/android/camera/CaptureUI$9;->this$0:Lcom/android/camera/CaptureUI;

    iget-object v0, v0, Lcom/android/camera/CaptureUI;->mRulerBackground:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-boolean p0, p0, Lcom/android/camera/CaptureUI$9;->val$visible:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 p0, 0x8

    :goto_0
    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method
