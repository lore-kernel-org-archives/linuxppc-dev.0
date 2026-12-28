Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7A1606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4ckFmaA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSQ5YsNz3cB5;
	Tue, 29 Dec 2026 09:22:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496566;
	cv=none; b=JfRr7ILjNDjcaGQxVfN1xlegn4xBaT86rANfg02h99VEgRFCyQBofKu4egdVOSD/LetRh2CjGOz/pxoLmPG8nQxrDT1bn5liSfUBBo6ITisqlFayZ93/I9zqcH/UvoSE4M9pDrivHdND9hWpP+Rh2dH7TFkf5FYACTt1vX+YWHS4v4RNDqjueHy6gzK1zrQZOYTfUVMVjdrix8rwL9jJV8rrcmCE/W+7tdnkr5iOKCwf/EVs+ZV2PbER7Lqt5dPynfgPB8LIFqmRQvE36CcqX+SmNtA9ynRNxKf8+o2AYp1f+KpYSObqw6ENbbW/91ScNVbQvk4T1dWZSwzs7pddng==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496566; c=relaxed/relaxed;
	bh=1BMnZGN++lkWr/H+LPK+hRAyYwhHqvCGnbYK7bhkBjo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ooEqgzB+xOPpY84xmVRPY2+MD8pdPgxwenjTTsPOJZOMdhKbwdPHySiF54q3qp0GIyeA1/52JGrJc5poTDYEapveMKtZOwtIbth23eYebBZE/6DUQV0cdrqLT4GoGb1NAoQdI8Kc/AAiGaqovEWNFm/2SSotF3mMMWgK3ZzzSWlOSzw0zj/bzOsMLKrEE5i8B33Jr/E6OMU/I2gWC6i66+P8PoibOnxqbRIPLoIguZyUbHfQ+nxifWJLQHxdPl9LOvcNkGcVmFxW8DkLIqAOnXT6a94LLrwGYfA6f+dAHUdIA6+z9+weGDLP50E4fLcuZWZ6bIV2aNjzqsMhnNDE0g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4ckFmaA; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4ckFmaA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS33b7Lz2yjx
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DFD7C61156;
	Mon, 28 Dec 2026 22:22:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DBA61F000DB;
	Mon, 28 Dec 2026 22:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496541;
	bh=1BMnZGN++lkWr/H+LPK+hRAyYwhHqvCGnbYK7bhkBjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j4ckFmaAs4HHJF9GEcyOMYSF4ynnjVj4hBb15uVH5+zDaiVbw6A3doA/i/oNb6AC8
	 FJnXYVVWDzVNLhDrm+bJqMWAnTsmOD2NCeDFHXmzE1VMwpXltsW+5uZj5aYzsjBxst
	 W+GHNmLQv+jvG7ADFqaYlYvopuvenZrieYzzp0dorFTvJy3Yx6UcoorU6bzAJfQm7L
	 MJpbLX7hrSWgTWgEAbPmg9bh9UlxoFetXptM/gi2Jg86f35XSYmla5eg0FQPoWJHFh
	 17ELVANoFtD8qCxyeozVkndNozV/Robz9+hbiYvUUGd29jrngxsfUMvDKo30K53lnZ
	 o8leiIYOl+Xow==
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
Subject: [PATCH 16/40] lib/crypto: arm64/aes-ccm: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:19 -0800
Message-ID: <20261228222145.1157409-17-ebiggers@kernel.org>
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

Replace the "ccm-aes-ce" crypto_aead algorithm with implementations of
the AES-CCM library data update hooks, and re-enable "ccm-aes-lib" on
arm64.  This simplifies the code and results in both the AES-CCM library
and crypto_aead being optimized rather than just crypto_aead.  It also
fixes the longstanding issue where this optimization was disabled by
default.

