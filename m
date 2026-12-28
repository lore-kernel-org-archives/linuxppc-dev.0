Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82052606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbH/7XzA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrS848krz3btP;
	Tue, 29 Dec 2026 09:22:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496552;
	cv=none; b=Lpy4lSk7M5sG4E4wCKYy3cBWSVZMUEwq1H1mjgVGk7jGldFXA1OeApzQ6wKNgiVXfYNGb49+XKN/Hx6ZwfCgTnhZj9bjUxENnIX762tOfhFph5ZkUBX5yF/tjRMjQ/FkNhOaAcWyF6fY5T7a0W/hJd9EGklJ/NvnHXGvM1ZLUv8t25poWfjCzpYOmEKwpm8AX+CE+oFOgbCwScRxn2CXzvxQKn2+L35RAQTMxpohYK1zT00e2zTkTm8Cbr1LkY1ZA/d/34ZFsRXHBlMLqvP0zeSxov9e1ChPSx9HgF4SVMx/TKxtLc23/18l718wrHqxLwDu1CCoC0qFueWRr4hbrg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496552; c=relaxed/relaxed;
	bh=FdIP4b7ZLjoennroDkCeTLywbZXd2YM8NpRVt5DRIX0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ByAPzSYP2XiAsmBb/elXClm6KwS1DYrFqVe3SZelFX2rsglIx9X7PttV6fRebn2xUftMwggKPipNpzb0D1Tc9rH/yqWW4uJCNvlfERrB/tuMW3szoCdHlQDKgTcYtRk5qoB0VbcZ0becdPHFoJVwJPjjl7YG4LhPf3BwDUZi7qP+yRdb1HIAxnqJGRxfo85+OxZKxVSyHB7FNg7Zg4rSHn/ttfGmEKrJTHX9k3zWAo0G5DCjkDRrov15olZqwN+OKtaDwIj+WsFgu6ekfnj7Bquc2rC/gd6K8V6W89nAH3x3lREoOkE6RZyLPWnznQSDkP/Xt8TrmB4XPfsURKEMBA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbH/7XzA; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbH/7XzA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRy2ChHz3bc6
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:22 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AE1C640819;
	Mon, 28 Dec 2026 22:22:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 373151F000DA;
	Mon, 28 Dec 2026 22:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496540;
	bh=FdIP4b7ZLjoennroDkCeTLywbZXd2YM8NpRVt5DRIX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LbH/7XzAOFFaHlZiSEEQiOoEOUjvbr4wv1SFLxNnOTN81XCFtJDEWoDIChWKftBlD
	 o1Q/bNDtreaqtIAyQvzWKEZ3LHypnRFVM0a12IRr2NwTRBotKRTILedD9u6lHUPNAe
	 /hq6IpbTnNbTEmXlNpBJLp5GH09N2SuMEEzUc39bmXB+FkbhJ+ncmIO7+mmCquXtgZ
	 r7doYCps4NJl1zlTGwbWjHc2RJWPNEp6H2MZltpfU8Og0HOnAfttopxctvmE4rXZCI
	 1DEoUwF7oQnzv9E3Hjh8gmqpcDvP3BpU0DAleeAZhbYTfcHUWq3Ke0j19mY4/t62QW
	 LjpszPe/9vklg==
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
Subject: [PATCH 14/40] lib/crypto: arm64/aes-ctr: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:17 -0800
Message-ID: <20261228222145.1157409-15-ebiggers@kernel.org>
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

Replace the "ctr-aes-ce", "ctr-aes-neon", "ctr-aes-neonbs",
"xctr-aes-ce", and "xctr-aes-neon" crypto_skcipher algorithms with
implementations of the AES-CTR and AES-XCTR library hooks.  This
simplifies the code and results in both the AES-CTR library and
crypto_skcipher being optimized rather than just crypto_skcipher.  It
also fixes the longstanding issue where these optimizations were
disabled by default.

As with ECB and CBC, bit-sliced NEON CTR uses 4 KiB chunked on-demand
per-CPU key conversion and falls back to plain NEON when fewer than 8
blocks remain.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/crypto/aes-glue.c        | 134 --------------------------
 arch/arm64/crypto/aes-neonbs-glue.c |  94 -------------------
 crypto/aes.c                        |   6 +-
 include/crypto/aes.h                |  12 ---
 lib/crypto/arm64/aes-modes.S        |  70 +++++++-------
 lib/crypto/arm64/aes-neonbs-core.S  |   8 +-
 lib/crypto/arm64/aes.h              | 140 ++++++++++++++++++++++++++--
 7 files changed, 177 insertions(+), 287 deletions(-)

