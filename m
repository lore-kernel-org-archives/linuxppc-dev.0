Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD218606A68F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdTgfAuO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSD1w3sz3c1Q;
	Tue, 29 Dec 2026 09:22:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496556;
	cv=none; b=cZCE2iyTlKRfurLzXJRRbGK+oVAKG34X5kG/MOIOrxksNIIU5q7uoHIQqXU/6sVnWju5UYSverveJqdsMdwuRT7TiwEBZBZsZw2+xlHKevfjEObP61+pHo5BPqDhbb2TJ3mMvcnQVlycpNR8sxvvuW0lzpVw5zkoYJayrn7bmmm8phwq8M5UqUq3iw6iEKohztDY+PVN7cIyhTO7cQlpvoeLKpl0ZLKOPWjgjDM1IvzegbX9eH28rY84Tbb7rzE7hF2p+qrcncmhehCKpHyL1hxxvmNveh6jGN+UBeVBGeX3NyAR9tXpQCHUa467KPdIVP5GPaKmbfGU7bECQLFBAA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496556; c=relaxed/relaxed;
	bh=PmJZaels99g9mV8S0mvJ0BnfC725jfGgX2kRjIzkMI0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=TvLWD6ddqkRQoyEG5xydkP4rNef27G+GCtUqe2SKt8C0FOdzFYE1RsSp6CIY0sfs933j5CzcZlUj1/n1coilvSYv+V6KIHOxA3JEkvA2g7UHmXSA+kYgijIoDDloR+N02aTH1owVeCcnKpYgrhVjnvyKINPfANynAhPxMyf9D6hP5QAmMfsY4GscT01/a2dQH0M7Qwwa38okTfcaVxitFqRUR21cX8LbQJAnbLo9pM5iuG2kfQIxfbIoAcFgWDqIMm8xGWAbQJWxv98N24Dyeus2JojEv5W56f7lPaRpNv52i8NT8cNqj6ObZl6OqlUQU/hg1spRqw/9GVyFQ1VqVA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdTgfAuO; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdTgfAuO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRz2FVgz3bdD
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:22 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 36664416DB;
	Mon, 28 Dec 2026 22:22:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4AF31F000D9;
	Mon, 28 Dec 2026 22:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496541;
	bh=PmJZaels99g9mV8S0mvJ0BnfC725jfGgX2kRjIzkMI0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DdTgfAuOsM0m8stps2f5VPOEWU+atT/S/7yFh03l/hJ4u0R2nvEf4VC0XFtz30Uae
	 lbA/sKhTr619c4BJMkoa60L/wORyHBvELSOgJUpOejQbpzhk9SmMu2wUem6GddiyU/
	 5adYwJE9L1CxnoIqSRtojCc60eqgAr0rmcQmuEicgooabACSwPE7K+xX3tGb934gg9
	 W9lw+3Z+70/x8dQiIBRWsxBeXBgynELsWcVxfaaAQv/Gnxh2LslAYNN1S2PtcDwB9y
	 wNdGVPbQJPK1pNbDuWzSck/dBGBLYer7Y2GLuw/T26+PFAlAVJ6CGtMmWj2ckDxhhO
	 SxJI0HkLCtEhQ==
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
Subject: [PATCH 15/40] lib/crypto: arm64/aes-xts: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:18 -0800
Message-ID: <20261228222145.1157409-16-ebiggers@kernel.org>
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

Replace the "xts-aes-ce", "xts-aes-neon", and "xts-aes-neonbs"
crypto_skcipher algorithms with implementations of the AES-XTS library
hooks.  This simplifies the code and results in both the AES-XTS library
and crypto_skcipher being optimized rather than just crypto_skcipher.
It also fixes the longstanding issue where these optimizations were
disabled by default.

Key changes as part of fitting the code into lib/crypto/:

- Update {ce,neon}_aes_xts_{en,de}crypt() to advance and store the next
  tweak on exit (rather than advancing on entry for continuations),
  matching aesbs_xts_{en,de}crypt() and lib/crypto/aes.c.

- Remove ciphertext stealing from the CE and NEON assembly code, as
  lib/crypto/aes.c handles ciphertext stealing generically.  In-kernel
  AES-XTS users operate on whole blocks such as 512-byte or 4 KiB disk
  sectors, so this is not a practical regression.

- As with ECB, CBC, and CTR, bit-sliced NEON XTS uses 4 KiB chunked
  on-demand per-CPU key conversion and falls back to plain NEON when
  fewer than 8 blocks remain.

This removes the last code in the aes-ce-blk, aes-neon-blk, and
aes-neon-bs modules, so remove them and their kconfig options
(CRYPTO_AES_ARM64_CE_BLK, CRYPTO_AES_ARM64_NEON_BLK, and
CRYPTO_AES_ARM64_BS), and drop CONFIG_CRYPTO_AES_ARM64_CE_BLK from
Documentation/filesystems/fscrypt.rst.  The arm64 optimized AES mode
code is now automatically part of the libaes module when an in-kernel
user needs the algorithms.  The corresponding crypto_skcipher support is
now provided by the aes module, controlled by the pre-existing options
CRYPTO_AES, CRYPTO_ECB, CRYPTO_CBC, CRYPTO_CTR, CRYPTO_XCTR, and
CRYPTO_XTS.

Update arm64 defconfig to keep AES-CTR and AES-XTS support enabled.

Finally, update CRYPTO_AES_ARM64_CE_CCM to select CRYPTO_SKCIPHER
directly while it still uses skcipher_walk.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 Documentation/filesystems/fscrypt.rst |   6 -
 arch/arm64/configs/defconfig          |   4 +-
 arch/arm64/crypto/Kconfig             |  56 +-----
 arch/arm64/crypto/Makefile            |   9 -
 arch/arm64/crypto/aes-glue-ce.c       |   2 -
 arch/arm64/crypto/aes-glue-neon.c     |   1 -
 arch/arm64/crypto/aes-glue.c          | 237 --------------------------
 arch/arm64/crypto/aes-neonbs-glue.c   | 233 -------------------------
 crypto/aes.c                          |   3 +-
 include/crypto/aes.h                  |  21 ---
 lib/crypto/arm64/aes-ce.S             |   3 -
 lib/crypto/arm64/aes-modes.S          | 123 +++----------
 lib/crypto/arm64/aes-neon.S           |   5 -
 lib/crypto/arm64/aes-neonbs-core.S    |  19 ++-
 lib/crypto/arm64/aes.h                | 140 +++++++++++++--
 15 files changed, 170 insertions(+), 692 deletions(-)
 delete mode 100644 arch/arm64/crypto/aes-glue-ce.c
 delete mode 100644 arch/arm64/crypto/aes-glue-neon.c
 delete mode 100644 arch/arm64/crypto/aes-glue.c
 delete mode 100644 arch/arm64/crypto/aes-neonbs-glue.c

