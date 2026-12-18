.class Lcom/android/camera/MacroDistanceVideoModuleProxy$3;
.super Ljava/lang/Object;
.source "MacroDistanceVideoModuleProxy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/MacroDistanceVideoModuleProxy;->showCloseButton()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/MacroDistanceVideoModuleProxy;


# direct methods
.method constructor <init>(Lcom/android/camera/MacroDistanceVideoModuleProxy;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy$3;->this$0:Lcom/android/camera/MacroDistanceVideoModuleProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 195
    iget-object p0, p0, Lcom/android/camera/MacroDistanceVideoModuleProxy$3;->this$0:Lcom/android/camera/MacroDistanceVideoModuleProxy;

    iget-object p0, p0, Lcom/android/camera/ModuleProxyBase;->mActivity:Lcom/android/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getAnimationManager()Lcom/android/camera/AnimationManager;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/camera/AnimationManager;->moveToPositon(I)V

    return-void
.end method
