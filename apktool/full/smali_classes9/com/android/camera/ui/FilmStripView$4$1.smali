.class Lcom/android/camera/ui/FilmStripView$4$1;
.super Ljava/lang/Object;
.source "FilmStripView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/FilmStripView$4;->onDataLoaded()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/ui/FilmStripView$4;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/FilmStripView$4;)V
    .locals 0

    .line 1805
    iput-object p1, p0, Lcom/android/camera/ui/FilmStripView$4$1;->this$1:Lcom/android/camera/ui/FilmStripView$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 1807
    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$4$1;->this$1:Lcom/android/camera/ui/FilmStripView$4;

    iget-object p0, p0, Lcom/android/camera/ui/FilmStripView$4;->this$0:Lcom/android/camera/ui/FilmStripView;

    invoke-static {p0}, Lcom/android/camera/ui/FilmStripView;->access$900(Lcom/android/camera/ui/FilmStripView;)V

    return-void
.end method
