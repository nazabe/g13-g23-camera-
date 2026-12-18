.class Lcom/android/camera/CaptureUI$24;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI;->dismissFrontSoftLight()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CaptureUI;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI;)V
    .locals 0

    .line 1272
    iput-object p1, p0, Lcom/android/camera/CaptureUI$24;->this$0:Lcom/android/camera/CaptureUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 1274
    iget-object p0, p0, Lcom/android/camera/CaptureUI$24;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$600(Lcom/android/camera/CaptureUI;)Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/frontsoftlight/FrontSoftLightView;->dismissFrontSoftLight()V

    return-void
.end method
