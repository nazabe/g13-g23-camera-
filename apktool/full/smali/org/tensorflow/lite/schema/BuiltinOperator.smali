.class public final Lorg/tensorflow/lite/schema/BuiltinOperator;
.super Ljava/lang/Object;
.source "BuiltinOperator.java"


# static fields
.field public static final ABS:B = 0x65t

.field public static final ADD:B = 0x0t

.field public static final ADD_N:B = 0x6at

.field public static final ARG_MAX:B = 0x38t

.field public static final ARG_MIN:B = 0x4ft

.field public static final AVERAGE_POOL_2D:B = 0x1t

.field public static final BATCH_MATMUL:B = 0x7et

.field public static final BATCH_TO_SPACE_ND:B = 0x25t

.field public static final BIDIRECTIONAL_SEQUENCE_LSTM:B = 0x34t

.field public static final BIDIRECTIONAL_SEQUENCE_RNN:B = 0x2et

.field public static final CALL:B = 0x1ft

.field public static final CAST:B = 0x35t

.field public static final CEIL:B = 0x68t

.field public static final CONCATENATION:B = 0x2t

.field public static final CONCAT_EMBEDDINGS:B = 0x1dt

.field public static final CONV_2D:B = 0x3t

.field public static final COS:B = 0x6ct

.field public static final CUSTOM:B = 0x20t

.field public static final DELEGATE:B = 0x33t

.field public static final DENSIFY:B = 0x7ct

.field public static final DEPTHWISE_CONV_2D:B = 0x4t

.field public static final DEPTH_TO_SPACE:B = 0x5t

.field public static final DEQUANTIZE:B = 0x6t

.field public static final DIV:B = 0x2at

.field public static final ELU:B = 0x6ft

.field public static final EMBEDDING_LOOKUP:B = 0x7t

.field public static final EMBEDDING_LOOKUP_SPARSE:B = 0x21t

.field public static final EQUAL:B = 0x47t

.field public static final EXP:B = 0x2ft

.field public static final EXPAND_DIMS:B = 0x46t

.field public static final FAKE_QUANT:B = 0x50t

.field public static final FILL:B = 0x5et

.field public static final FLOOR:B = 0x8t

.field public static final FLOOR_DIV:B = 0x5at

.field public static final FLOOR_MOD:B = 0x5ft

.field public static final FULLY_CONNECTED:B = 0x9t

.field public static final GATHER:B = 0x24t

.field public static final GATHER_ND:B = 0x6bt

.field public static final GREATER:B = 0x3dt

.field public static final GREATER_EQUAL:B = 0x3et

.field public static final HARD_SWISH:B = 0x75t

.field public static final HASHTABLE_LOOKUP:B = 0xat

.field public static final IF:B = 0x76t

.field public static final L2_NORMALIZATION:B = 0xbt

.field public static final L2_POOL_2D:B = 0xct

.field public static final LEAKY_RELU:B = 0x62t

.field public static final LESS:B = 0x3at

.field public static final LESS_EQUAL:B = 0x3ft

.field public static final LOCAL_RESPONSE_NORMALIZATION:B = 0xdt

.field public static final LOG:B = 0x49t

.field public static final LOGICAL_AND:B = 0x56t

.field public static final LOGICAL_NOT:B = 0x57t

.field public static final LOGICAL_OR:B = 0x54t

.field public static final LOGISTIC:B = 0xet

.field public static final LOG_SOFTMAX:B = 0x32t

.field public static final LSH_PROJECTION:B = 0xft

.field public static final LSTM:B = 0x10t

.field public static final MATRIX_DIAG:B = 0x71t

.field public static final MATRIX_SET_DIAG:B = 0x73t

.field public static final MAXIMUM:B = 0x37t

.field public static final MAX_POOL_2D:B = 0x11t

.field public static final MEAN:B = 0x28t

.field public static final MINIMUM:B = 0x39t

.field public static final MIRROR_PAD:B = 0x64t

.field public static final MUL:B = 0x12t

.field public static final NEG:B = 0x3bt

.field public static final NON_MAX_SUPPRESSION_V4:B = 0x78t

.field public static final NON_MAX_SUPPRESSION_V5:B = 0x79t

.field public static final NOT_EQUAL:B = 0x48t

.field public static final ONE_HOT:B = 0x55t

.field public static final PACK:B = 0x53t

.field public static final PAD:B = 0x22t

.field public static final PADV2:B = 0x3ct

.field public static final POW:B = 0x4et

.field public static final PRELU:B = 0x36t