diff --git a/Documentation/filesystems/fscrypt.rst b/Documentation/filesystems/fscrypt.rst
index c8b3bd85a2dbd..58b1695e8cea8 100644
--- a/Documentation/filesystems/fscrypt.rst
+++ b/Documentation/filesystems/fscrypt.rst
@@ -444,15 +444,9 @@ kernel crypto API (see `Inline encryption support`_); in that case,
 the file contents mode doesn't need to supported in the kernel crypto
 API, but the filenames mode still does.
 
-- AES-256-XTS and AES-256-CBC-CTS
-    - Recommended:
-        - arm64: CONFIG_CRYPTO_AES_ARM64_CE_BLK
-
 - AES-256-HCTR2
     - Mandatory:
         - CONFIG_CRYPTO_HCTR2
-    - Recommended:
-        - arm64: CONFIG_CRYPTO_AES_ARM64_CE_BLK
 
 - Adiantum
     - Mandatory:
diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 40202afc5e837..5baf64cade029 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1805,13 +1805,13 @@ CONFIG_SECURITY=y
 CONFIG_CRYPTO_USER=y
 CONFIG_CRYPTO_BENCHMARK=m
 CONFIG_CRYPTO_CHACHA20=m
+CONFIG_CRYPTO_CTR=y
+CONFIG_CRYPTO_XTS=y
 CONFIG_CRYPTO_ECHAINIV=y
 CONFIG_CRYPTO_SHA3=m
 CONFIG_CRYPTO_SM3=m
 CONFIG_CRYPTO_USER_API_RNG=m
 CONFIG_CRYPTO_GHASH_ARM64_CE=y
-CONFIG_CRYPTO_AES_ARM64_CE_BLK=y
-CONFIG_CRYPTO_AES_ARM64_BS=m
 CONFIG_CRYPTO_AES_ARM64_CE_CCM=y
 CONFIG_CRYPTO_DEV_SUN8I_CE=m
 CONFIG_CRYPTO_DEV_FSL_CAAM=m
diff --git a/arch/arm64/crypto/Kconfig b/arch/arm64/crypto/Kconfig
index 207caaad7d1ac..0776ad8e1388d 100644
--- a/arch/arm64/crypto/Kconfig
+++ b/arch/arm64/crypto/Kconfig
@@ -14,60 +14,6 @@ config CRYPTO_GHASH_ARM64_CE
 	  Architecture: arm64 using:
 	  - ARMv8 Crypto Extensions
 
-config CRYPTO_AES_ARM64_CE_BLK
-	tristate "Ciphers: AES, modes: ECB/CBC/CTR/XTS (ARMv8 Crypto Extensions)"
-	depends on KERNEL_MODE_NEON
-	select CRYPTO_SKCIPHER
-	select CRYPTO_LIB_AES
-	help
-	  Length-preserving ciphers: AES cipher algorithms (FIPS-197)
-	  with block cipher modes:
-	  - ECB (Electronic Codebook) mode (NIST SP800-38A)
-	  - CBC (Cipher Block Chaining) mode (NIST SP800-38A)
-	  - CTR (Counter) mode (NIST SP800-38A)
-	  - XTS (XOR Encrypt XOR with ciphertext stealing) mode (NIST SP800-38E
-	    and IEEE 1619)
-
-	  Architecture: arm64 using:
-	  - ARMv8 Crypto Extensions
-
-config CRYPTO_AES_ARM64_NEON_BLK
-	tristate "Ciphers: AES, modes: ECB/CBC/CTR/XTS (NEON)"
-	depends on KERNEL_MODE_NEON
-	select CRYPTO_SKCIPHER
-	select CRYPTO_LIB_AES
-	help
-	  Length-preserving ciphers: AES cipher algorithms (FIPS-197)
-	  with block cipher modes:
-	  - ECB (Electronic Codebook) mode (NIST SP800-38A)
-	  - CBC (Cipher Block Chaining) mode (NIST SP800-38A)
-	  - CTR (Counter) mode (NIST SP800-38A)
-	  - XTS (XOR Encrypt XOR with ciphertext stealing) mode (NIST SP800-38E
-	    and IEEE 1619)
-
-	  Architecture: arm64 using:
-	  - NEON (Advanced SIMD) extensions
-
-config CRYPTO_AES_ARM64_BS
-	tristate "Ciphers: AES, modes: ECB/CBC/CTR/XCTR/XTS modes (bit-sliced NEON)"
-	depends on KERNEL_MODE_NEON
-	select CRYPTO_SKCIPHER
-	select CRYPTO_AES_ARM64_NEON_BLK
-	select CRYPTO_LIB_AES
-	help
-	  Length-preserving ciphers: AES cipher algorithms (FIPS-197)
-	  with block cipher modes:
-	  - ECB (Electronic Codebook) mode (NIST SP800-38A)
-	  - CBC (Cipher Block Chaining) mode (NIST SP800-38A)
-	  - CTR (Counter) mode (NIST SP800-38A)
-	  - XCTR mode for HCTR2
-	  - XTS (XOR Encrypt XOR with ciphertext stealing) mode (NIST SP800-38E
-	    and IEEE 1619)
-
-	  Architecture: arm64 using:
-	  - bit-sliced algorithm
-	  - NEON (Advanced SIMD) extensions
-
 config CRYPTO_SM4_ARM64_CE
 	tristate "Ciphers: SM4 (ARMv8.2 Crypto Extensions)"
 	depends on KERNEL_MODE_NEON
@@ -117,8 +63,8 @@ config CRYPTO_AES_ARM64_CE_CCM
 	tristate "AEAD cipher: AES in CCM mode (ARMv8 Crypto Extensions)"
 	depends on KERNEL_MODE_NEON
 	select CRYPTO_ALGAPI
-	select CRYPTO_AES_ARM64_CE_BLK
 	select CRYPTO_AEAD
