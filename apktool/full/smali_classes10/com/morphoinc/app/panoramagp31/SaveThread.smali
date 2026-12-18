.class public Lcom/morphoinc/app/panoramagp31/SaveThread;
.super Ljava/lang/Thread;
.source "SaveThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/morphoinc/app/panoramagp31/SaveThread$ISaveThreadEventListener;
    }
.end annotation


# instance fields
.field private final mListener:Lcom/morphoinc/app/panoramagp31/SaveThread$ISaveThreadEventListener;


# direct methods
.method public constructor <init>(Lcom/morphoinc/app/panoramagp31/SaveThread$ISaveThreadEventListener;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    if-nez p1, :cond_0

    .line 13
    new-instance p1, Lcom/morphoinc/app/panoramagp31/SaveThread$1;

    invoke-direct {p1, p0}, Lcom/morphoinc/app/panoramagp31/SaveThread$1;-><init>(Lcom/morphoinc/app/panoramagp31/SaveThread;)V

    .line 27
    :cond_0
    iput-object p1, p0, Lcom/morphoinc/app/panoramagp31/SaveThread;->mListener:Lcom/morphoinc/app/panoramagp31/SaveThread$ISaveThreadEventListener;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/morphoinc/app/panoramagp31/SaveThread;->mListener:Lcom/morphoinc/app/panoramagp31/SaveThread$ISaveThreadEventListener;

    invoke-interface {v0}, Lcom/morphoinc/app/panoramagp31/SaveThread$ISaveThreadEventListener;->requestSaveProcess()Z

    move-result v0

    .line 33
    iget-object p0, p0, Lcom/morphoinc/app/panoramagp31/SaveThread;->mListener:Lcom/morphoinc/app/panoramagp31/SaveThread$ISaveThreadEventListener;

    invoke-interface {p0, v0}, Lcom/morphoinc/app/panoramagp31/SaveThread$ISaveThreadEventListener;->onSaveFinish(Z)V

    return-void
.end method
