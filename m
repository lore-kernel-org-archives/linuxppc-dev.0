Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D624606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kosGPOBB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrST6Rmjz3bpG;
	Tue, 29 Dec 2026 09:22:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496569;
	cv=none; b=m4zGE0/W9WOHd8IVcGryy/oo3mytCrfgicnA4oVoFDu2zatCdB6Dx+US/xT9GBOmviNhSRDif9c+Jz5ugps96+txpm1YYBjtbBU/eOja0oi+dy52MMgEK330v37V9BBr39zE85CQ4a6BOuwVur9mR+TdZVdnLT7Wj6baTPDSqcy7Wv5b18BqHTCg9i6HENYony2uOmBwjqOI+IcDPc/OodwzwKawtiX9qZzsY9rpTOBBE2S3y7+rHPSqcqCFZ8WB4108DmkhltPVUsaWLz+xRQ3eh1r9VBLYdYskFlGenGvmqVSgt7jLdXPVKO+FiMlEr49WyaIy2fqBi4opvA4VLA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496569; c=relaxed/relaxed;
	bh=R9k7QMRBj3BpvmKRQQ4fdn3e52Kv9dn+416R5ySJnwc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ABbnIxjEkxiB07Hi1xqKade42dHd8v8XX8w8uylTZXU5jJmjxUV1t3uQ9srvoAZaJLtSmfNeXX8Y5KV1ZPHHHQuAjrXcCNGhGocZ4tT3/JqbFoWAxuG26hq4fKrZfesmT7se5zzk3iDV2rDG/Xs9GJfvGSJ8/771sEpA8YRqJcegoH/nj1Giz0YrxR54VYbmqZJ0/bqvotPL0BpxSUQvrHAZXIrSRZv+fFXzUWUJ38pkuj5439geWvg112FIw7+K/60HogEqHgsvkvdOat79+QSYmVvCBhncWHGk2fKJEPw3O2QqzOpUlzYyZW/VgVha8uYGvMFiJSwpxlrZ4iPAzg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kosGPOBB; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kosGPOBB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS428Bjz3bnD
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E2B7961282;
	Mon, 28 Dec 2026 22:22:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A2321F000DC;
	Mon, 28 Dec 2026 22:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496545;
	bh=R9k7QMRBj3BpvmKRQQ4fdn3e52Kv9dn+416R5ySJnwc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kosGPOBB1jBJTnyqkQQoheGD9zjvJjDAPjxCLVag1JxnVykm1DPmPL5WfX1yQL5Gm
	 sgaPA+0B3VnATtAC9p0Og2lV9lWuFZLY6sDa7yCyy+ObtqXuo6a6Gr3dw2jc280VVl
	 AfsN3I2yujCm2c/19YMqSkbAarf4A9vi5br8dBAeSdyoDHCbc0p/prVfACWvqBsDum
	 aFJHicZ2zBNpbyyAaumO0ma9Jvcr3ckt+3NWRLw/EahRZP8X1aR7yemKVII77Rm51k
	 Nb6YfK+c3gV4/RWnrJ7boX0iRmHsZJPPNw1IH+PnFtGtQpoKzXh7/xvxYQx9NuhNCB
	 K+8OJjnYAa3NA==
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
Subject: [PATCH 24/40] lib/crypto: arm/aes-xts: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:27 -0800
Message-ID: <20261228222145.1157409-25-ebiggers@kernel.org>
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

Replace the "xts-aes-ce" and "xts-aes-neonbs" crypto_skcipher algorithms
with implementations of the AES-XTS library hooks.  This simplifies the
code and results in both the AES-XTS library and crypto_skcipher being
optimized rather than just crypto_skcipher.  It also fixes the
longstanding issue where these optimizations were disabled by default.

Key changes as part of fitting the code into lib/crypto/:

- Update ce_aes_xts_{en,de}crypt() to advance and store the next tweak on
  exit (rather than advancing on entry for continuations), matching
  lib/crypto/aes.c.

- Remove ciphertext stealing from both assembly files, as
  lib/crypto/aes.c handles ciphertext stealing generically.  In-kernel
  AES-XTS users operate on whole blocks such as 512-byte or 4 KiB disk
  sectors, so this is not a practical regression.

- Process inputs in 4 KiB chunks to limit preemption-disabled latency.
  Previously it relied on skcipher_walk's undocumented behavior of
  handing back at most PAGE_SIZE per step.  As with ECB, CBC, and CTR,
  bit-sliced NEON XTS uses on-demand per-CPU key conversion.

This removes the last code in the aes-arm-ce and aes-arm-bs modules, so
remove them, their kconfig options (CRYPTO_AES_ARM_CE and
CRYPTO_AES_ARM_BS), and their defconfig entries (retaining CRYPTO_XTS=m
in omap2plus_defconfig).  The ARM optimized AES mode code is now
automatically part of the libaes module when an in-kernel user needs the
algorithms.  The corresponding crypto_skcipher support is now provided
by the aes module, controlled by the pre-existing options CRYPTO_AES,
CRYPTO_ECB, CRYPTO_CBC, CRYPTO_CTS, CRYPTO_CTR, and CRYPTO_XTS.

Also have CRYPTO_GHASH_ARM_CE select CRYPTO_SKCIPHER directly while it
still uses skcipher_walk.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm/configs/exynos_defconfig        |   1 -
 arch/arm/configs/milbeaut_m10v_defconfig |   2 -
 arch/arm/configs/multi_v7_defconfig      |   2 -
 arch/arm/configs/omap2plus_defconfig     |   2 +-
 arch/arm/crypto/Kconfig                  |  46 +---
 arch/arm/crypto/Makefile                 |   5 -
 arch/arm/crypto/aes-ce-glue.c            | 302 -----------------------
 arch/arm/crypto/aes-neonbs-glue.c        | 189 --------------
 crypto/aes.c                             |   3 +-
 include/crypto/aes.h                     |  16 +-
 lib/crypto/arm/aes-ce-core.S             | 121 ++-------
 lib/crypto/arm/aes-neonbs-core.S         |  25 +-
 lib/crypto/arm/aes.h                     | 117 +++++++--
 13 files changed, 134 insertions(+), 697 deletions(-)
 delete mode 100644 arch/arm/crypto/aes-ce-glue.c
 delete mode 100644 arch/arm/crypto/aes-neonbs-glue.c

