.class Lcom/android/camera/ui/CameraGif2View$1;
.super Ljava/lang/Object;
.source "CameraGif2View.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/CameraGif2View;->setImageDrawable(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/CameraGif2View;

.field final synthetic val$resourceId:I


# direct methods
.method constructor <init>(Lcom/android/camera/ui/CameraGif2View;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lcom/android/camera/ui/CameraGif2View$1;->this$0:Lcom/android/camera/ui/CameraGif2View;

    iput p2, p0, Lcom/android/camera/ui/CameraGif2View$1;->val$resourceId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 41
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/ui/CameraGif2View$1;->this$0:Lcom/android/camera/ui/CameraGif2View;

    .line 42
    invoke-virtual {v0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/android/camera/ui/CameraGif2View$1;->val$resourceId:I

    invoke-static {v0, v1}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/res/Resources;I)Landroid/graphics/ImageDecoder$Source;

    move-result-object v0

    new-instance v1, Lcom/android/camera/ui/CameraGif2View$1$1;

    invoke-direct {v1, p0}, Lcom/android/camera/ui/CameraGif2View$1$1;-><init>(Lcom/android/camera/ui/CameraGif2View$1;)V

    .line 41
    invoke-static {v0, v1}, Landroid/graphics/ImageDecoder;->decodeDrawable(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 66
    instance-of v1, v0, Landroid/graphics/drawable/AnimatedImageDrawable;

    if-eqz v1, :cond_0

    .line 67
    iget-object p0, p0, Lcom/android/camera/ui/CameraGif2View$1;->this$0:Lcom/android/camera/ui/CameraGif2View;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 68
    check-cast v0, Landroid/graphics/drawable/AnimatedImageDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimatedImageDrawable;->start()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 71
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
