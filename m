Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02160606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pk2OvXsb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSh0K5rz3cZf;
	Tue, 29 Dec 2026 09:23:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496579;
	cv=none; b=Flpow9DoV3sGpMkYyeVwDGzSahmJwOx9EZKQEDPEq/VPqDd7zmcCJdm3KnwxFU4oIIZ3nQyhWAGyhuDhLjXt+t8cd0L4QvUOwDtEKALke4ci6nWLTQCdzCcdFVNjGIB8rFA7wwtlNaCPGJLIQzu4ZtaT2ugTxTKYv5b+tQRtwHOX+30j6Aws8PCVeE9lyxruR/7tmUUGxKyfFC/DJreesPE5WqA6M5OHlEnBAkPI/lQOX1Nsobwr5dfJlLJLzGBNxF8rh6LN+V5obexmY3IlX/vRKJQ6bVUYFueMZ3g3715aRDM/5yZBm9HUTKq2agFZNbqZO91+26N12HhLVo/hGg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496579; c=relaxed/relaxed;
	bh=UXA4HSYe92ZJIjPnsD6jq/EFHJr59BtLZ4tyGcu/BE8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=eLJuve5kDBnR7cEs8hOLwA3amfPVF5RKEx4lVIXxCKQd8Y6wS4jctLCJ0TYeP2JfAu3gPPw8kH/5hbrwS1Lp16WJadTTGno6YYr1LjSW812JE2M39oURcysi7sZM5EKJbRW6L3MRzhTecKX5dXLTp9zH/kwkpbMLsik1GF6+/Pl1n8/hR/EuLm84np0ETGHhe/8OsbHTbRbXzTw9dmjknsUmQeDxKS+o8YcFJ91+dyUkQOE2rUd6xEGIdQ242+/K+BgmdF1hAkVq16BFIEHs7kLMP389vsluQZu9cnsKY2a/Ss7lLUNQ7Zj1kc6CGy+ftMFRT+2gF+wPTuzc+6q/PA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pk2OvXsb; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pk2OvXsb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrSG2Jqgz3c3K
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:37 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A0C78612D6;
	Mon, 28 Dec 2026 22:22:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F15301F000E4;
	Mon, 28 Dec 2026 22:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496549;
	bh=UXA4HSYe92ZJIjPnsD6jq/EFHJr59BtLZ4tyGcu/BE8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pk2OvXsbCRY30ny8dqOC4LxtehCU8DWe5YRg82kkEc95Gx8u7owf5fnehLantkF6g
	 olE+xNY/BRfB0fXe2iK2HvrP5Xno/VBrr2Z+blwkNoI5zTLAVajTp0kWB/+HAN4NP3
	 TfDOpO2X4/WF4dwourFQnMl5S9w/vy40HldUWayckR4I/gWYlA9+ZWAZjAtoZLuQBw
	 RAfmcbfcKrI7/TBvyg5i1oHiTrHObOY+dTAV3wZtEIPvwGH+GljQ2dviHqmXjBcTFL
	 GnEC2TrCzLEoWJSqUZmMZiFNx404RDp12vCdIot7Uq59dR2ug5qTjVYgVAZxU5LjAn
	 EyllZ2dHv9GtQ==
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
Subject: [PATCH 31/40] lib/crypto: s390/aes-gcm: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:34 -0800
Message-ID: <20261228222145.1157409-32-ebiggers@kernel.org>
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

Replace the "gcm-aes-s390" crypto_aead algorithm with implementations of
the AES-GCM library hooks, and re-enable "gcm-aes-lib" and
"rfc4106-gcm-aes-lib" on s390.  This simplifies the code and results in
both the AES-GCM library and crypto_aead being optimized rather than
just crypto_aead.  It also fixes the longstanding issue where this
optimization was disabled by default.

Key changes as part of fitting the code into lib/crypto/:

- Reuse the precomputed GHASH subkey H from struct aes_gcm_key via
  CPACF_KMA_HS instead of having KMA re-derive H on every call.

- Use a single cpacf_kma() call in the one-shot hooks for contiguous
  messages, and use cpacf_kma() in the data update hooks for full
  payload blocks in incremental and nonlinear requests.  For nonlinear
  requests, this eliminates the custom scatterlist walker in aes_s390.c
  and leaves AAD hashing, J_0 encryption, partial blocks, and tag
  finalization to lib/crypto/aes.c (which still uses CPACF KIMD GHASH
  and KM AES).  Contiguous messages should be faster by reusing H and
  avoiding scatterlist walking, and rfc4106(gcm(aes)) avoids template
  overhead, while nonlinear messages retain CPACF acceleration.

- Fix the old driver's 32-bit bit-length overflow on AAD or payloads of
  512 MiB or larger by computing bit lengths in 64 bits.

