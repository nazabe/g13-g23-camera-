.class Lcom/android/camera/ui/CountDownView$1;
.super Ljava/lang/Thread;
.source "CountDownView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/CountDownView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/CountDownView;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/CountDownView;Landroid/content/Context;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/android/camera/ui/CountDownView$1;->this$0:Lcom/android/camera/ui/CountDownView;

    iput-object p2, p0, Lcom/android/camera/ui/CountDownView$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 71
    invoke-static {}, Lcom/android/camera/ui/CountDownView;->access$000()Landroid/media/SoundPool;

    move-result-object v0

    if-nez v0, :cond_1

    .line 73
    iget-object v0, p0, Lcom/android/camera/ui/CountDownView$1;->val$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050004

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 74
    new-instance v0, Landroid/media/SoundPool;

    const/4 v3, 0x7

    invoke-direct {v0, v2, v3, v1}, Landroid/media/SoundPool;-><init>(III)V

    invoke-static {v0}, Lcom/android/camera/ui/CountDownView;->access$002(Landroid/media/SoundPool;)Landroid/media/SoundPool;

    goto :goto_0

    .line 76
    :cond_0
    new-instance v0, Landroid/media/SoundPool;

    const/4 v3, 0x5

    invoke-direct {v0, v2, v3, v1}, Landroid/media/SoundPool;-><init>(III)V

    invoke-static {v0}, Lcom/android/camera/ui/CountDownView;->access$002(Landroid/media/SoundPool;)Landroid/media/SoundPool;

    .line 78
    :goto_0
    invoke-static {}, Lcom/android/camera/ui/CountDownView;->access$000()Landroid/media/SoundPool;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/ui/CountDownView$1;->val$context:Landroid/content/Context;

    const v3, 0x7f110001

    invoke-virtual {v0, v1, v3, v2}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v0

    invoke-static {v0}, Lcom/android/camera/ui/CountDownView;->access$102(I)I

    .line 79
    invoke-static {}, Lcom/android/camera/ui/CountDownView;->access$000()Landroid/media/SoundPool;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/ui/CountDownView$1;->val$context:Landroid/content/Context;

    const v1, 0x7f110002

    invoke-virtual {v0, p0, v1, v2}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result p0

    invoke-static {p0}, Lcom/android/camera/ui/CountDownView;->access$202(I)I

    :cond_1
    return-void
.end method
