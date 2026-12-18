.class Lcom/android/camera/WideAnglePanoramaUI$2;
.super Ljava/lang/Object;
.source "WideAnglePanoramaUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/WideAnglePanoramaUI;->onStopCapture()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/WideAnglePanoramaUI;


# direct methods
.method constructor <init>(Lcom/android/camera/WideAnglePanoramaUI;)V
    .locals 0

    .line 194
    iput-object p1, p0, Lcom/android/camera/WideAnglePanoramaUI$2;->this$0:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 197
    iget-object p0, p0, Lcom/android/camera/WideAnglePanoramaUI$2;->this$0:Lcom/android/camera/WideAnglePanoramaUI;

    invoke-static {p0}, Lcom/android/camera/WideAnglePanoramaUI;->access$000(Lcom/android/camera/WideAnglePanoramaUI;)Landroid/widget/TextView;

    move-result-object p0

    const v0, 0x7f1202e6

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method
