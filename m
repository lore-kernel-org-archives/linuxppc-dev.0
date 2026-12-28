Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60912606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBrFyR35
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSP5dHJz3c9Z;
	Tue, 29 Dec 2026 09:22:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496565;
	cv=none; b=WSrufyIT2aFfudu9Vcb53iTWM6oBLtftlcV1hH9iA5ZRDFLmotZVp9Z82WVw4nXPEN24QHkozz80vI+jvQYef9ap5xd1RMWoDi/XDB6zaQf2iP0gjwgT9OH7gDxD4ykUVaxZBwM1zg42M6UXpc/pd+Qy0WUF6zWF+0HtG+1tKSuhjSnIly+Ue3Nz9s/aCId0/P/CUIr3vV2Bx0VbjE0yeM1Ez0S9ayhDEYgAkbOt1TOGnl+0iDawG/lK+37h8aBMX8evgMkf7+fHOw5ewErR8IclReko9ry32CcjcOcR96SZvNJVMTh2nA9IX3PJGPZAdFefO6eulELI8PysO5tLjg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496565; c=relaxed/relaxed;
	bh=bcSMDk5xSLXeeLjY2NR/r/6lNZpMWaFA/J4VqNHoF10=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=f6aFXSk52dHp6cFltI90QO6LbbUAfWbWbif1P59w3hfaJkucl/6rnhwjNTTtDF12Olg012zHAgQbcD2sm0VFoQl4vuLR0qCGnmMfUnGLw6PXkkp4ouCBgUk4QlzLywpmgv5B+C9gC68r9Uqic6Tz+s66QBBE/95mTzR8ThmSRjZYOicKmFuBpD7XgWumzs7QEwOa3oEZTozKc2OqDLuDd0TY8eBplXCkmfjc1NtckzcDxIwUHVeVM7NW8kGAVYT8E3mXlQCJBDCE/Hq2MYXwlkbU9ixD+C0+Jph/S0TT9/PfjGZ8AszddwEEK1iK18vXIO6cgNswhHcznFe94EqxBw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBrFyR35; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBrFyR35;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS31lzHz3bm4
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:26 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5BB39611F6;
	Mon, 28 Dec 2026 22:22:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADAB41F000DB;
	Mon, 28 Dec 2026 22:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496540;
	bh=bcSMDk5xSLXeeLjY2NR/r/6lNZpMWaFA/J4VqNHoF10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dBrFyR359DgsgMYwK4B6HJXRHPh4Y1tPLAJKZZEdj6/Cg9DL8I0GAvupPakPPerJo
	 kKJDHI3CpxE1QXZI3OBN6LyicI8+B1olKlmXWy8X1jY2VN+9syW75dVIVbDezM2+WL
	 a67Xu/DvZhCo56SgR/afxnQ+r9Dzv1oPS+1BR7fl+6xeNRPKa97yKKEe3BtClnojbB
	 ezEU8ujJ4bpge1tXK+0lAph3Lp/2Ocsez/TIH+xLh7P+8QRqAaig4rW+L+QmzHE49l
	 YMhk0qDJPfoJCqqZaTsk/mBIV0zAEApHwjtBpBh/xiGFqDjXgNj0eoi5wHiU/Rl39V
	 0Q09S/KaMV5PA==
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
Subject: [PATCH 13/40] lib/crypto: arm64/aes-cbc: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:16 -0800
Message-ID: <20261228222145.1157409-14-ebiggers@kernel.org>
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

Replace the "cbc-aes-ce", "cbc-aes-neon", "cbc-aes-neonbs",
"cts-cbc-aes-ce", and "cts-cbc-aes-neon" crypto_skcipher algorithms with
implementations of the AES-CBC and AES-CBC-CTS library hooks.  This
simplifies the code and results in both the AES-CBC library and
crypto_skcipher being optimized rather than just crypto_skcipher.  It
also fixes the longstanding issue where these optimizations were
disabled by default.

As with ECB, bit-sliced NEON CBC decryption uses 4 KiB chunked on-demand
per-CPU key conversion and falls back to plain NEON when fewer than 8
blocks remain.

Also widen 'blocks' and 'bytes' from int to size_t in
aes_cbc_{en,de}crypt(), aes_cbc_cts_{en,de}crypt(), and
aesbs_cbc_decrypt(), fixing the AAPCS64 32-bit argument handling in
aes_cbc_cts_{en,de}crypt() and aesbs_cbc_decrypt().