- Move polyval_acc_to_ghash() and ghash_acc_to_polyval() from
  lib/crypto/gf128hash.c to include/crypto/gf128hash.h so that the
  s390 AES-GCM update hooks can convert the GHASH accumulator.

This removes the last code in the aes_s390 module, so remove it, its
kconfig option CRYPTO_AES_S390, and its defconfig entries.  The s390
optimized AES mode code is now automatically part of the libaes module
when an in-kernel user needs the algorithms.  The corresponding
crypto_skcipher and crypto_aead support is now provided by the aes
module, controlled by the pre-existing options CRYPTO_AES, CRYPTO_ECB,
CRYPTO_CBC, CRYPTO_CTR, CRYPTO_XTS, and CRYPTO_GCM.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/s390/configs/debug_defconfig |   1 -
 arch/s390/configs/defconfig       |   1 -
 arch/s390/crypto/Kconfig          |  20 --
 arch/s390/crypto/Makefile         |   1 -
 arch/s390/crypto/aes_s390.c       | 411 ------------------------------
 crypto/aes.c                      |   5 +-
 include/crypto/gf128hash.h        |  25 ++
 lib/crypto/gf128hash.c            |  16 --
 lib/crypto/s390/aes.h             | 156 ++++++++++++
 lib/crypto/s390/gf128hash.h       |   2 +-
 10 files changed, 185 insertions(+), 453 deletions(-)
 delete mode 100644 arch/s390/crypto/aes_s390.c

diff --git a/arch/s390/configs/debug_defconfig b/arch/s390/configs/debug_defconfig
index c4602f6135174..5ef8ff91c1656 100644
--- a/arch/s390/configs/debug_defconfig
+++ b/arch/s390/configs/debug_defconfig
@@ -820,7 +820,6 @@ CONFIG_CRYPTO_USER_API_HASH=m
 CONFIG_CRYPTO_USER_API_SKCIPHER=m
 CONFIG_CRYPTO_USER_API_RNG=m
 CONFIG_CRYPTO_USER_API_AEAD=m
-CONFIG_CRYPTO_AES_S390=m
 CONFIG_CRYPTO_HMAC_S390=m
 CONFIG_ZCRYPT=m
 CONFIG_PKEY=m
diff --git a/arch/s390/configs/defconfig b/arch/s390/configs/defconfig
index 8be78e2b0da87..19ca70e649843 100644
--- a/arch/s390/configs/defconfig
+++ b/arch/s390/configs/defconfig
@@ -805,7 +805,6 @@ CONFIG_CRYPTO_USER_API_HASH=m
 CONFIG_CRYPTO_USER_API_SKCIPHER=m
 CONFIG_CRYPTO_USER_API_RNG=m
 CONFIG_CRYPTO_USER_API_AEAD=m
-CONFIG_CRYPTO_AES_S390=m
 CONFIG_CRYPTO_HMAC_S390=m
 CONFIG_ZCRYPT=m
 CONFIG_PKEY=m
diff --git a/arch/s390/crypto/Kconfig b/arch/s390/crypto/Kconfig
index 228570a1b2331..4c58970244310 100644
--- a/arch/s390/crypto/Kconfig
+++ b/arch/s390/crypto/Kconfig
@@ -2,26 +2,6 @@
 
 menu "Accelerated Cryptographic Algorithms for CPU (s390)"
 
-config CRYPTO_AES_S390
-	tristate "Ciphers: AES, modes: ECB, CBC, CTR, XTS, GCM"
-	select CRYPTO_AEAD
-	select CRYPTO_SKCIPHER
-	help
-	  AEAD cipher: AES with GCM
-	  Length-preserving ciphers: AES with ECB, CBC, XTS, and CTR modes
-
-	  Architecture: s390
-
-	  As of z9 the ECB and CBC modes are hardware accelerated
-	  for 128 bit keys.
-
-	  As of z10 the ECB and CBC modes are hardware accelerated
-	  for all AES key sizes.
-
-	  As of z196 the CTR mode is hardware accelerated for all AES
-	  key sizes and XTS mode is hardware accelerated for 256 and
-	  512 bit keys.
-
 config CRYPTO_HMAC_S390
 	tristate "Keyed-hash message authentication code: HMAC"
 	select CRYPTO_HASH
diff --git a/arch/s390/crypto/Makefile b/arch/s390/crypto/Makefile
index 1d64208139357..7a5fb0c6b8052 100644
--- a/arch/s390/crypto/Makefile
+++ b/arch/s390/crypto/Makefile
@@ -5,7 +5,6 @@
 
 CONTEXT_ANALYSIS := y
 
-obj-$(CONFIG_CRYPTO_AES_S390) += aes_s390.o
 obj-$(CONFIG_CRYPTO_PAES_S390) += paes_s390.o
 obj-$(CONFIG_S390_PRNG) += prng.o
 obj-$(CONFIG_CRYPTO_HMAC_S390) += hmac_s390.o
