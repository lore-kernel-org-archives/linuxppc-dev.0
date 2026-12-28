Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B96606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7wT1/aA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSh42dXz3cdM;
	Tue, 29 Dec 2026 09:23:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496580;
	cv=none; b=mYsnHF46DhGaaHdoOA/YXjYU2WpO+VGR4plkBRm2lirRe5DSIqvTtEg76MmdpsSbOHGfAkxEwvIg528sJ8gxr8+Yc/mN8/Wy1yvOeNBhpzp30+/KynZNs+jn1yEKq5Sf5ipT6z//WBl1X0TsdOAgyf03gEXIAd74ECebJk7mUibQQlW7Kj7J4/G/HiLoI5u/3k2R+a2EnOh7aBHFm0Ch89EK9WEgiboRaOn7khg+kE8IwuMDX11XK68qFB6KuyWsRPWWronzTmuJR8BBRocfNuI1PMrLITDeq5Hd1td+P+LHVwxcJTJLwl7SgpBLNihhIw0XpRsJg4m5nF/vTvHbxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496580; c=relaxed/relaxed;
	bh=RkzSqTd5B9byJkaQClkRwhQf/u+r++d8VZKi6jwVSPI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hhTNvlYBaEKMSF1OJXgUW+ltgcs5WUcIIaqCvpduWnKGQFVHimAT6iYEyPDyaHhEkRoXUasr5+SzgDlCfVKocrfv3/m7lajsw2EUNIUY4muHNIFQVnZZGt2je0s9Af8b8y5P/tdYXzzKN39Isf6PbgLV00igMeAKuS8GDVYo+GPiTp8rpgNXbrr8ZzbtYTJFWlHgDoRE65oy7qZyjNqHkV5SrrgeWKSvqftRV6N7ioqVc/W7Avvv77iwywrrTwI8vdxpJHMUF2Afu5xO/8GiFXJzBqpWKIjA1JLA5N1zwH8ZHwPmdfRpA+xUHKXmYUVCzpBzmVX8pCKDCm0g9Dmp8A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7wT1/aA; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7wT1/aA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrSJ0Mcwz3c5W
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1DA3361276;
	Mon, 28 Dec 2026 22:22:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C5181F000DB;
	Mon, 28 Dec 2026 22:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496551;
	bh=RkzSqTd5B9byJkaQClkRwhQf/u+r++d8VZKi6jwVSPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F7wT1/aArKCJQKcqBPtVXwNyJm1ZEYOFCZ+uKkvn46gX0z1sZ/gHLYnQvw8c0Zgh4
	 /myBbZRjHXBZyDYQFDmKBHLHcioAf34bKm5j09OzJ0MmvhouiP1U4s23HALEte65O9
	 gD+VsjBhJQtbQK11Jsjr9f5341P/jiBSUocZa2hpGfkbqeI099x4TmAH/h5KGBeWDH
	 mUnDv5hiO5L8PPdyaos7bN4GvpZsBCbw3EKA+K6A1x/B0VpoCBPQEKbZIH12En1QFz
	 yFeyWaIu34UJqW+tEBAh9GzCLoQu7j2+DPJ5KEqhibAlmS5DZsw1pyPg2lD0XMHm02
	 81LGNM7i/1MIQ==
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
Subject: [PATCH 36/40] lib/crypto: powerpc/aes-xts: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:39 -0800
Message-ID: <20261228222145.1157409-37-ebiggers@kernel.org>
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

Replace the "xts-ppc-spe" and "p8_aes_xts" crypto_skcipher algorithms
with implementations of the AES-XTS library hooks.  This simplifies the
code and results in both the AES-XTS library and crypto_skcipher being
optimized rather than just crypto_skcipher.  It also fixes the
longstanding issue where these optimizations were disabled by default.

Make the POWER8 code process the input in 4 KiB chunks to limit
preemption-disabled latency.  (Previously it relied on skcipher_walk's
undocumented behavior of handing back at most PAGE_SIZE per step.)
Keep a single-call fast path for messages up to 4 KiB with flags == 0
(such as 512-byte or 4 KiB disk sectors) so the assembly encrypts the
initial tweak internally and skips writing back the next tweak.

