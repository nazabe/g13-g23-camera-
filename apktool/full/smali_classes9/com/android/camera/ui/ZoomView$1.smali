.class Lcom/android/camera/ui/ZoomView$1;
.super Ljava/lang/Object;
.source "ZoomView.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/ZoomView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ZoomView;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ZoomView;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/android/camera/ui/ZoomView$1;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 158
    iget-object p1, p0, Lcom/android/camera/ui/ZoomView$1;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {p1}, Lcom/android/camera/ui/ZoomView;->access$400(Lcom/android/camera/ui/ZoomView;)I

    move-result p1

    if-ne p1, p5, :cond_0

    iget-object p1, p0, Lcom/android/camera/ui/ZoomView$1;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {p1}, Lcom/android/camera/ui/ZoomView;->access$300(Lcom/android/camera/ui/ZoomView;)I

    move-result p1

    if-eq p1, p4, :cond_1

    .line 159
    :cond_0
    iget-object p1, p0, Lcom/android/camera/ui/ZoomView$1;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {p1, p4}, Lcom/android/camera/ui/ZoomView;->access$302(Lcom/android/camera/ui/ZoomView;I)I

    .line 160
    iget-object p0, p0, Lcom/android/camera/ui/ZoomView$1;->this$0:Lcom/android/camera/ui/ZoomView;

    invoke-static {p0, p5}, Lcom/android/camera/ui/ZoomView;->access$402(Lcom/android/camera/ui/ZoomView;I)I

    :cond_1
    return-void
.end method
