.class Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$1;
.super Ljava/lang/Object;
.source "SettingEntityAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$1;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 54
    iget-object v0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$1;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-static {v0}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$000(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findContainingViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p1

    check-cast p1, Lcom/android/camera/motosetting/adapter/HeaderHolder;

    .line 55
    invoke-virtual {p1}, Lcom/android/camera/motosetting/adapter/HeaderHolder;->getSectionPosition()I

    move-result v0

    .line 56
    invoke-virtual {p1}, Lcom/android/camera/motosetting/adapter/HeaderHolder;->getTag()Z

    move-result v1

    .line 57
    iget-object v2, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$1;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-static {v2}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$100(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;)Landroid/util/SparseBooleanArray;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/camera/motosetting/adapter/HeaderHolder;->getTag()Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v0, v3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 58
    iget-object p0, p0, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter$1;->this$0:Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;

    invoke-static {p0, v1, p1}, Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;->access$200(Lcom/android/camera/motosetting/adapter/SettingEntityAdapter;ZLcom/android/camera/motosetting/adapter/HeaderHolder;)V

    return-void
.end method
