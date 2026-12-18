.class Lcom/android/camera/CaptureUI$63$1;
.super Ljava/lang/Object;
.source "CaptureUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CaptureUI$63;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/CaptureUI$63;


# direct methods
.method constructor <init>(Lcom/android/camera/CaptureUI$63;)V
    .locals 0

    .line 4153
    iput-object p1, p0, Lcom/android/camera/CaptureUI$63$1;->this$1:Lcom/android/camera/CaptureUI$63;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 4155
    iget-object v0, p0, Lcom/android/camera/CaptureUI$63$1;->this$1:Lcom/android/camera/CaptureUI$63;

    iget-object v0, v0, Lcom/android/camera/CaptureUI$63;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$3700(Lcom/android/camera/CaptureUI;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/CaptureUI$63$1;->this$1:Lcom/android/camera/CaptureUI$63;

    iget-object v0, v0, Lcom/android/camera/CaptureUI$63;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$3800(Lcom/android/camera/CaptureUI;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4156
    iget-object v0, p0, Lcom/android/camera/CaptureUI$63$1;->this$1:Lcom/android/camera/CaptureUI$63;

    iget-object v0, v0, Lcom/android/camera/CaptureUI$63;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0, v2}, Lcom/android/camera/CaptureUI;->access$3702(Lcom/android/camera/CaptureUI;I)I

    .line 4157
    iget-object p0, p0, Lcom/android/camera/CaptureUI$63$1;->this$1:Lcom/android/camera/CaptureUI$63;

    iget-object p0, p0, Lcom/android/camera/CaptureUI$63;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$3800(Lcom/android/camera/CaptureUI;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 4159
    :cond_0
    iget-object v0, p0, Lcom/android/camera/CaptureUI$63$1;->this$1:Lcom/android/camera/CaptureUI$63;

    iget-object v0, v0, Lcom/android/camera/CaptureUI$63;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$3700(Lcom/android/camera/CaptureUI;)I

    move-result v0

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/android/camera/CaptureUI$63$1;->this$1:Lcom/android/camera/CaptureUI$63;

    iget-object v0, v0, Lcom/android/camera/CaptureUI$63;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$3800(Lcom/android/camera/CaptureUI;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4160
    iget-object v0, p0, Lcom/android/camera/CaptureUI$63$1;->this$1:Lcom/android/camera/CaptureUI$63;

    iget-object v0, v0, Lcom/android/camera/CaptureUI$63;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0, v1}, Lcom/android/camera/CaptureUI;->access$3702(Lcom/android/camera/CaptureUI;I)I

    .line 4161
    iget-object v0, p0, Lcom/android/camera/CaptureUI$63$1;->this$1:Lcom/android/camera/CaptureUI$63;

    iget-object v0, v0, Lcom/android/camera/CaptureUI$63;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {v0}, Lcom/android/camera/CaptureUI;->access$3800(Lcom/android/camera/CaptureUI;)Landroid/widget/TextView;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/CaptureUI$63$1;->this$1:Lcom/android/camera/CaptureUI$63;

    iget-object p0, p0, Lcom/android/camera/CaptureUI$63;->this$0:Lcom/android/camera/CaptureUI;

    invoke-static {p0}, Lcom/android/camera/CaptureUI;->access$3900(Lcom/android/camera/CaptureUI;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1
    :goto_0
    return-void
.end method
