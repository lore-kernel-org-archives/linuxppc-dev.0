Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA97606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GEF3vVc0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSf0CTrz3cSJ;
	Tue, 29 Dec 2026 09:22:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496577;
	cv=none; b=dhpdtNcTMTpX/xdvTsDDTXs4FcNYEM9qMrrbPPemfbcF4kpGGTm14YMXfwFpIMZ+OxlZd3Tt2481HrYOK4ExHGtLaIlyj9+gvavXR9U7jpy80kM+c08nFIPoC/C7TepGnhunBD7YAgbqV9Zm5r1SOsei37Owh4dlPnnwr1cj2/UBjv454a9LUv7OjShWGhRYUurRBVOnIV+sUU4DW8c8rqlPpwi+Ed/dG80ux3P2phfP5teBPc6w1symFGLjZOciwCmmhFWX6d4kvOrMD7b0WLjY1N5DRTy8pFvn4STfH2I9nr5XCFoUt32lb9v6blPsk1LxiOoGojl6lDz0az4Khw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496577; c=relaxed/relaxed;
	bh=q+KAvK3fHtubX+8cf3/qpORhSYNnUlYKHPukcO45Ka8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=RKVpg7IiVSFywZv1vTaC07aqJanoVcjTneaEALbp57t0/U+9KtF4XKYchIWUtoey9lLNeMr80gd0sR6YZVRdOsA1ec7zuyeP4PZvzSVxcRXNQ6QcJs3JMn9+8+O/BTJD1QvgivJty7pvvlTtOrBzE+zy5Mx99OfgBlTIlSxGs17orE0WfMUlIt9okiAdMKX7XBJMEkjUA91kuBJNSK6BgKjSraxqGlvmgJOxFTD6XRitXY0z97tQ/n16INSP8ysbMiOZBFPy595hdsKsoj/6xwfQ+Nc/ePWw4fP2R3eB+Ig72RprTuB9DbzZU+1+fIht3NdvLOvICHey7QuDec0K2Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GEF3vVc0; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GEF3vVc0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS541SXz3br2
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:29 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EAC3660D61;
	Mon, 28 Dec 2026 22:22:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655531F000DE;
	Mon, 28 Dec 2026 22:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496546;
	bh=q+KAvK3fHtubX+8cf3/qpORhSYNnUlYKHPukcO45Ka8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GEF3vVc0Z9o42NjoVFtgLdy15PRsGmS4PKXthBem8zhck+L/7DzdFfVfNvaxDPl9r
	 IgdA2amqRKCsMe/dJUtPRcaFX/Lsnlq8mklLDlkSzJjmBvd7ipfkxyXpX+GPOfjf1u
	 9MfNapSZIp/lsvgf3CD4rIKZybfHG9GxhH17kcT0EKsecSAGaGsxiMQ9q2wnDcLIHh
	 mFQFIpTh0jk2214I7gclfy25aOobSVj6Yg1JOIKrtiRR3ACRpfXo46V1SCoUyXW84V
	 0exF31nsfQA3/G1DGjzNaGoMsS31vZ1Q3sI+sAvxleZ/Iq8UD0/w635UN64L5+WDOX
	 ino+YfpmTOtTg==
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
Subject: [PATCH 26/40] lib/crypto: arm/aes-gcm: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:29 -0800
Message-ID: <20261228222145.1157409-27-ebiggers@kernel.org>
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

Replace the "gcm-aes-ce" and "rfc4106-gcm-aes-ce" crypto_aead algorithms
with implementations of the AES-GCM library hooks, and re-enable
"gcm-aes-lib" and "rfc4106-gcm-aes-lib" on ARM.  This simplifies the
code and results in both the AES-GCM library and crypto_aead being
optimized rather than just crypto_aead.  It also fixes the longstanding
issue where this optimization was disabled by default.

Key changes as part of fitting the code into lib/crypto/:

- Use pmull_gcm_{en,de}crypt() and pmull_gcm_{enc,dec}_final() in the
  one-shot hooks for contiguous messages (processing payload blocks in
  4 KiB NEON chunks to bound preemption latency, and exporting
  pmull_ghash_blocks_p64() from libgf128hash so associated data stays in
  the same NEON section as in ghash-ce-glue.c), and use
  pmull_gcm_{en,de}crypt() in the data update hooks for full payload
  blocks in incremental, nonlinear, and HIGHMEM requests.

- Drop the :128 NEON alignment specifiers on round key and GHASH key
  loads in aes-ce-gcm.S, since struct aes_gcm_key only guarantees 8-byte
  alignment.

- Load round keys with vld1.32 and load/store struct polyval_elem with
  vld1.8 and vst1.8 so accelerated AES-GCM works on
  CONFIG_CPU_BIG_ENDIAN without runtime byte swaps, lifting the
  !CPU_BIG_ENDIAN restriction that CRYPTO_GHASH_ARM_CE had.

- Make pmull_gcm_dec_final() output the computed 16-byte tag and verify
  key->authtag_len bytes in C with crypto_memneq(), avoiding copying
  short tags into a 16-byte stack buffer before calling the assembly.

- Fix the old driver's 32-bit bit-length overflow on AAD or payloads of
  512 MiB or larger by computing bit lengths in 64 bits, and require
  both HWCAP2_AES and HWCAP2_PMULL instead of checking only HWCAP2_PMULL.

This removes ghash-ce-glue.c, CRYPTO_GHASH_ARM_CE, its entries in the
ARM defconfigs, and the now-empty arch/arm/crypto/ directory.  The ARM
optimized AES-GCM code is now automatically part of the libaes module
when an in-kernel user needs AES-GCM support.  The corresponding
crypto_aead support is now provided by the aes module, controlled by the
pre-existing options CRYPTO_AES and CRYPTO_GCM.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm/Kbuild                               |   1 -
 arch/arm/configs/milbeaut_m10v_defconfig      |   1 -
 arch/arm/configs/multi_v7_defconfig           |   1 -
 arch/arm/configs/omap2plus_defconfig          |   1 -
 arch/arm/crypto/.gitignore                    |   5 -
 arch/arm/crypto/Kconfig                       |  19 -
 arch/arm/crypto/Makefile                      |   8 -
 arch/arm/crypto/ghash-ce-glue.c               | 446 ------------------
 crypto/Kconfig                                |   3 -
 crypto/aes.c                                  |   9 +-
 lib/crypto/Makefile                           |   3 +
 .../crypto/arm/aes-ce-gcm.S                   | 234 ++++-----
 lib/crypto/arm/aes.h                          | 248 ++++++++++
 lib/crypto/arm/gf128hash.h                    |   1 +
 14 files changed, 345 insertions(+), 635 deletions(-)
 delete mode 100644 arch/arm/crypto/.gitignore
 delete mode 100644 arch/arm/crypto/Kconfig
 delete mode 100644 arch/arm/crypto/Makefile
 delete mode 100644 arch/arm/crypto/ghash-ce-glue.c
 rename arch/arm/crypto/ghash-ce-core.S => lib/crypto/arm/aes-ce-gcm.S (67%)

diff --git a/arch/arm/Kbuild b/arch/arm/Kbuild
index 69de6b6243c70..c905c3647349e 100644
--- a/arch/arm/Kbuild
+++ b/arch/arm/Kbuild
@@ -8,7 +8,6 @@ obj-$(CONFIG_VDSO)		+= vdso/
 obj-y				+= kernel/ mm/ common/
 obj-y				+= probes/
 obj-y				+= net/
