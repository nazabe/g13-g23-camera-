.class Lcom/android/camera/ui/ThumbnailImageView$1;
.super Ljava/lang/Object;
.source "ThumbnailImageView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/ThumbnailImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ThumbnailImageView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ThumbnailImageView;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/android/camera/ui/ThumbnailImageView$1;->this$0:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 46
    iget-object p0, p0, Lcom/android/camera/ui/ThumbnailImageView$1;->this$0:Lcom/android/camera/ui/ThumbnailImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/ThumbnailImageView;->setVisibility(I)V

    return-void
.end method
