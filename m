Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8B0606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhIv75DT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSk0DJ4z3ch1;
	Tue, 29 Dec 2026 09:23:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496582;
	cv=none; b=XXsIOkLI/r2qzC1Nvg7IGoIrJbUSvo/tqwexuDZlLLy1+3Rs5IABoaOMaZUXqe3aYvWQ8IOPTMUOlpoqeLFItcwZ3S9su7L5r7iB7FT5HV28kU1+pT58iTHXSKWsO2wxgOqbGug6GfhTzVCuoM3dkn/Rr1FnI533FQn/y0BUWMtRjuOJc+xxQQSarJuJdJY03ywPb6aC6H5+T3B0NpsQG+zsJGy2QACVxHlw5O0gTfZCmpbKMKDTrRCFdBxdZbJ6Ee0LpU7axWO9SaLVYInVrrrL804NmD2S6ZCI0i3evu109Hsky2ORuhHtAi5oFVUrnTaRR0jS3LZ15zhQ60OTjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496582; c=relaxed/relaxed;
	bh=KHq0k0sKwxzi0QX6KJcxjTAaa2+2JL3fMOHk0aK9OV0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=cEiLaht/V/ks9pjvL0NiUOrU3W/U7binEYeSAUce27ives2DKoPUwV6gegTrOrWx08Gu/0Fqk/Q7UfEvwnUTTUmiVnrjO8AmVj6/Lc4yq8LZGNA1UnIMPqDhanURdr/28TWm/MH6YcEN/nLurVg2JiSaE0wkwvdT45upfwNPs0IQNt6pZmElnLTxD6pYDn2liGSwc0rl7rrRSL8z89ossx0mtxxy3EbK48PFi/MIy8PfA726YalVHlZdBoipI9Txi5L/wtjh0ra4ie8951+3MKyPKYT+67juaAQ5PFo4jixRJ+nLyfuT0tmo5hjNPcRNZlq2fGfp/b1Ds5FJy+mCIg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhIv75DT; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhIv75DT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrSR6mtMz3cCK
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB29F605CA;
	Mon, 28 Dec 2026 22:22:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB501F000DC;
	Mon, 28 Dec 2026 22:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496553;
	bh=KHq0k0sKwxzi0QX6KJcxjTAaa2+2JL3fMOHk0aK9OV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LhIv75DTgx+x3nc90WWaWAyniyTfH2zpnmNLUREJtWqtFDilseglDscYoltCmEAdw
	 8v6xlifidLb5Sc1fTf9QZ16YQJJAR72eF7jLOTtGIOaU9bliBqR8sc0YZy/K9Smiej
	 M7BfFLY9u7G3EKWp0W4msZ4hReC7GCrAg/2I3F8a+t5Qo9XkH9TK8AlNVhM3iabV5D
	 EvFb8TeoRWGZ1GSDRu9VAzAY/rug5Z7PPfKl6N2MWIoXARKiXi8LnpbvRFZFskwHpn
	 enBVgWC9/oYWnA92fMKUbUaa0LEAf8BvhZm+Tj6O3WMwkxbspgR2KAhx8Fo4KLrUMC
	 pD5d5FMSlpnYA==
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
Subject: [PATCH 39/40] lib/crypto: powerpc/aes-gcm: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:42 -0800
Message-ID: <20261228222145.1157409-40-ebiggers@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the "aes_gcm_p10" and "rfc4106_aes_gcm_p10" crypto_aead
algorithms with implementations of the AES-GCM library data update
hooks, and re-enable "gcm-aes-lib" and "rfc4106-gcm-aes-lib" on PowerPC.
This simplifies the code and results in both the AES-GCM library and
crypto_aead being optimized rather than just crypto_aead.  It also fixes
the longstanding issue where this optimization was disabled by default.

Key changes as part of fitting the code into lib/crypto/:

- Reuse the precomputed AES round keys and 13-entry GHASH key table from
  struct aes_gcm_key instead of re-deriving H and the GHASH table on
  every request.  Drop aesp10-ppc.pl and ghashp10-ppc.pl: neither used
  Power10-specific instructions, and they simply duplicated the POWER8
  AES and GHASH functions already in aesp8-ppc.pl and ghashp8-ppc.pl,
  except for gcm_init_htable() which is now superseded by
  key->ghash.htable.

- Move aes-gcm-p10.S into lib/crypto/powerpc/ and simplify it to
  implement the full-block data update hooks only, leaving J_0
  encryption, AAD hashing, partial blocks, and tag finalization to
  lib/crypto/aes.c.  The old stitched assembly did not handle J_0, AAD,
  or tag finalization anyway, and partial-block handling is already done
  by lib/crypto/aes.c.  Load and store ghash_acc directly in POLYVAL
  format with lxv/stxv to match struct aes_gcm_ctx without format
  conversions, and replace divdu block-count divisions with shifts.

- Process input in 4 KiB chunks to limit preemption-disabled latency.
  Previously it relied on skcipher_walk's undocumented behavior of
  handing back at most PAGE_SIZE per step.

- Eliminate the per-request kmalloc() for multi-segment AAD and the
  crypto_aead fallback for messages shorter than 64 bytes, as the
  library handles both directly, and fix the old driver's signed 32-bit
  bit-length overflow on payloads of 256 MiB or larger.

Overall, these changes should improve performance on short and medium
messages while remaining roughly neutral on large messages.  The gains
from precomputing the GHASH key table, eliminating the short message
fallback and AAD allocations, avoiding skcipher_walk on contiguous
inputs, and removing divdu should outweigh the small overhead of extra
lazy vsx_begin()/vsx_end() transitions and 4 KiB chunking.  Implementing
the one-shot AES-GCM hooks remains an option if ever needed.

Move ppc-xlate.pl into lib/crypto/powerpc/ and remove the
aes-gcm-p10-crypto module, its kconfig option CRYPTO_AES_GCM_P10, and
the now-empty arch/powerpc/crypto/ directory.  The PowerPC optimized
AES-GCM code is now automatically part of the libaes module when an
in-kernel user needs AES-GCM support.  The corresponding crypto_aead
support is now provided by the aes module, controlled by the
pre-existing options CRYPTO_AES and CRYPTO_GCM.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 MAINTAINERS                                   |   5 +-
 arch/powerpc/Kbuild                           |   1 -
 arch/powerpc/configs/ppc64_defconfig          |   1 -
 arch/powerpc/crypto/.gitignore                |   5 -
 arch/powerpc/crypto/Kconfig                   |  24 -
 arch/powerpc/crypto/Makefile                  |  31 -
 arch/powerpc/crypto/aes-gcm-p10-glue.c        | 512 ---------------
 arch/powerpc/crypto/aesp10-ppc.pl             | 585 ------------------
 arch/powerpc/crypto/ghashp10-ppc.pl           | 370 -----------
 crypto/Kconfig                                |   3 -
 crypto/aes.c                                  |  12 +-
 lib/crypto/Makefile                           |   3 +
 .../crypto/powerpc}/aes-gcm-p10.S             | 478 ++------------
 lib/crypto/powerpc/aes.h                      |  89 ++-
 lib/crypto/powerpc/aesp8-ppc.pl               |   1 -
 lib/crypto/powerpc/ghashp8-ppc.pl             |   1 -
 .../crypto/powerpc}/ppc-xlate.pl              |   0
 17 files changed, 160 insertions(+), 1961 deletions(-)
 delete mode 100644 arch/powerpc/crypto/.gitignore
 delete mode 100644 arch/powerpc/crypto/Kconfig
 delete mode 100644 arch/powerpc/crypto/Makefile
 delete mode 100644 arch/powerpc/crypto/aes-gcm-p10-glue.c
 delete mode 100644 arch/powerpc/crypto/aesp10-ppc.pl
 delete mode 100644 arch/powerpc/crypto/ghashp10-ppc.pl
 rename {arch/powerpc/crypto => lib/crypto/powerpc}/aes-gcm-p10.S (65%)
 rename {arch/powerpc/crypto => lib/crypto/powerpc}/ppc-xlate.pl (100%)

diff --git a/MAINTAINERS b/MAINTAINERS
index 5ac0d430fe18b..07082eb37bd7a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12990,13 +12990,12 @@ M:	Nayna Jain <nayna@linux.ibm.com>
 M:	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>
 L:	linux-crypto@vger.kernel.org
 S:	Supported
-F:	arch/powerpc/crypto/Kconfig
-F:	arch/powerpc/crypto/Makefile
-F:	arch/powerpc/crypto/ppc-xlate.pl
+F:	lib/crypto/powerpc/aes-gcm-p10.S
 F:	lib/crypto/powerpc/aes.h
 F:	lib/crypto/powerpc/aesp8-ppc.pl
 F:	lib/crypto/powerpc/gf128hash.h
 F:	lib/crypto/powerpc/ghashp8-ppc.pl
+F:	lib/crypto/powerpc/ppc-xlate.pl
 
 IBM ServeRAID RAID DRIVER
 S:	Orphan
diff --git a/arch/powerpc/Kbuild b/arch/powerpc/Kbuild
index b010ccb071b6d..3795882ccebfa 100644
--- a/arch/powerpc/Kbuild
+++ b/arch/powerpc/Kbuild
@@ -8,7 +8,6 @@ obj-y += lib/
 obj-y += sysdev/
 obj-y += platforms/
 obj-y += math-emu/
-obj-y += crypto/
 obj-y += net/
 
 obj-$(CONFIG_XMON) += xmon/
diff --git a/arch/powerpc/configs/ppc64_defconfig b/arch/powerpc/configs/ppc64_defconfig
index 4d17e55f0ef3a..bdd7b92db4b4a 100644
--- a/arch/powerpc/configs/ppc64_defconfig
+++ b/arch/powerpc/configs/ppc64_defconfig
@@ -380,7 +380,6 @@ CONFIG_CRYPTO_XTS=m
 CONFIG_CRYPTO_SHA256=y
 CONFIG_CRYPTO_WP512=m
 CONFIG_CRYPTO_LZO=m
-CONFIG_CRYPTO_AES_GCM_P10=m
 CONFIG_CRYPTO_DEV_NX=y
 CONFIG_CRYPTO_DEV_NX_ENCRYPT=m
 CONFIG_SYSTEM_TRUSTED_KEYRING=y
