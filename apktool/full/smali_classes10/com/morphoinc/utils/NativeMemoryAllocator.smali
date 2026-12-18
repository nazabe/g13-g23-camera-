.class public Lcom/morphoinc/utils/NativeMemoryAllocator;
.super Ljava/lang/Object;
.source "NativeMemoryAllocator.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "MorphoNativeMemoryAllocator"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "MorphoNativeMemoryAllocator"

    :try_start_0
    const-string v1, "morpho_memory_allocator"

    .line 13
    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v1, "load libmorpho_memory_allocator.so"

    .line 14
    invoke-static {v0, v1}, Lcom/morphoinc/app/LogFilter;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 17
    invoke-virtual {v1}, Ljava/lang/UnsatisfiedLinkError;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/morphoinc/app/LogFilter;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "can\'t loadLibrary"

    .line 18
    invoke-static {v0, v1}, Lcom/morphoinc/app/LogFilter;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final native allocateBuffer(I)Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "size"
        }
    .end annotation
.end method

.method public static final native freeBuffer(Ljava/nio/ByteBuffer;)I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "byteBuffer"
        }
    .end annotation
.end method
