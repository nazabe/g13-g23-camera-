.class Lcom/android/camera/ui/SettingAdapter$SettingListener;
.super Ljava/lang/Object;
.source "SettingAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/camera/ui/SettingAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SettingListener"
.end annotation


# instance fields
.field position:I

.field final synthetic this$0:Lcom/android/camera/ui/SettingAdapter;


# direct methods
.method public constructor <init>(Lcom/android/camera/ui/SettingAdapter;I)V
    .locals 0

    .line 235
    iput-object p1, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 236
    iput p2, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->position:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 240
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 241
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, ""

    if-ne v0, v1, :cond_0

    return-void

    .line 244
    :cond_0
    iget-object v0, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/camera/ui/SettingAdapter;->access$102(Lcom/android/camera/ui/SettingAdapter;Z)Z

    .line 245
    iget v0, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->position:I

    .line 246
    iget-object v2, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    invoke-static {v2, p1}, Lcom/android/camera/ui/SettingAdapter;->access$200(Lcom/android/camera/ui/SettingAdapter;Landroid/view/View;)I

    move-result p1

    .line 247
    iget-object v2, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    invoke-static {v2}, Lcom/android/camera/ui/SettingAdapter;->access$300(Lcom/android/camera/ui/SettingAdapter;)Ljava/util/List;

    move-result-object v2

    iget v3, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->position:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/Settings;

    invoke-virtual {v2}, Lcom/android/camera/ui/Settings;->getValidTextViewNum()I

    move-result v2

    const/4 v3, 0x3

    if-ne p1, v3, :cond_1

    add-int/lit8 p1, v2, -0x1

    .line 251
    :cond_1
    iget-object v3, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    invoke-static {v3}, Lcom/android/camera/ui/SettingAdapter;->access$300(Lcom/android/camera/ui/SettingAdapter;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/camera/ui/Settings;

    invoke-virtual {v3}, Lcom/android/camera/ui/Settings;->getMutual()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    .line 252
    iget-object v1, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    iget-object v1, v1, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v1, v1, p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 253
    iget-object v1, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    iget-object v1, v1, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v1, v1, p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 256
    :cond_2
    iget-object v1, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    iget-object v1, v1, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v1, v1, p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    move v3, v4

    :goto_0
    add-int/lit8 v5, v2, -0x1

    if-ge v3, v5, :cond_5

    .line 261
    iget-object v5, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    iget-object v5, v5, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v5, v5, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-ne v3, p1, :cond_4

    .line 263
    iget-object v5, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    iget-object v5, v5, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object v5, v5, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 267
    :cond_5
    :goto_1
    iget-object v1, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    invoke-static {v1}, Lcom/android/camera/ui/SettingAdapter;->access$300(Lcom/android/camera/ui/SettingAdapter;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/ui/Settings;

    invoke-virtual {v1}, Lcom/android/camera/ui/Settings;->getMutual()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 268
    iget-object v1, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    invoke-static {v1}, Lcom/android/camera/ui/SettingAdapter;->access$300(Lcom/android/camera/ui/SettingAdapter;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ui/Settings;

    invoke-virtual {v2}, Lcom/android/camera/ui/Settings;->getCurrentPreference()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/ListPreference;

    invoke-static {v1, v2}, Lcom/android/camera/ui/SettingAdapter;->access$402(Lcom/android/camera/ui/SettingAdapter;Lcom/android/camera/ListPreference;)Lcom/android/camera/ListPreference;

    .line 269
    iget-object v1, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    invoke-static {v1}, Lcom/android/camera/ui/SettingAdapter;->access$500(Lcom/android/camera/ui/SettingAdapter;)Lcom/android/camera/ui/SettingAdapter$Listener;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    invoke-static {v2}, Lcom/android/camera/ui/SettingAdapter;->access$400(Lcom/android/camera/ui/SettingAdapter;)Lcom/android/camera/ListPreference;

    move-result-object v2

    iget-object p0, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    iget-object p0, p0, Lcom/android/camera/ui/SettingAdapter;->mapArray:[Ljava/util/Map;

    aget-object p0, p0, p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_6

    const-string p0, "on"

    goto :goto_2

    :cond_6
    const-string p0, "off"

    :goto_2
    invoke-interface {v1, v2, p0}, Lcom/android/camera/ui/SettingAdapter$Listener;->onSettingMenuSelected(Lcom/android/camera/ListPreference;Ljava/lang/String;)V

    goto :goto_3

    .line 272
    :cond_7
    iget-object v1, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    invoke-static {v1}, Lcom/android/camera/ui/SettingAdapter;->access$300(Lcom/android/camera/ui/SettingAdapter;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ui/Settings;

    invoke-virtual {v0}, Lcom/android/camera/ui/Settings;->getCurrentPreference()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/ListPreference;

    invoke-static {v1, v0}, Lcom/android/camera/ui/SettingAdapter;->access$402(Lcom/android/camera/ui/SettingAdapter;Lcom/android/camera/ListPreference;)Lcom/android/camera/ListPreference;

    .line 273
    iget-object v0, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    invoke-static {v0}, Lcom/android/camera/ui/SettingAdapter;->access$500(Lcom/android/camera/ui/SettingAdapter;)Lcom/android/camera/ui/SettingAdapter$Listener;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/ui/SettingAdapter$SettingListener;->this$0:Lcom/android/camera/ui/SettingAdapter;

    invoke-static {p0}, Lcom/android/camera/ui/SettingAdapter;->access$400(Lcom/android/camera/ui/SettingAdapter;)Lcom/android/camera/ListPreference;

    move-result-object p0

    invoke-interface {v0, p0, p1}, Lcom/android/camera/ui/SettingAdapter$Listener;->onListPrefChanged(Lcom/android/camera/ListPreference;I)V

    :goto_3
    return-void
.end method