This removes the last code in the vmx-crypto and aes-ppc-spe modules, so
remove them, their corresponding kconfig options (CRYPTO_DEV_VMX,
CRYPTO_DEV_VMX_ENCRYPT, CRYPTO_AES_PPC_SPE), and their defconfig
entries (retaining CRYPTO_XTS=m in powernv_defconfig and
ppc64_defconfig).  The equivalent code is now automatically part of the
libaes module when an in-kernel user needs the algorithms.  The
corresponding crypto_skcipher support is now provided
by the aes module, controlled by the pre-existing options CRYPTO_AES,
CRYPTO_XTS, CRYPTO_CTR, CRYPTO_CBC, and CRYPTO_ECB.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 MAINTAINERS                            |   4 +-
 arch/powerpc/configs/powernv_defconfig |   2 +-
 arch/powerpc/configs/ppc64_defconfig   |   2 +-
 arch/powerpc/crypto/Kconfig            |  39 ----
 arch/powerpc/crypto/Makefile           |   4 -
 arch/powerpc/crypto/aes-spe-glue.c     | 264 -------------------------
 arch/powerpc/crypto/aes_xts.c          | 166 ----------------
 arch/powerpc/crypto/aesp8-ppc.h        |   5 -
 arch/powerpc/crypto/vmx.c              |  31 ---
 crypto/aes.c                           |   1 +
 include/crypto/aes.h                   |  30 ---
 lib/crypto/powerpc/aes-spe.h           |  74 ++++++-
 lib/crypto/powerpc/aes.h               |  94 ++++++++-
 13 files changed, 158 insertions(+), 558 deletions(-)
 delete mode 100644 arch/powerpc/crypto/aes-spe-glue.c
 delete mode 100644 arch/powerpc/crypto/aes_xts.c
 delete mode 100644 arch/powerpc/crypto/aesp8-ppc.h
 delete mode 100644 arch/powerpc/crypto/vmx.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 4a989253e87cc..5ac0d430fe18b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12992,10 +12992,8 @@ L:	linux-crypto@vger.kernel.org
 S:	Supported
 F:	arch/powerpc/crypto/Kconfig
 F:	arch/powerpc/crypto/Makefile
-F:	arch/powerpc/crypto/aes_xts.c
-F:	arch/powerpc/crypto/aesp8-ppc.h
 F:	arch/powerpc/crypto/ppc-xlate.pl
-F:	arch/powerpc/crypto/vmx.c
+F:	lib/crypto/powerpc/aes.h
 F:	lib/crypto/powerpc/aesp8-ppc.pl
 F:	lib/crypto/powerpc/gf128hash.h
 F:	lib/crypto/powerpc/ghashp8-ppc.pl
diff --git a/arch/powerpc/configs/powernv_defconfig b/arch/powerpc/configs/powernv_defconfig
index 2b9b46704180f..213b5b75798cd 100644
--- a/arch/powerpc/configs/powernv_defconfig
+++ b/arch/powerpc/configs/powernv_defconfig
@@ -324,9 +324,9 @@ CONFIG_CRYPTO_KHAZAD=m
 CONFIG_CRYPTO_SERPENT=m
 CONFIG_CRYPTO_TEA=m
 CONFIG_CRYPTO_TWOFISH=m
+CONFIG_CRYPTO_XTS=m
 CONFIG_CRYPTO_LZO=m
 CONFIG_CRYPTO_DEV_NX=y
-CONFIG_CRYPTO_DEV_VMX=y
 CONFIG_VIRTUALIZATION=y
 CONFIG_KVM_BOOK3S_64=m
 CONFIG_KVM_BOOK3S_64_HV=m
diff --git a/arch/powerpc/configs/ppc64_defconfig b/arch/powerpc/configs/ppc64_defconfig
index 02e788b3f22e6..4d17e55f0ef3a 100644
--- a/arch/powerpc/configs/ppc64_defconfig
+++ b/arch/powerpc/configs/ppc64_defconfig
@@ -376,13 +376,13 @@ CONFIG_CRYPTO_BLOWFISH=m
 CONFIG_CRYPTO_CAST6=m
 CONFIG_CRYPTO_SERPENT=m
 CONFIG_CRYPTO_TWOFISH=m
+CONFIG_CRYPTO_XTS=m
 CONFIG_CRYPTO_SHA256=y
 CONFIG_CRYPTO_WP512=m
 CONFIG_CRYPTO_LZO=m
 CONFIG_CRYPTO_AES_GCM_P10=m
 CONFIG_CRYPTO_DEV_NX=y
 CONFIG_CRYPTO_DEV_NX_ENCRYPT=m
-CONFIG_CRYPTO_DEV_VMX=y
 CONFIG_SYSTEM_TRUSTED_KEYRING=y
 CONFIG_SYSTEM_BLACKLIST_KEYRING=y
 CONFIG_PRINTK_TIME=y
diff --git a/arch/powerpc/crypto/Kconfig b/arch/powerpc/crypto/Kconfig
index b1aab9b50daf2..5246dd7c12e38 100644
--- a/arch/powerpc/crypto/Kconfig
+++ b/arch/powerpc/crypto/Kconfig
@@ -2,28 +2,6 @@
 
 menu "Accelerated Cryptographic Algorithms for CPU (powerpc)"
 
-config CRYPTO_AES_PPC_SPE
-	tristate "Ciphers: AES, modes: ECB/CBC/CTR/XTS (SPE)"
-	depends on SPE
-	select CRYPTO_LIB_AES
-	select CRYPTO_SKCIPHER
-	help
-	  Length-preserving ciphers: AES with ECB, CBC, CTR, and XTS modes
-
-	  Architecture: powerpc using:
-	  - SPE (Signal Processing Engine) extensions
-
-	  SPE is available for:
-	  - Processor Type: Freescale 8500
-	  - CPU selection: e500 (8540)
-
-	  This module should only be used for low power (router) devices
-	  without hardware AES acceleration (e.g. caam crypto). It reduces the
-	  size of the AES tables from 16KB to 8KB + 256 bytes and mitigates
-	  timining attacks. Nevertheless it might be not as secure as other
-	  architecture specific assembler implementations that work on 1KB
-	  tables or 256 bytes S-boxes.
-
 config CRYPTO_AES_GCM_P10
 	tristate "Stitched AES/GCM acceleration support on P10 or later CPU (PPC)"
 	depends on PPC64 && CPU_LITTLE_ENDIAN && VSX
