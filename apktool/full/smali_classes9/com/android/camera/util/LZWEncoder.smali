.class Lcom/android/camera/util/LZWEncoder;
.super Ljava/lang/Object;
.source "GifEncoder.java"


# static fields
.field private static final EOF:I = -0x1


# instance fields
.field ClearCode:I

.field EOFCode:I

.field a_count:I

.field accum:[B

.field clear_flg:Z

.field codetab:[I

.field private curPixel:I

.field cur_accum:I

.field cur_bits:I

.field free_ent:I

.field g_init_bits:I

.field hsize:I

.field htab:[I

.field private imgH:I

.field private imgW:I

.field private initCodeSize:I

.field masks:[I

.field maxbits:I

.field maxcode:I

.field maxmaxcode:I

.field n_bits:I

.field private pixAry:[B

.field private remaining:I


# direct methods
.method constructor <init>(II[BI)V
    .locals 2

    .line 1024
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xc

    .line 972
    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->maxbits:I

    const/16 v0, 0x1000

    .line 974
    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->maxmaxcode:I

    const/16 v0, 0x138b

    new-array v1, v0, [I

    .line 975
    iput-object v1, p0, Lcom/android/camera/util/LZWEncoder;->htab:[I

    new-array v1, v0, [I

    .line 976
    iput-object v1, p0, Lcom/android/camera/util/LZWEncoder;->codetab:[I

    .line 977
    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->hsize:I

    const/4 v0, 0x0

    .line 978
    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->free_ent:I

    .line 981
    iput-boolean v0, p0, Lcom/android/camera/util/LZWEncoder;->clear_flg:Z

    .line 1012
    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->cur_accum:I

    .line 1013
    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->cur_bits:I

    const/16 v0, 0x11

    new-array v0, v0, [I

    .line 1014
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/android/camera/util/LZWEncoder;->masks:[I

    const/16 v0, 0x100

    new-array v0, v0, [B

    .line 1021
    iput-object v0, p0, Lcom/android/camera/util/LZWEncoder;->accum:[B

    .line 1025
    iput p1, p0, Lcom/android/camera/util/LZWEncoder;->imgW:I

    .line 1026
    iput p2, p0, Lcom/android/camera/util/LZWEncoder;->imgH:I

    .line 1027
    iput-object p3, p0, Lcom/android/camera/util/LZWEncoder;->pixAry:[B

    const/4 p1, 0x2

    .line 1028
    invoke-static {p1, p4}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/camera/util/LZWEncoder;->initCodeSize:I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x3
        0x7
        0xf
        0x1f
        0x3f
        0x7f
        0xff
        0x1ff
        0x3ff
        0x7ff
        0xfff
        0x1fff
        0x3fff
        0x7fff
        0xffff
    .end array-data
.end method

.method private nextPixel()I
    .locals 3

    .line 1148
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->remaining:I

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    .line 1151
    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->remaining:I

    .line 1152
    iget-object v0, p0, Lcom/android/camera/util/LZWEncoder;->pixAry:[B

    iget v1, p0, Lcom/android/camera/util/LZWEncoder;->curPixel:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/camera/util/LZWEncoder;->curPixel:I

    aget-byte p0, v0, v1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method


# virtual methods
.method final MAXCODE(I)I
    .locals 0

    .line 0
    const/4 p0, 0x1

    shl-int p1, p0, p1

    sub-int/2addr p1, p0

    return p1
.end method

.method char_out(BLjava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1034
    iget-object v0, p0, Lcom/android/camera/util/LZWEncoder;->accum:[B

    iget v1, p0, Lcom/android/camera/util/LZWEncoder;->a_count:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/camera/util/LZWEncoder;->a_count:I

    aput-byte p1, v0, v1

    const/16 p1, 0xfe

    if-lt v2, p1, :cond_0

    .line 1036
    invoke-virtual {p0, p2}, Lcom/android/camera/util/LZWEncoder;->flush_char(Ljava/io/OutputStream;)V

    :cond_0
    return-void
.end method

.method cl_block(Ljava/io/OutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1043
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->hsize:I

    invoke-virtual {p0, v0}, Lcom/android/camera/util/LZWEncoder;->cl_hash(I)V

    .line 1044
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->ClearCode:I

    add-int/lit8 v1, v0, 0x2

    iput v1, p0, Lcom/android/camera/util/LZWEncoder;->free_ent:I

    const/4 v1, 0x1

    .line 1045
    iput-boolean v1, p0, Lcom/android/camera/util/LZWEncoder;->clear_flg:Z

    .line 1047
    invoke-virtual {p0, v0, p1}, Lcom/android/camera/util/LZWEncoder;->output(ILjava/io/OutputStream;)V

    return-void
.end method

.method cl_hash(I)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 1053
    iget-object v1, p0, Lcom/android/camera/util/LZWEncoder;->htab:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method compress(ILjava/io/OutputStream;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1066
    iput p1, p0, Lcom/android/camera/util/LZWEncoder;->g_init_bits:I

    const/4 v0, 0x0

    .line 1069
    iput-boolean v0, p0, Lcom/android/camera/util/LZWEncoder;->clear_flg:Z

    .line 1070
    iput p1, p0, Lcom/android/camera/util/LZWEncoder;->n_bits:I

    .line 1071
    invoke-virtual {p0, p1}, Lcom/android/camera/util/LZWEncoder;->MAXCODE(I)I

    move-result v1

    iput v1, p0, Lcom/android/camera/util/LZWEncoder;->maxcode:I

    const/4 v1, 0x1

    sub-int/2addr p1, v1

    shl-int p1, v1, p1

    .line 1073
    iput p1, p0, Lcom/android/camera/util/LZWEncoder;->ClearCode:I

    add-int/lit8 v2, p1, 0x1

    .line 1074
    iput v2, p0, Lcom/android/camera/util/LZWEncoder;->EOFCode:I

    add-int/lit8 p1, p1, 0x2

    .line 1075
    iput p1, p0, Lcom/android/camera/util/LZWEncoder;->free_ent:I

    .line 1076
    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->a_count:I

    .line 1077
    invoke-direct {p0}, Lcom/android/camera/util/LZWEncoder;->nextPixel()I

    move-result p1

    .line 1079
    iget v2, p0, Lcom/android/camera/util/LZWEncoder;->hsize:I

    :goto_0
    const/high16 v3, 0x10000

    if-ge v2, v3, :cond_0

    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_0
    rsub-int/lit8 v0, v0, 0x8

    .line 1083
    iget v2, p0, Lcom/android/camera/util/LZWEncoder;->hsize:I

    .line 1084
    invoke-virtual {p0, v2}, Lcom/android/camera/util/LZWEncoder;->cl_hash(I)V

    .line 1086
    iget v3, p0, Lcom/android/camera/util/LZWEncoder;->ClearCode:I

    invoke-virtual {p0, v3, p2}, Lcom/android/camera/util/LZWEncoder;->output(ILjava/io/OutputStream;)V

    .line 1088
    :goto_1
    invoke-direct {p0}, Lcom/android/camera/util/LZWEncoder;->nextPixel()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_7

    .line 1089
    iget v4, p0, Lcom/android/camera/util/LZWEncoder;->maxbits:I

    shl-int v4, v3, v4

    add-int/2addr v4, p1

    shl-int v5, v3, v0

    xor-int/2addr v5, p1

    .line 1092
    iget-object v6, p0, Lcom/android/camera/util/LZWEncoder;->htab:[I

    aget v6, v6, v5

    if-ne v6, v4, :cond_1

    .line 1093
    iget-object p1, p0, Lcom/android/camera/util/LZWEncoder;->codetab:[I

    aget p1, p1, v5

    goto :goto_1

    :cond_1
    if-ltz v6, :cond_5

    sub-int v6, v2, v5

    if-nez v5, :cond_2

    move v6, v1

    :cond_2
    sub-int/2addr v5, v6

    if-gez v5, :cond_3

    add-int/2addr v5, v2

    .line 1103
    :cond_3
    iget-object v7, p0, Lcom/android/camera/util/LZWEncoder;->htab:[I

    aget v7, v7, v5

    if-ne v7, v4, :cond_4

    .line 1104
    iget-object p1, p0, Lcom/android/camera/util/LZWEncoder;->codetab:[I

    aget p1, p1, v5

    goto :goto_1

    :cond_4
    if-gez v7, :cond_2

    .line 1109
    :cond_5
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/util/LZWEncoder;->output(ILjava/io/OutputStream;)V

    .line 1111
    iget p1, p0, Lcom/android/camera/util/LZWEncoder;->free_ent:I

    iget v6, p0, Lcom/android/camera/util/LZWEncoder;->maxmaxcode:I

    if-ge p1, v6, :cond_6

    .line 1112
    iget-object v6, p0, Lcom/android/camera/util/LZWEncoder;->codetab:[I

    add-int/lit8 v7, p1, 0x1

    iput v7, p0, Lcom/android/camera/util/LZWEncoder;->free_ent:I

    aput p1, v6, v5

    .line 1113
    iget-object p1, p0, Lcom/android/camera/util/LZWEncoder;->htab:[I

    aput v4, p1, v5

    goto :goto_2

    .line 1115
    :cond_6
    invoke-virtual {p0, p2}, Lcom/android/camera/util/LZWEncoder;->cl_block(Ljava/io/OutputStream;)V

    :goto_2
    move p1, v3

    goto :goto_1

    .line 1118
    :cond_7
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/util/LZWEncoder;->output(ILjava/io/OutputStream;)V

    .line 1119
    iget p1, p0, Lcom/android/camera/util/LZWEncoder;->EOFCode:I

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/util/LZWEncoder;->output(ILjava/io/OutputStream;)V

    return-void
.end method

.method encode(Ljava/io/OutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1124
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->initCodeSize:I

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 1125
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->imgW:I

    iget v1, p0, Lcom/android/camera/util/LZWEncoder;->imgH:I

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->remaining:I

    const/4 v0, 0x0

    .line 1126
    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->curPixel:I

    .line 1127
    iget v1, p0, Lcom/android/camera/util/LZWEncoder;->initCodeSize:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1, p1}, Lcom/android/camera/util/LZWEncoder;->compress(ILjava/io/OutputStream;)V

    .line 1128
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method flush_char(Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1133
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->a_count:I

    if-lez v0, :cond_0

    .line 1134
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 1135
    iget-object v0, p0, Lcom/android/camera/util/LZWEncoder;->accum:[B

    iget v1, p0, Lcom/android/camera/util/LZWEncoder;->a_count:I

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    .line 1136
    iput v2, p0, Lcom/android/camera/util/LZWEncoder;->a_count:I

    :cond_0
    return-void
.end method

.method output(ILjava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1157
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->cur_accum:I

    iget-object v1, p0, Lcom/android/camera/util/LZWEncoder;->masks:[I

    iget v2, p0, Lcom/android/camera/util/LZWEncoder;->cur_bits:I

    aget v1, v1, v2

    and-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->cur_accum:I

    if-lez v2, :cond_0

    shl-int v1, p1, v2

    or-int/2addr v0, v1

    .line 1159
    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->cur_accum:I

    goto :goto_0

    .line 1161
    :cond_0
    iput p1, p0, Lcom/android/camera/util/LZWEncoder;->cur_accum:I

    .line 1163
    :goto_0
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->n_bits:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/android/camera/util/LZWEncoder;->cur_bits:I

    .line 1165
    :goto_1
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->cur_bits:I

    const/16 v1, 0x8

    if-lt v0, v1, :cond_1

    .line 1166
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->cur_accum:I

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    invoke-virtual {p0, v0, p2}, Lcom/android/camera/util/LZWEncoder;->char_out(BLjava/io/OutputStream;)V

    .line 1167
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->cur_accum:I

    shr-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->cur_accum:I

    .line 1168
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->cur_bits:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->cur_bits:I

    goto :goto_1

    .line 1173
    :cond_1
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->free_ent:I

    iget v2, p0, Lcom/android/camera/util/LZWEncoder;->maxcode:I

    if-gt v0, v2, :cond_2

    iget-boolean v0, p0, Lcom/android/camera/util/LZWEncoder;->clear_flg:Z

    if-eqz v0, :cond_5

    .line 1174
    :cond_2
    iget-boolean v0, p0, Lcom/android/camera/util/LZWEncoder;->clear_flg:Z

    if-eqz v0, :cond_3

    .line 1175
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->g_init_bits:I

    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->n_bits:I

    invoke-virtual {p0, v0}, Lcom/android/camera/util/LZWEncoder;->MAXCODE(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->maxcode:I

    const/4 v0, 0x0

    .line 1176
    iput-boolean v0, p0, Lcom/android/camera/util/LZWEncoder;->clear_flg:Z

    goto :goto_2

    .line 1178
    :cond_3
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->n_bits:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->n_bits:I

    .line 1179
    iget v2, p0, Lcom/android/camera/util/LZWEncoder;->maxbits:I

    if-ne v0, v2, :cond_4

    .line 1180
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->maxmaxcode:I

    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->maxcode:I

    goto :goto_2

    .line 1182
    :cond_4
    invoke-virtual {p0, v0}, Lcom/android/camera/util/LZWEncoder;->MAXCODE(I)I

    move-result v0

    iput v0, p0, Lcom/android/camera/util/LZWEncoder;->maxcode:I

    .line 1186
    :cond_5
    :goto_2
    iget v0, p0, Lcom/android/camera/util/LZWEncoder;->EOFCode:I

    if-ne p1, v0, :cond_7

    .line 1188
    :goto_3
    iget p1, p0, Lcom/android/camera/util/LZWEncoder;->cur_bits:I

    if-lez p1, :cond_6

    .line 1189
    iget p1, p0, Lcom/android/camera/util/LZWEncoder;->cur_accum:I

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/util/LZWEncoder;->char_out(BLjava/io/OutputStream;)V

    .line 1190
    iget p1, p0, Lcom/android/camera/util/LZWEncoder;->cur_accum:I

    shr-int/2addr p1, v1

    iput p1, p0, Lcom/android/camera/util/LZWEncoder;->cur_accum:I

    .line 1191
    iget p1, p0, Lcom/android/camera/util/LZWEncoder;->cur_bits:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/android/camera/util/LZWEncoder;->cur_bits:I

    goto :goto_3

    .line 1193
    :cond_6
    invoke-virtual {p0, p2}, Lcom/android/camera/util/LZWEncoder;->flush_char(Ljava/io/OutputStream;)V

    :cond_7
    return-void
.end method
