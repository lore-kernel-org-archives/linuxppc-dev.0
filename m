Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CAF606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gINrQrRk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSH5X4zz3c52;
	Tue, 29 Dec 2026 09:22:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496557;
	cv=none; b=G6p85g85folMKyukhAu7XviRuyKccGkUHSUiwItMIfdtigk2ozIdNdun/T1fEj4zs3RXMbG9MgjB2TeY6WggqjWfTHtc+vcXfGs/RRYGJ2pEwxE+zjdNVVwBi+jaNej7PEGOY2U08IsBCkLut/+2BDwNavq2SRUlQfeCgiSNh7glrppJrdh4uiFsPNV+dF8U5QjiAOS2Nn23nvvPaGCaI2kkF24HUvept2DVZIMrU5MVxZcczZkOktIMrNufwp9Kd4zVrqy5N3zHLGK7tPK987/zq4EPm1cGE3RoFzzVwZoCE07P1Yg30Qe8JNmgGTDHaiUpvYLPZC+70vIhYxGdxw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496557; c=relaxed/relaxed;
	bh=Nz9Co68b9/e4qwg63L+GuqChAW3TWaEIYKdZQlP296c=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hJhGLwja5BKYEhxmqB5lHkc2BEDBJL5lzid/GhfymIIcei1QrKYj99FkX0N8CcaaauEKUdr7PT+HZKE7/nRNCN8yLuCQlEm+g4v1CxqiUveJ2/3xVrcZwVpVFKfThfFN1lAuXykL4hocvIoEA+vXDN5eoiR/Se/OD2Vc3+9SN8tqjwYYRzExB//Pi0UXgVlT7XsZTe60Tnv9xoBaQ2cxUwaXtH3EprBHrkq6Qwh81MWQqxB+KLEBHu7jfGj6Sg8Xf/IyZBk+oHR8zCIn9WMigGqKusd46wVr+KGgZ6R7Z/qlrKAHUKnde40yUwgVabv0kDGlQ9eoo7nJLLY0qg9bRg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gINrQrRk; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gINrQrRk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS05Cc6z3bh4
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:24 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CB534611EB;
	Mon, 28 Dec 2026 22:22:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28E581F000DB;
	Mon, 28 Dec 2026 22:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496538;
	bh=Nz9Co68b9/e4qwg63L+GuqChAW3TWaEIYKdZQlP296c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gINrQrRkMu4vv5WuEqhk1XtnDf7VJHgjU1JrbQqAz/4UicanBti2Cavvz/i311qML
	 saVMxunfTSc5P0NMFl5KT2xYRCHgAwldTv6VOt2dflfCDUJ+pTfyxvdo8S8uCp8RUE
	 PXJ7ze9Ohyyb3tKV3SYbpYrW/KS+Y6CsrgfJWOtEhEOTRI+UbkPuni1frQbImdZmIw
	 2SreGE7q5JdTw4aLGCgzbljLExp0vyqfN+0MZH1JHz4oBiPU5D33QUreZM+UhUxQSG
	 O2X3lmiVdRVpFn0IC1DHmcbNSAZoSvjImTYToz01vdighWqSStkdm7H+M2akStoYhS
	 gIPnBFO+eIxYg==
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
Subject: [PATCH 10/40] crypto: arm64/aes - Remove dedicated essiv(cbc(aes),sha256) implementations
Date: Mon, 28 Dec 2026 14:21:13 -0800
Message-ID: <20261228222145.1157409-11-ebiggers@kernel.org>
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

Remove the dedicated "essiv(cbc(aes),sha256)" implementations from
arch/arm64/crypto/ and lib/crypto/arm64/aes-modes.S.

This prepares for migrating the remaining arm64 AES modes into
lib/crypto/.  lib/crypto/ doesn't support ESSIV directly, so there would
be nowhere for the arm64 ESSIV code to go.  Adding ESSIV with
architecture-optimized hooks to lib/crypto/ doesn't make too much sense
either: ESSIV is a legacy mode kept only for backwards compatibility
with dm-crypt and fscrypt (where both almost always use XTS instead),
and it's just a sequential composition of other algorithms.

The generic ESSIV template in crypto/essiv.c already provides
"essiv(cbc(aes),sha256)" by composing the accelerated "cbc(aes)", "aes",
and "sha256" algorithms.  Alternatively, it could be implemented by
composing the library functions.  Arm64 is the only CPU architecture
with dedicated ESSIV code, and it provides no algorithmic advantage or
unique functionality over that composition.  Per message it just saves
one kernel-mode NEON section and two indirect calls over essiv.c, or
just one kernel-mode NEON section over composing the library functions.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/crypto/Kconfig    |  2 -
 arch/arm64/crypto/aes-glue.c | 87 ------------------------------------
 include/crypto/aes.h         | 14 ------
 lib/crypto/arm64/aes-modes.S | 28 +-----------
 lib/crypto/arm64/aes.h       |  4 --
 5 files changed, 1 insertion(+), 134 deletions(-)