-obj-y				+= crypto/
 
 # for cleaning
 subdir- += boot
diff --git a/arch/arm/configs/milbeaut_m10v_defconfig b/arch/arm/configs/milbeaut_m10v_defconfig
index 11866650713f2..c5759d9e187c9 100644
--- a/arch/arm/configs/milbeaut_m10v_defconfig
+++ b/arch/arm/configs/milbeaut_m10v_defconfig
@@ -97,7 +97,6 @@ CONFIG_CRYPTO_SELFTESTS=y
 # CONFIG_CRYPTO_ECHAINIV is not set
 CONFIG_CRYPTO_AES=y
 CONFIG_CRYPTO_SEQIV=m
-CONFIG_CRYPTO_GHASH_ARM_CE=m
 # CONFIG_CRYPTO_HW is not set
 CONFIG_DMA_CMA=y
 CONFIG_CMA_SIZE_MBYTES=64
diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 4061f069afec4..175f4d3b1572b 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -1295,7 +1295,6 @@ CONFIG_CRYPTO_USER_API_HASH=m
 CONFIG_CRYPTO_USER_API_SKCIPHER=m
 CONFIG_CRYPTO_USER_API_RNG=m
 CONFIG_CRYPTO_USER_API_AEAD=m
-CONFIG_CRYPTO_GHASH_ARM_CE=m
 CONFIG_CRYPTO_AES=m
 CONFIG_CRYPTO_DEV_SUN4I_SS=m
 CONFIG_CRYPTO_DEV_FSL_CAAM=m
diff --git a/arch/arm/configs/omap2plus_defconfig b/arch/arm/configs/omap2plus_defconfig
index 1741ed569e3f3..050f1c49a14bd 100644
--- a/arch/arm/configs/omap2plus_defconfig
+++ b/arch/arm/configs/omap2plus_defconfig
@@ -716,7 +716,6 @@ CONFIG_CRYPTO_LZO=y
 CONFIG_CRYPTO_ZSTD=y
 CONFIG_CRYPTO_USER_API_HASH=m
 CONFIG_CRYPTO_USER_API_SKCIPHER=m
-CONFIG_CRYPTO_GHASH_ARM_CE=m
 CONFIG_CRYPTO_AES=m
 CONFIG_CRYPTO_DEV_OMAP=m
 CONFIG_CRYPTO_DEV_OMAP_SHAM=m
