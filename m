Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75221606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHVnKTID
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSY4wBlz3cLj;
	Tue, 29 Dec 2026 09:22:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496573;
	cv=none; b=J7IBtwMJX+6MJalZ6j19rS+EpSFYTl1zYano6Gh6zo0Qzynsq6geK5L81k4W+oTqAOHHWQ6D5OQLnqsmaV5WWBGc/EOsxuInBO2YxhWjJGh0vCFaKHQIH5I+nawmYE4o7J5CfcJfc59KWzySxc9zlngZgKdYBy+UpGbzVXY5fmSmNno0gzHDt0n67rnRYNhxK/CGBo5CuxSwtmI19YiBAsmoYvRAVueMWqaOpwpqf8No7W/puXjr2lL+kaVOqL/9PlSdFf/INqEfHO/H5L3jOi6SaFVlDKNqDvH04JzNjBarpUwQWx9egVN2iswqXY6wQxGMV46VG1RugseuQ8PnBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496573; c=relaxed/relaxed;
	bh=1ffWKY06VFszJ0Bu++H2Fe01a7yNFKxj8JjQ7XKKynk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=OnVVVATGQDYhrGyQAJjWrgRWybOJA5EzixyTX89u1HAP8FIw7goBjrrTUNuL6h0LLlMkuoX8Ed+7i2k3SWeRmANCrNotfo/QA5vHJ9SvREHLQrxgCp/y2kw9pV5VgbdvGHJ8BpARJ5Romv99xQOsVm+zA3RYOCsqjFSrgoO8P9LmxD6uNbIalA/uVaXedZk1J9r/rJCqgIHDNtmz5EPqIUE+BdaBsSxUenTs0sPf4pN/o+8q4aWSijSzxO18+7KPTFSU5odXM7bKUUIcBDGDAj6J3PwVspL5BkUf4oHfGVb6JLD1atX5KEsS58Qn6xf6AKWkRFPxGFxCymFCY71PDg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHVnKTID; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHVnKTID;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS91sYGz3bwp
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:33 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 050B4611DD;
	Mon, 28 Dec 2026 22:22:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 736EB1F000E7;
	Mon, 28 Dec 2026 22:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496548;
	bh=1ffWKY06VFszJ0Bu++H2Fe01a7yNFKxj8JjQ7XKKynk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iHVnKTIDXGrVKiGXe1imCgEzYEEkDeictfe5e00judMWGmMmgEQy64HU3nJ5RPH3R
	 VIFlJWtmxmL3/bSuUvYYBzXIxWpDp4aTKa/9Nic/Pno1U1ekjU8hmC1CW0KStcm7BR
	 kv8Bzb8B8aui/H3jXZhAdraLGIsH3/65hRBs+mTvj02RvO5rprfB9qfYmnVjcddzvJ
	 yh2tQEZkSSXHfkaVmNFwwOW6u/V8ouuUAjwC4aXj/TFvxtksrb3vtibthrZK8EzM4l
	 fBqKGQIFyia1W7gcEJ1e+AxtngS6ak7Hxr6Jv0ZHX8/Pz/QDwpwrwcKpzDgcfd0nMP
	 +tODIcIS5Nz1Q==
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
Subject: [PATCH 30/40] lib/crypto: s390/aes-xts: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:33 -0800
Message-ID: <20261228222145.1157409-31-ebiggers@kernel.org>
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

Replace the "xts-aes-s390" and "full-xts-aes-s390" crypto_skcipher
algorithms with implementations of the AES-XTS library hooks.  This
simplifies the code and results in both the AES-XTS library and
crypto_skcipher being optimized rather than just crypto_skcipher.  It
also fixes the longstanding issue where these optimizations were
disabled by default.

Key changes as part of fitting the code into lib/crypto/:

- Restrict CPACF_KM_XTS_{128,256}_FULL to single-chunk whole-block
  messages, and use CPACF_KM_XTS_{128,256} for multi-chunk and
  ciphertext-stealing messages.  The FULL variants neither accept an
  already-encrypted tweak nor output the next encrypted tweak, so they
  cannot span incremental library calls.  Common single-chunk workloads
  such as 512-byte and 4 KiB disk sectors still use the FULL variants,
  and multi-chunk and ciphertext-stealing messages still use CPACF
  (improving ciphertext stealing over the old fallback skcipher).