+	select CRYPTO_SKCIPHER
 	select CRYPTO_LIB_AES_CBC_MACS
 	help
 	  AEAD cipher: AES cipher algorithms (FIPS-197) with
diff --git a/arch/arm64/crypto/Makefile b/arch/arm64/crypto/Makefile
index 551dff414f59f..4b6556f20a909 100644
--- a/arch/arm64/crypto/Makefile
+++ b/arch/arm64/crypto/Makefile
@@ -25,12 +25,3 @@ ghash-ce-y := ghash-ce-glue.o ghash-ce-core.o
 
 obj-$(CONFIG_CRYPTO_AES_ARM64_CE_CCM) += aes-ce-ccm.o
 aes-ce-ccm-y := aes-ce-ccm-glue.o aes-ce-ccm-core.o
-
-obj-$(CONFIG_CRYPTO_AES_ARM64_CE_BLK) += aes-ce-blk.o
-aes-ce-blk-y := aes-glue-ce.o
-
-obj-$(CONFIG_CRYPTO_AES_ARM64_NEON_BLK) += aes-neon-blk.o
-aes-neon-blk-y := aes-glue-neon.o
-
-obj-$(CONFIG_CRYPTO_AES_ARM64_BS) += aes-neon-bs.o
-aes-neon-bs-y := aes-neonbs-glue.o
diff --git a/arch/arm64/crypto/aes-glue-ce.c b/arch/arm64/crypto/aes-glue-ce.c
deleted file mode 100644
index 7d309ceeddf36..0000000000000
--- a/arch/arm64/crypto/aes-glue-ce.c
+++ /dev/null
@@ -1,2 +0,0 @@
-#define USE_V8_CRYPTO_EXTENSIONS
-#include "aes-glue.c"
diff --git a/arch/arm64/crypto/aes-glue-neon.c b/arch/arm64/crypto/aes-glue-neon.c
deleted file mode 100644
index 8ba0463210640..0000000000000
--- a/arch/arm64/crypto/aes-glue-neon.c
+++ /dev/null
@@ -1 +0,0 @@
-#include "aes-glue.c"
diff --git a/arch/arm64/crypto/aes-glue.c b/arch/arm64/crypto/aes-glue.c
deleted file mode 100644
index f821dc19aac06..0000000000000
--- a/arch/arm64/crypto/aes-glue.c
+++ /dev/null
@@ -1,237 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * linux/arch/arm64/crypto/aes-glue.c - wrapper code for ARMv8 AES
- *
- * Copyright (C) 2013 - 2017 Linaro Ltd <ard.biesheuvel@linaro.org>
- */
-
-#include <crypto/aes.h>
-#include <crypto/ctr.h>
-#include <crypto/internal/skcipher.h>
-#include <crypto/scatterwalk.h>
-#include <crypto/utils.h>
-#include <crypto/xts.h>
-#include <linux/cpufeature.h>
-#include <linux/kernel.h>
-#include <linux/module.h>
-#include <linux/string.h>
-
-#include <asm/hwcap.h>
-#include <asm/simd.h>
-
-#ifdef USE_V8_CRYPTO_EXTENSIONS
-#define MODE			"ce"
-#define PRIO			300
-#define aes_expandkey		ce_aes_expandkey
-#define aes_xts_encrypt		ce_aes_xts_encrypt
-#define aes_xts_decrypt		ce_aes_xts_decrypt
-MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS/XCTR using ARMv8 Crypto Extensions");
-#else
-#define MODE			"neon"
-#define PRIO			200
-#define aes_xts_encrypt		neon_aes_xts_encrypt
-#define aes_xts_decrypt		neon_aes_xts_decrypt
-MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS/XCTR using ARMv8 NEON");
-#endif
-#if defined(USE_V8_CRYPTO_EXTENSIONS) || !IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
-MODULE_ALIAS_CRYPTO("xts(aes)");
-#endif
-
-MODULE_AUTHOR("Ard Biesheuvel <ard.biesheuvel@linaro.org>");
-MODULE_IMPORT_NS("CRYPTO_INTERNAL");
-MODULE_LICENSE("GPL v2");
-
-struct crypto_aes_xts_ctx {
-	struct crypto_aes_ctx key1;
-	struct crypto_aes_ctx __aligned(8) key2;
-};
-
-static int __maybe_unused xts_set_key(struct crypto_skcipher *tfm,
-				      const u8 *in_key, unsigned int key_len)
-{
-	struct crypto_aes_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int ret;
-
-	ret = xts_verify_key(tfm, in_key, key_len);
-	if (ret)
-		return ret;
-
-	ret = aes_expandkey(&ctx->key1, in_key, key_len / 2);
-	if (!ret)
-		ret = aes_expandkey(&ctx->key2, &in_key[key_len / 2],
-				    key_len / 2);
-	return ret;
-}
-
-static int __maybe_unused xts_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err, first, rounds = 6 + ctx->key1.key_length / 4;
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
-	scoped_ksimd() {
-		for (first = 1; walk.nbytes >= AES_BLOCK_SIZE; first = 0) {
-			int nbytes = walk.nbytes;
-
-			if (walk.nbytes < walk.total)
-				nbytes &= ~(AES_BLOCK_SIZE - 1);
-
-			aes_xts_encrypt(walk.dst.virt.addr, walk.src.virt.addr,
-					ctx->key1.key_enc, rounds, nbytes,
-					ctx->key2.key_enc, walk.iv, first);
-			err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
-		}
-
-		if (err || likely(!tail))
-			return err;
-
-		dst = src = scatterwalk_ffwd(sg_src, req->src, req->cryptlen);
-		if (req->dst != req->src)
-			dst = scatterwalk_ffwd(sg_dst, req->dst, req->cryptlen);
-
-		skcipher_request_set_crypt(req, src, dst, AES_BLOCK_SIZE + tail,
-					   req->iv);
-
-		err = skcipher_walk_virt(&walk, &subreq, false);
-		if (err)
-			return err;
-
-		aes_xts_encrypt(walk.dst.virt.addr, walk.src.virt.addr,
-				ctx->key1.key_enc, rounds, walk.nbytes,
-				ctx->key2.key_enc, walk.iv, first);
-	}
-	return skcipher_walk_done(&walk, 0);
-}
-
-static int __maybe_unused xts_decrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int err, first, rounds = 6 + ctx->key1.key_length / 4;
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
-	scoped_ksimd() {
-		for (first = 1; walk.nbytes >= AES_BLOCK_SIZE; first = 0) {
-			int nbytes = walk.nbytes;
-
-			if (walk.nbytes < walk.total)
-				nbytes &= ~(AES_BLOCK_SIZE - 1);
-
-			aes_xts_decrypt(walk.dst.virt.addr, walk.src.virt.addr,
-					ctx->key1.key_dec, rounds, nbytes,
-					ctx->key2.key_enc, walk.iv, first);
-			err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
-		}
-
-		if (err || likely(!tail))
-			return err;
-
-		dst = src = scatterwalk_ffwd(sg_src, req->src, req->cryptlen);
-		if (req->dst != req->src)
-			dst = scatterwalk_ffwd(sg_dst, req->dst, req->cryptlen);
-
-		skcipher_request_set_crypt(req, src, dst, AES_BLOCK_SIZE + tail,
-					   req->iv);
-
-		err = skcipher_walk_virt(&walk, &subreq, false);
-		if (err)
-			return err;
-
-		aes_xts_decrypt(walk.dst.virt.addr, walk.src.virt.addr,
-				ctx->key1.key_dec, rounds, walk.nbytes,
-				ctx->key2.key_enc, walk.iv, first);
-	}
-	return skcipher_walk_done(&walk, 0);
-}
-
-static struct skcipher_alg aes_algs[] = { {
-	.base = {
-		.cra_name		= "xts(aes)",
-		.cra_driver_name	= "xts-aes-" MODE,
-		.cra_priority		= PRIO,
-		.cra_blocksize		= AES_BLOCK_SIZE,
-		.cra_ctxsize		= sizeof(struct crypto_aes_xts_ctx),
-		.cra_module		= THIS_MODULE,
-	},
-	.min_keysize	= 2 * AES_MIN_KEY_SIZE,
-	.max_keysize	= 2 * AES_MAX_KEY_SIZE,
-	.ivsize		= AES_BLOCK_SIZE,
-	.walksize	= 2 * AES_BLOCK_SIZE,
-	.setkey		= xts_set_key,
-	.encrypt	= xts_encrypt,
-	.decrypt	= xts_decrypt,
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
-#ifdef USE_V8_CRYPTO_EXTENSIONS
-module_cpu_feature_match(AES, aes_init);
-#else
-module_init(aes_init);
-#endif
-module_exit(aes_exit);
diff --git a/arch/arm64/crypto/aes-neonbs-glue.c b/arch/arm64/crypto/aes-neonbs-glue.c
deleted file mode 100644
index 35307b35ade56..0000000000000
--- a/arch/arm64/crypto/aes-neonbs-glue.c
+++ /dev/null
@@ -1,233 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Bit sliced AES using NEON instructions
- *
- * Copyright (C) 2016 - 2017 Linaro Ltd <ard.biesheuvel@linaro.org>
- */
-
-#include <asm/neon.h>
-#include <asm/simd.h>
-#include <crypto/aes.h>
-#include <crypto/ctr.h>
-#include <crypto/internal/simd.h>
-#include <crypto/internal/skcipher.h>
-#include <crypto/scatterwalk.h>
-#include <crypto/xts.h>
-#include <linux/module.h>
-
-MODULE_AUTHOR("Ard Biesheuvel <ard.biesheuvel@linaro.org>");
-MODULE_DESCRIPTION("Bit sliced AES using NEON instructions");
-MODULE_IMPORT_NS("CRYPTO_INTERNAL");
-MODULE_LICENSE("GPL v2");
-
-MODULE_ALIAS_CRYPTO("xts(aes)");
-
-struct aesbs_ctx {
-	u8	rk[13 * (8 * AES_BLOCK_SIZE) + 32];
-	int	rounds;
-} __aligned(AES_BLOCK_SIZE);
-
-struct aesbs_xts_ctx {
-	struct aesbs_ctx	key;
-	u32			twkey[AES_MAX_KEYLENGTH_U32];
-	struct crypto_aes_ctx	cts;
-};
-
-static int aesbs_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
-			unsigned int key_len)
-{
-	struct aesbs_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct crypto_aes_ctx *rk;
-	int err;
-
-	rk = kmalloc_obj(*rk);
-	if (!rk)
-		return -ENOMEM;
-
-	err = aes_expandkey(rk, in_key, key_len);
-	if (err)
-		goto out;
-
-	ctx->rounds = 6 + key_len / 4;
-
-	scoped_ksimd()
-		aesbs_convert_key(ctx->rk, rk->key_enc, ctx->rounds);
-out:
-	kfree_sensitive(rk);
-	return err;
-}
-
-static int aesbs_xts_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
-			    unsigned int key_len)
-{
-	struct aesbs_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct crypto_aes_ctx rk __cleanup(aes_zeroize_ctx);
-	int err;
-
-	err = xts_verify_key(tfm, in_key, key_len);
-	if (err)
-		return err;
-
-	key_len /= 2;
-	err = aes_expandkey(&ctx->cts, in_key, key_len);
-	if (err)
-		return err;
-
-	err = aes_expandkey(&rk, in_key + key_len, key_len);
-	if (err)
-		return err;
-
-	memcpy(ctx->twkey, rk.key_enc, sizeof(ctx->twkey));
-
-	return aesbs_setkey(tfm, in_key, key_len);
-}
-
-static int __xts_crypt(struct skcipher_request *req, bool encrypt,
-		       void (*fn)(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]))
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct aesbs_xts_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int tail = req->cryptlen % (8 * AES_BLOCK_SIZE);
-	struct scatterlist sg_src[2], sg_dst[2];
-	struct skcipher_request subreq;
-	struct scatterlist *src, *dst;
-	struct skcipher_walk walk;
-	int nbytes, err;
-	int first = 1;
-	const u8 *in;
-	u8 *out;
-
-	if (req->cryptlen < AES_BLOCK_SIZE)
-		return -EINVAL;
-
-	/* ensure that the cts tail is covered by a single step */
-	if (unlikely(tail > 0 && tail < AES_BLOCK_SIZE)) {
-		int xts_blocks = DIV_ROUND_UP(req->cryptlen,
-					      AES_BLOCK_SIZE) - 2;
-
-		skcipher_request_set_tfm(&subreq, tfm);
-		skcipher_request_set_callback(&subreq,
-					      skcipher_request_flags(req),
-					      NULL, NULL);
-		skcipher_request_set_crypt(&subreq, req->src, req->dst,
-					   xts_blocks * AES_BLOCK_SIZE,
-					   req->iv);
-		req = &subreq;
-	} else {
-		tail = 0;
-	}
-
-	err = skcipher_walk_virt(&walk, req, false);
-	if (err)
-		return err;
-
-	scoped_ksimd() {
-		while (walk.nbytes >= AES_BLOCK_SIZE) {
-			int blocks = (walk.nbytes / AES_BLOCK_SIZE) & ~7;
-			out = walk.dst.virt.addr;
-			in = walk.src.virt.addr;
-			nbytes = walk.nbytes;
-
-			if (blocks >= 8) {
-				if (first == 1)
-					neon_aes_ecb_encrypt(walk.iv, walk.iv,
-							     ctx->twkey,
-							     ctx->key.rounds, 1);
-				first = 2;
-
-				fn(out, in, ctx->key.rk, ctx->key.rounds, blocks,
-				   walk.iv);
-
-				out += blocks * AES_BLOCK_SIZE;
-				in += blocks * AES_BLOCK_SIZE;
-				nbytes -= blocks * AES_BLOCK_SIZE;
-			}
-			if (walk.nbytes == walk.total && nbytes > 0) {
-				if (encrypt)
-					neon_aes_xts_encrypt(out, in, ctx->cts.key_enc,
-							     ctx->key.rounds, nbytes,
-							     ctx->twkey, walk.iv, first);
-				else
-					neon_aes_xts_decrypt(out, in, ctx->cts.key_dec,
-							     ctx->key.rounds, nbytes,
-							     ctx->twkey, walk.iv, first);
-				nbytes = first = 0;
-			}
-			err = skcipher_walk_done(&walk, nbytes);
-		}
-
-		if (err || likely(!tail))
-			return err;
-
-		/* handle ciphertext stealing */
-		dst = src = scatterwalk_ffwd(sg_src, req->src, req->cryptlen);
-		if (req->dst != req->src)
-			dst = scatterwalk_ffwd(sg_dst, req->dst, req->cryptlen);
-
-		skcipher_request_set_crypt(req, src, dst, AES_BLOCK_SIZE + tail,
-					   req->iv);
-
-		err = skcipher_walk_virt(&walk, req, false);
-		if (err)
-			return err;
-
-		out = walk.dst.virt.addr;
-		in = walk.src.virt.addr;
-		nbytes = walk.nbytes;
-
-		if (encrypt)
-			neon_aes_xts_encrypt(out, in, ctx->cts.key_enc,
-					     ctx->key.rounds, nbytes, ctx->twkey,
-					     walk.iv, first);
-		else
-			neon_aes_xts_decrypt(out, in, ctx->cts.key_dec,
-					     ctx->key.rounds, nbytes, ctx->twkey,
-					     walk.iv, first);
-	}
-
-	return skcipher_walk_done(&walk, 0);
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
-	if (!cpu_have_named_feature(ASIMD))
-		return -ENODEV;
-
-	return crypto_register_skciphers(aes_algs, ARRAY_SIZE(aes_algs));
-}
-
-module_init(aes_init);
-module_exit(aes_exit);
diff --git a/crypto/aes.c b/crypto/aes.c
index ac50ad1116080..5ca03c3ec9208 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -736,7 +736,8 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_name = "xts(aes)",
 		.base.cra_driver_name = "xts-aes-lib",
 		/* 10 above xts(ecb-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 5a9b0a7eb6e05..e4706b94ac210 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -198,30 +198,9 @@ static inline void aes_zeroize_ctx(struct crypto_aes_ctx *ctx)
 #ifdef CONFIG_ARM64
 int ce_aes_expandkey(struct crypto_aes_ctx *ctx, const u8 *in_key,
 		     unsigned int key_len);
-asmlinkage void neon_aes_ecb_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				     int rounds, size_t blocks);
-asmlinkage void neon_aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[],
-				     int rounds, int bytes, u32 const rk2[],
-				     u8 iv[], int first);
-asmlinkage void neon_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
-				     int rounds, int bytes, u32 const rk2[],
-				     u8 iv[], int first);
-
-asmlinkage void ce_aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[],
-				   int rounds, int bytes, u32 const rk2[],
-				   u8 iv[], int first);
-asmlinkage void ce_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
-				   int rounds, int bytes, u32 const rk2[],
-				   u8 iv[], int first);
 asmlinkage void ce_aes_mac_update(u8 const in[], u32 const rk[], int rounds,
 				  size_t blocks, u8 dg[], int enc_before,
 				  int enc_after);
-
-asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
-asmlinkage void aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
-asmlinkage void aesbs_xts_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
 #elif defined(CONFIG_PPC)
 void ppc_expand_key_128(u32 *key_enc, const u8 *key);
 void ppc_expand_key_192(u32 *key_enc, const u8 *key);
diff --git a/lib/crypto/arm64/aes-ce.S b/lib/crypto/arm64/aes-ce.S
index b853e02f7b1e3..8a734d354e5cf 100644
--- a/lib/crypto/arm64/aes-ce.S
+++ b/lib/crypto/arm64/aes-ce.S
@@ -20,9 +20,6 @@
 	.macro		xts_reload_mask, tmp
 	.endm
 
-	.macro		xts_cts_skip_tw, reg, lbl
-	.endm
-
 	/* preload all round keys */
 	.macro		load_round_keys, rk, nr, tmp
 	add		\tmp, \rk, \nr, sxtw #4
