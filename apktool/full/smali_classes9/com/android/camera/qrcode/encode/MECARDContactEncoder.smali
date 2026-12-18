.class final Lcom/android/camera/qrcode/encode/MECARDContactEncoder;
.super Lcom/android/camera/qrcode/encode/ContactEncoder;
.source "MECARDContactEncoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/qrcode/encode/MECARDContactEncoder$MECARDFieldFormatter;,
        Lcom/android/camera/qrcode/encode/MECARDContactEncoder$MECARDNameDisplayFormatter;,
        Lcom/android/camera/qrcode/encode/MECARDContactEncoder$MECARDTelDisplayFormatter;
    }
.end annotation


# static fields
.field private static final TERMINATOR:C = ';'


# direct methods
.method constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/android/camera/qrcode/encode/ContactEncoder;-><init>()V

    return-void
.end method


# virtual methods
.method public encode(Ljava/util/List;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)[Ljava/lang/String;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 40
    new-instance v8, Ljava/lang/StringBuilder;

    const/16 v0, 0x64

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "MECARD:"

    .line 41
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 45
    new-instance v10, Lcom/android/camera/qrcode/encode/MECARDContactEncoder$MECARDFieldFormatter;

    const/4 v11, 0x0

    invoke-direct {v10, v11}, Lcom/android/camera/qrcode/encode/MECARDContactEncoder$MECARDFieldFormatter;-><init>(Lcom/android/camera/qrcode/encode/MECARDContactEncoder$1;)V

    const-string v2, "N"

    const/4 v4, 0x1

    .line 47
    new-instance v5, Lcom/android/camera/qrcode/encode/MECARDContactEncoder$MECARDNameDisplayFormatter;

    invoke-direct {v5, v11}, Lcom/android/camera/qrcode/encode/MECARDContactEncoder$MECARDNameDisplayFormatter;-><init>(Lcom/android/camera/qrcode/encode/MECARDContactEncoder$1;)V

    const/16 v7, 0x3b

    move-object v0, v8

    move-object v1, v9

    move-object v3, p1

    move-object v6, v10

    invoke-static/range {v0 .. v7}, Lcom/android/camera/qrcode/encode/ContactEncoder;->appendUpToUnique(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/List;ILcom/android/camera/qrcode/encode/Formatter;Lcom/android/camera/qrcode/encode/Formatter;C)V

    const-string v2, "ORG"

    const/16 v5, 0x3b

    move-object v3, p2

    move-object v4, v10

    .line 50
    invoke-static/range {v0 .. v5}, Lcom/android/camera/qrcode/encode/ContactEncoder;->append(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Lcom/android/camera/qrcode/encode/Formatter;C)V

    const-string v2, "ADR"

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v3, p3

    .line 52
    invoke-static/range {v0 .. v7}, Lcom/android/camera/qrcode/encode/ContactEncoder;->appendUpToUnique(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/List;ILcom/android/camera/qrcode/encode/Formatter;Lcom/android/camera/qrcode/encode/Formatter;C)V

    const-string v2, "TEL"

    const v4, 0x7fffffff

    .line 54
    new-instance v5, Lcom/android/camera/qrcode/encode/MECARDContactEncoder$MECARDTelDisplayFormatter;

    invoke-direct {v5, v11}, Lcom/android/camera/qrcode/encode/MECARDContactEncoder$MECARDTelDisplayFormatter;-><init>(Lcom/android/camera/qrcode/encode/MECARDContactEncoder$1;)V

    move-object/from16 v3, p4

    invoke-static/range {v0 .. v7}, Lcom/android/camera/qrcode/encode/ContactEncoder;->appendUpToUnique(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/List;ILcom/android/camera/qrcode/encode/Formatter;Lcom/android/camera/qrcode/encode/Formatter;C)V

    const-string v2, "EMAIL"

    const/4 v5, 0x0

    move-object/from16 v3, p6

    .line 57
    invoke-static/range {v0 .. v7}, Lcom/android/camera/qrcode/encode/ContactEncoder;->appendUpToUnique(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/List;ILcom/android/camera/qrcode/encode/Formatter;Lcom/android/camera/qrcode/encode/Formatter;C)V

    const-string v2, "URL"

    move-object/from16 v3, p7

    .line 60
    invoke-static/range {v0 .. v7}, Lcom/android/camera/qrcode/encode/ContactEncoder;->appendUpToUnique(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/util/List;ILcom/android/camera/qrcode/encode/Formatter;Lcom/android/camera/qrcode/encode/Formatter;C)V

    const-string v0, "NOTE"

    const/16 v1, 0x3b

    move-object p0, v8

    move-object p1, v9

    move-object p2, v0

    move-object/from16 p3, p8

    move-object/from16 p4, v10

    move/from16 p5, v1

    .line 63
    invoke-static/range {p0 .. p5}, Lcom/android/camera/qrcode/encode/ContactEncoder;->append(Ljava/lang/StringBuilder;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Lcom/android/camera/qrcode/encode/Formatter;C)V

    const/16 v0, 0x3b

    .line 65
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 67
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