Move arch/arm64/crypto/aes-ce-ccm-core.S to
lib/crypto/arm64/aes-ce-ccm.S and simplify it to implement the
full-block data update hooks only, leaving empty inputs, AAD (which
already uses arm64's CE aes_cbcmac_blocks_arch()), partial blocks, and
tag finalization to lib/crypto/aes.c.  The stitched CE full-block loop
is unchanged.  Short messages with AAD and partial tails now incur up to
7 scoped_ksimd() transitions instead of 1, which is a tradeoff for
simplicity; a one-shot hook can be added later if benchmarks show a
regression on real hardware.

This removes the aes-ce-ccm module and its kconfig option
CRYPTO_AES_ARM64_CE_CCM, along with the temporary exports of
ce_aes_expandkey() and ce_aes_mac_update().  The arm64 optimized AES-CCM
code is now automatically part of the libaes module when an in-kernel
user needs AES-CCM support.  The corresponding crypto_aead support is
now provided by the aes module, controlled by the pre-existing options
CRYPTO_AES and CRYPTO_CCM.

Replace CRYPTO_AES_ARM64_CE_CCM=y with CRYPTO_CCM=y in arm64 defconfig
so that AES-CCM support stays enabled, and drop the now-redundant
CRYPTO_CTR=y entry since CRYPTO_CCM selects CRYPTO_CTR.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/configs/defconfig        |   3 +-
 arch/arm64/crypto/Kconfig           |  16 --
 arch/arm64/crypto/Makefile          |   3 -
 arch/arm64/crypto/aes-ce-ccm-core.S | 142 ------------
 arch/arm64/crypto/aes-ce-ccm-glue.c | 324 ----------------------------
 crypto/aes.c                        |   4 +-
 include/crypto/aes.h                |   8 +-
 lib/crypto/Makefile                 |   3 +
 lib/crypto/arm64/aes-ce-ccm.S       |  99 +++++++++
 lib/crypto/arm64/aes.h              |  73 +++++--
 10 files changed, 156 insertions(+), 519 deletions(-)
 delete mode 100644 arch/arm64/crypto/aes-ce-ccm-core.S
 delete mode 100644 arch/arm64/crypto/aes-ce-ccm-glue.c
 create mode 100644 lib/crypto/arm64/aes-ce-ccm.S

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 5baf64cade029..a580f9f16d1b2 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1805,14 +1805,13 @@ CONFIG_SECURITY=y
 CONFIG_CRYPTO_USER=y
 CONFIG_CRYPTO_BENCHMARK=m
 CONFIG_CRYPTO_CHACHA20=m
-CONFIG_CRYPTO_CTR=y
 CONFIG_CRYPTO_XTS=y
+CONFIG_CRYPTO_CCM=y
 CONFIG_CRYPTO_ECHAINIV=y
 CONFIG_CRYPTO_SHA3=m
 CONFIG_CRYPTO_SM3=m
 CONFIG_CRYPTO_USER_API_RNG=m
 CONFIG_CRYPTO_GHASH_ARM64_CE=y
-CONFIG_CRYPTO_AES_ARM64_CE_CCM=y
 CONFIG_CRYPTO_DEV_SUN8I_CE=m
 CONFIG_CRYPTO_DEV_FSL_CAAM=m
 CONFIG_CRYPTO_DEV_FSL_DPAA2_CAAM=m
diff --git a/arch/arm64/crypto/Kconfig b/arch/arm64/crypto/Kconfig
index 0776ad8e1388d..ee60bffc55400 100644
--- a/arch/arm64/crypto/Kconfig
+++ b/arch/arm64/crypto/Kconfig
@@ -59,22 +59,6 @@ config CRYPTO_SM4_ARM64_NEON_BLK
 	  Architecture: arm64 using:
 	  - NEON (Advanced SIMD) extensions
 
-config CRYPTO_AES_ARM64_CE_CCM
-	tristate "AEAD cipher: AES in CCM mode (ARMv8 Crypto Extensions)"
-	depends on KERNEL_MODE_NEON
-	select CRYPTO_ALGAPI
-	select CRYPTO_AEAD
-	select CRYPTO_SKCIPHER
-	select CRYPTO_LIB_AES_CBC_MACS
-	help
-	  AEAD cipher: AES cipher algorithms (FIPS-197) with
-	  CCM (Counter with Cipher Block Chaining-Message Authentication Code)
-	  authenticated encryption mode (NIST SP800-38C)
-
-	  Architecture: arm64 using:
-	  - ARMv8 Crypto Extensions
-	  - NEON (Advanced SIMD) extensions
-
 config CRYPTO_SM4_ARM64_CE_CCM
 	tristate "AEAD cipher: SM4 in CCM mode (ARMv8 Crypto Extensions)"
 	depends on KERNEL_MODE_NEON
diff --git a/arch/arm64/crypto/Makefile b/arch/arm64/crypto/Makefile
index 4b6556f20a909..96ed301cf939d 100644
--- a/arch/arm64/crypto/Makefile
+++ b/arch/arm64/crypto/Makefile
@@ -22,6 +22,3 @@ sm4-neon-y := sm4-neon-glue.o sm4-neon-core.o
 
 obj-$(CONFIG_CRYPTO_GHASH_ARM64_CE) += ghash-ce.o
 ghash-ce-y := ghash-ce-glue.o ghash-ce-core.o
-
-obj-$(CONFIG_CRYPTO_AES_ARM64_CE_CCM) += aes-ce-ccm.o
-aes-ce-ccm-y := aes-ce-ccm-glue.o aes-ce-ccm-core.o
diff --git a/arch/arm64/crypto/aes-ce-ccm-core.S b/arch/arm64/crypto/aes-ce-ccm-core.S
deleted file mode 100644
index c2e8f500da144..0000000000000
--- a/arch/arm64/crypto/aes-ce-ccm-core.S
+++ /dev/null
@@ -1,142 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/*
- * aes-ce-ccm-core.S - AES-CCM transform for ARMv8 with Crypto Extensions
- *
- * Copyright (C) 2013 - 2017 Linaro Ltd.
- * Copyright (C) 2024 Google LLC
- *
- * Author: Ard Biesheuvel <ardb@kernel.org>
- */
-
-#include <linux/linkage.h>
-#include <asm/assembler.h>
-
-	.text
-	.arch	armv8-a+crypto
-
-	.macro	load_round_keys, rk, nr, tmp
-	sub	w\tmp, \nr, #10
-	add	\tmp, \rk, w\tmp, sxtw #4
-	ld1	{v10.4s-v13.4s}, [\rk]
-	ld1	{v14.4s-v17.4s}, [\tmp], #64
-	ld1	{v18.4s-v21.4s}, [\tmp], #64
-	ld1	{v3.4s-v5.4s}, [\tmp]
-	.endm
-
-	.macro	dround, va, vb, vk
-	aese	\va\().16b, \vk\().16b
-	aesmc	\va\().16b, \va\().16b
-	aese	\vb\().16b, \vk\().16b
-	aesmc	\vb\().16b, \vb\().16b
-	.endm
-
-	.macro	aes_encrypt, va, vb, nr
-	tbz	\nr, #2, .L\@
-	dround	\va, \vb, v10
-	dround	\va, \vb, v11
-	tbz	\nr, #1, .L\@
-	dround	\va, \vb, v12
-	dround	\va, \vb, v13
-.L\@:	.irp	v, v14, v15, v16, v17, v18, v19, v20, v21, v3
-	dround	\va, \vb, \v
-	.endr
-	aese	\va\().16b, v4.16b
-	aese	\vb\().16b, v4.16b
-	.endm
-
-	.macro	aes_ccm_do_crypt,enc
-	load_round_keys	x3, w4, x10
-
-	ld1	{v0.16b}, [x5]			/* load mac */
-	cbz	x2, ce_aes_ccm_final
-	ldr	x8, [x6, #8]			/* load lower ctr */
-	rev	x8, x8				/* keep swabbed ctr in reg */
-0:	/* outer loop */
-	ld1	{v1.8b}, [x6]			/* load upper ctr */
-	prfm	pldl1strm, [x1]
-	add	x8, x8, #1
-	rev	x9, x8
-	ins	v1.d[1], x9			/* no carry in lower ctr */
-
-	aes_encrypt	v0, v1, w4
-
-	subs	w2, w2, #16
-	bmi	ce_aes_ccm_crypt_tail
-	ld1	{v2.16b}, [x1], #16		/* load next input block */
-	.if	\enc == 1
-	eor	v2.16b, v2.16b, v5.16b		/* final round enc+mac */
-	eor	v6.16b, v1.16b, v2.16b		/* xor with crypted ctr */
-	.else
-	eor	v2.16b, v2.16b, v1.16b		/* xor with crypted ctr */
-	eor	v6.16b, v2.16b, v5.16b		/* final round enc */
-	.endif
-	eor	v0.16b, v0.16b, v2.16b		/* xor mac with pt ^ rk[last] */
-	st1	{v6.16b}, [x0], #16		/* write output block */
-	bne	0b
-	rev	x8, x8
-	str	x8, [x6, #8]			/* store lsb end of ctr (BE) */
-	cbnz	x7, ce_aes_ccm_final
-	st1	{v0.16b}, [x5]			/* store mac */
-	ret
-	.endm
-
-SYM_FUNC_START_LOCAL(ce_aes_ccm_crypt_tail)
-	eor	v0.16b, v0.16b, v5.16b		/* final round mac */
-	eor	v1.16b, v1.16b, v5.16b		/* final round enc */
-
-	add	x1, x1, w2, sxtw		/* rewind the input pointer (w2 < 0) */
-	add	x0, x0, w2, sxtw		/* rewind the output pointer */
-
-	adr_l	x8, .Lpermute			/* load permute vectors */
-	add	x9, x8, w2, sxtw
-	sub	x8, x8, w2, sxtw
-	ld1	{v7.16b-v8.16b}, [x9]
-	ld1	{v9.16b}, [x8]
-
-	ld1	{v2.16b}, [x1]			/* load a full block of input */
-	tbl	v1.16b, {v1.16b}, v7.16b	/* move keystream to end of register */
-	eor	v7.16b, v2.16b, v1.16b		/* encrypt partial input block */
-	bif	v2.16b, v7.16b, v22.16b		/* select plaintext */
-	tbx	v7.16b, {v6.16b}, v8.16b	/* insert output from previous iteration */
-	tbl	v2.16b, {v2.16b}, v9.16b	/* copy plaintext to start of v2 */
-	eor	v0.16b, v0.16b, v2.16b		/* fold plaintext into mac */
-
-	st1	{v7.16b}, [x0]			/* store output block */
-	cbz	x7, 0f
-
-SYM_INNER_LABEL(ce_aes_ccm_final, SYM_L_LOCAL)
-	ld1	{v1.16b}, [x7]			/* load 1st ctriv */
-
-	aes_encrypt	v0, v1, w4
-
-	/* final round key cancels out */
-	eor	v0.16b, v0.16b, v1.16b		/* en-/decrypt the mac */
-0:	st1	{v0.16b}, [x5]			/* store result */
-	ret
-SYM_FUNC_END(ce_aes_ccm_crypt_tail)
-
-	/*
-	 * void ce_aes_ccm_encrypt(u8 out[], u8 const in[], u32 cbytes,
-	 * 			   u8 const rk[], u32 rounds, u8 mac[],
-	 * 			   u8 ctr[], u8 const final_iv[]);
-	 * void ce_aes_ccm_decrypt(u8 out[], u8 const in[], u32 cbytes,
-	 * 			   u8 const rk[], u32 rounds, u8 mac[],
-	 * 			   u8 ctr[], u8 const final_iv[]);
-	 */
-SYM_FUNC_START(ce_aes_ccm_encrypt)
-	movi	v22.16b, #255
-	aes_ccm_do_crypt	1
-SYM_FUNC_END(ce_aes_ccm_encrypt)
-
-SYM_FUNC_START(ce_aes_ccm_decrypt)
-	movi	v22.16b, #0
-	aes_ccm_do_crypt	0
-SYM_FUNC_END(ce_aes_ccm_decrypt)
-
-	.section ".rodata", "a"
-	.align	6
-	.fill	15, 1, 0xff
-.Lpermute:
-	.byte	0x0, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7
-	.byte	0x8, 0x9, 0xa, 0xb, 0xc, 0xd, 0xe, 0xf
-	.fill	15, 1, 0xff
diff --git a/arch/arm64/crypto/aes-ce-ccm-glue.c b/arch/arm64/crypto/aes-ce-ccm-glue.c
deleted file mode 100644
index a304375ce724c..0000000000000
--- a/arch/arm64/crypto/aes-ce-ccm-glue.c
+++ /dev/null
@@ -1,324 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * aes-ce-ccm-glue.c - AES-CCM transform for ARMv8 with Crypto Extensions
- *
- * Copyright (C) 2013 - 2017 Linaro Ltd.
- * Copyright (C) 2024 Google LLC
- *
- * Author: Ard Biesheuvel <ardb@kernel.org>
- */
-
-#include <linux/unaligned.h>
-#include <crypto/aes.h>
-#include <crypto/scatterwalk.h>
-#include <crypto/internal/aead.h>
-#include <crypto/internal/skcipher.h>
-#include <linux/module.h>
-
-#include <asm/simd.h>
-
-MODULE_IMPORT_NS("CRYPTO_INTERNAL");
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
-asmlinkage void ce_aes_ccm_encrypt(u8 out[], u8 const in[], u32 cbytes,
-				   u32 const rk[], u32 rounds, u8 mac[],
-				   u8 ctr[], u8 const final_iv[]);
-
-asmlinkage void ce_aes_ccm_decrypt(u8 out[], u8 const in[], u32 cbytes,
-				   u32 const rk[], u32 rounds, u8 mac[],
-				   u8 ctr[], u8 const final_iv[]);
-
-static int ccm_setkey(struct crypto_aead *tfm, const u8 *in_key,
-		      unsigned int key_len)
-{
-	struct crypto_aes_ctx *ctx = crypto_aead_ctx(tfm);
-
-	return ce_aes_expandkey(ctx, in_key, key_len);
-}
-
-static int ccm_setauthsize(struct crypto_aead *tfm, unsigned int authsize)
-{
-	if ((authsize & 1) || authsize < 4)
-		return -EINVAL;
-	return 0;
-}
-
-static int ccm_init_mac(struct aead_request *req, u8 maciv[], u32 msglen)
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	__be32 *n = (__be32 *)&maciv[AES_BLOCK_SIZE - 8];
-	u32 l = req->iv[0] + 1;
-
-	/* verify that CCM dimension 'L' is set correctly in the IV */
-	if (l < 2 || l > 8)
-		return -EINVAL;
-
-	/* verify that msglen can in fact be represented in L bytes */
-	if (l < 4 && msglen >> (8 * l))
-		return -EOVERFLOW;
-
-	/*
-	 * Even if the CCM spec allows L values of up to 8, the Linux cryptoapi
-	 * uses a u32 type to represent msglen so the top 4 bytes are always 0.
-	 */
-	n[0] = 0;
-	n[1] = cpu_to_be32(msglen);
-
-	memcpy(maciv, req->iv, AES_BLOCK_SIZE - l);
-
-	/*
-	 * Meaning of byte 0 according to CCM spec (RFC 3610/NIST 800-38C)
-	 * - bits 0..2	: max # of bytes required to represent msglen, minus 1
-	 *                (already set by caller)
-	 * - bits 3..5	: size of auth tag (1 => 4 bytes, 2 => 6 bytes, etc)
-	 * - bit 6	: indicates presence of authenticate-only data
-	 */
-	maciv[0] |= (crypto_aead_authsize(aead) - 2) << 2;
-	if (req->assoclen)
-		maciv[0] |= 0x40;
-
-	memset(&req->iv[AES_BLOCK_SIZE - l], 0, l);
-	return 0;
-}
-
-static u32 ce_aes_ccm_auth_data(u8 mac[], u8 const in[], u32 abytes,
-				u32 macp, u32 const rk[], u32 rounds)
-{
-	int enc_after = (macp + abytes) % AES_BLOCK_SIZE;
-
-	do {
-		u32 blocks = abytes / AES_BLOCK_SIZE;
-
-		if (macp == AES_BLOCK_SIZE || (!macp && blocks > 0)) {
-			ce_aes_mac_update(in, rk, rounds, blocks, mac, macp,
-					  enc_after);
-			macp = enc_after ? 0 : AES_BLOCK_SIZE;
-			in += blocks * AES_BLOCK_SIZE;
-			abytes -= blocks * AES_BLOCK_SIZE;
-		} else {
-			u32 l = min(AES_BLOCK_SIZE - macp, abytes);
-
-			crypto_xor(&mac[macp], in, l);
-			in += l;
-			macp += l;
-			abytes -= l;
-		}
-	} while (abytes > 0);
-
-	return macp;
-}
-
-static void ccm_calculate_auth_mac(struct aead_request *req, u8 mac[])
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_aead_ctx(aead);
-	struct __packed { __be16 l; __be32 h; u16 len; } ltag;
-	struct scatter_walk walk;
-	u32 len = req->assoclen;
-	u32 macp = AES_BLOCK_SIZE;
-
-	/* prepend the AAD with a length tag */
-	if (len < 0xff00) {
-		ltag.l = cpu_to_be16(len);
-		ltag.len = 2;
-	} else  {
-		ltag.l = cpu_to_be16(0xfffe);
-		put_unaligned_be32(len, &ltag.h);
-		ltag.len = 6;
-	}
-
-	macp = ce_aes_ccm_auth_data(mac, (u8 *)&ltag, ltag.len, macp,
-				    ctx->key_enc, num_rounds(ctx));
-	scatterwalk_start(&walk, req->src);
-
-	do {
-		unsigned int n;
-
-		n = scatterwalk_next(&walk, len);
-		macp = ce_aes_ccm_auth_data(mac, walk.addr, n, macp,
-					    ctx->key_enc, num_rounds(ctx));
-		scatterwalk_done_src(&walk, n);
-		len -= n;
-	} while (len);
-}
-
-static int ccm_encrypt(struct aead_request *req)
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_aead_ctx(aead);
-	struct skcipher_walk walk;
-	u8 __aligned(8) mac[AES_BLOCK_SIZE];
-	u8 orig_iv[AES_BLOCK_SIZE];
-	u32 len = req->cryptlen;
-	int err;
-
-	err = ccm_init_mac(req, mac, len);
-	if (err)
-		return err;
-
-	/* preserve the original iv for the final round */
-	memcpy(orig_iv, req->iv, AES_BLOCK_SIZE);
-
-	err = skcipher_walk_aead_encrypt(&walk, req, false);
-	if (unlikely(err))
-		return err;
-
-	scoped_ksimd() {
-		if (req->assoclen)
-			ccm_calculate_auth_mac(req, mac);
-
-		do {
-			u32 tail = walk.nbytes % AES_BLOCK_SIZE;
-			const u8 *src = walk.src.virt.addr;
-			u8 *dst = walk.dst.virt.addr;
-			u8 buf[AES_BLOCK_SIZE];
-			u8 *final_iv = NULL;
-
-			if (walk.nbytes == walk.total) {
-				tail = 0;
-				final_iv = orig_iv;
-			}
-
-			if (unlikely(walk.nbytes < AES_BLOCK_SIZE))
-				src = dst = memcpy(&buf[sizeof(buf) - walk.nbytes],
-						   src, walk.nbytes);
-
-			ce_aes_ccm_encrypt(dst, src, walk.nbytes - tail,
-					   ctx->key_enc, num_rounds(ctx),
-					   mac, walk.iv, final_iv);
-
-			if (unlikely(walk.nbytes < AES_BLOCK_SIZE))
-				memcpy(walk.dst.virt.addr, dst, walk.nbytes);
-
-			if (walk.nbytes) {
-				err = skcipher_walk_done(&walk, tail);
-			}
-		} while (walk.nbytes);
-	}
-
-	if (unlikely(err))
-		return err;
-
-	/* copy authtag to end of dst */
-	scatterwalk_map_and_copy(mac, req->dst, req->assoclen + req->cryptlen,
-				 crypto_aead_authsize(aead), 1);
-
-	return 0;
-}
-
-static int ccm_decrypt(struct aead_request *req)
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_aead_ctx(aead);
-	unsigned int authsize = crypto_aead_authsize(aead);
-	struct skcipher_walk walk;
-	u8 __aligned(8) mac[AES_BLOCK_SIZE];
-	u8 orig_iv[AES_BLOCK_SIZE];
-	u32 len = req->cryptlen - authsize;
-	int err;
-
-	err = ccm_init_mac(req, mac, len);
-	if (err)
-		return err;
-
-	/* preserve the original iv for the final round */
-	memcpy(orig_iv, req->iv, AES_BLOCK_SIZE);
-
-	err = skcipher_walk_aead_decrypt(&walk, req, false);
-	if (unlikely(err))
-		return err;
-
-	scoped_ksimd() {
-		if (req->assoclen)
-			ccm_calculate_auth_mac(req, mac);
-
-		do {
-			u32 tail = walk.nbytes % AES_BLOCK_SIZE;
-			const u8 *src = walk.src.virt.addr;
-			u8 *dst = walk.dst.virt.addr;
-			u8 buf[AES_BLOCK_SIZE];
-			u8 *final_iv = NULL;
-
-			if (walk.nbytes == walk.total) {
-				tail = 0;
-				final_iv = orig_iv;
-			}
-
-			if (unlikely(walk.nbytes < AES_BLOCK_SIZE))
-				src = dst = memcpy(&buf[sizeof(buf) - walk.nbytes],
-						   src, walk.nbytes);
-
-			ce_aes_ccm_decrypt(dst, src, walk.nbytes - tail,
-					   ctx->key_enc, num_rounds(ctx),
-					   mac, walk.iv, final_iv);
-
-			if (unlikely(walk.nbytes < AES_BLOCK_SIZE))
-				memcpy(walk.dst.virt.addr, dst, walk.nbytes);
-
-			if (walk.nbytes) {
-				err = skcipher_walk_done(&walk, tail);
-			}
-		} while (walk.nbytes);
-	}
-
-	if (unlikely(err))
-		return err;
-
-	/* compare calculated auth tag with the stored one */
-	scatterwalk_map_and_copy(orig_iv, req->src,
-				 req->assoclen + req->cryptlen - authsize,
-				 authsize, 0);
-
-	if (crypto_memneq(mac, orig_iv, authsize))
-		return -EBADMSG;
-	return 0;
-}
-
-static struct aead_alg ccm_aes_alg = {
-	.base = {
-		.cra_name		= "ccm(aes)",
-		.cra_driver_name	= "ccm-aes-ce",
-		.cra_priority		= 300,
-		.cra_blocksize		= 1,
-		.cra_ctxsize		= sizeof(struct crypto_aes_ctx),
-		.cra_module		= THIS_MODULE,
-	},
-	.ivsize		= AES_BLOCK_SIZE,
-	.chunksize	= AES_BLOCK_SIZE,
-	.maxauthsize	= AES_BLOCK_SIZE,
-	.setkey		= ccm_setkey,
-	.setauthsize	= ccm_setauthsize,
-	.encrypt	= ccm_encrypt,
-	.decrypt	= ccm_decrypt,
-};
-
-static int __init aes_mod_init(void)
-{
-	if (!cpu_have_named_feature(AES))
-		return -ENODEV;
-	return crypto_register_aead(&ccm_aes_alg);
-}
-
-static void __exit aes_mod_exit(void)
-{
-	crypto_unregister_aead(&ccm_aes_alg);
-}
-
-module_init(aes_mod_init);
-module_exit(aes_mod_exit);
-
-MODULE_DESCRIPTION("Synchronous AES in CCM mode using ARMv8 Crypto Extensions");
-MODULE_AUTHOR("Ard Biesheuvel <ardb@kernel.org>");
-MODULE_LICENSE("GPL v2");
-MODULE_ALIAS_CRYPTO("ccm(aes)");
diff --git a/crypto/aes.c b/crypto/aes.c
index 5ca03c3ec9208..da6749e51ffed 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -1262,7 +1262,6 @@ static struct aead_alg aead_algs[] = {
 	 */
 #if IS_ENABLED(CONFIG_CRYPTO_CCM) && \
 	!(IS_ENABLED(CONFIG_ARM) || \
-	  IS_ENABLED(CONFIG_ARM64) || \
 	  IS_ENABLED(CONFIG_PPC) || \
 	  IS_ENABLED(CONFIG_S390))
 	{
@@ -1272,7 +1271,8 @@ static struct aead_alg aead_algs[] = {
 		 * 10 above ccm_base(ctr-aes-lib,cbcmac-aes-lib), which averages
 		 * ctr-aes-lib (500 or 110) and cbcmac-aes-lib (300).
 		 */
-		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 410 : 215,
 		.base.cra_blocksize = 1,
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index e4706b94ac210..763071ad2c8f8 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -195,13 +195,7 @@ static inline void aes_zeroize_ctx(struct crypto_aes_ctx *ctx)
  * implementations in arch/$(SRCARCH)/crypto/.  These exports will go away when
  * that code is migrated into lib/crypto/.
  */
-#ifdef CONFIG_ARM64
-int ce_aes_expandkey(struct crypto_aes_ctx *ctx, const u8 *in_key,
-		     unsigned int key_len);
-asmlinkage void ce_aes_mac_update(u8 const in[], u32 const rk[], int rounds,
-				  size_t blocks, u8 dg[], int enc_before,
-				  int enc_after);
-#elif defined(CONFIG_PPC)
+#ifdef CONFIG_PPC
 void ppc_expand_key_128(u32 *key_enc, const u8 *key);
 void ppc_expand_key_192(u32 *key_enc, const u8 *key);
 void ppc_expand_key_256(u32 *key_enc, const u8 *key);
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index 8fadfcbe70ccc..b269a9d6edc95 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -63,6 +63,9 @@ libaes-$(CONFIG_ARM64) += arm64/aes-cipher-core.o \
 			  arm64/aes-ce.o \
 			  arm64/aes-neon.o \
 			  arm64/aes-neonbs-core.o
+ifneq ($(CONFIG_CRYPTO_LIB_AES_CCM),)
+libaes-$(CONFIG_ARM64) += arm64/aes-ce-ccm.o
+endif
 
 ifeq ($(CONFIG_PPC),y)
 ifeq ($(CONFIG_SPE),y)
diff --git a/lib/crypto/arm64/aes-ce-ccm.S b/lib/crypto/arm64/aes-ce-ccm.S
new file mode 100644
index 0000000000000..a4cd8ad1404b1
--- /dev/null
+++ b/lib/crypto/arm64/aes-ce-ccm.S
@@ -0,0 +1,99 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * aes-ce-ccm.S - AES-CCM transform for ARMv8 with Crypto Extensions
+ *
+ * Copyright (C) 2013 - 2017 Linaro Ltd.
+ * Copyright (C) 2024 Google LLC
+ *
+ * Author: Ard Biesheuvel <ardb@kernel.org>
+ */
+
+#include <linux/linkage.h>
+#include <asm/assembler.h>
+
+	.text
+	.arch	armv8-a+crypto
+
+	.macro	load_round_keys, rk, nr, tmp
+	sub	w\tmp, \nr, #10
+	add	\tmp, \rk, w\tmp, sxtw #4
+	ld1	{v10.4s-v13.4s}, [\rk]
+	ld1	{v14.4s-v17.4s}, [\tmp], #64
+	ld1	{v18.4s-v21.4s}, [\tmp], #64
+	ld1	{v3.4s-v5.4s}, [\tmp]
+	.endm
+
+	.macro	dround, va, vb, vk
+	aese	\va\().16b, \vk\().16b
+	aesmc	\va\().16b, \va\().16b
+	aese	\vb\().16b, \vk\().16b
+	aesmc	\vb\().16b, \vb\().16b
+	.endm
+
+	.macro	aes_encrypt, va, vb, nr
+	tbz	\nr, #2, .L\@
+	dround	\va, \vb, v10
+	dround	\va, \vb, v11
+	tbz	\nr, #1, .L\@
+	dround	\va, \vb, v12
+	dround	\va, \vb, v13
+.L\@:	.irp	v, v14, v15, v16, v17, v18, v19, v20, v21, v3
+	dround	\va, \vb, \v
+	.endr
+	aese	\va\().16b, v4.16b
+	aese	\vb\().16b, v4.16b
+	.endm
+
+	.macro	aes_ccm_do_crypt,enc
+	load_round_keys	x3, w4, x10
+
+	ld1	{v0.16b}, [x5]			/* load mac */
+	ldr	x8, [x6, #8]			/* load lower ctr */
+	rev	x8, x8				/* keep swabbed ctr in reg */
+0:	/* outer loop */
+	ld1	{v1.8b}, [x6]			/* load upper ctr */
+	prfm	pldl1strm, [x1]
+	rev	x9, x8
+	add	x8, x8, #1
+	ins	v1.d[1], x9			/* no carry in lower ctr */
+
+	aes_encrypt	v0, v1, w4
+
+	ld1	{v2.16b}, [x1], #16		/* load next input block */
+	.if	\enc == 1
+	eor	v2.16b, v2.16b, v5.16b		/* final round enc+mac */
+	eor	v6.16b, v1.16b, v2.16b		/* xor with crypted ctr */
+	.else
+	eor	v2.16b, v2.16b, v1.16b		/* xor with crypted ctr */
+	eor	v6.16b, v2.16b, v5.16b		/* final round enc */
+	.endif
+	eor	v0.16b, v0.16b, v2.16b		/* xor mac with pt ^ rk[last] */
+	st1	{v6.16b}, [x0], #16		/* write output block */
+	subs	x2, x2, #1
+	bne	0b
+	rev	x8, x8
+	str	x8, [x6, #8]			/* store lsb end of ctr (BE) */
+	st1	{v0.16b}, [x5]			/* store mac */
+	ret
+	.endm
+
+	/*
+	 * void ce_aes_ccm_encrypt_blocks(u8 out[], const u8 in[],
+	 *				  size_t blocks, const u32 rk[],
+	 *				  int rounds, u8 mac[], u8 ctr[]);
+	 * void ce_aes_ccm_decrypt_blocks(u8 out[], const u8 in[],
+	 *				  size_t blocks, const u32 rk[],
+	 *				  int rounds, u8 mac[], u8 ctr[]);
+	 *
+	 * Requires blocks > 0.  mac holds an unencrypted block on entry and is
+	 * left unencrypted on exit.  ctr holds the first counter to use on
+	 * entry and is advanced to the next counter on exit, incrementing only
+	 * the low 64 bits.
+	 */
+SYM_FUNC_START(ce_aes_ccm_encrypt_blocks)
+	aes_ccm_do_crypt	1
+SYM_FUNC_END(ce_aes_ccm_encrypt_blocks)
+
+SYM_FUNC_START(ce_aes_ccm_decrypt_blocks)
+	aes_ccm_do_crypt	0
+SYM_FUNC_END(ce_aes_ccm_decrypt_blocks)
diff --git a/lib/crypto/arm64/aes.h b/lib/crypto/arm64/aes.h
index b1b654adf8f36..3ccd502307a7d 100644
--- a/lib/crypto/arm64/aes.h
+++ b/lib/crypto/arm64/aes.h
@@ -34,9 +34,6 @@ asmlinkage void __aes_ce_decrypt(const u32 inv_rk[], u8 out[AES_BLOCK_SIZE],
 asmlinkage u32 __aes_ce_sub(u32 l);
 asmlinkage void __aes_ce_invert(struct aes_block *out,
 				const struct aes_block *in);
-asmlinkage void neon_aes_mac_update(u8 const in[], u32 const rk[], int rounds,
-				    size_t blocks, u8 dg[], int enc_before,
-				    int enc_after);
 
 /*
  * Expand an AES key using the crypto extensions if supported and usable or
@@ -118,26 +115,6 @@ static void aes_preparekey_arch(union aes_enckey_arch *k,
 			    in_key, key_len, nrounds);
 }
 
-/*
- * This is here temporarily until the remaining AES mode implementations are
- * migrated from arch/arm64/crypto/ to lib/crypto/arm64/.
- */
-int ce_aes_expandkey(struct crypto_aes_ctx *ctx, const u8 *in_key,
-		     unsigned int key_len)
-{
-	if (aes_check_keylen(key_len) != 0)
-		return -EINVAL;
-	ctx->key_length = key_len;
-	aes_expandkey_arm64(ctx->key_enc, ctx->key_dec, in_key, key_len,
-			    6 + key_len / 4);
-	return 0;
-}
-EXPORT_SYMBOL(ce_aes_expandkey);
-
-#if IS_MODULE(CONFIG_CRYPTO_AES_ARM64_CE_CCM)
-EXPORT_SYMBOL_NS_GPL(ce_aes_mac_update, "CRYPTO_INTERNAL");
-#endif
-
 static void aes_encrypt_arch(const struct aes_enckey *key,
 			     u8 out[AES_BLOCK_SIZE],
 			     const u8 in[AES_BLOCK_SIZE])
@@ -165,6 +142,13 @@ static void aes_decrypt_arch(const struct aes_key *key,
 }
 
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC_MACS)
+asmlinkage void ce_aes_mac_update(const u8 in[], const u32 rk[], int rounds,
+				  size_t blocks, u8 dg[], int enc_before,
+				  int enc_after);
+asmlinkage void neon_aes_mac_update(const u8 in[], const u32 rk[], int rounds,
+				    size_t blocks, u8 dg[], int enc_before,
+				    int enc_after);
+
 #define aes_cbcmac_blocks_arch aes_cbcmac_blocks_arch
 static bool aes_cbcmac_blocks_arch(u8 h[AES_BLOCK_SIZE],
 				   const struct aes_enckey *key, const u8 *data,
@@ -763,6 +747,49 @@ static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_XTS */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CCM)
+asmlinkage void ce_aes_ccm_encrypt_blocks(u8 out[], const u8 in[],
+					  size_t blocks, const u32 rk[],
+					  int rounds, u8 mac[], u8 ctr[]);
+asmlinkage void ce_aes_ccm_decrypt_blocks(u8 out[], const u8 in[],
+					  size_t blocks, const u32 rk[],
+					  int rounds, u8 mac[], u8 ctr[]);
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_ccm_encrypt_update_arch aes_ccm_encrypt_update_arch
+static bool aes_ccm_encrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					u8 mac[AES_BLOCK_SIZE],
+					u8 ctr[AES_BLOCK_SIZE],
+					const struct aes_enckey *key)
+{
+	if (!static_branch_likely(&have_aes) || unlikely(!may_use_simd()))
+		return false;
+
+	scoped_ksimd()
+		ce_aes_ccm_encrypt_blocks(dst, src, len / AES_BLOCK_SIZE,
+					  key->k.rndkeys, key->nrounds, mac,
+					  ctr);
+	return true;
+}
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_ccm_decrypt_update_arch aes_ccm_decrypt_update_arch
+static bool aes_ccm_decrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					u8 mac[AES_BLOCK_SIZE],
+					u8 ctr[AES_BLOCK_SIZE],
+					const struct aes_enckey *key)
+{
+	if (!static_branch_likely(&have_aes) || unlikely(!may_use_simd()))
+		return false;
+
+	scoped_ksimd()
+		ce_aes_ccm_decrypt_blocks(dst, src, len / AES_BLOCK_SIZE,
+					  key->k.rndkeys, key->nrounds, mac,
+					  ctr);
+	return true;
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_CCM */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
-- 
2.98.0