diff --git a/lib/crypto/arm64/aes-modes.S b/lib/crypto/arm64/aes-modes.S
index a9e4dcd9516a1..dc45df6502c40 100644
--- a/lib/crypto/arm64/aes-modes.S
+++ b/lib/crypto/arm64/aes-modes.S
@@ -52,7 +52,7 @@ SYM_FUNC_END(aes_decrypt_block5x)
 	 */
 
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB) || \
-    IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
+    IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
 AES_FUNC_START(aes_ecb_encrypt)
 	frame_push	0
 
@@ -280,6 +280,8 @@ AES_FUNC_START(aes_cbc_cts_decrypt)
 AES_FUNC_END(aes_cbc_cts_decrypt)
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC) || \
+    IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
 	.section	".rodata", "a"
 	.align		6
 .Lcts_permute_table:
@@ -290,6 +292,7 @@ AES_FUNC_END(aes_cbc_cts_decrypt)
 	.byte		0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
 	.byte		0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
 	.previous
+#endif
 
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
 	/*
@@ -593,11 +596,15 @@ AES_FUNC_END(aes_xctr_encrypt)
 #endif /* CONFIG_CRYPTO_LIB_AES_CTR */
 
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
 	/*
-	 * aes_xts_encrypt(u8 out[], u8 const in[], u8 const rk1[], int rounds,
-	 *		   int bytes, u8 const rk2[], u8 iv[], int first)
-	 * aes_xts_decrypt(u8 out[], u8 const in[], u8 const rk1[], int rounds,
-	 *		   int bytes, u8 const rk2[], u8 iv[], int first)
+	 * aes_xts_encrypt(u8 out[], const u8 in[], const u32 rk1[], int rounds,
+	 *		   size_t bytes, const u32 rk2[], u8 iv[], int first)
+	 * aes_xts_decrypt(u8 out[], const u8 in[], const u32 rk1[], int rounds,
+	 *		   size_t bytes, const u32 rk2[], u8 iv[], int first)
+	 *
+	 * Requires bytes > 0 and bytes % 16 == 0.  When first != 0, iv is
+	 * encrypted with rk2 first.  On exit, iv holds the next block's tweak.
 	 */
 
 	.macro		next_tweak, out, in, tmp