diff --git a/arch/arm64/crypto/Kconfig b/arch/arm64/crypto/Kconfig
index 0ac0fbfea10cb..207caaad7d1ac 100644
--- a/arch/arm64/crypto/Kconfig
+++ b/arch/arm64/crypto/Kconfig
@@ -19,7 +19,6 @@ config CRYPTO_AES_ARM64_CE_BLK
 	depends on KERNEL_MODE_NEON
 	select CRYPTO_SKCIPHER
 	select CRYPTO_LIB_AES
-	select CRYPTO_LIB_SHA256
 	help
 	  Length-preserving ciphers: AES cipher algorithms (FIPS-197)
 	  with block cipher modes:
@@ -37,7 +36,6 @@ config CRYPTO_AES_ARM64_NEON_BLK
 	depends on KERNEL_MODE_NEON
 	select CRYPTO_SKCIPHER
 	select CRYPTO_LIB_AES
-	select CRYPTO_LIB_SHA256
 	help
 	  Length-preserving ciphers: AES cipher algorithms (FIPS-197)
 	  with block cipher modes:
diff --git a/arch/arm64/crypto/aes-glue.c b/arch/arm64/crypto/aes-glue.c
index 85497cfe76d8f..46a9cdfb88a6e 100644
--- a/arch/arm64/crypto/aes-glue.c
+++ b/arch/arm64/crypto/aes-glue.c
@@ -9,7 +9,6 @@
 #include <crypto/ctr.h>
 #include <crypto/internal/skcipher.h>
 #include <crypto/scatterwalk.h>
-#include <crypto/sha2.h>
 #include <crypto/utils.h>
 #include <crypto/xts.h>
 #include <linux/cpufeature.h>
@@ -30,8 +29,6 @@
 #define aes_cbc_decrypt		ce_aes_cbc_decrypt
 #define aes_cbc_cts_encrypt	ce_aes_cbc_cts_encrypt
 #define aes_cbc_cts_decrypt	ce_aes_cbc_cts_decrypt
-#define aes_essiv_cbc_encrypt	ce_aes_essiv_cbc_encrypt
-#define aes_essiv_cbc_decrypt	ce_aes_essiv_cbc_decrypt
 #define aes_ctr_encrypt		ce_aes_ctr_encrypt
 #define aes_xctr_encrypt	ce_aes_xctr_encrypt
 #define aes_xts_encrypt		ce_aes_xts_encrypt
@@ -46,8 +43,6 @@ MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS/XCTR using ARMv8 Crypto Extensions");
 #define aes_cbc_decrypt		neon_aes_cbc_decrypt
 #define aes_cbc_cts_encrypt	neon_aes_cbc_cts_encrypt
 #define aes_cbc_cts_decrypt	neon_aes_cbc_cts_decrypt
-#define aes_essiv_cbc_encrypt	neon_aes_essiv_cbc_encrypt
-#define aes_essiv_cbc_decrypt	neon_aes_essiv_cbc_decrypt
 #define aes_ctr_encrypt		neon_aes_ctr_encrypt
 #define aes_xctr_encrypt	neon_aes_xctr_encrypt
 #define aes_xts_encrypt		neon_aes_xts_encrypt
@@ -62,7 +57,6 @@ MODULE_ALIAS_CRYPTO("xts(aes)");
 MODULE_ALIAS_CRYPTO("xctr(aes)");
 #endif
 MODULE_ALIAS_CRYPTO("cts(cbc(aes))");
-MODULE_ALIAS_CRYPTO("essiv(cbc(aes),sha256)");
 
 MODULE_AUTHOR("Ard Biesheuvel <ard.biesheuvel@linaro.org>");
 MODULE_IMPORT_NS("CRYPTO_INTERNAL");
@@ -73,11 +67,6 @@ struct crypto_aes_xts_ctx {
 	struct crypto_aes_ctx __aligned(8) key2;
 };
 
