Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA0C606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJ+BqPps
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSF4SbCz3c2h;
	Tue, 29 Dec 2026 09:22:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496557;
	cv=none; b=AF0JCz5RR8QlUnJzDRpUnbY0sp4X9h2ILEz7rQhIgBD3AiG/hv6nbEnNC0gEdiKLE9EqcIOkLyy3w86Bv2Bm1gXKWJhui3prMa4dLb3/rw5B7AlWJpu7DVi38KNgiBC4Aj0evvv52pfiRvcfqIJWZGZK0bHyBMmQDbbSIHYOdNQ5rE1iGZwLyK1XAXOHiGWRGG3EujcKK6+B5ChTXMpeGWG6ugvV8SRpr7j69u+TbJnz3IpB4+OhUrc8uD4Jawri4TzQb3CcCPWNyR40BHegcPMPLfqbVkO8wxaTP7K8mMaXhWJXmqqpI+GNyDcKTPwfJMrl6ubjEbNhzJoje7lmmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496557; c=relaxed/relaxed;
	bh=mrHhYwjdtd63ogUpLBak5Scek+rsvFw6Rt4/xnzet4o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Xcaejj6ZiC5jV77vG1XzF57C4H/cFS6aK7XYXJSxXmmrUSJcY8wCzW2lKzxEMJkcEzOKLYZnEQn/K2oC0uKdGjVCcEEaG+Xz2BmDXSBfa0WhnzIjFrJABI9vdKLxKHaHTE2aCgCAjk+SMMLsJrdWqty2vqW3XjtnJYpDQWIgHd1YnGdR3ifCq8Pj8waYKvYoGJWV+FeBVsfnrNSiNL1cFmdJ7sdfDTPNlUBkea8itAd8tpVTKu3xVP2I0xukLbUqWhvWSin+DbiuYKBYQb+wnkdcpKPT4wPLH7zpJ/ronVs937bOJMjxYZCD3vOGBFEYVHqUF1+kOL7wXv4EePE3zQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJ+BqPps; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJ+BqPps;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS13m2rz3bjW
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C262A434DD;
	Mon, 28 Dec 2026 22:22:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BE891F000DA;
	Mon, 28 Dec 2026 22:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496543;
	bh=mrHhYwjdtd63ogUpLBak5Scek+rsvFw6Rt4/xnzet4o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AJ+BqPpsz53zoA1hyUAkImut0pln45jN/mxVyssYsytQkTYfY0/HwMyJq8ahr5DFM
	 QGqyq/88GAU9yIo7u/P+c9gsVNociYatDamnqciaMogfvzPKbZg+l6FUf3KiW5WPNP
	 v71kqNYtZSP1HNG398aQ4018QSqMEcAaHG5AjVkOh0+w2g1TVcNdop7ngTRqS9qNTc
	 2H/AJpFCajAaey1i1A0KM6ahsKqPRfXuLFROWbkUAeCsiNbMmTJi1w81b0uq5uT0ar
	 9E/jgj9JCYwTqenJuaqDBglLkAdqqxevgfJ9vKGjOwwVNWtUTOnkoKNqunFiDn5bpR
	 iUnyJHwiohNMQ==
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
Subject: [PATCH 20/40] lib/crypto: arm/aes: Add CE key expansion and single-block AES
Date: Mon, 28 Dec 2026 14:21:23 -0800
Message-ID: <20261228222145.1157409-21-ebiggers@kernel.org>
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

Wire up ARMv8 Crypto Extensions key expansion and single-block AES
en/decryption in libaes when AES instructions are available.

Previously, arch/arm/crypto/ used CE instructions for key expansion,
AES-XTS ciphertext stealing, and AES-GCM J_0 and partial-block
encryption, while libaes always used generic C key expansion and scalar
assembly.  Because lib/crypto/aes.c delegates AES-XTS ciphertext
stealing and incremental AES-GCM J_0 and partial-block handling to
aes_encrypt() and aes_decrypt(), adding CE key expansion and
single-block AES prevents those paths from regressing to scalar
table-based AES when the modes are migrated.

The CE-expanded round keys use the same format as
aes_expandkey_generic(), and non-SIMD contexts fall back to scalar AES.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/arm/aes-ce-core.S |  24 ++++++
 lib/crypto/arm/aes.h         | 151 ++++++++++++++++++++++++++++++++++-
 2 files changed, 174 insertions(+), 1 deletion(-)

diff --git a/lib/crypto/arm/aes-ce-core.S b/lib/crypto/arm/aes-ce-core.S
index 312428d83eedb..bfe45231eb383 100644
--- a/lib/crypto/arm/aes-ce-core.S
+++ b/lib/crypto/arm/aes-ce-core.S
@@ -165,6 +165,30 @@ ENDPROC(aes_decrypt_4x)
 	vld1.32		{q14}, [ip]		@ load last round key
 	.endm
 
