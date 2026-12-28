Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9ECA606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8E5dz0U
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSF4MYpz3c2Z;
	Tue, 29 Dec 2026 09:22:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496557;
	cv=none; b=oC44EJL8ONR8VAd0OQQJ/MB0AhKWSMhMwU1XUeWO9WrOpSGA78HAc8O/6Sf5BQYq5n9Bs0hPMf70Wpq00n5cas6iiOsMUzJ8WHPUK1kW1UZola2XzGK7EB98Dslvw3zgNiKY5oCkU5z6E+V/KttDtdNDC3BWi8ToXCIK6RRL5hByeC+YAALgpn1mCHePTmW3SIqqXCDHs0+y5Gh2Sj26Uu3yETpu3jIoiiIfpAQVBVsBJgWaQ/hvrMSSmp8g/f+sFK4274HVPAbty3bGfKlGts0vn5jz+34Vv+W60wPxAZrLxRad6flkCbEAwOc+1J+YoTmKqjmKVK1NMIIqanQBVg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496557; c=relaxed/relaxed;
	bh=ajA+LqxF13cMZV9tdLxMexqT2jOV3S+ZCfLigpSB+gY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bw9mZ/4/z2+IasmfFZyfKpi04gq49URAX81m6VtDwstL8Pj9t1IU9JAa/+Hy4kZVWt7wo9kR0GqGCaWVGlkuLvgNkSZRs72m4oByoKDYvxDF/rOef0d4X7V90E8KYLtOiQ+aMcLVxcal+P5rgTd3JuqFiwb8NGdocZIs0imrmfxvB1es1kRv68QMGfl6HfespmrolUDmIp6MAo6bRmCotrkg9kl3svlTwH9EUar4l0Il+m6SFcNmGSGDVXEhqt3Bha+qHxIBzLCAZm2cQKPs+H+bjYeQOO1NJAiIYY7fUkbvM57VNx1Wwh8JZVV8JUSct6BdpaYkTKsgbLqw3a5FCw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8E5dz0U; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8E5dz0U;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS12MT6z3bj7
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:24 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 41A5B419FB;
	Mon, 28 Dec 2026 22:22:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C215E1F000D9;
	Mon, 28 Dec 2026 22:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496543;
	bh=ajA+LqxF13cMZV9tdLxMexqT2jOV3S+ZCfLigpSB+gY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a8E5dz0UdtXcoVU2WXY0P23MhxD3wnYY0ohUlyNz1htF1juj0W62AE/6OtsMBeVB2
	 zki1DbkrbeUJoGaROF0y1fTvOvfNIQ0uk/baT5WhJkznwmwOlYgNnilz0q3xDUwv7i
	 7dJ9hSM9bTk0NKs9WnAbJevbPbEUnj28S1dZugt+zHO9xu6QkJNKFxVxggzQkS7cJM
	 IEWXDjfvnWvt+7CyfRckFc7OpMoV1wAMn3uH7LNeibV7ubORQaR0U1maBa9SV8vCr3
	 SNVGf+PBWS60V8+YSQqcq1aeo/GOUkrBCZiwoWtbpFwZlL6Xm+/7IfCGZANuRSZvKf
	 sqa56wp3i5EaQ==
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
Subject: [PATCH 19/40] lib/crypto: arm/aes: Move aes-ce-core.S and aes-neonbs-core.S into library
Date: Mon, 28 Dec 2026 14:21:22 -0800
Message-ID: <20261228222145.1157409-20-ebiggers@kernel.org>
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

Move aes-ce-core.S and aes-neonbs-core.S from arch/arm/crypto/ into
lib/crypto/arm/ (and thus into libaes) in preparation for optimizing the
AES mode library functions on 32-bit ARM.

Temporarily declare and export the assembly functions so that the
arch/arm/crypto/ modules continue to build until each mode is migrated.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm/crypto/Makefile                      |  4 +-
 arch/arm/crypto/aes-ce-glue.c                 | 29 +-------------
 arch/arm/crypto/aes-neonbs-glue.c             | 19 +---------
 include/crypto/aes.h                          | 38 ++++++++++++++++++-
 lib/crypto/Makefile                           |  6 ++-
 .../crypto => lib/crypto/arm}/aes-ce-core.S   |  0
 .../crypto/arm}/aes-neonbs-core.S             |  0
 lib/crypto/arm/aes.h                          | 26 +++++++++++++
 8 files changed, 72 insertions(+), 50 deletions(-)
 rename {arch/arm/crypto => lib/crypto/arm}/aes-ce-core.S (100%)
 rename {arch/arm/crypto => lib/crypto/arm}/aes-neonbs-core.S (100%)