Re-enable cts-cbc-aes-lib on arm64 now that the cts template is no
longer needed to utilize the arm64 optimized AES-CBC code.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/crypto/aes-glue.c        | 211 ----------------------------
 arch/arm64/crypto/aes-neonbs-glue.c |  66 ---------
 crypto/aes.c                        |   7 +-
 include/crypto/aes.h                |  20 ---
 lib/crypto/arm64/aes-modes.S        |  30 ++--
 lib/crypto/arm64/aes-neonbs-core.S  |  10 +-
 lib/crypto/arm64/aes.h              | 172 +++++++++++++++++++++--
 7 files changed, 189 insertions(+), 327 deletions(-)

diff --git a/arch/arm64/crypto/aes-glue.c b/arch/arm64/crypto/aes-glue.c
index f54675080994e..f246a3935a109 100644
--- a/arch/arm64/crypto/aes-glue.c
+++ b/arch/arm64/crypto/aes-glue.c
@@ -23,10 +23,6 @@
 #define MODE			"ce"
 #define PRIO			300
 #define aes_expandkey		ce_aes_expandkey
-#define aes_cbc_encrypt		ce_aes_cbc_encrypt
-#define aes_cbc_decrypt		ce_aes_cbc_decrypt
-#define aes_cbc_cts_encrypt	ce_aes_cbc_cts_encrypt
-#define aes_cbc_cts_decrypt	ce_aes_cbc_cts_decrypt
 #define aes_ctr_encrypt		ce_aes_ctr_encrypt
 #define aes_xctr_encrypt	ce_aes_xctr_encrypt
 #define aes_xts_encrypt		ce_aes_xts_encrypt
@@ -35,10 +31,6 @@ MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS/XCTR using ARMv8 Crypto Extensions");
 #else
 #define MODE			"neon"
 #define PRIO			200
-#define aes_cbc_encrypt		neon_aes_cbc_encrypt
-#define aes_cbc_decrypt		neon_aes_cbc_decrypt
-#define aes_cbc_cts_encrypt	neon_aes_cbc_cts_encrypt
-#define aes_cbc_cts_decrypt	neon_aes_cbc_cts_decrypt
 #define aes_ctr_encrypt		neon_aes_ctr_encrypt
 #define aes_xctr_encrypt	neon_aes_xctr_encrypt
 #define aes_xts_encrypt		neon_aes_xts_encrypt
@@ -46,12 +38,10 @@ MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS/XCTR using ARMv8 Crypto Extensions");
 MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS/XCTR using ARMv8 NEON");
 #endif
 #if defined(USE_V8_CRYPTO_EXTENSIONS) || !IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
-MODULE_ALIAS_CRYPTO("cbc(aes)");
 MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
 MODULE_ALIAS_CRYPTO("xctr(aes)");
 #endif
-MODULE_ALIAS_CRYPTO("cts(cbc(aes))");
 
 MODULE_AUTHOR("Ard Biesheuvel <ard.biesheuvel@linaro.org>");
 MODULE_IMPORT_NS("CRYPTO_INTERNAL");
@@ -87,174 +77,6 @@ static int __maybe_unused xts_set_key(struct crypto_skcipher *tfm,
 	return ret;
 }
 
