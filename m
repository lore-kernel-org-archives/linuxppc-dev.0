Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B165D606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnOaJltB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSP3zrjz3bkb;
	Tue, 29 Dec 2026 09:22:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496565;
	cv=none; b=Q2bZRZuJY8/dApYEKEzBtJvesohRQOtuzRjGavRqqdnjHmkSLGX7VfWQ+BcR6h/p7DYWHXGLvTmSF0V8UdxG6yhy36z2ZfOqjMDLqwTEeRJhbFnlym1sRvJIDsW9oCRvLVJ/QOMC7Qj0rfHkIOQBM2Em5/gRgXuw0ef1sLfYOM9awK3hG+M2AeW4lugPPTfwTydjyi1C4PtJfU7PwWSRtXlVtrrVGEN9cOr1L9KZer+hjd0jqy+TqopODM1ilKS8KdKZMDTXFZV4wyEwMbhAEEEuytGy4f+GodGDQAT6GRQ/GwlVqn17zsaIGGCPccM4rDZUWq7qc5TXzmZVPVDIPw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496565; c=relaxed/relaxed;
	bh=6wDNpUT6dGni3HGX9+RVecd+J3P60Ef1wOKZ1+Uea9k=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bjNfaVSJlYh6fqSHiuEVL6diUpeF9OSZtK4ENakz/Xc5a40JjoUd/CL9B4pvO/vdyNAxI/MQkjXiihDbDRugavJ4hU5WuhO+ASYASA9XBFR2t2teMqKc7WymHf6zUSooNULLooeQlRwPpOL/8cHJmdH4GUXWYkAcEcs38BxFUqD4X8uKU12QuTK07ylzlx6q5zSBR5ScHHmHN6PrhuTErZy3SG8dJwESYPvSQD4KUnqJLpwsVxyC8gZPC6Usn7VBjgORI2LSNRMdulpmN7tdh7QqX4gM+Sn2IwB9kzjAzoewSFOaBvZfIls5KXMLwU8g8a0y5ybKJh+AwWdGlfvtCQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnOaJltB; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnOaJltB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS368kdz3bmq
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D961161228;
	Mon, 28 Dec 2026 22:22:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 538331F000DD;
	Mon, 28 Dec 2026 22:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496544;
	bh=6wDNpUT6dGni3HGX9+RVecd+J3P60Ef1wOKZ1+Uea9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EnOaJltBwlgua0JrJOnSv4P8ylLyZj1yk1jXZkrDE6u7bKAqGuM2w4R8KN6n98fiz
	 PTTWUW0gUP1LTyeknvaGmz+w4wSwVCQhpgP8kLElyzCtl8IqnUZGEGnAbroih5A4s1
	 0XpsWIkV5Fuy+prvyJ45jIoYD9FEL9JalrfVZArCfWyqQ8yA72UcTx58ZVVEbymCNM
	 iRAjHiOHYyAU2zHjGZqujR+8DbDPhQknQ8alRU1he2pV5dOY2TYs38/EnrqYc7ME7c
	 8+j/J7Xy0SDb/SOo+2Im8ssI7j5izD2AyKevdcjYrRezDHKmEf8sI/BNM4e47RxIjS
	 Cf8KvSvMT75Og==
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
Subject: [PATCH 22/40] lib/crypto: arm/aes-cbc: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:25 -0800
Message-ID: <20261228222145.1157409-23-ebiggers@kernel.org>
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

Replace the "cbc-aes-ce", "cts-cbc-aes-ce", and "cbc-aes-neonbs"
crypto_skcipher algorithms with implementations of the AES-CBC and
AES-CBC-CTS library hooks.  This simplifies the code and results in both
the AES-CBC library and crypto_skcipher being optimized rather than just
crypto_skcipher.  It also fixes the longstanding issue where these
optimizations were disabled by default.

Process inputs in 4 KiB chunks to limit preemption-disabled latency.
(Previously it relied on skcipher_walk's undocumented behavior of
handing back at most PAGE_SIZE per step.)  As with ECB, bit-sliced NEON
CBC decryption uses on-demand per-CPU key conversion.

