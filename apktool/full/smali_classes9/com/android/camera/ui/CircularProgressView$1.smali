.class Lcom/android/camera/ui/CircularProgressView$1;
.super Ljava/lang/Object;
.source "CircularProgressView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/CircularProgressView;->startProgress()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/CircularProgressView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/CircularProgressView;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/android/camera/ui/CircularProgressView$1;->this$0:Lcom/android/camera/ui/CircularProgressView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 115
    iget-object v0, p0, Lcom/android/camera/ui/CircularProgressView$1;->this$0:Lcom/android/camera/ui/CircularProgressView;

    invoke-static {v0}, Lcom/android/camera/ui/CircularProgressView;->access$000(Lcom/android/camera/ui/CircularProgressView;)I

    move-result v1

    iget-object p0, p0, Lcom/android/camera/ui/CircularProgressView$1;->this$0:Lcom/android/camera/ui/CircularProgressView;

    invoke-static {p0}, Lcom/android/camera/ui/CircularProgressView;->access$100(Lcom/android/camera/ui/CircularProgressView;)I

    move-result p0

    int-to-long v2, p0

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/camera/ui/CircularProgressView;->setProgress(IJ)V

    return-void
.end method
