Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75BC606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbzTEx6L
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrS85zDfz3btl;
	Tue, 29 Dec 2026 09:22:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496552;
	cv=none; b=akR+UjaHrzNyJtIb3sxKg81VgmAVC/Ll1+a4Wc8nfLtbjmRjh5rrVZTcFe9OP8htxnWr7TlzXhodmlo429pslQ4FsIljVUz0swmKFkplBHnY/H8CWf9L3nW6kRvTHoneoxEjItSvMUdm1uSZT7jyKq0dNduhyYn8S/SCZxKfcO59rJg7hk8Spa1JU12HhJX4hjkUPyGyhrzAxNihB/CgZ4RD1iEVQEPpBkPmwJemx97lOIJgBe/5xyPs4wXU7OmZHmQ5NhiLnt3Qg+dyfc87IOD3snyqC5wmT/22lko6WL590bZOkNjzckRXGOMeRMa+fYDBjq70PX0kds/wkLld8A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496552; c=relaxed/relaxed;
	bh=sQzZ4uU8hvlkppq7R9nVCunOBPh+bV2rto/19UQEuVU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Yfjn4CmSTnhCNqRMUGVI3Aw+aRwFcl1SjFtyV5Q9gYhrdV7lq9sE82+RI5zYIM5s2UXmOIyupZ0Ks760AxJ64W1cf8fMNo93IYuRa+sP4rWt/Q6ofSVZ9cTyA7lFrcnF16GiCYeJGu70M5akF+wXvWeF72AQnkE6GvtGHBNpCtJizdQu9ZGc8yMI+AczZfw0Y5HyF70eCoCPwVkeOry+VUE2sOqzo1cOk7LmVZTVc5NfQA1oXqgeKDuqXkIbTgJbaQNS5T9GDsxOEtQ6xjBKj+FtdAkM1Uywd5he74fIAVNdmMS1cIHofbnf6rxuZr3gDrOQiuQSLNTor5Pwntuv2Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbzTEx6L; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbzTEx6L;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRz6GCNz3bfR
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D21E2605CA;
	Mon, 28 Dec 2026 22:22:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3006C1F000DC;
	Mon, 28 Dec 2026 22:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496539;
	bh=sQzZ4uU8hvlkppq7R9nVCunOBPh+bV2rto/19UQEuVU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JbzTEx6LxrvrQ188e31gdqL61qbp/x8rKHv1TqC0pFm2eLsuBrQRXSmJuCujFOsQw
	 o7LzNu1I08/LFdqgDrTMZZQ6KKdILzHVJxdAXNyIH5VIa05YT6fEkfS+bnWCNYSNxK
	 q7HKOOpAxQI4iV8lTp1dk7rjN8APVV6cDWlXwCw7/1u9pBiD2OlqKMKC7Uv5MxgXwT
	 dn1UpCEg+xJjm28QnTIAbHUV+0HCQ+vtyEWS0eP7H46igqpjVuuxGRlWSXsUb6pWnX
	 j8VP+jP99L/aYhsF8tJ3f50IrbvPlk3ZbOA0RLjZPs0Yy/b1fZNKw3364E5yss1nnK
	 3oM5DV2SXhlEg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-s390@vger.kernel.org,
	=?UTF-8?q?Breno=20Leit=C3=A3o?= <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 12/40] lib/crypto: arm64/aes-ecb: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:15 -0800
Message-ID: <20261228222145.1157409-13-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the "ecb-aes-ce", "ecb-aes-neon", and "ecb-aes-neonbs"
crypto_skcipher algorithms with implementations of the AES-ECB library
hooks.  This simplifies the code and results in both the AES-ECB library
and crypto_skcipher being optimized rather than just crypto_skcipher.
It also fixes the longstanding issue where these optimizations were
disabled by default.

Key changes as part of fitting the code into lib/crypto/:

- To avoid bloating struct aes_enckey by 1.7 KiB on all arm64 CPUs for the
  NEON bit-sliced key format, convert the round keys on demand into
  dynamically allocated per-CPU buffers in 4 KiB chunks.  Converting and
  zeroizing the buffer once per 4 KiB chunk costs about as much as
  encrypting 1-3 AES blocks, which is roughly 1% overhead on large
  messages or 10-35% on 128-byte messages.  To avoid this overhead on
  short inputs (or if buffer allocation fails), fall back to plain NEON
  when fewer than 8 blocks remain.

