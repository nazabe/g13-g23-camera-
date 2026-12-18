.class Lcom/android/camera/ui/SeekBarControlUI$8;
.super Ljava/lang/Object;
.source "SeekBarControlUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/SeekBarControlUI;->loadView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/SeekBarControlUI;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/SeekBarControlUI;)V
    .locals 0

    .line 276
    iput-object p1, p0, Lcom/android/camera/ui/SeekBarControlUI$8;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 281
    iget-object p0, p0, Lcom/android/camera/ui/SeekBarControlUI$8;->this$0:Lcom/android/camera/ui/SeekBarControlUI;

    iget-boolean p1, p0, Lcom/android/camera/ui/SeekBarControlUI;->showSeekBar:Z

    const/4 v0, 0x2

    if-eqz p1, :cond_0

    .line 283
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/SeekBarControlUI;->hideWithAnim(I)V

    goto :goto_0

    .line 290
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/camera/ui/SeekBarControlUI;->showWithAnim(I)V

    :goto_0
    return-void
.end method
