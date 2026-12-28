Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891AB606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksUEPmf7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSb51qVz3btX;
	Tue, 29 Dec 2026 09:22:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496575;
	cv=none; b=HTIf5GJm36yKVDH0w5b8ZZQm4UdJ1ls7//JlkbY6+h7/GJsT7aUm1KsaKCQyo1AleFd+V2D7TH1QR0VcZAyQN3B2Qspy4riokNVO8yElni/uxSd6sJ2Aen3Ehwy638b0EFM7fftvHk9/f5vzuQ+n5XUqpK2/tnDDh5Kck86KsGo5keWCdJblg98tsv54nDWEdOshdAmTtUrG7KMU6IoXK0nyfX0YtYkAcuJe96+3WFghmjyino/7+rBYqBjsEAzSGeIIf/GHHKzYhXNaGUZLO4a63O5P9kGMcZSWG0ch3ekU5loLHKlvJcH/IG32f1wnOiG2ymXBxHEL6IHksincig==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496575; c=relaxed/relaxed;
	bh=uADNN5zvpaRLT0JzjV+ULXIuAmt8YS9bQbL/HvMqdio=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VUZ4vrXpdoL67Rty/0y2C73VamKUG7PJbMfl9NGxr+As5kdh4HXMdHpKa/725bqcFxK9JY7T+3C0eFVc2ak+xo7hCGuL4uGUDb56baMqEy7Hn5E3k3INBPv4eAAhbx/IqDXOlgMwS1QJlmyHXb3CCGId3m1zBL0lB6SdeJpWXrdibezwvM0ZriZx/FmzcM7pyaEVroYN9t5+0SJrTK9G1NQHiqiWMYKCgIf21e3S0liPjm7+iwpEtuwkNlk6tTC0fLjHUuzYuOETegipb0EiqK9VUd6cDXHoRM7N7Kn89RSZgCtnClaBmp/srSx75zpWwWE4EapYbtneOVz5iF7G+A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksUEPmf7; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksUEPmf7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrSC4T7tz3c0n
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:35 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9BA936128C;
	Mon, 28 Dec 2026 22:22:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA3061F000E8;
	Mon, 28 Dec 2026 22:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496548;
	bh=uADNN5zvpaRLT0JzjV+ULXIuAmt8YS9bQbL/HvMqdio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ksUEPmf7EhXAHM7BReUPMrOfBDgexH6+AVZBf2pkF5h2Mo6g5hBN/cx5Vsxv2gneV
	 bLw7qiLeiX70GjXOSqn8gpZjWEwQOl0mKxO9Y1vu0cQudjBBB7VJv6ZlFVrp5zKAPN
	 YJPhslmmIDy6OfLm3thlkIjYnKDe1NbSMr4A+sXM9kjFxnRhWYThceaWMTyHpyDI7Z
	 BKCIHq0m8ARt2goDmHwtQUxZmKq6gj5w7oeL+vJHgTcZnusd6vvMEG3HzsERyQ6LRm
	 usfAIZq1HR0NprRdadmDj2zdCqY9djDIduquOn2PIKqVqLL+dCl6fJPkQUEp1Y6FQi
	 X82Drg7wAV+Xg==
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
Subject: [PATCH 29/40] lib/crypto: s390/aes-ctr: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:32 -0800
Message-ID: <20261228222145.1157409-30-ebiggers@kernel.org>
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

Replace the "ctr-aes-s390" crypto_skcipher algorithm with an
implementation of the AES-CTR library hook.  This simplifies the code
and results in both the AES-CTR library and crypto_skcipher being
optimized rather than just crypto_skcipher.  It also fixes the
longstanding issue where this optimization was disabled by default.

Because CPACF_KMCTR consumes an array of pre-built counter blocks, the
old code used a global 4 KiB page protected by a semaphore via
down_trylock(), falling back to one block at a time when contended.
That approach is unsuitable for the lockless, any-context library API.
Instead, generate up to 32 counter blocks (512 bytes) at a time on the
stack using 64-bit counter increments.  This eliminates the global page
allocation, lock contention, and single-block fallback while keeping
batch sizes large enough to amortize CPACF_KMCTR overhead.

Re-enable ccm-aes-lib on s390 now that the ccm template is no longer
needed to utilize the s390 optimized AES-CTR code.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/s390/crypto/aes_s390.c | 195 +-----------------------------------
 crypto/aes.c                |   5 +-
 lib/crypto/s390/aes.h       |  94 +++++++++++++++++
 3 files changed, 98 insertions(+), 196 deletions(-)