- Widen 'blocks' from int to size_t in aes_ecb_{en,de}crypt() and
  aesbs_ecb_{en,de}crypt(), also fixing the AAPCS64 32-bit 'int blocks'
  bug in aesbs_ecb_{en,de}crypt().

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/crypto/aes-glue.c        |  57 ---------
 arch/arm64/crypto/aes-neonbs-glue.c |  53 --------
 crypto/aes.c                        |   3 +-
 include/crypto/aes.h                |  12 +-
 lib/crypto/aes.c                    |   3 +
 lib/crypto/arm64/aes-modes.S        |  26 ++--
 lib/crypto/arm64/aes-neonbs-core.S  |  20 +--
 lib/crypto/arm64/aes.h              | 181 ++++++++++++++++++++++++++--
 8 files changed, 205 insertions(+), 150 deletions(-)

diff --git a/arch/arm64/crypto/aes-glue.c b/arch/arm64/crypto/aes-glue.c
index 46a9cdfb88a6e..f54675080994e 100644
--- a/arch/arm64/crypto/aes-glue.c
+++ b/arch/arm64/crypto/aes-glue.c
@@ -23,8 +23,6 @@
 #define MODE			"ce"
 #define PRIO			300
 #define aes_expandkey		ce_aes_expandkey
-#define aes_ecb_encrypt		ce_aes_ecb_encrypt
-#define aes_ecb_decrypt		ce_aes_ecb_decrypt
 #define aes_cbc_encrypt		ce_aes_cbc_encrypt
 #define aes_cbc_decrypt		ce_aes_cbc_decrypt
 #define aes_cbc_cts_encrypt	ce_aes_cbc_cts_encrypt
@@ -37,8 +35,6 @@ MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS/XCTR using ARMv8 Crypto Extensions");
 #else
 #define MODE			"neon"
 #define PRIO			200
-#define aes_ecb_encrypt		neon_aes_ecb_encrypt
-#define aes_ecb_decrypt		neon_aes_ecb_decrypt
 #define aes_cbc_encrypt		neon_aes_cbc_encrypt
 #define aes_cbc_decrypt		neon_aes_cbc_decrypt
 #define aes_cbc_cts_encrypt	neon_aes_cbc_cts_encrypt
@@ -50,7 +46,6 @@ MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS/XCTR using ARMv8 Crypto Extensions");
 MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS/XCTR using ARMv8 NEON");
 #endif
 #if defined(USE_V8_CRYPTO_EXTENSIONS) || !IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
-MODULE_ALIAS_CRYPTO("ecb(aes)");
 MODULE_ALIAS_CRYPTO("cbc(aes)");
 MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
@@ -92,44 +87,6 @@ static int __maybe_unused xts_set_key(struct crypto_skcipher *tfm,
 	return ret;
 }
 
