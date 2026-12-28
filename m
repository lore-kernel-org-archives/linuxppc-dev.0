Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468D2606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSCnjes7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSN01QWz3c8G;
	Tue, 29 Dec 2026 09:22:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496563;
	cv=none; b=hYPcbknAHkBMOq4PYXJm5d665z7/7XDWy0Ru5IRVdbriCK41fdwHwcZQyZ3wrMSdH6WoqixTxek1GHE2kL5UzBNnjyEcPTzShLtmoKDaOOBunl/EWAAgEmIocyCv1PxpN8cf8RGwwsUrFug/yf0fV5Gol43kmboVwxBLf1gxoub2sCLh65Gv4ZDkifv8oyHQKFcmuHrfxknoLyvISa5Sb+uW2CtH8AvYlwNSKB4WbVyTOfSpyGo5aN1a/9OttW3j+uccvy5OAhZ0N0JyAMKRX2LSXa0F/srqNgBn/LShYm06mvq06B6DDAxI25VX374F+VF7gdZNqbTUTc9bepUX1A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496563; c=relaxed/relaxed;
	bh=ieyCG+jDRjhx2FU+w5b8FZyRULfjSn26HUEDvrjY6wY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DeYkNrBA+AJJN1lb5ZG6wJtMo0JI7CYGOvjiaKJb4Y/541TG8VEPFdrBsQTd/3e82hSBOyaRA3R7qqLYPOsjAjjQauhC1+zSzE8XY6ddwmlSQaFGzZZasvYzGE8285bzAcAkZFLqcxImSgS7wEf5ExLvI6j0iLI3XqQIKWhT732TskkOOOPEubqGARYqnHVF+P5KUwYBmH0tB+6Rz7pxaYSWjU7VxEtizEFn2n+nRVDfEetIeeyIP0azy3FqnYyhaCNZfF0u8aX2pELCCVRT8xvLT1SlwFWbE858tHADJrQAaxfEEpWyc5ArTmxpufgsoQDmg9R/bjgJVFW62f2eyQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSCnjes7; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSCnjes7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS20Lx3z3bkb
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4DE84408B4;
	Mon, 28 Dec 2026 22:22:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C92AC1F000D9;
	Mon, 28 Dec 2026 22:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496544;
	bh=ieyCG+jDRjhx2FU+w5b8FZyRULfjSn26HUEDvrjY6wY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lSCnjes7kmzmY7yLMtPyPhIQKmhq6u/3Itz4LP8/i1nonsEex7614K5N/j3bg4v2f
	 cJdP+kZyhqFax7xcG6/JZCStOCQjytDu5cR80oth16w5idusxDpGc79+bl9310IH3Q
	 L0GwymOIh3LAx2sJgYjX/IwN9lp1Vobd3AQfxU7dWKVcMfn76zZwEGZNjsEmO7P6MR
	 2R4LrjsUdP8vbomwzZjcQV7gEP76i/dXDCvd2ZARCfjnqcF3/kPs9YaJUIaRDePZy7
	 IpElNu7mf4MCI04a/h/XGMZ3jbCKYajCtU8Yuf6Sjx9vo7AqASXxkdwAOfROYji0Ww
	 snuOCrlRK6mUg==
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
Subject: [PATCH 21/40] lib/crypto: arm/aes-ecb: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:24 -0800
Message-ID: <20261228222145.1157409-22-ebiggers@kernel.org>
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

Replace the "ecb-aes-ce" and "ecb-aes-neonbs" crypto_skcipher algorithms
with implementations of the AES-ECB library hooks.  This simplifies the
code and results in both the AES-ECB library and crypto_skcipher being
optimized rather than just crypto_skcipher.  It also fixes the
longstanding issue where these optimizations were disabled by default.

Key changes as part of fitting the code into lib/crypto/:

- Process inputs in 4 KiB chunks to limit preemption-disabled latency.
  Previously it relied on skcipher_walk's undocumented behavior of
  handing back at most PAGE_SIZE per step.

- To avoid bloating struct aes_enckey by 1.7 KiB on all ARM CPUs for the
  NEON bit-sliced key format, convert the round keys on demand into
  dynamically allocated per-CPU buffers.  Converting and zeroizing the
  buffer once per 4 KiB chunk costs about as much as encrypting 1-3 AES
  blocks, which is roughly 1% overhead on large messages or 10-35% on
  128-byte messages.  Because 32-bit ARM has no non-bitsliced NEON AES
  implementation, bit-sliced NEON is still used for shorter inputs
  rather than falling back to table-based scalar AES.