diff --git a/arch/arm/configs/exynos_defconfig b/arch/arm/configs/exynos_defconfig
index 8b072a5c0a5ea..2f13448d47499 100644
--- a/arch/arm/configs/exynos_defconfig
+++ b/arch/arm/configs/exynos_defconfig
@@ -363,7 +363,6 @@ CONFIG_CRYPTO_USER_API_HASH=m
 CONFIG_CRYPTO_USER_API_SKCIPHER=m
 CONFIG_CRYPTO_USER_API_RNG=m
 CONFIG_CRYPTO_USER_API_AEAD=m
-CONFIG_CRYPTO_AES_ARM_BS=m
 CONFIG_CRYPTO_DEV_S5P=y
 CONFIG_DMA_CMA=y
 CONFIG_CMA_SIZE_MBYTES=96
diff --git a/arch/arm/configs/milbeaut_m10v_defconfig b/arch/arm/configs/milbeaut_m10v_defconfig
index 77b69d672d400..11866650713f2 100644
--- a/arch/arm/configs/milbeaut_m10v_defconfig
+++ b/arch/arm/configs/milbeaut_m10v_defconfig
@@ -98,8 +98,6 @@ CONFIG_CRYPTO_SELFTESTS=y
 CONFIG_CRYPTO_AES=y
 CONFIG_CRYPTO_SEQIV=m
 CONFIG_CRYPTO_GHASH_ARM_CE=m
-CONFIG_CRYPTO_AES_ARM_BS=m
-CONFIG_CRYPTO_AES_ARM_CE=m
 # CONFIG_CRYPTO_HW is not set
 CONFIG_DMA_CMA=y
 CONFIG_CMA_SIZE_MBYTES=64
diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index c64916fdbb985..4061f069afec4 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -1297,8 +1297,6 @@ CONFIG_CRYPTO_USER_API_RNG=m
 CONFIG_CRYPTO_USER_API_AEAD=m
 CONFIG_CRYPTO_GHASH_ARM_CE=m
 CONFIG_CRYPTO_AES=m
-CONFIG_CRYPTO_AES_ARM_BS=m
-CONFIG_CRYPTO_AES_ARM_CE=m
 CONFIG_CRYPTO_DEV_SUN4I_SS=m
 CONFIG_CRYPTO_DEV_FSL_CAAM=m
 CONFIG_CRYPTO_DEV_S5P=m
diff --git a/arch/arm/configs/omap2plus_defconfig b/arch/arm/configs/omap2plus_defconfig
index d4126c4f92957..1741ed569e3f3 100644
--- a/arch/arm/configs/omap2plus_defconfig
+++ b/arch/arm/configs/omap2plus_defconfig
@@ -710,6 +710,7 @@ CONFIG_KEY_DH_OPERATIONS=y
 CONFIG_SECURITY=y
 CONFIG_CRYPTO_DH_RFC7919_GROUPS=y
 CONFIG_CRYPTO_DES=m
+CONFIG_CRYPTO_XTS=m
 CONFIG_CRYPTO_DEFLATE=y
 CONFIG_CRYPTO_LZO=y
 CONFIG_CRYPTO_ZSTD=y
@@ -717,7 +718,6 @@ CONFIG_CRYPTO_USER_API_HASH=m
 CONFIG_CRYPTO_USER_API_SKCIPHER=m
 CONFIG_CRYPTO_GHASH_ARM_CE=m
 CONFIG_CRYPTO_AES=m
-CONFIG_CRYPTO_AES_ARM_BS=m
 CONFIG_CRYPTO_DEV_OMAP=m
 CONFIG_CRYPTO_DEV_OMAP_SHAM=m
 CONFIG_CRYPTO_DEV_OMAP_AES=m
diff --git a/arch/arm/crypto/Kconfig b/arch/arm/crypto/Kconfig
index b3819016b8b45..11cad7f9b40d1 100644
--- a/arch/arm/crypto/Kconfig
+++ b/arch/arm/crypto/Kconfig
@@ -8,56 +8,12 @@ config CRYPTO_GHASH_ARM_CE
 	select CRYPTO_AEAD
 	select CRYPTO_LIB_AES
 	select CRYPTO_LIB_GF128MUL
+	select CRYPTO_SKCIPHER
 	help
 	  AEAD cipher: AES-GCM
 
 	  Architecture: arm using
 	  - ARMv8 Crypto Extensions
 
-config CRYPTO_AES_ARM_BS
-	tristate "Ciphers: AES, modes: ECB/CBC/CTR/XTS (bit-sliced NEON)"
-	depends on KERNEL_MODE_NEON
-	select CRYPTO_SKCIPHER
-	select CRYPTO_LIB_AES
-	help
-	  Length-preserving ciphers: AES cipher algorithms (FIPS-197)
-	  with block cipher modes:
-	   - ECB (Electronic Codebook) mode (NIST SP800-38A)
-	   - CBC (Cipher Block Chaining) mode (NIST SP800-38A)
-	   - CTR (Counter) mode (NIST SP800-38A)
-	   - XTS (XOR Encrypt XOR with ciphertext stealing) mode (NIST SP800-38E
-	     and IEEE 1619)
-
-	  Bit sliced AES gives around 45% speedup on Cortex-A15 for CTR mode
-	  and for XTS mode encryption, CBC and XTS mode decryption speedup is
-	  around 25%. (CBC encryption speed is not affected by this driver.)
-
-	  The bit sliced AES code does not use lookup tables, so it is believed
-	  to be invulnerable to cache timing attacks. However, since the bit
-	  sliced AES code cannot process single blocks efficiently, in certain
-	  cases table-based code with some countermeasures against cache timing
-	  attacks will still be used as a fallback method; specifically CBC
-	  encryption (not CBC decryption), the encryption of XTS tweaks, XTS
-	  ciphertext stealing when the message isn't a multiple of 16 bytes, and
-	  CTR when invoked in a context in which NEON instructions are unusable.
-
-config CRYPTO_AES_ARM_CE
-	tristate "Ciphers: AES, modes: ECB/CBC/CTS/CTR/XTS (ARMv8 Crypto Extensions)"
-	depends on KERNEL_MODE_NEON
-	select CRYPTO_SKCIPHER
-	select CRYPTO_LIB_AES
-	help
-	  Length-preserving ciphers: AES cipher algorithms (FIPS-197)
-	   with block cipher modes:
-	   - ECB (Electronic Codebook) mode (NIST SP800-38A)
-	   - CBC (Cipher Block Chaining) mode (NIST SP800-38A)
-	   - CTR (Counter) mode (NIST SP800-38A)
-	   - CTS (Cipher Text Stealing) mode (NIST SP800-38A)
-	   - XTS (XOR Encrypt XOR with ciphertext stealing) mode (NIST SP800-38E
-	     and IEEE 1619)
-
-	  Architecture: arm using:
-	  - ARMv8 Crypto Extensions
-
 endmenu
 