- Encrypt the initial tweak for CPACF_KM_XTS_{128,256} with
  CPACF_KM_AES_{128,256} instead of CPACF_PCC.  For block index 0 the
  initial tweak is simply AES_K2(tweak), so this is simpler and avoids
  an 80- or 96-byte PCC parameter block.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/s390/crypto/aes_s390.c | 298 +-----------------------------------
 crypto/aes.c                |   1 +
 lib/crypto/s390/aes.h       | 121 +++++++++++++++
 3 files changed, 123 insertions(+), 297 deletions(-)

diff --git a/arch/s390/crypto/aes_s390.c b/arch/s390/crypto/aes_s390.c
index d09b87275b9b2..817bdf4a1f39a 100644
--- a/arch/s390/crypto/aes_s390.c
+++ b/arch/s390/crypto/aes_s390.c
@@ -31,7 +31,7 @@
 #include <crypto/xts.h>
 #include <asm/cpacf.h>
 
-static cpacf_mask_t km_functions, kma_functions;
+static cpacf_mask_t kma_functions;
 
 struct s390_aes_ctx {
 	u8 key[AES_MAX_KEY_SIZE];
@@ -39,19 +39,6 @@ struct s390_aes_ctx {
 	unsigned long fc;
 };
 
-struct s390_xts_ctx {
-	union {
-		u8 keys[64];
-		struct {
-			u8 key[32];
-			u8 pcc_key[32];
-		};
-	};
-	int key_len;
-	unsigned long fc;
-	struct crypto_skcipher *fallback;
-};
-
 struct gcm_sg_walk {
 	struct scatter_walk walk;
 	unsigned int walk_bytes;
@@ -62,259 +49,6 @@ struct gcm_sg_walk {
 	unsigned int nbytes;
 };
 
-static int xts_fallback_setkey(struct crypto_skcipher *tfm, const u8 *key,
-			       unsigned int len)
-{
-	struct s390_xts_ctx *xts_ctx = crypto_skcipher_ctx(tfm);
-
-	crypto_skcipher_clear_flags(xts_ctx->fallback, CRYPTO_TFM_REQ_MASK);
-	crypto_skcipher_set_flags(xts_ctx->fallback,
-				  crypto_skcipher_get_flags(tfm) &
-				  CRYPTO_TFM_REQ_MASK);
-	return crypto_skcipher_setkey(xts_ctx->fallback, key, len);
-}
-
-static int xts_aes_set_key(struct crypto_skcipher *tfm, const u8 *in_key,
-			   unsigned int key_len)
-{
-	struct s390_xts_ctx *xts_ctx = crypto_skcipher_ctx(tfm);
-	unsigned long fc;
-	int err;
-
-	err = xts_fallback_setkey(tfm, in_key, key_len);
-	if (err)
-		return err;
-
-	/* Pick the correct function code based on the key length */
-	fc = (key_len == 32) ? CPACF_KM_XTS_128 :
-	     (key_len == 64) ? CPACF_KM_XTS_256 : 0;
-
-	/* Check if the function code is available */
-	xts_ctx->fc = (fc && cpacf_test_func(&km_functions, fc)) ? fc : 0;
-	if (!xts_ctx->fc)
-		return 0;
-
-	/* Split the XTS key into the two subkeys */
-	key_len = key_len / 2;
-	xts_ctx->key_len = key_len;
-	memcpy(xts_ctx->key, in_key, key_len);
-	memcpy(xts_ctx->pcc_key, in_key + key_len, key_len);
-	return 0;
-}
-
-static int xts_aes_crypt(struct skcipher_request *req, unsigned long modifier)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct s390_xts_ctx *xts_ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int offset, nbytes, n;
-	int ret;
-	struct {
-		u8 key[32];
-		u8 tweak[16];
-		u8 block[16];
-		u8 bit[16];
-		u8 xts[16];
-	} pcc_param;
-	struct {
-		u8 key[32];
-		u8 init[16];
-	} xts_param;
-
-	if (req->cryptlen < AES_BLOCK_SIZE)
-		return -EINVAL;
-
-	if (unlikely(!xts_ctx->fc || (req->cryptlen % AES_BLOCK_SIZE) != 0)) {
-		struct skcipher_request *subreq = skcipher_request_ctx(req);
-
-		*subreq = *req;
-		skcipher_request_set_tfm(subreq, xts_ctx->fallback);
-		return (modifier & CPACF_DECRYPT) ?
-			crypto_skcipher_decrypt(subreq) :
-			crypto_skcipher_encrypt(subreq);
-	}
-
-	ret = skcipher_walk_virt(&walk, req, false);
-	if (ret)
-		return ret;
-	offset = xts_ctx->key_len & 0x10;
-	memset(pcc_param.block, 0, sizeof(pcc_param.block));
-	memset(pcc_param.bit, 0, sizeof(pcc_param.bit));
-	memset(pcc_param.xts, 0, sizeof(pcc_param.xts));
-	memcpy(pcc_param.tweak, walk.iv, sizeof(pcc_param.tweak));
-	memcpy(pcc_param.key + offset, xts_ctx->pcc_key, xts_ctx->key_len);
-	cpacf_pcc(xts_ctx->fc, pcc_param.key + offset);
-
-	memcpy(xts_param.key + offset, xts_ctx->key, xts_ctx->key_len);
-	memcpy(xts_param.init, pcc_param.xts, 16);
-
-	while (!ret && ((nbytes = walk.nbytes) != 0)) {
-		/* only use complete blocks */
-		n = nbytes & ~(AES_BLOCK_SIZE - 1);
-		cpacf_km(xts_ctx->fc | modifier, xts_param.key + offset,
-			 walk.dst.virt.addr, walk.src.virt.addr, n);
-		ret = skcipher_walk_done(&walk, nbytes - n);
-	}
-	memzero_explicit(&pcc_param, sizeof(pcc_param));
-	memzero_explicit(&xts_param, sizeof(xts_param));
-	return ret;
-}
-
-static int xts_aes_encrypt(struct skcipher_request *req)
-{
-	return xts_aes_crypt(req, 0);
-}
-
-static int xts_aes_decrypt(struct skcipher_request *req)
-{
-	return xts_aes_crypt(req, CPACF_DECRYPT);
-}
-
-static int xts_fallback_init(struct crypto_skcipher *tfm)
-{
-	const char *name = crypto_tfm_alg_name(&tfm->base);
-	struct s390_xts_ctx *xts_ctx = crypto_skcipher_ctx(tfm);
-
-	xts_ctx->fallback = crypto_alloc_skcipher(name, 0,
-				CRYPTO_ALG_NEED_FALLBACK | CRYPTO_ALG_ASYNC);
-
-	if (IS_ERR(xts_ctx->fallback)) {
-		pr_err("Allocating XTS fallback algorithm %s failed\n",
-		       name);
-		return PTR_ERR(xts_ctx->fallback);
-	}
-	crypto_skcipher_set_reqsize(tfm, sizeof(struct skcipher_request) +
-				    crypto_skcipher_reqsize(xts_ctx->fallback));
-	return 0;
-}
-
-static void xts_fallback_exit(struct crypto_skcipher *tfm)
-{
-	struct s390_xts_ctx *xts_ctx = crypto_skcipher_ctx(tfm);
-
-	crypto_free_skcipher(xts_ctx->fallback);
-}
-
-static struct skcipher_alg xts_aes_alg = {
-	.base.cra_name		=	"xts(aes)",
-	.base.cra_driver_name	=	"xts-aes-s390",
-	.base.cra_priority	=	402,	/* ecb-aes-s390 + 1 */
-	.base.cra_flags		=	CRYPTO_ALG_NEED_FALLBACK,
-	.base.cra_blocksize	=	AES_BLOCK_SIZE,
-	.base.cra_ctxsize	=	sizeof(struct s390_xts_ctx),
-	.base.cra_module	=	THIS_MODULE,
-	.init			=	xts_fallback_init,
-	.exit			=	xts_fallback_exit,
-	.min_keysize		=	2 * AES_MIN_KEY_SIZE,
-	.max_keysize		=	2 * AES_MAX_KEY_SIZE,
-	.ivsize			=	AES_BLOCK_SIZE,
-	.setkey			=	xts_aes_set_key,
-	.encrypt		=	xts_aes_encrypt,
-	.decrypt		=	xts_aes_decrypt,
-};
-
-static int fullxts_aes_set_key(struct crypto_skcipher *tfm, const u8 *in_key,
-			       unsigned int key_len)
-{
-	struct s390_xts_ctx *xts_ctx = crypto_skcipher_ctx(tfm);
-	unsigned long fc;
-	int err;
-
-	err = xts_fallback_setkey(tfm, in_key, key_len);
-	if (err)
-		return err;
-
-	/* Pick the correct function code based on the key length */
-	fc = (key_len == 32) ? CPACF_KM_XTS_128_FULL :
-	     (key_len == 64) ? CPACF_KM_XTS_256_FULL : 0;
-
-	/* Check if the function code is available */
-	xts_ctx->fc = (fc && cpacf_test_func(&km_functions, fc)) ? fc : 0;
-	if (!xts_ctx->fc)
-		return 0;
-
-	/* Store double-key */
-	memcpy(xts_ctx->keys, in_key, key_len);
-	xts_ctx->key_len = key_len;
-	return 0;
-}
-
-static int fullxts_aes_crypt(struct skcipher_request *req,  unsigned long modifier)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct s390_xts_ctx *xts_ctx = crypto_skcipher_ctx(tfm);
-	unsigned int offset, nbytes, n;
-	struct skcipher_walk walk;
-	int ret;
-	struct {
-		__u8 key[64];
-		__u8 tweak[16];
-		__u8 nap[16];
-	} fxts_param = {
-		.nap = {0},
-	};
-
-	if (req->cryptlen < AES_BLOCK_SIZE)
-		return -EINVAL;
-
-	if (unlikely(!xts_ctx->fc || (req->cryptlen % AES_BLOCK_SIZE) != 0)) {
-		struct skcipher_request *subreq = skcipher_request_ctx(req);
-
-		*subreq = *req;
-		skcipher_request_set_tfm(subreq, xts_ctx->fallback);
-		return (modifier & CPACF_DECRYPT) ?
-			crypto_skcipher_decrypt(subreq) :
-			crypto_skcipher_encrypt(subreq);
-	}
-
-	ret = skcipher_walk_virt(&walk, req, false);
-	if (ret)
-		return ret;
-
-	offset = xts_ctx->key_len & 0x20;
-	memcpy(fxts_param.key + offset, xts_ctx->keys, xts_ctx->key_len);
-	memcpy(fxts_param.tweak, req->iv, AES_BLOCK_SIZE);
-	fxts_param.nap[0] = 0x01; /* initial alpha power (1, little-endian) */
-
-	while (!ret && ((nbytes = walk.nbytes) != 0)) {
-		/* only use complete blocks */
-		n = nbytes & ~(AES_BLOCK_SIZE - 1);
-		cpacf_km(xts_ctx->fc | modifier, fxts_param.key + offset,
-			 walk.dst.virt.addr, walk.src.virt.addr, n);
-		ret = skcipher_walk_done(&walk, nbytes - n);
-	}
-	memzero_explicit(&fxts_param, sizeof(fxts_param));
-	return ret;
-}
-
-static int fullxts_aes_encrypt(struct skcipher_request *req)
-{
-	return fullxts_aes_crypt(req, 0);
-}
-
-static int fullxts_aes_decrypt(struct skcipher_request *req)
-{
-	return fullxts_aes_crypt(req, CPACF_DECRYPT);
-}
-
-static struct skcipher_alg fullxts_aes_alg = {
-	.base.cra_name		=	"xts(aes)",
-	.base.cra_driver_name	=	"full-xts-aes-s390",
-	.base.cra_priority	=	403,	/* aes-xts-s390 + 1 */
-	.base.cra_flags		=	CRYPTO_ALG_NEED_FALLBACK,
-	.base.cra_blocksize	=	AES_BLOCK_SIZE,
-	.base.cra_ctxsize	=	sizeof(struct s390_xts_ctx),
-	.base.cra_module	=	THIS_MODULE,
-	.init			=	xts_fallback_init,
-	.exit			=	xts_fallback_exit,
-	.min_keysize		=	2 * AES_MIN_KEY_SIZE,
-	.max_keysize		=	2 * AES_MAX_KEY_SIZE,
-	.ivsize			=	AES_BLOCK_SIZE,
-	.setkey			=	fullxts_aes_set_key,
-	.encrypt		=	fullxts_aes_encrypt,
-	.decrypt		=	fullxts_aes_decrypt,
-};
-
 static int gcm_aes_setkey(struct crypto_aead *tfm, const u8 *key,
 			  unsigned int keylen)
 {
@@ -638,25 +372,10 @@ static struct aead_alg gcm_aes_aead = {
 	},
 };
 
