.class Lcom/android/camera/ui/FilmstripBottomControls$2;
.super Ljava/lang/Object;
.source "FilmstripBottomControls.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilmstripBottomControls;->onFinishInflate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FilmstripBottomControls;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmstripBottomControls;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/android/camera/ui/FilmstripBottomControls$2;->this$0:Lcom/android/camera/ui/FilmstripBottomControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 84
    iget-object p1, p0, Lcom/android/camera/ui/FilmstripBottomControls$2;->this$0:Lcom/android/camera/ui/FilmstripBottomControls;

    invoke-static {p1}, Lcom/android/camera/ui/FilmstripBottomControls;->access$000(Lcom/android/camera/ui/FilmstripBottomControls;)Lcom/android/camera/ui/FilmstripBottomControls$BottomControlsListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 85
    iget-object p0, p0, Lcom/android/camera/ui/FilmstripBottomControls$2;->this$0:Lcom/android/camera/ui/FilmstripBottomControls;

    invoke-static {p0}, Lcom/android/camera/ui/FilmstripBottomControls;->access$000(Lcom/android/camera/ui/FilmstripBottomControls;)Lcom/android/camera/ui/FilmstripBottomControls$BottomControlsListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/ui/FilmstripBottomControls$BottomControlsListener;->onViewPhotoSphere()V

    :cond_0
    return-void
.end method
