.class Lcom/android/camera/meishecam/GLRenderer$2;
.super Ljava/lang/Object;
.source "GLRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/meishecam/GLRenderer;->destroyGlResource()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/meishecam/GLRenderer;


# direct methods
.method constructor <init>(Lcom/android/camera/meishecam/GLRenderer;)V
    .locals 0

    .line 518
    iput-object p1, p0, Lcom/android/camera/meishecam/GLRenderer$2;->this$0:Lcom/android/camera/meishecam/GLRenderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 521
    iget-object p0, p0, Lcom/android/camera/meishecam/GLRenderer$2;->this$0:Lcom/android/camera/meishecam/GLRenderer;

    invoke-static {p0}, Lcom/android/camera/meishecam/GLRenderer;->access$000(Lcom/android/camera/meishecam/GLRenderer;)Lcom/android/camera/meishecam/EffectRenderCoreWrapper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/meishecam/EffectRenderCoreWrapper;->destroyGlResource()V

    return-void
.end method
