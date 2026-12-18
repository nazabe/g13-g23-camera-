.class Lcom/morphoinc/app/panoramagp31/SaveThread$1;
.super Ljava/lang/Object;
.source "SaveThread.java"

# interfaces
.implements Lcom/morphoinc/app/panoramagp31/SaveThread$ISaveThreadEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/morphoinc/app/panoramagp31/SaveThread;-><init>(Lcom/morphoinc/app/panoramagp31/SaveThread$ISaveThreadEventListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/morphoinc/app/panoramagp31/SaveThread;


# direct methods
.method constructor <init>(Lcom/morphoinc/app/panoramagp31/SaveThread;)V
    .locals 0

    .line 13
    iput-object p1, p0, Lcom/morphoinc/app/panoramagp31/SaveThread$1;->this$0:Lcom/morphoinc/app/panoramagp31/SaveThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSaveFinish(Z)V
    .locals 0

    .line 0
    return-void
.end method

.method public requestSaveProcess()Z
    .locals 0

    .line 0
    const/4 p0, 0x1

    return p0
.end method