+	/*
+	 * ce_aes_encrypt(u8 out[16], const u8 in[16], const u32 rk[],
+	 *		  int rounds)
+	 * ce_aes_decrypt(u8 out[16], const u8 in[16], const u32 rk[],
+	 *		  int rounds)
+	 */
+ENTRY(ce_aes_encrypt)
+	push		{r3, lr}
+	prepare_key	r2, r3
+	vld1.8		{q0}, [r1]
+	bl		aes_encrypt
+	vst1.8		{q0}, [r0]
+	pop		{r3, pc}
+ENDPROC(ce_aes_encrypt)
+
+ENTRY(ce_aes_decrypt)
+	push		{r3, lr}
+	prepare_key	r2, r3
+	vld1.8		{q0}, [r1]
+	bl		aes_decrypt
+	vst1.8		{q0}, [r0]
+	pop		{r3, pc}
+ENDPROC(ce_aes_decrypt)
+
 	/*
 	 * aes_ecb_encrypt(u8 out[], u8 const in[], u32 const rk[], int rounds,
 	 *		   int blocks)
diff --git a/lib/crypto/arm/aes.h b/lib/crypto/arm/aes.h
index 71a0c5c5e10df..e0c780f301a30 100644
--- a/lib/crypto/arm/aes.h
+++ b/lib/crypto/arm/aes.h
@@ -2,7 +2,7 @@
 /*
  * AES block cipher, optimized for ARM
  *
- * Copyright (C) 2017 Linaro Ltd.
+ * Copyright (C) 2015 - 2017 Linaro Ltd.
  * Copyright 2026 Google LLC
  */
 
@@ -39,10 +39,146 @@ EXPORT_SYMBOL_NS_GPL(aesbs_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_xts_decrypt, "CRYPTO_INTERNAL");
 #endif
 