diff --git a/arch/arm/crypto/Makefile b/arch/arm/crypto/Makefile
index f6415ae758059..840b3095cb06f 100644
--- a/arch/arm/crypto/Makefile
+++ b/arch/arm/crypto/Makefile
@@ -3,11 +3,6 @@
 # Arch-specific CryptoAPI modules.
 #
 
-obj-$(CONFIG_CRYPTO_AES_ARM_BS) += aes-arm-bs.o
-
-obj-$(CONFIG_CRYPTO_AES_ARM_CE) += aes-arm-ce.o
 obj-$(CONFIG_CRYPTO_GHASH_ARM_CE) += ghash-arm-ce.o
 
-aes-arm-bs-y	:= aes-neonbs-glue.o
-aes-arm-ce-y	:= aes-ce-glue.o
 ghash-arm-ce-y	:= ghash-ce-core.o ghash-ce-glue.o
diff --git a/arch/arm/crypto/aes-ce-glue.c b/arch/arm/crypto/aes-ce-glue.c
deleted file mode 100644
index 9b2c71e84ad71..0000000000000
--- a/arch/arm/crypto/aes-ce-glue.c
+++ /dev/null
@@ -1,302 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * aes-ce-glue.c - wrapper code for ARMv8 AES
- *
- * Copyright (C) 2015 Linaro Ltd <ard.biesheuvel@linaro.org>
- */
-
-#include <asm/hwcap.h>
-#include <asm/neon.h>
-#include <asm/simd.h>
-#include <linux/unaligned.h>
-#include <crypto/aes.h>
-#include <crypto/internal/skcipher.h>
-#include <crypto/scatterwalk.h>
-#include <linux/cpufeature.h>
-#include <linux/module.h>
-#include <crypto/xts.h>
-
-MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS using ARMv8 Crypto Extensions");
-MODULE_AUTHOR("Ard Biesheuvel <ard.biesheuvel@linaro.org>");
-MODULE_LICENSE("GPL v2");
-MODULE_IMPORT_NS("CRYPTO_INTERNAL");
-
-struct aes_block {
-	u8 b[AES_BLOCK_SIZE];
-};
-
-static int num_rounds(struct crypto_aes_ctx *ctx)
-{
-	/*
-	 * # of rounds specified by AES:
-	 * 128 bit key		10 rounds
-	 * 192 bit key		12 rounds
-	 * 256 bit key		14 rounds
-	 * => n byte key	=> 6 + (n/4) rounds
-	 */
-	return 6 + ctx->key_length / 4;
-}
-
-static int ce_aes_expandkey(struct crypto_aes_ctx *ctx, const u8 *in_key,
-			    unsigned int key_len)
-{
-	/*
-	 * The AES key schedule round constants
-	 */
-	static u8 const rcon[] = {
-		0x01, 0x02, 0x04, 0x08, 0x10, 0x20, 0x40, 0x80, 0x1b, 0x36,
-	};
-
-	u32 kwords = key_len / sizeof(u32);
-	struct aes_block *key_enc, *key_dec;
-	int i, j;
-
-	if (key_len != AES_KEYSIZE_128 &&
-	    key_len != AES_KEYSIZE_192 &&
-	    key_len != AES_KEYSIZE_256)
-		return -EINVAL;
-
-	ctx->key_length = key_len;
-	for (i = 0; i < kwords; i++)
-		ctx->key_enc[i] = get_unaligned_le32(in_key + i * sizeof(u32));
-
-	kernel_neon_begin();
-	for (i = 0; i < sizeof(rcon); i++) {
-		u32 *rki = ctx->key_enc + (i * kwords);
-		u32 *rko = rki + kwords;
-
-		rko[0] = ror32(ce_aes_sub(rki[kwords - 1]), 8);
-		rko[0] = rko[0] ^ rki[0] ^ rcon[i];
-		rko[1] = rko[0] ^ rki[1];
-		rko[2] = rko[1] ^ rki[2];
-		rko[3] = rko[2] ^ rki[3];
-
-		if (key_len == AES_KEYSIZE_192) {
-			if (i >= 7)
-				break;
-			rko[4] = rko[3] ^ rki[4];
-			rko[5] = rko[4] ^ rki[5];
-		} else if (key_len == AES_KEYSIZE_256) {
-			if (i >= 6)
-				break;
-			rko[4] = ce_aes_sub(rko[3]) ^ rki[4];
-			rko[5] = rko[4] ^ rki[5];
-			rko[6] = rko[5] ^ rki[6];
-			rko[7] = rko[6] ^ rki[7];
-		}
-	}
-
-	/*
-	 * Generate the decryption keys for the Equivalent Inverse Cipher.
-	 * This involves reversing the order of the round keys, and applying
-	 * the Inverse Mix Columns transformation on all but the first and
-	 * the last one.
-	 */
-	key_enc = (struct aes_block *)ctx->key_enc;
-	key_dec = (struct aes_block *)ctx->key_dec;
-	j = num_rounds(ctx);
-
-	key_dec[0] = key_enc[j];
-	for (i = 1, j--; j > 0; i++, j--)
-		ce_aes_invert(key_dec + i, key_enc + j);
-	key_dec[i] = key_enc[0];
-
-	kernel_neon_end();
-	return 0;
-}
-
-struct crypto_aes_xts_ctx {
-	struct crypto_aes_ctx key1;
-	struct crypto_aes_ctx __aligned(8) key2;
-};
-
-static int xts_set_key(struct crypto_skcipher *tfm, const u8 *in_key,
-		       unsigned int key_len)
-{
-	struct crypto_aes_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int ret;
-
-	ret = xts_verify_key(tfm, in_key, key_len);
-	if (ret)
-		return ret;
-
-	ret = ce_aes_expandkey(&ctx->key1, in_key, key_len / 2);
-	if (!ret)
-		ret = ce_aes_expandkey(&ctx->key2, &in_key[key_len / 2],
-				       key_len / 2);
-	return ret;
-}
-
-static int xts_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err, first, rounds = num_rounds(&ctx->key1);
-	int tail = req->cryptlen % AES_BLOCK_SIZE;
-	struct scatterlist sg_src[2], sg_dst[2];
-	struct skcipher_request subreq;
-	struct scatterlist *src, *dst;
-	struct skcipher_walk walk;
-
-	if (req->cryptlen < AES_BLOCK_SIZE)
-		return -EINVAL;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	if (unlikely(tail > 0 && walk.nbytes < walk.total)) {
-		int xts_blocks = DIV_ROUND_UP(req->cryptlen,
-					      AES_BLOCK_SIZE) - 2;
-
-		skcipher_walk_abort(&walk);
-
-		skcipher_request_set_tfm(&subreq, tfm);
-		skcipher_request_set_callback(&subreq,
-					      skcipher_request_flags(req),
-					      NULL, NULL);
-		skcipher_request_set_crypt(&subreq, req->src, req->dst,
-					   xts_blocks * AES_BLOCK_SIZE,
-					   req->iv);
-		req = &subreq;
-		err = skcipher_walk_virt(&walk, req, false);
-	} else {
-		tail = 0;
-	}
-
-	for (first = 1; walk.nbytes >= AES_BLOCK_SIZE; first = 0) {
-		int nbytes = walk.nbytes;
-
-		if (walk.nbytes < walk.total)
-			nbytes &= ~(AES_BLOCK_SIZE - 1);
-
-		kernel_neon_begin();
-		ce_aes_xts_encrypt(walk.dst.virt.addr, walk.src.virt.addr,
-				   ctx->key1.key_enc, rounds, nbytes, walk.iv,
-				   ctx->key2.key_enc, first);
-		kernel_neon_end();
-		err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
-	}
-
-	if (err || likely(!tail))
-		return err;
-
-	dst = src = scatterwalk_ffwd(sg_src, req->src, req->cryptlen);
-	if (req->dst != req->src)
-		dst = scatterwalk_ffwd(sg_dst, req->dst, req->cryptlen);
-
-	skcipher_request_set_crypt(req, src, dst, AES_BLOCK_SIZE + tail,
-				   req->iv);
-
-	err = skcipher_walk_virt(&walk, req, false);
-	if (err)
-		return err;
-
-	kernel_neon_begin();
-	ce_aes_xts_encrypt(walk.dst.virt.addr, walk.src.virt.addr,
-			   ctx->key1.key_enc, rounds, walk.nbytes, walk.iv,
-			   ctx->key2.key_enc, first);
-	kernel_neon_end();
-
-	return skcipher_walk_done(&walk, 0);
-}
-
-static int xts_decrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err, first, rounds = num_rounds(&ctx->key1);
-	int tail = req->cryptlen % AES_BLOCK_SIZE;
-	struct scatterlist sg_src[2], sg_dst[2];
-	struct skcipher_request subreq;
-	struct scatterlist *src, *dst;
-	struct skcipher_walk walk;
-
-	if (req->cryptlen < AES_BLOCK_SIZE)
-		return -EINVAL;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	if (unlikely(tail > 0 && walk.nbytes < walk.total)) {
-		int xts_blocks = DIV_ROUND_UP(req->cryptlen,
-					      AES_BLOCK_SIZE) - 2;
-
-		skcipher_walk_abort(&walk);
-
-		skcipher_request_set_tfm(&subreq, tfm);
-		skcipher_request_set_callback(&subreq,
-					      skcipher_request_flags(req),
-					      NULL, NULL);
-		skcipher_request_set_crypt(&subreq, req->src, req->dst,
-					   xts_blocks * AES_BLOCK_SIZE,
-					   req->iv);
-		req = &subreq;
-		err = skcipher_walk_virt(&walk, req, false);
-	} else {
-		tail = 0;
-	}
-
-	for (first = 1; walk.nbytes >= AES_BLOCK_SIZE; first = 0) {
-		int nbytes = walk.nbytes;
-
-		if (walk.nbytes < walk.total)
-			nbytes &= ~(AES_BLOCK_SIZE - 1);
-
-		kernel_neon_begin();
-		ce_aes_xts_decrypt(walk.dst.virt.addr, walk.src.virt.addr,
-				   ctx->key1.key_dec, rounds, nbytes, walk.iv,
-				   ctx->key2.key_enc, first);
-		kernel_neon_end();
-		err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
-	}
-
-	if (err || likely(!tail))
-		return err;
-
-	dst = src = scatterwalk_ffwd(sg_src, req->src, req->cryptlen);
-	if (req->dst != req->src)
-		dst = scatterwalk_ffwd(sg_dst, req->dst, req->cryptlen);
-
-	skcipher_request_set_crypt(req, src, dst, AES_BLOCK_SIZE + tail,
-				   req->iv);
-
-	err = skcipher_walk_virt(&walk, req, false);
-	if (err)
-		return err;
-
-	kernel_neon_begin();
-	ce_aes_xts_decrypt(walk.dst.virt.addr, walk.src.virt.addr,
-			   ctx->key1.key_dec, rounds, walk.nbytes, walk.iv,
-			   ctx->key2.key_enc, first);
-	kernel_neon_end();
-
-	return skcipher_walk_done(&walk, 0);
-}
-
-static struct skcipher_alg aes_algs[] = { {
-	.base.cra_name		= "xts(aes)",
-	.base.cra_driver_name	= "xts-aes-ce",
-	.base.cra_priority	= 300,
-	.base.cra_blocksize	= AES_BLOCK_SIZE,
-	.base.cra_ctxsize	= sizeof(struct crypto_aes_xts_ctx),
-	.base.cra_module	= THIS_MODULE,
-
-	.min_keysize		= 2 * AES_MIN_KEY_SIZE,
-	.max_keysize		= 2 * AES_MAX_KEY_SIZE,
-	.ivsize			= AES_BLOCK_SIZE,
-	.walksize		= 2 * AES_BLOCK_SIZE,
-	.setkey			= xts_set_key,
-	.encrypt		= xts_encrypt,
-	.decrypt		= xts_decrypt,
-} };
-
-static void aes_exit(void)
-{
-	crypto_unregister_skciphers(aes_algs, ARRAY_SIZE(aes_algs));
-}
-
-static int __init aes_init(void)
-{
-	return crypto_register_skciphers(aes_algs, ARRAY_SIZE(aes_algs));
-}
-
-module_cpu_feature_match(AES, aes_init);
-module_exit(aes_exit);
diff --git a/arch/arm/crypto/aes-neonbs-glue.c b/arch/arm/crypto/aes-neonbs-glue.c
deleted file mode 100644
index a1244eabc93de..0000000000000
--- a/arch/arm/crypto/aes-neonbs-glue.c
+++ /dev/null
@@ -1,189 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Bit sliced AES using NEON instructions
- *
- * Copyright (C) 2017 Linaro Ltd <ard.biesheuvel@linaro.org>
- */
-
-#include <asm/neon.h>
-#include <asm/simd.h>
-#include <crypto/aes.h>
-#include <crypto/internal/skcipher.h>
-#include <crypto/scatterwalk.h>
-#include <crypto/xts.h>
-#include <linux/module.h>
-
-MODULE_AUTHOR("Ard Biesheuvel <ard.biesheuvel@linaro.org>");
-MODULE_DESCRIPTION("Bit sliced AES using NEON instructions");
-MODULE_LICENSE("GPL v2");
-MODULE_IMPORT_NS("CRYPTO_INTERNAL");
-
-MODULE_ALIAS_CRYPTO("xts(aes)");
-
-struct aesbs_ctx {
-	int	rounds;
-	u8	rk[13 * (8 * AES_BLOCK_SIZE) + 32] __aligned(AES_BLOCK_SIZE);
-};
-
-struct aesbs_xts_ctx {
-	struct aesbs_ctx	key;
-	struct aes_key		fallback;
-	struct aes_enckey	tweak_key;
-};
-
-static int aesbs_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
-			unsigned int key_len)
-{
-	struct aesbs_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct crypto_aes_ctx rk __cleanup(aes_zeroize_ctx);
-	int err;
-
-	err = aes_expandkey(&rk, in_key, key_len);
-	if (err)
-		return err;
-
-	ctx->rounds = 6 + key_len / 4;
-
-	kernel_neon_begin();
-	aesbs_convert_key(ctx->rk, rk.key_enc, ctx->rounds);
-	kernel_neon_end();
-
-	return 0;
-}
-
-static int aesbs_xts_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
-			    unsigned int key_len)
-{
-	struct aesbs_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err;
-
-	err = xts_verify_key(tfm, in_key, key_len);
-	if (err)
-		return err;
-
-	key_len /= 2;
-	err = aes_preparekey(&ctx->fallback, in_key, key_len);
-	if (err)
-		return err;
-	err = aes_prepareenckey(&ctx->tweak_key, in_key + key_len, key_len);
-	if (err)
-		return err;
-
-	return aesbs_setkey(tfm, in_key, key_len);
-}
-
-static int __xts_crypt(struct skcipher_request *req, bool encrypt,
-		       void (*fn)(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[], int))
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct aesbs_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	const int rounds = ctx->key.rounds;
-	int tail = req->cryptlen % AES_BLOCK_SIZE;
-	struct skcipher_request subreq;
-	u8 buf[2 * AES_BLOCK_SIZE];
-	struct skcipher_walk walk;
-	int err;
-
-	if (req->cryptlen < AES_BLOCK_SIZE)
-		return -EINVAL;
-
-	if (unlikely(tail)) {
-		skcipher_request_set_tfm(&subreq, tfm);
-		skcipher_request_set_callback(&subreq,
-					      skcipher_request_flags(req),
-					      NULL, NULL);
-		skcipher_request_set_crypt(&subreq, req->src, req->dst,
-					   req->cryptlen - tail, req->iv);
-		req = &subreq;
-	}
-
-	err = skcipher_walk_virt(&walk, req, true);
-	if (err)
-		return err;
-
-	aes_encrypt(&ctx->tweak_key, walk.iv, walk.iv);
-
-	while (walk.nbytes >= AES_BLOCK_SIZE) {
-		unsigned int blocks = walk.nbytes / AES_BLOCK_SIZE;
-		int reorder_last_tweak = !encrypt && tail > 0;
-
-		if (walk.nbytes < walk.total) {
-			blocks = round_down(blocks,
-					    walk.stride / AES_BLOCK_SIZE);
-			reorder_last_tweak = 0;
-		}
-
-		kernel_neon_begin();
-		fn(walk.dst.virt.addr, walk.src.virt.addr, ctx->key.rk,
-		   rounds, blocks, walk.iv, reorder_last_tweak);
-		kernel_neon_end();
-		err = skcipher_walk_done(&walk,
-					 walk.nbytes - blocks * AES_BLOCK_SIZE);
-	}
-
-	if (err || likely(!tail))
-		return err;
-
-	/* handle ciphertext stealing */
-	scatterwalk_map_and_copy(buf, req->dst, req->cryptlen - AES_BLOCK_SIZE,
-				 AES_BLOCK_SIZE, 0);
-	memcpy(buf + AES_BLOCK_SIZE, buf, tail);
-	scatterwalk_map_and_copy(buf, req->src, req->cryptlen, tail, 0);
-
-	crypto_xor(buf, req->iv, AES_BLOCK_SIZE);
-
-	if (encrypt)
-		aes_encrypt(&ctx->fallback, buf, buf);
-	else
-		aes_decrypt(&ctx->fallback, buf, buf);
-
-	crypto_xor(buf, req->iv, AES_BLOCK_SIZE);
-
-	scatterwalk_map_and_copy(buf, req->dst, req->cryptlen - AES_BLOCK_SIZE,
-				 AES_BLOCK_SIZE + tail, 1);
-	return 0;
-}
-
-static int xts_encrypt(struct skcipher_request *req)
-{
-	return __xts_crypt(req, true, aesbs_xts_encrypt);
-}
-
-static int xts_decrypt(struct skcipher_request *req)
-{
-	return __xts_crypt(req, false, aesbs_xts_decrypt);
-}
-
-static struct skcipher_alg aes_algs[] = { {
-	.base.cra_name		= "xts(aes)",
-	.base.cra_driver_name	= "xts-aes-neonbs",
-	.base.cra_priority	= 250,
-	.base.cra_blocksize	= AES_BLOCK_SIZE,
-	.base.cra_ctxsize	= sizeof(struct aesbs_xts_ctx),
-	.base.cra_module	= THIS_MODULE,
-
-	.min_keysize		= 2 * AES_MIN_KEY_SIZE,
-	.max_keysize		= 2 * AES_MAX_KEY_SIZE,
-	.walksize		= 8 * AES_BLOCK_SIZE,
-	.ivsize			= AES_BLOCK_SIZE,
-	.setkey			= aesbs_xts_setkey,
-	.encrypt		= xts_encrypt,
-	.decrypt		= xts_decrypt,
-} };
-
-static void aes_exit(void)
-{
-	crypto_unregister_skciphers(aes_algs, ARRAY_SIZE(aes_algs));
-}
-
-static int __init aes_init(void)
-{
-	if (!(elf_hwcap & HWCAP_NEON))
-		return -ENODEV;
-
-	return crypto_register_skciphers(aes_algs, ARRAY_SIZE(aes_algs));
-}
-
-module_init(aes_init);
-module_exit(aes_exit);
diff --git a/crypto/aes.c b/crypto/aes.c
index deb97d4c166e4..f122d2b3a9f94 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -739,7 +739,8 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_name = "xts(aes)",
 		.base.cra_driver_name = "xts-aes-lib",
 		/* 10 above xts(ecb-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
+				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 7182946aafc00..763071ad2c8f8 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -195,21 +195,7 @@ static inline void aes_zeroize_ctx(struct crypto_aes_ctx *ctx)
  * implementations in arch/$(SRCARCH)/crypto/.  These exports will go away when
  * that code is migrated into lib/crypto/.
  */