diff --git a/arch/s390/crypto/aes_s390.c b/arch/s390/crypto/aes_s390.c
index fe0be2cc3da9e..d09b87275b9b2 100644
--- a/arch/s390/crypto/aes_s390.c
+++ b/arch/s390/crypto/aes_s390.c
@@ -27,23 +27,16 @@
 #include <linux/cpufeature.h>
 #include <linux/init.h>
 #include <linux/fips.h>
-#include <linux/semaphore.h>
 #include <linux/string.h>
 #include <crypto/xts.h>
 #include <asm/cpacf.h>
 
-static u8 *ctrblk;
-static DEFINE_SEMAPHORE(ctrblk_sem, 1);
-
-static cpacf_mask_t km_functions, kmctr_functions, kma_functions;
+static cpacf_mask_t km_functions, kma_functions;
 
 struct s390_aes_ctx {
 	u8 key[AES_MAX_KEY_SIZE];
 	int key_len;
 	unsigned long fc;
-	union {
-		struct crypto_skcipher *skcipher;
-	} fallback;
 };
 
 struct s390_xts_ctx {
@@ -69,58 +62,6 @@ struct gcm_sg_walk {
 	unsigned int nbytes;
 };
 
-static int setkey_fallback_skcipher(struct crypto_skcipher *tfm, const u8 *key,
-				    unsigned int len)
-{
-	struct s390_aes_ctx *sctx = crypto_skcipher_ctx(tfm);
-
-	crypto_skcipher_clear_flags(sctx->fallback.skcipher,
-				    CRYPTO_TFM_REQ_MASK);
-	crypto_skcipher_set_flags(sctx->fallback.skcipher,
-				  crypto_skcipher_get_flags(tfm) &
-				  CRYPTO_TFM_REQ_MASK);
-	return crypto_skcipher_setkey(sctx->fallback.skcipher, key, len);
-}
-
-static int fallback_skcipher_crypt(struct s390_aes_ctx *sctx,
-				   struct skcipher_request *req,
-				   unsigned long modifier)
-{
-	struct skcipher_request *subreq = skcipher_request_ctx(req);
-
-	*subreq = *req;
-	skcipher_request_set_tfm(subreq, sctx->fallback.skcipher);
-	return (modifier & CPACF_DECRYPT) ?
-		crypto_skcipher_decrypt(subreq) :
-		crypto_skcipher_encrypt(subreq);
-}
-
-static int fallback_init_skcipher(struct crypto_skcipher *tfm)
-{
-	const char *name = crypto_tfm_alg_name(&tfm->base);
-	struct s390_aes_ctx *sctx = crypto_skcipher_ctx(tfm);
-
-	sctx->fallback.skcipher = crypto_alloc_skcipher(name, 0,
-				CRYPTO_ALG_NEED_FALLBACK | CRYPTO_ALG_ASYNC);
-
-	if (IS_ERR(sctx->fallback.skcipher)) {
-		pr_err("Allocating AES fallback algorithm %s failed\n",
-		       name);
-		return PTR_ERR(sctx->fallback.skcipher);
-	}
-
-	crypto_skcipher_set_reqsize(tfm, sizeof(struct skcipher_request) +
-				    crypto_skcipher_reqsize(sctx->fallback.skcipher));
-	return 0;
-}
-
-static void fallback_exit_skcipher(struct crypto_skcipher *tfm)
-{
-	struct s390_aes_ctx *sctx = crypto_skcipher_ctx(tfm);
-
-	crypto_free_skcipher(sctx->fallback.skcipher);
-}
-
 static int xts_fallback_setkey(struct crypto_skcipher *tfm, const u8 *key,
 			       unsigned int len)
 {
@@ -374,124 +315,6 @@ static struct skcipher_alg fullxts_aes_alg = {
 	.decrypt		=	fullxts_aes_decrypt,
 };
 
-static int ctr_aes_set_key(struct crypto_skcipher *tfm, const u8 *in_key,
-			   unsigned int key_len)
-{
-	struct s390_aes_ctx *sctx = crypto_skcipher_ctx(tfm);
-	unsigned long fc;
-
-	/* Pick the correct function code based on the key length */
-	fc = (key_len == 16) ? CPACF_KMCTR_AES_128 :
-	     (key_len == 24) ? CPACF_KMCTR_AES_192 :
-	     (key_len == 32) ? CPACF_KMCTR_AES_256 : 0;
-
-	/* Check if the function code is available */
-	sctx->fc = (fc && cpacf_test_func(&kmctr_functions, fc)) ? fc : 0;
-	if (!sctx->fc)
-		return setkey_fallback_skcipher(tfm, in_key, key_len);
-
-	sctx->key_len = key_len;
-	memcpy(sctx->key, in_key, key_len);
-	return 0;
-}
-
-static unsigned int __ctrblk_init(u8 *ctrptr, u8 *iv, unsigned int nbytes)
-{
-	unsigned int i, n;
-
-	/* only use complete blocks, max. PAGE_SIZE */
-	memcpy(ctrptr, iv, AES_BLOCK_SIZE);
-	n = (nbytes > PAGE_SIZE) ? PAGE_SIZE : nbytes & ~(AES_BLOCK_SIZE - 1);
-	for (i = (n / AES_BLOCK_SIZE) - 1; i > 0; i--) {
-		memcpy(ctrptr + AES_BLOCK_SIZE, ctrptr, AES_BLOCK_SIZE);
-		crypto_inc(ctrptr + AES_BLOCK_SIZE, AES_BLOCK_SIZE);
-		ctrptr += AES_BLOCK_SIZE;
-	}
-	return n;
-}
-
-static int __ctr_aes_crypt(struct s390_aes_ctx *sctx,
-			   struct skcipher_walk *walk, bool locked)
-{
-	unsigned int n, nbytes;
-	int ret = 0;
-	u8 *ctrptr;
-
-	while (!ret && ((nbytes = walk->nbytes) >= AES_BLOCK_SIZE)) {
-		n = AES_BLOCK_SIZE;
-		if (nbytes >= 2 * AES_BLOCK_SIZE && locked)
-			n = __ctrblk_init(ctrblk, walk->iv, nbytes);
-		ctrptr = (n > AES_BLOCK_SIZE) ? ctrblk : walk->iv;
-		cpacf_kmctr(sctx->fc, sctx->key, walk->dst.virt.addr,
-			    walk->src.virt.addr, n, ctrptr);
-		if (ctrptr == ctrblk)
-			memcpy(walk->iv, ctrptr + n - AES_BLOCK_SIZE,
-			       AES_BLOCK_SIZE);
-		crypto_inc(walk->iv, AES_BLOCK_SIZE);
-		ret = skcipher_walk_done(walk, nbytes - n);
-	}
-
-	return ret;
-}
-
-static int ctr_aes_crypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct s390_aes_ctx *sctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	u8 buf[AES_BLOCK_SIZE];
-	int ret;
-
-	if (unlikely(!sctx->fc))
-		return fallback_skcipher_crypt(sctx, req, 0);
-
-	ret = skcipher_walk_virt(&walk, req, false);
-	if (ret)
-		return ret;
-
-	if (down_trylock(&ctrblk_sem) == 0) {
-		ret = __ctr_aes_crypt(sctx, &walk, true);
-		up(&ctrblk_sem);
-	} else {
-		ret = __ctr_aes_crypt(sctx, &walk, false);
-	}
-
-	/*
-	 * final block may be < AES_BLOCK_SIZE, copy only nbytes
-	 */
-	if (!ret && walk.nbytes > 0) {
-		memset(buf, 0, AES_BLOCK_SIZE);
-		memcpy(buf, walk.src.virt.addr, walk.nbytes);
-		cpacf_kmctr(sctx->fc, sctx->key, buf, buf,
-			    AES_BLOCK_SIZE, walk.iv);
-		memcpy(walk.dst.virt.addr, buf, walk.nbytes);
-		crypto_inc(walk.iv, AES_BLOCK_SIZE);
-		ret = skcipher_walk_done(&walk, 0);
-		memzero_explicit(buf, sizeof(buf));
-	}
-
-	return ret;
-}
-
-static struct skcipher_alg ctr_aes_alg = {
-	.base.cra_name		=	"ctr(aes)",
-	.base.cra_driver_name	=	"ctr-aes-s390",
-	.base.cra_priority	=	402,	/* ecb-aes-s390 + 1 */
-	.base.cra_flags		=	CRYPTO_ALG_NEED_FALLBACK,
-	.base.cra_blocksize	=	1,
-	.base.cra_ctxsize	=	sizeof(struct s390_aes_ctx),
-	.base.cra_module	=	THIS_MODULE,
-	.init			=	fallback_init_skcipher,
-	.exit			=	fallback_exit_skcipher,
-	.min_keysize		=	AES_MIN_KEY_SIZE,
-	.max_keysize		=	AES_MAX_KEY_SIZE,
-	.ivsize			=	AES_BLOCK_SIZE,
-	.setkey			=	ctr_aes_set_key,
-	.encrypt		=	ctr_aes_crypt,
-	.decrypt		=	ctr_aes_crypt,
-	.chunksize		=	AES_BLOCK_SIZE,
-};
-
 static int gcm_aes_setkey(struct crypto_aead *tfm, const u8 *key,
 			  unsigned int keylen)
 {
@@ -833,8 +656,6 @@ static void aes_s390_fini(void)
 {
 	while (aes_s390_skciphers_num--)
 		crypto_unregister_skcipher(aes_s390_skcipher_algs[aes_s390_skciphers_num]);
-	if (ctrblk)
-		free_page((unsigned long) ctrblk);
 
 	if (aes_s390_aead_alg)
 		crypto_unregister_aead(aes_s390_aead_alg);
@@ -846,7 +667,6 @@ static int __init aes_s390_init(void)
 
 	/* Query available functions for KM, KMC, KMCTR and KMA */
 	cpacf_query(CPACF_KM, &km_functions);
-	cpacf_query(CPACF_KMCTR, &kmctr_functions);
 	cpacf_query(CPACF_KMA, &kma_functions);
 
 	if (cpacf_test_func(&km_functions, CPACF_KM_XTS_128_FULL) ||
@@ -863,19 +683,6 @@ static int __init aes_s390_init(void)
 			goto out_err;
 	}
 
-	if (cpacf_test_func(&kmctr_functions, CPACF_KMCTR_AES_128) ||
-	    cpacf_test_func(&kmctr_functions, CPACF_KMCTR_AES_192) ||
-	    cpacf_test_func(&kmctr_functions, CPACF_KMCTR_AES_256)) {
-		ctrblk = (u8 *) __get_free_page(GFP_KERNEL);
-		if (!ctrblk) {
-			ret = -ENOMEM;
-			goto out_err;
-		}
-		ret = aes_s390_register_skcipher(&ctr_aes_alg);
-		if (ret)
-			goto out_err;
-	}
-
 	if (cpacf_test_func(&kma_functions, CPACF_KMA_GCM_AES_128) ||
 	    cpacf_test_func(&kma_functions, CPACF_KMA_GCM_AES_192) ||
 	    cpacf_test_func(&kma_functions, CPACF_KMA_GCM_AES_256)) {
diff --git a/crypto/aes.c b/crypto/aes.c
index 82bfab788b229..63c4a16b99668 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -704,6 +704,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
 		.base.cra_blocksize = 1,
@@ -1269,8 +1270,7 @@ static struct aead_alg aead_algs[] = {
 	 * the arch-optimized AES code is migrated into the library.
 	 */
 #if IS_ENABLED(CONFIG_CRYPTO_CCM) && \
-	!(IS_ENABLED(CONFIG_PPC) || \
-	  IS_ENABLED(CONFIG_S390))
+	!IS_ENABLED(CONFIG_PPC)
 	{
 		.base.cra_name = "ccm(aes)",
 		.base.cra_driver_name = "ccm-aes-lib",
@@ -1281,6 +1281,7 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 410 : 215,
 		.base.cra_blocksize = 1,
diff --git a/lib/crypto/s390/aes.h b/lib/crypto/s390/aes.h
index 4ceed66c1af62..7c6871bda4bd6 100644
--- a/lib/crypto/s390/aes.h
+++ b/lib/crypto/s390/aes.h
@@ -6,6 +6,7 @@
  */
 #include <asm/cpacf.h>
 #include <linux/cpufeature.h>
+#include <linux/unaligned.h>
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_aes128);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_aes192);
@@ -13,6 +14,9 @@ static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_aes256);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmc_aes128);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmc_aes192);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmc_aes256);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmctr_aes128);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmctr_aes192);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmctr_aes256);
 
 /*
  * When the CPU supports CPACF AES for the requested key length, we need only
@@ -157,15 +161,96 @@ static bool aes_cbc_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
+/*
+ * KMCTR consumes an array of pre-built 16-byte counter blocks rather than
+ * incrementing the counter itself.  Generate up to 32 big-endian counter
+ * blocks, or 512 bytes, at a time on the stack, keeping the stack buffer
+ * isolated from callers.
+ */
+static noinline_for_stack void
+aes_kmctr_s390(u8 *dst, const u8 *src, size_t len, u8 ctr[AES_BLOCK_SIZE],
+	       const struct aes_enckey *key, unsigned long fc)
+{
+	size_t nblocks = len / AES_BLOCK_SIZE;
+	size_t tail = len % AES_BLOCK_SIZE;
+	__be64 ctrblk[32][2];
+	u64 hi = get_unaligned_be64(&ctr[0]);
+	u64 lo = get_unaligned_be64(&ctr[8]);
+
+	while (nblocks) {
+		size_t n = min(nblocks, ARRAY_SIZE(ctrblk));
+
+		for (size_t i = 0; i < n; i++) {
+			ctrblk[i][0] = cpu_to_be64(hi);
+			ctrblk[i][1] = cpu_to_be64(lo);
+			if (unlikely(++lo == 0))
+				hi++;
+		}
+		cpacf_kmctr(fc, (void *)key->k.raw_key, dst, src,
+			    n * AES_BLOCK_SIZE, (u8 *)ctrblk);
+		dst += n * AES_BLOCK_SIZE;
+		src += n * AES_BLOCK_SIZE;
+		nblocks -= n;
+	}
+
+	if (tail) {
+		u8 buf[AES_BLOCK_SIZE] = {};
+
+		ctrblk[0][0] = cpu_to_be64(hi);
+		ctrblk[0][1] = cpu_to_be64(lo);
+		if (unlikely(++lo == 0))
+			hi++;
+		memcpy(buf, src, tail);
+		cpacf_kmctr(fc, (void *)key->k.raw_key, buf, buf,
+			    AES_BLOCK_SIZE, (u8 *)ctrblk);
+		memcpy(dst, buf, tail);
+		memzero_explicit(buf, sizeof(buf));
+	}
+
+	put_unaligned_be64(hi, &ctr[0]);
+	put_unaligned_be64(lo, &ctr[8]);
+}
+
+#define aes_ctr_arch aes_ctr_arch
+static bool aes_ctr_arch(u8 *dst, const u8 *src, size_t len,
+			 u8 ctr[AES_BLOCK_SIZE], const struct aes_enckey *key)
+{
+	unsigned long fc;
+
+	if (key->len == AES_KEYSIZE_128) {
+		if (!static_branch_likely(&have_cpacf_kmctr_aes128))
+			return false;
+		fc = CPACF_KMCTR_AES_128;
+	} else if (key->len == AES_KEYSIZE_192) {
+		if (!static_branch_likely(&have_cpacf_kmctr_aes192))
+			return false;
+		fc = CPACF_KMCTR_AES_192;
+	} else {
+		if (!static_branch_likely(&have_cpacf_kmctr_aes256))
+			return false;
+		fc = CPACF_KMCTR_AES_256;
+	}
+
+	if (unlikely(len == 0))
+		return true;
+
+	aes_kmctr_s390(dst, src, len, ctr, key, fc);
+	return true;
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_CTR */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
 	if (cpu_have_feature(S390_CPU_FEATURE_MSA)) {
 		cpacf_mask_t km_functions;
 		cpacf_mask_t kmc_functions;
+		cpacf_mask_t kmctr_functions;
 
 		cpacf_query(CPACF_KM, &km_functions);
 		cpacf_query(CPACF_KMC, &kmc_functions);
+		cpacf_query(CPACF_KMCTR, &kmctr_functions);
 
 		/*
 		 * Only enable mode-specific CPACF static keys when
@@ -176,16 +261,25 @@ static void aes_mod_init_arch(void)
 			static_branch_enable(&have_cpacf_aes128);
 			if (cpacf_test_func(&kmc_functions, CPACF_KMC_AES_128))
 				static_branch_enable(&have_cpacf_kmc_aes128);
+			if (cpacf_test_func(&kmctr_functions,
+					    CPACF_KMCTR_AES_128))
+				static_branch_enable(&have_cpacf_kmctr_aes128);
 		}
 		if (cpacf_test_func(&km_functions, CPACF_KM_AES_192)) {
 			static_branch_enable(&have_cpacf_aes192);
 			if (cpacf_test_func(&kmc_functions, CPACF_KMC_AES_192))
 				static_branch_enable(&have_cpacf_kmc_aes192);
+			if (cpacf_test_func(&kmctr_functions,
+					    CPACF_KMCTR_AES_192))
+				static_branch_enable(&have_cpacf_kmctr_aes192);
 		}
 		if (cpacf_test_func(&km_functions, CPACF_KM_AES_256)) {
 			static_branch_enable(&have_cpacf_aes256);
 			if (cpacf_test_func(&kmc_functions, CPACF_KMC_AES_256))
 				static_branch_enable(&have_cpacf_kmc_aes256);
+			if (cpacf_test_func(&kmctr_functions,
+					    CPACF_KMCTR_AES_256))
+				static_branch_enable(&have_cpacf_kmctr_aes256);
 		}
 	}
 }
-- 
2.98.0