diff --git a/arch/arm64/crypto/aes-glue.c b/arch/arm64/crypto/aes-glue.c
index f246a3935a109..f821dc19aac06 100644
--- a/arch/arm64/crypto/aes-glue.c
+++ b/arch/arm64/crypto/aes-glue.c
@@ -23,24 +23,18 @@
 #define MODE			"ce"
 #define PRIO			300
 #define aes_expandkey		ce_aes_expandkey
-#define aes_ctr_encrypt		ce_aes_ctr_encrypt
-#define aes_xctr_encrypt	ce_aes_xctr_encrypt
 #define aes_xts_encrypt		ce_aes_xts_encrypt
 #define aes_xts_decrypt		ce_aes_xts_decrypt
 MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS/XCTR using ARMv8 Crypto Extensions");
 #else
 #define MODE			"neon"
 #define PRIO			200
-#define aes_ctr_encrypt		neon_aes_ctr_encrypt
-#define aes_xctr_encrypt	neon_aes_xctr_encrypt
 #define aes_xts_encrypt		neon_aes_xts_encrypt
 #define aes_xts_decrypt		neon_aes_xts_decrypt
 MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS/XCTR using ARMv8 NEON");
 #endif
 #if defined(USE_V8_CRYPTO_EXTENSIONS) || !IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
-MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
-MODULE_ALIAS_CRYPTO("xctr(aes)");
 #endif
 
 MODULE_AUTHOR("Ard Biesheuvel <ard.biesheuvel@linaro.org>");
@@ -52,14 +46,6 @@ struct crypto_aes_xts_ctx {
 	struct crypto_aes_ctx __aligned(8) key2;
 };
 
-static int skcipher_aes_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
-			       unsigned int key_len)
-{
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-
-	return aes_expandkey(ctx, in_key, key_len);
-}
-
 static int __maybe_unused xts_set_key(struct crypto_skcipher *tfm,
 				      const u8 *in_key, unsigned int key_len)
 {
@@ -77,94 +63,6 @@ static int __maybe_unused xts_set_key(struct crypto_skcipher *tfm,
 	return ret;
 }
 
-static int __maybe_unused xctr_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err, rounds = 6 + ctx->key_length / 4;
-	struct skcipher_walk walk;
-	unsigned int byte_ctr = 0;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while (walk.nbytes > 0) {
-		const u8 *src = walk.src.virt.addr;
-		unsigned int nbytes = walk.nbytes;
-		u8 *dst = walk.dst.virt.addr;
-		u8 buf[AES_BLOCK_SIZE];
-
-		/*
-		 * If given less than 16 bytes, we must copy the partial block
-		 * into a temporary buffer of 16 bytes to avoid out of bounds
-		 * reads and writes.  Furthermore, this code is somewhat unusual
-		 * in that it expects the end of the data to be at the end of
-		 * the temporary buffer, rather than the start of the data at
-		 * the start of the temporary buffer.
-		 */
-		if (unlikely(nbytes < AES_BLOCK_SIZE))
-			src = dst = memcpy(buf + sizeof(buf) - nbytes,
-					   src, nbytes);
-		else if (nbytes < walk.total)
-			nbytes &= ~(AES_BLOCK_SIZE - 1);
-
-		scoped_ksimd()
-			aes_xctr_encrypt(dst, src, ctx->key_enc, rounds, nbytes,
-							 walk.iv, byte_ctr);
-
-		if (unlikely(nbytes < AES_BLOCK_SIZE))
-			memcpy(walk.dst.virt.addr,
-			       buf + sizeof(buf) - nbytes, nbytes);
-		byte_ctr += nbytes;
-
-		err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
-	}
-
-	return err;
-}
-
-static int __maybe_unused ctr_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err, rounds = 6 + ctx->key_length / 4;
-	struct skcipher_walk walk;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while (walk.nbytes > 0) {
-		const u8 *src = walk.src.virt.addr;
-		unsigned int nbytes = walk.nbytes;
-		u8 *dst = walk.dst.virt.addr;
-		u8 buf[AES_BLOCK_SIZE];
-
-		/*
-		 * If given less than 16 bytes, we must copy the partial block
-		 * into a temporary buffer of 16 bytes to avoid out of bounds
-		 * reads and writes.  Furthermore, this code is somewhat unusual
-		 * in that it expects the end of the data to be at the end of
-		 * the temporary buffer, rather than the start of the data at
-		 * the start of the temporary buffer.
-		 */
-		if (unlikely(nbytes < AES_BLOCK_SIZE))
-			src = dst = memcpy(buf + sizeof(buf) - nbytes,
-					   src, nbytes);
-		else if (nbytes < walk.total)
-			nbytes &= ~(AES_BLOCK_SIZE - 1);
-
-		scoped_ksimd()
-			aes_ctr_encrypt(dst, src, ctx->key_enc, rounds, nbytes,
-					walk.iv);
-
-		if (unlikely(nbytes < AES_BLOCK_SIZE))
-			memcpy(walk.dst.virt.addr,
-			       buf + sizeof(buf) - nbytes, nbytes);
-
-		err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
-	}
-
-	return err;
-}
-
 static int __maybe_unused xts_encrypt(struct skcipher_request *req)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