diff --git a/arch/powerpc/crypto/.gitignore b/arch/powerpc/crypto/.gitignore
deleted file mode 100644
index e9fe73aac8b61..0000000000000
--- a/arch/powerpc/crypto/.gitignore
+++ /dev/null
@@ -1,5 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0-only
-aesp10-ppc.S
-aesp8-ppc.S
-ghashp10-ppc.S
-ghashp8-ppc.S
diff --git a/arch/powerpc/crypto/Kconfig b/arch/powerpc/crypto/Kconfig
deleted file mode 100644
index 5246dd7c12e38..0000000000000
--- a/arch/powerpc/crypto/Kconfig
+++ /dev/null
@@ -1,24 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-
-menu "Accelerated Cryptographic Algorithms for CPU (powerpc)"
-
-config CRYPTO_AES_GCM_P10
-	tristate "Stitched AES/GCM acceleration support on P10 or later CPU (PPC)"
-	depends on PPC64 && CPU_LITTLE_ENDIAN && VSX
-	select CRYPTO_LIB_AES
-	select CRYPTO_ALGAPI
-	select CRYPTO_AEAD
-	select CRYPTO_SKCIPHER
-	select CRYPTO_AES
-	select CRYPTO_GCM
-	help
-	  AEAD cipher: AES cipher algorithms (FIPS-197)
-	  GCM (Galois/Counter Mode) authenticated encryption mode (NIST SP800-38D)
-	  Architecture: powerpc64 using:
-	    - little-endian
-	    - Power10 or later features
-
-	  Support for cryptographic acceleration instructions on Power10 or
-	  later CPU. This module supports stitched acceleration for AES/GCM.
-
-endmenu
diff --git a/arch/powerpc/crypto/Makefile b/arch/powerpc/crypto/Makefile
deleted file mode 100644
index 4640b54331c91..0000000000000
--- a/arch/powerpc/crypto/Makefile
+++ /dev/null
@@ -1,31 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-#
-# powerpc/crypto/Makefile
-#
-# Arch-specific CryptoAPI modules.
-#
-
-obj-$(CONFIG_CRYPTO_AES_GCM_P10) += aes-gcm-p10-crypto.o
-
-aes-gcm-p10-crypto-y := aes-gcm-p10-glue.o aes-gcm-p10.o ghashp10-ppc.o aesp10-ppc.o
-
-ifeq ($(CONFIG_CPU_LITTLE_ENDIAN),y)
-override flavour := linux-ppc64le
-else
-ifdef CONFIG_PPC64_ELF_ABI_V2
-override flavour := linux-ppc64-elfv2
-else
-override flavour := linux-ppc64
-endif
-endif
-
-quiet_cmd_perl = PERL    $@
-      cmd_perl = $(PERL) $< $(flavour) > $@
-
-targets += aesp10-ppc.S ghashp10-ppc.S
-
-$(obj)/aesp10-ppc.S $(obj)/ghashp10-ppc.S: $(obj)/%.S: $(src)/%.pl FORCE
-	$(call if_changed,perl)
-
-OBJECT_FILES_NON_STANDARD_aesp10-ppc.o := y
-OBJECT_FILES_NON_STANDARD_ghashp10-ppc.o := y
diff --git a/arch/powerpc/crypto/aes-gcm-p10-glue.c b/arch/powerpc/crypto/aes-gcm-p10-glue.c
deleted file mode 100644
index ca39ff991ae98..0000000000000
--- a/arch/powerpc/crypto/aes-gcm-p10-glue.c
+++ /dev/null
@@ -1,512 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * Glue code for accelerated AES-GCM stitched implementation for ppc64le.
- *
- * Copyright IBM Corp. 2022, 2023, 2024, 2025, 2026
- */
-
-#include <linux/unaligned.h>
-#include <asm/simd.h>
-#include <asm/switch_to.h>
-#include <crypto/gcm.h>
-#include <crypto/aes.h>
-#include <crypto/algapi.h>
-#include <crypto/b128ops.h>
-#include <crypto/gf128mul.h>
-#include <crypto/internal/simd.h>
-#include <crypto/internal/aead.h>
-#include <crypto/internal/hash.h>
-#include <crypto/internal/skcipher.h>
-#include <crypto/scatterwalk.h>
-#include <linux/cpufeature.h>
-#include <linux/crypto.h>
-#include <linux/module.h>
-#include <linux/types.h>
-
-#define	PPC_ALIGN		16
-#define GCM_IV_SIZE		12
-#define RFC4106_NONCE_SIZE	4
-
-MODULE_DESCRIPTION("PPC64le AES-GCM with Stitched implementation");
-MODULE_AUTHOR("Danny Tsen <dtsen@linux.ibm.com");
-MODULE_LICENSE("GPL v2");
-MODULE_ALIAS_CRYPTO("aes");
-
-asmlinkage int aes_p10_set_encrypt_key(const u8 *userKey, const int bits,
-				       void *key);
-asmlinkage void aes_p10_encrypt(const u8 *in, u8 *out, const void *key);
-asmlinkage void aes_p10_gcm_encrypt(const u8 *in, u8 *out, size_t len,
-				    void *rkey, u8 *iv, void *Xi);
-asmlinkage void aes_p10_gcm_decrypt(const u8 *in, u8 *out, size_t len,
-				    void *rkey, u8 *iv, void *Xi);
-asmlinkage void gcm_init_htable(unsigned char htable[], unsigned char Xi[]);
-asmlinkage void gcm_ghash_p10(unsigned char *Xi, unsigned char *Htable,
-			      unsigned char *aad, unsigned int alen);
-asmlinkage void gcm_update(u8 *iv, void *Xi);
-
-struct p10_aes_key {
-	u8 key[AES_MAX_KEYLENGTH];
-	u64 rounds;
-};
-
-struct gcm_ctx {
-	u8 iv[16];
-	u8 ivtag[16];
-	u8 aad_hash[16];
-	u64 aadLen;
-	u64 Plen;	/* offset 56 - used in aes_p10_gcm_{en/de}crypt */
-	u8 pblock[16];
-};
-struct Hash_ctx {
-	u8 H[16];	/* subkey */
-	u8 Htable[256];	/* Xi, Hash table(offset 32) */
-};
-
-struct p10_aes_gcm_ctx {
-	struct crypto_aead *fallback_tfm;
-	struct p10_aes_key enc_key;
-	u8 nonce[RFC4106_NONCE_SIZE] __aligned(16);
-	unsigned int simd_set_key;
-};
-
-static void vsx_begin(void)
-{
-	preempt_disable();
-	pagefault_disable();
-	enable_kernel_vsx();
-}
-
-static void vsx_end(void)
-{
-	disable_kernel_vsx();
-	pagefault_enable();
-	preempt_enable();
-}
-
-static void set_subkey(unsigned char *hash)
-{
-	*(u64 *)&hash[0] = be64_to_cpup((__be64 *)&hash[0]);
-	*(u64 *)&hash[8] = be64_to_cpup((__be64 *)&hash[8]);
-}
-
-/*
- * Compute aad if any.
- *   - Hash aad and copy to Xi.
- */
-static void set_aad(struct gcm_ctx *gctx, struct Hash_ctx *hash,
-		    unsigned char *aad, int alen)
-{
-	int i;
-	u8 nXi[16] = {0, };
-
-	gctx->aadLen = alen;
-	i = alen & ~0xf;
-	if (i) {
-		gcm_ghash_p10(nXi, hash->Htable+32, aad, i);
-		aad += i;
-		alen -= i;
-	}
-	if (alen) {
-		for (i = 0; i < alen; i++)
-			nXi[i] ^= aad[i];
-
-		memset(gctx->aad_hash, 0, 16);
-		gcm_ghash_p10(gctx->aad_hash, hash->Htable+32, nXi, 16);
-	} else {
-		memcpy(gctx->aad_hash, nXi, 16);
-	}
-
-	memcpy(hash->Htable, gctx->aad_hash, 16);
-}
-
-static void gcmp10_init(struct gcm_ctx *gctx, u8 *iv, unsigned char *rdkey,
-			struct Hash_ctx *hash, u8 *assoc, unsigned int assoclen)
-{
-	__be32 counter = cpu_to_be32(1);
-
-	aes_p10_encrypt(hash->H, hash->H, rdkey);
-	set_subkey(hash->H);
-	gcm_init_htable(hash->Htable+32, hash->H);
-
-	*((__be32 *)(iv+12)) = counter;
-
-	gctx->Plen = 0;
-
-	/*
-	 * Encrypt counter vector as iv tag and increment counter.
-	 */
-	aes_p10_encrypt(iv, gctx->ivtag, rdkey);
-
-	counter = cpu_to_be32(2);
-	*((__be32 *)(iv+12)) = counter;
-	memcpy(gctx->iv, iv, 16);
-
-	gctx->aadLen = assoclen;
-	memset(gctx->aad_hash, 0, 16);
-	if (assoclen)
-		set_aad(gctx, hash, assoc, assoclen);
-}
-
-static void finish_tag(struct gcm_ctx *gctx, struct Hash_ctx *hash, int len)
-{
-	int i;
-	unsigned char len_ac[16 + PPC_ALIGN];
-	unsigned char *aclen = PTR_ALIGN((void *)len_ac, PPC_ALIGN);
-	__be64 clen = cpu_to_be64(len << 3);
-	__be64 alen = cpu_to_be64(gctx->aadLen << 3);
-
-	if (len == 0 && gctx->aadLen == 0) {
-		memcpy(hash->Htable, gctx->ivtag, 16);
-		return;
-	}
-
-	/*
-	 * Len is in bits.
-	 */
-	*((__be64 *)(aclen)) = alen;
-	*((__be64 *)(aclen+8)) = clen;
-
-	/*
-	 * hash (AAD len and len)
-	 */
-	gcm_ghash_p10(hash->Htable, hash->Htable+32, aclen, 16);
-
-	for (i = 0; i < 16; i++)
-		hash->Htable[i] ^= gctx->ivtag[i];
-}
-
-static int p10_aead_init(struct crypto_aead *tfm)
-{
-	struct p10_aes_gcm_ctx *ctx = crypto_aead_ctx(tfm);
-
-	ctx->fallback_tfm = crypto_alloc_aead("gcm(aes)", 0,
-					      CRYPTO_ALG_NEED_FALLBACK |
-					      CRYPTO_ALG_ASYNC);
-	if (IS_ERR(ctx->fallback_tfm))
-		return PTR_ERR(ctx->fallback_tfm);
-
-	crypto_aead_set_reqsize(tfm, sizeof(struct aead_request) +
-				crypto_aead_reqsize(ctx->fallback_tfm));
-	return 0;
-}
-
-static int rfc4106_init(struct crypto_aead *tfm)
-{
-	struct p10_aes_gcm_ctx *ctx = crypto_aead_ctx(tfm);
-
-	ctx->fallback_tfm = crypto_alloc_aead("rfc4106(gcm(aes))", 0,
-					      CRYPTO_ALG_NEED_FALLBACK |
-					      CRYPTO_ALG_ASYNC);
-	if (IS_ERR(ctx->fallback_tfm))
-		return PTR_ERR(ctx->fallback_tfm);
-
-	crypto_aead_set_reqsize(tfm, sizeof(struct aead_request) +
-				crypto_aead_reqsize(ctx->fallback_tfm));
-	return 0;
-}
-
-static void p10_aead_exit(struct crypto_aead *tfm)
-{
-	struct p10_aes_gcm_ctx *ctx = crypto_aead_ctx(tfm);
-
-	if (ctx->fallback_tfm)
-		crypto_free_aead(ctx->fallback_tfm);
-}
-
-static int set_authsize(struct crypto_aead *tfm, unsigned int authsize)
-{
-	struct p10_aes_gcm_ctx *ctx = crypto_aead_ctx(tfm);
-
-	switch (authsize) {
-	case 4:
-	case 8:
-	case 12:
-	case 13:
-	case 14:
-	case 15:
-	case 16:
-		break;
-	default:
-		return -EINVAL;
-	}
-
-	return crypto_aead_setauthsize(ctx->fallback_tfm, authsize);
-}
-
-static int p10_aes_gcm_setkey(struct crypto_aead *aead, const u8 *key,
-			      unsigned int keylen)
-{
-	struct p10_aes_gcm_ctx *ctx = crypto_aead_ctx(aead);
-	int ret = 0;
-
-	ctx->simd_set_key = 0;
-	if (crypto_simd_usable()) {
-		vsx_begin();
-		ret = aes_p10_set_encrypt_key(key, keylen * 8, &ctx->enc_key);
-		vsx_end();
-		ctx->simd_set_key = !ret;
-	}
-
-	return ret ? -EINVAL : 0;
-}
-
-static int gcm_setkey(struct crypto_aead *aead, const u8 *key,
-		      unsigned int keylen)
-{
-	struct p10_aes_gcm_ctx *ctx = crypto_aead_ctx(aead);
-	int ret;
-
-	ret = p10_aes_gcm_setkey(aead, key, keylen);
-
-	ret |= crypto_aead_setkey(ctx->fallback_tfm, key, keylen);
-
-	return ret ? -EINVAL : 0;
-}
-
-static int p10_aes_gcm_crypt(struct aead_request *req, u8 *riv,
-			     int assoclen, int enc)
-{
-	struct crypto_aead *tfm = crypto_aead_reqtfm(req);
-	struct p10_aes_gcm_ctx *ctx = crypto_aead_ctx(tfm);
-	u8 databuf[sizeof(struct gcm_ctx) + PPC_ALIGN];
-	struct gcm_ctx *gctx = PTR_ALIGN((void *)databuf, PPC_ALIGN);
-	u8 hashbuf[sizeof(struct Hash_ctx) + PPC_ALIGN];
-	struct Hash_ctx *hash = PTR_ALIGN((void *)hashbuf, PPC_ALIGN);
-	struct skcipher_walk walk;
-	u8 *assocmem = NULL;
-	u8 *assoc;
-	unsigned int cryptlen = req->cryptlen;
-	unsigned char ivbuf[AES_BLOCK_SIZE+PPC_ALIGN];
-	unsigned char *iv = PTR_ALIGN((void *)ivbuf, PPC_ALIGN);
-	int ret = 0;
-	unsigned long auth_tag_len = crypto_aead_authsize(tfm);
-	u8 otag[16];
-	int total_processed = 0;
-	int nbytes;
-
-	if (!crypto_simd_usable() || !ctx->simd_set_key || req->cryptlen < 64) {
-		struct aead_request *subreq = aead_request_ctx(req);
-
-		aead_request_set_tfm(subreq, ctx->fallback_tfm);
-		aead_request_set_callback(subreq, req->base.flags,
-					  req->base.complete, req->base.data);
-		aead_request_set_crypt(subreq, req->src, req->dst,
-					req->cryptlen, req->iv);
-		aead_request_set_ad(subreq, req->assoclen);
-
-		return enc ? crypto_aead_encrypt(subreq) :
-			     crypto_aead_decrypt(subreq);
-	}
-
-	memset(databuf, 0, sizeof(databuf));
-	memset(hashbuf, 0, sizeof(hashbuf));
-	memset(ivbuf, 0, sizeof(ivbuf));
-	memcpy(iv, riv, GCM_IV_SIZE);
-
-	/* Linearize assoc, if not already linear */
-	if (req->src->length >= assoclen && req->src->length) {
-		assoc = sg_virt(req->src); /* ppc64 is !HIGHMEM */
-	} else {
-		gfp_t flags = (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
-			      GFP_KERNEL : GFP_ATOMIC;
-
-		/* assoc can be any length, so must be on heap */
-		assocmem = kmalloc(assoclen, flags);
-		if (unlikely(!assocmem))
-			return -ENOMEM;
-		assoc = assocmem;
-
-		scatterwalk_map_and_copy(assoc, req->src, 0, assoclen, 0);
-	}
-
-	vsx_begin();
-	gcmp10_init(gctx, iv, (unsigned char *) &ctx->enc_key, hash, assoc, assoclen);
-	vsx_end();
-
-	kfree(assocmem);
-
-	if (enc)
-		ret = skcipher_walk_aead_encrypt(&walk, req, false);
-	else
-		ret = skcipher_walk_aead_decrypt(&walk, req, false);
-	if (ret)
-		return ret;
-
-	vsx_begin();
-	while ((nbytes = walk.nbytes) > 0 && ret == 0) {
-		const u8 *src = walk.src.virt.addr;
-		u8 *dst = walk.dst.virt.addr;
-		u8 buf[AES_BLOCK_SIZE];
-
-		if (unlikely(nbytes > 0 && nbytes < AES_BLOCK_SIZE))
-			src = dst = memcpy(buf, src, nbytes);
-
-		if (enc)
-			aes_p10_gcm_encrypt(src, dst, nbytes,
-					    &ctx->enc_key, gctx->iv, hash->Htable);
-		else
-			aes_p10_gcm_decrypt(src, dst, nbytes,
-					    &ctx->enc_key, gctx->iv, hash->Htable);
-
-		if (unlikely(nbytes > 0 && nbytes < AES_BLOCK_SIZE))
-			memcpy(walk.dst.virt.addr, buf, nbytes);
-
-		vsx_end();
-
-		total_processed += walk.nbytes;
-		ret = skcipher_walk_done(&walk, 0);
-		if (ret)
-			return ret;
-
-		vsx_begin();
-	}
-
-	/* Finalize hash */
-	gcm_update(gctx->iv, hash->Htable);
-	finish_tag(gctx, hash, total_processed);
-	vsx_end();
-
-	/* copy Xi to end of dst */
-	if (enc)
-		scatterwalk_map_and_copy(hash->Htable, req->dst, req->assoclen + cryptlen,
-					 auth_tag_len, 1);
-	else {
-		scatterwalk_map_and_copy(otag, req->src,
-					 req->assoclen + cryptlen - auth_tag_len,
-					 auth_tag_len, 0);
-
-		if (crypto_memneq(otag, hash->Htable, auth_tag_len)) {
-			memzero_explicit(hash->Htable, 16);
-			ret = -EBADMSG;
-		}
-	}
-
-	return ret;
-}
-
-static int rfc4106_setkey(struct crypto_aead *tfm, const u8 *inkey,
-			  unsigned int keylen)
-{
-	struct p10_aes_gcm_ctx *ctx = crypto_aead_ctx(tfm);
-	int err;
-
-	err = crypto_aead_setkey(ctx->fallback_tfm, inkey, keylen);
-	if (err)
-		return err;
-
-	keylen -= RFC4106_NONCE_SIZE;
-	err = p10_aes_gcm_setkey(tfm, inkey, keylen);
-	if (err)
-		return err;
-
-	memcpy(ctx->nonce, inkey + keylen, RFC4106_NONCE_SIZE);
-	return 0;
-}
-
-static int rfc4106_setauthsize(struct crypto_aead *tfm, unsigned int authsize)
-{
-	struct p10_aes_gcm_ctx *ctx = crypto_aead_ctx(tfm);
-	int err;
-
-	err = crypto_rfc4106_check_authsize(authsize);
-	if (err)
-		return err;
-
-	return crypto_aead_setauthsize(ctx->fallback_tfm, authsize);
-}
-
-static int rfc4106_encrypt(struct aead_request *req)
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	struct p10_aes_gcm_ctx *ctx = crypto_aead_ctx(aead);
-	u8 iv[AES_BLOCK_SIZE];
-
-	memcpy(iv, ctx->nonce, RFC4106_NONCE_SIZE);
-	memcpy(iv + RFC4106_NONCE_SIZE, req->iv, GCM_RFC4106_IV_SIZE);
-
-	return crypto_ipsec_check_assoclen(req->assoclen) ?:
-	       p10_aes_gcm_crypt(req, iv, req->assoclen - GCM_RFC4106_IV_SIZE, 1);
-}
-
-static int rfc4106_decrypt(struct aead_request *req)
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	struct p10_aes_gcm_ctx *ctx = crypto_aead_ctx(aead);
-	u8 iv[AES_BLOCK_SIZE];
-
-	memcpy(iv, ctx->nonce, RFC4106_NONCE_SIZE);
-	memcpy(iv + RFC4106_NONCE_SIZE, req->iv, GCM_RFC4106_IV_SIZE);
-
-	return crypto_ipsec_check_assoclen(req->assoclen) ?:
-	       p10_aes_gcm_crypt(req, iv, req->assoclen - GCM_RFC4106_IV_SIZE, 0);
-}
-
-static int p10_aes_gcm_encrypt(struct aead_request *req)
-{
-	return p10_aes_gcm_crypt(req, req->iv, req->assoclen, 1);
-}
-
-static int p10_aes_gcm_decrypt(struct aead_request *req)
-{
-	return p10_aes_gcm_crypt(req, req->iv, req->assoclen, 0);
-}
-
-static struct aead_alg gcm_aes_algs[] = {{
-	.ivsize			= GCM_IV_SIZE,
-	.maxauthsize		= 16,
-
-	.setauthsize		= set_authsize,
-	.setkey			= gcm_setkey,
-	.encrypt		= p10_aes_gcm_encrypt,
-	.decrypt		= p10_aes_gcm_decrypt,
-	.init			= p10_aead_init,
-	.exit			= p10_aead_exit,
-
-	.base.cra_name		= "gcm(aes)",
-	.base.cra_driver_name	= "aes_gcm_p10",
-	.base.cra_priority	= 2100,
-	.base.cra_blocksize	= 1,
-	.base.cra_ctxsize	= sizeof(struct p10_aes_gcm_ctx)+
-				  4 * sizeof(u64[2]),
-	.base.cra_module	= THIS_MODULE,
-	.base.cra_flags		= CRYPTO_ALG_NEED_FALLBACK,
-}, {
-	.ivsize			= GCM_RFC4106_IV_SIZE,
-	.maxauthsize		= 16,
-	.setkey			= rfc4106_setkey,
-	.setauthsize		= rfc4106_setauthsize,
-	.encrypt		= rfc4106_encrypt,
-	.decrypt		= rfc4106_decrypt,
-	.init			= rfc4106_init,
-	.exit			= p10_aead_exit,
-
-	.base.cra_name		= "rfc4106(gcm(aes))",
-	.base.cra_driver_name	= "rfc4106_aes_gcm_p10",
-	.base.cra_priority	= 2100,
-	.base.cra_blocksize	= 1,
-	.base.cra_ctxsize	= sizeof(struct p10_aes_gcm_ctx) +
-				  4 * sizeof(u64[2]),
-	.base.cra_module	= THIS_MODULE,
-	.base.cra_flags		= CRYPTO_ALG_NEED_FALLBACK,
-}};
-
-static int __init p10_init(void)
-{
-	int ret;
-
-	if (!cpu_has_feature(CPU_FTR_ARCH_31))
-		return 0;
-
-	ret = crypto_register_aeads(gcm_aes_algs, ARRAY_SIZE(gcm_aes_algs));
-	if (ret)
-		return ret;
-	return 0;
-}
-
-static void __exit p10_exit(void)
-{
-	crypto_unregister_aeads(gcm_aes_algs, ARRAY_SIZE(gcm_aes_algs));
-}
-
-module_init(p10_init);
-module_exit(p10_exit);
diff --git a/arch/powerpc/crypto/aesp10-ppc.pl b/arch/powerpc/crypto/aesp10-ppc.pl
deleted file mode 100644
index 2c06ce2a2c7c0..0000000000000
--- a/arch/powerpc/crypto/aesp10-ppc.pl
+++ /dev/null
@@ -1,585 +0,0 @@
-#! /usr/bin/env perl
-# SPDX-License-Identifier: GPL-2.0
-
-# This code is taken from CRYPTOGAMs[1] and is included here using the option
-# in the license to distribute the code under the GPL. Therefore this program
-# is free software; you can redistribute it and/or modify it under the terms of
-# the GNU General Public License version 2 as published by the Free Software
-# Foundation.
-#
-# [1] https://www.openssl.org/~appro/cryptogams/
-
-# Copyright (c) 2006-2017, CRYPTOGAMS by <appro@openssl.org>
-# All rights reserved.
-#
-# Redistribution and use in source and binary forms, with or without
-# modification, are permitted provided that the following conditions
-# are met:
-#
-#       * Redistributions of source code must retain copyright notices,
-#         this list of conditions and the following disclaimer.
-#
-#       * Redistributions in binary form must reproduce the above
-#         copyright notice, this list of conditions and the following
-#         disclaimer in the documentation and/or other materials
-#         provided with the distribution.
-#
-#       * Neither the name of the CRYPTOGAMS nor the names of its
-#         copyright holder and contributors may be used to endorse or
-#         promote products derived from this software without specific
-#         prior written permission.
-#
-# ALTERNATIVELY, provided that this notice is retained in full, this
-# product may be distributed under the terms of the GNU General Public
-# License (GPL), in which case the provisions of the GPL apply INSTEAD OF
-# those given above.
-#
-# THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDER AND CONTRIBUTORS
-# "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
-# LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
-# A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
-# OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
-# SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
-# LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
-# DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
-# THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
-# (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
-# OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
-
-# ====================================================================
-# Written by Andy Polyakov <appro@openssl.org> for the OpenSSL
-# project. The module is, however, dual licensed under OpenSSL and
-# CRYPTOGAMS licenses depending on where you obtain it. For further
-# details see https://www.openssl.org/~appro/cryptogams/.
-# ====================================================================
-#
-# This module implements support for AES instructions as per PowerISA
-# specification version 2.07, first implemented by POWER8 processor.
-# The module is endian-agnostic in sense that it supports both big-
-# and little-endian cases. Data alignment in parallelizable modes is
-# handled with VSX loads and stores, which implies MSR.VSX flag being
-# set. It should also be noted that ISA specification doesn't prohibit
-# alignment exceptions for these instructions on page boundaries.
-# Initially alignment was handled in pure AltiVec/VMX way [when data
-# is aligned programmatically, which in turn guarantees exception-
-# free execution], but it turned to hamper performance when vcipher
-# instructions are interleaved. It's reckoned that eventual
-# misalignment penalties at page boundaries are in average lower
-# than additional overhead in pure AltiVec approach.
-#
-# May 2016
-#
-# Add XTS subroutine, 9x on little- and 12x improvement on big-endian
-# systems were measured.
-#
-######################################################################
-# Current large-block performance in cycles per byte processed with
-# 128-bit key (less is better).
-#
-#		CBC en-/decrypt	CTR	XTS
-# POWER8[le]	3.96/0.72	0.74	1.1
-# POWER8[be]	3.75/0.65	0.66	1.0
-
-$flavour = shift;
-
-if ($flavour =~ /64/) {
-	$SIZE_T	=8;
-	$LRSAVE	=2*$SIZE_T;
-	$STU	="stdu";
-	$POP	="ld";
-	$PUSH	="std";
-	$UCMP	="cmpld";
-	$SHL	="sldi";
-} elsif ($flavour =~ /32/) {
-	$SIZE_T	=4;
-	$LRSAVE	=$SIZE_T;
-	$STU	="stwu";
-	$POP	="lwz";
-	$PUSH	="stw";
-	$UCMP	="cmplw";
-	$SHL	="slwi";
-} else { die "nonsense $flavour"; }
-
-$LITTLE_ENDIAN = ($flavour=~/le$/) ? $SIZE_T : 0;
-
-$0 =~ m/(.*[\/\\])[^\/\\]+$/; $dir=$1;
-( $xlate="${dir}ppc-xlate.pl" and -f $xlate ) or
-( $xlate="${dir}../../perlasm/ppc-xlate.pl" and -f $xlate) or
-die "can't locate ppc-xlate.pl";
-
-open STDOUT,"| $^X $xlate $flavour ".shift || die "can't call $xlate: $!";
-
-$FRAME=8*$SIZE_T;
-$prefix="aes_p10";
-
-$sp="r1";
-$vrsave="r12";
-
-#########################################################################
-{{{	# Key setup procedures						#
-my ($inp,$bits,$out,$ptr,$cnt,$rounds)=map("r$_",(3..8));
-my ($zero,$in0,$in1,$key,$rcon,$mask,$tmp)=map("v$_",(0..6));
-my ($stage,$outperm,$outmask,$outhead,$outtail)=map("v$_",(7..11));
-
-$code.=<<___;
-.machine	"any"
-
-.text
-
-.align	7
-rcon:
-.long	0x01000000, 0x01000000, 0x01000000, 0x01000000	?rev
-.long	0x1b000000, 0x1b000000, 0x1b000000, 0x1b000000	?rev
-.long	0x0d0e0f0c, 0x0d0e0f0c, 0x0d0e0f0c, 0x0d0e0f0c	?rev
-.long	0,0,0,0						?asis
-Lconsts:
-	mflr	r0
-	bcl	20,31,\$+4
-	mflr	$ptr	 #vvvvv "distance between . and rcon
-	addi	$ptr,$ptr,-0x48
-	mtlr	r0
-	blr
-	.long	0
-	.byte	0,12,0x14,0,0,0,0,0
-.asciz	"AES for PowerISA 2.07, CRYPTOGAMS by <appro\@openssl.org>"
-
-.globl	.${prefix}_set_encrypt_key
-Lset_encrypt_key:
-	mflr		r11
-	$PUSH		r11,$LRSAVE($sp)
-
-	li		$ptr,-1
-	${UCMP}i	$inp,0
-	beq-		Lenc_key_abort		# if ($inp==0) return -1;
-	${UCMP}i	$out,0
-	beq-		Lenc_key_abort		# if ($out==0) return -1;
-	li		$ptr,-2
-	cmpwi		$bits,128
-	blt-		Lenc_key_abort
-	cmpwi		$bits,256
-	bgt-		Lenc_key_abort
-	andi.		r0,$bits,0x3f
-	bne-		Lenc_key_abort
-
-	lis		r0,0xfff0
-	mfspr		$vrsave,256
-	mtspr		256,r0
-
-	bl		Lconsts
-	mtlr		r11
-
-	neg		r9,$inp
-	lvx		$in0,0,$inp
-	addi		$inp,$inp,15		# 15 is not typo
-	lvsr		$key,0,r9		# borrow $key
-	li		r8,0x20
-	cmpwi		$bits,192
-	lvx		$in1,0,$inp
-	le?vspltisb	$mask,0x0f		# borrow $mask
-	lvx		$rcon,0,$ptr
-	le?vxor		$key,$key,$mask		# adjust for byte swap
-	lvx		$mask,r8,$ptr
-	addi		$ptr,$ptr,0x10
-	vperm		$in0,$in0,$in1,$key	# align [and byte swap in LE]
-	li		$cnt,8
-	vxor		$zero,$zero,$zero
-	mtctr		$cnt
-
-	?lvsr		$outperm,0,$out
-	vspltisb	$outmask,-1
-	lvx		$outhead,0,$out
-	?vperm		$outmask,$zero,$outmask,$outperm
-
-	blt		Loop128
-	addi		$inp,$inp,8
-	beq		L192
-	addi		$inp,$inp,8
-	b		L256
-
-.align	4
-Loop128:
-	vperm		$key,$in0,$in0,$mask	# rotate-n-splat
-	vsldoi		$tmp,$zero,$in0,12	# >>32
-	 vperm		$outtail,$in0,$in0,$outperm	# rotate
-	 vsel		$stage,$outhead,$outtail,$outmask
-	 vmr		$outhead,$outtail
-	vcipherlast	$key,$key,$rcon
-	 stvx		$stage,0,$out
-	 addi		$out,$out,16
-
-	vxor		$in0,$in0,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in0,$in0,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in0,$in0,$tmp
-	 vadduwm	$rcon,$rcon,$rcon
-	vxor		$in0,$in0,$key
-	bdnz		Loop128
-
-	lvx		$rcon,0,$ptr		# last two round keys
-
-	vperm		$key,$in0,$in0,$mask	# rotate-n-splat
-	vsldoi		$tmp,$zero,$in0,12	# >>32
-	 vperm		$outtail,$in0,$in0,$outperm	# rotate
-	 vsel		$stage,$outhead,$outtail,$outmask
-	 vmr		$outhead,$outtail
-	vcipherlast	$key,$key,$rcon
-	 stvx		$stage,0,$out
-	 addi		$out,$out,16
-
-	vxor		$in0,$in0,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in0,$in0,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in0,$in0,$tmp
-	 vadduwm	$rcon,$rcon,$rcon
-	vxor		$in0,$in0,$key
-
-	vperm		$key,$in0,$in0,$mask	# rotate-n-splat
-	vsldoi		$tmp,$zero,$in0,12	# >>32
-	 vperm		$outtail,$in0,$in0,$outperm	# rotate
-	 vsel		$stage,$outhead,$outtail,$outmask
-	 vmr		$outhead,$outtail
-	vcipherlast	$key,$key,$rcon
-	 stvx		$stage,0,$out
-	 addi		$out,$out,16
-
-	vxor		$in0,$in0,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in0,$in0,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in0,$in0,$tmp
-	vxor		$in0,$in0,$key
-	 vperm		$outtail,$in0,$in0,$outperm	# rotate
-	 vsel		$stage,$outhead,$outtail,$outmask
-	 vmr		$outhead,$outtail
-	 stvx		$stage,0,$out
-
-	addi		$inp,$out,15		# 15 is not typo
-	addi		$out,$out,0x50
-
-	li		$rounds,10
-	b		Ldone
-
-.align	4
-L192:
-	lvx		$tmp,0,$inp
-	li		$cnt,4
-	 vperm		$outtail,$in0,$in0,$outperm	# rotate
-	 vsel		$stage,$outhead,$outtail,$outmask
-	 vmr		$outhead,$outtail
-	 stvx		$stage,0,$out
-	 addi		$out,$out,16
-	vperm		$in1,$in1,$tmp,$key	# align [and byte swap in LE]
-	vspltisb	$key,8			# borrow $key
-	mtctr		$cnt
-	vsububm		$mask,$mask,$key	# adjust the mask
-
-Loop192:
-	vperm		$key,$in1,$in1,$mask	# roate-n-splat
-	vsldoi		$tmp,$zero,$in0,12	# >>32
-	vcipherlast	$key,$key,$rcon
-
-	vxor		$in0,$in0,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in0,$in0,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in0,$in0,$tmp
-
-	 vsldoi		$stage,$zero,$in1,8
-	vspltw		$tmp,$in0,3
-	vxor		$tmp,$tmp,$in1
-	vsldoi		$in1,$zero,$in1,12	# >>32
-	 vadduwm	$rcon,$rcon,$rcon
-	vxor		$in1,$in1,$tmp
-	vxor		$in0,$in0,$key
-	vxor		$in1,$in1,$key
-	 vsldoi		$stage,$stage,$in0,8
-
-	vperm		$key,$in1,$in1,$mask	# rotate-n-splat
-	vsldoi		$tmp,$zero,$in0,12	# >>32
-	 vperm		$outtail,$stage,$stage,$outperm	# rotate
-	 vsel		$stage,$outhead,$outtail,$outmask
-	 vmr		$outhead,$outtail
-	vcipherlast	$key,$key,$rcon
-	 stvx		$stage,0,$out
-	 addi		$out,$out,16
-
-	 vsldoi		$stage,$in0,$in1,8
-	vxor		$in0,$in0,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	 vperm		$outtail,$stage,$stage,$outperm	# rotate
-	 vsel		$stage,$outhead,$outtail,$outmask
-	 vmr		$outhead,$outtail
-	vxor		$in0,$in0,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in0,$in0,$tmp
-	 stvx		$stage,0,$out
-	 addi		$out,$out,16
-
-	vspltw		$tmp,$in0,3
-	vxor		$tmp,$tmp,$in1
-	vsldoi		$in1,$zero,$in1,12	# >>32
-	 vadduwm	$rcon,$rcon,$rcon
-	vxor		$in1,$in1,$tmp
-	vxor		$in0,$in0,$key
-	vxor		$in1,$in1,$key
-	 vperm		$outtail,$in0,$in0,$outperm	# rotate
-	 vsel		$stage,$outhead,$outtail,$outmask
-	 vmr		$outhead,$outtail
-	 stvx		$stage,0,$out
-	 addi		$inp,$out,15		# 15 is not typo
-	 addi		$out,$out,16
-	bdnz		Loop192
-
-	li		$rounds,12
-	addi		$out,$out,0x20
-	b		Ldone
-
-.align	4
-L256:
-	lvx		$tmp,0,$inp
-	li		$cnt,7
-	li		$rounds,14
-	 vperm		$outtail,$in0,$in0,$outperm	# rotate
-	 vsel		$stage,$outhead,$outtail,$outmask
-	 vmr		$outhead,$outtail
-	 stvx		$stage,0,$out
-	 addi		$out,$out,16
-	vperm		$in1,$in1,$tmp,$key	# align [and byte swap in LE]
-	mtctr		$cnt
-
-Loop256:
-	vperm		$key,$in1,$in1,$mask	# rotate-n-splat
-	vsldoi		$tmp,$zero,$in0,12	# >>32
-	 vperm		$outtail,$in1,$in1,$outperm	# rotate
-	 vsel		$stage,$outhead,$outtail,$outmask
-	 vmr		$outhead,$outtail
-	vcipherlast	$key,$key,$rcon
-	 stvx		$stage,0,$out
-	 addi		$out,$out,16
-
-	vxor		$in0,$in0,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in0,$in0,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in0,$in0,$tmp
-	 vadduwm	$rcon,$rcon,$rcon
-	vxor		$in0,$in0,$key
-	 vperm		$outtail,$in0,$in0,$outperm	# rotate
-	 vsel		$stage,$outhead,$outtail,$outmask
-	 vmr		$outhead,$outtail
-	 stvx		$stage,0,$out
-	 addi		$inp,$out,15		# 15 is not typo
-	 addi		$out,$out,16
-	bdz		Ldone
-
-	vspltw		$key,$in0,3		# just splat
-	vsldoi		$tmp,$zero,$in1,12	# >>32
-	vsbox		$key,$key
-
-	vxor		$in1,$in1,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in1,$in1,$tmp
-	vsldoi		$tmp,$zero,$tmp,12	# >>32
-	vxor		$in1,$in1,$tmp
-
-	vxor		$in1,$in1,$key
-	b		Loop256
-
-.align	4
-Ldone:
-	lvx		$in1,0,$inp		# redundant in aligned case
-	vsel		$in1,$outhead,$in1,$outmask
-	stvx		$in1,0,$inp
-	li		$ptr,0
-	mtspr		256,$vrsave
-	stw		$rounds,0($out)
-
-Lenc_key_abort:
-	mr		r3,$ptr
-	blr
-	.long		0
-	.byte		0,12,0x14,1,0,0,3,0
-	.long		0
-.size	.${prefix}_set_encrypt_key,.-.${prefix}_set_encrypt_key
-
-.globl	.${prefix}_set_decrypt_key
-	$STU		$sp,-$FRAME($sp)
-	mflr		r10
-	$PUSH		r10,$FRAME+$LRSAVE($sp)
-	bl		Lset_encrypt_key
-	mtlr		r10
-
-	cmpwi		r3,0
-	bne-		Ldec_key_abort
-
-	slwi		$cnt,$rounds,4
-	subi		$inp,$out,240		# first round key
-	srwi		$rounds,$rounds,1
-	add		$out,$inp,$cnt		# last round key
-	mtctr		$rounds
-
-Ldeckey:
-	lwz		r0, 0($inp)
-	lwz		r6, 4($inp)
-	lwz		r7, 8($inp)
-	lwz		r8, 12($inp)
-	addi		$inp,$inp,16
-	lwz		r9, 0($out)
-	lwz		r10,4($out)
-	lwz		r11,8($out)
-	lwz		r12,12($out)
-	stw		r0, 0($out)
-	stw		r6, 4($out)
-	stw		r7, 8($out)
-	stw		r8, 12($out)
-	subi		$out,$out,16
-	stw		r9, -16($inp)
-	stw		r10,-12($inp)
-	stw		r11,-8($inp)
-	stw		r12,-4($inp)
-	bdnz		Ldeckey
-
-	xor		r3,r3,r3		# return value
-Ldec_key_abort:
-	addi		$sp,$sp,$FRAME
-	blr
-	.long		0
-	.byte		0,12,4,1,0x80,0,3,0
-	.long		0
-.size	.${prefix}_set_decrypt_key,.-.${prefix}_set_decrypt_key
-___
-}}}
-#########################################################################
-{{{	# Single block en- and decrypt procedures			#
-sub gen_block () {
-my $dir = shift;
-my $n   = $dir eq "de" ? "n" : "";
-my ($inp,$out,$key,$rounds,$idx)=map("r$_",(3..7));
-
-$code.=<<___;
-.globl	.${prefix}_${dir}crypt
-	lwz		$rounds,240($key)
-	lis		r0,0xfc00
-	mfspr		$vrsave,256
-	li		$idx,15			# 15 is not typo
-	mtspr		256,r0
-
-	lvx		v0,0,$inp
-	neg		r11,$out
-	lvx		v1,$idx,$inp
-	lvsl		v2,0,$inp		# inpperm
-	le?vspltisb	v4,0x0f
-	?lvsl		v3,0,r11		# outperm
-	le?vxor		v2,v2,v4
-	li		$idx,16
-	vperm		v0,v0,v1,v2		# align [and byte swap in LE]
-	lvx		v1,0,$key
-	?lvsl		v5,0,$key		# keyperm
-	srwi		$rounds,$rounds,1
-	lvx		v2,$idx,$key
-	addi		$idx,$idx,16
-	subi		$rounds,$rounds,1
-	?vperm		v1,v1,v2,v5		# align round key
-
-	vxor		v0,v0,v1
-	lvx		v1,$idx,$key
-	addi		$idx,$idx,16
-	mtctr		$rounds
-
-Loop_${dir}c:
-	?vperm		v2,v2,v1,v5
-	v${n}cipher	v0,v0,v2
-	lvx		v2,$idx,$key
-	addi		$idx,$idx,16
-	?vperm		v1,v1,v2,v5
-	v${n}cipher	v0,v0,v1
-	lvx		v1,$idx,$key
-	addi		$idx,$idx,16
-	bdnz		Loop_${dir}c
-
-	?vperm		v2,v2,v1,v5
-	v${n}cipher	v0,v0,v2
-	lvx		v2,$idx,$key
-	?vperm		v1,v1,v2,v5
-	v${n}cipherlast	v0,v0,v1
-
-	vspltisb	v2,-1
-	vxor		v1,v1,v1
-	li		$idx,15			# 15 is not typo
-	?vperm		v2,v1,v2,v3		# outmask
-	le?vxor		v3,v3,v4
-	lvx		v1,0,$out		# outhead
-	vperm		v0,v0,v0,v3		# rotate [and byte swap in LE]
-	vsel		v1,v1,v0,v2
-	lvx		v4,$idx,$out
-	stvx		v1,0,$out
-	vsel		v0,v0,v4,v2
-	stvx		v0,$idx,$out
-
-	mtspr		256,$vrsave
-	blr
-	.long		0
-	.byte		0,12,0x14,0,0,0,3,0
-	.long		0
-.size	.${prefix}_${dir}crypt,.-.${prefix}_${dir}crypt
-___
-}
-&gen_block("en");
-&gen_block("de");
-}}}
-
-my $consts=1;
-foreach(split("\n",$code)) {
-        s/\`([^\`]*)\`/eval($1)/geo;
-
-	# constants table endian-specific conversion
-	if ($consts && m/\.(long|byte)\s+(.+)\s+(\?[a-z]*)$/o) {
-	    my $conv=$3;
-	    my @bytes=();
-
-	    # convert to endian-agnostic format
-	    if ($1 eq "long") {
-	      foreach (split(/,\s*/,$2)) {
-		my $l = /^0/?oct:int;
-		push @bytes,($l>>24)&0xff,($l>>16)&0xff,($l>>8)&0xff,$l&0xff;
-	      }
-	    } else {
-		@bytes = map(/^0/?oct:int,split(/,\s*/,$2));
-	    }
-
-	    # little-endian conversion
-	    if ($flavour =~ /le$/o) {
-		SWITCH: for($conv)  {
-		    /\?inv/ && do   { @bytes=map($_^0xf,@bytes); last; };
-		    /\?rev/ && do   { @bytes=reverse(@bytes);    last; };
-		}
-	    }
-
-	    #emit
-	    print ".byte\t",join(',',map (sprintf("0x%02x",$_),@bytes)),"\n";
-	    next;
-	}
-	$consts=0 if (m/Lconsts:/o);	# end of table
-
-	# instructions prefixed with '?' are endian-specific and need
-	# to be adjusted accordingly...
-	if ($flavour =~ /le$/o) {	# little-endian
-	    s/le\?//o		or
-	    s/be\?/#be#/o	or
-	    s/\?lvsr/lvsl/o	or
-	    s/\?lvsl/lvsr/o	or
-	    s/\?(vperm\s+v[0-9]+,\s*)(v[0-9]+,\s*)(v[0-9]+,\s*)(v[0-9]+)/$1$3$2$4/o or
-	    s/\?(vsldoi\s+v[0-9]+,\s*)(v[0-9]+,)\s*(v[0-9]+,\s*)([0-9]+)/$1$3$2 16-$4/o or
-	    s/\?(vspltw\s+v[0-9]+,\s*)(v[0-9]+,)\s*([0-9])/$1$2 3-$3/o;
-	} else {			# big-endian
-	    s/le\?/#le#/o	or
-	    s/be\?//o		or
-	    s/\?([a-z]+)/$1/o;
-	}
-
-        print $_,"\n";
-}
-
-close STDOUT;
diff --git a/arch/powerpc/crypto/ghashp10-ppc.pl b/arch/powerpc/crypto/ghashp10-ppc.pl
deleted file mode 100644
index 27a6b0bec645f..0000000000000
--- a/arch/powerpc/crypto/ghashp10-ppc.pl
+++ /dev/null
@@ -1,370 +0,0 @@
-#!/usr/bin/env perl
-# SPDX-License-Identifier: GPL-2.0
-
-# This code is taken from the OpenSSL project but the author (Andy Polyakov)
-# has relicensed it under the GPLv2. Therefore this program is free software;
-# you can redistribute it and/or modify it under the terms of the GNU General
-# Public License version 2 as published by the Free Software Foundation.
-#
-# The original headers, including the original license headers, are
-# included below for completeness.
-
-# ====================================================================
-# Written by Andy Polyakov <appro@openssl.org> for the OpenSSL
-# project. The module is, however, dual licensed under OpenSSL and
-# CRYPTOGAMS licenses depending on where you obtain it. For further
-# details see https://www.openssl.org/~appro/cryptogams/.
-# ====================================================================
-#
-# GHASH for PowerISA v2.07.
-#
-# July 2014
-#
-# Accurate performance measurements are problematic, because it's
-# always virtualized setup with possibly throttled processor.
-# Relative comparison is therefore more informative. This initial
-# version is ~2.1x slower than hardware-assisted AES-128-CTR, ~12x
-# faster than "4-bit" integer-only compiler-generated 64-bit code.
-# "Initial version" means that there is room for futher improvement.
-
-$flavour=shift;
-$output =shift;
-
-if ($flavour =~ /64/) {
-	$SIZE_T=8;
-	$LRSAVE=2*$SIZE_T;
-	$STU="stdu";
-	$POP="ld";
-	$PUSH="std";
-} elsif ($flavour =~ /32/) {
-	$SIZE_T=4;
-	$LRSAVE=$SIZE_T;
-	$STU="stwu";
-	$POP="lwz";
-	$PUSH="stw";
-} else { die "nonsense $flavour"; }
-
-$0 =~ m/(.*[\/\\])[^\/\\]+$/; $dir=$1;
-( $xlate="${dir}ppc-xlate.pl" and -f $xlate ) or
-( $xlate="${dir}../../perlasm/ppc-xlate.pl" and -f $xlate) or
-die "can't locate ppc-xlate.pl";
-
-open STDOUT,"| $^X $xlate $flavour $output" || die "can't call $xlate: $!";
-
-my ($Xip,$Htbl,$inp,$len)=map("r$_",(3..6));	# argument block
-
-my ($Xl,$Xm,$Xh,$IN)=map("v$_",(0..3));
-my ($zero,$t0,$t1,$t2,$xC2,$H,$Hh,$Hl,$lemask)=map("v$_",(4..12));
-my ($Xl1,$Xm1,$Xh1,$IN1,$H2,$H2h,$H2l)=map("v$_",(13..19));
-my $vrsave="r12";
-my ($t4,$t5,$t6) = ($Hl,$H,$Hh);
-
-$code=<<___;
-.machine	"any"
-
-.text
-
-.globl	.gcm_init_p10
-	lis		r0,0xfff0
-	li		r8,0x10
-	mfspr		$vrsave,256
-	li		r9,0x20
-	mtspr		256,r0
-	li		r10,0x30
-	lvx_u		$H,0,r4			# load H
-	le?xor		r7,r7,r7
-	le?addi		r7,r7,0x8		# need a vperm start with 08
-	le?lvsr		5,0,r7
-	le?vspltisb	6,0x0f
-	le?vxor		5,5,6			# set a b-endian mask
-	le?vperm	$H,$H,$H,5
-
-	vspltisb	$xC2,-16		# 0xf0
-	vspltisb	$t0,1			# one
-	vaddubm		$xC2,$xC2,$xC2		# 0xe0
-	vxor		$zero,$zero,$zero
-	vor		$xC2,$xC2,$t0		# 0xe1
-	vsldoi		$xC2,$xC2,$zero,15	# 0xe1...
-	vsldoi		$t1,$zero,$t0,1		# ...1
-	vaddubm		$xC2,$xC2,$xC2		# 0xc2...
-	vspltisb	$t2,7
-	vor		$xC2,$xC2,$t1		# 0xc2....01
-	vspltb		$t1,$H,0		# most significant byte
-	vsl		$H,$H,$t0		# H<<=1
-	vsrab		$t1,$t1,$t2		# broadcast carry bit
-	vand		$t1,$t1,$xC2
-	vxor		$H,$H,$t1		# twisted H
-
-	vsldoi		$H,$H,$H,8		# twist even more ...
-	vsldoi		$xC2,$zero,$xC2,8	# 0xc2.0
-	vsldoi		$Hl,$zero,$H,8		# ... and split
-	vsldoi		$Hh,$H,$zero,8
-
-	stvx_u		$xC2,0,r3		# save pre-computed table
-	stvx_u		$Hl,r8,r3
-	stvx_u		$H, r9,r3
-	stvx_u		$Hh,r10,r3
-
-	mtspr		256,$vrsave
-	blr
-	.long		0
-	.byte		0,12,0x14,0,0,0,2,0
-	.long		0
-.size	.gcm_init_p10,.-.gcm_init_p10
-
-.globl	.gcm_init_htable
-	lis		r0,0xfff0
-	li		r8,0x10
-	mfspr		$vrsave,256
-	li		r9,0x20
-	mtspr		256,r0
-	li		r10,0x30
-	lvx_u		$H,0,r4			# load H
-
-	vspltisb	$xC2,-16		# 0xf0
-	vspltisb	$t0,1			# one
-	vaddubm		$xC2,$xC2,$xC2		# 0xe0
-	vxor		$zero,$zero,$zero
-	vor		$xC2,$xC2,$t0		# 0xe1
-	vsldoi		$xC2,$xC2,$zero,15	# 0xe1...
-	vsldoi		$t1,$zero,$t0,1		# ...1
-	vaddubm		$xC2,$xC2,$xC2		# 0xc2...
-	vspltisb	$t2,7
-	vor		$xC2,$xC2,$t1		# 0xc2....01
-	vspltb		$t1,$H,0		# most significant byte
-	vsl		$H,$H,$t0		# H<<=1
-	vsrab		$t1,$t1,$t2		# broadcast carry bit
-	vand		$t1,$t1,$xC2
-	vxor		$IN,$H,$t1		# twisted H
-
-	vsldoi		$H,$IN,$IN,8		# twist even more ...
-	vsldoi		$xC2,$zero,$xC2,8	# 0xc2.0
-	vsldoi		$Hl,$zero,$H,8		# ... and split
-	vsldoi		$Hh,$H,$zero,8
-
-	stvx_u		$xC2,0,r3		# save pre-computed table
-	stvx_u		$Hl,r8,r3
-	li		r8,0x40
-	stvx_u		$H, r9,r3
-	li		r9,0x50
-	stvx_u		$Hh,r10,r3
-	li		r10,0x60
-
-	vpmsumd		$Xl,$IN,$Hl		# H.lo·H.lo
-	vpmsumd		$Xm,$IN,$H		# H.hi·H.lo+H.lo·H.hi
-	vpmsumd		$Xh,$IN,$Hh		# H.hi·H.hi
-
-	vpmsumd		$t2,$Xl,$xC2		# 1st reduction phase
-
-	vsldoi		$t0,$Xm,$zero,8
-	vsldoi		$t1,$zero,$Xm,8
-	vxor		$Xl,$Xl,$t0
-	vxor		$Xh,$Xh,$t1
-
-	vsldoi		$Xl,$Xl,$Xl,8
-	vxor		$Xl,$Xl,$t2
-
-	vsldoi		$t1,$Xl,$Xl,8		# 2nd reduction phase
-	vpmsumd		$Xl,$Xl,$xC2
-	vxor		$t1,$t1,$Xh
-	vxor		$IN1,$Xl,$t1
-
-	vsldoi		$H2,$IN1,$IN1,8
-	vsldoi		$H2l,$zero,$H2,8
-	vsldoi		$H2h,$H2,$zero,8
-
-	stvx_u		$H2l,r8,r3		# save H^2
-	li		r8,0x70
-	stvx_u		$H2,r9,r3
-	li		r9,0x80
-	stvx_u		$H2h,r10,r3
-	li		r10,0x90
-
-	vpmsumd		$Xl,$IN,$H2l		# H.lo·H^2.lo
-	 vpmsumd	$Xl1,$IN1,$H2l		# H^2.lo·H^2.lo
-	vpmsumd		$Xm,$IN,$H2		# H.hi·H^2.lo+H.lo·H^2.hi
-	 vpmsumd	$Xm1,$IN1,$H2		# H^2.hi·H^2.lo+H^2.lo·H^2.hi
-	vpmsumd		$Xh,$IN,$H2h		# H.hi·H^2.hi
-	 vpmsumd	$Xh1,$IN1,$H2h		# H^2.hi·H^2.hi
-
-	vpmsumd		$t2,$Xl,$xC2		# 1st reduction phase
-	 vpmsumd	$t6,$Xl1,$xC2		# 1st reduction phase
-
-	vsldoi		$t0,$Xm,$zero,8
-	vsldoi		$t1,$zero,$Xm,8
-	 vsldoi		$t4,$Xm1,$zero,8
-	 vsldoi		$t5,$zero,$Xm1,8
-	vxor		$Xl,$Xl,$t0
-	vxor		$Xh,$Xh,$t1
-	 vxor		$Xl1,$Xl1,$t4
-	 vxor		$Xh1,$Xh1,$t5
-
-	vsldoi		$Xl,$Xl,$Xl,8
-	 vsldoi		$Xl1,$Xl1,$Xl1,8
-	vxor		$Xl,$Xl,$t2
-	 vxor		$Xl1,$Xl1,$t6
-
-	vsldoi		$t1,$Xl,$Xl,8		# 2nd reduction phase
-	 vsldoi		$t5,$Xl1,$Xl1,8		# 2nd reduction phase
-	vpmsumd		$Xl,$Xl,$xC2
-	 vpmsumd	$Xl1,$Xl1,$xC2
-	vxor		$t1,$t1,$Xh
-	 vxor		$t5,$t5,$Xh1
-	vxor		$Xl,$Xl,$t1
-	 vxor		$Xl1,$Xl1,$t5
-
-	vsldoi		$H,$Xl,$Xl,8
-	 vsldoi		$H2,$Xl1,$Xl1,8
-	vsldoi		$Hl,$zero,$H,8
-	vsldoi		$Hh,$H,$zero,8
-	 vsldoi		$H2l,$zero,$H2,8
-	 vsldoi		$H2h,$H2,$zero,8
-
-	stvx_u		$Hl,r8,r3		# save H^3
-	li		r8,0xa0
-	stvx_u		$H,r9,r3
-	li		r9,0xb0
-	stvx_u		$Hh,r10,r3
-	li		r10,0xc0
-	 stvx_u		$H2l,r8,r3		# save H^4
-	 stvx_u		$H2,r9,r3
-	 stvx_u		$H2h,r10,r3
-
-	mtspr		256,$vrsave
-	blr
-	.long		0
-	.byte		0,12,0x14,0,0,0,2,0
-	.long		0
-.size	.gcm_init_htable,.-.gcm_init_htable
-
-.globl	.gcm_gmult_p10
-	lis		r0,0xfff8
-	li		r8,0x10
-	mfspr		$vrsave,256
-	li		r9,0x20
-	mtspr		256,r0
-	li		r10,0x30
-	lvx_u		$IN,0,$Xip		# load Xi
-
-	lvx_u		$Hl,r8,$Htbl		# load pre-computed table
-	 le?lvsl	$lemask,r0,r0
-	lvx_u		$H, r9,$Htbl
-	 le?vspltisb	$t0,0x07
-	lvx_u		$Hh,r10,$Htbl
-	 le?vxor	$lemask,$lemask,$t0
-	lvx_u		$xC2,0,$Htbl
-	 le?vperm	$IN,$IN,$IN,$lemask
-	vxor		$zero,$zero,$zero
-
-	vpmsumd		$Xl,$IN,$Hl		# H.lo·Xi.lo
-	vpmsumd		$Xm,$IN,$H		# H.hi·Xi.lo+H.lo·Xi.hi
-	vpmsumd		$Xh,$IN,$Hh		# H.hi·Xi.hi
-
-	vpmsumd		$t2,$Xl,$xC2		# 1st phase
-
-	vsldoi		$t0,$Xm,$zero,8
-	vsldoi		$t1,$zero,$Xm,8
-	vxor		$Xl,$Xl,$t0
-	vxor		$Xh,$Xh,$t1
-
-	vsldoi		$Xl,$Xl,$Xl,8
-	vxor		$Xl,$Xl,$t2
-
-	vsldoi		$t1,$Xl,$Xl,8		# 2nd phase
-	vpmsumd		$Xl,$Xl,$xC2
-	vxor		$t1,$t1,$Xh
-	vxor		$Xl,$Xl,$t1
-
-	le?vperm	$Xl,$Xl,$Xl,$lemask
-	stvx_u		$Xl,0,$Xip		# write out Xi
-
-	mtspr		256,$vrsave
-	blr
-	.long		0
-	.byte		0,12,0x14,0,0,0,2,0
-	.long		0
-.size	.gcm_gmult_p10,.-.gcm_gmult_p10
-
-.globl	.gcm_ghash_p10
-	lis		r0,0xfff8
-	li		r8,0x10
-	mfspr		$vrsave,256
-	li		r9,0x20
-	mtspr		256,r0
-	li		r10,0x30
-	lvx_u		$Xl,0,$Xip		# load Xi
-
-	lvx_u		$Hl,r8,$Htbl		# load pre-computed table
-	 le?lvsl	$lemask,r0,r0
-	lvx_u		$H, r9,$Htbl
-	 le?vspltisb	$t0,0x07
-	lvx_u		$Hh,r10,$Htbl
-	 le?vxor	$lemask,$lemask,$t0
-	lvx_u		$xC2,0,$Htbl
-	 le?vperm	$Xl,$Xl,$Xl,$lemask
-	vxor		$zero,$zero,$zero
-
-	lvx_u		$IN,0,$inp
-	addi		$inp,$inp,16
-	subi		$len,$len,16
-	 le?vperm	$IN,$IN,$IN,$lemask
-	vxor		$IN,$IN,$Xl
-	b		Loop
-
-.align	5
-Loop:
-	 subic		$len,$len,16
-	vpmsumd		$Xl,$IN,$Hl		# H.lo·Xi.lo
-	 subfe.		r0,r0,r0		# borrow?-1:0
-	vpmsumd		$Xm,$IN,$H		# H.hi·Xi.lo+H.lo·Xi.hi
-	 and		r0,r0,$len
-	vpmsumd		$Xh,$IN,$Hh		# H.hi·Xi.hi
-	 add		$inp,$inp,r0
-
-	vpmsumd		$t2,$Xl,$xC2		# 1st phase
-
-	vsldoi		$t0,$Xm,$zero,8
-	vsldoi		$t1,$zero,$Xm,8
-	vxor		$Xl,$Xl,$t0
-	vxor		$Xh,$Xh,$t1
-
-	vsldoi		$Xl,$Xl,$Xl,8
-	vxor		$Xl,$Xl,$t2
-	 lvx_u		$IN,0,$inp
-	 addi		$inp,$inp,16
-
-	vsldoi		$t1,$Xl,$Xl,8		# 2nd phase
-	vpmsumd		$Xl,$Xl,$xC2
-	 le?vperm	$IN,$IN,$IN,$lemask
-	vxor		$t1,$t1,$Xh
-	vxor		$IN,$IN,$t1
-	vxor		$IN,$IN,$Xl
-	beq		Loop			# did $len-=16 borrow?
-
-	vxor		$Xl,$Xl,$t1
-	le?vperm	$Xl,$Xl,$Xl,$lemask
-	stvx_u		$Xl,0,$Xip		# write out Xi
-
-	mtspr		256,$vrsave
-	blr
-	.long		0
-	.byte		0,12,0x14,0,0,0,4,0
-	.long		0
-.size	.gcm_ghash_p10,.-.gcm_ghash_p10
-
-.asciz  "GHASH for PowerISA 2.07, CRYPTOGAMS by <appro\@openssl.org>"
-.align  2
-___
-
-foreach (split("\n",$code)) {
-	if ($flavour =~ /le$/o) {	# little-endian
-	    s/le\?//o		or
-	    s/be\?/#be#/o;
-	} else {
-	    s/le\?/#le#/o	or
-	    s/be\?//o;
-	}
-	print $_,"\n";
-}
-
-close STDOUT; # enforce flush
diff --git a/crypto/Kconfig b/crypto/Kconfig
index 6ccbfc3da7e87..0a748f59a0c8c 100644
--- a/crypto/Kconfig
+++ b/crypto/Kconfig
@@ -1327,9 +1327,6 @@ if !KMSAN # avoid false positives from assembly
 if ARM64
 source "arch/arm64/crypto/Kconfig"
 endif
-if PPC
-source "arch/powerpc/crypto/Kconfig"
-endif
 if RISCV
 source "arch/riscv/crypto/Kconfig"
 endif
diff --git a/crypto/aes.c b/crypto/aes.c
index 9812f329d8cbf..5d45de5fa3389 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -1211,21 +1211,14 @@ static __maybe_unused int crypto_aes_ccm_decrypt(struct aead_request *req)
 }
 
 static struct aead_alg aead_algs[] = {
-	/*
-	 * Don't register library-based "gcm(aes)" and "rfc4106(gcm(aes))" on
-	 * architectures where they might block a "better" implementation from
-	 * being instantiated via the "gcm" and "rfc4106" templates.  These
-	 * exclusions are temporary and will go away as the arch-optimized AES
-	 * code is migrated into the library.
-	 */
-#if IS_ENABLED(CONFIG_CRYPTO_GCM) && \
-	!IS_ENABLED(CONFIG_PPC)
+#if IS_ENABLED(CONFIG_CRYPTO_GCM)
 	{
 		.base.cra_name = "gcm(aes)",
 		.base.cra_driver_name = "gcm-aes-lib",
 		/* 10 above gcm_base(ctr-aes-lib,ghash-lib) */
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_PPC) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
@@ -1247,6 +1240,7 @@ static struct aead_alg aead_algs[] = {
 		/* 10 above rfc4106(gcm-aes-lib) */
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_PPC) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index 1836fe3850257..d062c6f5a7a59 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -87,6 +87,9 @@ libaes-y += powerpc/aes-spe-core.o \
 	    powerpc/aes-tab-4k.o
 else
 libaes-y += powerpc/aesp8-ppc.o
+ifneq ($(CONFIG_CRYPTO_LIB_AES_GCM),)
+libaes-$(CONFIG_CPU_LITTLE_ENDIAN) += powerpc/aes-gcm-p10.o
+endif
 quiet_cmd_perlasm_aes = PERLASM $@
       cmd_perlasm_aes = $(PERL) $< $(ppc64-perlasm-flavour-y) $@
 # Use if_changed instead of cmd, in case the flavour changed.
diff --git a/arch/powerpc/crypto/aes-gcm-p10.S b/lib/crypto/powerpc/aes-gcm-p10.S
similarity index 65%
rename from arch/powerpc/crypto/aes-gcm-p10.S
rename to lib/crypto/powerpc/aes-gcm-p10.S
index 17f0444d0b565..24c2dab3dcbcb 100644
--- a/arch/powerpc/crypto/aes-gcm-p10.S
+++ b/lib/crypto/powerpc/aes-gcm-p10.S
@@ -77,19 +77,19 @@
 	SAVE_GPR 23, 184, 1
 	SAVE_GPR 24, 192, 1
 
-	addi	9, 1, 256
-	SAVE_VRS 20, 0, 9
-	SAVE_VRS 21, 16, 9
-	SAVE_VRS 22, 32, 9
-	SAVE_VRS 23, 48, 9
-	SAVE_VRS 24, 64, 9
-	SAVE_VRS 25, 80, 9
-	SAVE_VRS 26, 96, 9
-	SAVE_VRS 27, 112, 9
-	SAVE_VRS 28, 128, 9
-	SAVE_VRS 29, 144, 9
-	SAVE_VRS 30, 160, 9
-	SAVE_VRS 31, 176, 9
+	addi	10, 1, 256
+	SAVE_VRS 20, 0, 10
+	SAVE_VRS 21, 16, 10
+	SAVE_VRS 22, 32, 10
+	SAVE_VRS 23, 48, 10
+	SAVE_VRS 24, 64, 10
+	SAVE_VRS 25, 80, 10
+	SAVE_VRS 26, 96, 10
+	SAVE_VRS 27, 112, 10
+	SAVE_VRS 28, 128, 10
+	SAVE_VRS 29, 144, 10
+	SAVE_VRS 30, 160, 10
+	SAVE_VRS 31, 176, 10
 .endm # SAVE_REGS
 
 .macro RESTORE_REGS
@@ -124,14 +124,6 @@
 	mtlr 0
 .endm # RESTORE_REGS
 
-# 4x loops
-.macro AES_CIPHER_4x _VCIPHER ST r
-	\_VCIPHER	\ST, \ST, \r
-	\_VCIPHER	\ST+1, \ST+1, \r
-	\_VCIPHER	\ST+2, \ST+2, \r
-	\_VCIPHER	\ST+3, \ST+3, \r
-.endm
-
 # 8x loops
 .macro AES_CIPHER_8x _VCIPHER ST r
 	\_VCIPHER	\ST, \ST, \r
@@ -263,39 +255,39 @@
 # Hash keys = v3 - v14
 #
 .macro LOAD_HASH_TABLE
-	# Load Xi
-	lxvb16x	32, 0, 8	# load Xi
-
-	# load Hash - h^4, h^3, h^2, h
+	# Load ghash_acc from r8.  On little-endian, lxv reverses the 16 bytes
+	# relative to lxvb16x, converting from POLYVAL format to GHASH format.
+	lxv	32+0, 0(8)
+
+	# Load htable (H poly, H, H^2, H^3, H^4) from r9
+	lxvd2x	2+32, 0, 9	# H Poli
+	li	10, 16
+	lxvd2x	3+32, 10, 9	# Hl
 	li	10, 32
-	lxvd2x	2+32, 10, 8	# H Poli
+	lxvd2x	4+32, 10, 9	# H
 	li	10, 48
-	lxvd2x	3+32, 10, 8	# Hl
+	lxvd2x	5+32, 10, 9	# Hh
+
 	li	10, 64
-	lxvd2x	4+32, 10, 8	# H
+	lxvd2x	6+32, 10, 9	# H^2l
 	li	10, 80
-	lxvd2x	5+32, 10, 8	# Hh
-
+	lxvd2x	7+32, 10, 9	# H^2
 	li	10, 96
-	lxvd2x	6+32, 10, 8	# H^2l
+	lxvd2x	8+32, 10, 9	# H^2h
+
 	li	10, 112
-	lxvd2x	7+32, 10, 8	# H^2
+	lxvd2x	9+32, 10, 9	# H^3l
 	li	10, 128
-	lxvd2x	8+32, 10, 8	# H^2h
-
+	lxvd2x	10+32, 10, 9	# H^3
 	li	10, 144
-	lxvd2x	9+32, 10, 8	# H^3l
+	lxvd2x	11+32, 10, 9	# H^3h
+
 	li	10, 160
-	lxvd2x	10+32, 10, 8	# H^3
+	lxvd2x	12+32, 10, 9	# H^4l
 	li	10, 176
-	lxvd2x	11+32, 10, 8	# H^3h
-
+	lxvd2x	13+32, 10, 9	# H^4
 	li	10, 192
-	lxvd2x	12+32, 10, 8	# H^4l
-	li	10, 208
-	lxvd2x	13+32, 10, 8	# H^4
-	li	10, 224
-	lxvd2x	14+32, 10, 8	# H^4h
+	lxvd2x	14+32, 10, 9	# H^4h
 .endm
 
 ################################################################################
@@ -306,13 +298,7 @@
 #
 ################################################################################
 SYM_FUNC_START_LOCAL(aes_gcm_crypt_1x)
-
-	cmpdi	5, 16
-	bge	__More_1x
-	blr
-__More_1x:
-	li      10, 16
-	divdu   12, 5, 10
+	srdi	12, 5, 4
 
 	xxlxor	32+15, 32+30, 0
 
@@ -328,10 +314,6 @@ __More_1x:
 	lwz	23, 240(6)	# n rounds
 	addi	22, 23, -9	# remaing AES rounds
 
-	cmpdi	12, 0
-	bgt	__Loop_1x
-	blr
-
 __Loop_1x:
 	mtctr	22
 	addi	10, 6, 144
@@ -365,302 +347,35 @@ __Encrypt_1x:
 	vxor	15, 15, 0
 	PPC_GHASH1x 0, 15
 
-	addi	5, 5, -16
-	addi	11, 11, 16
-
 	vadduwm 30, 30, 31		# IV + counter
 	xxlxor	32+15, 32+30, 0
 	addi	12, 12, -1
 	cmpdi	12, 0
 	bgt	__Loop_1x
 
-	stxvb16x 32+30, 0, 7		# update IV
-	stxvb16x 32+0, 0, 8		# update Xi
-	blr
+	b	aes_gcm_out
 SYM_FUNC_END(aes_gcm_crypt_1x)
 
 ################################################################################
-# Process a normal partial block when we come here.
-#  Compute partial mask, Load and store partial block to stack.
-#  Update partial_len and pblock.
-#  pblock is (encrypted ^ AES state) for encrypt
-#        and (input ^ AES state) for decrypt.
+# aes_p10_gcm_encrypt (const u8 *in, u8 *out, size_t len,
+#               const struct p8_aes_key *key, const __be32 ctr32[4],
+#               struct polyval_elem *ghash_acc, const u64 htable[13][2]);
 #
-################################################################################
-SYM_FUNC_START_LOCAL(__Process_partial)
-
-	# create partial mask
-	vspltisb 16, -1
-	li	12, 16
-	sub	12, 12, 5
-	sldi	12, 12, 3
-	mtvsrdd	32+17, 0, 12
-	vslo	16, 16, 17		# partial block mask
-
-	lxvb16x 11, 0, 14		# load partial block
-	xxland	11, 11, 32+16
-
-	# AES crypt partial
-	xxlxor	32+15, 32+30, 0
-	lwz	23, 240(6)		# n rounds
-	addi	22, 23, -1		# loop - 1
-	mtctr	22
-	addi	10, 6, 16
-
-__Loop_aes_pstate:
-	lxv	32+1, 0(10)
-	vcipher	15, 15, 1
-	addi	10, 10, 16
-	bdnz	__Loop_aes_pstate
-	lxv	32+1, 0(10)		# last round key
-	vcipherlast 15, 15, 1
-
-	xxlxor	32+15, 32+15, 11
-	vand	15, 15, 16
-
-	# AES crypt output v15
-	# Write partial
-	li	10, 224
-	stxvb16x 15+32, 10, 1		# write v15 to stack
-	addi	10, 1, 223
-	addi	12, 9, -1
-        mtctr	5			# partial block len
-__Write_partial:
-        lbzu	22, 1(10)
-	stbu	22, 1(12)
-        bdnz	__Write_partial
-
-	cmpdi	24, 0			# decrypt?
-	bne	__Encrypt_partial
-	xxlor	32+15, 11, 11		# decrypt using the input block
-__Encrypt_partial:
-	#vxor	15, 15, 0		# ^ previous hash
-	#PPC_GHASH1x 0, 15
-
-	add	14, 14, 5
-	add	9, 9, 5
-	std	5, 56(7)		# update partial
-	sub	11, 11, 5
-	li	5, 0			# done last byte
-
-	#
-	# Don't increase IV since this is the last partial.
-	# It should get updated in gcm_update if no more data blocks.
-	#vadduwm	30, 30, 31		# increase IV
-	stxvb16x 32+30, 0, 7		# update IV
-	li	10, 64
-	stxvb16x 32+0, 0, 8		# Update X1
-	stxvb16x 32+15, 10, 7		# Update pblock
-	blr
-SYM_FUNC_END(__Process_partial)
-
-################################################################################
-# Combine partial blocks and ghash when we come here.
-#
-# The partial block has to be shifted to the right location to encrypt/decrypt
-# and compute ghash if combing the previous partial block is needed.
-# - Compute ghash for a full block. Clear Partial_len and pblock. Update IV.
-#   Write Xi.
-# - Don't compute ghash if not full block.  gcm_update will take care of it
-#   is the last block. Update Partial_len and pblock.
-#
-################################################################################
-SYM_FUNC_START_LOCAL(__Combine_partial)
-
-	ld	12, 56(7)
-	mr	21, 5			# these bytes to be processed
-
-	li	17, 0
-	li	16, 16
-	sub	22, 16, 12		# bytes to complete a block
-	sub	17, 22, 5		# remaining bytes in a block
-	cmpdi	5, 16
-	ble	__Inp_msg_less16
-	li	17, 0
-	mr	21, 22
-	b	__Combine_continue
-__Inp_msg_less16:
-	cmpd	22, 5
-	bgt	__Combine_continue
-	li	17, 0
-	mr	21, 22			# these bytes to be processed
-
-__Combine_continue:
-	# load msg and shift to the proper location and mask
-	vspltisb 16, -1
-	sldi	15, 12, 3
-	mtvsrdd	32+17, 0, 15
-	vslo	16, 16, 17
-	vsro	16, 16, 17
-	sldi	15, 17, 3
-	mtvsrdd	32+17, 0, 15
-	vsro	16, 16, 17
-	vslo	16, 16, 17		# mask
-
-	lxvb16x 32+19, 0, 14		# load partial block
-	sldi	15, 12, 3
-	mtvsrdd	32+17, 0, 15
-	vsro	19, 19, 17		# 0x00..xxxx??..??
-	sldi	15, 17, 3
-	mtvsrdd	32+17, 0, 15
-	vsro	19, 19, 17		# 0x00..xxxx
-	vslo	19, 19, 17		# shift back to form 0x00..xxxx00..00
-
-	# AES crypt partial
-	xxlxor	32+15, 32+30, 0
-	lwz	23, 240(6)	# n rounds
-	addi	22, 23, -1	# loop - 1
-	mtctr	22
-	addi	10, 6, 16
-
-__Loop_aes_cpstate:
-	lxv	32+1, 0(10)
-	vcipher	15, 15, 1
-	addi	10, 10, 16
-	bdnz	__Loop_aes_cpstate
-	lxv	32+1, 0(10)		# last round key
-	vcipherlast 15, 15, 1
-
-	vxor	15, 15, 19
-	vand	15, 15, 16
-
-	# AES crypt output v15
-	# Write partial
-	li	10, 224
-	stxvb16x 15+32, 10, 1		# write v15 to stack
-	addi	10, 1, 223
-	add	10, 10, 12		# add offset
-	addi	15, 9, -1
-        mtctr	21			# partial block len
-__Write_combine_partial:
-        lbzu	22, 1(10)
-	stbu	22, 1(15)
-        bdnz	__Write_combine_partial
-
-	add	14, 14, 21
-	add	11, 11, 21
-	add	9, 9, 21
-	sub	5, 5, 21
-
-	# Encrypt/Decrypt?
-	cmpdi	24, 0			# decrypt?
-	bne	__Encrypt_combine_partial
-	vmr	15, 19		# decrypt using the input block
-
-__Encrypt_combine_partial:
-	#
-	# Update partial flag and combine ghash.
-__Update_partial_ghash:
-	li	10, 64
-	lxvb16x 32+17, 10, 7		# load previous pblock
-	add	12, 12, 21		# combined pprocessed
-	vxor	15, 15, 17		# combined pblock
-
-	cmpdi	12, 16
-	beq	__Clear_partial_flag
-	std	12, 56(7)		# update partial len
-	stxvb16x 32+15, 10, 7		# Update current pblock
-	blr
-
-__Clear_partial_flag:
-	li	12, 0
-	std	12, 56(7)
-	# Update IV and ghash here
-	vadduwm	30, 30, 31		# increase IV
-	stxvb16x 32+30, 0, 7		# update IV
-
-	# v15 either is either (input blockor encrypted)^(AES state)
-	vxor	15, 15, 0
-	PPC_GHASH1x 0, 15
-	stxvb16x 32+0, 10, 7		# update pblock for debug?
-	stxvb16x 32+0, 0, 8		# update Xi
-	blr
-SYM_FUNC_END(__Combine_partial)
-
-################################################################################
-# gcm_update(iv, Xi) - compute last hash
-#
-################################################################################
-SYM_FUNC_START(gcm_update)
-
-	ld	10, 56(3)
-	cmpdi	10, 0
-	beq	__no_update
-
-	lxvb16x	32, 0, 4	# load Xi
-	# load Hash - h^4, h^3, h^2, h
-	li	10, 32
-	lxvd2x	2+32, 10, 4	# H Poli
-	li	10, 48
-	lxvd2x	3+32, 10, 4	# Hl
-	li	10, 64
-	lxvd2x	4+32, 10, 4	# H
-	li	10, 80
-	lxvd2x	5+32, 10, 4	# Hh
-
-	mflr	0
-	bcl	20, 31, $+4
-1:
-	mflr	11
-	mtlr	0
-	addi	11, 11, .Lpermx - 1b
-	lxv	10, 0(11)	# vs10: vpermxor vector
-
-	li	9, 64
-	lxvb16x 32+6, 9, 3		# load pblock
-	vxor	6, 6, 0
-
-	vxor	1, 1, 1
-	vpmsumd	12, 3, 6		# L
-	vpmsumd	13, 4, 6		# M
-	vpmsumd	14, 5, 6		# H
-	vpmsumd	17, 12, 2		# reduction
-	vsldoi	15, 13, 1, 8		# mL
-	vsldoi	16, 1, 13, 8		# mH
-	vxor	12, 12, 15		# LL + LL
-	vxor	14, 14, 16		# HH + HH
-	xxlor	32+15, 10, 10
-	vpermxor 12, 12, 17, 15
-	vsldoi	13, 12, 12, 8		# swap
-	vpmsumd	12, 12, 2		# reduction
-	vxor	13, 13, 14
-	vxor	7, 12, 13
-
-	#vxor	0, 0, 0
-	#stxvb16x 32+0, 9, 3
-	li	10, 0
-	std	10, 56(3)
-	stxvb16x 32+7, 0, 4
-
-__no_update:
-	blr
-SYM_FUNC_END(gcm_update)
-
-################################################################################
-# aes_p10_gcm_encrypt (const void *inp, void *out, size_t len,
-#               const char *rk, unsigned char iv[16], void *Xip);
-#
-#    r3 - inp
+#    r3 - in
 #    r4 - out
-#    r5 - len
-#    r6 - AES round keys
-#    r7 - iv and other data
-#    r8 - Xi, HPoli, hash keys
-#
-#    rounds is at offset 240 in rk
-#    Xi is at 0 in gcm_table (Xip).
+#    r5 - len (must be > 0 and a multiple of 16)
+#    r6 - AES round keys (nrounds at offset 240)
+#    r7 - initial counter (ctr32)
+#    r8 - ghash_acc (in POLYVAL format)
+#    r9 - htable (13 entries)
 #
 ################################################################################
 SYM_FUNC_START(aes_p10_gcm_encrypt)
-
-	cmpdi	5, 0
-	ble	__Invalid_msg_len
-
 	SAVE_REGS
 	LOAD_HASH_TABLE
 
-	# initialize ICB: GHASH( IV ), IV - r7
-	lxvb16x	30+32, 0, 7	# load IV  - v30
+	# load initial counter (ctr32) from r7
+	lxvb16x	30+32, 0, 7	# load ctr32 - v30
 
 	mr	14, 3
 	mr	9, 4
@@ -675,7 +390,6 @@ SYM_FUNC_START(aes_p10_gcm_encrypt)
 	mflr	11
 	addi	11, 11, .Lpermx - 1b
 	lxv	10, 0(11)	# vs10: vpermxor vector
-	li	11, 0
 
 	# load 9 round keys to VSR
 	lxv	0, 0(6)			# round key 0
@@ -692,23 +406,15 @@ SYM_FUNC_START(aes_p10_gcm_encrypt)
 	lwz	23, 240(6)		# n rounds
 	li	24, 1			# encrypt
 
-__Process_encrypt:
-	#
-	# Process different blocks
-	#
-	ld	12, 56(7)
-	cmpdi	12, 0
-	bgt	__Do_combine_enc
 	cmpdi	5, 128
-	blt	__Process_more_enc
+	blt	aes_gcm_crypt_1x
 
 #
 # Process 8x AES/GCM blocks
 #
 __Process_8x_enc:
 	# 8x blcoks
-	li	10, 128
-	divdu	12, 5, 10	# n 128 bytes-blocks
+	srdi	12, 5, 7	# n 128 bytes-blocks
 
 	addi	12, 12, -1	# loop - 1
 
@@ -832,7 +538,6 @@ __Loop_8x_block_enc:
 	vxor	22, 22, 27
 
 	addi    5, 5, -128
-	addi    11, 11, 128
 
 	LOOP_8AES_STATE			# process 8 AES keys
 	mtctr	22			# AES key loop
@@ -893,13 +598,7 @@ __Finish_ghash:
 	vxor	19, 19, 0
 	PPC_GHASH4x 0, 19, 20, 21, 22
 
-	xxlor	30+32, 9, 9		# last ctr
-	vadduwm	30, 30, 31		# increase ctr
-	stxvb16x 32+30, 0, 7		# update IV
-	stxvb16x 32+0, 0, 8		# update Xi
-
 	addi    5, 5, -128
-	addi    11, 11, 128
 
 	#
 	# Done 8x blocks
@@ -908,39 +607,25 @@ __Finish_ghash:
 	cmpdi   5, 0
 	beq     aes_gcm_out
 
-__Process_more_enc:
-	li	24, 1			# encrypt
-	bl	aes_gcm_crypt_1x
-	cmpdi   5, 0
-	beq     aes_gcm_out
-
-	bl	__Process_partial
-	cmpdi   5, 0
-	beq     aes_gcm_out
-__Do_combine_enc:
-	bl	__Combine_partial
-	cmpdi	5, 0
-	bgt	__Process_encrypt
-	b	aes_gcm_out
+	xxlor	30+32, 9, 9		# last ctr
+	vadduwm	30, 30, 31		# increase ctr
+	b	aes_gcm_crypt_1x
 
 SYM_FUNC_END(aes_p10_gcm_encrypt)
 
 ################################################################################
-# aes_p10_gcm_decrypt (const void *inp, void *out, size_t len,
-#               const char *rk, unsigned char iv[16], void *Xip);
+# aes_p10_gcm_decrypt (const u8 *in, u8 *out, size_t len,
+#               const struct p8_aes_key *key, const __be32 ctr32[4],
+#               struct polyval_elem *ghash_acc, const u64 htable[13][2]);
 # 8x Decrypt
 #
 ################################################################################
 SYM_FUNC_START(aes_p10_gcm_decrypt)
-
-	cmpdi	5, 0
-	ble	__Invalid_msg_len
-
 	SAVE_REGS
 	LOAD_HASH_TABLE
 
-	# initialize ICB: GHASH( IV ), IV - r7
-	lxvb16x	30+32, 0, 7	# load IV  - v30
+	# load initial counter (ctr32) from r7
+	lxvb16x	30+32, 0, 7	# load ctr32 - v30
 
 	mr	14, 3
 	mr	9, 4
@@ -955,7 +640,6 @@ SYM_FUNC_START(aes_p10_gcm_decrypt)
 	mflr	11
 	addi	11, 11, .Lpermx - 1b
 	lxv	10, 0(11)	# vs10: vpermxor vector
-	li	11, 0
 
 	# load 9 round keys to VSR
 	lxv	0, 0(6)			# round key 0
@@ -972,23 +656,15 @@ SYM_FUNC_START(aes_p10_gcm_decrypt)
 	lwz	23, 240(6)		# n rounds
 	li	24, 0			# decrypt
 
-__Process_decrypt:
-	#
-	# Process different blocks
-	#
-	ld	12, 56(7)
-	cmpdi	12, 0
-	bgt	__Do_combine_dec
 	cmpdi	5, 128
-	blt	__Process_more_dec
+	blt	aes_gcm_crypt_1x
 
 #
 # Process 8x AES/GCM blocks
 #
 __Process_8x_dec:
 	# 8x blcoks
-	li	10, 128
-	divdu	12, 5, 10	# n 128 bytes-blocks
+	srdi	12, 5, 7	# n 128 bytes-blocks
 
 	addi	12, 12, -1	# loop - 1
 
@@ -1122,7 +798,6 @@ __Loop_8x_block_dec:
 	vxor	22, 22, 27
 
 	addi    5, 5, -128
-	addi    11, 11, 128
 
 	LOOP_8AES_STATE			# process 8 AES keys
 	mtctr	22			# AES key loop
@@ -1177,7 +852,6 @@ __Finish_ghash_dec:
 	stxvb16x 54, 21, 9	# store output
 	addi	9, 9, 128
 
-	#vmr	15, 23
 	vxor	15, 23, 0
 	vmr	16, 24
 	vmr	17, 25
@@ -1187,19 +861,12 @@ __Finish_ghash_dec:
 	vmr	21, 29
 	vmr	22, 30
 
-	#vxor	15, 15, 0
 	PPC_GHASH4x 0, 15, 16, 17, 18
 
 	vxor	19, 19, 0
 	PPC_GHASH4x 0, 19, 20, 21, 22
 
-	xxlor	30+32, 9, 9		# last ctr
-	vadduwm	30, 30, 31		# increase ctr
-	stxvb16x 32+30, 0, 7		# update IV
-	stxvb16x 32+0, 0, 8		# update Xi
-
 	addi    5, 5, -128
-	addi    11, 11, 128
 
 	#
 	# Done 8x blocks
@@ -1208,32 +875,15 @@ __Finish_ghash_dec:
 	cmpdi   5, 0
 	beq     aes_gcm_out
 
-__Process_more_dec:
-	li	24, 0			# decrypt
-	bl	aes_gcm_crypt_1x
-	cmpdi   5, 0
-	beq     aes_gcm_out
-
-	bl	__Process_partial
-	cmpdi   5, 0
-	beq     aes_gcm_out
-__Do_combine_dec:
-	bl	__Combine_partial
-	cmpdi	5, 0
-	bgt	__Process_decrypt
-	b	aes_gcm_out
+	xxlor	30+32, 9, 9		# last ctr
+	vadduwm	30, 30, 31		# increase ctr
+	b	aes_gcm_crypt_1x
 SYM_FUNC_END(aes_p10_gcm_decrypt)
 
 SYM_FUNC_START_LOCAL(aes_gcm_out)
-
-	mr	3, 11			# return count
-
+	stxv	32+0, 0(8)		# store ghash_acc in POLYVAL format
 	RESTORE_REGS
 	blr
-
-__Invalid_msg_len:
-	li	3, 0
-	blr
 SYM_FUNC_END(aes_gcm_out)
 
 .align 4
diff --git a/lib/crypto/powerpc/aes.h b/lib/crypto/powerpc/aes.h
index 200985fe17414..c4dc83066456e 100644
--- a/lib/crypto/powerpc/aes.h
+++ b/lib/crypto/powerpc/aes.h
@@ -18,6 +18,9 @@
 #include <linux/unaligned.h>
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_vec_crypto);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_p10);
+
+static_assert(offsetof(struct p8_aes_key, nrounds) == 240);
 
 int aes_p8_set_encrypt_key(const u8 *userKey, const int bits,
 			   struct p8_aes_key *key);
@@ -354,12 +357,96 @@ static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_XTS */
 
+#if IS_ENABLED(CONFIG_CPU_LITTLE_ENDIAN) && \
+	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_GCM)
+static_assert(IS_ENABLED(CONFIG_CRYPTO_LIB_GF128HASH_ARCH));
+static_assert(sizeof_field(struct ghash_key, htable) == 13 * sizeof(u64[2]));
+
+void aes_p10_gcm_encrypt(const u8 *in, u8 *out, size_t len,
+			 const struct p8_aes_key *key, const __be32 ctr32[4],
+			 struct polyval_elem *ghash_acc,
+			 const u64 htable[13][2]);
+void aes_p10_gcm_decrypt(const u8 *in, u8 *out, size_t len,
+			 const struct p8_aes_key *key, const __be32 ctr32[4],
+			 struct polyval_elem *ghash_acc,
+			 const u64 htable[13][2]);
+
+static void aes_p10_gcm_crypt_chunk(u8 *dst, const u8 *src, size_t bytes,
+				    struct polyval_elem *ghash_acc,
+				    const __be32 ctr32[4],
+				    const struct aes_gcm_key *key, bool enc)
+{
+	vsx_begin();
+	if (enc)
+		aes_p10_gcm_encrypt(src, dst, bytes, &key->aes.k.p8, ctr32,
+				    ghash_acc, key->ghash.htable);
+	else
+		aes_p10_gcm_decrypt(src, dst, bytes, &key->aes.k.p8, ctr32,
+				    ghash_acc, key->ghash.htable);
+	vsx_end();
+}
+
+/* len is always a positive multiple of AES_BLOCK_SIZE. */
+static bool aes_p10_gcm_crypt_update(u8 *dst, const u8 *src, size_t len,
+				     struct polyval_elem *ghash_acc,
+				     const __be32 ctr32[4],
+				     const struct aes_gcm_key *key, bool enc)
+{
+	if (!static_branch_likely(&have_p10) ||
+	    unlikely(!is_vsx_format(&key->aes.k.p8) || !may_use_simd()))
+		return false;
+
+	if (likely(len <= SZ_4K)) {
+		aes_p10_gcm_crypt_chunk(dst, src, len, ghash_acc, ctr32, key,
+					enc);
+	} else {
+		__be32 ctr[4];
+
+		memcpy(ctr, ctr32, sizeof(ctr));
+		do {
+			size_t bytes = min(len, SZ_4K);
+
+			aes_p10_gcm_crypt_chunk(dst, src, bytes, ghash_acc, ctr,
+						key, enc);
+			be32_add_cpu(&ctr[3], bytes / AES_BLOCK_SIZE);
+			dst += bytes;
+			src += bytes;
+			len -= bytes;
+		} while (len);
+	}
+	return true;
+}
+
+#define aes_gcm_encrypt_update_arch aes_gcm_encrypt_update_arch
+static bool aes_gcm_encrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					struct polyval_elem *ghash_acc,
+					const __be32 ctr32[4],
+					const struct aes_gcm_key *key)
+{
+	return aes_p10_gcm_crypt_update(dst, src, len, ghash_acc, ctr32, key,
+					true);
+}
+
+#define aes_gcm_decrypt_update_arch aes_gcm_decrypt_update_arch
+static bool aes_gcm_decrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					struct polyval_elem *ghash_acc,
+					const __be32 ctr32[4],
+					const struct aes_gcm_key *key)
+{
+	return aes_p10_gcm_crypt_update(dst, src, len, ghash_acc, ctr32, key,
+					false);
+}
+#endif /* CONFIG_CPU_LITTLE_ENDIAN && CONFIG_CRYPTO_LIB_AES_GCM */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
 	if (cpu_has_feature(CPU_FTR_ARCH_207S) &&
-	    (cur_cpu_spec->cpu_user_features2 & PPC_FEATURE2_VEC_CRYPTO))
+	    (cur_cpu_spec->cpu_user_features2 & PPC_FEATURE2_VEC_CRYPTO)) {
 		static_branch_enable(&have_vec_crypto);
+		if (cpu_has_feature(CPU_FTR_ARCH_31))
+			static_branch_enable(&have_p10);
+	}
 }
 
 #endif /* !CONFIG_SPE */
diff --git a/lib/crypto/powerpc/aesp8-ppc.pl b/lib/crypto/powerpc/aesp8-ppc.pl
index 253a067580570..f729589d792ea 100644
--- a/lib/crypto/powerpc/aesp8-ppc.pl
+++ b/lib/crypto/powerpc/aesp8-ppc.pl
@@ -105,7 +105,6 @@ $LITTLE_ENDIAN = ($flavour=~/le$/) ? $SIZE_T : 0;
 $0 =~ m/(.*[\/\\])[^\/\\]+$/; $dir=$1;
 ( $xlate="${dir}ppc-xlate.pl" and -f $xlate ) or
 ( $xlate="${dir}../../perlasm/ppc-xlate.pl" and -f $xlate) or
-( $xlate="${dir}../../../arch/powerpc/crypto/ppc-xlate.pl" and -f $xlate) or
 die "can't locate ppc-xlate.pl";
 
 open STDOUT,"| $^X $xlate $flavour ".shift || die "can't call $xlate: $!";
diff --git a/lib/crypto/powerpc/ghashp8-ppc.pl b/lib/crypto/powerpc/ghashp8-ppc.pl
index de187b1ab25df..e1bebab660396 100644
--- a/lib/crypto/powerpc/ghashp8-ppc.pl
+++ b/lib/crypto/powerpc/ghashp8-ppc.pl
@@ -47,7 +47,6 @@ if ($flavour =~ /64/) {
 $0 =~ m/(.*[\/\\])[^\/\\]+$/; $dir=$1;
 ( $xlate="${dir}ppc-xlate.pl" and -f $xlate ) or
 ( $xlate="${dir}../../perlasm/ppc-xlate.pl" and -f $xlate) or
-( $xlate="${dir}../../../arch/powerpc/crypto/ppc-xlate.pl" and -f $xlate) or
 die "can't locate ppc-xlate.pl";
 
 open STDOUT,"| $^X $xlate $flavour $output" || die "can't call $xlate: $!";
diff --git a/arch/powerpc/crypto/ppc-xlate.pl b/lib/crypto/powerpc/ppc-xlate.pl
similarity index 100%
rename from arch/powerpc/crypto/ppc-xlate.pl
rename to lib/crypto/powerpc/ppc-xlate.pl
-- 
2.98.0