-static int __maybe_unused ecb_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err, rounds = 6 + ctx->key_length / 4;
-	struct skcipher_walk walk;
-	unsigned int blocks;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while ((blocks = (walk.nbytes / AES_BLOCK_SIZE))) {
-		scoped_ksimd()
-			aes_ecb_encrypt(walk.dst.virt.addr, walk.src.virt.addr,
-					ctx->key_enc, rounds, blocks);
-		err = skcipher_walk_done(&walk, walk.nbytes % AES_BLOCK_SIZE);
-	}
-	return err;
-}
-
-static int __maybe_unused ecb_decrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err, rounds = 6 + ctx->key_length / 4;
-	struct skcipher_walk walk;
-	unsigned int blocks;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while ((blocks = (walk.nbytes / AES_BLOCK_SIZE))) {
-		scoped_ksimd()
-			aes_ecb_decrypt(walk.dst.virt.addr, walk.src.virt.addr,
-					ctx->key_dec, rounds, blocks);
-		err = skcipher_walk_done(&walk, walk.nbytes % AES_BLOCK_SIZE);
-	}
-	return err;
-}
-
 static int cbc_encrypt_walk(struct skcipher_request *req,
 			    struct skcipher_walk *walk)
 {
@@ -526,20 +483,6 @@ static int __maybe_unused xts_decrypt(struct skcipher_request *req)
 
 static struct skcipher_alg aes_algs[] = { {
 #if defined(USE_V8_CRYPTO_EXTENSIONS) || !IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
-	.base = {
-		.cra_name		= "ecb(aes)",
-		.cra_driver_name	= "ecb-aes-" MODE,
-		.cra_priority		= PRIO,
-		.cra_blocksize		= AES_BLOCK_SIZE,
-		.cra_ctxsize		= sizeof(struct crypto_aes_ctx),
-		.cra_module		= THIS_MODULE,
-	},
-	.min_keysize	= AES_MIN_KEY_SIZE,
-	.max_keysize	= AES_MAX_KEY_SIZE,
-	.setkey		= skcipher_aes_setkey,
-	.encrypt	= ecb_encrypt,
-	.decrypt	= ecb_decrypt,
-}, {
 	.base = {
 		.cra_name		= "cbc(aes)",
 		.cra_driver_name	= "cbc-aes-" MODE,
diff --git a/arch/arm64/crypto/aes-neonbs-glue.c b/arch/arm64/crypto/aes-neonbs-glue.c
index 74fe14cd858b2..c1eb3ce8f2e32 100644
--- a/arch/arm64/crypto/aes-neonbs-glue.c
+++ b/arch/arm64/crypto/aes-neonbs-glue.c
@@ -20,7 +20,6 @@ MODULE_DESCRIPTION("Bit sliced AES using NEON instructions");
 MODULE_IMPORT_NS("CRYPTO_INTERNAL");
 MODULE_LICENSE("GPL v2");
 
-MODULE_ALIAS_CRYPTO("ecb(aes)");
 MODULE_ALIAS_CRYPTO("cbc(aes)");
 MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
@@ -65,44 +64,6 @@ static int aesbs_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 	return err;
 }
 
-static int __ecb_crypt(struct skcipher_request *req,
-		       void (*fn)(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks))
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct aesbs_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	int err;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while (walk.nbytes >= AES_BLOCK_SIZE) {
-		unsigned int blocks = walk.nbytes / AES_BLOCK_SIZE;
-
-		if (walk.nbytes < walk.total)
-			blocks = round_down(blocks,
-					    walk.stride / AES_BLOCK_SIZE);
-
-		scoped_ksimd()
-			fn(walk.dst.virt.addr, walk.src.virt.addr, ctx->rk,
-			   ctx->rounds, blocks);
-		err = skcipher_walk_done(&walk,
-					 walk.nbytes - blocks * AES_BLOCK_SIZE);
-	}
-
-	return err;
-}
-
-static int ecb_encrypt(struct skcipher_request *req)
-{
-	return __ecb_crypt(req, aesbs_ecb_encrypt);
-}
-
-static int ecb_decrypt(struct skcipher_request *req)
-{
-	return __ecb_crypt(req, aesbs_ecb_decrypt);
-}
-
 static int aesbs_cbc_ctr_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 			    unsigned int key_len)
 {
@@ -368,20 +329,6 @@ static int xts_decrypt(struct skcipher_request *req)
 }
 
 static struct skcipher_alg aes_algs[] = { {
-	.base.cra_name		= "ecb(aes)",
-	.base.cra_driver_name	= "ecb-aes-neonbs",
-	.base.cra_priority	= 250,
-	.base.cra_blocksize	= AES_BLOCK_SIZE,
-	.base.cra_ctxsize	= sizeof(struct aesbs_ctx),
-	.base.cra_module	= THIS_MODULE,
-
-	.min_keysize		= AES_MIN_KEY_SIZE,
-	.max_keysize		= AES_MAX_KEY_SIZE,
-	.walksize		= 8 * AES_BLOCK_SIZE,
-	.setkey			= aesbs_setkey,
-	.encrypt		= ecb_encrypt,
-	.decrypt		= ecb_decrypt,
-}, {
 	.base.cra_name		= "cbc(aes)",
 	.base.cra_driver_name	= "cbc-aes-neonbs",
 	.base.cra_priority	= 250,
diff --git a/crypto/aes.c b/crypto/aes.c
index 9eba49de873c2..ee9630b675342 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -631,7 +631,8 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "ecb(aes)",
 		.base.cra_driver_name = "ecb-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 0438ba3e1e6a2..582893c8c4357 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -199,9 +199,7 @@ static inline void aes_zeroize_ctx(struct crypto_aes_ctx *ctx)
 int ce_aes_expandkey(struct crypto_aes_ctx *ctx, const u8 *in_key,
 		     unsigned int key_len);
 asmlinkage void neon_aes_ecb_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				     int rounds, int blocks);
-asmlinkage void neon_aes_ecb_decrypt(u8 out[], u8 const in[], u32 const rk[],
-				     int rounds, int blocks);
+				     int rounds, size_t blocks);
 asmlinkage void neon_aes_cbc_encrypt(u8 out[], u8 const in[], u32 const rk[],
 				     int rounds, int blocks, u8 iv[]);
 asmlinkage void neon_aes_cbc_decrypt(u8 out[], u8 const in[], u32 const rk[],
@@ -224,10 +222,6 @@ asmlinkage void neon_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
 				     int rounds, int bytes, u32 const rk2[],
 				     u8 iv[], int first);
 
-asmlinkage void ce_aes_ecb_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks);
-asmlinkage void ce_aes_ecb_decrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks);
 asmlinkage void ce_aes_cbc_encrypt(u8 out[], u8 const in[], u32 const rk[],
 				   int rounds, int blocks, u8 iv[]);
 asmlinkage void ce_aes_cbc_decrypt(u8 out[], u8 const in[], u32 const rk[],
@@ -252,10 +246,6 @@ asmlinkage void ce_aes_mac_update(u8 const in[], u32 const rk[], int rounds,
 				  int enc_after);
 
 asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
-asmlinkage void aesbs_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks);
-asmlinkage void aesbs_ecb_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks);
 asmlinkage void aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[],
 				  int rounds, int blocks, u8 iv[]);
 asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
