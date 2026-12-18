.class Lcom/android/camera/ui/BeautySelectorAdapter$1;
.super Ljava/lang/Object;
.source "BeautySelectorAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/BeautySelectorAdapter;->onBindViewHolder(Lcom/android/camera/ui/BeautySelectorAdapter$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/BeautySelectorAdapter;

.field final synthetic val$i:I


# direct methods
.method constructor <init>(Lcom/android/camera/ui/BeautySelectorAdapter;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lcom/android/camera/ui/BeautySelectorAdapter$1;->this$0:Lcom/android/camera/ui/BeautySelectorAdapter;

    iput p2, p0, Lcom/android/camera/ui/BeautySelectorAdapter$1;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/android/camera/ui/BeautySelectorAdapter$1;->this$0:Lcom/android/camera/ui/BeautySelectorAdapter;

    invoke-virtual {v0}, Lcom/android/camera/ui/BeautySelectorAdapter;->isChangeBeauty()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/android/camera/ui/BeautySelectorAdapter$1;->val$i:I

    if-eqz v0, :cond_0

    return-void

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/BeautySelectorAdapter$1;->this$0:Lcom/android/camera/ui/BeautySelectorAdapter;

    iget-object v0, v0, Lcom/android/camera/ui/BeautySelectorAdapter;->mListener:Lcom/android/camera/ui/OnSelectorItemClickListener;

    if-eqz v0, :cond_1

    .line 81
    check-cast p1, Lcom/android/camera/ui/BeautyItemLayout;

    iget-object p1, p1, Lcom/android/camera/ui/BeautyItemLayout;->key:Ljava/lang/String;

    .line 82
    iget p0, p0, Lcom/android/camera/ui/BeautySelectorAdapter$1;->val$i:I

    invoke-interface {v0, p1, p0}, Lcom/android/camera/ui/OnSelectorItemClickListener;->onSelectorItemClicked(Ljava/lang/String;I)V

    :cond_1
    return-void
.end method
