.class Lcom/android/camera/motosetting/AniDialog/AniDialog$2;
.super Ljava/lang/Object;
.source "AniDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/motosetting/AniDialog/AniDialog;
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

    .line 176
    iput-object p1, p0, Lcom/android/camera/motosetting/AniDialog/AniDialog$2;->this$0:Lcom/android/camera/motosetting/AniDialog/AniDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p0, 0x4

    if-ne p2, p0, :cond_0

    .line 179
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "CAM_AniDialog"

    const-string p1, "panwei backpress on acton down"

    .line 180
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