diff --git a/lib/crypto/aes.c b/lib/crypto/aes.c
index 50870703ce1c3..7941ed74a33e1 100644
--- a/lib/crypto/aes.c
+++ b/lib/crypto/aes.c
@@ -2276,6 +2276,9 @@ subsys_initcall(aes_mod_init);
 
 static void __exit aes_mod_exit(void)
 {
+#ifdef aes_mod_exit_arch
+	aes_mod_exit_arch();
+#endif
 }
 module_exit(aes_mod_exit);
 
diff --git a/lib/crypto/arm64/aes-modes.S b/lib/crypto/arm64/aes-modes.S
index 73816b357a352..0cae36d05075c 100644
--- a/lib/crypto/arm64/aes-modes.S
+++ b/lib/crypto/arm64/aes-modes.S
@@ -45,19 +45,21 @@ SYM_FUNC_END(aes_decrypt_block5x)
 #endif
 
 	/*
-	 * aes_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		   int blocks)
-	 * aes_ecb_decrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		   int blocks)
+	 * aes_ecb_encrypt(u8 out[], const u8 in[], const u32 rk[], int rounds,
+	 *		   size_t blocks)
+	 * aes_ecb_decrypt(u8 out[], const u8 in[], const u32 rk[], int rounds,
+	 *		   size_t blocks)
 	 */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB) || \
+    IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
 AES_FUNC_START(aes_ecb_encrypt)
 	frame_push	0
 
 	enc_prepare	w3, x2, x5
 
 .LecbencloopNx:
-	subs		w4, w4, #MAX_STRIDE
+	subs		x4, x4, #MAX_STRIDE
 	bmi		.Lecbenc1x
 	ld1		{v0.16b-v3.16b}, [x1], #64	/* get 4 pt blocks */
 ST4(	bl		aes_encrypt_block4x		)
