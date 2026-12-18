.class Lcom/android/camera/motosetting/AniDialog/AniDialog$1;
.super Ljava/lang/Object;
.source "AniDialog.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/AniDialog/AniDialog;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$1;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 97
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    .line 98
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v1

    int-to-float v1, v1

    .line 99
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v2

    int-to-float v2, v2

    .line 100
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    int-to-float p1, p1

    .line 101
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    .line 102
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    cmpl-float v0, v3, v0

    if-lez v0, :cond_0

    cmpg-float v0, v3, v1

    if-gez v0, :cond_0

    cmpl-float v0, p2, v2

    if-lez v0, :cond_0

    cmpg-float p1, p2, p1

    if-gez p1, :cond_0

    goto :goto_0

    .line 105
    :cond_0
    iget-object p0, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$1;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-static {p0}, Lcom/android/camera/motosetting/AniDialog/AniDialog;->access$000(Lcom/android/camera/motosetting/AniDialog/AniDialog;)V

    :goto_0
    const/4 p0, 0x0

    return p0
.end method