- Relax the :256 alignment specifiers in aes-neonbs-core.S to :128 so
  the 16-byte-aligned per-CPU buffer is sufficient.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm/crypto/aes-ce-glue.c     |  53 ----------
 arch/arm/crypto/aes-neonbs-glue.c |  54 ----------
 crypto/aes.c                      |   3 +-
 include/crypto/aes.h              |   8 --
 lib/crypto/arm/aes-ce-core.S      |   2 +
 lib/crypto/arm/aes-neonbs-core.S  |  26 ++---
 lib/crypto/arm/aes.h              | 160 ++++++++++++++++++++++++++++--
 7 files changed, 172 insertions(+), 134 deletions(-)

diff --git a/arch/arm/crypto/aes-ce-glue.c b/arch/arm/crypto/aes-ce-glue.c
index d526bea896826..bfb0dd72441c5 100644
--- a/arch/arm/crypto/aes-ce-glue.c
+++ b/arch/arm/crypto/aes-ce-glue.c
@@ -135,46 +135,6 @@ static int xts_set_key(struct crypto_skcipher *tfm, const u8 *in_key,
 	return ret;
 }
 
-static int ecb_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int blocks;
-	int err;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while ((blocks = (walk.nbytes / AES_BLOCK_SIZE))) {
-		kernel_neon_begin();
-		ce_aes_ecb_encrypt(walk.dst.virt.addr, walk.src.virt.addr,
-				   ctx->key_enc, num_rounds(ctx), blocks);
-		kernel_neon_end();
-		err = skcipher_walk_done(&walk, walk.nbytes % AES_BLOCK_SIZE);
-	}
-	return err;
-}
-
-static int ecb_decrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int blocks;
-	int err;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while ((blocks = (walk.nbytes / AES_BLOCK_SIZE))) {
-		kernel_neon_begin();
-		ce_aes_ecb_decrypt(walk.dst.virt.addr, walk.src.virt.addr,
-				   ctx->key_dec, num_rounds(ctx), blocks);
-		kernel_neon_end();
-		err = skcipher_walk_done(&walk, walk.nbytes % AES_BLOCK_SIZE);
-	}
-	return err;
-}
-
 static int cbc_encrypt_walk(struct skcipher_request *req,
 			    struct skcipher_walk *walk)
 {
@@ -534,19 +494,6 @@ static int xts_decrypt(struct skcipher_request *req)
 }
 
 static struct skcipher_alg aes_algs[] = { {
-	.base.cra_name		= "ecb(aes)",
-	.base.cra_driver_name	= "ecb-aes-ce",
-	.base.cra_priority	= 300,
-	.base.cra_blocksize	= AES_BLOCK_SIZE,
-	.base.cra_ctxsize	= sizeof(struct crypto_aes_ctx),
-	.base.cra_module	= THIS_MODULE,
-
-	.min_keysize		= AES_MIN_KEY_SIZE,
-	.max_keysize		= AES_MAX_KEY_SIZE,
-	.setkey			= ce_aes_setkey,
-	.encrypt		= ecb_encrypt,
-	.decrypt		= ecb_decrypt,
-}, {
 	.base.cra_name		= "cbc(aes)",
 	.base.cra_driver_name	= "cbc-aes-ce",
 	.base.cra_priority	= 300,
diff --git a/arch/arm/crypto/aes-neonbs-glue.c b/arch/arm/crypto/aes-neonbs-glue.c
index 120cba0baf649..37269c281625a 100644
--- a/arch/arm/crypto/aes-neonbs-glue.c
+++ b/arch/arm/crypto/aes-neonbs-glue.c
@@ -18,7 +18,6 @@ MODULE_DESCRIPTION("Bit sliced AES using NEON instructions");
 MODULE_LICENSE("GPL v2");
 MODULE_IMPORT_NS("CRYPTO_INTERNAL");
 
-MODULE_ALIAS_CRYPTO("ecb(aes)");
 MODULE_ALIAS_CRYPTO("cbc(aes)");
 MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
@@ -59,45 +58,6 @@ static int aesbs_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 	return 0;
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
-		kernel_neon_begin();
-		fn(walk.dst.virt.addr, walk.src.virt.addr, ctx->rk,
-		   ctx->rounds, blocks);
-		kernel_neon_end();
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
 static int aesbs_cbc_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 			    unsigned int key_len)
 {
@@ -319,20 +279,6 @@ static int xts_decrypt(struct skcipher_request *req)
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
index 6acce3c3cd201..6f420219e3a88 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -631,7 +631,8 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "ecb(aes)",
 		.base.cra_driver_name = "ecb-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
+				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 20ba352801326..4ffa31701b5cb 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -198,10 +198,6 @@ static inline void aes_zeroize_ctx(struct crypto_aes_ctx *ctx)
 #if defined(CONFIG_ARM) && defined(CONFIG_KERNEL_MODE_NEON)
 asmlinkage u32 ce_aes_sub(u32 input);
 asmlinkage void ce_aes_invert(void *dst, const void *src);
-asmlinkage void ce_aes_ecb_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks);
-asmlinkage void ce_aes_ecb_decrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks);
 asmlinkage void ce_aes_cbc_encrypt(u8 out[], u8 const in[], u32 const rk[],
 				   int rounds, int blocks, u8 iv[]);
 asmlinkage void ce_aes_cbc_decrypt(u8 out[], u8 const in[], u32 const rk[],
@@ -219,10 +215,6 @@ asmlinkage void ce_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
 				   int rounds, int bytes, u8 iv[],
 				   u32 const rk2[], int first);
 asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
