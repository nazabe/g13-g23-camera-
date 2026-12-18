.class Lcom/android/camera/ui/ControlPanel$10;
.super Ljava/lang/Object;
.source "ControlPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/ControlPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/ControlPanel;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/ControlPanel;)V
    .locals 0

    .line 592
    iput-object p1, p0, Lcom/android/camera/ui/ControlPanel$10;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 597
    :try_start_0
    iget-object v0, p0, Lcom/android/camera/ui/ControlPanel$10;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v0}, Lcom/android/camera/ui/ControlPanel;->access$2000(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/LinearLayout;

    move-result-object v0

    const v1, 0x7f0901c6

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 598
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result p1

    .line 599
    iget-object v1, p0, Lcom/android/camera/ui/ControlPanel$10;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {v1}, Lcom/android/camera/ui/ControlPanel;->access$1100(Lcom/android/camera/ui/ControlPanel;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x4

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/SlideBean;

    .line 600
    invoke-virtual {v1}, Lcom/android/camera/ui/SlideBean;->getCurrentIndex()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, p1, :cond_0

    return-void

    .line 601
    :cond_0
    iget-object p0, p0, Lcom/android/camera/ui/ControlPanel$10;->this$0:Lcom/android/camera/ui/ControlPanel;

    invoke-static {p0}, Lcom/android/camera/ui/ControlPanel;->access$2100(Lcom/android/camera/ui/ControlPanel;)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {p0, v0, v1, v2, p1}, Lcom/android/camera/ui/ControlPanel;->access$1300(Lcom/android/camera/ui/ControlPanel;Landroid/widget/LinearLayout;Lcom/android/camera/ui/SlideBean;Landroid/widget/TextView;I)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 603
    invoke-virtual {p0}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    :goto_0
    return-void
.end method
