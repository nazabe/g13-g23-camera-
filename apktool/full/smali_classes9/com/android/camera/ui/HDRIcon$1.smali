.class Lcom/android/camera/ui/HDRIcon$1;
.super Ljava/lang/Object;
.source "HDRIcon.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/HDRIcon;->updateDrawable()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/HDRIcon;

.field final synthetic val$hdr:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/HDRIcon;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 88
    iput-object p1, p0, Lcom/android/camera/ui/HDRIcon$1;->this$0:Lcom/android/camera/ui/HDRIcon;

    iput-object p2, p0, Lcom/android/camera/ui/HDRIcon$1;->val$hdr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/android/camera/ui/HDRIcon$1;->val$hdr:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v1, "auto"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/HDRIcon$1;->this$0:Lcom/android/camera/ui/HDRIcon;

    sget v1, Lcom/android/camera/CaptureUI;->mDrawableBtnHDR_OFF:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    .line 94
    iget-object p0, p0, Lcom/android/camera/ui/HDRIcon$1;->this$0:Lcom/android/camera/ui/HDRIcon;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/ui/HDRIcon;->setHDROnIconVisible(Z)V

    goto :goto_1

    .line 91
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/android/camera/ui/HDRIcon$1;->this$0:Lcom/android/camera/ui/HDRIcon;

    sget v0, Lcom/android/camera/CaptureUI;->mDrawableBtnHDR_ON:I

    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    :goto_1
    return-void
.end method