Re-enable cts-cbc-aes-lib on ARM now that the cts template is no longer
needed to utilize the ARM optimized AES-CBC code.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm/crypto/aes-ce-glue.c     | 205 ------------------------------
 arch/arm/crypto/aes-neonbs-glue.c | 102 ---------------
 crypto/aes.c                      |   9 +-
 include/crypto/aes.h              |  10 --
 lib/crypto/arm/aes-ce-core.S      |   2 +
 lib/crypto/arm/aes-neonbs-core.S  |   2 +
 lib/crypto/arm/aes.h              | 151 +++++++++++++++++++++-
 7 files changed, 154 insertions(+), 327 deletions(-)

diff --git a/arch/arm/crypto/aes-ce-glue.c b/arch/arm/crypto/aes-ce-glue.c
index bfb0dd72441c5..9f774a20c1180 100644
--- a/arch/arm/crypto/aes-ce-glue.c
+++ b/arch/arm/crypto/aes-ce-glue.c
@@ -135,182 +135,6 @@ static int xts_set_key(struct crypto_skcipher *tfm, const u8 *in_key,
 	return ret;
 }
 
-static int cbc_encrypt_walk(struct skcipher_request *req,
-			    struct skcipher_walk *walk)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	unsigned int blocks;
-	int err = 0;
-
-	while ((blocks = (walk->nbytes / AES_BLOCK_SIZE))) {
-		kernel_neon_begin();
-		ce_aes_cbc_encrypt(walk->dst.virt.addr, walk->src.virt.addr,
-				   ctx->key_enc, num_rounds(ctx), blocks,
-				   walk->iv);
-		kernel_neon_end();
-		err = skcipher_walk_done(walk, walk->nbytes % AES_BLOCK_SIZE);
-	}
-	return err;
-}
-
-static int cbc_encrypt(struct skcipher_request *req)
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
-	unsigned int blocks;
-	int err = 0;
-
-	while ((blocks = (walk->nbytes / AES_BLOCK_SIZE))) {
-		kernel_neon_begin();
-		ce_aes_cbc_decrypt(walk->dst.virt.addr, walk->src.virt.addr,
-				   ctx->key_dec, num_rounds(ctx), blocks,
-				   walk->iv);
-		kernel_neon_end();
-		err = skcipher_walk_done(walk, walk->nbytes % AES_BLOCK_SIZE);
-	}
-	return err;
-}
-
-static int cbc_decrypt(struct skcipher_request *req)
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
-	int cbc_blocks = DIV_ROUND_UP(req->cryptlen, AES_BLOCK_SIZE) - 2;
-	struct scatterlist *src = req->src, *dst = req->dst;
-	struct scatterlist sg_src[2], sg_dst[2];
-	struct skcipher_request subreq;
-	struct skcipher_walk walk;
-	int err;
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
-	kernel_neon_begin();
-	ce_aes_cbc_cts_encrypt(walk.dst.virt.addr, walk.src.virt.addr,
-			       ctx->key_enc, num_rounds(ctx), walk.nbytes,
-			       walk.iv);
-	kernel_neon_end();
-
-	return skcipher_walk_done(&walk, 0);
-}
-
-static int cts_cbc_decrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int cbc_blocks = DIV_ROUND_UP(req->cryptlen, AES_BLOCK_SIZE) - 2;
-	struct scatterlist *src = req->src, *dst = req->dst;
-	struct scatterlist sg_src[2], sg_dst[2];
-	struct skcipher_request subreq;
-	struct skcipher_walk walk;
-	int err;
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
-	kernel_neon_begin();
-	ce_aes_cbc_cts_decrypt(walk.dst.virt.addr, walk.src.virt.addr,
-			       ctx->key_dec, num_rounds(ctx), walk.nbytes,
-			       walk.iv);
-	kernel_neon_end();
-
-	return skcipher_walk_done(&walk, 0);
-}
-
 static int ctr_encrypt(struct skcipher_request *req)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
