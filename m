Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A56606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiP+fpkY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSd0T0zz3cQT;
	Tue, 29 Dec 2026 09:22:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496577;
	cv=none; b=FOfOOPir0kEZv57pH8lENBgimOe1lEqbRGpnH5X2U/2svw41WtUbhkYeMHuREyFtWGl4pOT5ofuGT/H23tjwNJ+UIecghLMkEeeCnl5v6ETmcGpwUF3MQpGn0inNSfCCtEFypbO0oxR+Pj2Ev0+V0xezGm3Co4V1l4vMUgCbGNa1r/RmlNMK1CzTZAiYsJKHU6gebNVPej/9fjPn6p7iYvyVkRPjn2x7vxTu0hT4hwmRLllzKt3Ow0BMXrbnYvnfPvphP+JsgCjAlBd+5bLXvACWXR3nq704ysG1JJ+LoWFbkKesyeBN6KfdA309O62tI9RNoXEdtG3eevOVDVkyAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496577; c=relaxed/relaxed;
	bh=hh5zHyaz59pvjBQ8+lUf7i9udaq5TFdz7KGeRRwd6zw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bPClhRD1z09jDgnNoL6i8mkskImXgfMms1vQN0Mx/GrIn0NJwbnQVXITH9JKhid51jfgJkUwaaHz95ZdVb1/TU8GGnrZyLj+UQMExfUgjW+aDxp4nFvN/ttJznxxlI5IeFv9+QvgVlA24Pr9mioD74s9tB/PKYZFS+l/1MMjuUmPwVSIh1y7ECCLheJo4+SctU6NnxDEhsDPowQC1/pTkBHD6RoYUrZ1nyA/awjTt1jCr5bs+lFtBNiZhi2XyYSxOrarzrIDnc8Jf8VsSNCnQhYsCA974FTbD0yngDHtI8KSfMywAjjiHevpJ8F+oUgBhmwY+45SNCRroYVdED51tQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiP+fpkY; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiP+fpkY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrSG6cpNz3c3x
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:38 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D99E6129D;
	Mon, 28 Dec 2026 22:22:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0681A1F000D9;
	Mon, 28 Dec 2026 22:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496550;
	bh=hh5zHyaz59pvjBQ8+lUf7i9udaq5TFdz7KGeRRwd6zw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QiP+fpkYS6ojxHT+sTParznzkrmuKh5MMK7LFqfYRPokcgnV1peSccXrg5ao6pMB9
	 rGdo3uVkSAUIqHyL7JvtvS9ieTA6HnPWCErLYxuCCH96G0s4yl3QtZrd16EaVKyjtv
	 fDl5wl7xmxcwa6W4FKw0X738tqSbNpbUJHmdZTb4MqM8TolOIzXXcaNxJoirzCQEwz
	 RykcdUKpcpigJMvtu47XZzCrzFSy6UZL/y9urOktDhrLI8k7EuHomyCvQHqogM0EZ8
	 84tesfFhP9hpisLlxirj/H2kFiKsJyZtkdPJXVby8z02heM2IBppvzgSgni4scxxAy
	 c/vh/+TOEuh4A==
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
Subject: [PATCH 33/40] lib/crypto: powerpc/aes-ecb: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:36 -0800
Message-ID: <20261228222145.1157409-34-ebiggers@kernel.org>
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

Replace the "ecb-ppc-spe" crypto_skcipher algorithm with an
implementation of the AES-ECB library hooks.  This simplifies the code
and results in both the AES-ECB library and crypto_skcipher being
optimized rather than just crypto_skcipher.  It also fixes the
longstanding issue where this optimization was disabled by default.

Note: there's no implementation of "ecb(aes)" for modern PowerPC CPUs.
So, this commit just migrates the SPE code for e500 CPUs.

No one really uses "ecb(aes)" anymore, so it probably should just be
dropped.  But that's outside the scope of this commit, which just
migrates the code while preserving the existing level of optimization.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/powerpc/crypto/aes-spe-glue.c | 52 ------------------------
 crypto/aes.c                       |  1 +
 include/crypto/aes.h               |  4 +-
 lib/crypto/powerpc/aes-spe.h       | 63 +++++++++++++++++++++++++++++-
 4 files changed, 64 insertions(+), 56 deletions(-)