@@ -622,17 +629,14 @@ AES_FUNC_START(aes_xts_encrypt)
 	cbz		w7, .Lxtsencnotfirst
 
 	enc_prepare	w3, x5, x8
-	xts_cts_skip_tw	w7, .LxtsencNx
 	encrypt_block	v4, w3, x5, x8, w7		/* first tweak */
 	enc_switch_key	w3, x2, x8
 	b		.LxtsencNx
 
 .Lxtsencnotfirst:
 	enc_prepare	w3, x2, x8
-.LxtsencloopNx:
-	next_tweak	v4, v4, v8
 .LxtsencNx:
-	subs		w4, w4, #64
+	subs		x4, x4, #64
 	bmi		.Lxtsenc1x
 	ld1		{v0.16b-v3.16b}, [x1], #64	/* get 4 pt blocks */
 	next_tweak	v5, v4, v8
@@ -649,82 +653,41 @@ AES_FUNC_START(aes_xts_encrypt)
 	eor		v2.16b, v2.16b, v6.16b
 	st1		{v0.16b-v3.16b}, [x0], #64
 	mov		v4.16b, v7.16b
-	cbz		w4, .Lxtsencret
 	xts_reload_mask	v8
-	b		.LxtsencloopNx
+	next_tweak	v4, v4, v8
+	cbnz		x4, .LxtsencNx
+	b		.Lxtsencout
 .Lxtsenc1x:
-	adds		w4, w4, #64
-	beq		.Lxtsencout
-	subs		w4, w4, #16
-	bmi		.LxtsencctsNx
+	add		x4, x4, #48			/* bytes >= 16, mult of 16 */
 .Lxtsencloop:
 	ld1		{v0.16b}, [x1], #16
-.Lxtsencctsout:
 	eor		v0.16b, v0.16b, v4.16b
 	encrypt_block	v0, w3, x2, x8, w7
 	eor		v0.16b, v0.16b, v4.16b
-	cbz		w4, .Lxtsencout
-	subs		w4, w4, #16
-	next_tweak	v4, v4, v8
-	bmi		.Lxtsenccts
 	st1		{v0.16b}, [x0], #16
-	b		.Lxtsencloop
+	next_tweak	v4, v4, v8
+	subs		x4, x4, #16
+	bpl		.Lxtsencloop
 .Lxtsencout:
-	st1		{v0.16b}, [x0]
-.Lxtsencret:
 	st1		{v4.16b}, [x6]
 	frame_pop
 	ret
-
-.LxtsencctsNx:
-	mov		v0.16b, v3.16b
-	sub		x0, x0, #16
-.Lxtsenccts:
-	adr_l		x8, .Lcts_permute_table
-
-	add		x1, x1, w4, sxtw	/* rewind input pointer */
-	add		w4, w4, #16		/* # bytes in final block */
-	add		x9, x8, #32
-	add		x8, x8, x4
-	sub		x9, x9, x4
-	add		x4, x0, x4		/* output address of final block */
-
-	ld1		{v1.16b}, [x1]		/* load final block */
-	ld1		{v2.16b}, [x8]
-	ld1		{v3.16b}, [x9]
-
-	tbl		v2.16b, {v0.16b}, v2.16b
-	tbx		v0.16b, {v1.16b}, v3.16b
-	st1		{v2.16b}, [x4]			/* overlapping stores */
-	mov		w4, wzr
-	b		.Lxtsencctsout
 AES_FUNC_END(aes_xts_encrypt)
 
 AES_FUNC_START(aes_xts_decrypt)
 	frame_push	0
 
-	/* subtract 16 bytes if we are doing CTS */
-	sub		w8, w4, #0x10
-	tst		w4, #0xf
-	csel		w4, w4, w8, eq
-
 	ld1		{v4.16b}, [x6]
 	xts_load_mask	v8
-	xts_cts_skip_tw	w7, .Lxtsdecskiptw
 	cbz		w7, .Lxtsdecnotfirst
 
 	enc_prepare	w3, x5, x8
 	encrypt_block	v4, w3, x5, x8, w7		/* first tweak */
-.Lxtsdecskiptw:
-	dec_prepare	w3, x2, x8
-	b		.LxtsdecNx
 
 .Lxtsdecnotfirst:
 	dec_prepare	w3, x2, x8
-.LxtsdecloopNx:
-	next_tweak	v4, v4, v8
 .LxtsdecNx:
-	subs		w4, w4, #64
+	subs		x4, x4, #64
 	bmi		.Lxtsdec1x
 	ld1		{v0.16b-v3.16b}, [x1], #64	/* get 4 ct blocks */
 	next_tweak	v5, v4, v8
@@ -741,57 +704,27 @@ AES_FUNC_START(aes_xts_decrypt)
 	eor		v2.16b, v2.16b, v6.16b
 	st1		{v0.16b-v3.16b}, [x0], #64
 	mov		v4.16b, v7.16b
-	cbz		w4, .Lxtsdecout
 	xts_reload_mask	v8
