.class Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;
.super Ljava/lang/Object;
.source "SettingEntityAdapter.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->showAnimation(ZLcom/android/camera/motosetting/adapter/HeaderHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

.field final synthetic val$holder:Lcom/android/camera/motosetting/adapter/HeaderHolder;

.field final synthetic val$isOpen:Z


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;ZLcom/android/camera/motosetting/adapter/HeaderHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 73
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    iput-boolean p2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;->val$isOpen:Z

    iput-object p3, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;->val$holder:Lcom/android/camera/motosetting/adapter/HeaderHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 84
    iget-boolean p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;->val$isOpen:Z

    if-nez p1, :cond_0

    .line 85
    iget-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;->val$holder:Lcom/android/camera/motosetting/adapter/HeaderHolder;

    iget-object p1, p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleIconView:Landroid/widget/ImageView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 86
    iget-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;->val$holder:Lcom/android/camera/motosetting/adapter/HeaderHolder;

    iget-object p1, p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleDescView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 88
    :cond_0
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    .line 0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 76
    iget-boolean p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;->val$isOpen:Z

    if-eqz p1, :cond_0

    .line 77
    iget-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;->val$holder:Lcom/android/camera/motosetting/adapter/HeaderHolder;

    iget-object p1, p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleIconView:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 78
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$2;->val$holder:Lcom/android/camera/motosetting/adapter/HeaderHolder;

    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/HeaderHolder;->titleDescView:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method