diff --git a/arch/arm/crypto/.gitignore b/arch/arm/crypto/.gitignore
deleted file mode 100644
index 8d7f4bcaec2cc..0000000000000
--- a/arch/arm/crypto/.gitignore
+++ /dev/null
@@ -1,5 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0-only
-aesbs-core.S
-sha256-core.S
-sha512-core.S
-poly1305-core.S
diff --git a/arch/arm/crypto/Kconfig b/arch/arm/crypto/Kconfig
deleted file mode 100644
index 11cad7f9b40d1..0000000000000
--- a/arch/arm/crypto/Kconfig
+++ /dev/null
@@ -1,19 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-
-menu "Accelerated Cryptographic Algorithms for CPU (arm)"
-
-config CRYPTO_GHASH_ARM_CE
-	tristate "AEAD cipher: AES in GCM mode (ARMv8 Crypto Extensions)"
-	depends on KERNEL_MODE_NEON && !CPU_BIG_ENDIAN
-	select CRYPTO_AEAD
-	select CRYPTO_LIB_AES
-	select CRYPTO_LIB_GF128MUL
-	select CRYPTO_SKCIPHER
-	help
-	  AEAD cipher: AES-GCM
-
-	  Architecture: arm using
-	  - ARMv8 Crypto Extensions
-
-endmenu
-
diff --git a/arch/arm/crypto/Makefile b/arch/arm/crypto/Makefile
deleted file mode 100644
index 840b3095cb06f..0000000000000
--- a/arch/arm/crypto/Makefile
+++ /dev/null
@@ -1,8 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-#
-# Arch-specific CryptoAPI modules.
-#
-
-obj-$(CONFIG_CRYPTO_GHASH_ARM_CE) += ghash-arm-ce.o
-
-ghash-arm-ce-y	:= ghash-ce-core.o ghash-ce-glue.o
diff --git a/arch/arm/crypto/ghash-ce-glue.c b/arch/arm/crypto/ghash-ce-glue.c
deleted file mode 100644
index 9aa0ada5b627b..0000000000000
--- a/arch/arm/crypto/ghash-ce-glue.c
+++ /dev/null
@@ -1,446 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * AES-GCM using ARMv8 Crypto Extensions
- *
- * Copyright (C) 2015 - 2018 Linaro Ltd.
- * Copyright (C) 2023 Google LLC.
- */
-
-#include <asm/hwcap.h>
-#include <asm/neon.h>
-#include <crypto/aes.h>
-#include <crypto/b128ops.h>
-#include <crypto/gcm.h>
-#include <crypto/gf128mul.h>
-#include <crypto/ghash.h>
-#include <crypto/internal/aead.h>
-#include <crypto/internal/skcipher.h>
-#include <crypto/scatterwalk.h>
-#include <linux/cpufeature.h>
-#include <linux/errno.h>
-#include <linux/jump_label.h>
-#include <linux/kernel.h>
-#include <linux/module.h>
-#include <linux/string.h>
-#include <linux/unaligned.h>
-
-MODULE_DESCRIPTION("AES-GCM using ARMv8 Crypto Extensions");
-MODULE_AUTHOR("Ard Biesheuvel <ardb@kernel.org>");
-MODULE_LICENSE("GPL");
-MODULE_ALIAS_CRYPTO("gcm(aes)");
-MODULE_ALIAS_CRYPTO("rfc4106(gcm(aes))");
-
-#define RFC4106_NONCE_SIZE	4
-
-struct gcm_key {
-	u64	h[4][2];
-	u32	rk[AES_MAX_KEYLENGTH_U32];
-	int	rounds;
-	u8	nonce[];	// for RFC4106 nonce
-};
-
-asmlinkage void pmull_ghash_update_p64(int blocks, u64 dg[], const char *src,
-				       u64 const h[4][2], const char *head);
-
-static void ghash_reflect(u64 h[], const be128 *k)
-{
-	u64 carry = be64_to_cpu(k->a) >> 63;
-
-	h[0] = (be64_to_cpu(k->b) << 1) | carry;
-	h[1] = (be64_to_cpu(k->a) << 1) | (be64_to_cpu(k->b) >> 63);
-
-	if (carry)
-		h[1] ^= 0xc200000000000000UL;
-}
-
-void pmull_gcm_encrypt(int blocks, u64 dg[], const char *src,
-		       struct gcm_key const *k, char *dst,
-		       const char *iv, int rounds, u32 counter);
-
-void pmull_gcm_enc_final(int blocks, u64 dg[], char *tag,
-			 struct gcm_key const *k, char *head,
-			 const char *iv, int rounds, u32 counter);
-
-void pmull_gcm_decrypt(int bytes, u64 dg[], const char *src,
-		       struct gcm_key const *k, char *dst,
-		       const char *iv, int rounds, u32 counter);
-
-int pmull_gcm_dec_final(int bytes, u64 dg[], char *tag,
-			struct gcm_key const *k, char *head,
-			const char *iv, int rounds, u32 counter,
-			const char *otag, int authsize);
-
-static int gcm_aes_setkey(struct crypto_aead *tfm, const u8 *inkey,
-			  unsigned int keylen)
-{
-	struct gcm_key *ctx = crypto_aead_ctx(tfm);
-	struct aes_enckey aes_key;
-	be128 h, k;
-	int ret;
-
-	ret = aes_prepareenckey(&aes_key, inkey, keylen);
-	if (ret)
-		return -EINVAL;
-
-	aes_encrypt(&aes_key, (u8 *)&k, (u8[AES_BLOCK_SIZE]){});
-
-	/*
-	 * Note: this assumes that the arm implementation of the AES library
-	 * stores the standard round keys in k.rndkeys.
-	 */
-	memcpy(ctx->rk, aes_key.k.rndkeys, sizeof(ctx->rk));
-	ctx->rounds = 6 + keylen / 4;
-
-	memzero_explicit(&aes_key, sizeof(aes_key));
-
-	ghash_reflect(ctx->h[0], &k);
-
-	h = k;
-	gf128mul_lle(&h, &k);
-	ghash_reflect(ctx->h[1], &h);
-
-	gf128mul_lle(&h, &k);
-	ghash_reflect(ctx->h[2], &h);
-
-	gf128mul_lle(&h, &k);
-	ghash_reflect(ctx->h[3], &h);
-
-	return 0;
-}
-
-static int gcm_aes_setauthsize(struct crypto_aead *tfm, unsigned int authsize)
-{
-	return crypto_gcm_check_authsize(authsize);
-}
-
-static void gcm_update_mac(u64 dg[], const u8 *src, int count, u8 buf[],
-			   int *buf_count, struct gcm_key *ctx)
-{
-	if (*buf_count > 0) {
-		int buf_added = min(count, GHASH_BLOCK_SIZE - *buf_count);
-
-		memcpy(&buf[*buf_count], src, buf_added);
-
-		*buf_count += buf_added;
-		src += buf_added;
-		count -= buf_added;
-	}
-
-	if (count >= GHASH_BLOCK_SIZE || *buf_count == GHASH_BLOCK_SIZE) {
-		int blocks = count / GHASH_BLOCK_SIZE;
-
-		pmull_ghash_update_p64(blocks, dg, src, ctx->h,
-				       *buf_count ? buf : NULL);
-
-		src += blocks * GHASH_BLOCK_SIZE;
-		count %= GHASH_BLOCK_SIZE;
-		*buf_count = 0;
-	}
-
-	if (count > 0) {
-		memcpy(buf, src, count);
-		*buf_count = count;
-	}
-}
-
-static void gcm_calculate_auth_mac(struct aead_request *req, u64 dg[], u32 len)
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	struct gcm_key *ctx = crypto_aead_ctx(aead);
-	u8 buf[GHASH_BLOCK_SIZE];
-	struct scatter_walk walk;
-	int buf_count = 0;
-
-	scatterwalk_start(&walk, req->src);
-
-	do {
-		unsigned int n;
-
-		n = scatterwalk_next(&walk, len);
-		gcm_update_mac(dg, walk.addr, n, buf, &buf_count, ctx);
-		scatterwalk_done_src(&walk,  n);
-
-		if (unlikely(len / SZ_4K > (len - n) / SZ_4K)) {
-			kernel_neon_end();
-			kernel_neon_begin();
-		}
-
-		len -= n;
-	} while (len);
-
-	if (buf_count) {
-		memset(&buf[buf_count], 0, GHASH_BLOCK_SIZE - buf_count);
-		pmull_ghash_update_p64(1, dg, buf, ctx->h, NULL);
-	}
-}
-
-static int gcm_encrypt(struct aead_request *req, const u8 *iv, u32 assoclen)
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	struct gcm_key *ctx = crypto_aead_ctx(aead);
-	struct skcipher_walk walk;
-	u8 buf[AES_BLOCK_SIZE];
-	u32 counter = 2;
-	u64 dg[2] = {};
-	be128 lengths;
-	const u8 *src;
-	u8 *tag, *dst;
-	int tail, err;
-
-	err = skcipher_walk_aead_encrypt(&walk, req, false);
-
-	kernel_neon_begin();
-
-	if (assoclen)
-		gcm_calculate_auth_mac(req, dg, assoclen);
-
-	src = walk.src.virt.addr;
-	dst = walk.dst.virt.addr;
-
-	while (walk.nbytes >= AES_BLOCK_SIZE) {
-		int nblocks = walk.nbytes / AES_BLOCK_SIZE;
-
-		pmull_gcm_encrypt(nblocks, dg, src, ctx, dst, iv,
-				  ctx->rounds, counter);
-		counter += nblocks;
-
-		if (walk.nbytes == walk.total) {
-			src += nblocks * AES_BLOCK_SIZE;
-			dst += nblocks * AES_BLOCK_SIZE;
-			break;
-		}
-
-		kernel_neon_end();
-
-		err = skcipher_walk_done(&walk,
-					 walk.nbytes % AES_BLOCK_SIZE);
-		if (err)
-			return err;
-
-		src = walk.src.virt.addr;
-		dst = walk.dst.virt.addr;
-
-		kernel_neon_begin();
-	}
-
-
-	lengths.a = cpu_to_be64(assoclen * 8);
-	lengths.b = cpu_to_be64(req->cryptlen * 8);
-
-	tag = (u8 *)&lengths;
-	tail = walk.nbytes % AES_BLOCK_SIZE;
-
-	/*
-	 * Bounce via a buffer unless we are encrypting in place and src/dst
-	 * are not pointing to the start of the walk buffer. In that case, we
-	 * can do a NEON load/xor/store sequence in place as long as we move
-	 * the plain/ciphertext and keystream to the start of the register. If
-	 * not, do a memcpy() to the end of the buffer so we can reuse the same
-	 * logic.
-	 */
-	if (unlikely(tail && (tail == walk.nbytes || src != dst)))
-		src = memcpy(buf + sizeof(buf) - tail, src, tail);
-
-	pmull_gcm_enc_final(tail, dg, tag, ctx, (u8 *)src, iv,
-			    ctx->rounds, counter);
-	kernel_neon_end();
-
-	if (unlikely(tail && src != dst))
-		memcpy(dst, src, tail);
-
-	if (walk.nbytes) {
-		err = skcipher_walk_done(&walk, 0);
-		if (err)
-			return err;
-	}
-
-	/* copy authtag to end of dst */
-	scatterwalk_map_and_copy(tag, req->dst, req->assoclen + req->cryptlen,
-				 crypto_aead_authsize(aead), 1);
-
-	return 0;
-}
-
-static int gcm_decrypt(struct aead_request *req, const u8 *iv, u32 assoclen)
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	struct gcm_key *ctx = crypto_aead_ctx(aead);
-	int authsize = crypto_aead_authsize(aead);
-	struct skcipher_walk walk;
-	u8 otag[AES_BLOCK_SIZE];
-	u8 buf[AES_BLOCK_SIZE];
-	u32 counter = 2;
-	u64 dg[2] = {};
-	be128 lengths;
-	const u8 *src;
-	u8 *tag, *dst;
-	int tail, err, ret;
-
-	scatterwalk_map_and_copy(otag, req->src,
-				 req->assoclen + req->cryptlen - authsize,
-				 authsize, 0);
-
-	err = skcipher_walk_aead_decrypt(&walk, req, false);
-
-	kernel_neon_begin();
-
-	if (assoclen)
-		gcm_calculate_auth_mac(req, dg, assoclen);
-
-	src = walk.src.virt.addr;
-	dst = walk.dst.virt.addr;
-
-	while (walk.nbytes >= AES_BLOCK_SIZE) {
-		int nblocks = walk.nbytes / AES_BLOCK_SIZE;
-
-		pmull_gcm_decrypt(nblocks, dg, src, ctx, dst, iv,
-				  ctx->rounds, counter);
-		counter += nblocks;
-
-		if (walk.nbytes == walk.total) {
-			src += nblocks * AES_BLOCK_SIZE;
-			dst += nblocks * AES_BLOCK_SIZE;
-			break;
-		}
-
-		kernel_neon_end();
-
-		err = skcipher_walk_done(&walk,
-					 walk.nbytes % AES_BLOCK_SIZE);
-		if (err)
-			return err;
-
-		src = walk.src.virt.addr;
-		dst = walk.dst.virt.addr;
-
-		kernel_neon_begin();
-	}
-
-	lengths.a = cpu_to_be64(assoclen * 8);
-	lengths.b = cpu_to_be64((req->cryptlen - authsize) * 8);
-
-	tag = (u8 *)&lengths;
-	tail = walk.nbytes % AES_BLOCK_SIZE;
-
-	if (unlikely(tail && (tail == walk.nbytes || src != dst)))
-		src = memcpy(buf + sizeof(buf) - tail, src, tail);
-
-	ret = pmull_gcm_dec_final(tail, dg, tag, ctx, (u8 *)src, iv,
-				  ctx->rounds, counter, otag, authsize);
-	kernel_neon_end();
-
-	if (unlikely(tail && src != dst))
-		memcpy(dst, src, tail);
-
-	if (walk.nbytes) {
-		err = skcipher_walk_done(&walk, 0);
-		if (err)
-			return err;
-	}
-
-	return ret ? -EBADMSG : 0;
-}
-
-static int gcm_aes_encrypt(struct aead_request *req)
-{
-	return gcm_encrypt(req, req->iv, req->assoclen);
-}
-
-static int gcm_aes_decrypt(struct aead_request *req)
-{
-	return gcm_decrypt(req, req->iv, req->assoclen);
-}
-
-static int rfc4106_setkey(struct crypto_aead *tfm, const u8 *inkey,
-			  unsigned int keylen)
-{
-	struct gcm_key *ctx = crypto_aead_ctx(tfm);
-	int err;
-
-	keylen -= RFC4106_NONCE_SIZE;
-	err = gcm_aes_setkey(tfm, inkey, keylen);
-	if (err)
-		return err;
-
-	memcpy(ctx->nonce, inkey + keylen, RFC4106_NONCE_SIZE);
-	return 0;
-}
-
-static int rfc4106_setauthsize(struct crypto_aead *tfm, unsigned int authsize)
-{
-	return crypto_rfc4106_check_authsize(authsize);
-}
-
-static int rfc4106_encrypt(struct aead_request *req)
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	struct gcm_key *ctx = crypto_aead_ctx(aead);
-	u8 iv[GCM_AES_IV_SIZE];
-
-	memcpy(iv, ctx->nonce, RFC4106_NONCE_SIZE);
-	memcpy(iv + RFC4106_NONCE_SIZE, req->iv, GCM_RFC4106_IV_SIZE);
-
-	return crypto_ipsec_check_assoclen(req->assoclen) ?:
-	       gcm_encrypt(req, iv, req->assoclen - GCM_RFC4106_IV_SIZE);
-}
-
-static int rfc4106_decrypt(struct aead_request *req)
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	struct gcm_key *ctx = crypto_aead_ctx(aead);
-	u8 iv[GCM_AES_IV_SIZE];
-
-	memcpy(iv, ctx->nonce, RFC4106_NONCE_SIZE);
-	memcpy(iv + RFC4106_NONCE_SIZE, req->iv, GCM_RFC4106_IV_SIZE);
-
-	return crypto_ipsec_check_assoclen(req->assoclen) ?:
-	       gcm_decrypt(req, iv, req->assoclen - GCM_RFC4106_IV_SIZE);
-}
-
-static struct aead_alg gcm_aes_algs[] = {{
-	.ivsize			= GCM_AES_IV_SIZE,
-	.chunksize		= AES_BLOCK_SIZE,
-	.maxauthsize		= AES_BLOCK_SIZE,
-	.setkey			= gcm_aes_setkey,
-	.setauthsize		= gcm_aes_setauthsize,
-	.encrypt		= gcm_aes_encrypt,
-	.decrypt		= gcm_aes_decrypt,
-
-	.base.cra_name		= "gcm(aes)",
-	.base.cra_driver_name	= "gcm-aes-ce",
-	.base.cra_priority	= 400,
-	.base.cra_blocksize	= 1,
-	.base.cra_ctxsize	= sizeof(struct gcm_key),
-	.base.cra_module	= THIS_MODULE,
-}, {
-	.ivsize			= GCM_RFC4106_IV_SIZE,
-	.chunksize		= AES_BLOCK_SIZE,
-	.maxauthsize		= AES_BLOCK_SIZE,
-	.setkey			= rfc4106_setkey,
-	.setauthsize		= rfc4106_setauthsize,
-	.encrypt		= rfc4106_encrypt,
-	.decrypt		= rfc4106_decrypt,
-
-	.base.cra_name		= "rfc4106(gcm(aes))",
-	.base.cra_driver_name	= "rfc4106-gcm-aes-ce",
-	.base.cra_priority	= 400,
-	.base.cra_blocksize	= 1,
-	.base.cra_ctxsize	= sizeof(struct gcm_key) + RFC4106_NONCE_SIZE,
-	.base.cra_module	= THIS_MODULE,
-}};
-
-static int __init ghash_ce_mod_init(void)
-{
-	if (!(elf_hwcap & HWCAP_NEON) || !(elf_hwcap2 & HWCAP2_PMULL))
-		return -ENODEV;
-
-	return crypto_register_aeads(gcm_aes_algs, ARRAY_SIZE(gcm_aes_algs));
-}
-
-static void __exit ghash_ce_mod_exit(void)
-{
-	crypto_unregister_aeads(gcm_aes_algs, ARRAY_SIZE(gcm_aes_algs));
-}
-
-module_init(ghash_ce_mod_init);
-module_exit(ghash_ce_mod_exit);
diff --git a/crypto/Kconfig b/crypto/Kconfig
index 6539aa61b4d1b..6ccbfc3da7e87 100644
--- a/crypto/Kconfig
+++ b/crypto/Kconfig
@@ -1324,9 +1324,6 @@ config CRYPTO_USER_API_ENABLE_OBSOLETE
 endmenu
 
 if !KMSAN # avoid false positives from assembly
