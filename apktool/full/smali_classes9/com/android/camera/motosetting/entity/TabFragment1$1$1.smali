.class Lcom/android/camera/motosetting/entity/TabFragment1$1$1;
.super Ljava/lang/Object;
.source "TabFragment1.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/entity/TabFragment1$1;->onItemLongClick(Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/camera/motosetting/entity/TabFragment1$1;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/entity/TabFragment1$1;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lcom/android/camera/motosetting/entity/TabFragment1$1$1;->this$1:Lcom/android/camera/motosetting/entity/TabFragment1$1;

    iput p2, p0, Lcom/android/camera/motosetting/entity/TabFragment1$1$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 89
    iget-object p1, p0, Lcom/android/camera/motosetting/entity/TabFragment1$1$1;->this$1:Lcom/android/camera/motosetting/entity/TabFragment1$1;

    iget-object p1, p1, Lcom/android/camera/motosetting/entity/TabFragment1$1;->this$0:Lcom/android/camera/motosetting/entity/TabFragment1;

    invoke-static {p1}, Lcom/android/camera/motosetting/entity/TabFragment1;->access$000(Lcom/android/camera/motosetting/entity/TabFragment1;)Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;

    move-result-object p1

    iget p0, p0, Lcom/android/camera/motosetting/entity/TabFragment1$1$1;->val$position:I

    invoke-virtual {p1, p0}, Lcom/android/camera/motosetting/adapter/MyRecycleViewAdapter;->removeData(I)V

    return-void
.end method