@@ -43,21 +21,4 @@ config CRYPTO_AES_GCM_P10
 	  Support for cryptographic acceleration instructions on Power10 or
 	  later CPU. This module supports stitched acceleration for AES/GCM.
 
-config CRYPTO_DEV_VMX
-        bool "Support for VMX cryptographic acceleration instructions"
-        depends on PPC64 && VSX
-        help
-          Support for VMX cryptographic acceleration instructions.
-
-config CRYPTO_DEV_VMX_ENCRYPT
-	tristate "Encryption acceleration support on P8 CPU"
-	depends on CRYPTO_DEV_VMX
-	select CRYPTO_AES
-	select CRYPTO_XTS
-	default m
-	help
-	  Support for VMX cryptographic acceleration instructions on Power8 CPU.
-	  This module supports acceleration for AES in hardware. If you choose
-	  'M' here, this module will be called vmx-crypto.
-
 endmenu
diff --git a/arch/powerpc/crypto/Makefile b/arch/powerpc/crypto/Makefile
index 8c2683b34c401..4640b54331c91 100644
--- a/arch/powerpc/crypto/Makefile
+++ b/arch/powerpc/crypto/Makefile
@@ -5,13 +5,9 @@
 # Arch-specific CryptoAPI modules.
 #
 
-obj-$(CONFIG_CRYPTO_AES_PPC_SPE) += aes-ppc-spe.o
 obj-$(CONFIG_CRYPTO_AES_GCM_P10) += aes-gcm-p10-crypto.o
-obj-$(CONFIG_CRYPTO_DEV_VMX_ENCRYPT) += vmx-crypto.o
 
-aes-ppc-spe-y := aes-spe-glue.o
 aes-gcm-p10-crypto-y := aes-gcm-p10-glue.o aes-gcm-p10.o ghashp10-ppc.o aesp10-ppc.o
-vmx-crypto-objs := vmx.o aes_xts.o
 
 ifeq ($(CONFIG_CPU_LITTLE_ENDIAN),y)
 override flavour := linux-ppc64le
