.class Lcom/android/camera/data/FixedFirstDataAdapter$2;
.super Ljava/lang/Object;
.source "FixedFirstDataAdapter.java"

# interfaces
.implements Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/data/FixedFirstDataAdapter;->onDataUpdated(Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/data/FixedFirstDataAdapter;

.field final synthetic val$reporter:Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;


# direct methods
.method constructor <init>(Lcom/android/camera/data/FixedFirstDataAdapter;Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 154
    iput-object p1, p0, Lcom/android/camera/data/FixedFirstDataAdapter$2;->this$0:Lcom/android/camera/data/FixedFirstDataAdapter;

    iput-object p2, p0, Lcom/android/camera/data/FixedFirstDataAdapter$2;->val$reporter:Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isDataRemoved(I)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 157
    iget-object p0, p0, Lcom/android/camera/data/FixedFirstDataAdapter$2;->val$reporter:Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    invoke-interface {p0, p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;->isDataRemoved(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isDataUpdated(I)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 162
    iget-object p0, p0, Lcom/android/camera/data/FixedFirstDataAdapter$2;->val$reporter:Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    invoke-interface {p0, p1}, Lcom/android/camera/ui/FilmStripView$DataAdapter$UpdateReporter;->isDataUpdated(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
