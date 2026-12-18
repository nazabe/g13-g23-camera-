.class Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener$1;
.super Ljava/lang/Object;
.source "FilterPhotoMeisheModuleProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->onPreviewData([B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;

.field final synthetic val$data:[B


# direct methods
.method constructor <init>(Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 389
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener$1;->this$1:Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;

    iput-object p2, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener$1;->val$data:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 405
    iget-object v0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener$1;->this$1:Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;

    iget-object v0, v0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener;->this$0:Lcom/android/camera/FilterPhotoMeisheModuleProxy;

    invoke-static {v0}, Lcom/android/camera/FilterPhotoMeisheModuleProxy;->access$000(Lcom/android/camera/FilterPhotoMeisheModuleProxy;)Lcom/android/camera/FilterPhotoMeisheUI;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheModuleProxy$PreviewDataListener$1;->val$data:[B

    const/16 v1, 0x90

    const/16 v2, 0x11

    const/16 v3, 0xc0

    invoke-virtual {v0, p0, v3, v1, v2}, Lcom/android/camera/FilterPhotoMeisheUI;->updateSP([BIII)V

    return-void
.end method
