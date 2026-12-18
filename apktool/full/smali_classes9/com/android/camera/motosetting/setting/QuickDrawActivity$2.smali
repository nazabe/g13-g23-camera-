.class Lcom/android/camera/motosetting/setting/QuickDrawActivity$2;
.super Ljava/lang/Object;
.source "QuickDrawActivity.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/motosetting/setting/QuickDrawActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;


# direct methods
.method constructor <init>(Lcom/android/camera/motosetting/setting/QuickDrawActivity;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$2;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 0

    .line 120
    iget-object p0, p0, Lcom/android/camera/motosetting/setting/QuickDrawActivity$2;->this$0:Lcom/android/camera/motosetting/setting/QuickDrawActivity;

    const/16 p1, 0x3e9

    .line 121
    invoke-static {p0, p2}, Lcom/android/camera/motosetting/setting/QuickDrawActivity;->access$300(Lcom/android/camera/motosetting/setting/QuickDrawActivity;I)Ljava/lang/String;

    move-result-object p2

    .line 120
    invoke-static {p0, p1, p2}, Lcom/android/camera/motosetting/utils/SettingUtils;->setSettingValueByItemID(Landroid/content/Context;ILjava/lang/String;)V

    return-void
.end method