diff --git a/arch/powerpc/crypto/aes-spe-glue.c b/arch/powerpc/crypto/aes-spe-glue.c
deleted file mode 100644
index 4459132364472..0000000000000
--- a/arch/powerpc/crypto/aes-spe-glue.c
+++ /dev/null
@@ -1,264 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * Glue code for AES implementation for SPE instructions (PPC)
- *
- * Based on generic implementation. The assembler module takes care
- * about the SPE registers so it can run from interrupt context.
- *
- * Copyright (c) 2015 Markus Stockhausen <stockhausen@collogia.de>
- */
-
-#include <crypto/aes.h>
-#include <linux/minmax.h>
-#include <linux/module.h>
-#include <linux/init.h>
-#include <linux/types.h>
-#include <linux/errno.h>
-#include <linux/crypto.h>
-#include <asm/byteorder.h>
-#include <asm/switch_to.h>
-#include <crypto/algapi.h>
-#include <crypto/internal/skcipher.h>
-#include <crypto/xts.h>
-#include <crypto/gf128mul.h>
-#include <crypto/scatterwalk.h>
-
-/*
- * MAX_BYTES defines the number of bytes that are allowed to be processed
- * between preempt_disable() and preempt_enable(). e500 cores can issue two
- * instructions per clock cycle using one 32/64 bit unit (SU1) and one 32
- * bit unit (SU2). One of these can be a memory access that is executed via
- * a single load and store unit (LSU). XTS-AES-256 takes ~780 operations per
- * 16 byte block or 25 cycles per byte. Thus 768 bytes of input data
- * will need an estimated maximum of 20,000 cycles. Headroom for cache misses
- * included. Even with the low end model clocked at 667 MHz this equals to a
- * critical time window of less than 30us. The value has been chosen to
- * process a 512 byte disk block in one or a large 1400 bytes IPsec network
- * packet in two runs.
- *
- */
-#define MAX_BYTES 768
-
-struct ppc_xts_ctx {
-	u32 key_enc[AES_MAX_KEYLENGTH_U32];
-	u32 key_dec[AES_MAX_KEYLENGTH_U32];
-	u32 key_twk[AES_MAX_KEYLENGTH_U32];
-	u32 rounds;
-};
-
-static void spe_begin(void)
-{
-	/* disable preemption and save users SPE registers if required */
-	preempt_disable();
-	enable_kernel_spe();
-}
-
-static void spe_end(void)
-{
-	disable_kernel_spe();
-	/* reenable preemption */
-	preempt_enable();
-}
-
-static int ppc_xts_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
-		   unsigned int key_len)
-{
-	struct ppc_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err;
-
-	err = xts_verify_key(tfm, in_key, key_len);
-	if (err)
-		return err;
-
-	key_len >>= 1;
-
-	switch (key_len) {
-	case AES_KEYSIZE_128:
-		ctx->rounds = 4;
-		ppc_expand_key_128(ctx->key_enc, in_key);
-		ppc_expand_key_128(ctx->key_twk, in_key + AES_KEYSIZE_128);
-		break;
-	case AES_KEYSIZE_192:
-		ctx->rounds = 5;
-		ppc_expand_key_192(ctx->key_enc, in_key);
-		ppc_expand_key_192(ctx->key_twk, in_key + AES_KEYSIZE_192);
-		break;
-	case AES_KEYSIZE_256:
-		ctx->rounds = 6;
-		ppc_expand_key_256(ctx->key_enc, in_key);
-		ppc_expand_key_256(ctx->key_twk, in_key + AES_KEYSIZE_256);
-		break;
-	default:
-		return -EINVAL;
-	}
-
-	ppc_generate_decrypt_key(ctx->key_dec, ctx->key_enc, key_len);
-
-	return 0;
-}
-
-static int ppc_xts_crypt(struct skcipher_request *req, bool enc)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct ppc_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int nbytes;
-	int err;
-	u32 *twk;
-
-	err = skcipher_walk_virt(&walk, req, false);
-	twk = ctx->key_twk;
-
-	while ((nbytes = walk.nbytes) != 0) {
-		nbytes = min(nbytes, MAX_BYTES);
-		nbytes = round_down(nbytes, AES_BLOCK_SIZE);
-
-		spe_begin();
-		if (enc)
-			ppc_encrypt_xts(walk.dst.virt.addr, walk.src.virt.addr,
-					ctx->key_enc, ctx->rounds, nbytes,
-					walk.iv, twk);
-		else
-			ppc_decrypt_xts(walk.dst.virt.addr, walk.src.virt.addr,
-					ctx->key_dec, ctx->rounds, nbytes,
-					walk.iv, twk);
-		spe_end();
-
-		twk = NULL;
-		err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
-	}
-
-	return err;
-}
-
-static int ppc_xts_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct ppc_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int tail = req->cryptlen % AES_BLOCK_SIZE;
-	int offset = req->cryptlen - tail - AES_BLOCK_SIZE;
-	struct skcipher_request subreq;
-	u8 b[2][AES_BLOCK_SIZE];
-	int err;
-
-	if (req->cryptlen < AES_BLOCK_SIZE)
-		return -EINVAL;
-
-	if (tail) {
-		subreq = *req;
-		skcipher_request_set_crypt(&subreq, req->src, req->dst,
-					   req->cryptlen - tail, req->iv);
-		req = &subreq;
-	}
-
-	err = ppc_xts_crypt(req, true);
-	if (err || !tail)
-		return err;
-
-	scatterwalk_map_and_copy(b[0], req->dst, offset, AES_BLOCK_SIZE, 0);
-	memcpy(b[1], b[0], tail);
-	scatterwalk_map_and_copy(b[0], req->src, offset + AES_BLOCK_SIZE, tail, 0);
-
-	spe_begin();
-	ppc_encrypt_xts(b[0], b[0], ctx->key_enc, ctx->rounds, AES_BLOCK_SIZE,
-			req->iv, NULL);
-	spe_end();
-
-	scatterwalk_map_and_copy(b[0], req->dst, offset, AES_BLOCK_SIZE + tail, 1);
-
-	return 0;
-}
-
-static int ppc_xts_decrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct ppc_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int tail = req->cryptlen % AES_BLOCK_SIZE;
-	int offset = req->cryptlen - tail - AES_BLOCK_SIZE;
-	struct skcipher_request subreq;
-	u8 b[3][AES_BLOCK_SIZE];
-	le128 twk;
-	int err;
-
-	if (req->cryptlen < AES_BLOCK_SIZE)
-		return -EINVAL;
-
-	if (tail) {
-		subreq = *req;
-		skcipher_request_set_crypt(&subreq, req->src, req->dst,
-					   offset, req->iv);
-		req = &subreq;
-	}
-
-	err = ppc_xts_crypt(req, false);
-	if (err || !tail)
-		return err;
-
-	scatterwalk_map_and_copy(b[1], req->src, offset, AES_BLOCK_SIZE + tail, 0);
-
-	spe_begin();
-	if (!offset)
-		ppc_encrypt_ecb(req->iv, req->iv, ctx->key_twk, ctx->rounds,
-				AES_BLOCK_SIZE);
-
-	gf128mul_x_ble(&twk, (le128 *)req->iv);
-
-	ppc_decrypt_xts(b[1], b[1], ctx->key_dec, ctx->rounds, AES_BLOCK_SIZE,
-			(u8 *)&twk, NULL);
-	memcpy(b[0], b[2], tail);
-	memcpy(b[0] + tail, b[1] + tail, AES_BLOCK_SIZE - tail);
-	ppc_decrypt_xts(b[0], b[0], ctx->key_dec, ctx->rounds, AES_BLOCK_SIZE,
-			req->iv, NULL);
-	spe_end();
-
-	scatterwalk_map_and_copy(b[0], req->dst, offset, AES_BLOCK_SIZE + tail, 1);
-
-	return 0;
-}
-
-/*
- * Algorithm definitions. Disabling alignment (cra_alignmask=0) was chosen
- * because the e500 platform can handle unaligned reads/writes very efficiently.
- * This improves IPsec thoughput by another few percent. Additionally we assume
- * that AES context is always aligned to at least 8 bytes because it is created
- * with kmalloc() in the crypto infrastructure
- */
-
-static struct skcipher_alg aes_skcipher_algs[] = {
-	{
-		.base.cra_name		=	"xts(aes)",
-		.base.cra_driver_name	=	"xts-ppc-spe",
-		.base.cra_priority	=	300,
-		.base.cra_blocksize	=	AES_BLOCK_SIZE,
-		.base.cra_ctxsize	=	sizeof(struct ppc_xts_ctx),
-		.base.cra_module	=	THIS_MODULE,
-		.min_keysize		=	AES_MIN_KEY_SIZE * 2,
-		.max_keysize		=	AES_MAX_KEY_SIZE * 2,
-		.ivsize			=	AES_BLOCK_SIZE,
-		.setkey			=	ppc_xts_setkey,
-		.encrypt		=	ppc_xts_encrypt,
-		.decrypt		=	ppc_xts_decrypt,
-	}
-};
-
-static int __init ppc_aes_mod_init(void)
-{
-	return crypto_register_skciphers(aes_skcipher_algs,
-					 ARRAY_SIZE(aes_skcipher_algs));
-}
-
-static void __exit ppc_aes_mod_fini(void)
-{
-	crypto_unregister_skciphers(aes_skcipher_algs,
-				    ARRAY_SIZE(aes_skcipher_algs));
-}
-
-module_init(ppc_aes_mod_init);
-module_exit(ppc_aes_mod_fini);
-
-MODULE_LICENSE("GPL");
-MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS, SPE optimized");
-
-MODULE_ALIAS_CRYPTO("aes");
-MODULE_ALIAS_CRYPTO("xts(aes)");
-MODULE_ALIAS_CRYPTO("aes-ppc-spe");
diff --git a/arch/powerpc/crypto/aes_xts.c b/arch/powerpc/crypto/aes_xts.c
deleted file mode 100644
index b4c760e465ea0..0000000000000
--- a/arch/powerpc/crypto/aes_xts.c
+++ /dev/null
@@ -1,166 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * AES XTS routines supporting VMX In-core instructions on Power 8
- *
- * Copyright (C) 2015 International Business Machines Inc.
- *
- * Author: Leonidas S. Barbosa <leosilva@linux.vnet.ibm.com>
- */
-
-#include <asm/simd.h>
-#include <asm/switch_to.h>
-#include <crypto/aes.h>
-#include <crypto/internal/simd.h>
-#include <crypto/internal/skcipher.h>
-#include <crypto/xts.h>
-#include <linux/err.h>
-#include <linux/kernel.h>
-#include <linux/module.h>
-#include <linux/uaccess.h>
-
-#include "aesp8-ppc.h"
-
-struct p8_aes_xts_ctx {
-	struct crypto_skcipher *fallback;
-	struct p8_aes_key enc_key;
-	struct p8_aes_key dec_key;
-	struct p8_aes_key tweak_key;
-};
-
-static int p8_aes_xts_init(struct crypto_skcipher *tfm)
-{
-	struct p8_aes_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct crypto_skcipher *fallback;
-
-	fallback = crypto_alloc_skcipher("xts(aes)", 0,
-					 CRYPTO_ALG_NEED_FALLBACK |
-					 CRYPTO_ALG_ASYNC);
-	if (IS_ERR(fallback)) {
-		pr_err("Failed to allocate xts(aes) fallback: %ld\n",
-		       PTR_ERR(fallback));
-		return PTR_ERR(fallback);
-	}
-
-	crypto_skcipher_set_reqsize(tfm, sizeof(struct skcipher_request) +
-				    crypto_skcipher_reqsize(fallback));
-	ctx->fallback = fallback;
-	return 0;
-}
-
-static void p8_aes_xts_exit(struct crypto_skcipher *tfm)
-{
-	struct p8_aes_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-
-	crypto_free_skcipher(ctx->fallback);
-}
-
-static int p8_aes_xts_setkey(struct crypto_skcipher *tfm, const u8 *key,
-			     unsigned int keylen)
-{
-	struct p8_aes_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int ret;
-
-	ret = xts_verify_key(tfm, key, keylen);
-	if (ret)
-		return ret;
-
-	preempt_disable();
-	pagefault_disable();
-	enable_kernel_vsx();
-	ret = aes_p8_set_encrypt_key(key + keylen/2, (keylen/2) * 8, &ctx->tweak_key);
-	ret |= aes_p8_set_encrypt_key(key, (keylen/2) * 8, &ctx->enc_key);
-	ret |= aes_p8_set_decrypt_key(key, (keylen/2) * 8, &ctx->dec_key);
-	disable_kernel_vsx();
-	pagefault_enable();
-	preempt_enable();
-
-	ret |= crypto_skcipher_setkey(ctx->fallback, key, keylen);
-
-	return ret ? -EINVAL : 0;
-}
-
-static int p8_aes_xts_crypt(struct skcipher_request *req, int enc)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	const struct p8_aes_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int nbytes;
-	u8 tweak[AES_BLOCK_SIZE];
-	int ret;
-
-	if (req->cryptlen < AES_BLOCK_SIZE)
-		return -EINVAL;
-
-	if (!crypto_simd_usable() || (req->cryptlen % XTS_BLOCK_SIZE) != 0) {
-		struct skcipher_request *subreq = skcipher_request_ctx(req);
-
-		*subreq = *req;
-		skcipher_request_set_tfm(subreq, ctx->fallback);
-		return enc ? crypto_skcipher_encrypt(subreq) :
-			     crypto_skcipher_decrypt(subreq);
-	}
-
-	ret = skcipher_walk_virt(&walk, req, false);
-	if (ret)
-		return ret;
-
-	preempt_disable();
-	pagefault_disable();
-	enable_kernel_vsx();
-
-	aes_p8_encrypt(walk.iv, tweak, &ctx->tweak_key);
-
-	disable_kernel_vsx();
-	pagefault_enable();
-	preempt_enable();
-
-	while ((nbytes = walk.nbytes) != 0) {
-		preempt_disable();
-		pagefault_disable();
-		enable_kernel_vsx();
-		if (enc)
-			aes_p8_xts_encrypt(walk.src.virt.addr,
-					   walk.dst.virt.addr,
-					   round_down(nbytes, AES_BLOCK_SIZE),
-					   &ctx->enc_key, NULL, tweak);
-		else
-			aes_p8_xts_decrypt(walk.src.virt.addr,
-					   walk.dst.virt.addr,
-					   round_down(nbytes, AES_BLOCK_SIZE),
-					   &ctx->dec_key, NULL, tweak);
-		disable_kernel_vsx();
-		pagefault_enable();
-		preempt_enable();
-
-		ret = skcipher_walk_done(&walk, nbytes % AES_BLOCK_SIZE);
-	}
-	return ret;
-}
-
-static int p8_aes_xts_encrypt(struct skcipher_request *req)
-{
-	return p8_aes_xts_crypt(req, 1);
-}
-
-static int p8_aes_xts_decrypt(struct skcipher_request *req)
-{
-	return p8_aes_xts_crypt(req, 0);
-}
-
-struct skcipher_alg p8_aes_xts_alg = {
-	.base.cra_name = "xts(aes)",
-	.base.cra_driver_name = "p8_aes_xts",
-	.base.cra_module = THIS_MODULE,
-	.base.cra_priority = 2000,
-	.base.cra_flags = CRYPTO_ALG_NEED_FALLBACK,
-	.base.cra_blocksize = AES_BLOCK_SIZE,
-	.base.cra_ctxsize = sizeof(struct p8_aes_xts_ctx),
-	.setkey = p8_aes_xts_setkey,
-	.encrypt = p8_aes_xts_encrypt,
-	.decrypt = p8_aes_xts_decrypt,
-	.init = p8_aes_xts_init,
-	.exit = p8_aes_xts_exit,
-	.min_keysize = 2 * AES_MIN_KEY_SIZE,
-	.max_keysize = 2 * AES_MAX_KEY_SIZE,
-	.ivsize = AES_BLOCK_SIZE,
-};
diff --git a/arch/powerpc/crypto/aesp8-ppc.h b/arch/powerpc/crypto/aesp8-ppc.h
deleted file mode 100644
index 3e02724d988f3..0000000000000
--- a/arch/powerpc/crypto/aesp8-ppc.h
+++ /dev/null
@@ -1,5 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#include <linux/types.h>
-#include <crypto/aes.h>
-
-extern struct skcipher_alg p8_aes_xts_alg;
diff --git a/arch/powerpc/crypto/vmx.c b/arch/powerpc/crypto/vmx.c
deleted file mode 100644
index 1d3c2cbe28f1b..0000000000000
--- a/arch/powerpc/crypto/vmx.c
+++ /dev/null
@@ -1,31 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Routines supporting VMX instructions on the Power 8
- *
- * Copyright (C) 2015 International Business Machines Inc.
- *
- * Author: Marcelo Henrique Cerri <mhcerri@br.ibm.com>
- */
-
-#include <linux/module.h>
-#include <linux/cpufeature.h>
-#include <crypto/internal/skcipher.h>
-
-#include "aesp8-ppc.h"
-
-static int __init p8_init(void)
-{
-	return crypto_register_skcipher(&p8_aes_xts_alg);
-}
-
-static void __exit p8_exit(void)
-{
-	crypto_unregister_skcipher(&p8_aes_xts_alg);
-}
-
-module_cpu_feature_match(PPC_MODULE_FEATURE_VEC_CRYPTO, p8_init);
-module_exit(p8_exit);
-
-MODULE_AUTHOR("Marcelo Cerri <mhcerri@br.ibm.com>");
-MODULE_DESCRIPTION("IBM VMX cryptographic acceleration instructions support on Power 8");
-MODULE_LICENSE("GPL");
diff --git a/crypto/aes.c b/crypto/aes.c
index e7f84c0fe2f8f..9812f329d8cbf 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -741,6 +741,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		/* 10 above xts(ecb-aes-lib) */
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_PPC) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 701fe0095f632..530264456106d 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -190,36 +190,6 @@ static inline void aes_zeroize_ctx(struct crypto_aes_ctx *ctx)
 	memzero_explicit(ctx, sizeof(*ctx));
 }
 