@@ -494,35 +318,6 @@ static int xts_decrypt(struct skcipher_request *req)
 }
 
 static struct skcipher_alg aes_algs[] = { {
-	.base.cra_name		= "cbc(aes)",
-	.base.cra_driver_name	= "cbc-aes-ce",
-	.base.cra_priority	= 300,
-	.base.cra_blocksize	= AES_BLOCK_SIZE,
-	.base.cra_ctxsize	= sizeof(struct crypto_aes_ctx),
-	.base.cra_module	= THIS_MODULE,
-
-	.min_keysize		= AES_MIN_KEY_SIZE,
-	.max_keysize		= AES_MAX_KEY_SIZE,
-	.ivsize			= AES_BLOCK_SIZE,
-	.setkey			= ce_aes_setkey,
-	.encrypt		= cbc_encrypt,
-	.decrypt		= cbc_decrypt,
-}, {
-	.base.cra_name		= "cts(cbc(aes))",
-	.base.cra_driver_name	= "cts-cbc-aes-ce",
-	.base.cra_priority	= 300,
-	.base.cra_blocksize	= AES_BLOCK_SIZE,
-	.base.cra_ctxsize	= sizeof(struct crypto_aes_ctx),
-	.base.cra_module	= THIS_MODULE,
-
-	.min_keysize		= AES_MIN_KEY_SIZE,
-	.max_keysize		= AES_MAX_KEY_SIZE,
-	.ivsize			= AES_BLOCK_SIZE,
-	.walksize		= 2 * AES_BLOCK_SIZE,
-	.setkey			= ce_aes_setkey,
-	.encrypt		= cts_cbc_encrypt,
-	.decrypt		= cts_cbc_decrypt,
-}, {
 	.base.cra_name		= "ctr(aes)",
 	.base.cra_driver_name	= "ctr-aes-ce",
 	.base.cra_priority	= 300,
diff --git a/arch/arm/crypto/aes-neonbs-glue.c b/arch/arm/crypto/aes-neonbs-glue.c
index 37269c281625a..40e14d9081286 100644
--- a/arch/arm/crypto/aes-neonbs-glue.c
+++ b/arch/arm/crypto/aes-neonbs-glue.c
@@ -18,7 +18,6 @@ MODULE_DESCRIPTION("Bit sliced AES using NEON instructions");
 MODULE_LICENSE("GPL v2");
 MODULE_IMPORT_NS("CRYPTO_INTERNAL");
 
-MODULE_ALIAS_CRYPTO("cbc(aes)");
 MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
 
@@ -27,11 +26,6 @@ struct aesbs_ctx {
 	u8	rk[13 * (8 * AES_BLOCK_SIZE) + 32] __aligned(AES_BLOCK_SIZE);
 };
 
-struct aesbs_cbc_ctx {
-	struct aesbs_ctx	key;
-	struct aes_enckey	fallback;
-};
-
 struct aesbs_xts_ctx {
 	struct aesbs_ctx	key;
 	struct aes_key		fallback;
@@ -58,87 +52,6 @@ static int aesbs_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 	return 0;
 }
 
-static int aesbs_cbc_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
-			    unsigned int key_len)
-{
-	struct aesbs_cbc_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err;
-
-	err = aes_prepareenckey(&ctx->fallback, in_key, key_len);
-	if (err)
-		return err;
-
-	ctx->key.rounds = 6 + key_len / 4;
-
-	/*
-	 * Note: this assumes that the arm implementation of the AES library
-	 * stores the standard round keys in k.rndkeys.
-	 */
-	kernel_neon_begin();
-	aesbs_convert_key(ctx->key.rk, ctx->fallback.k.rndkeys,
-			  ctx->key.rounds);
-	kernel_neon_end();
-
-	return 0;
-}
-
-static int cbc_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	const struct aesbs_cbc_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int nbytes;
-	int err;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while ((nbytes = walk.nbytes) >= AES_BLOCK_SIZE) {
-		const u8 *src = walk.src.virt.addr;
-		u8 *dst = walk.dst.virt.addr;
-		u8 *prev = walk.iv;
-
-		do {
-			crypto_xor_cpy(dst, src, prev, AES_BLOCK_SIZE);
-			aes_encrypt(&ctx->fallback, dst, dst);
-			prev = dst;
-			src += AES_BLOCK_SIZE;
-			dst += AES_BLOCK_SIZE;
-			nbytes -= AES_BLOCK_SIZE;
-		} while (nbytes >= AES_BLOCK_SIZE);
-		memcpy(walk.iv, prev, AES_BLOCK_SIZE);
-		err = skcipher_walk_done(&walk, nbytes);
-	}
-	return err;
-}
-
-static int cbc_decrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct aesbs_cbc_ctx *ctx = crypto_skcipher_ctx(tfm);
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
-		aesbs_cbc_decrypt(walk.dst.virt.addr, walk.src.virt.addr,
-				  ctx->key.rk, ctx->key.rounds, blocks,
-				  walk.iv);
-		kernel_neon_end();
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
@@ -279,21 +192,6 @@ static int xts_decrypt(struct skcipher_request *req)
 }
 
 static struct skcipher_alg aes_algs[] = { {
-	.base.cra_name		= "cbc(aes)",
-	.base.cra_driver_name	= "cbc-aes-neonbs",
-	.base.cra_priority	= 250,
-	.base.cra_blocksize	= AES_BLOCK_SIZE,
-	.base.cra_ctxsize	= sizeof(struct aesbs_cbc_ctx),
-	.base.cra_module	= THIS_MODULE,
-
-	.min_keysize		= AES_MIN_KEY_SIZE,
-	.max_keysize		= AES_MAX_KEY_SIZE,
-	.walksize		= 8 * AES_BLOCK_SIZE,
-	.ivsize			= AES_BLOCK_SIZE,
-	.setkey			= aesbs_cbc_setkey,
-	.encrypt		= cbc_encrypt,
-	.decrypt		= cbc_decrypt,
-}, {
 	.base.cra_name		= "ctr(aes)",
 	.base.cra_driver_name	= "ctr-aes-neonbs",
 	.base.cra_priority	= 250,
diff --git a/crypto/aes.c b/crypto/aes.c
index 6f420219e3a88..7c918447df015 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -650,7 +650,8 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "cbc(aes)",
 		.base.cra_driver_name = "cbc-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
+				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
@@ -672,14 +673,14 @@ static struct skcipher_alg skcipher_algs[] = {
 	 * as the arch-optimized AES code is migrated into the library.
 	 */
 #if IS_ENABLED(CONFIG_CRYPTO_CTS) && \
-	!(IS_ENABLED(CONFIG_ARM) || \
-	  IS_ENABLED(CONFIG_PPC) || \
+	!(IS_ENABLED(CONFIG_PPC) || \
 	  IS_ENABLED(CONFIG_S390))
 	{
 		.base.cra_name = "cts(cbc(aes))",
 		.base.cra_driver_name = "cts-cbc-aes-lib",
 		/* 10 above cts(cbc-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
+				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 4ffa31701b5cb..642026661e081 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -198,14 +198,6 @@ static inline void aes_zeroize_ctx(struct crypto_aes_ctx *ctx)
 #if defined(CONFIG_ARM) && defined(CONFIG_KERNEL_MODE_NEON)
 asmlinkage u32 ce_aes_sub(u32 input);
 asmlinkage void ce_aes_invert(void *dst, const void *src);
-asmlinkage void ce_aes_cbc_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks, u8 iv[]);
-asmlinkage void ce_aes_cbc_decrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks, u8 iv[]);
-asmlinkage void ce_aes_cbc_cts_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				       int rounds, int bytes, u8 const iv[]);
-asmlinkage void ce_aes_cbc_cts_decrypt(u8 out[], u8 const in[], u32 const rk[],
-				       int rounds, int bytes, u8 const iv[]);
 asmlinkage void ce_aes_ctr_encrypt(u8 out[], u8 const in[], u32 const rk[],
 				   int rounds, int blocks, u8 ctr[]);
 asmlinkage void ce_aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[],
@@ -215,8 +207,6 @@ asmlinkage void ce_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
 				   int rounds, int bytes, u8 iv[],
 				   u32 const rk2[], int first);
 asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
-asmlinkage void aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
 asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
 				  int rounds, int bytes, u8 ctr[]);
 asmlinkage void aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[],
diff --git a/lib/crypto/arm/aes-ce-core.S b/lib/crypto/arm/aes-ce-core.S
index ddf9d0cfbf8f6..74d3d4248e0f8 100644
--- a/lib/crypto/arm/aes-ce-core.S
+++ b/lib/crypto/arm/aes-ce-core.S
@@ -249,6 +249,7 @@ ENTRY(ce_aes_ecb_decrypt)
 ENDPROC(ce_aes_ecb_decrypt)
 #endif /* CONFIG_CRYPTO_LIB_AES_ECB */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
 	/*
 	 * aes_cbc_encrypt(u8 out[], u8 const in[], u32 const rk[], int rounds,
 	 *		   int blocks, u8 iv[])
@@ -394,6 +395,7 @@ ENTRY(ce_aes_cbc_cts_decrypt)
 
 	pop		{r4-r6, pc}
 ENDPROC(ce_aes_cbc_cts_decrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_CBC */
 
 
 	/*
diff --git a/lib/crypto/arm/aes-neonbs-core.S b/lib/crypto/arm/aes-neonbs-core.S
index df4979d898329..1c52e4b7b11a8 100644
--- a/lib/crypto/arm/aes-neonbs-core.S
+++ b/lib/crypto/arm/aes-neonbs-core.S
@@ -676,6 +676,7 @@ ENTRY(aesbs_ecb_decrypt)
 ENDPROC(aesbs_ecb_decrypt)
 #endif /* CONFIG_CRYPTO_LIB_AES_ECB */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
 	/*
 	 * aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[],
 	 *		     int rounds, int blocks, u8 iv[])
@@ -758,6 +759,7 @@ ENTRY(aesbs_cbc_decrypt)
 
 	pop		{r4-r6, pc}
 ENDPROC(aesbs_cbc_decrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_CBC */
 
 	.macro		next_ctr, q
 	vmov		\q\()h, r9, r10
diff --git a/lib/crypto/arm/aes.h b/lib/crypto/arm/aes.h
index a7299acf4e27c..93aa4b0e201b4 100644
--- a/lib/crypto/arm/aes.h
+++ b/lib/crypto/arm/aes.h
@@ -19,17 +19,12 @@ asmlinkage void __aes_arm_decrypt(const u32 inv_rk[], int rounds,
 #if IS_MODULE(CONFIG_CRYPTO_AES_ARM_CE)
 EXPORT_SYMBOL_NS_GPL(ce_aes_sub, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_invert, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_decrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_cts_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_cts_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_ctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_xts_decrypt, "CRYPTO_INTERNAL");
 #endif
 #if IS_MODULE(CONFIG_CRYPTO_AES_ARM_BS)
 EXPORT_SYMBOL_NS_GPL(aesbs_convert_key, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_cbc_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_ctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_xts_decrypt, "CRYPTO_INTERNAL");
@@ -226,7 +221,8 @@ static void aes_decrypt_arch(const struct aes_key *key,
 }
 
 #ifdef CONFIG_KERNEL_MODE_NEON
-#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB) || \
+	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
 /*
  * The NEON bit-sliced format for AES keys is quite large, at 1.7 KiB per key.
  * To avoid bloating the library's AES key structure on all ARM CPUs (even ones
@@ -358,6 +354,149 @@ static bool aes_ecb_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_ECB */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
+asmlinkage void ce_aes_cbc_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				   int rounds, int blocks, u8 iv[]);
+asmlinkage void ce_aes_cbc_decrypt(u8 out[], const u8 in[], const u32 rk[],
+				   int rounds, int blocks, u8 iv[]);
+asmlinkage void ce_aes_cbc_cts_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				       int rounds, int bytes, const u8 iv[]);
+asmlinkage void ce_aes_cbc_cts_decrypt(u8 out[], const u8 in[], const u32 rk[],
+				       int rounds, int bytes, const u8 iv[]);
+asmlinkage void aesbs_cbc_decrypt(u8 out[], const u8 in[], const u8 rk[],
+				  int rounds, int blocks, u8 iv[]);
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_cbc_encrypt_arch aes_cbc_encrypt_arch
+static bool aes_cbc_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 iv[AES_BLOCK_SIZE],
+				 const struct aes_enckey *key)
+{
+	if (!aes_ce_usable())
+		return false;
+
+	do {
+		size_t bytes = min(len, SZ_4K);
+		int blocks = bytes / AES_BLOCK_SIZE;
+
+		scoped_ksimd()
+			ce_aes_cbc_encrypt(dst, src, key->k.rndkeys,
+					   key->nrounds, blocks, iv);
+
+		dst += bytes;
+		src += bytes;
+		len -= bytes;
+	} while (len);
+
+	return true;
+}
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_cbc_decrypt_arch aes_cbc_decrypt_arch
+static bool aes_cbc_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 iv[AES_BLOCK_SIZE],
+				 const struct aes_key *key)
+{
+	if (!aes_neon_usable())
+		return false;
+
+	do {
+		size_t bytes = min(len, SZ_4K);
+		int blocks = bytes / AES_BLOCK_SIZE;
+
+		scoped_ksimd() {
+			if (static_branch_likely(&have_aes)) {
+				ce_aes_cbc_decrypt(dst, src,
+						   key->inv_k.inv_rndkeys,
+						   key->nrounds, blocks, iv);
+			} else {
+				u8 *bs_key = aesbs_prepare_key(key);
+
+				aesbs_cbc_decrypt(dst, src, bs_key,
+						  key->nrounds, blocks, iv);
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
+/* len can be any value greater than AES_BLOCK_SIZE here. */
+static __always_inline bool
+aes_cbc_cts_crypt_arm(u8 *dst, const u8 *src, size_t len, u8 iv[AES_BLOCK_SIZE],
+		      aes_encrypt_arg key_arg, bool enc)
+{
+	const struct aes_enckey *key = key_arg.enc_key;
+	const u32 *rk = enc ? key->k.rndkeys :
+			      key_arg.full_key->inv_k.inv_rndkeys;
+	size_t cbc_len;
+	int tail_len;
+
+	if (!aes_ce_usable())
+		return false;
+
+	cbc_len = round_down(len - AES_BLOCK_SIZE - 1, AES_BLOCK_SIZE);
+	tail_len = len - cbc_len;
+
+	while (cbc_len > SZ_4K) {
+		scoped_ksimd() {
+			if (enc)
+				ce_aes_cbc_encrypt(dst, src, rk, key->nrounds,
+						   SZ_4K / AES_BLOCK_SIZE, iv);
+			else
+				ce_aes_cbc_decrypt(dst, src, rk, key->nrounds,
+						   SZ_4K / AES_BLOCK_SIZE, iv);
+		}
+		dst += SZ_4K;
+		src += SZ_4K;
+		cbc_len -= SZ_4K;
+	}
+	scoped_ksimd() {
+		if (cbc_len) {
+			if (enc)
+				ce_aes_cbc_encrypt(dst, src, rk, key->nrounds,
+						   cbc_len / AES_BLOCK_SIZE,
+						   iv);
+			else
+				ce_aes_cbc_decrypt(dst, src, rk, key->nrounds,
+						   cbc_len / AES_BLOCK_SIZE,
+						   iv);
+			dst += cbc_len;
+			src += cbc_len;
+		}
+		/* En/decrypt the last 17 to 32 bytes. */
+		if (enc)
+			ce_aes_cbc_cts_encrypt(dst, src, rk, key->nrounds,
+					       tail_len, iv);
+		else
+			ce_aes_cbc_cts_decrypt(dst, src, rk, key->nrounds,
+					       tail_len, iv);
+	}
+	return true;
+}
+
+#define aes_cbc_cts_encrypt_arch aes_cbc_cts_encrypt_arch
+static bool aes_cbc_cts_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				     u8 iv[AES_BLOCK_SIZE],
+				     const struct aes_enckey *key)
+{
+	return aes_cbc_cts_crypt_arm(dst, src, len, iv, key, true);
+}
+
+#define aes_cbc_cts_decrypt_arch aes_cbc_cts_decrypt_arch
+static bool aes_cbc_cts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				     u8 iv[AES_BLOCK_SIZE],
+				     const struct aes_key *key)
+{
+	return aes_cbc_cts_crypt_arm(dst, src, len, iv, key, false);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_CBC */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
-- 
2.98.0


