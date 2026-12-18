.class Lcom/android/camera/motosetting/setting/TabViewPagerActivity$1;
.super Ljava/lang/Object;
.source "TabViewPagerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/setting/TabViewPagerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/setting/TabViewPagerActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/setting/TabViewPagerActivity;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/android/camera/motosetting/setting/TabViewPagerActivity$1;->this$0:Lcom/android/camera/motosetting/setting/TabViewPagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/TabViewPagerActivity$1;->this$0:Lcom/android/camera/motosetting/setting/TabViewPagerActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method