-/*
- * The following functions are temporarily exported for use by the AES mode
- * implementations in arch/$(SRCARCH)/crypto/.  These exports will go away when
- * that code is migrated into lib/crypto/.
- */
-#ifdef CONFIG_PPC
-void ppc_expand_key_128(u32 *key_enc, const u8 *key);
-void ppc_expand_key_192(u32 *key_enc, const u8 *key);
-void ppc_expand_key_256(u32 *key_enc, const u8 *key);
-void ppc_generate_decrypt_key(u32 *key_dec, u32 *key_enc, unsigned int key_len);
-void ppc_encrypt_ecb(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds,
-		     u32 bytes);
-void ppc_encrypt_xts(u8 *out, const u8 *in, u32 *key_enc, u32 rounds, u32 bytes,
-		     u8 *iv, u32 *key_twk);
-void ppc_decrypt_xts(u8 *out, const u8 *in, u32 *key_dec, u32 rounds, u32 bytes,
-		     u8 *iv, u32 *key_twk);
-int aes_p8_set_encrypt_key(const u8 *userKey, const int bits,
-			   struct p8_aes_key *key);
-int aes_p8_set_decrypt_key(const u8 *userKey, const int bits,
-			   struct p8_aes_key *key);
-void aes_p8_encrypt(const u8 *in, u8 *out, const struct p8_aes_key *key);
-void aes_p8_decrypt(const u8 *in, u8 *out, const struct p8_aes_key *key);
-void aes_p8_xts_encrypt(const u8 *in, u8 *out, size_t len,
-			const struct p8_aes_key *key1,
-			const struct p8_aes_key *key2, u8 *iv);
-void aes_p8_xts_decrypt(const u8 *in, u8 *out, size_t len,
-			const struct p8_aes_key *key1,
-			const struct p8_aes_key *key2, u8 *iv);
-#endif
-
 /**
  * aes_preparekey() - Prepare an AES key for encryption and decryption
  * @key: (output) The key structure to initialize
diff --git a/lib/crypto/powerpc/aes-spe.h b/lib/crypto/powerpc/aes-spe.h
index 001fee279857a..5060091af9e4e 100644
--- a/lib/crypto/powerpc/aes-spe.h
+++ b/lib/crypto/powerpc/aes-spe.h
@@ -22,14 +22,11 @@
 #define SPE_AES_MAX_BYTES 768
 static_assert(SPE_AES_MAX_BYTES % AES_BLOCK_SIZE == 0);
 
-EXPORT_SYMBOL_GPL(ppc_expand_key_128);
-EXPORT_SYMBOL_GPL(ppc_expand_key_192);
-EXPORT_SYMBOL_GPL(ppc_expand_key_256);
-EXPORT_SYMBOL_GPL(ppc_generate_decrypt_key);
-EXPORT_SYMBOL_GPL(ppc_encrypt_ecb);
-EXPORT_SYMBOL_GPL(ppc_encrypt_xts);
-EXPORT_SYMBOL_GPL(ppc_decrypt_xts);
-
+void ppc_expand_key_128(u32 *key_enc, const u8 *key);
+void ppc_expand_key_192(u32 *key_enc, const u8 *key);
+void ppc_expand_key_256(u32 *key_enc, const u8 *key);
+void ppc_generate_decrypt_key(u32 *key_dec, const u32 *key_enc,
+			      unsigned int key_len);
 void ppc_encrypt_aes(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds);
 void ppc_decrypt_aes(u8 *out, const u8 *in, const u32 *key_dec, u32 rounds);
 
@@ -81,6 +78,8 @@ static void aes_decrypt_arch(const struct aes_key *key, u8 out[AES_BLOCK_SIZE],
 }
 
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB)
+void ppc_encrypt_ecb(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds,
+		     u32 bytes);
 void ppc_decrypt_ecb(u8 *out, const u8 *in, const u32 *key_dec, u32 rounds,
 		     u32 bytes);
 
@@ -203,3 +202,62 @@ static bool aes_ctr_arch(u8 *dst, const u8 *src, size_t len,
 	return true;
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CTR */
+
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
+void ppc_encrypt_xts(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds,
+		     u32 bytes, u8 *iv, const u32 *key_twk);
+void ppc_decrypt_xts(u8 *out, const u8 *in, const u32 *key_dec, u32 rounds,
+		     u32 bytes, u8 *iv, const u32 *key_twk);
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_xts_encrypt_arch aes_xts_encrypt_arch
+static bool aes_xts_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 tweak[AES_BLOCK_SIZE],
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
+{
+	const u32 rounds = key->main_key.nrounds / 2 - 1;
+	const u32 *key_twk =
+		(flags & AES_XTS_CONT) ? NULL : key->tweak_key.k.spe_enc_key;
+
+	do {
+		u32 bytes = min(len, SPE_AES_MAX_BYTES);
+
+		spe_begin();
+		ppc_encrypt_xts(dst, src, key->main_key.k.spe_enc_key, rounds,
+				bytes, tweak, key_twk);
+		spe_end();
+		key_twk = NULL;
+		dst += bytes;
+		src += bytes;
+		len -= bytes;
+	} while (len);
+	return true;
+}
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_xts_decrypt_arch aes_xts_decrypt_arch
+static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 tweak[AES_BLOCK_SIZE],
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
+{
+	const u32 rounds = key->main_key.nrounds / 2 - 1;
+	const u32 *key_twk =
+		(flags & AES_XTS_CONT) ? NULL : key->tweak_key.k.spe_enc_key;
+
+	do {
+		u32 bytes = min(len, SPE_AES_MAX_BYTES);
+
+		spe_begin();
+		ppc_decrypt_xts(dst, src, key->main_key.inv_k.spe_dec_key,
+				rounds, bytes, tweak, key_twk);
+		spe_end();
+		key_twk = NULL;
+		dst += bytes;
+		src += bytes;
+		len -= bytes;
+	} while (len);
+	return true;
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_XTS */
diff --git a/lib/crypto/powerpc/aes.h b/lib/crypto/powerpc/aes.h
index b2d0070835489..200985fe17414 100644
--- a/lib/crypto/powerpc/aes.h
+++ b/lib/crypto/powerpc/aes.h
@@ -19,12 +19,12 @@
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_vec_crypto);
 
