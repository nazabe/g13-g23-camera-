.class Lcom/android/camera/MacroDistancePhotoUI$1;
.super Ljava/lang/Object;
.source "MacroDistancePhotoUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/MacroDistancePhotoUI;->initUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/MacroDistancePhotoUI;


# direct methods
.method constructor <init>(Lcom/android/camera/MacroDistancePhotoUI;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/android/camera/MacroDistancePhotoUI$1;->this$0:Lcom/android/camera/MacroDistancePhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/android/camera/MacroDistancePhotoUI$1;->this$0:Lcom/android/camera/MacroDistancePhotoUI;

    invoke-static {p0}, Lcom/android/camera/MacroDistancePhotoUI;->access$000(Lcom/android/camera/MacroDistancePhotoUI;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void
.end method
