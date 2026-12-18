.class Lcom/android/camera/ui/LightEffectSelectorAdapter$1;
.super Ljava/lang/Object;
.source "LightEffectSelectorAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/LightEffectSelectorAdapter;->onBindViewHolder(Lcom/android/camera/ui/LightEffectSelectorAdapter$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/LightEffectSelectorAdapter;

.field final synthetic val$i:I


# direct methods
.method constructor <init>(Lcom/android/camera/ui/LightEffectSelectorAdapter;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 64
    iput-object p1, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter$1;->this$0:Lcom/android/camera/ui/LightEffectSelectorAdapter;

    iput p2, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter$1;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 67
    iget-object p1, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter$1;->this$0:Lcom/android/camera/ui/LightEffectSelectorAdapter;

    iget p0, p0, Lcom/android/camera/ui/LightEffectSelectorAdapter$1;->val$i:I

    iput p0, p1, Lcom/android/camera/ui/LightEffectSelectorAdapter;->myposition:I

    .line 68
    iget-object p1, p1, Lcom/android/camera/ui/LightEffectSelectorAdapter;->mListener:Lcom/android/camera/ui/OnSelectorItemClickListener;

    if-eqz p1, :cond_0

    const-string v0, "pref_camera2_relight_type"

    .line 69
    invoke-interface {p1, v0, p0}, Lcom/android/camera/ui/OnSelectorItemClickListener;->onSelectorItemClicked(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method