.field public static final QUANTIZE:B = 0x72t

.field public static final RANGE:B = 0x60t

.field public static final RANK:B = 0x6et

.field public static final REDUCE_ANY:B = 0x5bt

.field public static final REDUCE_MAX:B = 0x52t

.field public static final REDUCE_MIN:B = 0x59t

.field public static final REDUCE_PROD:B = 0x51t

.field public static final RELU:B = 0x13t

.field public static final RELU6:B = 0x15t

.field public static final RELU_N1_TO_1:B = 0x14t

.field public static final RESHAPE:B = 0x16t

.field public static final RESIZE_BILINEAR:B = 0x17t

.field public static final RESIZE_NEAREST_NEIGHBOR:B = 0x61t

.field public static final REVERSE_SEQUENCE:B = 0x70t

.field public static final REVERSE_V2:B = 0x69t

.field public static final RNN:B = 0x18t

.field public static final ROUND:B = 0x74t

.field public static final RSQRT:B = 0x4ct

.field public static final SCATTER_ND:B = 0x7at

.field public static final SEGMENT_SUM:B = 0x7dt

.field public static final SELECT:B = 0x40t

.field public static final SELECT_V2:B = 0x7bt

.field public static final SHAPE:B = 0x4dt

.field public static final SIN:B = 0x42t

.field public static final SKIP_GRAM:B = 0x1et

.field public static final SLICE:B = 0x41t

.field public static final SOFTMAX:B = 0x19t

.field public static final SPACE_TO_BATCH_ND:B = 0x26t

.field public static final SPACE_TO_DEPTH:B = 0x1at

.field public static final SPARSE_TO_DENSE:B = 0x44t

.field public static final SPLIT:B = 0x31t

.field public static final SPLIT_V:B = 0x66t

.field public static final SQRT:B = 0x4bt

.field public static final SQUARE:B = 0x5ct

.field public static final SQUARED_DIFFERENCE:B = 0x63t

.field public static final SQUEEZE:B = 0x2bt

.field public static final STRIDED_SLICE:B = 0x2dt

.field public static final SUB:B = 0x29t

.field public static final SUM:B = 0x4at

.field public static final SVDF:B = 0x1bt

.field public static final TANH:B = 0x1ct

.field public static final TILE:B = 0x45t

.field public static final TOPK_V2:B = 0x30t

.field public static final TRANSPOSE:B = 0x27t

.field public static final TRANSPOSE_CONV:B = 0x43t

.field public static final UNIDIRECTIONAL_SEQUENCE_LSTM:B = 0x2ct

.field public static final UNIDIRECTIONAL_SEQUENCE_RNN:B = 0x23t

.field public static final UNIQUE:B = 0x67t

.field public static final UNPACK:B = 0x58t

.field public static final WHERE:B = 0x6dt

.field public static final WHILE:B = 0x77t

.field public static final ZEROS_LIKE:B = 0x5dt