-static int cbc_encrypt_walk(struct skcipher_request *req,
-			    struct skcipher_walk *walk)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err = 0, rounds = 6 + ctx->key_length / 4;
-	unsigned int blocks;
-
-	while ((blocks = (walk->nbytes / AES_BLOCK_SIZE))) {
-		scoped_ksimd()
-			aes_cbc_encrypt(walk->dst.virt.addr, walk->src.virt.addr,
-					ctx->key_enc, rounds, blocks, walk->iv);
-		err = skcipher_walk_done(walk, walk->nbytes % AES_BLOCK_SIZE);
-	}
-	return err;
-}
-
-static int __maybe_unused cbc_encrypt(struct skcipher_request *req)
-{
-	struct skcipher_walk walk;
-	int err;
-
-	err = skcipher_walk_virt(&walk, req, false);
-	if (err)
-		return err;
-	return cbc_encrypt_walk(req, &walk);
-}
-
-static int cbc_decrypt_walk(struct skcipher_request *req,
-			    struct skcipher_walk *walk)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err = 0, rounds = 6 + ctx->key_length / 4;
-	unsigned int blocks;
-
-	while ((blocks = (walk->nbytes / AES_BLOCK_SIZE))) {
-		scoped_ksimd()
-			aes_cbc_decrypt(walk->dst.virt.addr, walk->src.virt.addr,
-					ctx->key_dec, rounds, blocks, walk->iv);
-		err = skcipher_walk_done(walk, walk->nbytes % AES_BLOCK_SIZE);
-	}
-	return err;
-}
-
-static int __maybe_unused cbc_decrypt(struct skcipher_request *req)
-{
-	struct skcipher_walk walk;
-	int err;
-
-	err = skcipher_walk_virt(&walk, req, false);
-	if (err)
-		return err;
-	return cbc_decrypt_walk(req, &walk);
-}
-
-static int cts_cbc_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err, rounds = 6 + ctx->key_length / 4;
-	int cbc_blocks = DIV_ROUND_UP(req->cryptlen, AES_BLOCK_SIZE) - 2;
-	struct scatterlist *src = req->src, *dst = req->dst;
-	struct scatterlist sg_src[2], sg_dst[2];
-	struct skcipher_request subreq;
-	struct skcipher_walk walk;
-
-	skcipher_request_set_tfm(&subreq, tfm);
-	skcipher_request_set_callback(&subreq, skcipher_request_flags(req),
-				      NULL, NULL);
-
-	if (req->cryptlen <= AES_BLOCK_SIZE) {
-		if (req->cryptlen < AES_BLOCK_SIZE)
-			return -EINVAL;
-		cbc_blocks = 1;
-	}
-
-	if (cbc_blocks > 0) {
-		skcipher_request_set_crypt(&subreq, req->src, req->dst,
-					   cbc_blocks * AES_BLOCK_SIZE,
-					   req->iv);
-
-		err = skcipher_walk_virt(&walk, &subreq, false) ?:
-		      cbc_encrypt_walk(&subreq, &walk);
-		if (err)
-			return err;
-
-		if (req->cryptlen == AES_BLOCK_SIZE)
-			return 0;
-
-		dst = src = scatterwalk_ffwd(sg_src, req->src, subreq.cryptlen);
-		if (req->dst != req->src)
-			dst = scatterwalk_ffwd(sg_dst, req->dst,
-					       subreq.cryptlen);
-	}
-
-	/* handle ciphertext stealing */
-	skcipher_request_set_crypt(&subreq, src, dst,
-				   req->cryptlen - cbc_blocks * AES_BLOCK_SIZE,
-				   req->iv);
-
-	err = skcipher_walk_virt(&walk, &subreq, false);
-	if (err)
-		return err;
-
-	scoped_ksimd()
-		aes_cbc_cts_encrypt(walk.dst.virt.addr, walk.src.virt.addr,
-				    ctx->key_enc, rounds, walk.nbytes, walk.iv);
-
-	return skcipher_walk_done(&walk, 0);
-}
-
-static int cts_cbc_decrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err, rounds = 6 + ctx->key_length / 4;
-	int cbc_blocks = DIV_ROUND_UP(req->cryptlen, AES_BLOCK_SIZE) - 2;
-	struct scatterlist *src = req->src, *dst = req->dst;
-	struct scatterlist sg_src[2], sg_dst[2];
-	struct skcipher_request subreq;
-	struct skcipher_walk walk;
-
-	skcipher_request_set_tfm(&subreq, tfm);
-	skcipher_request_set_callback(&subreq, skcipher_request_flags(req),
-				      NULL, NULL);
-
-	if (req->cryptlen <= AES_BLOCK_SIZE) {
-		if (req->cryptlen < AES_BLOCK_SIZE)
-			return -EINVAL;
-		cbc_blocks = 1;
-	}
-
-	if (cbc_blocks > 0) {
-		skcipher_request_set_crypt(&subreq, req->src, req->dst,
-					   cbc_blocks * AES_BLOCK_SIZE,
-					   req->iv);
-
-		err = skcipher_walk_virt(&walk, &subreq, false) ?:
-		      cbc_decrypt_walk(&subreq, &walk);
-		if (err)
-			return err;
-
-		if (req->cryptlen == AES_BLOCK_SIZE)
-			return 0;
-
-		dst = src = scatterwalk_ffwd(sg_src, req->src, subreq.cryptlen);
-		if (req->dst != req->src)
-			dst = scatterwalk_ffwd(sg_dst, req->dst,
-					       subreq.cryptlen);
-	}
-
-	/* handle ciphertext stealing */
-	skcipher_request_set_crypt(&subreq, src, dst,
-				   req->cryptlen - cbc_blocks * AES_BLOCK_SIZE,
-				   req->iv);
-
-	err = skcipher_walk_virt(&walk, &subreq, false);
-	if (err)
-		return err;
-
-	scoped_ksimd()
-		aes_cbc_cts_decrypt(walk.dst.virt.addr, walk.src.virt.addr,
-				    ctx->key_dec, rounds, walk.nbytes, walk.iv);
-
-	return skcipher_walk_done(&walk, 0);
-}
-
 static int __maybe_unused xctr_encrypt(struct skcipher_request *req)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
