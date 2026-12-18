.class Lcom/android/camera/ui/FlashToggleButton$1;
.super Ljava/lang/Object;
.source "FlashToggleButton.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FlashToggleButton;->init(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FlashToggleButton;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FlashToggleButton;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/android/camera/ui/FlashToggleButton$1;->this$0:Lcom/android/camera/ui/FlashToggleButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 88
    iget-object p1, p0, Lcom/android/camera/ui/FlashToggleButton$1;->this$0:Lcom/android/camera/ui/FlashToggleButton;

    invoke-static {p1}, Lcom/android/camera/ui/FlashToggleButton;->access$000(Lcom/android/camera/ui/FlashToggleButton;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 89
    iget-object p1, p0, Lcom/android/camera/ui/FlashToggleButton$1;->this$0:Lcom/android/camera/ui/FlashToggleButton;

    invoke-static {p1}, Lcom/android/camera/ui/FlashToggleButton;->access$100(Lcom/android/camera/ui/FlashToggleButton;)[I

    move-result-object p1

    const-string v0, "pref_camera2_video_flashmode_key"

    goto :goto_0

    .line 92
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/FlashToggleButton$1;->this$0:Lcom/android/camera/ui/FlashToggleButton;

    invoke-static {p1}, Lcom/android/camera/ui/FlashToggleButton;->access$200(Lcom/android/camera/ui/FlashToggleButton;)[I

    move-result-object p1

    const-string v0, "pref_camera2_flashmode_key"

    .line 95
    :goto_0
    iget-object v1, p0, Lcom/android/camera/ui/FlashToggleButton$1;->this$0:Lcom/android/camera/ui/FlashToggleButton;

    invoke-static {v1}, Lcom/android/camera/ui/FlashToggleButton;->access$300(Lcom/android/camera/ui/FlashToggleButton;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    array-length p1, p1

    rem-int/2addr v2, p1

    invoke-static {v1, v2}, Lcom/android/camera/ui/FlashToggleButton;->access$302(Lcom/android/camera/ui/FlashToggleButton;I)I

    .line 96
    iget-object p1, p0, Lcom/android/camera/ui/FlashToggleButton$1;->this$0:Lcom/android/camera/ui/FlashToggleButton;

    invoke-static {p1}, Lcom/android/camera/ui/FlashToggleButton;->access$400(Lcom/android/camera/ui/FlashToggleButton;)Lcom/android/camera/SettingsManager;

    move-result-object p1

    iget-object v1, p0, Lcom/android/camera/ui/FlashToggleButton$1;->this$0:Lcom/android/camera/ui/FlashToggleButton;

    invoke-static {v1}, Lcom/android/camera/ui/FlashToggleButton;->access$300(Lcom/android/camera/ui/FlashToggleButton;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/android/camera/SettingsManager;->setValueIndex(Ljava/lang/String;I)V

    .line 97
    iget-object p0, p0, Lcom/android/camera/ui/FlashToggleButton$1;->this$0:Lcom/android/camera/ui/FlashToggleButton;

    invoke-static {p0}, Lcom/android/camera/ui/FlashToggleButton;->access$500(Lcom/android/camera/ui/FlashToggleButton;)V

    return-void
.end method