.field public static final names:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 127

    const-string v0, "ADD"

    const-string v1, "AVERAGE_POOL_2D"

    const-string v2, "CONCATENATION"

    const-string v3, "CONV_2D"

    const-string v4, "DEPTHWISE_CONV_2D"

    const-string v5, "DEPTH_TO_SPACE"

    const-string v6, "DEQUANTIZE"

    const-string v7, "EMBEDDING_LOOKUP"

    const-string v8, "FLOOR"

    const-string v9, "FULLY_CONNECTED"

    const-string v10, "HASHTABLE_LOOKUP"

    const-string v11, "L2_NORMALIZATION"

    const-string v12, "L2_POOL_2D"

    const-string v13, "LOCAL_RESPONSE_NORMALIZATION"

    const-string v14, "LOGISTIC"

    const-string v15, "LSH_PROJECTION"

    const-string v16, "LSTM"

    const-string v17, "MAX_POOL_2D"

    const-string v18, "MUL"

    const-string v19, "RELU"

    const-string v20, "RELU_N1_TO_1"

    const-string v21, "RELU6"

    const-string v22, "RESHAPE"

    const-string v23, "RESIZE_BILINEAR"

    const-string v24, "RNN"

    const-string v25, "SOFTMAX"

    const-string v26, "SPACE_TO_DEPTH"

    const-string v27, "SVDF"

    const-string v28, "TANH"

    const-string v29, "CONCAT_EMBEDDINGS"

    const-string v30, "SKIP_GRAM"

    const-string v31, "CALL"

    const-string v32, "CUSTOM"

    const-string v33, "EMBEDDING_LOOKUP_SPARSE"

    const-string v34, "PAD"

    const-string v35, "UNIDIRECTIONAL_SEQUENCE_RNN"

    const-string v36, "GATHER"

    const-string v37, "BATCH_TO_SPACE_ND"

    const-string v38, "SPACE_TO_BATCH_ND"

    const-string v39, "TRANSPOSE"

    const-string v40, "MEAN"

    const-string v41, "SUB"

    const-string v42, "DIV"

    const-string v43, "SQUEEZE"

    const-string v44, "UNIDIRECTIONAL_SEQUENCE_LSTM"

    const-string v45, "STRIDED_SLICE"

    const-string v46, "BIDIRECTIONAL_SEQUENCE_RNN"

    const-string v47, "EXP"

    const-string v48, "TOPK_V2"

    const-string v49, "SPLIT"

    const-string v50, "LOG_SOFTMAX"

    const-string v51, "DELEGATE"

    const-string v52, "BIDIRECTIONAL_SEQUENCE_LSTM"

    const-string v53, "CAST"

    const-string v54, "PRELU"

    const-string v55, "MAXIMUM"

    const-string v56, "ARG_MAX"

    const-string v57, "MINIMUM"

    const-string v58, "LESS"

    const-string v59, "NEG"

    const-string v60, "PADV2"

    const-string v61, "GREATER"

    const-string v62, "GREATER_EQUAL"

    const-string v63, "LESS_EQUAL"

    const-string v64, "SELECT"

    const-string v65, "SLICE"

    const-string v66, "SIN"

    const-string v67, "TRANSPOSE_CONV"

    const-string v68, "SPARSE_TO_DENSE"

    const-string v69, "TILE"

    const-string v70, "EXPAND_DIMS"

    const-string v71, "EQUAL"

    const-string v72, "NOT_EQUAL"

    const-string v73, "LOG"

    const-string v74, "SUM"

    const-string v75, "SQRT"

    const-string v76, "RSQRT"

    const-string v77, "SHAPE"

    const-string v78, "POW"

    const-string v79, "ARG_MIN"

    const-string v80, "FAKE_QUANT"

    const-string v81, "REDUCE_PROD"

    const-string v82, "REDUCE_MAX"

    const-string v83, "PACK"

    const-string v84, "LOGICAL_OR"

    const-string v85, "ONE_HOT"

    const-string v86, "LOGICAL_AND"

    const-string v87, "LOGICAL_NOT"

    const-string v88, "UNPACK"

    const-string v89, "REDUCE_MIN"

    const-string v90, "FLOOR_DIV"

    const-string v91, "REDUCE_ANY"

    const-string v92, "SQUARE"

    const-string v93, "ZEROS_LIKE"

    const-string v94, "FILL"

    const-string v95, "FLOOR_MOD"

    const-string v96, "RANGE"

    const-string v97, "RESIZE_NEAREST_NEIGHBOR"

    const-string v98, "LEAKY_RELU"

    const-string v99, "SQUARED_DIFFERENCE"

    const-string v100, "MIRROR_PAD"

    const-string v101, "ABS"

    const-string v102, "SPLIT_V"

    const-string v103, "UNIQUE"

    const-string v104, "CEIL"

    const-string v105, "REVERSE_V2"

    const-string v106, "ADD_N"

    const-string v107, "GATHER_ND"

    const-string v108, "COS"

    const-string v109, "WHERE"

    const-string v110, "RANK"

    const-string v111, "ELU"

    const-string v112, "REVERSE_SEQUENCE"

    const-string v113, "MATRIX_DIAG"

    const-string v114, "QUANTIZE"

    const-string v115, "MATRIX_SET_DIAG"

    const-string v116, "ROUND"

    const-string v117, "HARD_SWISH"

    const-string v118, "IF"

    const-string v119, "WHILE"

    const-string v120, "NON_MAX_SUPPRESSION_V4"

    const-string v121, "NON_MAX_SUPPRESSION_V5"

    const-string v122, "SCATTER_ND"

    const-string v123, "SELECT_V2"

    const-string v124, "DENSIFY"

    const-string v125, "SEGMENT_SUM"

    const-string v126, "BATCH_MATMUL"

    .line 135
    filled-new-array/range {v0 .. v126}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/tensorflow/lite/schema/BuiltinOperator;->names:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static name(I)Ljava/lang/String;
    .locals 1

    .line 137
    sget-object v0, Lorg/tensorflow/lite/schema/BuiltinOperator;->names:[Ljava/lang/String;

    aget-object p0, v0, p0

    return-object p0
.end method