@@ -67,27 +69,28 @@ ST5(	bl		aes_encrypt_block5x		)
 ST5(	st1		{v4.16b}, [x0], #16		)
 	b		.LecbencloopNx
 .Lecbenc1x:
-	adds		w4, w4, #MAX_STRIDE
+	adds		x4, x4, #MAX_STRIDE
 	beq		.Lecbencout
 .Lecbencloop:
 	ld1		{v0.16b}, [x1], #16		/* get next pt block */
 	encrypt_block	v0, w3, x2, x5, w6
 	st1		{v0.16b}, [x0], #16
-	subs		w4, w4, #1
+	subs		x4, x4, #1
 	bne		.Lecbencloop
 .Lecbencout:
 	frame_pop
 	ret
 AES_FUNC_END(aes_ecb_encrypt)
+#endif
 
-
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
 AES_FUNC_START(aes_ecb_decrypt)
 	frame_push	0
 
 	dec_prepare	w3, x2, x5
 
 .LecbdecloopNx:
-	subs		w4, w4, #MAX_STRIDE
+	subs		x4, x4, #MAX_STRIDE
 	bmi		.Lecbdec1x
 	ld1		{v0.16b-v3.16b}, [x1], #64	/* get 4 ct blocks */
 ST4(	bl		aes_decrypt_block4x		)
@@ -97,18 +100,19 @@ ST5(	bl		aes_decrypt_block5x		)
 ST5(	st1		{v4.16b}, [x0], #16		)
 	b		.LecbdecloopNx
 .Lecbdec1x:
-	adds		w4, w4, #MAX_STRIDE
+	adds		x4, x4, #MAX_STRIDE
 	beq		.Lecbdecout
 .Lecbdecloop:
 	ld1		{v0.16b}, [x1], #16		/* get next ct block */
 	decrypt_block	v0, w3, x2, x5, w6
 	st1		{v0.16b}, [x0], #16
-	subs		w4, w4, #1
+	subs		x4, x4, #1
 	bne		.Lecbdecloop
 .Lecbdecout:
 	frame_pop
 	ret
 AES_FUNC_END(aes_ecb_decrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_ECB */
 
 
 	/*
diff --git a/lib/crypto/arm64/aes-neonbs-core.S b/lib/crypto/arm64/aes-neonbs-core.S
index 9e2a95bb2a6ed..e63f73e75ac92 100644
--- a/lib/crypto/arm64/aes-neonbs-core.S
+++ b/lib/crypto/arm64/aes-neonbs-core.S
@@ -556,12 +556,14 @@ SYM_FUNC_START_LOCAL(aesbs_decrypt8)
 	ret
 SYM_FUNC_END(aesbs_decrypt8)
 
-#if IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
 	/*
-	 * aesbs_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		     int blocks)
-	 * aesbs_ecb_decrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		     int blocks)
+	 * aesbs_ecb_encrypt(u8 out[], const u8 in[], const u8 rk[], int rounds,
+	 *		     size_t blocks)
+	 * aesbs_ecb_decrypt(u8 out[], const u8 in[], const u8 rk[], int rounds,
+	 *		     size_t blocks)
+	 *
+	 * Requires blocks > 0.
 	 */
 	.macro		__ecb_crypt, do8, o0, o1, o2, o3, o4, o5, o6, o7
 	frame_push	5
@@ -574,7 +576,7 @@ SYM_FUNC_END(aesbs_decrypt8)
 
 99:	mov		x5, #1
 	lsl		x5, x5, x23
-	subs		w23, w23, #8
+	subs		x23, x23, #8
 	csel		x23, x23, xzr, pl
 	csel		x5, x5, xzr, mi
 
@@ -622,15 +624,15 @@ SYM_FUNC_END(aesbs_decrypt8)
 	.endm
 
 	.align		4
-SYM_TYPED_FUNC_START(aesbs_ecb_encrypt)
+SYM_FUNC_START(aesbs_ecb_encrypt)
 	__ecb_crypt	aesbs_encrypt8, v0, v1, v4, v6, v3, v7, v2, v5
 SYM_FUNC_END(aesbs_ecb_encrypt)
 
 	.align		4
-SYM_TYPED_FUNC_START(aesbs_ecb_decrypt)
+SYM_FUNC_START(aesbs_ecb_decrypt)
 	__ecb_crypt	aesbs_decrypt8, v0, v1, v6, v4, v2, v7, v3, v5
 SYM_FUNC_END(aesbs_ecb_decrypt)
-#endif /* CONFIG_CRYPTO_AES_ARM64_BS */
+#endif /* CONFIG_CRYPTO_LIB_AES_ECB */
 
 	/*
 	 * aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
diff --git a/lib/crypto/arm64/aes.h b/lib/crypto/arm64/aes.h
index 086cd150fbe8c..aca7c819e9ced 100644
--- a/lib/crypto/arm64/aes.h
+++ b/lib/crypto/arm64/aes.h
@@ -8,8 +8,13 @@
 
 #include <asm/neon.h>
 #include <asm/simd.h>
-#include <linux/unaligned.h>
+#include <linux/bottom_half.h>
 #include <linux/cpufeature.h>
+#include <linux/irqflags.h>
+#include <linux/percpu.h>
+#include <linux/preempt.h>
+#include <linux/sizes.h>
+#include <linux/unaligned.h>
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_neon);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_aes);
@@ -129,8 +134,6 @@ int ce_aes_expandkey(struct crypto_aes_ctx *ctx, const u8 *in_key,
 }
 EXPORT_SYMBOL(ce_aes_expandkey);
 
-EXPORT_SYMBOL_NS_GPL(neon_aes_ecb_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(neon_aes_ecb_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_cbc_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_cbc_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_cbc_cts_encrypt, "CRYPTO_INTERNAL");
@@ -140,8 +143,6 @@ EXPORT_SYMBOL_NS_GPL(neon_aes_xctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_xts_decrypt, "CRYPTO_INTERNAL");
 
-EXPORT_SYMBOL_NS_GPL(ce_aes_ecb_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_ecb_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_cts_encrypt, "CRYPTO_INTERNAL");
@@ -155,9 +156,8 @@ EXPORT_SYMBOL_NS_GPL(ce_aes_mac_update, "CRYPTO_INTERNAL");
 #endif
 
 #if IS_MODULE(CONFIG_CRYPTO_AES_ARM64_BS)
+EXPORT_SYMBOL_NS_GPL(neon_aes_ecb_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_convert_key, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_ecb_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_ecb_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_cbc_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_ctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_xts_encrypt, "CRYPTO_INTERNAL");
@@ -214,12 +214,177 @@ static bool aes_cbcmac_blocks_arch(u8 h[AES_BLOCK_SIZE],
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC_MACS */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
+/*
+ * The NEON bit-sliced format for AES keys is quite large, at 1.7 KiB per key.
+ * To avoid bloating the library's AES key structure on all arm64 CPUs (even
+ * ones with AES instructions), we translate the round keys to bit-sliced format
+ * in per-CPU buffers on demand during en/decryption.
+ *
+ * Tradeoff: For keys used multiple times per preparation, this slows down CPUs
+ * without AES instructions.  But it's not by much: converting and zeroizing the
+ * buffer costs only about as much as encrypting 1-3 AES blocks per 4 KiB chunk,
+ * which is about 1% for large messages or 10-35% for 128-byte messages.
+ * Chunking is used to mitigate the effects of disabling preemption.
+ */
+#define AESBS_KEY_SIZE (13 * (8 * AES_BLOCK_SIZE) + 2 * AES_BLOCK_SIZE)
+
+static __ro_after_init u8 __percpu *aesbs_key_buf;
+
+/*
+ * Acquire exclusive access to this CPU's bit-sliced key buffer by disabling
+ * preemption and softirqs.  Must be called outside scoped_ksimd() after
+ * checking that may_use_simd() is true.
+ *
+ * may_use_simd() returns false in hardirq and NMI contexts, so hardirqs and
+ * NMIs cannot re-enter SIMD paths and touch aesbs_key_buf.  On PREEMPT_RT,
+ * softirqs are threaded so preempt_disable() suffices and avoids the sleeping
+ * lock in local_bh_disable().  Otherwise, local_bh_disable() disables both
+ * preemption and softirqs, and is skipped if IRQs are already disabled (where
+ * local_bh_enable() would warn).
+ *
+ * Locking outside scoped_ksimd() ensures TIF_KERNEL_FPSTATE is already cleared
+ * when preemption or softirqs are re-enabled at 4 KiB chunk boundaries, so
+ * preempting or servicing a NEON-using softirq there doesn't needlessly save
+ * and restore dead NEON registers.
+ */
+static u8 *aesbs_lock_key_buf(void)
+{
+	if (IS_ENABLED(CONFIG_PREEMPT_RT))
+		preempt_disable();
+	else if (!irqs_disabled())
+		local_bh_disable();
+	return this_cpu_ptr(aesbs_key_buf);
+}
+
+static void aesbs_unlock_key_buf(u8 *bs_key)
+{
+	memzero_explicit(bs_key, AESBS_KEY_SIZE);
+	if (IS_ENABLED(CONFIG_PREEMPT_RT))
+		preempt_enable();
+	else if (!irqs_disabled())
+		local_bh_enable();
+}
+
+static void aesbs_init(void)
+{
+	aesbs_key_buf = __alloc_percpu(AESBS_KEY_SIZE, AES_BLOCK_SIZE);
+}
+
+static void aesbs_exit(void)
+{
+	free_percpu(aesbs_key_buf);
+}
+#else
+static inline void aesbs_init(void)
+{
+}
+static inline void aesbs_exit(void)
+{
+}
+#endif
+
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
+asmlinkage void ce_aes_ecb_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				   int rounds, size_t blocks);
+asmlinkage void ce_aes_ecb_decrypt(u8 out[], const u8 in[], const u32 rk[],
+				   int rounds, size_t blocks);
+asmlinkage void neon_aes_ecb_decrypt(u8 out[], const u8 in[], const u32 rk[],
+				     int rounds, size_t blocks);
+asmlinkage void aesbs_ecb_encrypt(u8 out[], const u8 in[], const u8 rk[],
+				  int rounds, size_t blocks);
+asmlinkage void aesbs_ecb_decrypt(u8 out[], const u8 in[], const u8 rk[],
+				  int rounds, size_t blocks);
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+static bool aes_ecb_crypt_arm64(u8 *dst, const u8 *src, size_t len,
+				aes_encrypt_arg key_arg, bool enc)
+{
+	const struct aes_enckey *key = key_arg.enc_key;
+	size_t blocks = len / AES_BLOCK_SIZE;
+
+	if (!static_branch_likely(&have_neon) || unlikely(!may_use_simd()))
+		return false;
+
+	if (static_branch_likely(&have_aes)) {
+		scoped_ksimd() {
+			if (enc)
+				ce_aes_ecb_encrypt(dst, src, key->k.rndkeys,
+						   key->nrounds, blocks);
+			else
+				ce_aes_ecb_decrypt(
+					dst, src,
+					key_arg.full_key->inv_k.inv_rndkeys,
+					key->nrounds, blocks);
+		}
+	} else {
+		while (aesbs_key_buf && blocks >= 8) {
+			size_t n = min(blocks, SZ_4K / AES_BLOCK_SIZE);
+			u8 *bs_key = aesbs_lock_key_buf();
+
+			scoped_ksimd() {
+				aesbs_convert_key(bs_key, key->k.rndkeys,
+						  key->nrounds);
+				if (enc)
+					aesbs_ecb_encrypt(dst, src, bs_key,
+							  key->nrounds, n);
+				else
+					aesbs_ecb_decrypt(dst, src, bs_key,
+							  key->nrounds, n);
+			}
+			aesbs_unlock_key_buf(bs_key);
+
+			dst += n * AES_BLOCK_SIZE;
+			src += n * AES_BLOCK_SIZE;
+			blocks -= n;
+		}
+		if (blocks) {
+			scoped_ksimd() {
+				if (enc)
+					neon_aes_ecb_encrypt(dst, src,
+							     key->k.rndkeys,
+							     key->nrounds,
+							     blocks);
+				else
+					neon_aes_ecb_decrypt(
+						dst, src,
+						key_arg.full_key->inv_k.inv_rndkeys,
+						key->nrounds, blocks);
+			}
+		}
+	}
+	return true;
+}
+
+#define aes_ecb_encrypt_arch aes_ecb_encrypt_arch
+static bool aes_ecb_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 const struct aes_enckey *key)
+{
+	return aes_ecb_crypt_arm64(dst, src, len, key, true);
+}
+
+#define aes_ecb_decrypt_arch aes_ecb_decrypt_arch
+static bool aes_ecb_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 const struct aes_key *key)
+{
+	return aes_ecb_crypt_arm64(dst, src, len, key, false);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_ECB */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
 	if (cpu_have_named_feature(ASIMD)) {
-		static_branch_enable(&have_neon);
 		if (cpu_have_named_feature(AES))
 			static_branch_enable(&have_aes);
+		else
+			aesbs_init();
+		static_branch_enable(&have_neon);
 	}
 }
+
+#define aes_mod_exit_arch aes_mod_exit_arch
+static void aes_mod_exit_arch(void)
+{
+	aesbs_exit();
+}
-- 
2.98.0