diff --git a/arch/powerpc/crypto/aes-spe-glue.c b/arch/powerpc/crypto/aes-spe-glue.c
index e038488087e6b..06a842b21d5f1 100644
--- a/arch/powerpc/crypto/aes-spe-glue.c
+++ b/arch/powerpc/crypto/aes-spe-glue.c
@@ -130,45 +130,6 @@ static int ppc_xts_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 	return 0;
 }
 
-static int ppc_ecb_crypt(struct skcipher_request *req, bool enc)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct ppc_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int nbytes;
-	int err;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while ((nbytes = walk.nbytes) != 0) {
-		nbytes = min(nbytes, MAX_BYTES);
-		nbytes = round_down(nbytes, AES_BLOCK_SIZE);
-
-		spe_begin();
-		if (enc)
-			ppc_encrypt_ecb(walk.dst.virt.addr, walk.src.virt.addr,
-					ctx->key_enc, ctx->rounds, nbytes);
-		else
-			ppc_decrypt_ecb(walk.dst.virt.addr, walk.src.virt.addr,
-					ctx->key_dec, ctx->rounds, nbytes);
-		spe_end();
-
-		err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
-	}
-
-	return err;
-}
-
-static int ppc_ecb_encrypt(struct skcipher_request *req)
-{
-	return ppc_ecb_crypt(req, true);
-}
-
-static int ppc_ecb_decrypt(struct skcipher_request *req)
-{
-	return ppc_ecb_crypt(req, false);
-}
-
 static int ppc_cbc_crypt(struct skcipher_request *req, bool enc)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
