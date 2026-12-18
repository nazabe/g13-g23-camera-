.class Lcom/android/camera/AnimationManager$11;
.super Ljava/lang/Thread;
.source "AnimationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/AnimationManager;->savePreviewFileRunnable(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/AnimationManager;

.field final synthetic val$bitmap:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/android/camera/AnimationManager;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1003
    iput-object p1, p0, Lcom/android/camera/AnimationManager$11;->this$0:Lcom/android/camera/AnimationManager;

    iput-object p2, p0, Lcom/android/camera/AnimationManager$11;->val$bitmap:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1005
    iget-object v0, p0, Lcom/android/camera/AnimationManager$11;->this$0:Lcom/android/camera/AnimationManager;

    iget-object p0, p0, Lcom/android/camera/AnimationManager$11;->val$bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p0}, Lcom/android/camera/AnimationManager;->savePreviewFile(Landroid/graphics/Bitmap;)V

    return-void
.end method