-struct crypto_aes_essiv_cbc_ctx {
-	struct crypto_aes_ctx key1;
-	struct crypto_aes_ctx __aligned(8) key2;
-};
-
 static int skcipher_aes_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 			       unsigned int key_len)
 {
@@ -103,23 +92,6 @@ static int __maybe_unused xts_set_key(struct crypto_skcipher *tfm,
 	return ret;
 }
 
-static int __maybe_unused essiv_cbc_set_key(struct crypto_skcipher *tfm,
-					    const u8 *in_key,
-					    unsigned int key_len)
-{
-	struct crypto_aes_essiv_cbc_ctx *ctx = crypto_skcipher_ctx(tfm);
-	u8 digest[SHA256_DIGEST_SIZE];
-	int ret;
-
-	ret = aes_expandkey(&ctx->key1, in_key, key_len);
-	if (ret)
-		return ret;
-
-	sha256(in_key, key_len, digest);
-
-	return aes_expandkey(&ctx->key2, digest, sizeof(digest));
-}
-
 static int __maybe_unused ecb_encrypt(struct skcipher_request *req)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
@@ -326,50 +298,6 @@ static int cts_cbc_decrypt(struct skcipher_request *req)
 	return skcipher_walk_done(&walk, 0);
 }
 
-static int __maybe_unused essiv_cbc_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_essiv_cbc_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err, rounds = 6 + ctx->key1.key_length / 4;
-	struct skcipher_walk walk;
-	unsigned int blocks;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	blocks = walk.nbytes / AES_BLOCK_SIZE;
-	if (blocks) {
-		scoped_ksimd()
-			aes_essiv_cbc_encrypt(walk.dst.virt.addr,
-					      walk.src.virt.addr,
-					      ctx->key1.key_enc, rounds, blocks,
-					      req->iv, ctx->key2.key_enc);
-		err = skcipher_walk_done(&walk, walk.nbytes % AES_BLOCK_SIZE);
-	}
-	return err ?: cbc_encrypt_walk(req, &walk);
-}
-
-static int __maybe_unused essiv_cbc_decrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_essiv_cbc_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err, rounds = 6 + ctx->key1.key_length / 4;
-	struct skcipher_walk walk;
-	unsigned int blocks;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	blocks = walk.nbytes / AES_BLOCK_SIZE;
-	if (blocks) {
-		scoped_ksimd()
-			aes_essiv_cbc_decrypt(walk.dst.virt.addr,
-					      walk.src.virt.addr,
-					      ctx->key1.key_dec, rounds, blocks,
-					      req->iv, ctx->key2.key_enc);
-		err = skcipher_walk_done(&walk, walk.nbytes % AES_BLOCK_SIZE);
-	}
-	return err ?: cbc_decrypt_walk(req, &walk);
-}
-
 static int __maybe_unused xctr_encrypt(struct skcipher_request *req)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
@@ -691,21 +619,6 @@ static struct skcipher_alg aes_algs[] = { {
 	.setkey		= skcipher_aes_setkey,
 	.encrypt	= cts_cbc_encrypt,
 	.decrypt	= cts_cbc_decrypt,
-}, {
-	.base = {
-		.cra_name		= "essiv(cbc(aes),sha256)",
-		.cra_driver_name	= "essiv-cbc-aes-sha256-" MODE,
-		.cra_priority		= PRIO + 1,
-		.cra_blocksize		= AES_BLOCK_SIZE,
-		.cra_ctxsize		= sizeof(struct crypto_aes_essiv_cbc_ctx),
-		.cra_module		= THIS_MODULE,
-	},
-	.min_keysize	= AES_MIN_KEY_SIZE,
-	.max_keysize	= AES_MAX_KEY_SIZE,
-	.ivsize		= AES_BLOCK_SIZE,
-	.setkey		= essiv_cbc_set_key,
-	.encrypt	= essiv_cbc_encrypt,
-	.decrypt	= essiv_cbc_decrypt,
 } };
 
 static void aes_exit(void)
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index a62cf6ef96c99..caaee0bda9e43 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -223,14 +223,6 @@ asmlinkage void neon_aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[],
 asmlinkage void neon_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
 				     int rounds, int bytes, u32 const rk2[],
 				     u8 iv[], int first);
-asmlinkage void neon_aes_essiv_cbc_encrypt(u8 out[], u8 const in[],
-					   u32 const rk1[], int rounds,
-					   int blocks, u8 iv[],
-					   u32 const rk2[]);
-asmlinkage void neon_aes_essiv_cbc_decrypt(u8 out[], u8 const in[],
-					   u32 const rk1[], int rounds,
-					   int blocks, u8 iv[],
-					   u32 const rk2[]);
 
 asmlinkage void ce_aes_ecb_encrypt(u8 out[], u8 const in[], u32 const rk[],
 				   int rounds, int blocks);
@@ -255,12 +247,6 @@ asmlinkage void ce_aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[],
 asmlinkage void ce_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
 				   int rounds, int bytes, u32 const rk2[],
 				   u8 iv[], int first);
