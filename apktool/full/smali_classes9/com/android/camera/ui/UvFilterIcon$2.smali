.class Lcom/android/camera/ui/UvFilterIcon$2;
.super Ljava/lang/Object;
.source "UvFilterIcon.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/camera/ui/UvFilterIcon;->onSettingsChanged(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/camera/ui/UvFilterIcon;


# direct methods
.method constructor <init>(Lcom/android/camera/ui/UvFilterIcon;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/android/camera/ui/UvFilterIcon$2;->this$0:Lcom/android/camera/ui/UvFilterIcon;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 102
    iget-object p0, p0, Lcom/android/camera/ui/UvFilterIcon$2;->this$0:Lcom/android/camera/ui/UvFilterIcon;

    const v0, 0x7f0801ed

    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    return-void
.end method
