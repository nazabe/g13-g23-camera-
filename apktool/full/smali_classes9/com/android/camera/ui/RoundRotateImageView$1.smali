.class Lcom/android/camera/ui/RoundRotateImageView$1;
.super Ljava/lang/Object;
.source "RoundRotateImageView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/RoundRotateImageView;->setBitmap(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/RoundRotateImageView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/RoundRotateImageView;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 214
    iget-object v0, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {v0}, Lcom/android/camera/ui/RoundRotateImageView;->access$000(Lcom/android/camera/ui/RoundRotateImageView;)[Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {v0}, Lcom/android/camera/ui/RoundRotateImageView;->access$100(Lcom/android/camera/ui/RoundRotateImageView;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 222
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {v0}, Lcom/android/camera/ui/RoundRotateImageView;->access$000(Lcom/android/camera/ui/RoundRotateImageView;)[Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    iget-object v3, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {v3}, Lcom/android/camera/ui/RoundRotateImageView;->access$000(Lcom/android/camera/ui/RoundRotateImageView;)[Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v3

    aget-object v3, v3, v2

    aput-object v3, v0, v1

    .line 223
    iget-object v0, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {v0}, Lcom/android/camera/ui/RoundRotateImageView;->access$000(Lcom/android/camera/ui/RoundRotateImageView;)[Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v3, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v4, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {v4}, Lcom/android/camera/ui/RoundRotateImageView;->access$200(Lcom/android/camera/ui/RoundRotateImageView;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-direct {v1, v3, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    aput-object v1, v0, v2

    .line 224
    iget-object v0, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    new-instance v1, Landroid/graphics/drawable/TransitionDrawable;

    iget-object v2, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {v2}, Lcom/android/camera/ui/RoundRotateImageView;->access$000(Lcom/android/camera/ui/RoundRotateImageView;)[Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/TransitionDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0, v1}, Lcom/android/camera/ui/RoundRotateImageView;->access$302(Lcom/android/camera/ui/RoundRotateImageView;Landroid/graphics/drawable/TransitionDrawable;)Landroid/graphics/drawable/TransitionDrawable;

    .line 225
    iget-object v0, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {v0}, Lcom/android/camera/ui/RoundRotateImageView;->access$300(Lcom/android/camera/ui/RoundRotateImageView;)Landroid/graphics/drawable/TransitionDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 226
    iget-object p0, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {p0}, Lcom/android/camera/ui/RoundRotateImageView;->access$300(Lcom/android/camera/ui/RoundRotateImageView;)Landroid/graphics/drawable/TransitionDrawable;

    move-result-object p0

    const/16 v0, 0x1f4

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/TransitionDrawable;->startTransition(I)V

    goto :goto_1

    .line 215
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    const/4 v3, 0x2

    new-array v3, v3, [Landroid/graphics/drawable/BitmapDrawable;

    invoke-static {v0, v3}, Lcom/android/camera/ui/RoundRotateImageView;->access$002(Lcom/android/camera/ui/RoundRotateImageView;[Landroid/graphics/drawable/BitmapDrawable;)[Landroid/graphics/drawable/BitmapDrawable;

    .line 216
    iget-object v0, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {v0}, Lcom/android/camera/ui/RoundRotateImageView;->access$000(Lcom/android/camera/ui/RoundRotateImageView;)[Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v4, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-virtual {v4}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget-object v5, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {v5}, Lcom/android/camera/ui/RoundRotateImageView;->access$200(Lcom/android/camera/ui/RoundRotateImageView;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    aput-object v3, v0, v2

    .line 217
    iget-object v0, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {v0}, Lcom/android/camera/ui/RoundRotateImageView;->access$000(Lcom/android/camera/ui/RoundRotateImageView;)[Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v3

    aget-object v3, v3, v2

    invoke-virtual {v0, v3}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "RotateImageView"

    const-string v3, "create new thumbs"

    .line 218
    invoke-static {v0, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    iget-object v0, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {v0}, Lcom/android/camera/ui/RoundRotateImageView;->access$000(Lcom/android/camera/ui/RoundRotateImageView;)[Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/ui/RoundRotateImageView$1;->this$0:Lcom/android/camera/ui/RoundRotateImageView;

    invoke-static {p0}, Lcom/android/camera/ui/RoundRotateImageView;->access$000(Lcom/android/camera/ui/RoundRotateImageView;)[Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p0

    aget-object p0, p0, v2

    aput-object p0, v0, v1

    :goto_1
    return-void
.end method