-if ARM
-source "arch/arm/crypto/Kconfig"
-endif
 if ARM64
 source "arch/arm64/crypto/Kconfig"
 endif
diff --git a/crypto/aes.c b/crypto/aes.c
index f122d2b3a9f94..0cd84b96896a9 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -1217,14 +1217,14 @@ static struct aead_alg aead_algs[] = {
 	 * code is migrated into the library.
 	 */
 #if IS_ENABLED(CONFIG_CRYPTO_GCM) && \
-	!(IS_ENABLED(CONFIG_ARM) || \
-	  IS_ENABLED(CONFIG_PPC) || \
+	!(IS_ENABLED(CONFIG_PPC) || \
 	  IS_ENABLED(CONFIG_S390))
 	{
 		.base.cra_name = "gcm(aes)",
 		.base.cra_driver_name = "gcm-aes-lib",
 		/* 10 above gcm_base(ctr-aes-lib,ghash-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
+				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
@@ -1243,7 +1243,8 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_name = "rfc4106(gcm(aes))",
 		.base.cra_driver_name = "rfc4106-gcm-aes-lib",
 		/* 10 above rfc4106(gcm-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
+				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 520 : 130,
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index 4b1f169b20253..1836fe3850257 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -63,6 +63,9 @@ ifeq ($(CONFIG_ARM),y)
 libaes-y += arm/aes-cipher-core.o
 libaes-$(CONFIG_KERNEL_MODE_NEON) += arm/aes-ce-core.o \
 				     arm/aes-neonbs-core.o
+ifneq ($(CONFIG_CRYPTO_LIB_AES_GCM),)
+libaes-$(CONFIG_KERNEL_MODE_NEON) += arm/aes-ce-gcm.o
+endif
 endif
 libaes-$(CONFIG_ARM64) += arm64/aes-cipher-core.o \
 			  arm64/aes-ce-core.o \
diff --git a/arch/arm/crypto/ghash-ce-core.S b/lib/crypto/arm/aes-ce-gcm.S
similarity index 67%
rename from arch/arm/crypto/ghash-ce-core.S
rename to lib/crypto/arm/aes-ce-gcm.S
index a449525d61f85..9dbca3a9479c8 100644
--- a/arch/arm/crypto/ghash-ce-core.S
+++ b/lib/crypto/arm/aes-ce-gcm.S
@@ -4,6 +4,7 @@
  *
  * Copyright (C) 2015 - 2017 Linaro Ltd.
  * Copyright (C) 2023 Google LLC. <ardb@google.com>
+ * Copyright 2026 Google LLC
  */
 
 #include <linux/linkage.h>
@@ -38,7 +39,6 @@
 	HH		.req	q10
 	HH3		.req	q11
 	HH4		.req	q12
-	HH34		.req	q13
 
 	HH_L		.req	d20
 	HH_H		.req	d21
@@ -55,7 +55,6 @@
 	T2		.req	q7
 	T3		.req	q8
 
-	XL2_L		.req	d10
 	XL2_H		.req	d11
 	XM2_L		.req	d12
 	XM2_H		.req	d13
@@ -75,18 +74,13 @@
 	vmull.p64	XL, T1_H, MASK
 	.endm
 
-	.macro		ghash_update, enc, aggregate=1, head=1
-	vld1.64		{XL}, [r1]
-
-	.if		\head
-	/* do the head block first, if supplied */
-	ldr		ip, [sp]
-	teq		ip, #0
-	beq		0f
-	vld1.64		{T1}, [ip]
-	teq		r0, #0
-	b		3f
-	.endif
+	/*
+	 * Use vld1.8 and vst1.8 for struct polyval_elem so its __le64 limbs
+	 * are loaded and stored in little-endian byte order regardless of CPU
+	 * endianness.
+	 */
+	.macro		ghash_update, enc, aggregate=1
+	vld1.8		{XL}, [r1]
 
 0:	.if		\aggregate
 	tst		r0, #3			// skip until #blocks is a
@@ -98,9 +92,9 @@
 	.ifnb		\enc
 	\enc\()_4x	XL2, XM2, T2, T3
 
-	add		ip, r3, #16
-	vld1.64		{HH}, [ip, :128]!
-	vld1.64		{HH3-HH4}, [ip, :128]
+	add		ip, r3, #272		// &key->ghash.h_powers[1]
+	vld1.8		{HH}, [ip]!
+	vld1.8		{HH3-HH4}, [ip]
 
 	veor		SHASH2_p64, SHASH_L, SHASH_H
 	veor		SHASH2_H, HH_L, HH_H
@@ -204,35 +198,10 @@
 	bne		0b
 	.endm
 
-	/*
-	 * void pmull_ghash_update_p64(int blocks, u64 dg[], const char *src,
-	 *			       u64 const h[4][2], const char *head)
-	 */
-ENTRY(pmull_ghash_update_p64)
-	vld1.64		{SHASH}, [r3]!
-	vld1.64		{HH}, [r3]!
-	vld1.64		{HH3-HH4}, [r3]
-
-	veor		SHASH2_p64, SHASH_L, SHASH_H
-	veor		SHASH2_H, HH_L, HH_H
-	veor		HH34_L, HH3_L, HH3_H
-	veor		HH34_H, HH4_L, HH4_H
-
-	vmov.i8		MASK, #0xe1
-	vshl.u64	MASK, MASK, #57
-
-	ghash_update
-	vst1.64		{XL}, [r1]
-
-	bx		lr
-ENDPROC(pmull_ghash_update_p64)
-
 	e0		.req	q9
 	e1		.req	q10
 	e2		.req	q11
 	e3		.req	q12
-	e0l		.req	d18
-	e0h		.req	d19
 	e2l		.req	d22
 	e2h		.req	d23
 	e3l		.req	d24
@@ -252,31 +221,31 @@ ENDPROC(pmull_ghash_update_p64)
 	.endm
 
 	.macro		aes_encrypt, rkp, rounds, regs:vararg
-	vld1.8		{ek0-ek1}, [\rkp, :128]!
+	vld1.32		{ek0-ek1}, [\rkp]!
 	cmp		\rounds, #12
 	blt		.L\@			// AES-128
 
 	round		ek0, \regs
-	vld1.8		{ek0}, [\rkp, :128]!
+	vld1.32		{ek0}, [\rkp]!
 	round		ek1, \regs
-	vld1.8		{ek1}, [\rkp, :128]!
+	vld1.32		{ek1}, [\rkp]!
 
 	beq		.L\@			// AES-192
 
 	round		ek0, \regs
-	vld1.8		{ek0}, [\rkp, :128]!
+	vld1.32		{ek0}, [\rkp]!
 	round		ek1, \regs
-	vld1.8		{ek1}, [\rkp, :128]!
+	vld1.32		{ek1}, [\rkp]!
 
 .L\@:	.rept		4
 	round		ek0, \regs
-	vld1.8		{ek0}, [\rkp, :128]!
+	vld1.32		{ek0}, [\rkp]!
 	round		ek1, \regs
-	vld1.8		{ek1}, [\rkp, :128]!
+	vld1.32		{ek1}, [\rkp]!
 	.endr
 
 	round		ek0, \regs
-	vld1.8		{ek0}, [\rkp, :128]
+	vld1.32		{ek0}, [\rkp]
 
 	.irp		r, \regs
 	aese.8		\r, ek1
@@ -296,7 +265,7 @@ pmull_aes_encrypt:
 	vmov.32		ctr1[1], r8
 	vmov		e0, ctr
 
-	add		ip, r3, #64
+	add		ip, r3, #16		// key->aes.k.rndkeys
 	aes_encrypt	ip, r6, e0
 	bx		lr
 ENDPROC(pmull_aes_encrypt)
@@ -323,7 +292,7 @@ pmull_aes_encrypt_4x:
 	vmov.32		ctr1[1], ip
 	vmov		e3, ctr
 
-	add		ip, r3, #64
+	add		ip, r3, #16		// key->aes.k.rndkeys
 	aes_encrypt	ip, r6, e0, e1, e2, e3
 	bx		lr
 ENDPROC(pmull_aes_encrypt_4x)
@@ -340,7 +309,7 @@ pmull_aes_encrypt_final:
 	vmov.32		ctr1[1], r7
 	vmov		e1, ctr
 
-	add		ip, r3, #64
+	add		ip, r3, #16		// key->aes.k.rndkeys
 	aes_encrypt	ip, r6, e0, e1
 	bx		lr
 ENDPROC(pmull_aes_encrypt_final)
@@ -382,55 +351,59 @@ ENDPROC(pmull_aes_encrypt_final)
 	.endm
 
 	/*
-	 * void pmull_gcm_encrypt(int blocks, u64 dg[], const char *src,
-	 *			  struct gcm_key const *k, char *dst,
-	 *			  char *iv, int rounds, u32 counter)
+	 * void pmull_gcm_encrypt(size_t blocks, struct polyval_elem *dg,
+	 *			  const u8 *src, const struct aes_gcm_key *key,
+	 *			  u8 *dst, const u8 iv[12], u32 counter);
+	 *
+	 * Requires blocks > 0.
 	 */
 ENTRY(pmull_gcm_encrypt)
 	push		{r4-r8, lr}
 	ldrd		r4, r5, [sp, #24]
-	ldrd		r6, r7, [sp, #32]
+	ldr		r7, [sp, #32]
+	ldr		r6, [r3, #4]		// key->aes.nrounds
 
-	vld1.64		{SHASH}, [r3]
+	add		ip, r3, #256		// &key->ghash.h_powers[0]
+	vld1.8		{SHASH}, [ip]
 
-	ghash_update	enc, head=0
-	vst1.64		{XL}, [r1]
+	ghash_update	enc
+	vst1.8		{XL}, [r1]
 
 	pop		{r4-r8, pc}
 ENDPROC(pmull_gcm_encrypt)
 
 	/*
-	 * void pmull_gcm_decrypt(int blocks, u64 dg[], const char *src,
-	 *			  struct gcm_key const *k, char *dst,
-	 *			  char *iv, int rounds, u32 counter)
+	 * void pmull_gcm_decrypt(size_t blocks, struct polyval_elem *dg,
+	 *			  const u8 *src, const struct aes_gcm_key *key,
+	 *			  u8 *dst, const u8 iv[12], u32 counter);
+	 *
+	 * Requires blocks > 0.
 	 */
 ENTRY(pmull_gcm_decrypt)
 	push		{r4-r8, lr}
 	ldrd		r4, r5, [sp, #24]
-	ldrd		r6, r7, [sp, #32]
+	ldr		r7, [sp, #32]
+	ldr		r6, [r3, #4]		// key->aes.nrounds
 
-	vld1.64		{SHASH}, [r3]
+	add		ip, r3, #256		// &key->ghash.h_powers[0]
+	vld1.8		{SHASH}, [ip]
 
-	ghash_update	dec, head=0
-	vst1.64		{XL}, [r1]
+	ghash_update	dec
+	vst1.8		{XL}, [r1]
 
 	pop		{r4-r8, pc}
 ENDPROC(pmull_gcm_decrypt)
 
-	/*
-	 * void pmull_gcm_enc_final(int bytes, u64 dg[], char *tag,
-	 *			    struct gcm_key const *k, char *head,
-	 *			    char *iv, int rounds, u32 counter)
-	 */
-ENTRY(pmull_gcm_enc_final)
+	.macro		pmull_gcm_final, enc
 	push		{r4-r8, lr}
 	ldrd		r4, r5, [sp, #24]
-	ldrd		r6, r7, [sp, #32]
+	ldr		r7, [sp, #32]
+	ldr		r6, [r3, #4]		// key->aes.nrounds
 
 	bl		pmull_aes_encrypt_final
 
 	cmp		r0, #0
-	beq		.Lenc_final
+	beq		.Lfinal_\@
 
 	mov_l		ip, .Lpermute
 	sub		r4, r4, #16
@@ -445,100 +418,69 @@ ENTRY(pmull_gcm_enc_final)
 	vtbl.8		e3l, {e0}, e3l
 	vtbl.8		e3h, {e0}, e3h
 
-	vld1.8		{e0}, [r4]		// encrypt tail block
+	vld1.8		{e0}, [r4]		// en/decrypt tail block
+	.if		\enc
 	veor		e0, e0, e3
 	vst1.8		{e0}, [r4]
+	.endif
 
 	vtbl.8		T1_L, {e0}, e2l
 	vtbl.8		T1_H, {e0}, e2h
 
-	vld1.64		{XL}, [r1]
-.Lenc_final:
-	vld1.64		{SHASH}, [r3, :128]
+	.if		!\enc
+	veor		e0, e0, e3
+	vst1.8		{e0}, [r4]
+	.endif
+
+	vld1.8		{XL}, [r1]
+.Lfinal_\@:
+	add		ip, r3, #256		// &key->ghash.h_powers[0]
+	vld1.8		{SHASH}, [ip]
 	vmov.i8		MASK, #0xe1
 	veor		SHASH2_p64, SHASH_L, SHASH_H
 	vshl.u64	MASK, MASK, #57
 	mov		r0, #1
-	bne		3f			// process head block first
-	ghash_update	aggregate=0, head=0
+	/*
+	 * CPSR flags are unchanged from 'cmp r0, #0' above.  If r0 was nonzero,
+	 * jump into ghash_update at 3: to hash the padded tail block in T1
+	 * first; since Z is clear and r0 == 1, ghash_update's 'bne 0b' then
+	 * loops back to hash the 16-byte length block at [r2].
+	 */
+	bne		3f
+	ghash_update	aggregate=0
 
 	vrev64.8	XL, XL
 	vext.8		XL, XL, XL, #8
 	veor		XL, XL, e1
 
-	sub		r2, r2, #16		// rewind src pointer
+	sub		r2, r2, #16		// rewind tag pointer past length block
 	vst1.8		{XL}, [r2]		// store tag
 
 	pop		{r4-r8, pc}
+	.endm
+
+	/*
+	 * void pmull_gcm_enc_final(size_t bytes, struct polyval_elem *dg,
+	 *			    u8 tag[16], const struct aes_gcm_key *key,
+	 *			    u8 *head, const u8 iv[12], u32 counter);
+	 *
+	 * tag holds the 16-byte big-endian length block on entry and is
+	 * overwritten with the computed 16-byte tag on exit.
+	 */
+ENTRY(pmull_gcm_enc_final)
+	pmull_gcm_final	enc=1
 ENDPROC(pmull_gcm_enc_final)
 
 	/*
-	 * int pmull_gcm_dec_final(int bytes, u64 dg[], char *tag,
-	 *			   struct gcm_key const *k, char *head,
-	 *			   char *iv, int rounds, u32 counter,
-	 *			   const char *otag, int authsize)
+	 * void pmull_gcm_dec_final(size_t bytes, struct polyval_elem *dg,
+	 *			    u8 tag[16], const struct aes_gcm_key *key,
+	 *			    u8 *head, const u8 iv[12], u32 counter);
+	 *
+	 * tag holds the 16-byte big-endian length block on entry and is
+	 * overwritten with the computed 16-byte tag on exit.
 	 */
 ENTRY(pmull_gcm_dec_final)
-	push		{r4-r8, lr}
-	ldrd		r4, r5, [sp, #24]
-	ldrd		r6, r7, [sp, #32]
-
-	bl		pmull_aes_encrypt_final
-
-	cmp		r0, #0
-	beq		.Ldec_final
-
-	mov_l		ip, .Lpermute
-	sub		r4, r4, #16
-	add		r8, ip, r0
-	add		ip, ip, #32
-	add		r4, r4, r0
-	sub		ip, ip, r0
-
-	vld1.8		{e3}, [r8]		// permute vector for key stream
-	vld1.8		{e2}, [ip]		// permute vector for ghash input
-
-	vtbl.8		e3l, {e0}, e3l
-	vtbl.8		e3h, {e0}, e3h
-
-	vld1.8		{e0}, [r4]
-
-	vtbl.8		T1_L, {e0}, e2l
-	vtbl.8		T1_H, {e0}, e2h
-
-	veor		e0, e0, e3
-	vst1.8		{e0}, [r4]
-
-	vld1.64		{XL}, [r1]
-.Ldec_final:
-	vld1.64		{SHASH}, [r3]
-	vmov.i8		MASK, #0xe1
-	veor		SHASH2_p64, SHASH_L, SHASH_H
-	vshl.u64	MASK, MASK, #57
-	mov		r0, #1
-	bne		3f			// process head block first
-	ghash_update	aggregate=0, head=0
-
-	vrev64.8	XL, XL
-	vext.8		XL, XL, XL, #8
-	veor		XL, XL, e1
-
-	mov_l		ip, .Lpermute
-	ldrd		r2, r3, [sp, #40]	// otag and authsize
-	vld1.8		{T1}, [r2]
-	add		ip, ip, r3
-	vceq.i8		T1, T1, XL		// compare tags
-	vmvn		T1, T1			// 0 for eq, -1 for ne
-
-	vld1.8		{e0}, [ip]
-	vtbl.8		XL_L, {T1}, e0l		// keep authsize bytes only
-	vtbl.8		XL_H, {T1}, e0h
-
-	vpmin.s8	XL_L, XL_L, XL_H	// take the minimum s8 across the vector
-	vpmin.s8	XL_L, XL_L, XL_L
-	vmov.32		r0, XL_L[0]		// fail if != 0x0
-
-	pop		{r4-r8, pc}
+	pmull_gcm_final	enc=0
 ENDPROC(pmull_gcm_dec_final)
 
 	.section	".rodata", "a", %progbits
diff --git a/lib/crypto/arm/aes.h b/lib/crypto/arm/aes.h
index 2b705d5f25865..bf43849c58827 100644
--- a/lib/crypto/arm/aes.h
+++ b/lib/crypto/arm/aes.h
@@ -15,6 +15,7 @@ asmlinkage void __aes_arm_decrypt(const u32 inv_rk[], int rounds,
 
 #ifdef CONFIG_KERNEL_MODE_NEON
 #include <asm/hwcap.h>
+#include <asm/neon.h>
 #include <asm/simd.h>
 #include <linux/percpu.h>
 #include <linux/sizes.h>
@@ -22,6 +23,7 @@ asmlinkage void __aes_arm_decrypt(const u32 inv_rk[], int rounds,
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_neon);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_aes);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_aes_pmull);
 
 static inline bool aes_ce_usable(void)
 {
@@ -33,6 +35,11 @@ static inline bool aes_neon_usable(void)
 	return static_branch_likely(&have_neon) && likely(may_use_simd());
 }
 
+static inline bool aes_ce_pmull_usable(void)
+{
+	return static_branch_likely(&have_aes_pmull) && likely(may_use_simd());
+}
+
 struct aes_block {
 	u8 b[AES_BLOCK_SIZE];
 };
@@ -682,12 +689,253 @@ static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_XTS */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_GCM)
+/* The AES-GCM assembly code assumes the following layout. */
+static_assert(IS_ENABLED(CONFIG_CRYPTO_LIB_GF128HASH_ARCH));
+static_assert(offsetof(struct aes_gcm_key, aes.nrounds) == 4);
+static_assert(sizeof_field(struct aes_enckey, nrounds) == 4);
+static_assert(offsetof(struct aes_gcm_key, aes.k.rndkeys) == 16);
+static_assert(offsetof(struct aes_gcm_key, ghash.h_powers) == 256);
+static_assert(offsetof(struct aes_gcm_key, ghash.h_powers[1]) == 272);
+static_assert(sizeof_field(struct ghash_key, h_powers) ==
+	      4 * sizeof(struct polyval_elem));
+
+asmlinkage void pmull_ghash_blocks_p64(size_t blocks, struct polyval_elem *dg,
+				       const u8 *src,
+				       const struct polyval_elem h[4]);
+asmlinkage void pmull_gcm_encrypt(size_t blocks, struct polyval_elem *dg,
+				  const u8 *src, const struct aes_gcm_key *key,
+				  u8 *dst, const u8 iv[12], u32 counter);
+asmlinkage void pmull_gcm_decrypt(size_t blocks, struct polyval_elem *dg,
+				  const u8 *src, const struct aes_gcm_key *key,
+				  u8 *dst, const u8 iv[12], u32 counter);
+asmlinkage void pmull_gcm_enc_final(size_t bytes, struct polyval_elem *dg,
+				    u8 tag[16], const struct aes_gcm_key *key,
+				    u8 *head, const u8 iv[12], u32 counter);
+asmlinkage void pmull_gcm_dec_final(size_t bytes, struct polyval_elem *dg,
+				    u8 tag[16], const struct aes_gcm_key *key,
+				    u8 *head, const u8 iv[12], u32 counter);
+
+static bool aes_gcm_crypt_update_arm(u8 *dst, const u8 *src, size_t len,
+				     struct polyval_elem *ghash_acc,
+				     const __be32 ctr32[4],
+				     const struct aes_gcm_key *key, bool enc)
+{
+	u32 counter;
+
+	if (!aes_ce_pmull_usable())
+		return false;
+
+	counter = be32_to_cpu(ctr32[3]);
+	do {
+		size_t bytes = min(len, SZ_4K);
+		size_t blocks = bytes / AES_BLOCK_SIZE;
+
+		scoped_ksimd() {
+			if (enc)
+				pmull_gcm_encrypt(blocks, ghash_acc, src, key,
+						  dst, (const u8 *)ctr32,
+						  counter);
+			else
+				pmull_gcm_decrypt(blocks, ghash_acc, src, key,
+						  dst, (const u8 *)ctr32,
+						  counter);
+		}
+		counter += blocks;
+		dst += bytes;
+		src += bytes;
+		len -= bytes;
+	} while (len);
+
+	return true;
+}
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_gcm_encrypt_update_arch aes_gcm_encrypt_update_arch
+static bool aes_gcm_encrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					struct polyval_elem *ghash_acc,
+					const __be32 ctr32[4],
+					const struct aes_gcm_key *key)
+{
+	return aes_gcm_crypt_update_arm(dst, src, len, ghash_acc, ctr32, key,
+					true);
+}
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_gcm_decrypt_update_arch aes_gcm_decrypt_update_arch
+static bool aes_gcm_decrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					struct polyval_elem *ghash_acc,
+					const __be32 ctr32[4],
+					const struct aes_gcm_key *key)
+{
+	return aes_gcm_crypt_update_arm(dst, src, len, ghash_acc, ctr32, key,
+					false);
+}
+
+static void aes_gcm_process_ad_arm(const struct aes_gcm_key *key,
+				   struct polyval_elem *ghash_acc, const u8 *ad,
+				   size_t ad_len, bool have_data)
+{
+	size_t nblocks = ad_len / GHASH_BLOCK_SIZE;
+	size_t ad_rem = ad_len % GHASH_BLOCK_SIZE;
+	size_t tail_bytes = 0;
+
+	while (nblocks) {
+		size_t n = min(nblocks, SZ_4K / GHASH_BLOCK_SIZE);
+
+		pmull_ghash_blocks_p64(n, ghash_acc, ad, key->ghash.h_powers);
+		ad += n * GHASH_BLOCK_SIZE;
+		nblocks -= n;
+		if (unlikely(nblocks)) {
+			kernel_neon_end();
+			kernel_neon_begin();
+		} else {
+			tail_bytes = n * GHASH_BLOCK_SIZE;
+		}
+	}
+	if (ad_rem) {
+		u8 buf[GHASH_BLOCK_SIZE] = {};
+
+		memcpy(buf, ad, ad_rem);
+		pmull_ghash_blocks_p64(1, ghash_acc, buf, key->ghash.h_powers);
+		tail_bytes += GHASH_BLOCK_SIZE;
+	}
+	if (unlikely(have_data && tail_bytes >= SZ_4K / 2)) {
+		kernel_neon_end();
+		kernel_neon_begin();
+	}
+}
+
+static __always_inline bool
+aes_gcm_crypt_arm(u8 *dst, const u8 *src, size_t data_len, u8 *authtag,
+		  const u8 *ad, size_t ad_len, const u8 nonce[12],
+		  const struct aes_gcm_key *key, bool enc, int *err)
+{
+	/*
+	 * Holds the (ad_len, data_len) bit-lengths on input to
+	 * pmull_gcm_{enc,dec}_final(), which overwrites it with the computed
+	 * 16-byte authentication tag.
+	 */
+	union {
+		__be64 lengths[2];
+		u8 tag[AES_BLOCK_SIZE];
+	} tail = {
+		.lengths = {
+			cpu_to_be64((u64)ad_len * 8),
+			cpu_to_be64((u64)data_len * 8),
+		},
+	};
+	struct polyval_elem ghash_acc = {};
+	u8 buf[AES_BLOCK_SIZE];
+	size_t tail_len = data_len % AES_BLOCK_SIZE;
+	size_t blocks_len = data_len - tail_len;
+	u32 counter = 2;
+	u8 *head = NULL;
+
+	if (!aes_ce_pmull_usable())
+		return false;
+
+	if (tail_len) {
+		/*
+		 * pmull_gcm_{enc,dec}_final() reads and writes a 16-byte block
+		 * ending at head + tail_len, so place the tail at the end of
+		 * buf.
+		 */
+		memset(buf, 0, sizeof(buf) - tail_len);
+		head = memcpy(buf + AES_BLOCK_SIZE - tail_len, src + blocks_len,
+			      tail_len);
+	}
+
+	/*
+	 * Use kernel_neon_begin()/kernel_neon_end() directly rather than
+	 * scoped_ksimd() so that associated data, payload blocks, and
+	 * finalization share a single kernel SIMD section for short messages
+	 * while still yielding every 4 KiB on non-preemptible 32-bit ARM NEON.
+	 */
+	kernel_neon_begin();
+	if (ad_len)
+		aes_gcm_process_ad_arm(key, &ghash_acc, ad, ad_len,
+				       blocks_len != 0);
+
+	while (blocks_len) {
+		size_t bytes = min(blocks_len, SZ_4K);
+		size_t blocks = bytes / AES_BLOCK_SIZE;
+
+		if (enc)
+			pmull_gcm_encrypt(blocks, &ghash_acc, src, key, dst,
+					  nonce, counter);
+		else
+			pmull_gcm_decrypt(blocks, &ghash_acc, src, key, dst,
+					  nonce, counter);
+		counter += blocks;
+		dst += bytes;
+		src += bytes;
+		blocks_len -= bytes;
+		if (unlikely(blocks_len)) {
+			kernel_neon_end();
+			kernel_neon_begin();
+		}
+	}
+
+	if (enc)
+		pmull_gcm_enc_final(tail_len, &ghash_acc, tail.tag, key, head,
+				    nonce, counter);
+	else
+		pmull_gcm_dec_final(tail_len, &ghash_acc, tail.tag, key, head,
+				    nonce, counter);
+	kernel_neon_end();
+
+	if (enc) {
+		if (tail_len) {
+			memcpy(dst, head, tail_len);
+			memzero_explicit(buf, sizeof(buf));
+		}
+		memcpy(authtag, tail.tag, key->authtag_len);
+	} else {
+		*err = crypto_memneq(tail.tag, authtag, key->authtag_len) ?
+			       -EBADMSG :
+			       0;
+		if (tail_len) {
+			if (likely(*err == 0))
+				memcpy(dst, head, tail_len);
+			memzero_explicit(buf, sizeof(buf));
+		}
+	}
+
+	memzero_explicit(&tail, sizeof(tail));
+	memzero_explicit(&ghash_acc, sizeof(ghash_acc));
+	return true;
+}
+
+#define aes_gcm_encrypt_arch aes_gcm_encrypt_arch
+static bool aes_gcm_encrypt_arch(u8 *dst, const u8 *src, size_t data_len,
+				 u8 *authtag, const u8 *ad, size_t ad_len,
+				 const u8 nonce[12],
+				 const struct aes_gcm_key *key)
+{
+	return aes_gcm_crypt_arm(dst, src, data_len, authtag, ad, ad_len, nonce,
+				 key, true, NULL);
+}
+
+#define aes_gcm_decrypt_arch aes_gcm_decrypt_arch
+static bool aes_gcm_decrypt_arch(u8 *dst, const u8 *src, size_t data_len,
+				 const u8 *authtag, const u8 *ad, size_t ad_len,
+				 const u8 nonce[12],
+				 const struct aes_gcm_key *key, int *err)
+{
+	return aes_gcm_crypt_arm(dst, src, data_len, (u8 *)authtag, ad, ad_len,
+				 nonce, key, false, err);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_GCM */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
 	if (elf_hwcap & HWCAP_NEON) {
 		if (elf_hwcap2 & HWCAP2_AES) {
 			static_branch_enable(&have_aes);
+			if (elf_hwcap2 & HWCAP2_PMULL)
+				static_branch_enable(&have_aes_pmull);
 			static_branch_enable(&have_neon);
 		} else if (aesbs_init()) {
 			static_branch_enable(&have_neon);
diff --git a/lib/crypto/arm/gf128hash.h b/lib/crypto/arm/gf128hash.h
index 786a72e5894f9..9cd458a3965f4 100644
--- a/lib/crypto/arm/gf128hash.h
+++ b/lib/crypto/arm/gf128hash.h
@@ -19,6 +19,7 @@ asmlinkage void pmull_ghash_update_p8(size_t blocks, struct polyval_elem *dg,
 asmlinkage void
 pmull_ghash_blocks_p64(size_t blocks, struct polyval_elem *dg, const u8 *src,
 		       const struct polyval_elem h[GHASH_NUM_H_POWERS]);
+EXPORT_SYMBOL_FOR_MODULES(pmull_ghash_blocks_p64, "libaes");
 
 #define ghash_preparekey_arch ghash_preparekey_arch
 static void ghash_preparekey_arch(struct ghash_key *key,
-- 
2.98.0


