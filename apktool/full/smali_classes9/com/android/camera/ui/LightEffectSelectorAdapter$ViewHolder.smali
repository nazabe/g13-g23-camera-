.class Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "LightEffectSelectorAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/LightEffectSelectorAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ViewHolder"
.end annotation


# instance fields
.field itemLayout:Lcom/android/camera/ui/LightEffectItemLayout;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 29
    check-cast p1, Lcom/android/camera/ui/LightEffectItemLayout;

    iput-object p1, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;->itemLayout:Lcom/android/camera/ui/LightEffectItemLayout;

    return-void
.end method
