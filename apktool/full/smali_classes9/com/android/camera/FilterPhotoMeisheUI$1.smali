.class Lcom/android/camera/FilterPhotoMeisheUI$1;
.super Landroid/os/Handler;
.source "FilterPhotoMeisheUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/FilterPhotoMeisheUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/FilterPhotoMeisheUI;


# direct methods
.method constructor <init>(Lcom/android/camera/FilterPhotoMeisheUI;Landroid/os/Looper;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/android/camera/FilterPhotoMeisheUI$1;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 107
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 108
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    .line 109
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Bitmap;

    .line 110
    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI$1;->this$0:Lcom/android/camera/FilterPhotoMeisheUI;

    iget-object p0, p0, Lcom/android/camera/FilterPhotoMeisheUI;->filterSelectorView:Lcom/android/camera/ui/FilterSelectorView;

    invoke-virtual {p0, p1}, Lcom/android/camera/ui/FilterSelectorView;->setBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method
