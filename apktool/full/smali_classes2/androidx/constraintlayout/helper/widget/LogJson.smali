.class public Landroidx/constraintlayout/helper/widget/LogJson;
.super Landroidx/constraintlayout/widget/ConstraintHelper;
.source "LogJson.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/constraintlayout/helper/widget/LogJson$JsonWriter;
    }
.end annotation


# static fields
.field public static final LOG_API:I = 0x4

.field public static final LOG_DELAYED:I = 0x2

.field public static final LOG_LAYOUT:I = 0x3

.field public static final LOG_PERIODIC:I = 0x1

.field private static final TAG:Ljava/lang/String; = "JSON5"


# instance fields
.field private mDelay:I

.field private mLogConsole:Z

.field private mLogToFile:Ljava/lang/String;

.field private mMode:I

.field private mPeriodic:Z


# direct methods
.method public static synthetic $r8$lambda$TrDMQ9reyW_61Fo0RCam71GwuYw(Landroidx/constraintlayout/helper/widget/LogJson;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Landroidx/constraintlayout/helper/widget/LogJson;->periodic()V

    return-void
.end method

.method public static synthetic $r8$lambda$zdm4ZGyCN7ReSTKwTzMWVPBjVr8(Landroidx/constraintlayout/helper/widget/LogJson;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 0
    invoke-direct/range {p0 .. p9}, Landroidx/constraintlayout/helper/widget/LogJson;->lambda$onAttachedToWindow$0(Landroid/view/View;IIIIIIII)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 111
    invoke-direct {p0, p1}, Landroidx/constraintlayout/widget/ConstraintHelper;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x3e8

    .line 99
    iput p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mDelay:I

    const/4 p1, 0x2

    .line 100
    iput p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mMode:I

    const/4 p1, 0x0

    .line 101
    iput-object p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mLogToFile:Ljava/lang/String;

    const/4 p1, 0x1

    .line 102
    iput-boolean p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mLogConsole:Z

    const/4 p1, 0x0

    .line 108
    iput-boolean p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mPeriodic:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 116
    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/widget/ConstraintHelper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p1, 0x3e8

    .line 99
    iput p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mDelay:I

    const/4 p1, 0x2

    .line 100
    iput p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mMode:I

    const/4 p1, 0x0

    .line 101
    iput-object p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mLogToFile:Ljava/lang/String;

    const/4 p1, 0x1

    .line 102
    iput-boolean p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mLogConsole:Z

    const/4 p1, 0x0

    .line 108
    iput-boolean p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mPeriodic:Z

    .line 117
    invoke-direct {p0, p2}, Landroidx/constraintlayout/helper/widget/LogJson;->initLogJson(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 123
    invoke-direct {p0, p1, p2, p3}, Landroidx/constraintlayout/widget/ConstraintHelper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p1, 0x3e8

    .line 99
    iput p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mDelay:I

    const/4 p1, 0x2

    .line 100
    iput p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mMode:I

    const/4 p1, 0x0

    .line 101
    iput-object p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mLogToFile:Ljava/lang/String;

    const/4 p1, 0x1

    .line 102
    iput-boolean p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mLogConsole:Z

    const/4 p1, 0x0

    .line 108
    iput-boolean p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mPeriodic:Z

    .line 124
    invoke-direct {p0, p2}, Landroidx/constraintlayout/helper/widget/LogJson;->initLogJson(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private static asString(Landroidx/constraintlayout/widget/ConstraintLayout;)Ljava/lang/String;
    .locals 1

    .line 276
    new-instance v0, Landroidx/constraintlayout/helper/widget/LogJson$JsonWriter;

    invoke-direct {v0}, Landroidx/constraintlayout/helper/widget/LogJson$JsonWriter;-><init>()V

    .line 277
    invoke-virtual {v0, p0}, Landroidx/constraintlayout/helper/widget/LogJson$JsonWriter;->constraintLayoutToJson(Landroidx/constraintlayout/widget/ConstraintLayout;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private initLogJson(Landroid/util/AttributeSet;)V
    .locals 6

    if-eqz p1, :cond_6

    .line 130
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Landroidx/constraintlayout/widget/R$styleable;->LogJson:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 132
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_5

    .line 134
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v3

    .line 135
    sget v4, Landroidx/constraintlayout/widget/R$styleable;->LogJson_logJsonDelay:I

    if-ne v3, v4, :cond_0

    .line 136
    iget v4, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mDelay:I

    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mDelay:I

    goto :goto_2

    .line 137
    :cond_0
    sget v4, Landroidx/constraintlayout/widget/R$styleable;->LogJson_logJsonMode:I

    if-ne v3, v4, :cond_1

    .line 138
    iget v4, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mMode:I

    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    iput v3, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mMode:I

    goto :goto_2

    .line 139
    :cond_1
    sget v4, Landroidx/constraintlayout/widget/R$styleable;->LogJson_logJsonTo:I

    if-ne v3, v4, :cond_4

    .line 140
    invoke-virtual {p1, v3}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v4

    .line 141
    iget v4, v4, Landroid/util/TypedValue;->type:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_2

    .line 142
    invoke-virtual {p1, v3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mLogToFile:Ljava/lang/String;

    goto :goto_2

    .line 144
    :cond_2
    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3

    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    move v3, v1

    .line 145
    :goto_1
    iput-boolean v3, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mLogConsole:Z

    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 149
    :cond_5
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_6
    const/16 p1, 0x8

    .line 151
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private synthetic lambda$onAttachedToWindow$0(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 167
    invoke-direct {p0}, Landroidx/constraintlayout/helper/widget/LogJson;->logOnLayout()V

    return-void
.end method

.method private logBigString(Ljava/lang/String;)V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "LogConditional"
        }
    .end annotation

    .line 257
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p0, :cond_1

    const-string v1, "\n"

    .line 259
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, -0x1

    const-string v3, "JSON5"

    if-ne v1, v2, :cond_0

    .line 261
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 264
    :cond_0
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v0, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private logOnLayout()V
    .locals 2

    .line 172
    iget v0, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 173
    invoke-virtual {p0}, Landroidx/constraintlayout/helper/widget/LogJson;->writeLog()V

    :cond_0
    return-void
.end method

.method private periodic()V
    .locals 3

    .line 205
    iget-boolean v0, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mPeriodic:Z

    if-eqz v0, :cond_0

    .line 206
    invoke-virtual {p0}, Landroidx/constraintlayout/helper/widget/LogJson;->writeLog()V

    .line 207
    new-instance v0, Landroidx/constraintlayout/helper/widget/LogJson$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroidx/constraintlayout/helper/widget/LogJson$$ExternalSyntheticLambda0;-><init>(Landroidx/constraintlayout/helper/widget/LogJson;)V

    iget v1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mDelay:I

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private static toFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ".json5"

    .line 239
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 240
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 243
    :cond_0
    :try_start_0
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 244
    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 245
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 246
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 247
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 248
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 249
    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 251
    invoke-virtual {p0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 3

    .line 156
    invoke-super {p0}, Landroidx/constraintlayout/widget/ConstraintHelper;->onAttachedToWindow()V

    .line 157
    iget v0, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mMode:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 166
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 167
    new-instance v1, Landroidx/constraintlayout/helper/widget/LogJson$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Landroidx/constraintlayout/helper/widget/LogJson$$ExternalSyntheticLambda2;-><init>(Landroidx/constraintlayout/helper/widget/LogJson;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    goto :goto_0

    .line 163
    :cond_1
    new-instance v0, Landroidx/constraintlayout/helper/widget/LogJson$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Landroidx/constraintlayout/helper/widget/LogJson$$ExternalSyntheticLambda1;-><init>(Landroidx/constraintlayout/helper/widget/LogJson;)V

    iget v1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mDelay:I

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 159
    :cond_2
    iput-boolean v1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mPeriodic:Z

    .line 160
    new-instance v0, Landroidx/constraintlayout/helper/widget/LogJson$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroidx/constraintlayout/helper/widget/LogJson$$ExternalSyntheticLambda0;-><init>(Landroidx/constraintlayout/helper/widget/LogJson;)V

    iget v1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mDelay:I

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void
.end method

.method public periodicStart()V
    .locals 3

    .line 190
    iget-boolean v0, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mPeriodic:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 193
    iput-boolean v0, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mPeriodic:Z

    .line 194
    new-instance v0, Landroidx/constraintlayout/helper/widget/LogJson$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroidx/constraintlayout/helper/widget/LogJson$$ExternalSyntheticLambda0;-><init>(Landroidx/constraintlayout/helper/widget/LogJson;)V

    iget v1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mDelay:I

    int-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public periodicStop()V
    .locals 1

    const/4 v0, 0x0

    .line 201
    iput-boolean v0, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mPeriodic:Z

    return-void
.end method

.method public setDelay(I)V
    .locals 0

    .line 183
    iput p1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mDelay:I

    return-void
.end method

.method public writeLog()V
    .locals 2

    .line 215
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-static {v0}, Landroidx/constraintlayout/helper/widget/LogJson;->asString(Landroidx/constraintlayout/widget/ConstraintLayout;)Ljava/lang/String;

    move-result-object v0

    .line 216
    iget-object v1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mLogToFile:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 217
    iget-boolean v1, p0, Landroidx/constraintlayout/helper/widget/LogJson;->mLogConsole:Z

    if-eqz v1, :cond_0

    .line 218
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 220
    :cond_0
    invoke-direct {p0, v0}, Landroidx/constraintlayout/helper/widget/LogJson;->logBigString(Ljava/lang/String;)V

    goto :goto_0

    .line 223
    :cond_1
    invoke-static {v0, v1}, Landroidx/constraintlayout/helper/widget/LogJson;->toFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 224
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\" written!"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "JSON"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