+#ifdef CONFIG_KERNEL_MODE_NEON
+#include <asm/hwcap.h>
+#include <asm/simd.h>
+#include <linux/unaligned.h>
+
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_aes);
+
+static inline bool aes_ce_usable(void)
+{
+	return static_branch_likely(&have_aes) && likely(may_use_simd());
+}
+
+struct aes_block {
+	u8 b[AES_BLOCK_SIZE];
+};
+
+asmlinkage u32 ce_aes_sub(u32 input);
+asmlinkage void ce_aes_invert(void *dst, const void *src);
+asmlinkage void ce_aes_encrypt(u8 out[AES_BLOCK_SIZE],
+			       const u8 in[AES_BLOCK_SIZE], const u32 rk[],
+			       int rounds);
+asmlinkage void ce_aes_decrypt(u8 out[AES_BLOCK_SIZE],
+			       const u8 in[AES_BLOCK_SIZE], const u32 inv_rk[],
+			       int rounds);
+
+/*
+ * Expand an AES key using the crypto extensions if supported and usable.  The
+ * expanded key format is compatible with aes_expandkey_generic().  The outputs
+ * are @rndkeys (required) and @inv_rndkeys (optional).
+ */
+static bool aes_expandkey_ce(u32 rndkeys[], u32 *inv_rndkeys, const u8 *in_key,
+			     int key_len, int nrounds)
+{
+	static const u8 rcon[] = {
+		0x01, 0x02, 0x04, 0x08, 0x10, 0x20, 0x40, 0x80, 0x1b, 0x36,
+	};
+	u32 kwords = key_len / sizeof(u32);
+	struct aes_block *key_enc, *key_dec;
+	int i, j;
+
+	if (!aes_ce_usable())
+		return false;
+
+	for (i = 0; i < kwords; i++)
+		rndkeys[i] = get_unaligned_le32(&in_key[i * sizeof(u32)]);
+
+	scoped_ksimd() {
+		for (i = 0; i < sizeof(rcon); i++) {
+			u32 *rki = &rndkeys[i * kwords];
+			u32 *rko = rki + kwords;
+
+			rko[0] = ror32(ce_aes_sub(rki[kwords - 1]), 8) ^
+				 rcon[i] ^ rki[0];
+			rko[1] = rko[0] ^ rki[1];
+			rko[2] = rko[1] ^ rki[2];
+			rko[3] = rko[2] ^ rki[3];
+
+			if (key_len == AES_KEYSIZE_192) {
+				if (i >= 7)
+					break;
+				rko[4] = rko[3] ^ rki[4];
+				rko[5] = rko[4] ^ rki[5];
+			} else if (key_len == AES_KEYSIZE_256) {
+				if (i >= 6)
+					break;
+				rko[4] = ce_aes_sub(rko[3]) ^ rki[4];
+				rko[5] = rko[4] ^ rki[5];
+				rko[6] = rko[5] ^ rki[6];
+				rko[7] = rko[6] ^ rki[7];
+			}
+		}
+
+		/*
+		 * Generate the decryption keys for the Equivalent Inverse
+		 * Cipher.  This involves reversing the order of the round
+		 * keys, and applying the Inverse Mix Columns transformation on
+		 * all but the first and the last one.
+		 */
+		if (inv_rndkeys) {
+			key_enc = (struct aes_block *)rndkeys;
+			key_dec = (struct aes_block *)inv_rndkeys;
+			j = nrounds;
+
+			key_dec[0] = key_enc[j];
+			for (i = 1, j--; j > 0; i++, j--)
+				ce_aes_invert(key_dec + i, key_enc + j);
+			key_dec[i] = key_enc[0];
+		}
+	}
+	return true;
+}
+
+static bool aes_encrypt_ce(const struct aes_enckey *key, u8 out[AES_BLOCK_SIZE],
+			   const u8 in[AES_BLOCK_SIZE])
+{
+	if (!aes_ce_usable())
+		return false;
+	scoped_ksimd()
+		ce_aes_encrypt(out, in, key->k.rndkeys, key->nrounds);
+	return true;
+}
+
+static bool aes_decrypt_ce(const struct aes_key *key, u8 out[AES_BLOCK_SIZE],
+			   const u8 in[AES_BLOCK_SIZE])
+{
+	if (!aes_ce_usable())
+		return false;
+	scoped_ksimd()
+		ce_aes_decrypt(out, in, key->inv_k.inv_rndkeys, key->nrounds);
+	return true;
+}
+#else /* CONFIG_KERNEL_MODE_NEON */
+static inline bool aes_expandkey_ce(u32 rndkeys[], u32 *inv_rndkeys,
+				    const u8 *in_key, int key_len, int nrounds)
+{
+	return false;
+}
+
+static inline bool aes_encrypt_ce(const struct aes_enckey *key,
+				  u8 out[AES_BLOCK_SIZE],
+				  const u8 in[AES_BLOCK_SIZE])
+{
+	return false;
+}
+
+static inline bool aes_decrypt_ce(const struct aes_key *key,
+				  u8 out[AES_BLOCK_SIZE],
+				  const u8 in[AES_BLOCK_SIZE])
+{
+	return false;
+}
+#endif /* !CONFIG_KERNEL_MODE_NEON */
+
 static void aes_preparekey_arch(union aes_enckey_arch *k,
 				union aes_invkey_arch *inv_k,
 				const u8 *in_key, int key_len, int nrounds)
 {
+	if (aes_expandkey_ce(k->rndkeys, inv_k ? inv_k->inv_rndkeys : NULL,
+			     in_key, key_len, nrounds))
+		return;
 	aes_expandkey_generic(k->rndkeys, inv_k ? inv_k->inv_rndkeys : NULL,
 			      in_key, key_len);
 }
@@ -51,6 +187,8 @@ static void aes_encrypt_arch(const struct aes_enckey *key,
 			     u8 out[AES_BLOCK_SIZE],
 			     const u8 in[AES_BLOCK_SIZE])
 {
+	if (aes_encrypt_ce(key, out, in))
+		return;
 	if (!IS_ENABLED(CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS) &&
 	    !IS_ALIGNED((uintptr_t)out | (uintptr_t)in, 4)) {
 		u8 bounce_buf[AES_BLOCK_SIZE] __aligned(4);
@@ -68,6 +206,8 @@ static void aes_decrypt_arch(const struct aes_key *key,
 			     u8 out[AES_BLOCK_SIZE],
 			     const u8 in[AES_BLOCK_SIZE])
 {
+	if (aes_decrypt_ce(key, out, in))
+		return;
 	if (!IS_ENABLED(CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS) &&
 	    !IS_ALIGNED((uintptr_t)out | (uintptr_t)in, 4)) {
 		u8 bounce_buf[AES_BLOCK_SIZE] __aligned(4);
@@ -80,3 +220,12 @@ static void aes_decrypt_arch(const struct aes_key *key,
 	}
 	__aes_arm_decrypt(key->inv_k.inv_rndkeys, key->nrounds, in, out);
 }
+
+#ifdef CONFIG_KERNEL_MODE_NEON
+#define aes_mod_init_arch aes_mod_init_arch
+static void aes_mod_init_arch(void)
+{
+	if ((elf_hwcap & HWCAP_NEON) && (elf_hwcap2 & HWCAP2_AES))
+		static_branch_enable(&have_aes);
+}
+#endif /* CONFIG_KERNEL_MODE_NEON */
-- 
2.98.0