-#if defined(CONFIG_ARM) && defined(CONFIG_KERNEL_MODE_NEON)
-asmlinkage u32 ce_aes_sub(u32 input);
-asmlinkage void ce_aes_invert(void *dst, const void *src);
-asmlinkage void ce_aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[],
-				   int rounds, int bytes, u8 iv[],
-				   u32 const rk2[], int first);
-asmlinkage void ce_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
-				   int rounds, int bytes, u8 iv[],
-				   u32 const rk2[], int first);
-asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
-asmlinkage void aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[], int);
-asmlinkage void aesbs_xts_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[], int);
-#elif defined(CONFIG_PPC)
+#ifdef CONFIG_PPC
 void ppc_expand_key_128(u32 *key_enc, const u8 *key);
 void ppc_expand_key_192(u32 *key_enc, const u8 *key);
 void ppc_expand_key_256(u32 *key_enc, const u8 *key);
diff --git a/lib/crypto/arm/aes-ce-core.S b/lib/crypto/arm/aes-ce-core.S
index 06dcfa4f40b0b..962e5f8f400d5 100644
--- a/lib/crypto/arm/aes-ce-core.S
+++ b/lib/crypto/arm/aes-ce-core.S
@@ -495,11 +495,14 @@ ENTRY(ce_aes_ctr_encrypt)
 ENDPROC(ce_aes_ctr_encrypt)
 #endif /* CONFIG_CRYPTO_LIB_AES_CTR */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
 	/*
 	 * aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[], int rounds,
 	 *		   int bytes, u8 iv[], u32 const rk2[], int first)
 	 * aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[], int rounds,
 	 *		   int bytes, u8 iv[], u32 const rk2[], int first)
+	 *
+	 * Requires bytes > 0 and bytes % 16 == 0.
 	 */
 
 	.macro		next_tweak, out, in, const, tmp
