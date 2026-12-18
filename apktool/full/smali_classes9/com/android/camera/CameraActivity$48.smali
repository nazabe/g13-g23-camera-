.class Lcom/android/camera/CameraActivity$48;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/CameraActivity;->showUndoDeletionBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/CameraActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/CameraActivity;)V
    .locals 0

    .line 5517
    iput-object p1, p0, Lcom/android/camera/CameraActivity$48;->this$0:Lcom/android/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 5520
    iget-object p1, p0, Lcom/android/camera/CameraActivity$48;->this$0:Lcom/android/camera/CameraActivity;

    invoke-static {p1}, Lcom/android/camera/CameraActivity;->access$1900(Lcom/android/camera/CameraActivity;)Lcom/android/camera/data/LocalDataAdapter;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/data/LocalDataAdapter;->undoDataRemoval()Z

    .line 5521
    iget-object p0, p0, Lcom/android/camera/CameraActivity$48;->this$0:Lcom/android/camera/CameraActivity;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/camera/CameraActivity;->access$8700(Lcom/android/camera/CameraActivity;Z)V

    return-void
.end method
