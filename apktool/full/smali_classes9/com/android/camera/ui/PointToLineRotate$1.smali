.class Lcom/android/camera/ui/PointToLineRotate$1;
.super Ljava/lang/Object;
.source "PointToLineRotate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/PointToLineRotate;->loading()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/PointToLineRotate;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/PointToLineRotate;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/android/camera/ui/PointToLineRotate$1;->this$0:Lcom/android/camera/ui/PointToLineRotate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/android/camera/ui/PointToLineRotate$1;->this$0:Lcom/android/camera/ui/PointToLineRotate;

    invoke-static {v0}, Lcom/android/camera/ui/PointToLineRotate;->access$000(Lcom/android/camera/ui/PointToLineRotate;)V

    .line 119
    iget-object p0, p0, Lcom/android/camera/ui/PointToLineRotate$1;->this$0:Lcom/android/camera/ui/PointToLineRotate;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