@@ -304,38 +202,6 @@ static int __maybe_unused xts_decrypt(struct skcipher_request *req)
 }
 
 static struct skcipher_alg aes_algs[] = { {
-	.base = {
-		.cra_name		= "ctr(aes)",
-		.cra_driver_name	= "ctr-aes-" MODE,
-		.cra_priority		= PRIO,
-		.cra_blocksize		= 1,
-		.cra_ctxsize		= sizeof(struct crypto_aes_ctx),
-		.cra_module		= THIS_MODULE,
-	},
-	.min_keysize	= AES_MIN_KEY_SIZE,
-	.max_keysize	= AES_MAX_KEY_SIZE,
-	.ivsize		= AES_BLOCK_SIZE,
-	.chunksize	= AES_BLOCK_SIZE,
-	.setkey		= skcipher_aes_setkey,
-	.encrypt	= ctr_encrypt,
-	.decrypt	= ctr_encrypt,
-}, {
-	.base = {
-		.cra_name		= "xctr(aes)",
-		.cra_driver_name	= "xctr-aes-" MODE,
-		.cra_priority		= PRIO,
-		.cra_blocksize		= 1,
-		.cra_ctxsize		= sizeof(struct crypto_aes_ctx),
-		.cra_module		= THIS_MODULE,
-	},
-	.min_keysize	= AES_MIN_KEY_SIZE,
-	.max_keysize	= AES_MAX_KEY_SIZE,
-	.ivsize		= AES_BLOCK_SIZE,
-	.chunksize	= AES_BLOCK_SIZE,
-	.setkey		= skcipher_aes_setkey,
-	.encrypt	= xctr_encrypt,
-	.decrypt	= xctr_encrypt,
-}, {
 	.base = {
 		.cra_name		= "xts(aes)",
 		.cra_driver_name	= "xts-aes-" MODE,
diff --git a/arch/arm64/crypto/aes-neonbs-glue.c b/arch/arm64/crypto/aes-neonbs-glue.c
index 7f531dc7e171b..35307b35ade56 100644
--- a/arch/arm64/crypto/aes-neonbs-glue.c
+++ b/arch/arm64/crypto/aes-neonbs-glue.c
@@ -20,7 +20,6 @@ MODULE_DESCRIPTION("Bit sliced AES using NEON instructions");
 MODULE_IMPORT_NS("CRYPTO_INTERNAL");
 MODULE_LICENSE("GPL v2");
 
-MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
 
 struct aesbs_ctx {
@@ -28,11 +27,6 @@ struct aesbs_ctx {
 	int	rounds;
 } __aligned(AES_BLOCK_SIZE);
 
-struct aesbs_cbc_ctr_ctx {
-	struct aesbs_ctx	key;
-	u32			enc[AES_MAX_KEYLENGTH_U32];
-};
-
 struct aesbs_xts_ctx {
 	struct aesbs_ctx	key;
 	u32			twkey[AES_MAX_KEYLENGTH_U32];
@@ -63,78 +57,6 @@ static int aesbs_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 	return err;
 }
 
-static int aesbs_cbc_ctr_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
-			    unsigned int key_len)
-{
-	struct aesbs_cbc_ctr_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct crypto_aes_ctx *rk;
-	int err;
-
-	rk = kmalloc_obj(*rk);
-	if (!rk)
-		return -ENOMEM;
-
-	err = aes_expandkey(rk, in_key, key_len);
-	if (err)
-		goto out;
-
-	ctx->key.rounds = 6 + key_len / 4;
-
-	memcpy(ctx->enc, rk->key_enc, sizeof(ctx->enc));
-
-	scoped_ksimd()
-		aesbs_convert_key(ctx->key.rk, rk->key_enc, ctx->key.rounds);
-out:
-	kfree_sensitive(rk);
-	return err;
-}
-
-static int ctr_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct aesbs_cbc_ctr_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	int err;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while (walk.nbytes > 0) {
-		int blocks = (walk.nbytes / AES_BLOCK_SIZE) & ~7;
-		int nbytes = walk.nbytes % (8 * AES_BLOCK_SIZE);
-		const u8 *src = walk.src.virt.addr;
-		u8 *dst = walk.dst.virt.addr;
-
-		scoped_ksimd() {
-			if (blocks >= 8) {
-				aesbs_ctr_encrypt(dst, src, ctx->key.rk,
-						  ctx->key.rounds, blocks,
-						  walk.iv);
-				dst += blocks * AES_BLOCK_SIZE;
-				src += blocks * AES_BLOCK_SIZE;
-			}
-			if (nbytes && walk.nbytes == walk.total) {
-				u8 buf[AES_BLOCK_SIZE];
-				u8 *d = dst;
-
-				if (unlikely(nbytes < AES_BLOCK_SIZE))
-					src = dst = memcpy(buf + sizeof(buf) -
-							   nbytes, src, nbytes);
-
-				neon_aes_ctr_encrypt(dst, src, ctx->enc,
-						     ctx->key.rounds, nbytes,
-						     walk.iv);
-
-				if (unlikely(nbytes < AES_BLOCK_SIZE))
-					memcpy(d, dst, nbytes);
-
-				nbytes = 0;
-			}
-		}
-		err = skcipher_walk_done(&walk, nbytes);
-	}
-	return err;
-}
-
 static int aesbs_xts_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 			    unsigned int key_len)
 {
@@ -278,22 +200,6 @@ static int xts_decrypt(struct skcipher_request *req)
 }
 
 static struct skcipher_alg aes_algs[] = { {
-	.base.cra_name		= "ctr(aes)",
-	.base.cra_driver_name	= "ctr-aes-neonbs",
-	.base.cra_priority	= 250,
-	.base.cra_blocksize	= 1,
-	.base.cra_ctxsize	= sizeof(struct aesbs_cbc_ctr_ctx),
-	.base.cra_module	= THIS_MODULE,
-
-	.min_keysize		= AES_MIN_KEY_SIZE,
-	.max_keysize		= AES_MAX_KEY_SIZE,
-	.chunksize		= AES_BLOCK_SIZE,
-	.walksize		= 8 * AES_BLOCK_SIZE,
-	.ivsize			= AES_BLOCK_SIZE,
-	.setkey			= aesbs_cbc_ctr_setkey,
-	.encrypt		= ctr_encrypt,
-	.decrypt		= ctr_encrypt,
-}, {
 	.base.cra_name		= "xts(aes)",
 	.base.cra_driver_name	= "xts-aes-neonbs",
 	.base.cra_priority	= 250,
diff --git a/crypto/aes.c b/crypto/aes.c
index 2b5838f759381..ac50ad1116080 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -697,7 +697,8 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "ctr(aes)",
 		.base.cra_driver_name = "ctr-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
 		.base.cra_blocksize = 1,
@@ -716,7 +717,8 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "xctr(aes)",
 		.base.cra_driver_name = "xctr-aes-lib",
-		.base.cra_priority = IS_ENABLED(CONFIG_X86) ? 500 : 110,
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_enckey),
 		.base.cra_module = THIS_MODULE,
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 0c1659a30bed1..5a9b0a7eb6e05 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -200,11 +200,6 @@ int ce_aes_expandkey(struct crypto_aes_ctx *ctx, const u8 *in_key,
 		     unsigned int key_len);
 asmlinkage void neon_aes_ecb_encrypt(u8 out[], u8 const in[], u32 const rk[],
 				     int rounds, size_t blocks);
-asmlinkage void neon_aes_ctr_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				     int rounds, int bytes, u8 ctr[]);
-asmlinkage void neon_aes_xctr_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				      int rounds, int bytes, u8 ctr[],
-				      int byte_ctr);
 asmlinkage void neon_aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[],
 				     int rounds, int bytes, u32 const rk2[],
 				     u8 iv[], int first);
