.class Lcom/android/camera/ui/SpecialCameraPopup$4;
.super Ljava/lang/Object;
.source "SpecialCameraPopup.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SpecialCameraPopup;->initPopup()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/SpecialCameraPopup;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/SpecialCameraPopup;)V
    .locals 0

    .line 703
    iput-object p1, p0, Lcom/android/camera/ui/SpecialCameraPopup$4;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 706
    iget-object p0, p0, Lcom/android/camera/ui/SpecialCameraPopup$4;->this$0:Lcom/android/camera/ui/SpecialCameraPopup;

    invoke-virtual {p0}, Lcom/android/camera/ui/SpecialCameraPopup;->showInformationList()V

    return-void
.end method
