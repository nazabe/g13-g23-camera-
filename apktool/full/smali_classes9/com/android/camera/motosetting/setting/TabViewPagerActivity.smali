.class public Lcom/android/camera/motosetting/setting/TabViewPagerActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "TabViewPagerActivity.java"


# instance fields
.field private mConfirm:Landroid/widget/TextView;

.field private mHtml:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 27
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001f

    .line 28
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(I)V

    const p1, 0x7f0901b2

    .line 29
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/android/camera/motosetting/setting/TabViewPagerActivity;->mConfirm:Landroid/widget/TextView;

    .line 30
    new-instance v0, Lcom/android/camera/motosetting/setting/TabViewPagerActivity$1;

    invoke-direct {v0, p0}, Lcom/android/camera/motosetting/setting/TabViewPagerActivity$1;-><init>(Lcom/android/camera/motosetting/setting/TabViewPagerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0901b1

    .line 36
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    iput-object p1, p0, Lcom/android/camera/motosetting/setting/TabViewPagerActivity;->mHtml:Landroid/webkit/WebView;

    const-string p0, "file:///android_asset/open_source_licenses.html"

    .line 37
    invoke-virtual {p1, p0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 71
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 72
    iget-object v0, p0, Lcom/android/camera/motosetting/setting/TabViewPagerActivity;->mHtml:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    .line 73
    iput-object v0, p0, Lcom/android/camera/motosetting/setting/TabViewPagerActivity;->mHtml:Landroid/webkit/WebView;

    return-void
.end method

.method public onPause()V
    .locals 0

    .line 59
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 53
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    return-void
.end method

.method public onStart()V
    .locals 0

    .line 47
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 65
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    return-void
.end method
