.class public Lcom/android/camera/CaptureModule$DetachClickListener;
.super Ljava/lang/Object;
.source "CaptureModule.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/CaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DetachClickListener"
.end annotation


# instance fields
.field private mDelegate:Landroid/content/DialogInterface$OnClickListener;

.field final synthetic this$0:Lcom/android/camera/CaptureModule;


# direct methods
.method public constructor <init>(Lcom/android/camera/CaptureModule;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 2638
    iput-object p1, p0, Lcom/android/camera/CaptureModule$DetachClickListener;->this$0:Lcom/android/camera/CaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2639
    iput-object p2, p0, Lcom/android/camera/CaptureModule$DetachClickListener;->mDelegate:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method

.method static synthetic access$6202(Lcom/android/camera/CaptureModule$DetachClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/content/DialogInterface$OnClickListener;
    .locals 0

    .line 2634
    iput-object p1, p0, Lcom/android/camera/CaptureModule$DetachClickListener;->mDelegate:Landroid/content/DialogInterface$OnClickListener;

    return-object p1
.end method


# virtual methods
.method public clearOnDetach(Landroid/app/AlertDialog;)V
    .locals 1

    .line 2650
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 2651
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 2652
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, Lcom/android/camera/CaptureModule$DetachClickListener$1;

    invoke-direct {v0, p0}, Lcom/android/camera/CaptureModule$DetachClickListener$1;-><init>(Lcom/android/camera/CaptureModule$DetachClickListener;)V

    .line 2653
    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnWindowAttachListener(Landroid/view/ViewTreeObserver$OnWindowAttachListener;)V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2644
    iget-object p0, p0, Lcom/android/camera/CaptureModule$DetachClickListener;->mDelegate:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p0, :cond_0

    .line 2645
    invoke-interface {p0, p1, p2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method