-asmlinkage void ce_aes_essiv_cbc_encrypt(u8 out[], u8 const in[],
-					 u32 const rk1[], int rounds,
-					 int blocks, u8 iv[], u32 const rk2[]);
-asmlinkage void ce_aes_essiv_cbc_decrypt(u8 out[], u8 const in[],
-					 u32 const rk1[], int rounds,
-					 int blocks, u8 iv[], u32 const rk2[]);
 asmlinkage void ce_aes_mac_update(u8 const in[], u32 const rk[], int rounds,
 				  size_t blocks, u8 dg[], int enc_before,
 				  int enc_after);
diff --git a/lib/crypto/arm64/aes-modes.S b/lib/crypto/arm64/aes-modes.S
index 10e537317eaf4..73816b357a352 100644
--- a/lib/crypto/arm64/aes-modes.S
+++ b/lib/crypto/arm64/aes-modes.S
@@ -116,23 +116,8 @@ AES_FUNC_END(aes_ecb_decrypt)
 	 *		   int blocks, u8 iv[])
 	 * aes_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
 	 *		   int blocks, u8 iv[])
-	 * aes_essiv_cbc_encrypt(u8 out[], u8 const in[], u32 const rk1[],
-	 *			 int rounds, int blocks, u8 iv[],
-	 *			 u32 const rk2[]);
-	 * aes_essiv_cbc_decrypt(u8 out[], u8 const in[], u32 const rk1[],
-	 *			 int rounds, int blocks, u8 iv[],
-	 *			 u32 const rk2[]);
 	 */
 
-AES_FUNC_START(aes_essiv_cbc_encrypt)
-	ld1		{v4.16b}, [x5]			/* get iv */
-
-	mov		w8, #14				/* AES-256: 14 rounds */
-	enc_prepare	w8, x6, x7
-	encrypt_block	v4, w8, x6, x7, w9
-	enc_switch_key	w3, x2, x6
-	b		.Lcbcencloop4x
-
 AES_FUNC_START(aes_cbc_encrypt)
 	ld1		{v4.16b}, [x5]			/* get iv */
 	enc_prepare	w3, x2, x6
@@ -166,20 +151,10 @@ AES_FUNC_START(aes_cbc_encrypt)
 	st1		{v4.16b}, [x5]			/* return iv */
 	ret
 AES_FUNC_END(aes_cbc_encrypt)
-AES_FUNC_END(aes_essiv_cbc_encrypt)
-
-AES_FUNC_START(aes_essiv_cbc_decrypt)
-	ld1		{cbciv.16b}, [x5]		/* get iv */
-
-	mov		w8, #14				/* AES-256: 14 rounds */
-	enc_prepare	w8, x6, x7
-	encrypt_block	cbciv, w8, x6, x7, w9
-	b		.Lessivcbcdecstart
 
 AES_FUNC_START(aes_cbc_decrypt)
-	ld1		{cbciv.16b}, [x5]		/* get iv */
-.Lessivcbcdecstart:
 	frame_push	0
+	ld1		{cbciv.16b}, [x5]		/* get iv */
 	dec_prepare	w3, x2, x6
 
 .LcbcdecloopNx:
@@ -232,7 +207,6 @@ ST5(	st1		{v4.16b}, [x0], #16		)
 	frame_pop
 	ret
 AES_FUNC_END(aes_cbc_decrypt)
-AES_FUNC_END(aes_essiv_cbc_decrypt)
 
 
 	/*
diff --git a/lib/crypto/arm64/aes.h b/lib/crypto/arm64/aes.h
index 9e9e45a6f7874..b8efad0c9d0cc 100644
--- a/lib/crypto/arm64/aes.h
+++ b/lib/crypto/arm64/aes.h
@@ -139,8 +139,6 @@ EXPORT_SYMBOL_NS_GPL(neon_aes_ctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_xctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_xts_decrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(neon_aes_essiv_cbc_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(neon_aes_essiv_cbc_decrypt, "CRYPTO_INTERNAL");
 
 EXPORT_SYMBOL_NS_GPL(ce_aes_ecb_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_ecb_decrypt, "CRYPTO_INTERNAL");
@@ -152,8 +150,6 @@ EXPORT_SYMBOL_NS_GPL(ce_aes_ctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_xctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_xts_decrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_essiv_cbc_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_essiv_cbc_decrypt, "CRYPTO_INTERNAL");
 #if IS_MODULE(CONFIG_CRYPTO_AES_ARM64_CE_CCM)
 EXPORT_SYMBOL_NS_GPL(ce_aes_mac_update, "CRYPTO_INTERNAL");
 #endif
-- 
2.98.0


