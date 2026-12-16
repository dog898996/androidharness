.class final Lcom/defract/ShieldRuntime;
.super Ljava/lang/Object;
.source "ShieldRuntime.java"


# static fields
.field private static loaded:Z

.field private static signerObserved:Z


# direct methods
.method public static synthetic $r8$lambda$VZwi7HRygw6VbRkmSpTJWsa6Bec(I[BII)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/defract/ShieldRuntime;->recordArchive(I[BII)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static currentSigners(Landroid/content/pm/PackageInfo;)[Landroid/content/pm/Signature;
    .locals 3

    .line 99
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    return-object p0

    .line 100
    :cond_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    const/4 v0, 0x0

    if-nez p0, :cond_1

    return-object v0

    .line 102
    :cond_1
    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    return-object p0

    .line 103
    :cond_2
    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 104
    array-length v1, p0

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    .line 105
    new-array v1, v0, [Landroid/content/pm/Signature;

    array-length v2, p0

    sub-int/2addr v2, v0

    aget-object p0, p0, v2

    const/4 v0, 0x0

    aput-object p0, v1, v0

    return-object v1

    :cond_4
    :goto_0
    return-object v0
.end method

.method static fingerprint(Landroid/content/pm/Signature;)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 110
    :cond_0
    const/16 v0, 0x20

    new-array p0, v0, [B

    fill-array-data p0, :fpdata

    return-object p0

    :fpdata
    .array-data 1
        0xbc 0x8d 0xf0 0xdb 0x7d 0x44 0xf4 0xd5
        0x09 0x52 0xa9 0xf4 0x95 0xe1 0x2f 0x1d
        0x7d 0x70 0xbe 0xb9 0xb3 0x1c 0x14 0xac
        0x59 0x00 0xef 0x1a 0x13 0x52 0xa5 0x86
    .end array-data
.end method

.method private static native initialize(I[BIII[BIIIIJ)Z
.end method

.method private static initializeWithSigner(Landroid/content/Context;Z)Z
    .locals 22

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 53
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_2

    .line 54
    :try_start_1
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v5
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_1

    .line 55
    :try_start_2
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    .line 56
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1c

    if-lt v7, v8, :cond_0

    const/high16 v7, 0x8000000

    goto :goto_0

    :cond_0
    const/16 v7, 0x40

    :goto_0
    if-eqz v4, :cond_1

    .line 58
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v6, v4, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v6
    :try_end_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :cond_1
    move-object v6, v3

    :goto_1
    if-eqz v6, :cond_4

    .line 60
    :try_start_3
    invoke-static {v6, v5}, Lcom/defract/ShieldRuntime;->splitCount(Landroid/content/pm/PackageInfo;Landroid/content/pm/ApplicationInfo;)I

    move-result v7
    :try_end_3
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_3} :catch_3

    .line 61
    :try_start_4
    invoke-static {v6}, Lcom/defract/ShieldRuntime;->signingScheme(Landroid/content/pm/PackageInfo;)I

    move-result v8
    :try_end_4
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_4 .. :try_end_4} :catch_4

    .line 62
    :try_start_5
    invoke-static {v6}, Lcom/defract/ShieldRuntime;->signingHistory(Landroid/content/pm/PackageInfo;)I

    move-result v9
    :try_end_5
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5 .. :try_end_5} :catch_5

    .line 63
    :try_start_6
    invoke-static {v6}, Lcom/defract/ShieldRuntime;->currentSigners(Landroid/content/pm/PackageInfo;)[Landroid/content/pm/Signature;

    move-result-object v10

    if-nez v10, :cond_2

    const/4 v11, 0x0

    goto :goto_2

    .line 64
    :cond_2
    array-length v11, v10

    :goto_2
    const/4 v12, 0x1

    if-ne v11, v12, :cond_3

    .line 65
    aget-object v10, v10, v1

    invoke-static {v10}, Lcom/defract/ShieldRuntime;->fingerprint(Landroid/content/pm/Signature;)[B

    move-result-object v1
    :try_end_6
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_6 .. :try_end_6} :catch_6

    move v10, v9

    move v9, v7

    move-object v7, v1

    move v1, v11

    goto :goto_3

    :cond_3
    move v10, v9

    move v1, v11

    move v9, v7

    move-object v7, v3

    goto :goto_3

    :cond_4
    move-object v7, v3

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/4 v10, -0x1

    :goto_3
    move-object v11, v7

    move v12, v9

    move v14, v10

    move v10, v1

    goto :goto_6

    :catch_0
    move-object v6, v3

    goto :goto_5

    :catch_1
    move-object v5, v3

    goto :goto_4

    :catch_2
    move-object v4, v3

    move-object v5, v4

    :goto_4
    move-object v6, v5

    :catch_3
    :goto_5
    const/4 v7, -0x1

    :catch_4
    const/4 v8, 0x0

    :catch_5
    const/4 v9, -0x1

    :catch_6
    move-object v11, v3

    move v12, v7

    move v14, v9

    const/4 v10, 0x0

    :goto_6
    move v13, v8

    .line 72
    :try_start_7
    invoke-virtual {v0}, Landroid/content/Context;->getPackageCodePath()Ljava/lang/String;

    move-result-object v3
    :try_end_7
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_7

    :catch_7
    nop

    .line 76
    :goto_7
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-static {v4, v3, v5, v6, v1}, Lcom/defract/AppIdentity;->inspect(Ljava/lang/String;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageInfo;I)Lcom/defract/AppIdentity;

    move-result-object v1

    .line 77
    invoke-virtual {v1, v0, v5, v6}, Lcom/defract/AppIdentity;->inspectDataDirectory(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageInfo;)V

    .line 78
    invoke-static {v4}, Lcom/defract/AppIdentity;->fingerprint(Ljava/lang/String;)[B

    move-result-object v15

    iget v3, v1, Lcom/defract/AppIdentity;->compared:I

    iget v1, v1, Lcom/defract/AppIdentity;->different:I

    .line 80
    invoke-static/range {p0 .. p1}, Lcom/defract/UserProfile;->inspect(Landroid/content/Context;Z)I

    move-result v18

    invoke-static {v0, v4}, Lcom/defract/InstallSource;->inspect(Landroid/content/Context;Ljava/lang/String;)I

    move-result v19

    if-nez v5, :cond_5

    goto :goto_8

    .line 81
    :cond_5
    iget v2, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    :goto_8
    invoke-static {v0, v4, v2}, Lcom/defract/PreviousProcessExit;->inspect(Landroid/content/Context;Ljava/lang/String;I)J

    move-result-wide v20

    move/from16 v17, v1

    move/from16 v16, v3

    .line 78
    invoke-static/range {v10 .. v21}, Lcom/defract/ShieldRuntime;->initialize(I[BIII[BIIIIJ)Z

    move-result v0

    return v0
.end method

.method static load(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 24
    invoke-static {p0, v0}, Lcom/defract/ShieldRuntime;->load(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method static declared-synchronized load(Ljava/lang/String;Landroid/content/Context;)V
    .locals 14

    const-class v1, Lcom/defract/ShieldRuntime;

    monitor-enter v1

    .line 28
    :try_start_0
    sget-boolean v0, Lcom/defract/ShieldRuntime;->loaded:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    sget-boolean v2, Lcom/defract/ShieldRuntime;->signerObserved:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    :cond_0
    monitor-exit v1

    return-void

    :cond_1
    if-nez v0, :cond_2

    .line 29
    :try_start_1
    invoke-static {p0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    :cond_2
    const/4 p0, 0x1

    if-nez p1, :cond_3

    const/4 p1, 0x0

    .line 31
    invoke-static {p1, p0}, Lcom/defract/UserProfile;->inspect(Landroid/content/Context;Z)I

    move-result v10

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v2 .. v13}, Lcom/defract/ShieldRuntime;->initialize(I[BIII[BIIIIJ)Z

    goto :goto_0

    .line 33
    :cond_3
    sget-boolean v0, Lcom/defract/ShieldRuntime;->loaded:Z

    xor-int/2addr v0, p0

    invoke-static {p1, v0}, Lcom/defract/ShieldRuntime;->initializeWithSigner(Landroid/content/Context;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 34
    new-instance v0, Lcom/defract/ShieldRuntime$0;

    invoke-direct {v0}, Lcom/defract/ShieldRuntime$0;-><init>()V

    invoke-static {p1, v0}, Lcom/defract/ApkArchive;->start(Landroid/content/Context;Lcom/defract/ApkArchive$Observer;)V

    .line 36
    :cond_4
    sput-boolean p0, Lcom/defract/ShieldRuntime;->signerObserved:Z

    .line 38
    :goto_0
    sput-boolean p0, Lcom/defract/ShieldRuntime;->loaded:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 39
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private static native recordArchive(I[BII)V
.end method

.method static signingHistory(Landroid/content/pm/PackageInfo;)I
    .locals 2

    .line 119
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 120
    invoke-virtual {v0}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->hasPastSigningCertificates()Z

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, -0x1

    return p0
.end method

.method static signingScheme(Landroid/content/pm/PackageInfo;)I
    .locals 2

    .line 114
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz v0, :cond_0

    .line 115
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getSchemeVersion()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static splitCount(Landroid/content/pm/PackageInfo;Landroid/content/pm/ApplicationInfo;)I
    .locals 4

    .line 85
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    const/4 v1, -0x1

    if-eqz v0, :cond_6

    if-nez p1, :cond_0

    goto :goto_2

    .line 86
    :cond_0
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    .line 87
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    .line 88
    iget-object v2, p0, Landroid/content/pm/PackageInfo;->splitNames:[Ljava/lang/String;

    const/4 v3, 0x0

    if-nez v2, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    :cond_1
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->splitNames:[Ljava/lang/String;

    array-length p0, p0

    :goto_0
    if-nez p0, :cond_5

    if-eqz v0, :cond_2

    .line 91
    array-length p0, v0

    if-nez p0, :cond_3

    :cond_2
    if-eqz p1, :cond_4

    array-length p0, p1

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    return v1

    :cond_4
    :goto_1
    return v3

    :cond_5
    if-eqz v0, :cond_6

    .line 94
    array-length v2, v0

    if-ne v2, p0, :cond_6

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    return p0

    :cond_6
    :goto_2
    return v1
.end method