.class Lcom/android/camera/ui/ControlPanel$1;
.super Ljava/lang/Object;
.source "ControlPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/ControlPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ControlPanel;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ControlPanel;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel$1;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 89
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel$1;->this$0:Lcom/android/camera/ui/ControlPanel;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/camera/ui/ControlPanel;->access$002(Lcom/android/camera/ui/ControlPanel;Z)Z

    return-void
.end method
