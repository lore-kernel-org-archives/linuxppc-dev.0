Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E73606A682
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h34z+cw9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSV5qJnz3cHH;
	Tue, 29 Dec 2026 09:22:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496570;
	cv=none; b=coaAjEh1+QKfj4DH5xKW/4rh47hZxhMJOs3fdaeZOgPdBe4iOGsOZnK3vkz0/Zb6AE3a3i/Jbt3y/UpyyivSiODBpvANo0ax7p53+y9afj25H+qOH5iAmj03/dXEx5xQzTaUs4D9a/yXf3Ettv7K2TTNPB8W5PS7wYK6twK6Hq4pFAh/KnIBNgmrs+tmhN9p917Mqi7xbU5byoYei78WTeNUDeqAi/JQQ/hgP4tvmzQs+uKUt2I1PFYYNT5yG05rNYx1ZLKiE+YniY3inVRHbGrBCOVadr7L9Vb215m3lrw1g0LcI2g6e3S7J8COJqAQpftMo2fh3eF917tqeEYF9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496570; c=relaxed/relaxed;
	bh=Al9nFHcC0hyyeqd0y0fNCps3OitMV8bdgAdRfoOeA50=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=nWYT79h1AqiS105V7nBC7CWASnM+VRrDn6HdiZqawsrsmXKfMfF9npDnL/wvpm1K9RMjw22C+9b6JLPPjxhTo7IsngWz6Kq0mv35N0nA6oq+PHzpZJWm30boVV3qeppzs6BisPvQ9pvrDEdXGgb5mpy491i4uB1V26l93h4sZPQwJb2A/Sb0T5x5GIihF8ACzVZtL6YPfhBQ+uVbZHoVm9Sn/6ctobpOmilNe+IzILa7ixBUvDM4nuAwRdYo6CnK8iQ8iariPS4xCAEg7ScI1vnMySIE4vq/KVSE9ge24JmNS68IVENG7zHDotM8+6pFtJTU2Wrae4nntT/Q+6xjkA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h34z+cw9; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h34z+cw9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS63RJfz3bsf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:30 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F212C61301;
	Mon, 28 Dec 2026 22:22:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CA321F000E4;
	Mon, 28 Dec 2026 22:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496547;
	bh=Al9nFHcC0hyyeqd0y0fNCps3OitMV8bdgAdRfoOeA50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h34z+cw9XErZg5tUD3Wn3AwXd4ZlAh/2dZNV4uNIw90vXi0mnHcwhsG1UM6NY6KGo
	 mR86btU7DSllVYuJ5kVqkdJfTSnUfysnhD0GeErkK5XBqzI/llFqy/beP7Rv06QbSg
	 UO2+pMomVpEwJLlH2ahVrDEsCE6aT//Iv/hDXEP3e5E0y7HQNoVXVfG7q2KzSN/CzK
	 diswOYpowIwlBlCxCmfMP5eFfceD79eNRlKXrHEvsy/IXobZOIBOFPVa0nkZSfcfqA
	 /OnMxFrER7WBOn3HTzZsylXroU7+BGXqYuQqSK/TuirEFPdD0uWLHnUBQwk2p6QIYF
	 boCNJOjmOw9/A==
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
Subject: [PATCH 28/40] lib/crypto: s390/aes-cbc: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:31 -0800
Message-ID: <20261228222145.1157409-29-ebiggers@kernel.org>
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

Replace the "cbc-aes-s390" crypto_skcipher algorithm with
implementations of the AES-CBC library hooks.  This simplifies the code
and results in both the AES-CBC library and crypto_skcipher being
optimized rather than just crypto_skcipher.  It also fixes the
longstanding issue where this optimization was disabled by default.

Re-enable cts-cbc-aes-lib on s390 now that the cts template is no longer
needed to utilize the s390 optimized AES-CBC code.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/s390/crypto/aes_s390.c | 93 +------------------------------------
 crypto/aes.c                |  5 +-
 lib/crypto/s390/aes.h       | 78 +++++++++++++++++++++++++++++--
 3 files changed, 79 insertions(+), 97 deletions(-)

diff --git a/arch/s390/crypto/aes_s390.c b/arch/s390/crypto/aes_s390.c
index 319d913a8c486..fe0be2cc3da9e 100644
--- a/arch/s390/crypto/aes_s390.c
+++ b/arch/s390/crypto/aes_s390.c
@@ -35,8 +35,7 @@
 static u8 *ctrblk;
 static DEFINE_SEMAPHORE(ctrblk_sem, 1);
 
-static cpacf_mask_t km_functions, kmc_functions, kmctr_functions,
-		    kma_functions;
+static cpacf_mask_t km_functions, kmctr_functions, kma_functions;
 
 struct s390_aes_ctx {
 	u8 key[AES_MAX_KEY_SIZE];
@@ -122,87 +121,6 @@ static void fallback_exit_skcipher(struct crypto_skcipher *tfm)
 	crypto_free_skcipher(sctx->fallback.skcipher);
 }
 