-static struct skcipher_alg *aes_s390_skcipher_algs[5];
-static int aes_s390_skciphers_num;
 static struct aead_alg *aes_s390_aead_alg;
 
-static int aes_s390_register_skcipher(struct skcipher_alg *alg)
-{
-	int ret;
-
-	ret = crypto_register_skcipher(alg);
-	if (!ret)
-		aes_s390_skcipher_algs[aes_s390_skciphers_num++] = alg;
-	return ret;
-}
-
 static void aes_s390_fini(void)
 {
-	while (aes_s390_skciphers_num--)
-		crypto_unregister_skcipher(aes_s390_skcipher_algs[aes_s390_skciphers_num]);
-
 	if (aes_s390_aead_alg)
 		crypto_unregister_aead(aes_s390_aead_alg);
 }
@@ -666,23 +385,8 @@ static int __init aes_s390_init(void)
 	int ret;
 
 	/* Query available functions for KM, KMC, KMCTR and KMA */
-	cpacf_query(CPACF_KM, &km_functions);
 	cpacf_query(CPACF_KMA, &kma_functions);
 
-	if (cpacf_test_func(&km_functions, CPACF_KM_XTS_128_FULL) ||
-	    cpacf_test_func(&km_functions, CPACF_KM_XTS_256_FULL)) {
-		ret = aes_s390_register_skcipher(&fullxts_aes_alg);
-		if (ret)
-			goto out_err;
-	}
-
-	if (cpacf_test_func(&km_functions, CPACF_KM_XTS_128) ||
-	    cpacf_test_func(&km_functions, CPACF_KM_XTS_256)) {
-		ret = aes_s390_register_skcipher(&xts_aes_alg);
-		if (ret)
-			goto out_err;
-	}
-
 	if (cpacf_test_func(&kma_functions, CPACF_KMA_GCM_AES_128) ||
 	    cpacf_test_func(&kma_functions, CPACF_KMA_GCM_AES_192) ||
 	    cpacf_test_func(&kma_functions, CPACF_KMA_GCM_AES_256)) {
diff --git a/crypto/aes.c b/crypto/aes.c
index 63c4a16b99668..da421b072d987 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -745,6 +745,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
diff --git a/lib/crypto/s390/aes.h b/lib/crypto/s390/aes.h
index 7c6871bda4bd6..7c5a44db05fa3 100644
--- a/lib/crypto/s390/aes.h
+++ b/lib/crypto/s390/aes.h
@@ -17,6 +17,10 @@ static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmc_aes256);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmctr_aes128);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmctr_aes192);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmctr_aes256);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_xts_aes128);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_xts_aes256);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_xts_full_aes128);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_xts_full_aes256);
 
 /*
  * When the CPU supports CPACF AES for the requested key length, we need only
@@ -240,6 +244,111 @@ static bool aes_ctr_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CTR */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
+/*
+ * CPACF_KM_XTS_{128,256}_FULL handles tweak encryption internally, but neither
+ * accepts an already-encrypted tweak nor returns the next encrypted tweak, so
+ * it can only be used for single-chunk whole-block messages.  For multi-chunk
+ * or ciphertext-stealing messages, or on pre-MSA10 CPUs, use
+ * CPACF_KM_XTS_{128,256} with CPACF_KM_AES_* for the initial tweak encryption.
+ *
+ * len is always a positive multiple of AES_BLOCK_SIZE here.
+ */
+static bool aes_xts_crypt_s390(u8 *dst, const u8 *src, size_t len,
+			       u8 tweak[AES_BLOCK_SIZE],
+			       const struct aes_xts_key *key,
+			       unsigned int flags, unsigned long modifier)
+{
+	size_t key_len = key->main_key.len;
+	unsigned long fc_xts, fc_aes = 0;
+	bool use_full;
+
+	if (key_len == AES_KEYSIZE_128) {
+		use_full = static_branch_likely(&have_cpacf_xts_full_aes128) &&
+			   !(flags & (AES_XTS_CONT | AES_XTS_MORE));
+		if (use_full) {
+			fc_xts = CPACF_KM_XTS_128_FULL | modifier;
+		} else if (static_branch_likely(&have_cpacf_xts_aes128)) {
+			fc_xts = CPACF_KM_XTS_128 | modifier;
+			fc_aes = CPACF_KM_AES_128;
+		} else {
+			return false;
+		}
+	} else if (key_len == AES_KEYSIZE_256) {
+		use_full = static_branch_likely(&have_cpacf_xts_full_aes256) &&
+			   !(flags & (AES_XTS_CONT | AES_XTS_MORE));
+		if (use_full) {
+			fc_xts = CPACF_KM_XTS_256_FULL | modifier;
+		} else if (static_branch_likely(&have_cpacf_xts_aes256)) {
+			fc_xts = CPACF_KM_XTS_256 | modifier;
+			fc_aes = CPACF_KM_AES_256;
+		} else {
+			return false;
+		}
+	} else {
+		return false;
+	}
+
+	/*
+	 * Place the key(s) immediately before tweak/init so the parameter block
+	 * starting at p matches both the 128-bit and 256-bit CPACF layouts.
+	 */
+	if (use_full) {
+		struct {
+			u8 keys[2 * AES_KEYSIZE_256];
+			u8 tweak[AES_BLOCK_SIZE];
+			u8 nap[AES_BLOCK_SIZE];
+		} param __aligned(8);
+		u8 *p = &param.keys[sizeof(param.keys) - 2 * key_len];
+
+		memcpy(p, key->main_key.k.raw_key, key_len);
+		memcpy(p + key_len, key->tweak_key.k.raw_key, key_len);
+		memcpy(param.tweak, tweak, AES_BLOCK_SIZE);
+		memset(param.nap, 0, sizeof(param.nap));
+		param.nap[0] = 0x01; /* initial alpha power: 1 in LE */
+		cpacf_km(fc_xts, p, dst, src, len);
+		memzero_explicit(&param, sizeof(param));
+	} else {
+		struct {
+			u8 key[AES_KEYSIZE_256];
+			u8 init[AES_BLOCK_SIZE];
+		} param __aligned(8);
+		u8 *p = &param.key[sizeof(param.key) - key_len];
+
+		memcpy(p, key->main_key.k.raw_key, key_len);
+		if (flags & AES_XTS_CONT)
+			memcpy(param.init, tweak, AES_BLOCK_SIZE);
+		else
+			cpacf_km(fc_aes, (void *)key->tweak_key.k.raw_key,
+				 param.init, tweak, AES_BLOCK_SIZE);
+		cpacf_km(fc_xts, p, dst, src, len);
+		if (flags & AES_XTS_MORE)
+			memcpy(tweak, param.init, AES_BLOCK_SIZE);
+		memzero_explicit(&param, sizeof(param));
+	}
+	return true;
+}
+
+#define aes_xts_encrypt_arch aes_xts_encrypt_arch
+static bool aes_xts_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 tweak[AES_BLOCK_SIZE],
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
+{
+	return aes_xts_crypt_s390(dst, src, len, tweak, key, flags, 0);
+}
+
+#define aes_xts_decrypt_arch aes_xts_decrypt_arch
+static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 tweak[AES_BLOCK_SIZE],
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
+{
+	return aes_xts_crypt_s390(dst, src, len, tweak, key, flags,
+				  CPACF_DECRYPT);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_XTS */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
@@ -264,6 +373,12 @@ static void aes_mod_init_arch(void)
 			if (cpacf_test_func(&kmctr_functions,
 					    CPACF_KMCTR_AES_128))
 				static_branch_enable(&have_cpacf_kmctr_aes128);
+			if (cpacf_test_func(&km_functions, CPACF_KM_XTS_128))
+				static_branch_enable(&have_cpacf_xts_aes128);
+			if (cpacf_test_func(&km_functions,
+					    CPACF_KM_XTS_128_FULL))
+				static_branch_enable(
+					&have_cpacf_xts_full_aes128);
 		}
 		if (cpacf_test_func(&km_functions, CPACF_KM_AES_192)) {
 			static_branch_enable(&have_cpacf_aes192);
@@ -280,6 +395,12 @@ static void aes_mod_init_arch(void)
 			if (cpacf_test_func(&kmctr_functions,
 					    CPACF_KMCTR_AES_256))
 				static_branch_enable(&have_cpacf_kmctr_aes256);
+			if (cpacf_test_func(&km_functions, CPACF_KM_XTS_256))
+				static_branch_enable(&have_cpacf_xts_aes256);
+			if (cpacf_test_func(&km_functions,
+					    CPACF_KM_XTS_256_FULL))
+				static_branch_enable(
+					&have_cpacf_xts_full_aes256);
 		}
 	}
 }
-- 
2.98.0