@@ -212,11 +207,6 @@ asmlinkage void neon_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
 				     int rounds, int bytes, u32 const rk2[],
 				     u8 iv[], int first);
 
-asmlinkage void ce_aes_ctr_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int bytes, u8 ctr[]);
-asmlinkage void ce_aes_xctr_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				    int rounds, int bytes, u8 ctr[],
-				    int byte_ctr);
 asmlinkage void ce_aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[],
 				   int rounds, int bytes, u32 const rk2[],
 				   u8 iv[], int first);
@@ -228,8 +218,6 @@ asmlinkage void ce_aes_mac_update(u8 const in[], u32 const rk[], int rounds,
 				  int enc_after);
 
 asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
-asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
 asmlinkage void aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[],
 				  int rounds, int blocks, u8 iv[]);
 asmlinkage void aesbs_xts_decrypt(u8 out[], u8 const in[], u8 const rk[],
diff --git a/lib/crypto/arm64/aes-modes.S b/lib/crypto/arm64/aes-modes.S
index 8d99d6cc3a5c6..a9e4dcd9516a1 100644
--- a/lib/crypto/arm64/aes-modes.S
+++ b/lib/crypto/arm64/aes-modes.S
@@ -291,6 +291,7 @@ AES_FUNC_END(aes_cbc_cts_decrypt)
 	.byte		0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
 	.previous
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
 	/*
 	 * This macro generates the code for CTR and XCTR mode.
 	 */
@@ -300,15 +301,13 @@ AES_FUNC_END(aes_cbc_cts_decrypt)
 	IN		.req x1
 	KEY		.req x2
 	ROUNDS_W	.req w3
-	BYTES_W		.req w4
+	BYTES		.req x4
 	IV		.req x5
-	BYTE_CTR_W 	.req w6		// XCTR only
+	INIT_CTR	.req x6		// XCTR only
 	// Intermediate values
-	CTR_W		.req w11	// XCTR only
 	CTR		.req x11	// XCTR only
 	IV_PART		.req x12
 	BLOCKS		.req x13
-	BLOCKS_W	.req w13
 
 	frame_push	0
 
@@ -322,19 +321,19 @@ AES_FUNC_END(aes_cbc_cts_decrypt)
 	 */
 	.if \xctr
 		umov		IV_PART, vctr.d[0]
-		lsr		CTR_W, BYTE_CTR_W, #4
+		sub		CTR, INIT_CTR, #1
 	.else
 		umov		IV_PART, vctr.d[1]
 		rev		IV_PART, IV_PART
 	.endif
 
 .LctrloopNx\xctr:
-	add		BLOCKS_W, BYTES_W, #15
-	sub		BYTES_W, BYTES_W, #MAX_STRIDE << 4
-	lsr		BLOCKS_W, BLOCKS_W, #4
-	mov		w8, #MAX_STRIDE
-	cmp		BLOCKS_W, w8
-	csel		BLOCKS_W, BLOCKS_W, w8, lt
+	add		BLOCKS, BYTES, #15
+	sub		BYTES, BYTES, #MAX_STRIDE << 4
+	lsr		BLOCKS, BLOCKS, #4
+	mov		x8, #MAX_STRIDE
+	cmp		BLOCKS, x8
+	csel		BLOCKS, BLOCKS, x8, lo
 
 	/*
 	 * Set up the counter values in v0-v{MAX_STRIDE-1}.
@@ -433,7 +432,7 @@ ST5(		mov		v4.d[1], x10			)
 	 * If there are at least MAX_STRIDE blocks left, XOR the data with
 	 * keystream and store.  Otherwise jump to tail handling.
 	 */
-	tbnz		BYTES_W, #31, .Lctrtail\xctr
+	tbnz		BYTES, #63, .Lctrtail\xctr
 	ld1		{v5.16b-v7.16b}, [IN], #48
 ST4(	bl		aes_encrypt_block4x		)
 ST5(	bl		aes_encrypt_block5x		)
@@ -446,7 +445,7 @@ ST5(	ld1		{v5.16b-v6.16b}, [IN], #32	)
 ST5(	eor		v4.16b, v6.16b, v4.16b		)
 	st1		{v0.16b-v3.16b}, [OUT], #64
 ST5(	st1		{v4.16b}, [OUT], #16		)
-	cbz		BYTES_W, .Lctrout\xctr
+	cbz		BYTES, .Lctrout\xctr
 	b		.LctrloopNx\xctr
 
 .Lctrout\xctr:
@@ -470,16 +469,16 @@ ST5(	st1		{v4.16b}, [OUT], #16		)
 	 * logic for storing the ciphertext.
 	 */
 	mov		x16, #16
-	ands		w7, BYTES_W, #0xf
+	ands		x7, BYTES, #0xf
 	csel		x13, x7, x16, ne
 
-ST5(	cmp		BYTES_W, #64 - (MAX_STRIDE << 4))
+ST5(	cmp		BYTES, #64 - (MAX_STRIDE << 4)	)
 ST5(	csel		x14, x16, xzr, gt		)
-	cmp		BYTES_W, #48 - (MAX_STRIDE << 4)
+	cmp		BYTES, #48 - (MAX_STRIDE << 4)
 	csel		x15, x16, xzr, gt
-	cmp		BYTES_W, #32 - (MAX_STRIDE << 4)
+	cmp		BYTES, #32 - (MAX_STRIDE << 4)
 	csel		x16, x16, xzr, gt
-	cmp		BYTES_W, #16 - (MAX_STRIDE << 4)
+	cmp		BYTES, #16 - (MAX_STRIDE << 4)
 
 	adr_l		x9, .Lcts_permute_table
 	add		x9, x9, x13
@@ -553,26 +552,24 @@ ST5(	mov		v3.16b, v4.16b			)
 	.unreq IN
 	.unreq KEY
 	.unreq ROUNDS_W
-	.unreq BYTES_W
+	.unreq BYTES
 	.unreq IV
-	.unreq BYTE_CTR_W	// XCTR only
+	.unreq INIT_CTR		// XCTR only
 	// Intermediate values
-	.unreq CTR_W		// XCTR only
 	.unreq CTR		// XCTR only
 	.unreq IV_PART
 	.unreq BLOCKS
-	.unreq BLOCKS_W
 .endm
 
 	/*
-	 * aes_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		   int bytes, u8 ctr[])
+	 * aes_ctr_encrypt(u8 out[], const u8 in[], const u32 rk[], int rounds,
+	 *		   size_t bytes, u8 ctr[])
 	 *
-	 * The input and output buffers must always be at least 16 bytes even if
-	 * encrypting/decrypting less than 16 bytes.  Otherwise out of bounds
-	 * accesses will occur.  The data to be encrypted/decrypted is expected
-	 * to be at the end of this 16-byte temporary buffer rather than the
-	 * start.
+	 * Requires bytes > 0.  The input and output buffers must always be at
+	 * least 16 bytes even if encrypting/decrypting less than 16 bytes.
+	 * Otherwise out of bounds accesses will occur.  The data to be
+	 * encrypted/decrypted is expected to be at the end of this 16-byte
+	 * temporary buffer rather than the start.
 	 */
 
 AES_FUNC_START(aes_ctr_encrypt)
@@ -580,19 +577,20 @@ AES_FUNC_START(aes_ctr_encrypt)
 AES_FUNC_END(aes_ctr_encrypt)
 
 	/*
-	 * aes_xctr_encrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		   int bytes, u8 const iv[], int byte_ctr)
+	 * aes_xctr_encrypt(u8 out[], const u8 in[], const u32 rk[], int rounds,
+	 *		    size_t bytes, const u8 iv[], u64 ctr)
 	 *
-	 * The input and output buffers must always be at least 16 bytes even if
-	 * encrypting/decrypting less than 16 bytes.  Otherwise out of bounds
-	 * accesses will occur.  The data to be encrypted/decrypted is expected
-	 * to be at the end of this 16-byte temporary buffer rather than the
-	 * start.
+	 * Requires bytes > 0.  The input and output buffers must always be at
+	 * least 16 bytes even if encrypting/decrypting less than 16 bytes.
+	 * Otherwise out of bounds accesses will occur.  The data to be
+	 * encrypted/decrypted is expected to be at the end of this 16-byte
+	 * temporary buffer rather than the start.
 	 */
 
 AES_FUNC_START(aes_xctr_encrypt)
 	ctr_encrypt 1
 AES_FUNC_END(aes_xctr_encrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_CTR */
 
 
 	/*
diff --git a/lib/crypto/arm64/aes-neonbs-core.S b/lib/crypto/arm64/aes-neonbs-core.S
index 506fc4ad5d741..6bcdd865587f7 100644
--- a/lib/crypto/arm64/aes-neonbs-core.S
+++ b/lib/crypto/arm64/aes-neonbs-core.S
@@ -818,6 +818,7 @@ SYM_TYPED_FUNC_START(aesbs_xts_decrypt)
 SYM_FUNC_END(aesbs_xts_decrypt)
 #endif /* CONFIG_CRYPTO_AES_ARM64_BS */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
 	.macro		next_ctr, v
 	mov		\v\().d[1], x8
 	adds		x8, x8, #1
@@ -827,8 +828,10 @@ SYM_FUNC_END(aesbs_xts_decrypt)
 	.endm
 
 	/*
-	 * aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
-	 *		     int rounds, int blocks, u8 iv[])
+	 * aesbs_ctr_encrypt(u8 out[], const u8 in[], const u8 rk[],
+	 *		     int rounds, size_t blocks, u8 iv[])
+	 *
+	 * Requires blocks > 0 and blocks % 8 == 0.
 	 */
 SYM_FUNC_START(aesbs_ctr_encrypt)
 	frame_push	0
@@ -874,3 +877,4 @@ SYM_FUNC_START(aesbs_ctr_encrypt)
 	frame_pop
 	ret
 SYM_FUNC_END(aesbs_ctr_encrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_CTR */
diff --git a/lib/crypto/arm64/aes.h b/lib/crypto/arm64/aes.h
index ec7c9d5bd123b..9d99cc5e2fd23 100644
--- a/lib/crypto/arm64/aes.h
+++ b/lib/crypto/arm64/aes.h
@@ -134,13 +134,9 @@ int ce_aes_expandkey(struct crypto_aes_ctx *ctx, const u8 *in_key,
 }
 EXPORT_SYMBOL(ce_aes_expandkey);
 
-EXPORT_SYMBOL_NS_GPL(neon_aes_ctr_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(neon_aes_xctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_xts_decrypt, "CRYPTO_INTERNAL");
 
-EXPORT_SYMBOL_NS_GPL(ce_aes_ctr_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_xctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_xts_decrypt, "CRYPTO_INTERNAL");
 #if IS_MODULE(CONFIG_CRYPTO_AES_ARM64_CE_CCM)
@@ -150,7 +146,6 @@ EXPORT_SYMBOL_NS_GPL(ce_aes_mac_update, "CRYPTO_INTERNAL");
 #if IS_MODULE(CONFIG_CRYPTO_AES_ARM64_BS)
 EXPORT_SYMBOL_NS_GPL(neon_aes_ecb_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_convert_key, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_ctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_xts_decrypt, "CRYPTO_INTERNAL");
 #endif
@@ -205,8 +200,9 @@ static bool aes_cbcmac_blocks_arch(u8 h[AES_BLOCK_SIZE],
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC_MACS */
 
-#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB) || \
-	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB) ||     \
+	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC) || \
+	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
 /*
  * The NEON bit-sliced format for AES keys is quite large, at 1.7 KiB per key.
  * To avoid bloating the library's AES key structure on all arm64 CPUs (even
@@ -523,6 +519,136 @@ static bool aes_cbc_cts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
+asmlinkage void ce_aes_ctr_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				   int rounds, size_t bytes, u8 ctr[]);
+asmlinkage void neon_aes_ctr_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				     int rounds, size_t bytes, u8 ctr[]);
+asmlinkage void ce_aes_xctr_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				    int rounds, size_t bytes, const u8 iv[],
+				    u64 ctr);
+asmlinkage void neon_aes_xctr_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				      int rounds, size_t bytes, const u8 iv[],
+				      u64 ctr);
+asmlinkage void aesbs_ctr_encrypt(u8 out[], const u8 in[], const u8 rk[],
+				  int rounds, size_t blocks, u8 iv[]);
+
+static inline void aes_ctr_ce_or_neon(u8 *dst, const u8 *src, size_t len,
+				      u8 ctr[AES_BLOCK_SIZE],
+				      const struct aes_enckey *key, bool use_ce)
+{
+	if (likely(len >= AES_BLOCK_SIZE)) {
+		if (use_ce)
+			ce_aes_ctr_encrypt(dst, src, key->k.rndkeys,
+					   key->nrounds, len, ctr);
+		else
+			neon_aes_ctr_encrypt(dst, src, key->k.rndkeys,
+					     key->nrounds, len, ctr);
+	} else {
+		/*
+		 * Assembly expects short inputs at the end of a 16-byte buffer.
+		 */
+		u8 buf[AES_BLOCK_SIZE];
+		u8 *p = &buf[sizeof(buf) - len];
+
+		memset(buf, 0, sizeof(buf) - len);
+		memcpy(p, src, len);
+		if (use_ce)
+			ce_aes_ctr_encrypt(p, p, key->k.rndkeys, key->nrounds,
+					   len, ctr);
+		else
+			neon_aes_ctr_encrypt(p, p, key->k.rndkeys, key->nrounds,
+					     len, ctr);
+		memcpy(dst, p, len);
+		memzero_explicit(buf, sizeof(buf));
+	}
+}
+
+#define aes_ctr_arch aes_ctr_arch
+static bool aes_ctr_arch(u8 *dst, const u8 *src, size_t len,
+			 u8 ctr[AES_BLOCK_SIZE], const struct aes_enckey *key)
+{
+	if (unlikely(len == 0))
+		return true;
+
+	if (!static_branch_likely(&have_neon) || unlikely(!may_use_simd()))
+		return false;
+
+	if (static_branch_likely(&have_aes)) {
+		scoped_ksimd()
+			aes_ctr_ce_or_neon(dst, src, len, ctr, key, true);
+	} else {
+		while (aesbs_key_buf && len >= 8 * AES_BLOCK_SIZE) {
+			size_t blocks =
+				round_down(min(len, SZ_4K) / AES_BLOCK_SIZE, 8);
+			u8 *bs_key = aesbs_lock_key_buf();
+
+			scoped_ksimd() {
+				aesbs_convert_key(bs_key, key->k.rndkeys,
+						  key->nrounds);
+				aesbs_ctr_encrypt(dst, src, bs_key,
+						  key->nrounds, blocks, ctr);
+			}
+			aesbs_unlock_key_buf(bs_key);
+
+			dst += blocks * AES_BLOCK_SIZE;
+			src += blocks * AES_BLOCK_SIZE;
+			len -= blocks * AES_BLOCK_SIZE;
+		}
+		if (len) {
+			scoped_ksimd()
+				aes_ctr_ce_or_neon(dst, src, len, ctr, key,
+						   false);
+		}
+	}
+	return true;
+}
+
+#define aes_xctr_arch aes_xctr_arch
+static bool aes_xctr_arch(u8 *dst, const u8 *src, size_t len, u64 ctr,
+			  const u8 iv[AES_BLOCK_SIZE],
+			  const struct aes_enckey *key)
+{
+	if (unlikely(len == 0))
+		return true;
+
+	if (!static_branch_likely(&have_neon) || unlikely(!may_use_simd()))
+		return false;
+
+	scoped_ksimd() {
+		if (likely(len >= AES_BLOCK_SIZE)) {
+			if (static_branch_likely(&have_aes))
+				ce_aes_xctr_encrypt(dst, src, key->k.rndkeys,
+						    key->nrounds, len, iv, ctr);
+			else
+				neon_aes_xctr_encrypt(dst, src, key->k.rndkeys,
+						      key->nrounds, len, iv,
+						      ctr);
+		} else {
+			/*
+			 * Assembly expects short inputs at the end of a 16-byte
+			 * buffer.
+			 */
+			u8 buf[AES_BLOCK_SIZE];
+			u8 *p = &buf[sizeof(buf) - len];
+
+			memset(buf, 0, sizeof(buf) - len);
+			memcpy(p, src, len);
+			if (static_branch_likely(&have_aes))
+				ce_aes_xctr_encrypt(p, p, key->k.rndkeys,
+						    key->nrounds, len, iv, ctr);
+			else
+				neon_aes_xctr_encrypt(p, p, key->k.rndkeys,
+						      key->nrounds, len, iv,
+						      ctr);
+			memcpy(dst, p, len);
+			memzero_explicit(buf, sizeof(buf));
+		}
+	}
+	return true;
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_CTR */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
-- 
2.98.0


