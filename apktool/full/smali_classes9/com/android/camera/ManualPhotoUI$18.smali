.class Lcom/android/camera/ManualPhotoUI$18;
.super Ljava/lang/Object;
.source "ManualPhotoUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ManualPhotoUI;->setOnclickListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ManualPhotoUI;


# direct methods
.method constructor <init>(Lcom/android/camera/ManualPhotoUI;)V
    .locals 0

    .line 658
    iput-object p1, p0, Lcom/android/camera/ManualPhotoUI$18;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    const-string p1, "CAM_ManualPhotoUI"

    const-string v0, " mResetButton onClick"

    .line 661
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    iget-object p0, p0, Lcom/android/camera/ManualPhotoUI$18;->this$0:Lcom/android/camera/ManualPhotoUI;

    invoke-virtual {p0}, Lcom/android/camera/ManualPhotoUI;->resetFunction()V

    return-void
.end method
