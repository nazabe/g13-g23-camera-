.class Lcom/android/camera/ui/FilmStripView$2;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Lcom/android/camera/ui/FilmStripView$ImageData$PanoramaSupportCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilmStripView;->updateBottomControls(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/FilmStripView;

.field final synthetic val$requestId:I


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1181
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$2;->this$0:Lcom/android/camera/ui/FilmStripView;

    iput p2, p0, Lcom/android/camera/ui/FilmStripView$2;->val$requestId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public panoramaInfoAvailable(ZZ)V
    .locals 0

    .line 1186
    iget p1, p0, Lcom/android/camera/ui/FilmStripView$2;->val$requestId:I

    iget-object p2, p0, Lcom/android/camera/ui/FilmStripView$2;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-virtual {p2}, Lcom/android/camera/ui/FilmStripView;->getCurrentId()I

    move-result p2

    if-ne p1, p2, :cond_0

    .line 1187
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$2;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$100(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1190
    iget-object p1, p0, Lcom/android/camera/ui/FilmStripView$2;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p1}, Lcom/android/camera/ui/FilmStripView;->access$100(Lcom/android/camera/ui/FilmStripView;)Lcom/android/camera/ui/FilmStripView$Listener;

    move-result-object p1

    iget p0, p0, Lcom/android/camera/ui/FilmStripView$2;->val$requestId:I

    const/4 p2, 0x1

    invoke-interface {p1, p0, p2}, Lcom/android/camera/ui/FilmStripView$Listener;->onDataFocusChanged(IZ)V

    :cond_0
    return-void
.end method