-static int cbc_aes_set_key(struct crypto_skcipher *tfm, const u8 *in_key,
-			   unsigned int key_len)
-{
-	struct s390_aes_ctx *sctx = crypto_skcipher_ctx(tfm);
-	unsigned long fc;
-
-	/* Pick the correct function code based on the key length */
-	fc = (key_len == 16) ? CPACF_KMC_AES_128 :
-	     (key_len == 24) ? CPACF_KMC_AES_192 :
-	     (key_len == 32) ? CPACF_KMC_AES_256 : 0;
-
-	/* Check if the function code is available */
-	sctx->fc = (fc && cpacf_test_func(&kmc_functions, fc)) ? fc : 0;
-	if (!sctx->fc)
-		return setkey_fallback_skcipher(tfm, in_key, key_len);
-
-	sctx->key_len = key_len;
-	memcpy(sctx->key, in_key, key_len);
-	return 0;
-}
-
-static int cbc_aes_crypt(struct skcipher_request *req, unsigned long modifier)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct s390_aes_ctx *sctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int nbytes, n;
-	int ret;
-	struct {
-		u8 iv[AES_BLOCK_SIZE];
-		u8 key[AES_MAX_KEY_SIZE];
-	} param;
-
-	if (unlikely(!sctx->fc))
-		return fallback_skcipher_crypt(sctx, req, modifier);
-
-	ret = skcipher_walk_virt(&walk, req, false);
-	if (ret)
-		return ret;
-	memcpy(param.iv, walk.iv, AES_BLOCK_SIZE);
-	memcpy(param.key, sctx->key, sctx->key_len);
-	while (!ret && ((nbytes = walk.nbytes) != 0)) {
-		/* only use complete blocks */
-		n = nbytes & ~(AES_BLOCK_SIZE - 1);
-		cpacf_kmc(sctx->fc | modifier, &param,
-			  walk.dst.virt.addr, walk.src.virt.addr, n);
-		memcpy(walk.iv, param.iv, AES_BLOCK_SIZE);
-		ret = skcipher_walk_done(&walk, nbytes - n);
-	}
-	memzero_explicit(&param, sizeof(param));
-	return ret;
-}
-
-static int cbc_aes_encrypt(struct skcipher_request *req)
-{
-	return cbc_aes_crypt(req, 0);
-}
-
-static int cbc_aes_decrypt(struct skcipher_request *req)
-{
-	return cbc_aes_crypt(req, CPACF_DECRYPT);
-}
-
-static struct skcipher_alg cbc_aes_alg = {
-	.base.cra_name		=	"cbc(aes)",
-	.base.cra_driver_name	=	"cbc-aes-s390",
-	.base.cra_priority	=	402,	/* ecb-aes-s390 + 1 */
-	.base.cra_flags		=	CRYPTO_ALG_NEED_FALLBACK,
-	.base.cra_blocksize	=	AES_BLOCK_SIZE,
-	.base.cra_ctxsize	=	sizeof(struct s390_aes_ctx),
-	.base.cra_module	=	THIS_MODULE,
-	.init			=	fallback_init_skcipher,
-	.exit			=	fallback_exit_skcipher,
-	.min_keysize		=	AES_MIN_KEY_SIZE,
-	.max_keysize		=	AES_MAX_KEY_SIZE,
-	.ivsize			=	AES_BLOCK_SIZE,
-	.setkey			=	cbc_aes_set_key,
-	.encrypt		=	cbc_aes_encrypt,
-	.decrypt		=	cbc_aes_decrypt,
-};
-
 static int xts_fallback_setkey(struct crypto_skcipher *tfm, const u8 *key,
 			       unsigned int len)
 {
@@ -928,18 +846,9 @@ static int __init aes_s390_init(void)
 
 	/* Query available functions for KM, KMC, KMCTR and KMA */
 	cpacf_query(CPACF_KM, &km_functions);
-	cpacf_query(CPACF_KMC, &kmc_functions);
 	cpacf_query(CPACF_KMCTR, &kmctr_functions);
 	cpacf_query(CPACF_KMA, &kma_functions);
 
-	if (cpacf_test_func(&kmc_functions, CPACF_KMC_AES_128) ||
-	    cpacf_test_func(&kmc_functions, CPACF_KMC_AES_192) ||
-	    cpacf_test_func(&kmc_functions, CPACF_KMC_AES_256)) {
-		ret = aes_s390_register_skcipher(&cbc_aes_alg);
-		if (ret)
-			goto out_err;
-	}
-
 	if (cpacf_test_func(&km_functions, CPACF_KM_XTS_128_FULL) ||
 	    cpacf_test_func(&km_functions, CPACF_KM_XTS_256_FULL)) {
 		ret = aes_s390_register_skcipher(&fullxts_aes_alg);
diff --git a/crypto/aes.c b/crypto/aes.c
index d2cedf5a45331..82bfab788b229 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -654,6 +654,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
@@ -674,8 +675,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	 * as the arch-optimized AES code is migrated into the library.
 	 */
 #if IS_ENABLED(CONFIG_CRYPTO_CTS) && \
-	!(IS_ENABLED(CONFIG_PPC) || \
-	  IS_ENABLED(CONFIG_S390))
+	!IS_ENABLED(CONFIG_PPC)
 	{
 		.base.cra_name = "cts(cbc(aes))",
 		.base.cra_driver_name = "cts-cbc-aes-lib",
@@ -683,6 +683,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
diff --git a/lib/crypto/s390/aes.h b/lib/crypto/s390/aes.h
index cb1cf9817add8..4ceed66c1af62 100644
--- a/lib/crypto/s390/aes.h
+++ b/lib/crypto/s390/aes.h
@@ -10,6 +10,9 @@
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_aes128);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_aes192);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_aes256);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmc_aes128);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmc_aes192);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmc_aes256);
 
 /*
  * When the CPU supports CPACF AES for the requested key length, we need only
@@ -102,18 +105,87 @@ static bool aes_ecb_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_ECB */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+static bool aes_kmc_s390(u8 *dst, const u8 *src, size_t len,
+			 u8 iv[AES_BLOCK_SIZE], const struct aes_enckey *key,
+			 unsigned long modifier)
+{
+	struct {
+		u8 iv[AES_BLOCK_SIZE];
+		u8 key[AES_MAX_KEY_SIZE];
+	} param __aligned(8);
+	unsigned long fc;
+
+	if (key->len == AES_KEYSIZE_128) {
+		if (!static_branch_likely(&have_cpacf_kmc_aes128))
+			return false;
+		fc = CPACF_KMC_AES_128;
+	} else if (key->len == AES_KEYSIZE_192) {
+		if (!static_branch_likely(&have_cpacf_kmc_aes192))
+			return false;
+		fc = CPACF_KMC_AES_192;
+	} else {
+		if (!static_branch_likely(&have_cpacf_kmc_aes256))
+			return false;
+		fc = CPACF_KMC_AES_256;
+	}
+
+	memcpy(param.iv, iv, AES_BLOCK_SIZE);
+	memcpy(param.key, key->k.raw_key, key->len);
+	cpacf_kmc(fc | modifier, &param, dst, src, len);
+	memcpy(iv, param.iv, AES_BLOCK_SIZE);
+	memzero_explicit(&param, sizeof(param));
+	return true;
+}
+
+#define aes_cbc_encrypt_arch aes_cbc_encrypt_arch
+static bool aes_cbc_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 iv[AES_BLOCK_SIZE],
+				 const struct aes_enckey *key)
+{
+	return aes_kmc_s390(dst, src, len, iv, key, 0);
+}
+
+#define aes_cbc_decrypt_arch aes_cbc_decrypt_arch
+static bool aes_cbc_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 iv[AES_BLOCK_SIZE],
+				 const struct aes_key *key)
+{
+	return aes_kmc_s390(dst, src, len, iv, (const struct aes_enckey *)key,
+			    CPACF_DECRYPT);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_CBC */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
 	if (cpu_have_feature(S390_CPU_FEATURE_MSA)) {
 		cpacf_mask_t km_functions;
+		cpacf_mask_t kmc_functions;
 
 		cpacf_query(CPACF_KM, &km_functions);
-		if (cpacf_test_func(&km_functions, CPACF_KM_AES_128))
+		cpacf_query(CPACF_KMC, &kmc_functions);
+
+		/*
+		 * Only enable mode-specific CPACF static keys when
+		 * CPACF_KM_AES_* is also supported for that key size, since
+		 * aes_preparekey_arch() stores the raw key only in that case.
+		 */
+		if (cpacf_test_func(&km_functions, CPACF_KM_AES_128)) {
 			static_branch_enable(&have_cpacf_aes128);
-		if (cpacf_test_func(&km_functions, CPACF_KM_AES_192))
+			if (cpacf_test_func(&kmc_functions, CPACF_KMC_AES_128))
+				static_branch_enable(&have_cpacf_kmc_aes128);
+		}
+		if (cpacf_test_func(&km_functions, CPACF_KM_AES_192)) {
 			static_branch_enable(&have_cpacf_aes192);
-		if (cpacf_test_func(&km_functions, CPACF_KM_AES_256))
+			if (cpacf_test_func(&kmc_functions, CPACF_KMC_AES_192))
+				static_branch_enable(&have_cpacf_kmc_aes192);
+		}
+		if (cpacf_test_func(&km_functions, CPACF_KM_AES_256)) {
 			static_branch_enable(&have_cpacf_aes256);
+			if (cpacf_test_func(&kmc_functions, CPACF_KMC_AES_256))
+				static_branch_enable(&have_cpacf_kmc_aes256);
+		}
 	}
 }
-- 
2.98.0


