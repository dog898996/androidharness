.class final Lcom/defract/PackageIdentity;
.super Ljava/lang/Object;
.source "PackageIdentity.java"


# static fields
.field static final APPROVED:I = 0x3

.field static final NAME_MISMATCH:I = 0x4

.field static final NO_POLICY:I = 0x2

.field static final NO_SIGNERS:I = 0x5

.field static final SIGNER_MISMATCH:I = 0x6


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static currentSigners(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Landroid/content/pm/Signature;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    .line 71
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_0

    const/16 v0, 0x40

    .line 72
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    return-object p0

    :cond_0
    const/high16 v0, 0x8000000

    .line 74
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-nez p0, :cond_1

    const/4 p0, 0x0

    return-object p0

    .line 76
    :cond_1
    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    return-object p0
.end method

.method private static hex([B)Ljava/lang/String;
    .locals 6

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 82
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    and-int/lit16 v4, v3, 0xff

    shr-int/lit8 v4, v4, 0x4

    .line 83
    const-string v5, "0123456789abcdef"

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    .line 84
    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 86
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static inspect(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Landroid/content/pm/SigningInfo;ZLjava/lang/String;[Ljava/lang/String;)I
    .locals 7

    .line 25
    array-length v0, p6

    if-nez v0, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_0
    const/4 v0, 0x5

    .line 27
    :try_start_0
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 28
    invoke-static {p5}, Lcom/defract/PackageIdentity;->unhex(Ljava/lang/String;)[B

    move-result-object p5

    .line 29
    invoke-virtual {v1, p5}, Ljava/security/MessageDigest;->update([B)V

    const/4 v2, 0x0

    .line 30
    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->update(B)V

    .line 31
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p2

    .line 32
    invoke-static {p2}, Lcom/defract/PackageIdentity;->hex([B)Ljava/lang/String;

    move-result-object v3

    .line 34
    array-length v4, p6

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_c

    aget-object v6, p6, v5

    .line 35
    invoke-virtual {v6, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    if-eqz p4, :cond_1

    .line 42
    invoke-static {p0, p1}, Lcom/defract/PackageIdentity;->currentSigners(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Landroid/content/pm/Signature;

    move-result-object p0

    goto :goto_1

    :cond_1
    if-nez p3, :cond_2

    const/4 p0, 0x0

    goto :goto_1

    .line 43
    :cond_2
    invoke-virtual {p3}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    :goto_1
    if-eqz p0, :cond_a

    .line 44
    array-length p1, p0

    if-nez p1, :cond_3

    goto :goto_5

    .line 45
    :cond_3
    array-length p1, p0

    const/16 p3, 0x8

    const/4 p4, 0x6

    if-le p1, p3, :cond_4

    return p4

    .line 46
    :cond_4
    array-length p1, p0

    new-array p3, p1, [Ljava/lang/String;

    const/4 v4, 0x0

    .line 47
    :goto_2
    array-length v5, p0

    if-ge v4, v5, :cond_6

    .line 48
    aget-object v5, p0, v4

    invoke-static {v5}, Lcom/defract/ShieldRuntime;->fingerprint(Landroid/content/pm/Signature;)[B

    move-result-object v5

    if-nez v5, :cond_5

    return v0

    .line 50
    :cond_5
    invoke-static {v5}, Lcom/defract/PackageIdentity;->hex([B)Ljava/lang/String;

    move-result-object v5

    aput-object v5, p3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 52
    :cond_6
    invoke-static {p3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 53
    invoke-virtual {v1, p5}, Ljava/security/MessageDigest;->update([B)V

    const/4 p0, 0x1

    .line 54
    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->update(B)V

    .line 55
    invoke-virtual {v1, p2}, Ljava/security/MessageDigest;->update([B)V

    const/4 p0, 0x0

    :goto_3
    if-ge p0, p1, :cond_7

    .line 56
    aget-object p2, p3, p0

    invoke-static {p2}, Lcom/defract/PackageIdentity;->unhex(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/security/MessageDigest;->update([B)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_3

    .line 57
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    invoke-static {p1}, Lcom/defract/PackageIdentity;->hex([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 58
    array-length p1, p6

    :goto_4
    if-ge v2, p1, :cond_9

    aget-object p2, p6, v2

    .line 59
    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p2, :cond_8

    const/4 p0, 0x3

    return p0

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_9
    return p4

    :cond_a
    :goto_5
    return v0

    :cond_b
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_c
    const/4 p0, 0x4

    return p0

    :catch_0
    return v0
.end method

.method private static unhex(Ljava/lang/String;)[B
    .locals 6

    .line 90
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v3, v2, 0x2

    .line 92
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    add-int/lit8 v3, v3, 0x1

    .line 93
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3, v5}, Ljava/lang/Character;->digit(CI)I

    move-result v3

    shl-int/lit8 v4, v4, 0x4

    or-int/2addr v3, v4

    int-to-byte v3, v3

    .line 94
    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method