@@ -482,22 +304,6 @@ static int __maybe_unused xts_decrypt(struct skcipher_request *req)
 }
 
 static struct skcipher_alg aes_algs[] = { {
-#if defined(USE_V8_CRYPTO_EXTENSIONS) || !IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
-	.base = {
-		.cra_name		= "cbc(aes)",
-		.cra_driver_name	= "cbc-aes-" MODE,
-		.cra_priority		= PRIO,
-		.cra_blocksize		= AES_BLOCK_SIZE,
-		.cra_ctxsize		= sizeof(struct crypto_aes_ctx),
-		.cra_module		= THIS_MODULE,
-	},
-	.min_keysize	= AES_MIN_KEY_SIZE,
-	.max_keysize	= AES_MAX_KEY_SIZE,
-	.ivsize		= AES_BLOCK_SIZE,
-	.setkey		= skcipher_aes_setkey,
-	.encrypt	= cbc_encrypt,
-	.decrypt	= cbc_decrypt,
-}, {
 	.base = {
 		.cra_name		= "ctr(aes)",
 		.cra_driver_name	= "ctr-aes-" MODE,
@@ -545,23 +351,6 @@ static struct skcipher_alg aes_algs[] = { {
 	.setkey		= xts_set_key,
 	.encrypt	= xts_encrypt,
 	.decrypt	= xts_decrypt,
-}, {
-#endif
-	.base = {
-		.cra_name		= "cts(cbc(aes))",
-		.cra_driver_name	= "cts-cbc-aes-" MODE,
-		.cra_priority		= PRIO,
-		.cra_blocksize		= AES_BLOCK_SIZE,
-		.cra_ctxsize		= sizeof(struct crypto_aes_ctx),
-		.cra_module		= THIS_MODULE,
-	},
-	.min_keysize	= AES_MIN_KEY_SIZE,
-	.max_keysize	= AES_MAX_KEY_SIZE,
-	.ivsize		= AES_BLOCK_SIZE,
-	.walksize	= 2 * AES_BLOCK_SIZE,
-	.setkey		= skcipher_aes_setkey,
-	.encrypt	= cts_cbc_encrypt,
-	.decrypt	= cts_cbc_decrypt,
 } };
 
 static void aes_exit(void)
diff --git a/arch/arm64/crypto/aes-neonbs-glue.c b/arch/arm64/crypto/aes-neonbs-glue.c
index c1eb3ce8f2e32..7f531dc7e171b 100644
--- a/arch/arm64/crypto/aes-neonbs-glue.c
+++ b/arch/arm64/crypto/aes-neonbs-glue.c
@@ -20,7 +20,6 @@ MODULE_DESCRIPTION("Bit sliced AES using NEON instructions");
 MODULE_IMPORT_NS("CRYPTO_INTERNAL");
 MODULE_LICENSE("GPL v2");
 
-MODULE_ALIAS_CRYPTO("cbc(aes)");
 MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
 
@@ -90,56 +89,6 @@ static int aesbs_cbc_ctr_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 	return err;
 }
 
-static int cbc_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct aesbs_cbc_ctr_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	int err;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while (walk.nbytes >= AES_BLOCK_SIZE) {
-		unsigned int blocks = walk.nbytes / AES_BLOCK_SIZE;
-
-		/* fall back to the non-bitsliced NEON implementation */
-		scoped_ksimd()
-			neon_aes_cbc_encrypt(walk.dst.virt.addr,
-					     walk.src.virt.addr,
-					     ctx->enc, ctx->key.rounds, blocks,
-					     walk.iv);
-		err = skcipher_walk_done(&walk, walk.nbytes % AES_BLOCK_SIZE);
-	}
-	return err;
-}
-
-static int cbc_decrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct aesbs_cbc_ctr_ctx *ctx = crypto_skcipher_ctx(tfm);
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
-			aesbs_cbc_decrypt(walk.dst.virt.addr, walk.src.virt.addr,
-					  ctx->key.rk, ctx->key.rounds, blocks,
-					  walk.iv);
-		err = skcipher_walk_done(&walk,
-					 walk.nbytes - blocks * AES_BLOCK_SIZE);
-	}
-
-	return err;
-}
-
 static int ctr_encrypt(struct skcipher_request *req)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