-	b		.LxtsdecloopNx
+	next_tweak	v4, v4, v8
+	cbnz		x4, .LxtsdecNx
+	b		.Lxtsdecout
 .Lxtsdec1x:
-	adds		w4, w4, #64
-	beq		.Lxtsdecout
-	subs		w4, w4, #16
+	add		x4, x4, #48			/* bytes >= 16, mult of 16 */
 .Lxtsdecloop:
 	ld1		{v0.16b}, [x1], #16
-	bmi		.Lxtsdeccts
-.Lxtsdecctsout:
 	eor		v0.16b, v0.16b, v4.16b
 	decrypt_block	v0, w3, x2, x8, w7
 	eor		v0.16b, v0.16b, v4.16b
 	st1		{v0.16b}, [x0], #16
-	cbz		w4, .Lxtsdecout
-	subs		w4, w4, #16
 	next_tweak	v4, v4, v8
-	b		.Lxtsdecloop
+	subs		x4, x4, #16
+	bpl		.Lxtsdecloop
 .Lxtsdecout:
 	st1		{v4.16b}, [x6]
 	frame_pop
 	ret
-
-.Lxtsdeccts:
-	adr_l		x8, .Lcts_permute_table
-
-	add		x1, x1, w4, sxtw	/* rewind input pointer */
-	add		w4, w4, #16		/* # bytes in final block */
-	add		x9, x8, #32
-	add		x8, x8, x4
-	sub		x9, x9, x4
-	add		x4, x0, x4		/* output address of final block */
-
-	next_tweak	v5, v4, v8
-
-	ld1		{v1.16b}, [x1]		/* load final block */
-	ld1		{v2.16b}, [x8]
-	ld1		{v3.16b}, [x9]
-
-	eor		v0.16b, v0.16b, v5.16b
-	decrypt_block	v0, w3, x2, x8, w7
-	eor		v0.16b, v0.16b, v5.16b
-
-	tbl		v2.16b, {v0.16b}, v2.16b
-	tbx		v0.16b, {v1.16b}, v3.16b
-
-	st1		{v2.16b}, [x4]			/* overlapping stores */
-	mov		w4, wzr
-	b		.Lxtsdecctsout
 AES_FUNC_END(aes_xts_decrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_XTS */
 
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC_MACS)
 	/*
diff --git a/lib/crypto/arm64/aes-neon.S b/lib/crypto/arm64/aes-neon.S
index f37b1dbd887ff..d40e12c083bd8 100644
--- a/lib/crypto/arm64/aes-neon.S
+++ b/lib/crypto/arm64/aes-neon.S
@@ -19,11 +19,6 @@
 	xts_load_mask	\tmp
 	.endm
 
-	/* special case for the neon-bs driver calling into this one for CTS */
-	.macro		xts_cts_skip_tw, reg, lbl
-	tbnz		\reg, #1, \lbl
-	.endm
-
 	/* multiply by polynomial 'x' in GF(2^8) */
 	.macro		mul_by_x, out, in, temp, const
 	sshr		\temp, \in, #7
diff --git a/lib/crypto/arm64/aes-neonbs-core.S b/lib/crypto/arm64/aes-neonbs-core.S
index 6bcdd865587f7..b759cd0462ed2 100644
--- a/lib/crypto/arm64/aes-neonbs-core.S
+++ b/lib/crypto/arm64/aes-neonbs-core.S
@@ -15,7 +15,6 @@
  */
 
 #include <linux/linkage.h>
-#include <linux/cfi_types.h>
 #include <asm/assembler.h>
 
 	.text
@@ -729,7 +728,7 @@ SYM_FUNC_START(aesbs_cbc_decrypt)
 SYM_FUNC_END(aesbs_cbc_decrypt)
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC */
 
-#if IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
 	.macro		next_tweak, out, in, const, tmp
 	sshr		\tmp\().2d,  \in\().2d,   #63
 	and		\tmp\().16b, \tmp\().16b, \const\().16b
@@ -739,10 +738,12 @@ SYM_FUNC_END(aesbs_cbc_decrypt)
 	.endm
 
 	/*
-	 * aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		     int blocks, u8 iv[])
-	 * aesbs_xts_decrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
-	 *		     int blocks, u8 iv[])
+	 * aesbs_xts_encrypt(u8 out[], const u8 in[], const u8 rk[], int rounds,
+	 *		     size_t blocks, u8 iv[])
+	 * aesbs_xts_decrypt(u8 out[], const u8 in[], const u8 rk[], int rounds,
+	 *		     size_t blocks, u8 iv[])
+	 *
+	 * Requires blocks > 0 and blocks % 8 == 0.
 	 */
 SYM_FUNC_START_LOCAL(__xts_crypt8)
 	movi		v18.2s, #0x1
@@ -809,14 +810,14 @@ SYM_FUNC_END(__xts_crypt8)
 	ret
 	.endm
 
-SYM_TYPED_FUNC_START(aesbs_xts_encrypt)
+SYM_FUNC_START(aesbs_xts_encrypt)
 	__xts_crypt	aesbs_encrypt8, v0, v1, v4, v6, v3, v7, v2, v5
 SYM_FUNC_END(aesbs_xts_encrypt)
 
-SYM_TYPED_FUNC_START(aesbs_xts_decrypt)
+SYM_FUNC_START(aesbs_xts_decrypt)
 	__xts_crypt	aesbs_decrypt8, v0, v1, v6, v4, v2, v7, v3, v5
 SYM_FUNC_END(aesbs_xts_decrypt)
-#endif /* CONFIG_CRYPTO_AES_ARM64_BS */
+#endif /* CONFIG_CRYPTO_LIB_AES_XTS */
 
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
 	.macro		next_ctr, v
diff --git a/lib/crypto/arm64/aes.h b/lib/crypto/arm64/aes.h
index 9d99cc5e2fd23..b1b654adf8f36 100644
--- a/lib/crypto/arm64/aes.h
+++ b/lib/crypto/arm64/aes.h
@@ -134,22 +134,10 @@ int ce_aes_expandkey(struct crypto_aes_ctx *ctx, const u8 *in_key,
 }
 EXPORT_SYMBOL(ce_aes_expandkey);
 
