.class Lcom/android/camera/ui/UvFilterIcon$1;
.super Ljava/lang/Object;
.source "UvFilterIcon.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/UvFilterIcon;->onSettingsChanged(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/UvFilterIcon;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/UvFilterIcon;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/android/camera/ui/UvFilterIcon$1;->this$0:Lcom/android/camera/ui/UvFilterIcon;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 93
    iget-object p0, p0, Lcom/android/camera/ui/UvFilterIcon$1;->this$0:Lcom/android/camera/ui/UvFilterIcon;

    sget v0, Lcom/android/camera/CaptureUI;->mDrawableBtnFilterFocus:I

    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    return-void
.end method