@@ -518,11 +521,10 @@ ce_aes_xts_init:
 	ldrd		r4, r5, [sp, #16]	@ load args
 	ldr		r6, [sp, #28]
 	vld1.8		{q0}, [r5]		@ load iv
-	teq		r6, #1			@ start of a block?
-	bxne		lr
+	teq		r6, #0			@ continuation?
+	bxeq		lr
 
-	@ Encrypt the IV in q0 with the second AES key. This should only
-	@ be done at the start of a block.
+	@ Encrypt the IV in q0 with the second AES key.
 	ldr		r6, [sp, #24]		@ load AES key 2
 	prepare_key	r6, r3
 	add		ip, r6, #32		@ 3rd round key of key 2
@@ -536,12 +538,7 @@ ENTRY(ce_aes_xts_encrypt)
 	prepare_key	r2, r3
 	vmov		q4, q0
 
-	teq		r6, #0			@ start of a block?
-	bne		.Lxtsenc4x
-
 .Lxtsencloop4x:
-	next_tweak	q4, q4, q15, q10
-.Lxtsenc4x:
 	subs		r4, r4, #64
 	bmi		.Lxtsenc1x
 	vld1.8		{q0-q1}, [r1]!		@ get 4 pt blocks
@@ -560,60 +557,24 @@ ENTRY(ce_aes_xts_encrypt)
 	veor		q3, q3, q7
 	vst1.8		{q0-q1}, [r0]!		@ write 4 ct blocks
 	vst1.8		{q2-q3}, [r0]!
-	vmov		q4, q7
+	next_tweak	q4, q7, q15, q10
 	teq		r4, #0
-	beq		.Lxtsencret
-	b		.Lxtsencloop4x
+	bne		.Lxtsencloop4x
+	b		.Lxtsencout
 .Lxtsenc1x:
 	adds		r4, r4, #64
-	beq		.Lxtsencout
-	subs		r4, r4, #16
-	bmi		.LxtsencctsNx
 .Lxtsencloop:
 	vld1.8		{q0}, [r1]!
-.Lxtsencctsout:
 	veor		q0, q0, q4
 	bl		aes_encrypt
 	veor		q0, q0, q4
-	teq		r4, #0
-	beq		.Lxtsencout
-	subs		r4, r4, #16
-	next_tweak	q4, q4, q15, q6
-	bmi		.Lxtsenccts
 	vst1.8		{q0}, [r0]!
-	b		.Lxtsencloop
+	next_tweak	q4, q4, q15, q6
+	subs		r4, r4, #16
+	bne		.Lxtsencloop
 .Lxtsencout:
-	vst1.8		{q0}, [r0]
-.Lxtsencret:
 	vst1.8		{q4}, [r5]
 	pop		{r4-r6, pc}
-
-.LxtsencctsNx:
-	vmov		q0, q3
-	sub		r0, r0, #16
-.Lxtsenccts:
-	movw		ip, :lower16:.Lcts_permute_table
-	movt		ip, :upper16:.Lcts_permute_table
-
-	add		r1, r1, r4		@ rewind input pointer
-	add		r4, r4, #16		@ # bytes in final block
-	add		lr, ip, #32
-	add		ip, ip, r4
-	sub		lr, lr, r4
-	add		r4, r0, r4		@ output address of final block
-
-	vld1.8		{q1}, [r1]		@ load final partial block
-	vld1.8		{q2}, [ip]
-	vld1.8		{q3}, [lr]
-
-	vtbl.8		d4, {d0-d1}, d4
-	vtbl.8		d5, {d0-d1}, d5
-	vtbx.8		d0, {d2-d3}, d6
-	vtbx.8		d1, {d2-d3}, d7
-
-	vst1.8		{q2}, [r4]		@ overlapping stores
-	mov		r4, #0
-	b		.Lxtsencctsout
 ENDPROC(ce_aes_xts_encrypt)
 
 
@@ -624,16 +585,7 @@ ENTRY(ce_aes_xts_decrypt)
 	prepare_key	r2, r3
 	vmov		q4, q0
 
-	/* subtract 16 bytes if we are doing CTS */
-	tst		r4, #0xf
-	subne		r4, r4, #0x10
-
-	teq		r6, #0			@ start of a block?
-	bne		.Lxtsdec4x
-
 .Lxtsdecloop4x:
-	next_tweak	q4, q4, q15, q10
-.Lxtsdec4x:
 	subs		r4, r4, #64
 	bmi		.Lxtsdec1x
 	vld1.8		{q0-q1}, [r1]!		@ get 4 ct blocks
@@ -652,61 +604,26 @@ ENTRY(ce_aes_xts_decrypt)
 	veor		q3, q3, q7
 	vst1.8		{q0-q1}, [r0]!		@ write 4 pt blocks
 	vst1.8		{q2-q3}, [r0]!
-	vmov		q4, q7
+	next_tweak	q4, q7, q15, q10
 	teq		r4, #0
-	beq		.Lxtsdecout
-	b		.Lxtsdecloop4x
+	bne		.Lxtsdecloop4x
+	b		.Lxtsdecout
 .Lxtsdec1x:
 	adds		r4, r4, #64
-	beq		.Lxtsdecout
-	subs		r4, r4, #16
 .Lxtsdecloop:
 	vld1.8		{q0}, [r1]!
-	bmi		.Lxtsdeccts
-.Lxtsdecctsout:
 	veor		q0, q0, q4
 	bl		aes_decrypt
 	veor		q0, q0, q4
 	vst1.8		{q0}, [r0]!
-	teq		r4, #0
-	beq		.Lxtsdecout
-	subs		r4, r4, #16
 	next_tweak	q4, q4, q15, q6
-	b		.Lxtsdecloop
+	subs		r4, r4, #16
+	bne		.Lxtsdecloop
 .Lxtsdecout:
 	vst1.8		{q4}, [r5]
 	pop		{r4-r6, pc}
-
-.Lxtsdeccts:
-	movw		ip, :lower16:.Lcts_permute_table
-	movt		ip, :upper16:.Lcts_permute_table
-
-	add		r1, r1, r4		@ rewind input pointer
-	add		r4, r4, #16		@ # bytes in final block
-	add		lr, ip, #32
-	add		ip, ip, r4
-	sub		lr, lr, r4
-	add		r4, r0, r4		@ output address of final block
-
-	next_tweak	q5, q4, q15, q6
-
-	vld1.8		{q1}, [r1]		@ load final partial block
-	vld1.8		{q2}, [ip]
-	vld1.8		{q3}, [lr]
-
-	veor		q0, q0, q5
-	bl		aes_decrypt
-	veor		q0, q0, q5
-
-	vtbl.8		d4, {d0-d1}, d4
-	vtbl.8		d5, {d0-d1}, d5
-	vtbx.8		d0, {d2-d3}, d6
-	vtbx.8		d1, {d2-d3}, d7
-
-	vst1.8		{q2}, [r4]		@ overlapping stores
-	mov		r4, #0
-	b		.Lxtsdecctsout
 ENDPROC(ce_aes_xts_decrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_XTS */
 
 	/*
 	 * u32 ce_aes_sub(u32 input) - use the aese instruction to perform the
@@ -732,6 +649,7 @@ ENTRY(ce_aes_invert)
 	bx		lr
 ENDPROC(ce_aes_invert)
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
 	.section	".rodata", "a"
 	.align		6
 .Lcts_permute_table:
@@ -741,3 +659,4 @@ ENDPROC(ce_aes_invert)
 	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe,  0xf
 	.byte		0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
 	.byte		0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
+#endif /* CONFIG_CRYPTO_LIB_AES_CBC */
diff --git a/lib/crypto/arm/aes-neonbs-core.S b/lib/crypto/arm/aes-neonbs-core.S
index d3d7bc102897a..7cc9e31be6921 100644
--- a/lib/crypto/arm/aes-neonbs-core.S
+++ b/lib/crypto/arm/aes-neonbs-core.S
@@ -902,6 +902,7 @@ ENDPROC(aesbs_ctr_encrypt)
 	.byte		0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
 #endif /* CONFIG_CRYPTO_LIB_AES_CTR */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
 	.macro		next_tweak, out, in, const, tmp
 	vshr.s64	\tmp, \in, #63
 	vand		\tmp, \tmp, \const
@@ -912,9 +913,9 @@ ENDPROC(aesbs_ctr_encrypt)
 
 	/*
 	 * aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		     int blocks, u8 iv[], int reorder_last_tweak)
+	 *		     int blocks, u8 iv[])
 	 * aesbs_xts_decrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		     int blocks, u8 iv[], int reorder_last_tweak)
+	 *		     int blocks, u8 iv[])
 	 */
 	.align		6
 __xts_prepare8:
@@ -968,24 +969,17 @@ __xts_prepare8:
 
 	vld1.8		{q7}, [r1]!
 	next_tweak	q14, q12, q15, q13
-THUMB(	itt		le		)
-	W(cmple)	r8, #0
-	ble		1f
-0:	veor		q7, q7, q12
+	veor		q7, q7, q12
 	vst1.8		{q12}, [r4, :128]
 
-	vst1.8		{q14}, [r7]		// store next iv
+0:	vst1.8		{q14}, [r7]		// store next iv
 	bx		lr
-
-1:	vswp		q12, q14
-	b		0b
 ENDPROC(__xts_prepare8)
 
 	.macro		__xts_crypt, do8, o0, o1, o2, o3, o4, o5, o6, o7
-	push		{r4-r8, lr}
+	push		{r4-r7, lr}
 	mov		r5, sp			// preserve sp
-	ldrd		r6, r7, [sp, #24]	// get blocks and iv args
-	rsb		r8, ip, #1
+	ldrd		r6, r7, [sp, #20]	// get blocks and iv args
 	sub		ip, sp, #128		// make room for 8x tweak
 	bic		ip, ip, #0xf		// align sp to 16 bytes
 	mov		sp, ip
@@ -1037,15 +1031,14 @@ ENDPROC(__xts_prepare8)
 	bgt		99b
 
 	mov		sp, r5
-	pop		{r4-r8, pc}
+	pop		{r4-r7, pc}
 	.endm
 
 ENTRY(aesbs_xts_encrypt)
-	mov		ip, #0			// never reorder final tweak
 	__xts_crypt	aesbs_encrypt8, q0, q1, q4, q6, q3, q7, q2, q5
 ENDPROC(aesbs_xts_encrypt)
 
 ENTRY(aesbs_xts_decrypt)
-	ldr		ip, [sp, #8]		// reorder final tweak?
 	__xts_crypt	aesbs_decrypt8, q0, q1, q6, q4, q2, q7, q3, q5
 ENDPROC(aesbs_xts_decrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_XTS */
diff --git a/lib/crypto/arm/aes.h b/lib/crypto/arm/aes.h
index 1831b3a2c3b39..2b705d5f25865 100644
--- a/lib/crypto/arm/aes.h
+++ b/lib/crypto/arm/aes.h
@@ -13,21 +13,6 @@ asmlinkage void __aes_arm_decrypt(const u32 inv_rk[], int rounds,
 				  const u8 in[AES_BLOCK_SIZE],
 				  u8 out[AES_BLOCK_SIZE]);
 
-/*
- * Temporary exports until arch/arm/crypto/aes-{ce,neonbs}-glue.c are migrated.
- */
-#if IS_MODULE(CONFIG_CRYPTO_AES_ARM_CE)
-EXPORT_SYMBOL_NS_GPL(ce_aes_sub, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_invert, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_xts_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_xts_decrypt, "CRYPTO_INTERNAL");
-#endif
-#if IS_MODULE(CONFIG_CRYPTO_AES_ARM_BS)
-EXPORT_SYMBOL_NS_GPL(aesbs_convert_key, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_xts_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_xts_decrypt, "CRYPTO_INTERNAL");
-#endif
-
 #ifdef CONFIG_KERNEL_MODE_NEON
 #include <asm/hwcap.h>
 #include <asm/simd.h>
@@ -53,7 +38,8 @@ struct aes_block {
 };
 
 asmlinkage u32 ce_aes_sub(u32 input);
-asmlinkage void ce_aes_invert(void *dst, const void *src);
+asmlinkage void ce_aes_invert(struct aes_block *dst,
+			      const struct aes_block *src);
 asmlinkage void ce_aes_encrypt(u8 out[AES_BLOCK_SIZE],
 			       const u8 in[AES_BLOCK_SIZE], const u32 rk[],
 			       int rounds);
@@ -221,7 +207,8 @@ static void aes_decrypt_arch(const struct aes_key *key,
 #ifdef CONFIG_KERNEL_MODE_NEON
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB) || \
 	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC) || \
-	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
+	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR) || \
+	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
 /*
  * The NEON bit-sliced format for AES keys is quite large, at 1.7 KiB per key.
  * To avoid bloating the library's AES key structure on all ARM CPUs (even ones
@@ -599,6 +586,102 @@ static bool aes_ctr_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CTR */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
+asmlinkage void ce_aes_xts_encrypt(u8 out[], const u8 in[], const u32 rk1[],
+				   int rounds, int bytes, u8 iv[],
+				   const u32 rk2[], int first);
+asmlinkage void ce_aes_xts_decrypt(u8 out[], const u8 in[], const u32 rk1[],
+				   int rounds, int bytes, u8 iv[],
+				   const u32 rk2[], int first);
+asmlinkage void aesbs_xts_encrypt(u8 out[], const u8 in[], const u8 rk[],
+				  int rounds, int blocks, u8 iv[]);
+asmlinkage void aesbs_xts_decrypt(u8 out[], const u8 in[], const u8 rk[],
+				  int rounds, int blocks, u8 iv[]);
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+static bool aes_xts_crypt_arm(u8 *dst, const u8 *src, size_t len,
+			      u8 tweak[AES_BLOCK_SIZE],
+			      const struct aes_xts_key *key, unsigned int flags,
+			      bool enc)
+{
+	int first = !(flags & AES_XTS_CONT);
+
+	if (!aes_neon_usable())
+		return false;
+
+	if (static_branch_likely(&have_aes)) {
+		do {
+			size_t bytes = min(len, SZ_4K);
+
+			scoped_ksimd() {
+				if (enc)
+					ce_aes_xts_encrypt(
+						dst, src,
+						key->main_key.k.rndkeys,
+						key->main_key.nrounds, bytes,
+						tweak, key->tweak_key.k.rndkeys,
+						first);
+				else
+					ce_aes_xts_decrypt(
+						dst, src,
+						key->main_key.inv_k.inv_rndkeys,
+						key->main_key.nrounds, bytes,
+						tweak, key->tweak_key.k.rndkeys,
+						first);
+			}
+			first = 0;
+			dst += bytes;
+			src += bytes;
+			len -= bytes;
+		} while (len);
+	} else {
+		if (first)
+			aes_encrypt_arch(&key->tweak_key, tweak, tweak);
+
+		do {
+			size_t bytes = min(len, SZ_4K);
+			int blocks = bytes / AES_BLOCK_SIZE;
+
+			scoped_ksimd() {
+				u8 *bs_key = aesbs_prepare_key(&key->main_key);
+
+				if (enc)
+					aesbs_xts_encrypt(dst, src, bs_key,
+							  key->main_key.nrounds,
+							  blocks, tweak);
+				else
+					aesbs_xts_decrypt(dst, src, bs_key,
+							  key->main_key.nrounds,
+							  blocks, tweak);
+				aesbs_release_key(bs_key);
+			}
+			dst += bytes;
+			src += bytes;
+			len -= bytes;
+		} while (len);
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
+	return aes_xts_crypt_arm(dst, src, len, tweak, key, flags, true);
+}
+
+#define aes_xts_decrypt_arch aes_xts_decrypt_arch
+static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 tweak[AES_BLOCK_SIZE],
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
+{
+	return aes_xts_crypt_arm(dst, src, len, tweak, key, flags, false);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_XTS */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
-- 
2.98.0