@@ -365,18 +326,6 @@ static int ppc_xts_decrypt(struct skcipher_request *req)
 
 static struct skcipher_alg aes_skcipher_algs[] = {
 	{
-		.base.cra_name		=	"ecb(aes)",
-		.base.cra_driver_name	=	"ecb-ppc-spe",
-		.base.cra_priority	=	300,
-		.base.cra_blocksize	=	AES_BLOCK_SIZE,
-		.base.cra_ctxsize	=	sizeof(struct ppc_aes_ctx),
-		.base.cra_module	=	THIS_MODULE,
-		.min_keysize		=	AES_MIN_KEY_SIZE,
-		.max_keysize		=	AES_MAX_KEY_SIZE,
-		.setkey			=	ppc_aes_setkey_skcipher,
-		.encrypt		=	ppc_ecb_encrypt,
-		.decrypt		=	ppc_ecb_decrypt,
-	}, {
 		.base.cra_name		=	"cbc(aes)",
 		.base.cra_driver_name	=	"cbc-ppc-spe",
 		.base.cra_priority	=	300,
@@ -438,7 +387,6 @@ MODULE_LICENSE("GPL");
 MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS, SPE optimized");
 
 MODULE_ALIAS_CRYPTO("aes");
-MODULE_ALIAS_CRYPTO("ecb(aes)");
 MODULE_ALIAS_CRYPTO("cbc(aes)");
 MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
diff --git a/crypto/aes.c b/crypto/aes.c
index b2a7fb538add6..9050dccacf067 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -633,6 +633,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_driver_name = "ecb-aes-lib",
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_PPC) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 763071ad2c8f8..1d8521cb31221 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -200,9 +200,7 @@ void ppc_expand_key_128(u32 *key_enc, const u8 *key);
 void ppc_expand_key_192(u32 *key_enc, const u8 *key);
 void ppc_expand_key_256(u32 *key_enc, const u8 *key);
 void ppc_generate_decrypt_key(u32 *key_dec, u32 *key_enc, unsigned int key_len);
-void ppc_encrypt_ecb(u8 *out, const u8 *in, u32 *key_enc, u32 rounds,
-		     u32 bytes);
-void ppc_decrypt_ecb(u8 *out, const u8 *in, u32 *key_dec, u32 rounds,
+void ppc_encrypt_ecb(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds,
 		     u32 bytes);
 void ppc_encrypt_cbc(u8 *out, const u8 *in, u32 *key_enc, u32 rounds, u32 bytes,
 		     u8 *iv);
diff --git a/lib/crypto/powerpc/aes-spe.h b/lib/crypto/powerpc/aes-spe.h
index 48cd32ca4bd1f..d5cf3c8c8a3af 100644
--- a/lib/crypto/powerpc/aes-spe.h
+++ b/lib/crypto/powerpc/aes-spe.h
@@ -4,14 +4,29 @@
  * Copyright 2026 Google LLC
  */
 #include <asm/switch_to.h>
+#include <linux/minmax.h>
 #include <linux/preempt.h>
 
+/*
+ * SPE_AES_MAX_BYTES defines the number of bytes that are allowed to be
+ * processed between preempt_disable() and preempt_enable(). e500 cores can
+ * issue two instructions per clock cycle using one 32/64 bit unit (SU1) and one
+ * 32 bit unit (SU2). One of these can be a memory access that is executed via a
+ * single load and store unit (LSU). XTS-AES-256 takes ~780 operations per 16
+ * byte block or 25 cycles per byte. Thus 768 bytes of input data will need an
+ * estimated maximum of 20,000 cycles. Headroom for cache misses included. Even
+ * with the low end model clocked at 667 MHz this equals to a critical time
+ * window of less than 30us. The value has been chosen to process a 512 byte
+ * disk block in one or a large 1400 bytes IPsec network packet in two runs.
+ */
+#define SPE_AES_MAX_BYTES 768
+static_assert(SPE_AES_MAX_BYTES % AES_BLOCK_SIZE == 0);
+
 EXPORT_SYMBOL_GPL(ppc_expand_key_128);
 EXPORT_SYMBOL_GPL(ppc_expand_key_192);
 EXPORT_SYMBOL_GPL(ppc_expand_key_256);
 EXPORT_SYMBOL_GPL(ppc_generate_decrypt_key);
 EXPORT_SYMBOL_GPL(ppc_encrypt_ecb);
-EXPORT_SYMBOL_GPL(ppc_decrypt_ecb);
 EXPORT_SYMBOL_GPL(ppc_encrypt_cbc);
 EXPORT_SYMBOL_GPL(ppc_decrypt_cbc);
 EXPORT_SYMBOL_GPL(ppc_crypt_ctr);
@@ -67,3 +82,49 @@ static void aes_decrypt_arch(const struct aes_key *key, u8 out[AES_BLOCK_SIZE],
 	ppc_decrypt_aes(out, in, key->inv_k.spe_dec_key, key->nrounds / 2 - 1);
 	spe_end();
 }
+
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
+void ppc_decrypt_ecb(u8 *out, const u8 *in, const u32 *key_dec, u32 rounds,
+		     u32 bytes);
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_ecb_encrypt_arch aes_ecb_encrypt_arch
+static bool aes_ecb_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 const struct aes_enckey *key)
+{
+	const u32 rounds = key->nrounds / 2 - 1;
+
+	do {
+		u32 bytes = min(len, SPE_AES_MAX_BYTES);
+
+		spe_begin();
+		ppc_encrypt_ecb(dst, src, key->k.spe_enc_key, rounds, bytes);
+		spe_end();
+		src += bytes;
+		dst += bytes;
+		len -= bytes;
+	} while (len);
+	return true;
+}
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_ecb_decrypt_arch aes_ecb_decrypt_arch
+static bool aes_ecb_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 const struct aes_key *key)
+{
+	const u32 rounds = key->nrounds / 2 - 1;
+
+	do {
+		u32 bytes = min(len, SPE_AES_MAX_BYTES);
+
+		spe_begin();
+		ppc_decrypt_ecb(dst, src, key->inv_k.spe_dec_key, rounds,
+				bytes);
+		spe_end();
+		src += bytes;
+		dst += bytes;
+		len -= bytes;
+	} while (len);
+	return true;
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_ECB */
-- 
2.98.0


