Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D923606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a95TteGD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrRz2N9tz3bdW;
	Tue, 29 Dec 2026 09:22:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496543;
	cv=none; b=KH1GcoQjW6EOeosE+rx7pVgfeeO4bckE+xbINYQEIn61ZKOy2iTQhrIR4kvSiYSbjpqnB0jt2CfUeuAbTR/PDHed00GW/erY126Zbck+LUJep+5oDWdfXf1iOpbTMMPgSGoR3lxzJ5nGzizUY20qrm/yv0U5BoUBWsVPlYSzkaccILt4xoEKJqikk1Y2ozYHDIjpnjTPCOiGarh8lBoa4Gyo/Z2mgaYkjbUlbxg/GIZdNot9HUFXPLQCqeduMca0vhnkBvO9KSf8+/XziV5nMAXrAtHq99nrn9C4MFOwKNHo8Wwba+hdHkVv9QgnVDdaU+QPHSMZfUWzs0qPsC+vBg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496543; c=relaxed/relaxed;
	bh=oU3Ae3hr49uaoZ1iO6ALGoy09UsxHVVj3k2AXg938tE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=XTg+THVOroJ8jCZNn566UZh7B/yMcUu1QRSSO+9q5TbrkZa+3tm8J6Q2/QvojY588HSeuCQTB8BqlG9R0uQ569MNQf8bcxdmu0+Jh0LbqEJVuaDAKJ//ffTXYGr4kVpJR9j+hTuZhpijAvkEzVIlF0jWwyj9gEYc8uOalNFw3NxP8JtG3OnhjZjqDtL25gj2OaDEqN2IkbvFXRnDSmeREITqxXjKn8z2ddQuE4/erpDhcySUvmKwS/dLBISlD+UczGS9ofzqDPU7r4CWrsFNWWkZPEn0/Z0CAhJI1N6X7ujVw2Uyv4WElBaM4l7FxDpUNjqKEBmcDrizYl1+ia7AZg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a95TteGD; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a95TteGD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRv1xwVz30Ng
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:18 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1B2434445A;
	Mon, 28 Dec 2026 22:22:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9684B1F000DD;
	Mon, 28 Dec 2026 22:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496537;
	bh=oU3Ae3hr49uaoZ1iO6ALGoy09UsxHVVj3k2AXg938tE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a95TteGD9MJxiPchSRGZAygqVJXHSLfEiIDH84zU1oD79KJxYNZa2i4k5qypU+62m
	 UxBf3CxeDq4C4sAPsEB3LJ1583WLpwSJA6q8mB1CgLSY0lvTdH9nuXwbl+YVSVi6vl
	 aBsOMjCUisvin3EdGiTlit2dXduJdUGxPxbmY7vuQCNdmg0qiPvbKSBGwmE2BWqyRM
	 Xy1C0JqSo5YgMD0UhFKAJ5gaj21DEOvk/9DelD2SNTAreaBHjKfXjogd1KOBszzoqR
	 jJrriZDRvliqsbIrwvaSE0qGteLvW6C3+7DNhetyP+fDmHn+/qsKRvdZ+S+XvGGtI9
	 8nNP7cHlRXoDA==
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
Subject: [PATCH 07/40] lib/crypto: aes-ccm: Add architecture hooks for stitched implementations
Date: Mon, 28 Dec 2026 14:21:10 -0800
Message-ID: <20261228222145.1157409-8-ebiggers@kernel.org>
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

arch/arm64/crypto/ has a "stitched" implementation of AES-CCM that does
the AES-CBC-MAC and AES-CTR steps together.  To allow the library to use
that code, add aes_ccm_encrypt_update_arch() and
aes_ccm_decrypt_update_arch() hooks to lib/crypto/aes.c.  They are very
similar to the AES-GCM update hooks.

For now no one-shot hooks are provided.  Those are worth it for AES-GCM
to get every last bit of performance; however, AES-CCM is not used as
much, and only one architecture (arm64) optimizes AES-CCM specially
anyway.  The update hooks are good enough to preserve the main benefit
of arm64's stitched AES-CCM assembly code.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/aes.c | 72 ++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 61 insertions(+), 11 deletions(-)