diff --git a/arch/arm/crypto/Makefile b/arch/arm/crypto/Makefile
index e73099e120b38..f6415ae758059 100644
--- a/arch/arm/crypto/Makefile
+++ b/arch/arm/crypto/Makefile
@@ -8,6 +8,6 @@ obj-$(CONFIG_CRYPTO_AES_ARM_BS) += aes-arm-bs.o
 obj-$(CONFIG_CRYPTO_AES_ARM_CE) += aes-arm-ce.o
 obj-$(CONFIG_CRYPTO_GHASH_ARM_CE) += ghash-arm-ce.o
 
-aes-arm-bs-y	:= aes-neonbs-core.o aes-neonbs-glue.o
-aes-arm-ce-y	:= aes-ce-core.o aes-ce-glue.o
+aes-arm-bs-y	:= aes-neonbs-glue.o
+aes-arm-ce-y	:= aes-ce-glue.o
 ghash-arm-ce-y	:= ghash-ce-core.o ghash-ce-glue.o
diff --git a/arch/arm/crypto/aes-ce-glue.c b/arch/arm/crypto/aes-ce-glue.c
index 00591895d540d..d526bea896826 100644
--- a/arch/arm/crypto/aes-ce-glue.c
+++ b/arch/arm/crypto/aes-ce-glue.c
@@ -19,34 +19,7 @@
 MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS using ARMv8 Crypto Extensions");
 MODULE_AUTHOR("Ard Biesheuvel <ard.biesheuvel@linaro.org>");
 MODULE_LICENSE("GPL v2");
-
-/* defined in aes-ce-core.S */
-asmlinkage u32 ce_aes_sub(u32 input);
-asmlinkage void ce_aes_invert(void *dst, void *src);
-
-asmlinkage void ce_aes_ecb_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks);
-asmlinkage void ce_aes_ecb_decrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks);
-
-asmlinkage void ce_aes_cbc_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks, u8 iv[]);
-asmlinkage void ce_aes_cbc_decrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks, u8 iv[]);
-asmlinkage void ce_aes_cbc_cts_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int bytes, u8 const iv[]);
-asmlinkage void ce_aes_cbc_cts_decrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int bytes, u8 const iv[]);
-
-asmlinkage void ce_aes_ctr_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks, u8 ctr[]);
-
-asmlinkage void ce_aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[],
-				   int rounds, int bytes, u8 iv[],
-				   u32 const rk2[], int first);
-asmlinkage void ce_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
-				   int rounds, int bytes, u8 iv[],
-				   u32 const rk2[], int first);
+MODULE_IMPORT_NS("CRYPTO_INTERNAL");
 
 struct aes_block {
 	u8 b[AES_BLOCK_SIZE];
diff --git a/arch/arm/crypto/aes-neonbs-glue.c b/arch/arm/crypto/aes-neonbs-glue.c
index f0c8bfd2ac8fc..120cba0baf649 100644
--- a/arch/arm/crypto/aes-neonbs-glue.c
+++ b/arch/arm/crypto/aes-neonbs-glue.c
@@ -16,30 +16,13 @@
 MODULE_AUTHOR("Ard Biesheuvel <ard.biesheuvel@linaro.org>");
 MODULE_DESCRIPTION("Bit sliced AES using NEON instructions");
 MODULE_LICENSE("GPL v2");
+MODULE_IMPORT_NS("CRYPTO_INTERNAL");
 
 MODULE_ALIAS_CRYPTO("ecb(aes)");
 MODULE_ALIAS_CRYPTO("cbc(aes)");
 MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
 
-asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
-
-asmlinkage void aesbs_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks);
-asmlinkage void aesbs_ecb_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks);
-
-asmlinkage void aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
-
-asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 ctr[]);
-
-asmlinkage void aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[], int);
-asmlinkage void aesbs_xts_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[], int);
-
 struct aesbs_ctx {
 	int	rounds;
 	u8	rk[13 * (8 * AES_BLOCK_SIZE) + 32] __aligned(AES_BLOCK_SIZE);
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 763071ad2c8f8..20ba352801326 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -195,7 +195,43 @@ static inline void aes_zeroize_ctx(struct crypto_aes_ctx *ctx)
  * implementations in arch/$(SRCARCH)/crypto/.  These exports will go away when
  * that code is migrated into lib/crypto/.
  */
-#ifdef CONFIG_PPC
+#if defined(CONFIG_ARM) && defined(CONFIG_KERNEL_MODE_NEON)
+asmlinkage u32 ce_aes_sub(u32 input);
+asmlinkage void ce_aes_invert(void *dst, const void *src);
+asmlinkage void ce_aes_ecb_encrypt(u8 out[], u8 const in[], u32 const rk[],
+				   int rounds, int blocks);
+asmlinkage void ce_aes_ecb_decrypt(u8 out[], u8 const in[], u32 const rk[],
+				   int rounds, int blocks);
+asmlinkage void ce_aes_cbc_encrypt(u8 out[], u8 const in[], u32 const rk[],
+				   int rounds, int blocks, u8 iv[]);
+asmlinkage void ce_aes_cbc_decrypt(u8 out[], u8 const in[], u32 const rk[],
+				   int rounds, int blocks, u8 iv[]);
+asmlinkage void ce_aes_cbc_cts_encrypt(u8 out[], u8 const in[], u32 const rk[],
+				       int rounds, int bytes, u8 const iv[]);
+asmlinkage void ce_aes_cbc_cts_decrypt(u8 out[], u8 const in[], u32 const rk[],
+				       int rounds, int bytes, u8 const iv[]);
+asmlinkage void ce_aes_ctr_encrypt(u8 out[], u8 const in[], u32 const rk[],
+				   int rounds, int blocks, u8 ctr[]);
+asmlinkage void ce_aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[],
+				   int rounds, int bytes, u8 iv[],
+				   u32 const rk2[], int first);
+asmlinkage void ce_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
+				   int rounds, int bytes, u8 iv[],
+				   u32 const rk2[], int first);
+asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
+asmlinkage void aesbs_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks);
+asmlinkage void aesbs_ecb_decrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks);
+asmlinkage void aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks, u8 iv[]);
+asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int bytes, u8 ctr[]);
+asmlinkage void aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks, u8 iv[], int);
+asmlinkage void aesbs_xts_decrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks, u8 iv[], int);
+#elif defined(CONFIG_PPC)
 void ppc_expand_key_128(u32 *key_enc, const u8 *key);
 void ppc_expand_key_192(u32 *key_enc, const u8 *key);
 void ppc_expand_key_256(u32 *key_enc, const u8 *key);
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index 124419b49ec16..d328cadb6389c 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -58,7 +58,11 @@ libaes-y := aes.o
 ifeq ($(CONFIG_CRYPTO_LIB_AES_ARCH),y)
 CFLAGS_aes.o += -I$(src)/$(SRCARCH)
 