-asmlinkage void aesbs_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks);
-asmlinkage void aesbs_ecb_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks);
 asmlinkage void aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[],
 				  int rounds, int blocks, u8 iv[]);
 asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
diff --git a/lib/crypto/arm/aes-ce-core.S b/lib/crypto/arm/aes-ce-core.S
index bfe45231eb383..ddf9d0cfbf8f6 100644
--- a/lib/crypto/arm/aes-ce-core.S
+++ b/lib/crypto/arm/aes-ce-core.S
@@ -189,6 +189,7 @@ ENTRY(ce_aes_decrypt)
 	pop		{r3, pc}
 ENDPROC(ce_aes_decrypt)
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
 	/*
 	 * aes_ecb_encrypt(u8 out[], u8 const in[], u32 const rk[], int rounds,
 	 *		   int blocks)
@@ -246,6 +247,7 @@ ENTRY(ce_aes_ecb_decrypt)
 .Lecbdecout:
 	pop		{r4, pc}
 ENDPROC(ce_aes_ecb_decrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_ECB */
 
 	/*
 	 * aes_cbc_encrypt(u8 out[], u8 const in[], u32 const rk[], int rounds,
diff --git a/lib/crypto/arm/aes-neonbs-core.S b/lib/crypto/arm/aes-neonbs-core.S
index 7b61032f29fad..df4979d898329 100644
--- a/lib/crypto/arm/aes-neonbs-core.S
+++ b/lib/crypto/arm/aes-neonbs-core.S
@@ -259,18 +259,18 @@
 
 	.macro		shift_rows, x0, x1, x2, x3, x4, x5, x6, x7, \
 				    t0, t1, t2, t3, mask
-	vld1.8		{\t0-\t1}, [bskey, :256]!
+	vld1.8		{\t0-\t1}, [bskey, :128]!
 	veor		\t0, \t0, \x0
-	vld1.8		{\t2-\t3}, [bskey, :256]!
+	vld1.8		{\t2-\t3}, [bskey, :128]!
 	veor		\t1, \t1, \x1
 	__tbl		\x0, \t0, \mask
 	veor		\t2, \t2, \x2
 	__tbl		\x1, \t1, \mask
-	vld1.8		{\t0-\t1}, [bskey, :256]!
+	vld1.8		{\t0-\t1}, [bskey, :128]!
 	veor		\t3, \t3, \x3
 	__tbl		\x2, \t2, \mask
 	__tbl		\x3, \t3, \mask
-	vld1.8		{\t2-\t3}, [bskey, :256]!
+	vld1.8		{\t2-\t3}, [bskey, :128]!
 	veor		\t0, \t0, \x4
 	veor		\t1, \t1, \x5
 	__tbl		\x4, \t0, \mask
@@ -351,13 +351,13 @@
 
 	.macro		inv_mix_cols, x0, x1, x2, x3, x4, x5, x6, x7, \
 				      t0, t1, t2, t3, t4, t5, t6, t7
-	vld1.8		{\t0-\t1}, [bskey, :256]!
+	vld1.8		{\t0-\t1}, [bskey, :128]!
 	veor		\x0, \x0, \t0
-	vld1.8		{\t2-\t3}, [bskey, :256]!
+	vld1.8		{\t2-\t3}, [bskey, :128]!
 	veor		\x1, \x1, \t1
-	vld1.8		{\t4-\t5}, [bskey, :256]!
+	vld1.8		{\t4-\t5}, [bskey, :128]!
 	veor		\x2, \x2, \t2
-	vld1.8		{\t6-\t7}, [bskey, :256]
+	vld1.8		{\t6-\t7}, [bskey, :128]
 	sub		bskey, bskey, #224
 	veor		\x3, \x3, \t3
 	veor		\x4, \x4, \t4
@@ -466,10 +466,10 @@ ENTRY(aesbs_convert_key)
 	vmvn		q6, q6
 
 	subs		r2, r2, #1
-	vst1.8		{q0-q1}, [r0, :256]!
-	vst1.8		{q2-q3}, [r0, :256]!
-	vst1.8		{q4-q5}, [r0, :256]!
-	vst1.8		{q6-q7}, [r0, :256]!
+	vst1.8		{q0-q1}, [r0, :128]!
+	vst1.8		{q2-q3}, [r0, :128]!
+	vst1.8		{q4-q5}, [r0, :128]!
+	vst1.8		{q6-q7}, [r0, :128]!
 	bne		.Lkey_loop
 
 	vmov.i8		q7, #0x63		// compose .L63
@@ -614,6 +614,7 @@ ISRM0:	.quad		0x01040b0e0205080f, 0x0306090c00070a0d
 	bx		lr
 ENDPROC(aesbs_decrypt8)
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
 	/*
 	 * aesbs_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
 	 *		     int blocks)
@@ -673,6 +674,7 @@ ENDPROC(aesbs_ecb_encrypt)
 ENTRY(aesbs_ecb_decrypt)
 	__ecb_crypt	aesbs_decrypt8, q0, q1, q6, q4, q2, q7, q3, q5
 ENDPROC(aesbs_ecb_decrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_ECB */
 
 	/*
 	 * aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[],
diff --git a/lib/crypto/arm/aes.h b/lib/crypto/arm/aes.h
index e0c780f301a30..a7299acf4e27c 100644
--- a/lib/crypto/arm/aes.h
+++ b/lib/crypto/arm/aes.h
@@ -19,8 +19,6 @@ asmlinkage void __aes_arm_decrypt(const u32 inv_rk[], int rounds,
 #if IS_MODULE(CONFIG_CRYPTO_AES_ARM_CE)
 EXPORT_SYMBOL_NS_GPL(ce_aes_sub, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_invert, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_ecb_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_ecb_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_cts_encrypt, "CRYPTO_INTERNAL");
@@ -31,8 +29,6 @@ EXPORT_SYMBOL_NS_GPL(ce_aes_xts_decrypt, "CRYPTO_INTERNAL");
 #endif
 #if IS_MODULE(CONFIG_CRYPTO_AES_ARM_BS)
 EXPORT_SYMBOL_NS_GPL(aesbs_convert_key, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_ecb_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_ecb_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_cbc_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_ctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_xts_encrypt, "CRYPTO_INTERNAL");
@@ -42,8 +38,11 @@ EXPORT_SYMBOL_NS_GPL(aesbs_xts_decrypt, "CRYPTO_INTERNAL");
 #ifdef CONFIG_KERNEL_MODE_NEON
 #include <asm/hwcap.h>
 #include <asm/simd.h>
+#include <linux/percpu.h>
+#include <linux/sizes.h>
 #include <linux/unaligned.h>
 
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_neon);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_aes);
 
 static inline bool aes_ce_usable(void)
@@ -51,6 +50,11 @@ static inline bool aes_ce_usable(void)
 	return static_branch_likely(&have_aes) && likely(may_use_simd());
 }
 
+static inline bool aes_neon_usable(void)
+{
+	return static_branch_likely(&have_neon) && likely(may_use_simd());
+}
+
 struct aes_block {
 	u8 b[AES_BLOCK_SIZE];
 };
@@ -222,10 +226,154 @@ static void aes_decrypt_arch(const struct aes_key *key,
 }
 
 #ifdef CONFIG_KERNEL_MODE_NEON
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
+/*
+ * The NEON bit-sliced format for AES keys is quite large, at 1.7 KiB per key.
+ * To avoid bloating the library's AES key structure on all ARM CPUs (even ones
+ * with AES instructions), we translate the round keys to bit-sliced format in
+ * per-CPU buffers on demand during en/decryption.
+ *
+ * Tradeoff: For keys used multiple times per preparation, this slows down CPUs
+ * without AES instructions.  Converting and zeroizing the buffer costs about as
+ * much as encrypting 1-3 AES blocks per 4 KiB chunk, which is about 1% for
+ * large messages or 10-35% for 128-byte messages.  Because 32-bit ARM has no
+ * non-bitsliced NEON AES implementation, bit-sliced NEON is used for shorter
+ * inputs too rather than falling back to table-based scalar AES.  Chunking is
+ * used to mitigate the effects of disabling preemption.
+ */
+#define AESBS_KEY_SIZE (13 * (8 * AES_BLOCK_SIZE) + 2 * AES_BLOCK_SIZE)
+
+static __ro_after_init u8 __percpu *aesbs_key_buf;
+
+asmlinkage void aesbs_convert_key(u8 out[], const u32 rk[], int rounds);
+
+/*
+ * Pre-process the AES round keys into a per-CPU bit-sliced key buffer.  Must be
+ * called inside scoped_ksimd(), which on 32-bit ARM holds vfp_state_hold()
+ * (disabling preemption and bottom halves, or preemption on PREEMPT_RT) while
+ * may_use_simd() excludes hardirq and IRQs-disabled contexts.
+ */
+static u8 *aesbs_prepare_key(aes_encrypt_arg key_arg)
+{
+	const struct aes_enckey *key = key_arg.enc_key;
+	u8 *bs_key = this_cpu_ptr(aesbs_key_buf);
+
+	aesbs_convert_key(bs_key, key->k.rndkeys, key->nrounds);
+	return bs_key;
+}
+
+static void aesbs_release_key(u8 *bs_key)
+{
+	memzero_explicit(bs_key, AESBS_KEY_SIZE);
+}
+
+static bool aesbs_init(void)
+{
+	aesbs_key_buf = __alloc_percpu(AESBS_KEY_SIZE, AES_BLOCK_SIZE);
+	return aesbs_key_buf != NULL;
+}
+
+static void aesbs_exit(void)
+{
+	free_percpu(aesbs_key_buf);
+}
+#else
+static inline bool aesbs_init(void)
+{
+	return false;
+}
+static inline void aesbs_exit(void)
+{
+}
+#endif
+
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
+asmlinkage void ce_aes_ecb_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				   int rounds, int blocks);
+asmlinkage void ce_aes_ecb_decrypt(u8 out[], const u8 in[], const u32 rk[],
+				   int rounds, int blocks);
+asmlinkage void aesbs_ecb_encrypt(u8 out[], const u8 in[], const u8 rk[],
+				  int rounds, int blocks);
+asmlinkage void aesbs_ecb_decrypt(u8 out[], const u8 in[], const u8 rk[],
+				  int rounds, int blocks);
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+static bool aes_ecb_crypt_arm(u8 *dst, const u8 *src, size_t len,
+			      aes_encrypt_arg key_arg, bool enc)
+{
+	const struct aes_enckey *key = key_arg.enc_key;
+
+	if (!aes_neon_usable())
+		return false;
+
+	do {
+		size_t bytes = min(len, SZ_4K);
+		int blocks = bytes / AES_BLOCK_SIZE;
+
+		scoped_ksimd() {
+			if (static_branch_likely(&have_aes)) {
+				if (enc)
+					ce_aes_ecb_encrypt(dst, src,
+							   key->k.rndkeys,
+							   key->nrounds,
+							   blocks);
+				else
+					ce_aes_ecb_decrypt(
+						dst, src,
+						key_arg.full_key->inv_k.inv_rndkeys,
+						key->nrounds, blocks);
+			} else {
+				u8 *bs_key = aesbs_prepare_key(key);
+
+				if (enc)
+					aesbs_ecb_encrypt(dst, src, bs_key,
+							  key->nrounds, blocks);
+				else
+					aesbs_ecb_decrypt(dst, src, bs_key,
+							  key->nrounds, blocks);
+				aesbs_release_key(bs_key);
+			}
+		}
+
+		dst += bytes;
+		src += bytes;
+		len -= bytes;
+	} while (len);
+
+	return true;
+}
+
+#define aes_ecb_encrypt_arch aes_ecb_encrypt_arch
+static bool aes_ecb_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 const struct aes_enckey *key)
+{
+	return aes_ecb_crypt_arm(dst, src, len, key, true);
+}
+
+#define aes_ecb_decrypt_arch aes_ecb_decrypt_arch
+static bool aes_ecb_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 const struct aes_key *key)
+{
+	return aes_ecb_crypt_arm(dst, src, len, key, false);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_ECB */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
-	if ((elf_hwcap & HWCAP_NEON) && (elf_hwcap2 & HWCAP2_AES))
-		static_branch_enable(&have_aes);
+	if (elf_hwcap & HWCAP_NEON) {
+		if (elf_hwcap2 & HWCAP2_AES) {
+			static_branch_enable(&have_aes);
+			static_branch_enable(&have_neon);
+		} else if (aesbs_init()) {
+			static_branch_enable(&have_neon);
+		}
+	}
+}
+
+#define aes_mod_exit_arch aes_mod_exit_arch
+static void aes_mod_exit_arch(void)
+{
+	aesbs_exit();
 }
 #endif /* CONFIG_KERNEL_MODE_NEON */
-- 
2.98.0