diff --git a/lib/crypto/aes.c b/lib/crypto/aes.c
index 82410ed593f0e..50870703ce1c3 100644
--- a/lib/crypto/aes.c
+++ b/lib/crypto/aes.c
@@ -1855,6 +1855,45 @@ static inline void aes_gcm_fips_test(void)
 #endif /* !CONFIG_CRYPTO_LIB_AES_GCM */
 
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CCM)
+/*
+ * Hooks for optimized AES-CCM implementations, overridable by the architecture.
+ * They are called with len > 0 && len % AES_BLOCK_SIZE == 0.  I.e. they aren't
+ * expected to handle empty inputs or partial blocks, as those cases are handled
+ * by non-arch-specific code instead.
+ *
+ * mac is the CBC-MAC accumulator, unencrypted on both entry and exit.  For each
+ * plaintext block, encrypt mac and XOR the block into it.
+ *
+ * ctr is the big-endian counter block for the first block to process and must
+ * be advanced past the processed blocks.  Incrementing only the low 64 bits of
+ * ctr without carry suffices, as CCM's counter field is at most 8 bytes.
+ *
+ * Returning false causes the fallback implementation to be used instead.  In
+ * that case, mac and ctr must be left unmodified.
+ *
+ * These hooks are used only for en/decrypted data.  For the associated data
+ * aes_cbcmac_blocks() is called instead, so aes_cbcmac_blocks_arch() should be
+ * implemented too.
+ */
+#ifndef aes_ccm_encrypt_update_arch
+static bool aes_ccm_encrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					u8 mac[AES_BLOCK_SIZE],
+					u8 ctr[AES_BLOCK_SIZE],
+					const struct aes_enckey *key)
+{
+	return false;
+}
+#endif
+#ifndef aes_ccm_decrypt_update_arch
+static bool aes_ccm_decrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					u8 mac[AES_BLOCK_SIZE],
+					u8 ctr[AES_BLOCK_SIZE],
+					const struct aes_enckey *key)
+{
+	return false;
+}
+#endif
+
 int aes_ccm_preparekey(struct aes_ccm_key *key, const u8 *in_key,
 		       size_t key_len, size_t authtag_len)
 {
@@ -2004,7 +2043,7 @@ static __always_inline void aes_ccm_crypt_update(struct aes_ccm_ctx *ctx,
 						 size_t len, bool enc)
 {
 	size_t partial_len = ctx->partial_len;
-	size_t n, nblocks;
+	size_t n;
 
 	if (unlikely(len == 0))
 		return;
@@ -2049,16 +2088,27 @@ static __always_inline void aes_ccm_crypt_update(struct aes_ccm_ctx *ctx,
 
 	if (len >= AES_BLOCK_SIZE) {
 		n = round_down(len, AES_BLOCK_SIZE);
-		nblocks = len / AES_BLOCK_SIZE;
-		if (enc)
-			aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, src,
-					  nblocks, /* enc_before= */ true,
-					  /* enc_after= */ false);
-		aes_ctr(dst, src, n, ctx->ctr, &ctx->key->aes);
-		if (!enc)
-			aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, dst,
-					  nblocks, /* enc_before= */ true,
-					  /* enc_after= */ false);
+		if (enc) {
+			if (unlikely(!aes_ccm_encrypt_update_arch(
+				    dst, src, n, ctx->mac, ctx->ctr,
+				    &ctx->key->aes))) {
+				aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, src,
+						  n / AES_BLOCK_SIZE,
+						  /* enc_before= */ true,
+						  /* enc_after= */ false);
+				aes_ctr(dst, src, n, ctx->ctr, &ctx->key->aes);
+			}
+		} else {
+			if (unlikely(!aes_ccm_decrypt_update_arch(
+				    dst, src, n, ctx->mac, ctx->ctr,
+				    &ctx->key->aes))) {
+				aes_ctr(dst, src, n, ctx->ctr, &ctx->key->aes);
+				aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, dst,
+						  n / AES_BLOCK_SIZE,
+						  /* enc_before= */ true,
+						  /* enc_after= */ false);
+			}
+		}
 		dst += n;
 		src += n;
 		len -= n;
-- 
2.98.0


