.class public Lcom/cdv/effect/text/NvAndroidTextLayout;
.super Ljava/lang/Object;
.source "NvAndroidTextLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cdv/effect/text/NvAndroidTextLayout$LineGlyphPositioner;,
        Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;,
        Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;,
        Lcom/cdv/effect/text/NvAndroidTextLayout$CustomTypefaceSpan;,
        Lcom/cdv/effect/text/NvAndroidTextLayout$VisualSpanSegment;,
        Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;,
        Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;
    }
.end annotation


# static fields
.field public static final AlignBottom:I = 0x40

.field public static final AlignHCenter:I = 0x4

.field public static final AlignJustify:I = 0x8

.field public static final AlignLeft:I = 0x1

.field public static final AlignRight:I = 0x2

.field public static final AlignTop:I = 0x20

.field public static final AlignVCenter:I = 0x80

.field private static final TAG:Ljava/lang/String; = "NvAndroidTextLayout"

.field private static final m_verbose:Z = false


# instance fields
.field private m_align:I

.field private m_defaultPaint:Landroid/text/TextPaint;

.field private m_glyphInfoPrepared:Z

.field private m_glyphLines:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private m_glyphLinesBounding:[Landroid/graphics/RectF;

.field private m_hozUnderlineInterval:F

.field private m_innerAlign:I

.field private m_layout:Landroid/text/StaticLayout;

.field private m_layoutSpanSegments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;",
            ">;"
        }
    .end annotation
.end field

.field private m_lineSpacing:F

.field private m_measureBoundingOnly:Z

.field private m_plainText:Ljava/lang/String;

.field private m_text:Landroid/text/SpannableString;

.field private m_textBounding:Landroid/graphics/RectF;

.field private m_underline:Z

.field private m_underlineWidth:F

.field private m_verticalText:Z

.field private m_visualSpanSegments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/cdv/effect/text/NvAndroidTextLayout$VisualSpanSegment;",
            ">;"
        }
    .end annotation
.end field