-EXPORT_SYMBOL_GPL(aes_p8_set_encrypt_key);
-EXPORT_SYMBOL_GPL(aes_p8_set_decrypt_key);
-EXPORT_SYMBOL_GPL(aes_p8_encrypt);
-EXPORT_SYMBOL_GPL(aes_p8_decrypt);
-EXPORT_SYMBOL_GPL(aes_p8_xts_encrypt);
-EXPORT_SYMBOL_GPL(aes_p8_xts_decrypt);
+int aes_p8_set_encrypt_key(const u8 *userKey, const int bits,
+			   struct p8_aes_key *key);
+int aes_p8_set_decrypt_key(const u8 *userKey, const int bits,
+			   struct p8_aes_key *key);
+void aes_p8_encrypt(const u8 *in, u8 *out, const struct p8_aes_key *key);
+void aes_p8_decrypt(const u8 *in, u8 *out, const struct p8_aes_key *key);
 
 static void vsx_begin(void)
 {
@@ -272,6 +272,88 @@ static bool aes_ctr_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CTR */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
+void aes_p8_xts_encrypt(const u8 *in, u8 *out, size_t len,
+			const struct p8_aes_key *key1,
+			const struct p8_aes_key *key2, u8 *iv);
+void aes_p8_xts_decrypt(const u8 *in, u8 *out, size_t len,
+			const struct p8_aes_key *key1,
+			const struct p8_aes_key *key2, u8 *iv);
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+static bool aes_p8_xts_crypt(u8 *dst, const u8 *src, size_t len,
+			     u8 tweak[AES_BLOCK_SIZE],
+			     const struct p8_aes_key *main_key,
+			     const struct p8_aes_key *tweak_key,
+			     unsigned int flags, bool enc)
+{
+	if (!aes_p8_usable(main_key) || unlikely(!is_vsx_format(tweak_key)))
+		return false;
+
+	/*
+	 * Fast path for single-call messages up to 4 KiB, such as 512-byte or 4
+	 * KiB disk sectors.  Passing key2 != NULL tells the assembly code to
+	 * encrypt the initial tweak internally and skip writing back the next
+	 * tweak.  This avoids a separate aes_p8_encrypt() call.
+	 */
+	if (flags == 0 && len <= SZ_4K) {
+		vsx_begin();
+		if (enc)
+			aes_p8_xts_encrypt(src, dst, len, main_key, tweak_key,
+					   tweak);
+		else
+			aes_p8_xts_decrypt(src, dst, len, main_key, tweak_key,
+					   tweak);
+		vsx_end();
+		return true;
+	}
+
+	do {
+		size_t bytes = min(len, SZ_4K);
+
+		vsx_begin();
+		if (!(flags & AES_XTS_CONT))
+			aes_p8_encrypt(tweak, tweak, tweak_key);
+		/*
+		 * Pass key2 == NULL to tell the assembly code to take an
+		 * already-encrypted tweak and write back the next tweak.
+		 */
+		if (enc)
+			aes_p8_xts_encrypt(src, dst, bytes, main_key, NULL,
+					   tweak);
+		else
+			aes_p8_xts_decrypt(src, dst, bytes, main_key, NULL,
+					   tweak);
+		vsx_end();
+		dst += bytes;
+		src += bytes;
+		len -= bytes;
+		flags |= AES_XTS_CONT;
+	} while (len);
+	return true;
+}
+
+#define aes_xts_encrypt_arch aes_xts_encrypt_arch
+static bool aes_xts_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 tweak[AES_BLOCK_SIZE],
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
+{
+	return aes_p8_xts_crypt(dst, src, len, tweak, &key->main_key.k.p8,
+				&key->tweak_key.k.p8, flags, true);
+}
+
+#define aes_xts_decrypt_arch aes_xts_decrypt_arch
+static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 tweak[AES_BLOCK_SIZE],
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
+{
+	return aes_p8_xts_crypt(dst, src, len, tweak, &key->main_key.inv_k.p8,
+				&key->tweak_key.k.p8, flags, false);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_XTS */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
-- 
2.98.0


