.class public Lcom/camera/panorama/FileLogger;
.super Ljava/lang/Object;
.source "FileLogger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/camera/panorama/FileLogger$MyLogHander;
    }
.end annotation


# static fields
.field private static final LOG_FILE_DIR:Ljava/lang/String;


# instance fields
.field private gLogger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/camera/panorama/FileLogger;->LOG_FILE_DIR:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "PanoLib"

    .line 25
    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    iput-object v0, p0, Lcom/camera/panorama/FileLogger;->gLogger:Ljava/util/logging/Logger;

    .line 27
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/camera/panorama/FileLogger;->LOG_FILE_DIR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/PanoLib-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "yyyyMMdd-HHmmss"

    invoke-direct {p0, v1}, Lcom/camera/panorama/FileLogger;->TimeFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".log"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 28
    new-instance v1, Ljava/util/logging/FileHandler;

    invoke-direct {v1, v0}, Ljava/util/logging/FileHandler;-><init>(Ljava/lang/String;)V

    .line 29
    sget-object v0, Ljava/util/logging/Level;->INFO:Ljava/util/logging/Level;

    invoke-virtual {v1, v0}, Ljava/util/logging/FileHandler;->setLevel(Ljava/util/logging/Level;)V

    .line 30
    new-instance v0, Lcom/camera/panorama/FileLogger$MyLogHander;

    invoke-direct {v0, p0}, Lcom/camera/panorama/FileLogger$MyLogHander;-><init>(Lcom/camera/panorama/FileLogger;)V

    invoke-virtual {v1, v0}, Ljava/util/logging/FileHandler;->setFormatter(Ljava/util/logging/Formatter;)V

    .line 31
    iget-object p0, p0, Lcom/camera/panorama/FileLogger;->gLogger:Ljava/util/logging/Logger;

    invoke-virtual {p0, v1}, Ljava/util/logging/Logger;->addHandler(Ljava/util/logging/Handler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 34
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private TimeFormat(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 65
    new-instance p0, Ljava/util/Date;

    invoke-direct {p0}, Ljava/util/Date;-><init>()V

    .line 66
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 67
    invoke-virtual {v0, p0}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/camera/panorama/FileLogger;->gLogger:Ljava/util/logging/Logger;

    invoke-virtual {v0}, Ljava/util/logging/Logger;->getHandlers()[Ljava/util/logging/Handler;

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_0

    .line 61
    iget-object p0, p0, Lcom/camera/panorama/FileLogger;->gLogger:Ljava/util/logging/Logger;

    invoke-virtual {p0}, Ljava/util/logging/Logger;->getHandlers()[Ljava/util/logging/Handler;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Ljava/util/logging/Handler;->close()V

    :cond_0
    return-void
.end method

.method public writeLog(Ljava/lang/String;)V
    .locals 1

    .line 40
    iget-object p0, p0, Lcom/camera/panorama/FileLogger;->gLogger:Ljava/util/logging/Logger;

    if-eqz p0, :cond_0

    .line 41
    sget-object v0, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    invoke-virtual {p0, v0, p1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public writeLog(Ljava/util/logging/Level;Ljava/lang/String;)V
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/camera/panorama/FileLogger;->gLogger:Ljava/util/logging/Logger;

    if-eqz p0, :cond_0

    .line 47
    invoke-virtual {p0, p1, p2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