@@ -329,21 +278,6 @@ static int xts_decrypt(struct skcipher_request *req)
 }
 
 static struct skcipher_alg aes_algs[] = { {
-	.base.cra_name		= "cbc(aes)",
-	.base.cra_driver_name	= "cbc-aes-neonbs",
-	.base.cra_priority	= 250,
-	.base.cra_blocksize	= AES_BLOCK_SIZE,
-	.base.cra_ctxsize	= sizeof(struct aesbs_cbc_ctr_ctx),
-	.base.cra_module	= THIS_MODULE,
-
-	.min_keysize		= AES_MIN_KEY_SIZE,
-	.max_keysize		= AES_MAX_KEY_SIZE,
-	.walksize		= 8 * AES_BLOCK_SIZE,
-	.ivsize			= AES_BLOCK_SIZE,
-	.setkey			= aesbs_cbc_ctr_setkey,
-	.encrypt		= cbc_encrypt,
-	.decrypt		= cbc_decrypt,
-}, {
 	.base.cra_name		= "ctr(aes)",
 	.base.cra_driver_name	= "ctr-aes-neonbs",
 	.base.cra_priority	= 250,
diff --git a/crypto/aes.c b/crypto/aes.c
index ee9630b675342..2b5838f759381 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -649,7 +649,8 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "cbc(aes)",
 		.base.cra_driver_name = "cbc-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
@@ -671,14 +672,14 @@ static struct skcipher_alg skcipher_algs[] = {
 	 */
 #if IS_ENABLED(CONFIG_CRYPTO_CTS) && \
 	!(IS_ENABLED(CONFIG_ARM) || \
-	  IS_ENABLED(CONFIG_ARM64) || \
 	  IS_ENABLED(CONFIG_PPC) || \
 	  IS_ENABLED(CONFIG_S390))
 	{
 		.base.cra_name = "cts(cbc(aes))",
 		.base.cra_driver_name = "cts-cbc-aes-lib",
 		/* 10 above cts(cbc-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 582893c8c4357..0c1659a30bed1 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -200,16 +200,6 @@ int ce_aes_expandkey(struct crypto_aes_ctx *ctx, const u8 *in_key,
 		     unsigned int key_len);
 asmlinkage void neon_aes_ecb_encrypt(u8 out[], u8 const in[], u32 const rk[],
 				     int rounds, size_t blocks);
-asmlinkage void neon_aes_cbc_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				     int rounds, int blocks, u8 iv[]);
-asmlinkage void neon_aes_cbc_decrypt(u8 out[], u8 const in[], u32 const rk[],
-				     int rounds, int blocks, u8 iv[]);
-asmlinkage void neon_aes_cbc_cts_encrypt(u8 out[], u8 const in[],
-					 u32 const rk[], int rounds, int bytes,
-					 u8 const iv[]);
-asmlinkage void neon_aes_cbc_cts_decrypt(u8 out[], u8 const in[],
-					 u32 const rk[], int rounds, int bytes,
-					 u8 const iv[]);
 asmlinkage void neon_aes_ctr_encrypt(u8 out[], u8 const in[], u32 const rk[],
 				     int rounds, int bytes, u8 ctr[]);
 asmlinkage void neon_aes_xctr_encrypt(u8 out[], u8 const in[], u32 const rk[],
@@ -222,14 +212,6 @@ asmlinkage void neon_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
 				     int rounds, int bytes, u32 const rk2[],
 				     u8 iv[], int first);
 
-asmlinkage void ce_aes_cbc_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks, u8 iv[]);
-asmlinkage void ce_aes_cbc_decrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks, u8 iv[]);
-asmlinkage void ce_aes_cbc_cts_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				       int rounds, int bytes, u8 const iv[]);
-asmlinkage void ce_aes_cbc_cts_decrypt(u8 out[], u8 const in[], u32 const rk[],
-				       int rounds, int bytes, u8 const iv[]);
 asmlinkage void ce_aes_ctr_encrypt(u8 out[], u8 const in[], u32 const rk[],
 				   int rounds, int bytes, u8 ctr[]);
 asmlinkage void ce_aes_xctr_encrypt(u8 out[], u8 const in[], u32 const rk[],
@@ -246,8 +228,6 @@ asmlinkage void ce_aes_mac_update(u8 const in[], u32 const rk[], int rounds,
 				  int enc_after);
 
 asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
-asmlinkage void aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
 asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
 				  int rounds, int blocks, u8 iv[]);
 asmlinkage void aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[],
diff --git a/lib/crypto/arm64/aes-modes.S b/lib/crypto/arm64/aes-modes.S
index 0cae36d05075c..8d99d6cc3a5c6 100644
--- a/lib/crypto/arm64/aes-modes.S
+++ b/lib/crypto/arm64/aes-modes.S
@@ -115,11 +115,12 @@ AES_FUNC_END(aes_ecb_decrypt)
 #endif /* CONFIG_CRYPTO_LIB_AES_ECB */
 
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
 	/*
-	 * aes_cbc_encrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		   int blocks, u8 iv[])
-	 * aes_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		   int blocks, u8 iv[])
+	 * aes_cbc_encrypt(u8 out[], const u8 in[], const u32 rk[], int rounds,
+	 *		   size_t blocks, u8 iv[])
+	 * aes_cbc_decrypt(u8 out[], const u8 in[], const u32 rk[], int rounds,
+	 *		   size_t blocks, u8 iv[])
 	 */
 
 AES_FUNC_START(aes_cbc_encrypt)
@@ -127,7 +128,7 @@ AES_FUNC_START(aes_cbc_encrypt)
 	enc_prepare	w3, x2, x6
 
 .Lcbcencloop4x:
-	subs		w4, w4, #4
+	subs		x4, x4, #4
 	bmi		.Lcbcenc1x
 	ld1		{v0.16b-v3.16b}, [x1], #64	/* get 4 pt blocks */
 	eor		v0.16b, v0.16b, v4.16b		/* ..and xor with iv */
@@ -142,14 +143,14 @@ AES_FUNC_START(aes_cbc_encrypt)
 	mov		v4.16b, v3.16b
 	b		.Lcbcencloop4x
 .Lcbcenc1x:
-	adds		w4, w4, #4
+	adds		x4, x4, #4
 	beq		.Lcbcencout
 .Lcbcencloop:
 	ld1		{v0.16b}, [x1], #16		/* get next pt block */
 	eor		v4.16b, v4.16b, v0.16b		/* ..and xor with iv */
 	encrypt_block	v4, w3, x2, x6, w7
 	st1		{v4.16b}, [x0], #16
-	subs		w4, w4, #1
+	subs		x4, x4, #1
 	bne		.Lcbcencloop
 .Lcbcencout:
 	st1		{v4.16b}, [x5]			/* return iv */
@@ -162,7 +163,7 @@ AES_FUNC_START(aes_cbc_decrypt)
 	dec_prepare	w3, x2, x6
 
 .LcbcdecloopNx:
-	subs		w4, w4, #MAX_STRIDE
+	subs		x4, x4, #MAX_STRIDE
 	bmi		.Lcbcdec1x
 	ld1		{v0.16b-v3.16b}, [x1], #64	/* get 4 ct blocks */
 #if MAX_STRIDE == 5
@@ -195,7 +196,7 @@ AES_FUNC_START(aes_cbc_decrypt)
 ST5(	st1		{v4.16b}, [x0], #16		)
 	b		.LcbcdecloopNx
 .Lcbcdec1x:
-	adds		w4, w4, #MAX_STRIDE
+	adds		x4, x4, #MAX_STRIDE
 	beq		.Lcbcdecout
 .Lcbcdecloop:
 	ld1		{v1.16b}, [x1], #16		/* get next ct block */
@@ -204,7 +205,7 @@ ST5(	st1		{v4.16b}, [x0], #16		)
 	eor		v0.16b, v0.16b, cbciv.16b	/* xor with iv => pt */
 	mov		cbciv.16b, v1.16b		/* ct is next iv */
 	st1		{v0.16b}, [x0], #16
-	subs		w4, w4, #1
+	subs		x4, x4, #1
 	bne		.Lcbcdecloop
 .Lcbcdecout:
 	st1		{cbciv.16b}, [x5]		/* return iv */
@@ -214,10 +215,10 @@ AES_FUNC_END(aes_cbc_decrypt)
 
 
 	/*
-	 * aes_cbc_cts_encrypt(u8 out[], u8 const in[], u32 const rk[],
-	 *		       int rounds, int bytes, u8 const iv[])
-	 * aes_cbc_cts_decrypt(u8 out[], u8 const in[], u32 const rk[],
-	 *		       int rounds, int bytes, u8 const iv[])
+	 * aes_cbc_cts_encrypt(u8 out[], const u8 in[], const u32 rk[],
+	 *		       int rounds, size_t bytes, const u8 iv[])
+	 * aes_cbc_cts_decrypt(u8 out[], const u8 in[], const u32 rk[],
+	 *		       int rounds, size_t bytes, const u8 iv[])
 	 */
 
 AES_FUNC_START(aes_cbc_cts_encrypt)
@@ -277,6 +278,7 @@ AES_FUNC_START(aes_cbc_cts_decrypt)
 	st1		{v0.16b}, [x0]
 	ret
 AES_FUNC_END(aes_cbc_cts_decrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_CBC */
 
 	.section	".rodata", "a"
 	.align		6
diff --git a/lib/crypto/arm64/aes-neonbs-core.S b/lib/crypto/arm64/aes-neonbs-core.S
index e63f73e75ac92..506fc4ad5d741 100644
--- a/lib/crypto/arm64/aes-neonbs-core.S
+++ b/lib/crypto/arm64/aes-neonbs-core.S
@@ -634,9 +634,12 @@ SYM_FUNC_START(aesbs_ecb_decrypt)
 SYM_FUNC_END(aesbs_ecb_decrypt)
 #endif /* CONFIG_CRYPTO_LIB_AES_ECB */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
 	/*
-	 * aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		     int blocks, u8 iv[])
+	 * aesbs_cbc_decrypt(u8 out[], const u8 in[], const u8 rk[], int rounds,
+	 *		     size_t blocks, u8 iv[])
+	 *
+	 * Requires blocks > 0.
 	 */
 	.align		4
 SYM_FUNC_START(aesbs_cbc_decrypt)
@@ -651,7 +654,7 @@ SYM_FUNC_START(aesbs_cbc_decrypt)
 
 99:	mov		x6, #1
 	lsl		x6, x6, x23
-	subs		w23, w23, #8
+	subs		x23, x23, #8
 	csel		x23, x23, xzr, pl
 	csel		x6, x6, xzr, mi
 
@@ -724,6 +727,7 @@ SYM_FUNC_START(aesbs_cbc_decrypt)
 2:	frame_pop
 	ret
 SYM_FUNC_END(aesbs_cbc_decrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_CBC */
 
 #if IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
 	.macro		next_tweak, out, in, const, tmp
diff --git a/lib/crypto/arm64/aes.h b/lib/crypto/arm64/aes.h
index aca7c819e9ced..ec7c9d5bd123b 100644
--- a/lib/crypto/arm64/aes.h
+++ b/lib/crypto/arm64/aes.h
@@ -134,19 +134,11 @@ int ce_aes_expandkey(struct crypto_aes_ctx *ctx, const u8 *in_key,
 }
 EXPORT_SYMBOL(ce_aes_expandkey);
 
-EXPORT_SYMBOL_NS_GPL(neon_aes_cbc_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(neon_aes_cbc_decrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(neon_aes_cbc_cts_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(neon_aes_cbc_cts_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_ctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_xctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(neon_aes_xts_decrypt, "CRYPTO_INTERNAL");
 
-EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_decrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_cts_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_cts_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_ctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_xctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_xts_encrypt, "CRYPTO_INTERNAL");
@@ -158,7 +150,6 @@ EXPORT_SYMBOL_NS_GPL(ce_aes_mac_update, "CRYPTO_INTERNAL");
 #if IS_MODULE(CONFIG_CRYPTO_AES_ARM64_BS)
 EXPORT_SYMBOL_NS_GPL(neon_aes_ecb_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_convert_key, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_cbc_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_ctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_xts_decrypt, "CRYPTO_INTERNAL");
@@ -214,7 +205,8 @@ static bool aes_cbcmac_blocks_arch(u8 h[AES_BLOCK_SIZE],
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC_MACS */
 
-#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB) || \
+	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
 /*
  * The NEON bit-sliced format for AES keys is quite large, at 1.7 KiB per key.
  * To avoid bloating the library's AES key structure on all arm64 CPUs (even
@@ -371,6 +363,166 @@ static bool aes_ecb_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_ECB */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
+asmlinkage void ce_aes_cbc_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				   int rounds, size_t blocks, u8 iv[]);
+asmlinkage void ce_aes_cbc_decrypt(u8 out[], const u8 in[], const u32 rk[],
+				   int rounds, size_t blocks, u8 iv[]);
+asmlinkage void ce_aes_cbc_cts_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				       int rounds, size_t bytes, const u8 iv[]);
+asmlinkage void ce_aes_cbc_cts_decrypt(u8 out[], const u8 in[], const u32 rk[],
+				       int rounds, size_t bytes, const u8 iv[]);
+asmlinkage void neon_aes_cbc_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				     int rounds, size_t blocks, u8 iv[]);
+asmlinkage void neon_aes_cbc_decrypt(u8 out[], const u8 in[], const u32 rk[],
+				     int rounds, size_t blocks, u8 iv[]);
+asmlinkage void neon_aes_cbc_cts_encrypt(u8 out[], const u8 in[],
+					 const u32 rk[], int rounds,
+					 size_t bytes, const u8 iv[]);
+asmlinkage void neon_aes_cbc_cts_decrypt(u8 out[], const u8 in[],
+					 const u32 rk[], int rounds,
+					 size_t bytes, const u8 iv[]);
+asmlinkage void aesbs_cbc_decrypt(u8 out[], const u8 in[], const u8 rk[],
+				  int rounds, size_t blocks, u8 iv[]);
+
+static void aes_cbc_encrypt_ksimd(u8 *dst, const u8 *src, size_t len,
+				  u8 iv[AES_BLOCK_SIZE],
+				  const struct aes_enckey *key)
+{
+	if (static_branch_likely(&have_aes))
+		ce_aes_cbc_encrypt(dst, src, key->k.rndkeys, key->nrounds,
+				   len / AES_BLOCK_SIZE, iv);
+	else
+		neon_aes_cbc_encrypt(dst, src, key->k.rndkeys, key->nrounds,
+				     len / AES_BLOCK_SIZE, iv);
+}
+
+static bool aes_cbc_decrypt_arm64(u8 *dst, const u8 *src, size_t cbc_len,
+				  u8 iv[AES_BLOCK_SIZE],
+				  const struct aes_key *key, size_t cts_len)
+{
+	size_t blocks = cbc_len / AES_BLOCK_SIZE;
+
+	if (!static_branch_likely(&have_neon) || unlikely(!may_use_simd()))
+		return false;
+
+	if (static_branch_likely(&have_aes)) {
+		scoped_ksimd() {
+			if (blocks) {
+				ce_aes_cbc_decrypt(dst, src,
+						   key->inv_k.inv_rndkeys,
+						   key->nrounds, blocks, iv);
+				dst += cbc_len;
+				src += cbc_len;
+			}
+			if (cts_len)
+				ce_aes_cbc_cts_decrypt(dst, src,
+						       key->inv_k.inv_rndkeys,
+						       key->nrounds, cts_len,
+						       iv);
+		}
+		return true;
+	}
+
+	while (aesbs_key_buf && blocks >= 8) {
+		size_t n = min(blocks, SZ_4K / AES_BLOCK_SIZE);
+		u8 *bs_key = aesbs_lock_key_buf();
+
+		scoped_ksimd() {
+			aesbs_convert_key(bs_key, key->k.rndkeys, key->nrounds);
+			aesbs_cbc_decrypt(dst, src, bs_key, key->nrounds, n,
+					  iv);
+		}
+		aesbs_unlock_key_buf(bs_key);
+
+		dst += n * AES_BLOCK_SIZE;
+		src += n * AES_BLOCK_SIZE;
+		blocks -= n;
+	}
+	if (blocks || cts_len) {
+		scoped_ksimd() {
+			if (blocks) {
+				neon_aes_cbc_decrypt(dst, src,
+						     key->inv_k.inv_rndkeys,
+						     key->nrounds, blocks, iv);
+				dst += blocks * AES_BLOCK_SIZE;
+				src += blocks * AES_BLOCK_SIZE;
+			}
+			if (cts_len)
+				neon_aes_cbc_cts_decrypt(dst, src,
+							 key->inv_k.inv_rndkeys,
+							 key->nrounds, cts_len,
+							 iv);
+		}
+	}
+	return true;
+}
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_cbc_encrypt_arch aes_cbc_encrypt_arch
+static bool aes_cbc_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 iv[AES_BLOCK_SIZE],
+				 const struct aes_enckey *key)
+{
+	if (!static_branch_likely(&have_neon) || unlikely(!may_use_simd()))
+		return false;
+
+	scoped_ksimd()
+		aes_cbc_encrypt_ksimd(dst, src, len, iv, key);
+	return true;
+}
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_cbc_decrypt_arch aes_cbc_decrypt_arch
+static bool aes_cbc_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 iv[AES_BLOCK_SIZE],
+				 const struct aes_key *key)
+{
+	return aes_cbc_decrypt_arm64(dst, src, len, iv, key, 0);
+}
+
+/* len can be any value greater than AES_BLOCK_SIZE here. */
+#define aes_cbc_cts_encrypt_arch aes_cbc_cts_encrypt_arch
+static bool aes_cbc_cts_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				     u8 iv[AES_BLOCK_SIZE],
+				     const struct aes_enckey *key)
+{
+	size_t cbc_len = round_down(len - AES_BLOCK_SIZE - 1, AES_BLOCK_SIZE);
+
+	if (!static_branch_likely(&have_neon) || unlikely(!may_use_simd()))
+		return false;
+
+	scoped_ksimd() {
+		if (cbc_len) {
+			aes_cbc_encrypt_ksimd(dst, src, cbc_len, iv, key);
+			dst += cbc_len;
+			src += cbc_len;
+		}
+		/* Encrypt the last 17 to 32 bytes. */
+		if (static_branch_likely(&have_aes))
+			ce_aes_cbc_cts_encrypt(dst, src, key->k.rndkeys,
+					       key->nrounds, len - cbc_len, iv);
+		else
+			neon_aes_cbc_cts_encrypt(dst, src, key->k.rndkeys,
+						 key->nrounds, len - cbc_len,
+						 iv);
+	}
+	return true;
+}
+
+/* len can be any value greater than AES_BLOCK_SIZE here. */
+#define aes_cbc_cts_decrypt_arch aes_cbc_cts_decrypt_arch
+static bool aes_cbc_cts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				     u8 iv[AES_BLOCK_SIZE],
+				     const struct aes_key *key)
+{
+	size_t cbc_len = round_down(len - AES_BLOCK_SIZE - 1, AES_BLOCK_SIZE);
+
+	/* Decrypt any full CBC blocks, then the last 17 to 32 bytes. */
+	return aes_cbc_decrypt_arm64(dst, src, cbc_len, iv, key, len - cbc_len);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_CBC */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
-- 
2.98.0


