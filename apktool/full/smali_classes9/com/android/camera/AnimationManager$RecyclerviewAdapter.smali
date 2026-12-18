.class Lcom/android/camera/AnimationManager$RecyclerviewAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "AnimationManager.java"

# interfaces
.implements Lcom/android/camera/ItemTouchStatus;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/AnimationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RecyclerviewAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;",
        ">;",
        "Lcom/android/camera/ItemTouchStatus;"
    }
.end annotation


# static fields
.field private static final FOOTER_TYPE:I = -0x2

.field private static final HEADER_TYPE:I = -0x1


# instance fields
.field private context:Landroid/content/Context;

.field private id:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private name:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/camera/AnimationManager;


# direct methods
.method public constructor <init>(Lcom/android/camera/AnimationManager;Landroid/content/Context;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1974
    iput-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 1975
    iput-object p2, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->context:Landroid/content/Context;

    .line 1976
    iput-object p3, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->name:Ljava/util/List;

    .line 1977
    iput-object p4, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->id:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public canDelete(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 2148
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getTabDeleteTextView()Landroid/widget/TextView;

    move-result-object p0

    const p1, 0x7f120924

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 2150
    :cond_0
    iget-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->getTabDeleteTextView()Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x7f120923

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 2151
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getTabDeleteTextView()Landroid/widget/TextView;

    move-result-object p0

    const p1, 0x3ecccccd    # 0.4f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setAlpha(F)V

    :goto_0
    return-void
.end method

.method public deleteState(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 2139
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getTabDeleteTextView()Landroid/widget/TextView;

    move-result-object p0

    const p1, 0x3ecccccd    # 0.4f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_0

    .line 2141
    :cond_0
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getTabDeleteTextView()Landroid/widget/TextView;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setAlpha(F)V

    :goto_0
    return-void
.end method

.method public dragState(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 2158
    iget-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->hideUIControlForMoreTabDragView(Ljava/lang/Boolean;)V

    .line 2159
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getTabDeleteFrameLayout()Landroid/widget/FrameLayout;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    .line 2161
    :cond_0
    iget-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lcom/android/camera/CameraActivity;->showUIControlForMoreTabDragView(Ljava/lang/Boolean;)V

    .line 2162
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getTabDeleteFrameLayout()Landroid/widget/FrameLayout;

    move-result-object p0

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public getItemCount()I
    .locals 0

    .line 2093
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->name:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItemViewType(I)I
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, -0x1

    return p0

    .line 2101
    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->getItemCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_1

    const/4 p0, -0x2

    return p0

    .line 2104
    :cond_1
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result p0

    return p0
.end method

.method public getStrFromList(Ljava/util/List;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string p0, ""

    const/4 v0, 0x0

    .line 2223
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 2224
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ","

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0
    .param p1    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1967
    check-cast p1, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->onBindViewHolder(Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;I)V
    .locals 5
    .param p1    # Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 2001
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/camera/AnimationManager;->access$2202(Lcom/android/camera/AnimationManager;I)I

    .line 2003
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$2300(Lcom/android/camera/AnimationManager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 2004
    invoke-virtual {v2}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v3}, Lcom/android/camera/AnimationManager;->access$1200(Lcom/android/camera/AnimationManager;)I

    move-result v3

    if-ne v2, v3, :cond_0

    goto :goto_1

    .line 2005
    :cond_0
    iget-object v2, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v2}, Lcom/android/camera/AnimationManager;->access$2208(Lcom/android/camera/AnimationManager;)I

    goto :goto_0

    .line 2007
    :cond_1
    :goto_1
    invoke-static {p1}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;->access$2400(Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->name:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2008
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBindViewHolder setText : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->name:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CAM_AnimationManager"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2009
    invoke-static {p1}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;->access$2400(Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->id:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 2010
    invoke-static {p1}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;->access$2400(Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 2011
    invoke-static {p1}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;->access$2400(Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v2}, Lcom/android/camera/AnimationManager;->access$1800(Lcom/android/camera/AnimationManager;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2013
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/CameraActivity;->isSimpleModeCamera()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2014
    invoke-static {p1}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;->access$2400(Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_2

    :cond_2
    const-string v0, "es"

    .line 2015
    invoke-static {}, Lcom/android/camera/util/CameraUtil;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2016
    invoke-static {p1}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;->access$2400(Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_3
    :goto_2
    move v0, v1

    .line 2020
    :goto_3
    iget-object v2, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v2}, Lcom/android/camera/AnimationManager;->access$2300(Lcom/android/camera/AnimationManager;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v0, v2, :cond_5

    .line 2021
    iget-object v2, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v2}, Lcom/android/camera/AnimationManager;->access$2300(Lcom/android/camera/AnimationManager;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    iget-object v4, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->name:Ljava/util/List;

    invoke-interface {v4, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    move v1, v3

    goto :goto_4

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_5
    :goto_4
    if-nez v1, :cond_6

    .line 2027
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$2300(Lcom/android/camera/AnimationManager;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    check-cast v1, Landroid/widget/TextView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2028
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$2300(Lcom/android/camera/AnimationManager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v3, :cond_7

    if-eqz p2, :cond_7

    .line 2029
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 2030
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object v0

    const-class v1, Lcom/android/camera/CameraActivity;

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const v0, 0x8000

    .line 2031
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    goto :goto_5

    .line 2036
    :cond_6
    iget-object p2, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p2}, Lcom/android/camera/AnimationManager;->access$2300(Lcom/android/camera/AnimationManager;)Ljava/util/List;

    move-result-object p2

    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    check-cast v1, Landroid/widget/TextView;

    invoke-interface {p2, v0, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 2038
    :cond_7
    :goto_5
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    new-instance p2, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;

    invoke-direct {p2, p0}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$1;-><init>(Lcom/android/camera/AnimationManager$RecyclerviewAdapter;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1967
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;
    .locals 3
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 1988
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0072

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 1989
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    .line 1991
    iget-object v1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {v1}, Lcom/android/camera/AnimationManager;->access$2000(Lcom/android/camera/AnimationManager;)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_0
    const/4 v1, -0x2

    if-ne p2, v1, :cond_1

    .line 1994
    iget-object p2, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p2}, Lcom/android/camera/AnimationManager;->access$2100(Lcom/android/camera/AnimationManager;)I

    move-result p2

    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1996
    :cond_1
    new-instance p2, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter$ViewHolder;-><init>(Lcom/android/camera/AnimationManager$RecyclerviewAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public onItemMove(II)Z
    .locals 1

    .line 2109
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->name:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gt p1, v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->name:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gt p2, v0, :cond_0

    .line 2110
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->id:Ljava/util/List;

    invoke-static {v0, p1, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    .line 2111
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->name:Ljava/util/List;

    invoke-static {v0, p1, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    .line 2112
    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemMoved(II)V

    .line 2113
    invoke-virtual {p0}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->saveTabModeSorted()V

    .line 2114
    iget-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isLoadDragTabView()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2115
    iget-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->refreshDatas()V

    .line 2116
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->scrollToMoreTab()V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public onItemRemove(I)Z
    .locals 2

    .line 2124
    iget-object v0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->id:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2125
    iget-object v1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->name:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 2126
    iget-object v1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->id:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 2127
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemRemoved(I)V

    .line 2128
    invoke-virtual {p0, v0}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->removeAndSaveSorted(I)V

    .line 2129
    iget-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->isLoadDragTabView()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2130
    iget-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p1}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->refreshDatas()V

    .line 2131
    iget-object p0, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->this$0:Lcom/android/camera/AnimationManager;

    invoke-static {p0}, Lcom/android/camera/AnimationManager;->access$400(Lcom/android/camera/AnimationManager;)Lcom/android/camera/CameraActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CameraActivity;->getCatureUI()Lcom/android/camera/CaptureUI;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/CaptureUI;->getMoreTabDragView()Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/camera/ui/dragrecycleview/DragTabRecycleView;->scrollToMoreTab()V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public removeAndSaveSorted(I)V
    .locals 4

    .line 2181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2182
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getSortedStr()Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    const-string v2, "/"

    .line 2183
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 2184
    aget-object v1, v0, v1

    const/4 v3, 0x1

    .line 2185
    aget-object v0, v0, v3

    const-string v3, ","

    .line 2191
    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 2192
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 2198
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2199
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2202
    invoke-interface {v3, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2203
    invoke-interface {v3, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 2205
    :cond_0
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2214
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->getStrFromList(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->getStrFromList(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2218
    invoke-static {p0}, Lcom/android/camera/ui/tabedit/ModeCreate;->saveSortedStr(Ljava/lang/String;)V

    return-void
.end method

.method public saveTabModeSorted()V
    .locals 5

    .line 2167
    invoke-static {}, Lcom/android/camera/ui/tabedit/ModeCreate;->getSortedStr()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const/4 v2, 0x0

    .line 2169
    :goto_0
    iget-object v3, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->id:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2170
    iget-object v3, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->id:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    const/16 v4, 0x33

    if-eq v3, v4, :cond_0

    .line 2172
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->id:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2175
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2177
    invoke-static {p0}, Lcom/android/camera/ui/tabedit/ModeCreate;->saveSortedStr(Ljava/lang/String;)V

    return-void
.end method

.method public setIds(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1983
    iput-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->id:Ljava/util/List;

    return-void
.end method

.method public setNames(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1980
    iput-object p1, p0, Lcom/android/camera/AnimationManager$RecyclerviewAdapter;->name:Ljava/util/List;

    return-void
.end method