-EXPORT_SYMBOL_NS_GPL(neon_aes_xts_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(neon_aes_xts_decrypt, "CRYPTO_INTERNAL");
-
-EXPORT_SYMBOL_NS_GPL(ce_aes_xts_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_xts_decrypt, "CRYPTO_INTERNAL");
 #if IS_MODULE(CONFIG_CRYPTO_AES_ARM64_CE_CCM)
 EXPORT_SYMBOL_NS_GPL(ce_aes_mac_update, "CRYPTO_INTERNAL");
 #endif
 
-#if IS_MODULE(CONFIG_CRYPTO_AES_ARM64_BS)
-EXPORT_SYMBOL_NS_GPL(neon_aes_ecb_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_convert_key, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_xts_encrypt, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_xts_decrypt, "CRYPTO_INTERNAL");
-#endif
-
 static void aes_encrypt_arch(const struct aes_enckey *key,
 			     u8 out[AES_BLOCK_SIZE],
 			     const u8 in[AES_BLOCK_SIZE])
@@ -200,9 +188,16 @@ static bool aes_cbcmac_blocks_arch(u8 h[AES_BLOCK_SIZE],
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC_MACS */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB) || \
+	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
+asmlinkage void neon_aes_ecb_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				     int rounds, size_t blocks);
+#endif
+
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB) ||     \
 	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC) || \
-	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
+	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR) || \
+	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
 /*
  * The NEON bit-sliced format for AES keys is quite large, at 1.7 KiB per key.
  * To avoid bloating the library's AES key structure on all arm64 CPUs (even
@@ -219,6 +214,8 @@ static bool aes_cbcmac_blocks_arch(u8 h[AES_BLOCK_SIZE],
 
 static __ro_after_init u8 __percpu *aesbs_key_buf;
 
+asmlinkage void aesbs_convert_key(u8 out[], const u32 rk[], int rounds);
+
 /*
  * Acquire exclusive access to this CPU's bit-sliced key buffer by disabling
  * preemption and softirqs.  Must be called outside scoped_ksimd() after
@@ -649,6 +646,123 @@ static bool aes_xctr_arch(u8 *dst, const u8 *src, size_t len, u64 ctr,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CTR */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
+asmlinkage void ce_aes_xts_encrypt(u8 out[], const u8 in[], const u32 rk1[],
+				   int rounds, size_t bytes, const u32 rk2[],
+				   u8 iv[], int first);
+asmlinkage void ce_aes_xts_decrypt(u8 out[], const u8 in[], const u32 rk1[],
+				   int rounds, size_t bytes, const u32 rk2[],
+				   u8 iv[], int first);
+asmlinkage void neon_aes_xts_encrypt(u8 out[], const u8 in[], const u32 rk1[],
+				     int rounds, size_t bytes, const u32 rk2[],
+				     u8 iv[], int first);
+asmlinkage void neon_aes_xts_decrypt(u8 out[], const u8 in[], const u32 rk1[],
+				     int rounds, size_t bytes, const u32 rk2[],
+				     u8 iv[], int first);
+asmlinkage void aesbs_xts_encrypt(u8 out[], const u8 in[], const u8 rk[],
+				  int rounds, size_t blocks, u8 iv[]);
+asmlinkage void aesbs_xts_decrypt(u8 out[], const u8 in[], const u8 rk[],
+				  int rounds, size_t blocks, u8 iv[]);
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+static bool aes_xts_crypt_arm64(u8 *dst, const u8 *src, size_t len,
+				u8 tweak[AES_BLOCK_SIZE],
+				const struct aes_xts_key *key,
+				unsigned int flags, bool enc)
+{
+	int first = !(flags & AES_XTS_CONT);
+
+	if (!static_branch_likely(&have_neon) || unlikely(!may_use_simd()))
+		return false;
+
+	if (static_branch_likely(&have_aes)) {
+		scoped_ksimd() {
+			if (enc)
+				ce_aes_xts_encrypt(dst, src,
+						   key->main_key.k.rndkeys,
+						   key->main_key.nrounds, len,
+						   key->tweak_key.k.rndkeys,
+						   tweak, first);
+			else
+				ce_aes_xts_decrypt(
+					dst, src,
+					key->main_key.inv_k.inv_rndkeys,
+					key->main_key.nrounds, len,
+					key->tweak_key.k.rndkeys, tweak, first);
+		}
+	} else {
+		while (aesbs_key_buf && len >= 8 * AES_BLOCK_SIZE) {
+			size_t blocks =
+				round_down(min(len, SZ_4K) / AES_BLOCK_SIZE, 8);
+			u8 *bs_key = aesbs_lock_key_buf();
+
+			scoped_ksimd() {
+				if (first) {
+					neon_aes_ecb_encrypt(
+						tweak, tweak,
+						key->tweak_key.k.rndkeys,
+						key->tweak_key.nrounds, 1);
+					first = 0;
+				}
+				aesbs_convert_key(bs_key,
+						  key->main_key.k.rndkeys,
+						  key->main_key.nrounds);
+				if (enc)
+					aesbs_xts_encrypt(dst, src, bs_key,
+							  key->main_key.nrounds,
+							  blocks, tweak);
+				else
+					aesbs_xts_decrypt(dst, src, bs_key,
+							  key->main_key.nrounds,
+							  blocks, tweak);
+			}
+			aesbs_unlock_key_buf(bs_key);
+
+			dst += blocks * AES_BLOCK_SIZE;
+			src += blocks * AES_BLOCK_SIZE;
+			len -= blocks * AES_BLOCK_SIZE;
+		}
+		if (len) {
+			scoped_ksimd() {
+				if (enc)
+					neon_aes_xts_encrypt(
+						dst, src,
+						key->main_key.k.rndkeys,
+						key->main_key.nrounds, len,
+						key->tweak_key.k.rndkeys, tweak,
+						first);
+				else
+					neon_aes_xts_decrypt(
+						dst, src,
+						key->main_key.inv_k.inv_rndkeys,
+						key->main_key.nrounds, len,
+						key->tweak_key.k.rndkeys, tweak,
+						first);
+			}
+		}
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
+	return aes_xts_crypt_arm64(dst, src, len, tweak, key, flags, true);
+}
+
+#define aes_xts_decrypt_arch aes_xts_decrypt_arch
+static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 tweak[AES_BLOCK_SIZE],
+				 const struct aes_xts_key *key,
+				 unsigned int flags)
+{
+	return aes_xts_crypt_arm64(dst, src, len, tweak, key, flags, false);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_XTS */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
-- 
2.98.0