-libaes-$(CONFIG_ARM) += arm/aes-cipher-core.o
+ifeq ($(CONFIG_ARM),y)
+libaes-y += arm/aes-cipher-core.o
+libaes-$(CONFIG_KERNEL_MODE_NEON) += arm/aes-ce-core.o \
+				     arm/aes-neonbs-core.o
+endif
 libaes-$(CONFIG_ARM64) += arm64/aes-cipher-core.o \
 			  arm64/aes-ce-core.o \
 			  arm64/aes-ce.o \
diff --git a/arch/arm/crypto/aes-ce-core.S b/lib/crypto/arm/aes-ce-core.S
similarity index 100%
rename from arch/arm/crypto/aes-ce-core.S
rename to lib/crypto/arm/aes-ce-core.S
diff --git a/arch/arm/crypto/aes-neonbs-core.S b/lib/crypto/arm/aes-neonbs-core.S
similarity index 100%
rename from arch/arm/crypto/aes-neonbs-core.S
rename to lib/crypto/arm/aes-neonbs-core.S
diff --git a/lib/crypto/arm/aes.h b/lib/crypto/arm/aes.h
index 1dd7dfa657bb0..71a0c5c5e10df 100644
--- a/lib/crypto/arm/aes.h
+++ b/lib/crypto/arm/aes.h
@@ -13,6 +13,32 @@ asmlinkage void __aes_arm_decrypt(const u32 inv_rk[], int rounds,
 				  const u8 in[AES_BLOCK_SIZE],
 				  u8 out[AES_BLOCK_SIZE]);
 
+/*
+ * Temporary exports until arch/arm/crypto/aes-{ce,neonbs}-glue.c are migrated.
+ */
+#if IS_MODULE(CONFIG_CRYPTO_AES_ARM_CE)
+EXPORT_SYMBOL_NS_GPL(ce_aes_sub, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(ce_aes_invert, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(ce_aes_ecb_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(ce_aes_ecb_decrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_decrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_cts_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(ce_aes_cbc_cts_decrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(ce_aes_ctr_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(ce_aes_xts_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(ce_aes_xts_decrypt, "CRYPTO_INTERNAL");
+#endif
+#if IS_MODULE(CONFIG_CRYPTO_AES_ARM_BS)
+EXPORT_SYMBOL_NS_GPL(aesbs_convert_key, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_ecb_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_ecb_decrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_cbc_decrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_ctr_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_xts_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_xts_decrypt, "CRYPTO_INTERNAL");
+#endif
+
 static void aes_preparekey_arch(union aes_enckey_arch *k,
 				union aes_invkey_arch *inv_k,
 				const u8 *in_key, int key_len, int nrounds)
-- 
2.98.0