.field private m_yOffset:F


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/text/TextPaint;FZFIIZIIZZZLjava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/text/TextPaint;",
            "FZFIIZIIZZZ",
            "Ljava/util/ArrayList<",
            "Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/cdv/effect/text/NvAndroidTextLayout$VisualSpanSegment;",
            ">;)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v3, 0x81

    .line 113
    iput v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_align:I

    const/4 v3, 0x1

    .line 114
    iput v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_innerAlign:I

    const/4 v3, 0x0

    .line 126
    iput v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_yOffset:F

    const/4 v4, 0x0

    .line 127
    iput-boolean v4, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphInfoPrepared:Z

    .line 132
    iput v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_underlineWidth:F

    .line 133
    iput v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_hozUnderlineInterval:F

    .line 152
    iput-object v2, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    move/from16 v3, p11

    .line 153
    iput-boolean v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_verticalText:Z

    move/from16 v3, p12

    .line 154
    iput-boolean v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_underline:Z

    move/from16 v3, p13

    .line 155
    iput-boolean v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_measureBoundingOnly:Z

    if-nez v1, :cond_0

    return-void

    .line 159
    :cond_0
    iput-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_plainText:Ljava/lang/String;

    .line 160
    new-instance v3, Landroid/text/SpannableString;

    invoke-direct {v3, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iput-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_text:Landroid/text/SpannableString;

    move v1, p6

    .line 161
    iput v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_align:I

    move v1, p7

    .line 162
    iput v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_innerAlign:I

    move-object/from16 v1, p14

    .line 163
    iput-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layoutSpanSegments:Ljava/util/ArrayList;

    move-object/from16 v1, p15

    .line 164
    iput-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_visualSpanSegments:Ljava/util/ArrayList;

    .line 167
    :try_start_0
    invoke-direct {p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->createPaintForLayoutSpanSegments()V

    .line 168
    invoke-direct {p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->setupSpansToText()V

    .line 170
    invoke-virtual {p2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v1

    const v3, 0x3d4ccccd    # 0.05f

    mul-float/2addr v1, v3

    iput v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_underlineWidth:F

    const-string v1, "X"

    .line 171
    invoke-virtual {p2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    mul-float/2addr v1, v3

    iput v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_hozUnderlineInterval:F

    move-object v1, p0

    move v2, p3

    move v3, p4

    move v4, p5

    move/from16 v5, p8

    move/from16 v6, p9

    move/from16 v7, p10

    .line 172
    invoke-direct/range {v1 .. v7}, Lcom/cdv/effect/text/NvAndroidTextLayout;->initLayout(FZFZII)V

    move v1, p5

    .line 173
    iput v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_lineSpacing:F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 175
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NvAndroidTextLayout"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method static synthetic access$000(Lcom/cdv/effect/text/NvAndroidTextLayout;Landroid/graphics/Paint;II)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2, p3}, Lcom/cdv/effect/text/NvAndroidTextLayout;->amendSpanPaint(Landroid/graphics/Paint;II)V

    return-void
.end method

.method static synthetic access$300(Lcom/cdv/effect/text/NvAndroidTextLayout;)Z
    .locals 0

    .line 37
    iget-boolean p0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_verticalText:Z

    return p0
.end method

.method private amendSpanPaint(Landroid/graphics/Paint;II)V
    .locals 1

    .line 194
    invoke-virtual {p1}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-lez p2, :cond_2

    const/16 v0, 0x1f4

    if-le p2, v0, :cond_1

    .line 199
    invoke-virtual {p0}, Landroid/graphics/Typeface;->isBold()Z

    move-result p2

    if-nez p2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    .line 200
    :goto_0
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    :cond_2
    if-lez p3, :cond_4

    if-lez p3, :cond_3

    .line 205
    invoke-virtual {p0}, Landroid/graphics/Typeface;->isItalic()Z

    move-result p0

    if-nez p0, :cond_3

    const/high16 p0, -0x41800000    # -0.25f

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    .line 206
    :goto_1
    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setTextSkewX(F)V

    :cond_4
    return-void
.end method

.method private appendUnderlineGlyphs()Z
    .locals 18

    move-object/from16 v7, p0

    .line 1235
    iget-boolean v0, v7, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_underline:Z

    const/4 v8, 0x0

    if-nez v0, :cond_1

    iget-object v0, v7, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layoutSpanSegments:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    return v8

    .line 1238
    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->finalizeVisualSegmentInfo()V

    .line 1240
    new-instance v9, Lcom/cdv/effect/text/NvAndroidTextLayout$1;

    invoke-direct {v9, v7}, Lcom/cdv/effect/text/NvAndroidTextLayout$1;-><init>(Lcom/cdv/effect/text/NvAndroidTextLayout;)V

    .line 1263
    iget-object v0, v7, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v10

    move v0, v8

    move v11, v0

    :goto_0
    if-ge v11, v10, :cond_a

    .line 1265
    iget-object v1, v7, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Ljava/util/ArrayList;

    .line 1266
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_5

    .line 1270
    :cond_2
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v12}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1271
    invoke-static {v13, v9}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1273
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v14

    const/4 v15, -0x1

    move v6, v8

    move v5, v15

    :goto_1
    const/16 v16, 0x1

    if-ge v6, v14, :cond_7

    .line 1276
    invoke-virtual {v13, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    .line 1277
    iget-boolean v1, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->underline:Z

    if-eqz v1, :cond_3

    if-gez v5, :cond_4

    move v5, v6

    move/from16 v17, v5

    goto :goto_3

    :cond_3
    if-gez v5, :cond_5

    :cond_4
    move/from16 v17, v6

    goto :goto_3

    :cond_5
    add-int/lit8 v0, v10, -0x1

    if-ne v11, v0, :cond_6

    move/from16 v2, v16

    goto :goto_2

    :cond_6
    move v2, v8

    .line 1284
    :goto_2
    iget-object v0, v7, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v3, v0, v11

    move-object/from16 v0, p0

    move-object v1, v12

    move-object v4, v13

    move/from16 v17, v6

    invoke-direct/range {v0 .. v6}, Lcom/cdv/effect/text/NvAndroidTextLayout;->emitUnderlineGlyph(Ljava/util/ArrayList;ZLandroid/graphics/RectF;Ljava/util/ArrayList;II)V

    move v5, v15

    move/from16 v0, v16

    :goto_3
    add-int/lit8 v6, v17, 0x1

    goto :goto_1

    :cond_7
    if-ltz v5, :cond_9

    add-int/lit8 v0, v10, -0x1

    if-ne v11, v0, :cond_8

    move/from16 v2, v16

    goto :goto_4

    :cond_8
    move v2, v8

    .line 1291
    :goto_4
    iget-object v0, v7, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v3, v0, v11

    move-object/from16 v0, p0

    move-object v1, v12

    move-object v4, v13

    move v6, v14

    invoke-direct/range {v0 .. v6}, Lcom/cdv/effect/text/NvAndroidTextLayout;->emitUnderlineGlyph(Ljava/util/ArrayList;ZLandroid/graphics/RectF;Ljava/util/ArrayList;II)V

    move/from16 v0, v16

    :cond_9
    :goto_5
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    :cond_a
    return v0
.end method

.method private calcGlyphAdvanceForVericalLayout(Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;FZ)F
    .locals 0

    .line 537
    iget p0, p1, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontAscent:F

    neg-float p0, p0

    .line 538
    iget p1, p1, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontDescent:F

    add-float/2addr p0, p1

    if-eqz p3, :cond_0

    const/4 p1, 0x0

    cmpl-float p1, p2, p1

    if-eqz p1, :cond_0

    add-float/2addr p0, p2

    goto :goto_0

    :cond_0
    if-nez p3, :cond_1

    const/high16 p1, 0x42c80000    # 100.0f

    cmpl-float p3, p2, p1

    if-eqz p3, :cond_1

    div-float/2addr p2, p1

    mul-float/2addr p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method private createPaintForLayoutSpanSegments()V
    .locals 5

    .line 212
    iget-object v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layoutSpanSegments:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    .line 215
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;

    .line 216
    iget-object v2, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    iput-object v2, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->paint:Landroid/graphics/Paint;

    .line 218
    iget v2, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->fontSizeRatio:F

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_2

    .line 219
    new-instance v2, Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v2, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->paint:Landroid/graphics/Paint;

    .line 220
    iget-object v3, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->getTextSize()F

    move-result v3

    iget v4, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->fontSizeRatio:F

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 223
    :cond_2
    iget-object v2, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->typeface:Landroid/graphics/Typeface;

    if-eqz v2, :cond_1

    .line 224
    iget-object v2, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    if-ne v2, v3, :cond_3

    .line 225
    new-instance v2, Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v2, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->paint:Landroid/graphics/Paint;

    .line 227
    :cond_3
    iget-object v2, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->paint:Landroid/graphics/Paint;

    iget-object v3, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->typeface:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 228
    iget-object v2, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->paint:Landroid/graphics/Paint;

    iget v3, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->weight:I

    iget v1, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->italic:I

    invoke-direct {p0, v2, v3, v1}, Lcom/cdv/effect/text/NvAndroidTextLayout;->amendSpanPaint(Landroid/graphics/Paint;II)V

    goto :goto_0

    :cond_4
    return-void
.end method

.method private emitUnderlineGlyph(Ljava/util/ArrayList;ZLandroid/graphics/RectF;Ljava/util/ArrayList;II)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;",
            ">;Z",
            "Landroid/graphics/RectF;",
            "Ljava/util/ArrayList<",
            "Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;",
            ">;II)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    .line 1167
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 1168
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    const/4 v6, -0x1

    move/from16 v8, p6

    move v7, v6

    move-object v6, v5

    move/from16 v5, p5

    :goto_0
    if-ge v5, v8, :cond_2

    if-ltz v7, :cond_0

    .line 1173
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    iget-object v9, v9, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->visualSpanSegment:Lcom/cdv/effect/text/NvAndroidTextLayout$VisualSpanSegment;

    if-eq v9, v6, :cond_1

    .line 1174
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1175
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1177
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    iget-object v6, v6, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->visualSpanSegment:Lcom/cdv/effect/text/NvAndroidTextLayout$VisualSpanSegment;

    goto :goto_1

    .line 1181
    :cond_0
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    iget-object v6, v6, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->visualSpanSegment:Lcom/cdv/effect/text/NvAndroidTextLayout$VisualSpanSegment;

    :goto_1
    move v7, v5

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1184
    :cond_2
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1185
    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1187
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v5, :cond_7

    mul-int/lit8 v7, v6, 0x2

    .line 1189
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/4 v9, 0x1

    add-int/2addr v7, v9

    .line 1190
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 1193
    iget-boolean v10, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_verticalText:Z

    if-nez v10, :cond_5

    .line 1194
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    iget-object v10, v10, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    iget v10, v10, Landroid/graphics/PointF;->x:F

    if-ge v7, v3, :cond_3

    .line 1195
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    iget-object v7, v7, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->x:F

    goto :goto_3

    :cond_3
    iget v7, v1, Landroid/graphics/RectF;->right:F

    .line 1197
    :goto_3
    iget v11, v1, Landroid/graphics/RectF;->bottom:F

    if-nez p2, :cond_4

    .line 1199
    iget v12, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_lineSpacing:F

    sub-float/2addr v11, v12

    .line 1200
    :cond_4
    iget v12, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_underlineWidth:F

    sub-float v12, v11, v12

    goto :goto_5

    .line 1202
    :cond_5
    iget v10, v1, Landroid/graphics/RectF;->left:F

    iget v11, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_hozUnderlineInterval:F

    sub-float/2addr v10, v11

    .line 1203
    iget v11, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_underlineWidth:F

    sub-float v11, v10, v11

    .line 1204
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    iget-object v12, v12, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    iget v12, v12, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    iget v13, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontAscent:F

    add-float/2addr v12, v13

    if-ge v7, v3, :cond_6

    .line 1206
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    iget-object v13, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    iget v13, v13, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    iget v7, v7, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontAscent:F

    add-float/2addr v7, v13

    goto :goto_4

    .line 1208
    :cond_6
    iget v7, v1, Landroid/graphics/RectF;->bottom:F

    :goto_4
    move v15, v12

    move v12, v7

    move v7, v10

    move v10, v11

    move v11, v15

    .line 1211
    :goto_5
    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    .line 1212
    new-instance v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    invoke-direct {v13}, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;-><init>()V

    .line 1213
    iput-boolean v9, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->decorativeGlyph:Z

    .line 1214
    iget v14, v8, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->startCharIdx:I

    iput v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->startCharIdx:I

    .line 1215
    new-instance v14, Landroid/graphics/PointF;

    invoke-direct {v14}, Landroid/graphics/PointF;-><init>()V

    iput-object v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    .line 1216
    new-instance v14, Landroid/graphics/Path;

    invoke-direct {v14}, Landroid/graphics/Path;-><init>()V

    iput-object v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    .line 1217
    invoke-virtual {v14, v10, v11}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1218
    iget-object v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    invoke-virtual {v14, v7, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1219
    iget-object v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    invoke-virtual {v14, v7, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1220
    iget-object v7, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    invoke-virtual {v7, v10, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1221
    iget-object v7, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    invoke-virtual {v7, v10, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1222
    iget-object v7, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->close()V

    .line 1223
    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    iput-object v7, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    .line 1224
    iget-object v10, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    invoke-virtual {v10, v7, v9}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 1225
    iget-object v7, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    iput-object v7, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->paint:Landroid/graphics/Paint;

    .line 1226
    iget-object v7, v8, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->visualSpanSegment:Lcom/cdv/effect/text/NvAndroidTextLayout$VisualSpanSegment;

    iput-object v7, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->visualSpanSegment:Lcom/cdv/effect/text/NvAndroidTextLayout$VisualSpanSegment;

    .line 1227
    iget v7, v8, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontAscent:F

    iput v7, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontAscent:F

    .line 1228
    iget v7, v8, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontDescent:F

    iput v7, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontDescent:F

    move-object/from16 v7, p1

    .line 1229
    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_2

    :cond_7
    return-void
.end method

.method private finalizeVisualSegmentInfo()V
    .locals 7

    .line 1133
    iget-object v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_visualSpanSegments:Ljava/util/ArrayList;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 1137
    :cond_0
    iget-object v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 1138
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    :cond_3
    :goto_0
    if-ltz v1, :cond_5

    .line 1140
    iget-object v4, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_visualSpanSegments:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VisualSpanSegment;

    .line 1141
    iget v5, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->startCharIdx:I

    iget v6, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VisualSpanSegment;->start:I

    if-lt v5, v6, :cond_4

    iget v6, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VisualSpanSegment;->end:I

    if-ge v5, v6, :cond_4

    .line 1142
    iput-object v4, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->visualSpanSegment:Lcom/cdv/effect/text/NvAndroidTextLayout$VisualSpanSegment;

    goto :goto_1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    .line 1146
    iget-object v4, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_visualSpanSegments:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v1, v4, :cond_3

    const/4 v1, -0x1

    goto :goto_0

    :cond_5
    :goto_1
    if-gez v1, :cond_2

    :cond_6
    if-gez v1, :cond_1

    :cond_7
    :goto_2
    return-void
.end method

.method private initLayout(FZFZII)V
    .locals 8

    if-eqz p4, :cond_0

    .line 408
    iget-boolean v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_verticalText:Z

    if-nez v0, :cond_0

    move v0, p5

    goto :goto_0

    .line 411
    :cond_0
    iget-object v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_text:Landroid/text/SpannableString;

    iget-object v1, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    invoke-static {v0, v1}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 413
    :goto_0
    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    .line 414
    iget v2, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_align:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_1

    .line 415
    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    .line 419
    :cond_1
    iget-object v2, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_text:Landroid/text/SpannableString;

    .line 422
    invoke-virtual {v2}, Landroid/text/SpannableString;->length()I

    move-result v3

    iget-object v4, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    const/4 v5, 0x0

    .line 419
    invoke-static {v2, v5, v3, v4, v0}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v0

    .line 425
    invoke-virtual {v0, v1}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 426
    invoke-virtual {v0, p3, v1}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    .line 427
    invoke-virtual {v0, v5}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    .line 428
    invoke-virtual {v0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v0

    .line 440
    invoke-virtual {v0}, Landroid/text/StaticLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 441
    iget v2, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_align:I

    and-int/lit8 v3, v2, 0x40

    if-eqz v3, :cond_2

    int-to-float v2, p6

    sub-float/2addr v2, v1

    .line 442
    iput v2, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_yOffset:F

    goto :goto_1

    :cond_2
    and-int/lit16 v2, v2, 0x80

    if-eqz v2, :cond_3

    int-to-float v2, p6

    sub-float/2addr v2, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v2, v1

    .line 444
    iput v2, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_yOffset:F

    .line 446
    :cond_3
    :goto_1
    iput-object v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    .line 448
    iget-boolean v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_verticalText:Z

    if-eqz v0, :cond_4

    .line 449
    invoke-direct {p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->prepareGlyphLines()V

    int-to-float v6, p5

    int-to-float v7, p6

    move-object v1, p0

    move v2, p4

    move v3, p1

    move v4, p2

    move v5, p3

    .line 452
    :try_start_0
    invoke-direct/range {v1 .. v7}, Lcom/cdv/effect/text/NvAndroidTextLayout;->layoutVertically(ZFZFFF)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 454
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "NvAndroidTextLayout"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_2
    return-void
.end method

.method private internalPrepareGlyphLines()V
    .locals 27

    move-object/from16 v0, p0

    .line 818
    iget-boolean v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphInfoPrepared:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 821
    iput-boolean v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphInfoPrepared:Z

    .line 822
    iget-object v2, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    if-nez v2, :cond_1

    return-void

    .line 825
    :cond_1
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    .line 829
    iget-object v2, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layoutSpanSegments:Ljava/util/ArrayList;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    const/4 v2, 0x0

    goto :goto_0

    :cond_2
    const/4 v2, -0x1

    .line 830
    :goto_0
    iget-object v5, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v5}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v5

    .line 831
    new-array v6, v5, [Landroid/graphics/RectF;

    iput-object v6, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    .line 832
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    const/4 v6, 0x0

    move v8, v6

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v5, :cond_1e

    .line 834
    iget-object v9, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    aput-object v10, v9, v7

    .line 835
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 836
    iget-object v10, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 838
    iget-object v10, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v10, v7}, Landroid/text/StaticLayout;->getLineBaseline(I)I

    move-result v10

    .line 839
    iget-object v11, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v11, v7}, Landroid/text/StaticLayout;->getLineStart(I)I

    move-result v11

    .line 840
    iget-object v12, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v12, v7}, Landroid/text/StaticLayout;->getLineEnd(I)I

    move-result v15

    sub-int v12, v15, v11

    .line 841
    new-array v14, v12, [F

    .line 843
    iget-object v13, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    iget-object v4, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_text:Landroid/text/SpannableString;

    invoke-virtual {v13, v4, v11, v15, v14}, Landroid/text/TextPaint;->getTextWidths(Ljava/lang/CharSequence;II[F)I

    move-result v4

    if-eq v4, v12, :cond_3

    const-string v4, "NvAndroidTextLayout"

    const-string v12, "Paint.getTextWidths() return unexpected value!"

    .line 845
    invoke-static {v4, v12}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 850
    :cond_3
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v12, v1

    move v13, v11

    :goto_2
    if-ge v13, v15, :cond_10

    add-int/lit8 v16, v13, 0x1

    .line 859
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_text:Landroid/text/SpannableString;

    invoke-virtual {v3, v13}, Landroid/text/SpannableString;->charAt(I)C

    move-result v3

    invoke-direct {v0, v3}, Lcom/cdv/effect/text/NvAndroidTextLayout;->mayHaveDubiousLigature(C)Z

    move-result v3

    move/from16 v1, v16

    :goto_3
    if-ge v1, v15, :cond_5

    sub-int v16, v1, v11

    .line 860
    aget v16, v14, v16

    cmpl-float v16, v16, v6

    if-eqz v16, :cond_4

    if-eqz v3, :cond_5

    iget-object v6, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_text:Landroid/text/SpannableString;

    .line 861
    invoke-virtual {v6, v1}, Landroid/text/SpannableString;->charAt(I)C

    move-result v6

    invoke-direct {v0, v6}, Lcom/cdv/effect/text/NvAndroidTextLayout;->mayHaveDubiousLigature(C)Z

    move-result v6

    if-eqz v6, :cond_5

    :cond_4
    add-int/lit8 v1, v1, 0x1

    const/4 v6, 0x0

    goto :goto_3

    :cond_5
    sub-int v3, v1, v13

    const/4 v6, 0x1

    if-ne v3, v6, :cond_6

    .line 865
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_text:Landroid/text/SpannableString;

    invoke-virtual {v3, v13}, Landroid/text/SpannableString;->charAt(I)C

    move-result v3

    const/16 v6, 0xa

    if-ne v3, v6, :cond_6

    goto/16 :goto_9

    .line 868
    :cond_6
    new-instance v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;

    const/4 v6, 0x0

    invoke-direct {v3, v6}, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;-><init>(Lcom/cdv/effect/text/NvAndroidTextLayout$1;)V

    .line 869
    iput v13, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->startCharIdx:I

    .line 870
    iput v1, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->endCharIdx:I

    .line 871
    iget-object v6, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v6, v13}, Landroid/text/StaticLayout;->isRtlCharAt(I)Z

    move-result v6

    iput-boolean v6, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->isRtl:Z

    if-eqz v6, :cond_7

    const/4 v6, 0x0

    goto :goto_4

    :cond_7
    move v6, v12

    :goto_4
    if-ltz v2, :cond_c

    .line 878
    iget-object v12, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layoutSpanSegments:Ljava/util/ArrayList;

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;

    .line 879
    iget v13, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->startCharIdx:I

    move/from16 v20, v1

    iget v1, v12, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->start:I

    if-lt v13, v1, :cond_a

    iget v1, v12, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->end:I

    if-ge v13, v1, :cond_a

    .line 880
    iget v1, v12, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->underline:I

    const/4 v13, -0x1

    if-eq v1, v13, :cond_9

    if-lez v1, :cond_8

    const/4 v1, 0x1

    goto :goto_5

    :cond_8
    const/4 v1, 0x0

    .line 881
    :goto_5
    iput-boolean v1, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->underline:Z

    const/4 v1, 0x1

    goto :goto_6

    :cond_9
    const/4 v1, 0x0

    .line 884
    :goto_6
    iget-object v12, v12, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->paint:Landroid/graphics/Paint;

    iput-object v12, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->paint:Landroid/graphics/Paint;

    goto :goto_7

    :cond_a
    add-int/lit8 v2, v2, 0x1

    .line 888
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layoutSpanSegments:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v2, v1, :cond_b

    const/4 v2, -0x1

    :cond_b
    move/from16 v1, v20

    goto :goto_4

    :cond_c
    move/from16 v20, v1

    const/4 v1, 0x0

    :goto_7
    if-nez v1, :cond_d

    .line 892
    iget-boolean v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_underline:Z

    iput-boolean v1, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->underline:Z

    .line 893
    :cond_d
    iget-object v1, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->paint:Landroid/graphics/Paint;

    if-nez v1, :cond_e

    .line 894
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    iput-object v1, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->paint:Landroid/graphics/Paint;

    .line 898
    :cond_e
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layoutSpanSegments:Ljava/util/ArrayList;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_f

    .line 899
    iget v1, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->startCharIdx:I

    sub-int/2addr v1, v11

    aget v1, v14, v1

    iput v1, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->advance:F

    move/from16 v21, v2

    move/from16 v22, v6

    move-object/from16 v23, v14

    move v1, v15

    goto :goto_8

    .line 901
    :cond_f
    iget-object v12, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->paint:Landroid/graphics/Paint;

    iget-object v13, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_text:Landroid/text/SpannableString;

    iget v1, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->startCharIdx:I

    move/from16 v21, v2

    iget v2, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->endCharIdx:I

    move/from16 v22, v6

    iget-boolean v6, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->isRtl:Z

    move-object/from16 v23, v14

    move v14, v1

    move v1, v15

    move v15, v2

    move/from16 v16, v11

    move/from16 v17, v1

    move/from16 v18, v6

    move/from16 v19, v2

    invoke-virtual/range {v12 .. v19}, Landroid/graphics/Paint;->getRunAdvance(Ljava/lang/CharSequence;IIIIZI)F

    move-result v2

    iput v2, v3, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->advance:F

    .line 919
    :goto_8
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v15, v1

    move/from16 v13, v20

    move/from16 v2, v21

    move/from16 v12, v22

    move-object/from16 v14, v23

    const/4 v1, 0x1

    const/4 v6, 0x0

    goto/16 :goto_2

    :cond_10
    :goto_9
    move v1, v15

    .line 924
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_11
    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_13

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;

    .line 926
    iget-boolean v13, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_measureBoundingOnly:Z

    if-nez v13, :cond_12

    .line 927
    iget-object v13, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    iget v14, v6, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->startCharIdx:I

    invoke-virtual {v13, v14}, Landroid/text/StaticLayout;->getPrimaryHorizontal(I)F

    move-result v13

    iput v13, v6, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->primaryHorizontal:F

    if-nez v12, :cond_11

    .line 929
    iget-object v13, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    iget v14, v6, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->startCharIdx:I

    invoke-virtual {v13, v14}, Landroid/text/StaticLayout;->getSecondaryHorizontal(I)F

    move-result v13

    iput v13, v6, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->secondaryHorizontal:F

    goto :goto_a

    :cond_12
    const/4 v13, 0x0

    .line 932
    iput v13, v6, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->primaryHorizontal:F

    goto :goto_a

    .line 937
    :cond_13
    new-instance v3, Lcom/cdv/effect/text/NvAndroidTextLayout$LineGlyphPositioner;

    iget-object v6, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    .line 939
    invoke-virtual {v6, v7}, Landroid/text/StaticLayout;->getParagraphDirection(I)I

    move-result v6

    invoke-direct {v3, v4, v6, v12}, Lcom/cdv/effect/text/NvAndroidTextLayout$LineGlyphPositioner;-><init>(Ljava/util/ArrayList;IZ)V

    const/4 v6, 0x0

    .line 942
    :goto_b
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v6, v12, :cond_1a

    .line 943
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;

    .line 944
    iget v15, v12, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->startCharIdx:I

    .line 945
    iget v14, v12, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->endCharIdx:I

    .line 947
    new-instance v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    invoke-direct {v13}, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;-><init>()V

    .line 948
    iput v15, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->startCharIdx:I

    .line 949
    iput v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->endCharIdx:I

    .line 950
    iput v11, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->lineStart:I

    .line 951
    iput v1, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->lineEnd:I

    move/from16 v20, v1

    const/4 v1, 0x0

    .line 952
    iput-boolean v1, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->colorGlyph:Z

    .line 953
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_plainText:Ljava/lang/String;

    invoke-direct {v0, v1, v15, v14}, Lcom/cdv/effect/text/NvAndroidTextLayout;->mayHaveContextualForm(Ljava/lang/String;II)Z

    move-result v1

    iput-boolean v1, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->mayHaveContextualForm:Z

    .line 954
    iget-boolean v1, v12, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->isRtl:Z

    iput-boolean v1, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->isRtl:Z

    .line 956
    invoke-virtual {v3}, Lcom/cdv/effect/text/NvAndroidTextLayout$LineGlyphPositioner;->nextGlyphPosition()F

    move-result v1

    move/from16 v21, v2

    .line 958
    new-instance v2, Landroid/graphics/PointF;

    move-object/from16 v22, v3

    int-to-float v3, v10

    move-object/from16 v23, v4

    iget v4, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_yOffset:F

    add-float/2addr v3, v4

    invoke-direct {v2, v1, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    .line 959
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    .line 960
    iget-boolean v2, v12, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->underline:Z

    iput-boolean v2, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->underline:Z

    .line 961
    iget-object v2, v12, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->paint:Landroid/graphics/Paint;

    iput-object v2, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->paint:Landroid/graphics/Paint;

    .line 962
    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iput v2, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontAscent:F

    .line 963
    iget-object v2, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->descent:F

    iput v2, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontDescent:F

    .line 965
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    .line 966
    iget-object v3, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->paint:Landroid/graphics/Paint;

    iget-object v4, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_plainText:Ljava/lang/String;

    move/from16 v24, v10

    iget-object v10, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    move/from16 v25, v11

    iget v11, v10, Landroid/graphics/PointF;->x:F

    iget v10, v10, Landroid/graphics/PointF;->y:F

    move/from16 v26, v5

    move-object v5, v13

    move-object v13, v3

    move v3, v14

    move-object v14, v4

    move v4, v15

    move/from16 v16, v3

    move/from16 v17, v11

    move/from16 v18, v10

    move-object/from16 v19, v2

    invoke-virtual/range {v13 .. v19}, Landroid/graphics/Paint;->getTextPath(Ljava/lang/String;IIFFLandroid/graphics/Path;)V

    .line 967
    iget-object v2, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_16

    .line 968
    iget-boolean v2, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->mayHaveContextualForm:Z

    if-nez v2, :cond_14

    .line 969
    iget-object v1, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    iget-object v2, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    const/4 v10, 0x0

    invoke-virtual {v1, v2, v10}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    goto :goto_c

    :cond_14
    const/4 v10, 0x0

    .line 976
    iget v2, v12, Lcom/cdv/effect/text/NvAndroidTextLayout$InternalGlyphInfo;->advance:F

    .line 977
    iget-object v3, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iput v1, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v2

    .line 978
    iput v1, v3, Landroid/graphics/RectF;->right:F

    .line 980
    iget-object v1, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Lcom/cdv/effect/text/NvAndroidTextLayout;->isItalicPaint(Landroid/graphics/Paint;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 981
    iget-object v1, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->right:F

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v4

    float-to-int v2, v2

    int-to-float v2, v2

    add-float/2addr v3, v2

    iput v3, v1, Landroid/graphics/RectF;->right:F

    .line 983
    :cond_15
    iget-object v1, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget-object v2, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontAscent:F

    add-float/2addr v3, v2

    iput v3, v1, Landroid/graphics/RectF;->top:F

    .line 984
    iget v3, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontDescent:F

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    goto :goto_c

    :cond_16
    const/4 v10, 0x0

    .line 989
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_plainText:Ljava/lang/String;

    invoke-direct {v0, v1, v4, v3}, Lcom/cdv/effect/text/NvAndroidTextLayout;->isSuspectableColorGlyph(Ljava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_17

    const/4 v1, 0x1

    .line 990
    iput-boolean v1, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->colorGlyph:Z

    .line 992
    :cond_17
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 993
    iget-object v2, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->paint:Landroid/graphics/Paint;

    iget-object v11, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_plainText:Ljava/lang/String;

    invoke-virtual {v2, v11, v4, v3, v1}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 994
    iget-object v2, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    invoke-virtual {v2, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 995
    iget-object v1, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget-object v2, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    iget v3, v2, Landroid/graphics/PointF;->x:F

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v3, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 997
    iget-object v1, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Lcom/cdv/effect/text/NvAndroidTextLayout;->isItalicPaint(Landroid/graphics/Paint;)Z

    move-result v1

    if-eqz v1, :cond_18

    iget-boolean v1, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->colorGlyph:Z

    if-eqz v1, :cond_18

    .line 999
    iget-object v1, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->right:F

    iget v3, v1, Landroid/graphics/RectF;->left:F

    sub-float v3, v2, v3

    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->right:F

    .line 1003
    :cond_18
    :goto_c
    iget-boolean v1, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->colorGlyph:Z

    if-nez v1, :cond_19

    .line 1004
    iget-object v1, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->isEmpty()Z

    move-result v1

    iput-boolean v1, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->noShape:Z

    .line 1006
    :cond_19
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    move/from16 v1, v20

    move/from16 v2, v21

    move-object/from16 v3, v22

    move-object/from16 v4, v23

    move/from16 v10, v24

    move/from16 v11, v25

    move/from16 v5, v26

    goto/16 :goto_b

    :cond_1a
    move/from16 v21, v2

    move/from16 v26, v5

    const/4 v10, 0x0

    .line 1009
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v1, v1, v7

    iget-object v2, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v2, v7}, Landroid/text/StaticLayout;->getLineLeft(I)F

    move-result v2

    iput v2, v1, Landroid/graphics/RectF;->left:F

    .line 1010
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v1, v1, v7

    iget-object v2, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v2, v7}, Landroid/text/StaticLayout;->getLineRight(I)F

    move-result v2

    iput v2, v1, Landroid/graphics/RectF;->right:F

    .line 1015
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1b
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    .line 1016
    iget-object v3, v2, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1b

    .line 1017
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v3, v3, v7

    iget v4, v3, Landroid/graphics/RectF;->right:F

    iget-object v2, v2, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v3, Landroid/graphics/RectF;->right:F

    goto :goto_d

    .line 1020
    :cond_1c
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v1, v1, v7

    iget-object v2, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v2, v7}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v2

    int-to-float v2, v2

    iget v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_yOffset:F

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->top:F

    .line 1021
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v1, v1, v7

    iget-object v2, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v2, v7}, Landroid/text/StaticLayout;->getLineBottom(I)I

    move-result v2

    int-to-float v2, v2

    iget v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_yOffset:F

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    .line 1022
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v1, v1, v7

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1d

    .line 1023
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v1, v1, v7

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(FF)F

    move-result v8

    goto :goto_e

    .line 1030
    :cond_1d
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v1, v1, v7

    iget v2, v1, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->right:F

    :goto_e
    add-int/lit8 v7, v7, 0x1

    move/from16 v2, v21

    move/from16 v5, v26

    const/4 v1, 0x1

    const/4 v6, 0x0

    goto/16 :goto_1

    :cond_1e
    move/from16 v26, v5

    const/4 v10, 0x0

    .line 1035
    iget-boolean v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_verticalText:Z

    if-eqz v1, :cond_1f

    return-void

    .line 1038
    :cond_1f
    iget v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_align:I

    and-int/lit8 v1, v1, 0x3

    if-eqz v1, :cond_26

    move v1, v10

    move/from16 v2, v26

    :goto_f
    if-ge v1, v2, :cond_27

    .line 1044
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_20

    const/4 v6, -0x1

    goto/16 :goto_13

    .line 1047
    :cond_20
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v3, v1}, Landroid/text/StaticLayout;->getParagraphDirection(I)I

    move-result v3

    .line 1050
    iget-object v4, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v4, v1}, Landroid/text/StaticLayout;->getLineLeft(I)F

    move-result v4

    .line 1051
    iget-object v5, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v5, v1}, Landroid/text/StaticLayout;->getLineRight(I)F

    move-result v5

    sub-float/2addr v5, v4

    .line 1054
    iget v4, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_align:I

    and-int/lit8 v6, v4, 0x1

    if-eqz v6, :cond_21

    const/4 v6, -0x1

    if-ne v3, v6, :cond_22

    .line 1056
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v3}, Landroid/text/StaticLayout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v5

    neg-float v3, v3

    :goto_10
    move v13, v3

    const/4 v3, 0x0

    goto :goto_11

    :cond_21
    const/4 v6, -0x1

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_22

    const/4 v4, 0x1

    if-ne v3, v4, :cond_22

    .line 1059
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;

    invoke-virtual {v3}, Landroid/text/StaticLayout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v5

    goto :goto_10

    :cond_22
    const/4 v3, 0x0

    const/4 v13, 0x0

    :goto_11
    cmpl-float v4, v13, v3

    if-nez v4, :cond_23

    goto :goto_13

    .line 1065
    :cond_23
    iget-object v4, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v4, v4, v1

    invoke-virtual {v4, v13, v3}, Landroid/graphics/RectF;->offset(FF)V

    .line 1066
    iget-object v4, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    .line 1067
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_12
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_25

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    .line 1068
    iget-object v7, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    invoke-virtual {v7, v13, v3}, Landroid/graphics/PointF;->offset(FF)V

    .line 1069
    iget-object v7, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    invoke-virtual {v7, v13, v3}, Landroid/graphics/RectF;->offset(FF)V

    .line 1070
    iget-object v5, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    if-eqz v5, :cond_24

    .line 1071
    invoke-virtual {v5, v13, v3}, Landroid/graphics/Path;->offset(FF)V

    :cond_24
    const/4 v3, 0x0

    goto :goto_12

    :cond_25
    :goto_13
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_f

    :cond_26
    move/from16 v2, v26

    :cond_27
    move v1, v10

    :goto_14
    if-ge v1, v2, :cond_2a

    .line 1078
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_28

    .line 1079
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_29

    .line 1080
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    iget-object v4, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v4, v4, v1

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    goto :goto_15

    .line 1082
    :cond_28
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    iget-object v4, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v4, v4, v1

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    :cond_29
    :goto_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 1086
    :cond_2a
    iget v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_align:I

    and-int/lit8 v1, v1, 0x7

    iget v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_innerAlign:I

    if-eq v1, v3, :cond_36

    move v4, v10

    :goto_16
    if-ge v4, v2, :cond_36

    .line 1089
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v1, v1, v4

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2b

    const/4 v1, 0x0

    const/4 v5, 0x1

    goto/16 :goto_1e

    .line 1092
    :cond_2b
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v1, v1, v4

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    .line 1094
    iget v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_align:I

    and-int/lit8 v5, v3, 0x1

    const/4 v6, 0x4

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v9, 0x2

    if-eqz v5, :cond_2e

    .line 1095
    iget v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_innerAlign:I

    if-ne v3, v9, :cond_2c

    sub-float v13, v8, v1

    :goto_17
    const/4 v1, 0x0

    const/4 v5, 0x1

    goto :goto_1c

    :cond_2c
    if-ne v3, v6, :cond_2d

    sub-float v1, v8, v1

    div-float v13, v1, v7

    goto :goto_17

    :cond_2d
    const/4 v5, 0x1

    goto :goto_1b

    :cond_2e
    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_30

    .line 1100
    iget v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_innerAlign:I

    const/4 v5, 0x1

    if-ne v3, v5, :cond_2f

    sub-float v1, v8, v1

    neg-float v13, v1

    goto :goto_1a

    :cond_2f
    if-ne v3, v6, :cond_32

    goto :goto_18

    :cond_30
    const/4 v5, 0x1

    .line 1105
    iget v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_innerAlign:I

    if-ne v3, v5, :cond_31

    :goto_18
    sub-float v1, v8, v1

    neg-float v1, v1

    :goto_19
    div-float v13, v1, v7

    :goto_1a
    const/4 v1, 0x0

    goto :goto_1c

    :cond_31
    if-ne v3, v9, :cond_32

    sub-float v1, v8, v1

    goto :goto_19

    :cond_32
    :goto_1b
    const/4 v1, 0x0

    const/4 v13, 0x0

    :goto_1c
    cmpl-float v3, v13, v1

    if-nez v3, :cond_33

    goto :goto_1e

    .line 1114
    :cond_33
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v3, v3, v4

    invoke-virtual {v3, v13, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 1115
    iget-object v3, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 1116
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_34
    :goto_1d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_35

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    .line 1117
    iget-object v7, v6, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    invoke-virtual {v7, v13, v1}, Landroid/graphics/PointF;->offset(FF)V

    .line 1118
    iget-object v7, v6, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    invoke-virtual {v7, v13, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 1119
    iget-object v6, v6, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    if-eqz v6, :cond_34

    .line 1120
    invoke-virtual {v6, v13, v1}, Landroid/graphics/Path;->offset(FF)V

    goto :goto_1d

    :cond_35
    :goto_1e
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_16

    .line 1125
    :cond_36
    invoke-direct/range {p0 .. p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->appendUnderlineGlyphs()Z

    move-result v1

    if-eqz v1, :cond_37

    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_37

    .line 1126
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->top:F

    iget v0, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_underlineWidth:F

    sub-float/2addr v2, v0

    iput v2, v1, Landroid/graphics/RectF;->top:F

    .line 1127
    iget v2, v1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v2, v0

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    :cond_37
    return-void
.end method

.method private isItalicPaint(Landroid/graphics/Paint;)Z
    .locals 2

    .line 182
    invoke-virtual {p1}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 186
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Typeface;->isItalic()Z

    move-result p0

    const/4 v1, 0x1

    if-eqz p0, :cond_1

    return v1

    .line 189
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSkewX()F

    move-result p0

    const/4 p1, 0x0

    cmpl-float p0, p0, p1

    if-eqz p0, :cond_2

    move v0, v1

    :cond_2
    return v0
.end method

.method private isSuspectableColorGlyph(Ljava/lang/String;II)Z
    .locals 4

    :goto_0
    const/4 p0, 0x1

    if-ge p2, p3, :cond_7

    .line 1304
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x200d

    if-eq v0, v1, :cond_6

    const/16 v1, 0x200c

    if-ne v0, v1, :cond_0

    goto :goto_1

    .line 1313
    :cond_0
    invoke-static {v0}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 1314
    invoke-static {v0}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Ljava/lang/Character;->isSpaceChar(C)Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_1
    return v2

    :cond_2
    add-int/lit8 v1, p3, -0x1

    if-lt p2, v1, :cond_3

    return v2

    :cond_3
    add-int/lit8 p2, p2, 0x1

    .line 1324
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 1325
    invoke-static {v1}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    .line 1328
    :cond_4
    invoke-static {v0, v1}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v0

    .line 1329
    invoke-static {v0}, Ljava/lang/Character;->isISOControl(I)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {v0}, Ljava/lang/Character;->isSpaceChar(I)Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_5
    return v2

    :cond_6
    :goto_1
    add-int/2addr p2, p0

    goto :goto_0

    :cond_7
    return p0
.end method

.method private layoutVertically(ZFZFFF)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p5

    move/from16 v3, p6

    .line 555
    new-instance v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;-><init>(Lcom/cdv/effect/text/NvAndroidTextLayout$1;)V

    const/4 v5, 0x0

    .line 556
    iput v5, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->width:F

    .line 557
    iput v5, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->height:F

    .line 558
    iput v5, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->currentLineHeight:F

    .line 559
    iput v5, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->glyphTopLine:F

    .line 560
    iput v2, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->lineRight:F

    const/4 v6, 0x0

    .line 561
    iput v6, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->currentGlyphCountInLine:I

    const/4 v7, 0x1

    .line 562
    iput-boolean v7, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->firstLine:Z

    if-eqz p1, :cond_0

    .line 566
    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v8

    goto :goto_0

    :cond_0
    const/high16 v8, 0x48000000    # 131072.0f

    .line 568
    :goto_0
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 569
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 571
    iget-object v11, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/ArrayList;

    .line 572
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_4

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    .line 573
    iget-boolean v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->decorativeGlyph:Z

    if-eqz v14, :cond_1

    goto :goto_2

    .line 577
    :cond_1
    iget-object v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget-object v15, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    iget v6, v15, Landroid/graphics/PointF;->x:F

    neg-float v6, v6

    iget v15, v15, Landroid/graphics/PointF;->y:F

    neg-float v15, v15

    invoke-virtual {v14, v6, v15}, Landroid/graphics/RectF;->offset(FF)V

    .line 579
    iget-object v6, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    if-eqz v6, :cond_2

    .line 580
    iget-object v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    iget v15, v14, Landroid/graphics/PointF;->x:F

    neg-float v15, v15

    iget v14, v14, Landroid/graphics/PointF;->y:F

    neg-float v14, v14

    invoke-virtual {v6, v15, v14}, Landroid/graphics/Path;->offset(FF)V

    .line 582
    :cond_2
    iget v6, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->glyphTopLine:F

    iget v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontAscent:F

    sub-float/2addr v6, v14

    if-eqz p1, :cond_3

    .line 583
    iget v14, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->currentGlyphCountInLine:I

    if-eqz v14, :cond_3

    .line 585
    iget-object v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v14, v6

    cmpl-float v14, v14, v8

    if-lez v14, :cond_3

    .line 586
    iget-object v6, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    invoke-virtual {v4, v10, v1, v6}, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->moveToNextLine(Ljava/util/ArrayList;FLandroid/graphics/Paint;)V

    .line 587
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 588
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 589
    iget v10, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->glyphTopLine:F

    iget v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontAscent:F

    sub-float/2addr v10, v14

    move/from16 v16, v10

    move-object v10, v6

    move/from16 v6, v16

    .line 593
    :cond_3
    iget-object v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v14, v6

    iput v14, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->currentLineHeight:F

    .line 597
    iget-object v14, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    iput v6, v14, Landroid/graphics/PointF;->y:F

    move/from16 v6, p2

    move/from16 v14, p3

    .line 600
    invoke-direct {v0, v13, v6, v14}, Lcom/cdv/effect/text/NvAndroidTextLayout;->calcGlyphAdvanceForVericalLayout(Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;FZ)F

    move-result v15

    .line 601
    iget v5, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->glyphTopLine:F

    add-float/2addr v5, v15

    iput v5, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->glyphTopLine:F

    .line 603
    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 604
    iget v5, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->currentGlyphCountInLine:I

    add-int/2addr v5, v7

    iput v5, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->currentGlyphCountInLine:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    goto :goto_2

    :cond_4
    move/from16 v6, p2

    move/from16 v14, p3

    .line 607
    iget-object v5, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    invoke-virtual {v4, v10, v1, v5}, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->moveToNextLine(Ljava/util/ArrayList;FLandroid/graphics/Paint;)V

    .line 608
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 609
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    goto/16 :goto_1

    .line 612
    :cond_5
    iput-object v9, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    .line 618
    iget v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_align:I

    and-int/lit8 v5, v1, 0x40

    const/high16 v6, 0x40000000    # 2.0f

    if-eqz v5, :cond_6

    .line 619
    iget v5, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->width:F

    sub-float/2addr v5, v2

    goto :goto_3

    :cond_6
    and-int/lit16 v5, v1, 0x80

    if-eqz v5, :cond_7

    .line 621
    iget v5, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->width:F

    sub-float/2addr v5, v2

    div-float/2addr v5, v6

    goto :goto_3

    :cond_7
    const/4 v5, 0x0

    :goto_3
    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_8

    .line 624
    iget v1, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->height:F

    sub-float v1, v3, v1

    goto :goto_4

    :cond_8
    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_9

    .line 626
    iget v1, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->height:F

    sub-float v1, v3, v1

    div-float/2addr v1, v6

    goto :goto_4

    :cond_9
    const/4 v1, 0x0

    .line 631
    :goto_4
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    .line 632
    iget-object v2, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Landroid/graphics/RectF;

    iput-object v2, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    .line 634
    iget-object v2, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v2, :cond_12

    .line 636
    iget-object v8, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    .line 639
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_a

    .line 640
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v7

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    iget-object v9, v9, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    goto :goto_6

    :cond_a
    const/4 v9, 0x0

    .line 643
    :goto_6
    iget v10, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_innerAlign:I

    and-int/lit8 v11, v10, 0x2

    if-eqz v11, :cond_b

    .line 644
    iget v10, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->height:F

    sub-float/2addr v10, v9

    :goto_7
    add-float/2addr v10, v1

    goto :goto_8

    :cond_b
    and-int/lit8 v10, v10, 0x4

    if-eqz v10, :cond_c

    .line 646
    iget v10, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->height:F

    sub-float/2addr v10, v9

    div-float/2addr v10, v6

    goto :goto_7

    :cond_c
    move v10, v1

    .line 648
    :goto_8
    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9}, Landroid/graphics/RectF;-><init>()V

    .line 649
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    .line 650
    new-instance v12, Landroid/graphics/RectF;

    iget-object v13, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->lineInfoArray:Ljava/util/ArrayList;

    .line 651
    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext$LineInfo;

    iget v13, v13, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext$LineInfo;->lineLeft:F

    iget-object v14, v11, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->top:F

    iget-object v15, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->lineInfoArray:Ljava/util/ArrayList;

    .line 653
    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext$LineInfo;

    iget v15, v15, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext$LineInfo;->lineRight:F

    iget-object v6, v11, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v12, v13, v14, v15, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 655
    invoke-virtual {v12, v5, v10}, Landroid/graphics/RectF;->offset(FF)V

    .line 657
    iget-object v6, v11, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    iget v13, v6, Landroid/graphics/PointF;->x:F

    add-float/2addr v13, v5

    iput v13, v6, Landroid/graphics/PointF;->x:F

    .line 658
    iget v13, v6, Landroid/graphics/PointF;->y:F

    add-float/2addr v13, v10

    iput v13, v6, Landroid/graphics/PointF;->y:F

    .line 659
    iget-object v6, v11, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    invoke-virtual {v6, v5, v10}, Landroid/graphics/RectF;->offset(FF)V

    .line 660
    iget-object v6, v11, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->glyphPath:Landroid/graphics/Path;

    if-eqz v6, :cond_d

    .line 661
    invoke-virtual {v6, v5, v10}, Landroid/graphics/Path;->offset(FF)V

    .line 663
    :cond_d
    invoke-virtual {v9}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_e

    .line 664
    invoke-virtual {v9, v12}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    goto :goto_a

    .line 666
    :cond_e
    invoke-virtual {v9, v12}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    :goto_a
    const/high16 v6, 0x40000000    # 2.0f

    goto :goto_9

    .line 669
    :cond_f
    invoke-virtual {v9}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_10

    .line 673
    iget-object v6, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->lineInfoArray:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext$LineInfo;

    iget v6, v6, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext$LineInfo;->lineLeft:F

    iput v6, v9, Landroid/graphics/RectF;->left:F

    .line 674
    iget-object v6, v4, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext;->lineInfoArray:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext$LineInfo;

    iget v6, v6, Lcom/cdv/effect/text/NvAndroidTextLayout$VerticalLayoutContext$LineInfo;->lineRight:F

    iput v6, v9, Landroid/graphics/RectF;->right:F

    const/4 v6, 0x0

    .line 675
    iput v6, v9, Landroid/graphics/RectF;->top:F

    const/high16 v8, 0x3f800000    # 1.0f

    .line 676
    iput v8, v9, Landroid/graphics/RectF;->bottom:F

    .line 677
    invoke-virtual {v9, v5, v10}, Landroid/graphics/RectF;->offset(FF)V

    goto :goto_b

    :cond_10
    const/4 v6, 0x0

    .line 680
    :goto_b
    iget-object v8, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aput-object v9, v8, v3

    .line 682
    iget-object v8, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_11

    .line 683
    iget-object v8, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    invoke-virtual {v8, v9}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    goto :goto_c

    .line 685
    :cond_11
    iget-object v8, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    invoke-virtual {v8, v9}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    :goto_c
    add-int/lit8 v3, v3, 0x1

    const/high16 v6, 0x40000000    # 2.0f

    goto/16 :goto_5

    .line 688
    :cond_12
    invoke-direct/range {p0 .. p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->appendUnderlineGlyphs()Z

    move-result v1

    if-eqz v1, :cond_13

    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_13

    .line 689
    iget-object v1, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget v0, v0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_underlineWidth:F

    sub-float/2addr v2, v0

    iput v2, v1, Landroid/graphics/RectF;->left:F

    .line 690
    iget v2, v1, Landroid/graphics/RectF;->right:F

    add-float/2addr v2, v0

    iput v2, v1, Landroid/graphics/RectF;->right:F

    :cond_13
    return-void
.end method

.method private mayHaveContextualForm(Ljava/lang/String;II)Z
    .locals 1

    :goto_0
    if-ge p2, p3, :cond_1

    .line 700
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x600

    if-lt p0, v0, :cond_0

    const/16 v0, 0x6ff

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private mayHaveDubiousLigature(C)Z
    .locals 3

    .line 803
    invoke-static {p1}, Ljava/lang/Character$UnicodeBlock;->of(C)Ljava/lang/Character$UnicodeBlock;

    move-result-object p0

    .line 806
    sget-object p1, Ljava/lang/Character$UnicodeBlock;->DEVANAGARI_EXTENDED:Ljava/lang/Character$UnicodeBlock;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p0, p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    move p1, v1

    .line 810
    :goto_0
    sget-object v2, Ljava/lang/Character$UnicodeBlock;->DEVANAGARI:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v2, :cond_2

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    return v1

    :cond_2
    :goto_1
    return v0
.end method

.method private prepareGlyphLines()V
    .locals 2

    .line 788
    :try_start_0
    invoke-direct {p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->internalPrepareGlyphLines()V

    const/4 v0, 0x0

    .line 789
    iput-object v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layout:Landroid/text/StaticLayout;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 791
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NvAndroidTextLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 792
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private setupSpansToText()V
    .locals 8

    .line 264
    iget-object v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_layoutSpanSegments:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    .line 267
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;

    .line 268
    iget-object v2, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->paint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    if-ne v2, v3, :cond_2

    goto :goto_0

    .line 271
    :cond_2
    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    iget-object v3, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_defaultPaint:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->getTextSize()F

    move-result v3

    cmpl-float v2, v2, v3

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    .line 272
    iget-object v2, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    float-to-int v2, v2

    const/4 v4, 0x1

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 273
    iget-object v4, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_text:Landroid/text/SpannableString;

    new-instance v5, Landroid/text/style/AbsoluteSizeSpan;

    invoke-direct {v5, v2}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    iget v2, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->start:I

    iget v6, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->end:I

    invoke-virtual {v4, v5, v2, v6, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 276
    :cond_3
    iget-object v2, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->typeface:Landroid/graphics/Typeface;

    if-eqz v2, :cond_1

    .line 277
    iget-object v2, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_text:Landroid/text/SpannableString;

    new-instance v4, Lcom/cdv/effect/text/NvAndroidTextLayout$CustomTypefaceSpan;

    iget-object v5, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->typeface:Landroid/graphics/Typeface;

    iget v6, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->weight:I

    iget v7, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->italic:I

    invoke-direct {v4, p0, v5, v6, v7}, Lcom/cdv/effect/text/NvAndroidTextLayout$CustomTypefaceSpan;-><init>(Lcom/cdv/effect/text/NvAndroidTextLayout;Landroid/graphics/Typeface;II)V

    iget v5, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->start:I

    iget v1, v1, Lcom/cdv/effect/text/NvAndroidTextLayout$LayoutSpanSegment;->end:I

    invoke-virtual {v2, v4, v5, v1, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_0

    :cond_4
    return-void
.end method


# virtual methods
.method public createLineInfoByteBuffer()Ljava/nio/ByteBuffer;
    .locals 8

    .line 349
    :try_start_0
    iget-object v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x4

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    add-int/lit8 v2, v2, 0x10

    add-int/2addr v2, v1

    .line 352
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/16 v4, 0x34

    mul-int/2addr v4, v3

    add-int/2addr v2, v4

    goto :goto_0

    .line 355
    :cond_0
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 356
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 357
    iget-object v1, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 358
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_5

    .line 360
    iget-object v4, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    aget-object v4, v4, v3

    .line 361
    iget v5, v4, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 362
    iget v5, v4, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 363
    iget v5, v4, Landroid/graphics/RectF;->right:F

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 364
    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 366
    iget-object v4, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    .line 367
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 368
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    .line 369
    iget-object v6, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 370
    iget-object v6, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->pos:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 371
    iget-object v6, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 372
    iget-object v6, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 373
    iget-object v6, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 374
    iget-object v6, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->bounding:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 375
    iget-boolean v6, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->colorGlyph:Z

    const/4 v7, 0x1

    if-eqz v6, :cond_1

    move v6, v7

    goto :goto_3

    :cond_1
    move v6, v2

    :goto_3
    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 376
    iget-boolean v6, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->noShape:Z

    if-eqz v6, :cond_2

    move v6, v7

    goto :goto_4

    :cond_2
    move v6, v2

    :goto_4
    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 377
    iget-boolean v6, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->decorativeGlyph:Z

    if-eqz v6, :cond_3

    goto :goto_5

    :cond_3
    move v7, v2

    :goto_5
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 378
    iget v6, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->startCharIdx:I

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 379
    iget-object v6, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->getTextSize()F

    move-result v6

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 380
    iget v6, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontAscent:F

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 381
    iget v5, v5, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;->fontDescent:F

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    :cond_5
    return-object v0

    :catch_0
    move-exception p0

    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NvAndroidTextLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getBoundingRect()Landroid/graphics/RectF;
    .locals 0

    .line 288
    invoke-direct {p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->prepareGlyphLines()V

    .line 289
    iget-object p0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_textBounding:Landroid/graphics/RectF;

    if-eqz p0, :cond_0

    return-object p0

    .line 292
    :cond_0
    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    return-object p0
.end method

.method public getBoundingRectAtLine(I)Landroid/graphics/RectF;
    .locals 1

    .line 306
    invoke-direct {p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->prepareGlyphLines()V

    if-ltz p1, :cond_1

    .line 307
    iget-object p0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLinesBounding:[Landroid/graphics/RectF;

    if-eqz p0, :cond_1

    array-length v0, p0

    if-ge p1, v0, :cond_1

    aget-object p0, p0, p1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    return-object p0

    .line 308
    :cond_1
    :goto_0
    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    return-object p0
.end method

.method public getGlyphCountInLine(I)I
    .locals 1

    .line 315
    invoke-direct {p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->prepareGlyphLines()V

    if-ltz p1, :cond_1

    .line 316
    iget-object v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 319
    :cond_0
    iget-object p0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public getGlyphInfo(II)Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;
    .locals 2

    .line 324
    invoke-direct {p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->prepareGlyphLines()V

    const/4 v0, 0x0

    if-ltz p1, :cond_2

    .line 325
    iget-object v1, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_2

    iget-object v1, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 328
    :cond_0
    iget-object p0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    if-ltz p2, :cond_2

    .line 329
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lt p2, p1, :cond_1

    goto :goto_0

    .line 332
    :cond_1
    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/cdv/effect/text/NvAndroidTextLayout$GlyphInfo;

    return-object p0

    :cond_2
    :goto_0
    return-object v0
.end method

.method public getLineCount()I
    .locals 0

    .line 297
    invoke-direct {p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->prepareGlyphLines()V

    .line 298
    iget-object p0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_glyphLines:Ljava/util/ArrayList;

    if-eqz p0, :cond_0

    .line 299
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getText()Landroid/text/SpannableString;
    .locals 0

    .line 283
    iget-object p0, p0, Lcom/cdv/effect/text/NvAndroidTextLayout;->m_text:Landroid/text/SpannableString;

    return-object p0
.end method

.method public prepareDrawText()Z
    .locals 0

    .line 395
    invoke-direct {p0}, Lcom/cdv/effect/text/NvAndroidTextLayout;->prepareGlyphLines()V

    const/4 p0, 0x1

    return p0
.end method