diff --git a/arch/s390/crypto/aes_s390.c b/arch/s390/crypto/aes_s390.c
deleted file mode 100644
index 817bdf4a1f39a..0000000000000
--- a/arch/s390/crypto/aes_s390.c
+++ /dev/null
@@ -1,411 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0+
-/*
- * Cryptographic API.
- *
- * s390 implementation of the AES Cipher Algorithm.
- *
- * s390 Version:
- *   Copyright IBM Corp. 2005, 2017
- *   Author(s): Jan Glauber (jang@de.ibm.com)
- *		Sebastian Siewior (sebastian@breakpoint.cc> SW-Fallback
- *		Patrick Steuer <patrick.steuer@de.ibm.com>
- *		Harald Freudenberger <freude@de.ibm.com>
- *
- * Derived from "crypto/aes_generic.c"
- */
-
-#define pr_fmt(fmt) "aes_s390: " fmt
-
-#include <crypto/aes.h>
-#include <crypto/algapi.h>
-#include <crypto/ghash.h>
-#include <crypto/internal/aead.h>
-#include <crypto/internal/skcipher.h>
-#include <crypto/scatterwalk.h>
-#include <linux/err.h>
-#include <linux/module.h>
-#include <linux/cpufeature.h>
-#include <linux/init.h>
-#include <linux/fips.h>
-#include <linux/string.h>
-#include <crypto/xts.h>
-#include <asm/cpacf.h>
-
-static cpacf_mask_t kma_functions;
-
-struct s390_aes_ctx {
-	u8 key[AES_MAX_KEY_SIZE];
-	int key_len;
-	unsigned long fc;
-};
-
-struct gcm_sg_walk {
-	struct scatter_walk walk;
-	unsigned int walk_bytes;
-	unsigned int walk_bytes_remain;
-	u8 buf[AES_BLOCK_SIZE];
-	unsigned int buf_bytes;
-	u8 *ptr;
-	unsigned int nbytes;
-};
-
-static int gcm_aes_setkey(struct crypto_aead *tfm, const u8 *key,
-			  unsigned int keylen)
-{
-	struct s390_aes_ctx *ctx = crypto_aead_ctx(tfm);
-
-	switch (keylen) {
-	case AES_KEYSIZE_128:
-		ctx->fc = CPACF_KMA_GCM_AES_128;
-		break;
-	case AES_KEYSIZE_192:
-		ctx->fc = CPACF_KMA_GCM_AES_192;
-		break;
-	case AES_KEYSIZE_256:
-		ctx->fc = CPACF_KMA_GCM_AES_256;
-		break;
-	default:
-		return -EINVAL;
-	}
-
-	memcpy(ctx->key, key, keylen);
-	ctx->key_len = keylen;
-	return 0;
-}
-
-static int gcm_aes_setauthsize(struct crypto_aead *tfm, unsigned int authsize)
-{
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
-	return 0;
-}
-
-static void gcm_walk_start(struct gcm_sg_walk *gw, struct scatterlist *sg,
-			   unsigned int len)
-{
-	memset(gw, 0, sizeof(*gw));
-	gw->walk_bytes_remain = len;
-	scatterwalk_start(&gw->walk, sg);
-}
-
-static inline unsigned int _gcm_sg_clamp_and_map(struct gcm_sg_walk *gw)
-{
-	if (gw->walk_bytes_remain == 0)
-		return 0;
-	gw->walk_bytes = scatterwalk_next(&gw->walk, gw->walk_bytes_remain);
-	return gw->walk_bytes;
-}
-
-static inline void _gcm_sg_unmap_and_advance(struct gcm_sg_walk *gw,
-					     unsigned int nbytes, bool out)
-{
-	gw->walk_bytes_remain -= nbytes;
-	if (out)
-		scatterwalk_done_dst(&gw->walk, nbytes);
-	else
-		scatterwalk_done_src(&gw->walk, nbytes);
-}
-
-static int gcm_in_walk_go(struct gcm_sg_walk *gw, unsigned int minbytesneeded)
-{
-	int n;
-
-	if (gw->buf_bytes && gw->buf_bytes >= minbytesneeded) {
-		gw->ptr = gw->buf;
-		gw->nbytes = gw->buf_bytes;
-		goto out;
-	}
-
-	if (gw->walk_bytes_remain == 0) {
-		gw->ptr = NULL;
-		gw->nbytes = 0;
-		goto out;
-	}
-
-	if (!_gcm_sg_clamp_and_map(gw)) {
-		gw->ptr = NULL;
-		gw->nbytes = 0;
-		goto out;
-	}
-
-	if (!gw->buf_bytes && gw->walk_bytes >= minbytesneeded) {
-		gw->ptr = gw->walk.addr;
-		gw->nbytes = gw->walk_bytes;
-		goto out;
-	}
-
-	while (1) {
-		n = min(gw->walk_bytes, AES_BLOCK_SIZE - gw->buf_bytes);
-		memcpy(gw->buf + gw->buf_bytes, gw->walk.addr, n);
-		gw->buf_bytes += n;
-		_gcm_sg_unmap_and_advance(gw, n, false);
-		if (gw->buf_bytes >= minbytesneeded) {
-			gw->ptr = gw->buf;
-			gw->nbytes = gw->buf_bytes;
-			goto out;
-		}
-		if (!_gcm_sg_clamp_and_map(gw)) {
-			gw->ptr = NULL;
-			gw->nbytes = 0;
-			goto out;
-		}
-	}
-
-out:
-	return gw->nbytes;
-}
-
-static int gcm_out_walk_go(struct gcm_sg_walk *gw, unsigned int minbytesneeded)
-{
-	if (gw->walk_bytes_remain == 0) {
-		gw->ptr = NULL;
-		gw->nbytes = 0;
-		goto out;
-	}
-
-	if (!_gcm_sg_clamp_and_map(gw)) {
-		gw->ptr = NULL;
-		gw->nbytes = 0;
-		goto out;
-	}
-
-	if (gw->walk_bytes >= minbytesneeded) {
-		gw->ptr = gw->walk.addr;
-		gw->nbytes = gw->walk_bytes;
-		goto out;
-	}
-
-	scatterwalk_unmap(&gw->walk);
-
-	gw->ptr = gw->buf;
-	gw->nbytes = sizeof(gw->buf);
-
-out:
-	return gw->nbytes;
-}
-
-static int gcm_in_walk_done(struct gcm_sg_walk *gw, unsigned int bytesdone)
-{
-	if (gw->ptr == NULL)
-		return 0;
-
-	if (gw->ptr == gw->buf) {
-		int n = gw->buf_bytes - bytesdone;
-		if (n > 0) {
-			memmove(gw->buf, gw->buf + bytesdone, n);
-			gw->buf_bytes = n;
-		} else
-			gw->buf_bytes = 0;
-	} else
-		_gcm_sg_unmap_and_advance(gw, bytesdone, false);
-
-	return bytesdone;
-}
-
-static int gcm_out_walk_done(struct gcm_sg_walk *gw, unsigned int bytesdone)
-{
-	int i, n;
-
-	if (gw->ptr == NULL)
-		return 0;
-
-	if (gw->ptr == gw->buf) {
-		for (i = 0; i < bytesdone; i += n) {
-			if (!_gcm_sg_clamp_and_map(gw))
-				return i;
-			n = min(gw->walk_bytes, bytesdone - i);
-			memcpy(gw->walk.addr, gw->buf + i, n);
-			_gcm_sg_unmap_and_advance(gw, n, true);
-		}
-	} else
-		_gcm_sg_unmap_and_advance(gw, bytesdone, true);
-
-	return bytesdone;
-}
-
-static int gcm_aes_crypt(struct aead_request *req, unsigned int flags)
-{
-	struct crypto_aead *tfm = crypto_aead_reqtfm(req);
-	struct s390_aes_ctx *ctx = crypto_aead_ctx(tfm);
-	unsigned int ivsize = crypto_aead_ivsize(tfm);
-	unsigned int taglen = crypto_aead_authsize(tfm);
-	unsigned int aadlen = req->assoclen;
-	unsigned int pclen = req->cryptlen;
-	int ret = 0;
-
-	unsigned int n, len, in_bytes, out_bytes,
-		     min_bytes, bytes, aad_bytes, pc_bytes;
-	struct gcm_sg_walk gw_in, gw_out;
-	u8 tag[GHASH_DIGEST_SIZE];
-
-	struct {
-		u32 _[3];		/* reserved */
-		u32 cv;			/* Counter Value */
-		u8 t[GHASH_DIGEST_SIZE];/* Tag */
-		u8 h[AES_BLOCK_SIZE];	/* Hash-subkey */
-		u64 taadl;		/* Total AAD Length */
-		u64 tpcl;		/* Total Plain-/Cipher-text Length */
-		u8 j0[GHASH_BLOCK_SIZE];/* initial counter value */
-		u8 k[AES_MAX_KEY_SIZE];	/* Key */
-	} param;
-
-	/*
-	 * encrypt
-	 *   req->src: aad||plaintext
-	 *   req->dst: aad||ciphertext||tag
-	 * decrypt
-	 *   req->src: aad||ciphertext||tag
-	 *   req->dst: aad||plaintext, return 0 or -EBADMSG
-	 * aad, plaintext and ciphertext may be empty.
-	 */
-	if (flags & CPACF_DECRYPT)
-		pclen -= taglen;
-	len = aadlen + pclen;
-
-	memset(&param, 0, sizeof(param));
-	param.cv = 1;
-	param.taadl = aadlen * 8;
-	param.tpcl = pclen * 8;
-	memcpy(param.j0, req->iv, ivsize);
-	*(u32 *)(param.j0 + ivsize) = 1;
-	memcpy(param.k, ctx->key, ctx->key_len);
-
-	gcm_walk_start(&gw_in, req->src, len);
-	gcm_walk_start(&gw_out, req->dst, len);
-
-	do {
-		min_bytes = min_t(unsigned int,
-				  aadlen > 0 ? aadlen : pclen, AES_BLOCK_SIZE);
-		in_bytes = gcm_in_walk_go(&gw_in, min_bytes);
-		out_bytes = gcm_out_walk_go(&gw_out, min_bytes);
-		bytes = min(in_bytes, out_bytes);
-
-		if (aadlen + pclen <= bytes) {
-			aad_bytes = aadlen;
-			pc_bytes = pclen;
-			flags |= CPACF_KMA_LAAD | CPACF_KMA_LPC;
-		} else {
-			if (aadlen <= bytes) {
-				aad_bytes = aadlen;
-				pc_bytes = (bytes - aadlen) &
-					   ~(AES_BLOCK_SIZE - 1);
-				flags |= CPACF_KMA_LAAD;
-			} else {
-				aad_bytes = bytes & ~(AES_BLOCK_SIZE - 1);
-				pc_bytes = 0;
-			}
-		}
-
-		if (aad_bytes > 0)
-			memcpy(gw_out.ptr, gw_in.ptr, aad_bytes);
-
-		cpacf_kma(ctx->fc | flags, &param,
-			  gw_out.ptr + aad_bytes,
-			  gw_in.ptr + aad_bytes, pc_bytes,
-			  gw_in.ptr, aad_bytes);
-
-		n = aad_bytes + pc_bytes;
-		if (gcm_in_walk_done(&gw_in, n) != n) {
-			ret = -ENOMEM;
-			goto out;
-		}
-		if (gcm_out_walk_done(&gw_out, n) != n) {
-			ret = -ENOMEM;
-			goto out;
-		}
-		aadlen -= aad_bytes;
-		pclen -= pc_bytes;
-	} while (aadlen + pclen > 0);
-
-	if (flags & CPACF_DECRYPT) {
-		scatterwalk_map_and_copy(tag, req->src, len, taglen, 0);
-		if (crypto_memneq(tag, param.t, taglen))
-			ret = -EBADMSG;
-	} else
-		scatterwalk_map_and_copy(param.t, req->dst, len, taglen, 1);
-
-out:
-	memzero_explicit(&param, sizeof(param));
-	memzero_explicit(gw_in.buf, sizeof(gw_in.buf));
-	memzero_explicit(gw_out.buf, sizeof(gw_out.buf));
-	return ret;
-}
-
-static int gcm_aes_encrypt(struct aead_request *req)
-{
-	return gcm_aes_crypt(req, CPACF_ENCRYPT);
-}
-
-static int gcm_aes_decrypt(struct aead_request *req)
-{
-	return gcm_aes_crypt(req, CPACF_DECRYPT);
-}
-
-static struct aead_alg gcm_aes_aead = {
-	.setkey			= gcm_aes_setkey,
-	.setauthsize		= gcm_aes_setauthsize,
-	.encrypt		= gcm_aes_encrypt,
-	.decrypt		= gcm_aes_decrypt,
-
-	.ivsize			= GHASH_BLOCK_SIZE - sizeof(u32),
-	.maxauthsize		= GHASH_DIGEST_SIZE,
-	.chunksize		= AES_BLOCK_SIZE,
-
-	.base			= {
-		.cra_blocksize		= 1,
-		.cra_ctxsize		= sizeof(struct s390_aes_ctx),
-		.cra_priority		= 900,
-		.cra_name		= "gcm(aes)",
-		.cra_driver_name	= "gcm-aes-s390",
-		.cra_module		= THIS_MODULE,
-	},
-};
-
-static struct aead_alg *aes_s390_aead_alg;
-
-static void aes_s390_fini(void)
-{
-	if (aes_s390_aead_alg)
-		crypto_unregister_aead(aes_s390_aead_alg);
-}
-
-static int __init aes_s390_init(void)
-{
-	int ret;
-
-	/* Query available functions for KM, KMC, KMCTR and KMA */
-	cpacf_query(CPACF_KMA, &kma_functions);
-
-	if (cpacf_test_func(&kma_functions, CPACF_KMA_GCM_AES_128) ||
-	    cpacf_test_func(&kma_functions, CPACF_KMA_GCM_AES_192) ||
-	    cpacf_test_func(&kma_functions, CPACF_KMA_GCM_AES_256)) {
-		ret = crypto_register_aead(&gcm_aes_aead);
-		if (ret)
-			goto out_err;
-		aes_s390_aead_alg = &gcm_aes_aead;
-	}
-
-	return 0;
-out_err:
-	aes_s390_fini();
-	return ret;
-}
-
-module_cpu_feature_match(S390_CPU_FEATURE_MSA, aes_s390_init);
-module_exit(aes_s390_fini);
-
-MODULE_ALIAS_CRYPTO("aes-all");
-
-MODULE_DESCRIPTION("Rijndael (AES) Cipher Algorithm");
-MODULE_LICENSE("GPL");
diff --git a/crypto/aes.c b/crypto/aes.c
index da421b072d987..b2a7fb538add6 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -1221,8 +1221,7 @@ static struct aead_alg aead_algs[] = {
 	 * code is migrated into the library.
 	 */
 #if IS_ENABLED(CONFIG_CRYPTO_GCM) && \
-	!(IS_ENABLED(CONFIG_PPC) || \
-	  IS_ENABLED(CONFIG_S390))
+	!IS_ENABLED(CONFIG_PPC)
 	{
 		.base.cra_name = "gcm(aes)",
 		.base.cra_driver_name = "gcm-aes-lib",
@@ -1230,6 +1229,7 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = 1,
@@ -1250,6 +1250,7 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 520 : 130,
 		.base.cra_blocksize = 1,
diff --git a/include/crypto/gf128hash.h b/include/crypto/gf128hash.h
index 0d974f4a580a7..0af8fb57deb09 100644
--- a/include/crypto/gf128hash.h
+++ b/include/crypto/gf128hash.h
@@ -11,6 +11,7 @@
 #include <crypto/ghash.h>
 #include <linux/string.h>
 #include <linux/types.h>
+#include <linux/unaligned.h>
 
 #define POLYVAL_BLOCK_SIZE	16
 #define POLYVAL_DIGEST_SIZE	16
@@ -323,4 +324,28 @@ static inline void polyval(const struct polyval_key *key,
 	polyval_final(&ctx, out);
 }
 
+/*
+ * Internal helpers for lib/crypto/ to convert a GHASH accumulator between
+ * POLYVAL format and GHASH format.  Not part of the public API.
+ */
+static inline void polyval_acc_to_ghash(const struct polyval_elem *in,
+					u8 out[GHASH_BLOCK_SIZE])
+{
+	u64 hi = le64_to_cpu(in->hi);
+	u64 lo = le64_to_cpu(in->lo);
+
+	put_unaligned_be64(hi, &out[0]);
+	put_unaligned_be64(lo, &out[8]);
+}
+
+static inline void ghash_acc_to_polyval(const u8 in[GHASH_BLOCK_SIZE],
+					struct polyval_elem *out)
+{
+	u64 lo = get_unaligned_be64(&in[8]);
+	u64 hi = get_unaligned_be64(&in[0]);
+
+	out->lo = cpu_to_le64(lo);
+	out->hi = cpu_to_le64(hi);
+}
+
 #endif /* _CRYPTO_GF128HASH_H */
diff --git a/lib/crypto/gf128hash.c b/lib/crypto/gf128hash.c
index 5b8ae98cafedb..ced09af9660b0 100644
--- a/lib/crypto/gf128hash.c
+++ b/lib/crypto/gf128hash.c
@@ -260,22 +260,6 @@ static void __maybe_unused ghash_key_to_polyval(const u8 in[GHASH_BLOCK_SIZE],
 	out->hi = cpu_to_le64(hi);
 }
 
-/* Convert the accumulator from POLYVAL format to GHASH format. */
-static void polyval_acc_to_ghash(const struct polyval_elem *in,
-				 u8 out[GHASH_BLOCK_SIZE])
-{
-	put_unaligned_be64(le64_to_cpu(in->hi), &out[0]);
-	put_unaligned_be64(le64_to_cpu(in->lo), &out[8]);
-}
-
-/* Convert the accumulator from GHASH format to POLYVAL format. */
-static void __maybe_unused ghash_acc_to_polyval(const u8 in[GHASH_BLOCK_SIZE],
-						struct polyval_elem *out)
-{
-	out->lo = cpu_to_le64(get_unaligned_be64(&in[8]));
-	out->hi = cpu_to_le64(get_unaligned_be64(&in[0]));
-}
-
 #ifdef CONFIG_CRYPTO_LIB_GF128HASH_ARCH
 #include "gf128hash.h" /* $(SRCARCH)/gf128hash.h */
 #endif
diff --git a/lib/crypto/s390/aes.h b/lib/crypto/s390/aes.h
index 7c5a44db05fa3..7e56c0d0a2189 100644
--- a/lib/crypto/s390/aes.h
+++ b/lib/crypto/s390/aes.h
@@ -21,6 +21,9 @@ static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_xts_aes128);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_xts_aes256);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_xts_full_aes128);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_xts_full_aes256);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kma_aes128);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kma_aes192);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kma_aes256);
 
 /*
  * When the CPU supports CPACF AES for the requested key length, we need only
@@ -349,6 +352,148 @@ static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_XTS */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_GCM)
+static_assert(IS_ENABLED(CONFIG_CRYPTO_LIB_GF128HASH_ARCH));
+
+struct aes_kma_param {
+	u32 reserved[3];
+	__be32 cv;
+	u8 t[AES_BLOCK_SIZE];
+	u8 h[AES_BLOCK_SIZE];
+	__be64 taadl;
+	__be64 tpcl;
+	u8 j0[AES_BLOCK_SIZE];
+	u8 k[AES_MAX_KEY_SIZE];
+} __aligned(8);
+static_assert(sizeof(struct aes_kma_param) == 112);
+
+static inline bool aes_kma_fc_s390(const struct aes_enckey *key,
+				   unsigned long *fc)
+{
+	if (key->len == AES_KEYSIZE_128) {
+		if (!static_branch_likely(&have_cpacf_kma_aes128))
+			return false;
+		*fc = CPACF_KMA_GCM_AES_128;
+	} else if (key->len == AES_KEYSIZE_192) {
+		if (!static_branch_likely(&have_cpacf_kma_aes192))
+			return false;
+		*fc = CPACF_KMA_GCM_AES_192;
+	} else {
+		if (!static_branch_likely(&have_cpacf_kma_aes256))
+			return false;
+		*fc = CPACF_KMA_GCM_AES_256;
+	}
+	return true;
+}
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+static bool aes_gcm_crypt_update_s390(u8 *dst, const u8 *src, size_t len,
+				      struct polyval_elem *ghash_acc,
+				      const __be32 ctr32[4],
+				      const struct aes_gcm_key *key,
+				      unsigned long modifier)
+{
+	struct aes_kma_param param;
+	unsigned long fc;
+
+	if (!aes_kma_fc_s390(&key->aes, &fc))
+		return false;
+
+	memset(&param, 0, sizeof(param));
+	/*
+	 * KMA pre-increments param.cv before encrypting each block with counter
+	 * (param.j0[0..11] || param.cv), whereas ctr32[3] already holds the
+	 * counter for the first block to process.
+	 */
+	param.cv = cpu_to_be32(be32_to_cpu(ctr32[3]) - 1);
+	polyval_acc_to_ghash(ghash_acc, param.t);
+	memcpy(param.h, key->ghash.h_raw, GHASH_BLOCK_SIZE);
+	memcpy(param.j0, ctr32, 12);
+	memcpy(param.k, key->aes.k.raw_key, key->aes.len);
+
+	cpacf_kma(fc | modifier | CPACF_KMA_LAAD | CPACF_KMA_HS, &param, dst,
+		  src, len, NULL, 0);
+
+	ghash_acc_to_polyval(param.t, ghash_acc);
+	memzero_explicit(&param, sizeof(param));
+	return true;
+}
+
+#define aes_gcm_encrypt_update_arch aes_gcm_encrypt_update_arch
+static bool aes_gcm_encrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					struct polyval_elem *ghash_acc,
+					const __be32 ctr32[4],
+					const struct aes_gcm_key *key)
+{
+	return aes_gcm_crypt_update_s390(dst, src, len, ghash_acc, ctr32, key,
+					 0);
+}
+
+#define aes_gcm_decrypt_update_arch aes_gcm_decrypt_update_arch
+static bool aes_gcm_decrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					struct polyval_elem *ghash_acc,
+					const __be32 ctr32[4],
+					const struct aes_gcm_key *key)
+{
+	return aes_gcm_crypt_update_s390(dst, src, len, ghash_acc, ctr32, key,
+					 CPACF_DECRYPT);
+}
+
+static __always_inline bool
+aes_gcm_crypt_s390(u8 *dst, const u8 *src, size_t data_len, u8 *authtag,
+		   const u8 *ad, size_t ad_len, const u8 nonce[12],
+		   const struct aes_gcm_key *key, bool enc, int *err)
+{
+	struct aes_kma_param param;
+	unsigned long fc;
+
+	if (!aes_kma_fc_s390(&key->aes, &fc))
+		return false;
+
+	memset(&param, 0, sizeof(param));
+	param.cv = cpu_to_be32(1);
+	param.taadl = cpu_to_be64((u64)ad_len * 8);
+	param.tpcl = cpu_to_be64((u64)data_len * 8);
+	memcpy(param.h, key->ghash.h_raw, GHASH_BLOCK_SIZE);
+	memcpy(param.j0, nonce, 12);
+	put_unaligned_be32(1, &param.j0[12]);
+	memcpy(param.k, key->aes.k.raw_key, key->aes.len);
+
+	cpacf_kma(fc | (enc ? 0 : CPACF_DECRYPT) | CPACF_KMA_LAAD |
+			  CPACF_KMA_LPC | CPACF_KMA_HS,
+		  &param, dst, src, data_len, ad, ad_len);
+
+	if (enc)
+		memcpy(authtag, param.t, key->authtag_len);
+	else
+		*err = crypto_memneq(authtag, param.t, key->authtag_len) ?
+			       -EBADMSG :
+			       0;
+	memzero_explicit(&param, sizeof(param));
+	return true;
+}
+
+#define aes_gcm_encrypt_arch aes_gcm_encrypt_arch
+static bool aes_gcm_encrypt_arch(u8 *dst, const u8 *src, size_t data_len,
+				 u8 *authtag, const u8 *ad, size_t ad_len,
+				 const u8 nonce[12],
+				 const struct aes_gcm_key *key)
+{
+	return aes_gcm_crypt_s390(dst, src, data_len, authtag, ad, ad_len,
+				  nonce, key, true, NULL);
+}
+
+#define aes_gcm_decrypt_arch aes_gcm_decrypt_arch
+static bool aes_gcm_decrypt_arch(u8 *dst, const u8 *src, size_t data_len,
+				 const u8 *authtag, const u8 *ad, size_t ad_len,
+				 const u8 nonce[12],
+				 const struct aes_gcm_key *key, int *err)
+{
+	return aes_gcm_crypt_s390(dst, src, data_len, (u8 *)authtag, ad, ad_len,
+				  nonce, key, false, err);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_GCM */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
@@ -356,10 +501,12 @@ static void aes_mod_init_arch(void)
 		cpacf_mask_t km_functions;
 		cpacf_mask_t kmc_functions;
 		cpacf_mask_t kmctr_functions;
+		cpacf_mask_t kma_functions;
 
 		cpacf_query(CPACF_KM, &km_functions);
 		cpacf_query(CPACF_KMC, &kmc_functions);
 		cpacf_query(CPACF_KMCTR, &kmctr_functions);
+		cpacf_query(CPACF_KMA, &kma_functions);
 
 		/*
 		 * Only enable mode-specific CPACF static keys when
@@ -379,6 +526,9 @@ static void aes_mod_init_arch(void)
 					    CPACF_KM_XTS_128_FULL))
 				static_branch_enable(
 					&have_cpacf_xts_full_aes128);
+			if (cpacf_test_func(&kma_functions,
+					    CPACF_KMA_GCM_AES_128))
+				static_branch_enable(&have_cpacf_kma_aes128);
 		}
 		if (cpacf_test_func(&km_functions, CPACF_KM_AES_192)) {
 			static_branch_enable(&have_cpacf_aes192);
@@ -387,6 +537,9 @@ static void aes_mod_init_arch(void)
 			if (cpacf_test_func(&kmctr_functions,
 					    CPACF_KMCTR_AES_192))
 				static_branch_enable(&have_cpacf_kmctr_aes192);
+			if (cpacf_test_func(&kma_functions,
+					    CPACF_KMA_GCM_AES_192))
+				static_branch_enable(&have_cpacf_kma_aes192);
 		}
 		if (cpacf_test_func(&km_functions, CPACF_KM_AES_256)) {
 			static_branch_enable(&have_cpacf_aes256);
@@ -401,6 +554,9 @@ static void aes_mod_init_arch(void)
 					    CPACF_KM_XTS_256_FULL))
 				static_branch_enable(
 					&have_cpacf_xts_full_aes256);
+			if (cpacf_test_func(&kma_functions,
+					    CPACF_KMA_GCM_AES_256))
+				static_branch_enable(&have_cpacf_kma_aes256);
 		}
 	}
 }
diff --git a/lib/crypto/s390/gf128hash.h b/lib/crypto/s390/gf128hash.h
index 1e46ce4bca40f..957f522e366e0 100644
--- a/lib/crypto/s390/gf128hash.h
+++ b/lib/crypto/s390/gf128hash.h
@@ -16,7 +16,7 @@ static void ghash_preparekey_arch(struct ghash_key *key,
 	/* Save key in POLYVAL format for fallback */
 	ghash_key_to_polyval(raw_key, &key->h);
 
-	/* Save key in GHASH format for CPACF_KIMD_GHASH */
+	/* Save key in GHASH format for CPACF_KIMD_GHASH and CPACF_KMA */
 	memcpy(key->h_raw, raw_key, GHASH_BLOCK_SIZE);
 }
 
-- 
2.98.0


