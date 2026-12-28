Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9191606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1I78uDw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSY5x1yz3cLr;
	Tue, 29 Dec 2026 09:22:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496573;
	cv=none; b=auk2qNulI5qHyGca9qtSbIIj9+IVl3ZjAmVKQVNrdbH4IoMR2NubVb/1GBV6AqIYGvrdJTK0yQ+FTalCOtzQIOoUaUh42uisx+JenNvN4OQ7WGSTQ0Erwah2UmuQ7gGFivb+Je7VOgj2e3vlSXjcMviRR55No90Fd5d2poGX/MKpou05V8mDtSnKPPOsb+yEkGDq0zvyY9QsErMILmU6nO0sS12PnV95skEHK6P7c/utVd4TOgyGSrlvSlB+57LQm3nnYLQ1EuWGqHok/B7nPcCX/PJMVezfPPvZyVLHbESebSsHvCXN+UvSLoL+s+psOGnHqSB7Ux+NdMeFLGalUA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496573; c=relaxed/relaxed;
	bh=LGgR880n4/BWSZ+m3b/kSPNo8Dl7JzTatOoKbjFFF3Q=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=bdkz9m5+/zNLMk1U3VoBUAHTt1BPZ67Lucf7/gSCNdcmVAp+Fu3UOfJoO/Ba5MktAaMLurNFkmSa1u24OIDbdW5DaT6K2ySU/JtcY7qt/mbgh/+KRHCn6S5UcJT31c5NC+UHDrX1k1ZWaPIkOI4cKFyKV24qgeNum2hONqvP0dOCHmtpTVDlRQxv4+DSIclSFnIG8p6ZWaAoAA9HUyEkETvRNF7UN2ZQandqhKhPGgh+Y07fNbKCzbpikwaEduKy6anv785bIkfp9l6RPJlS4H9sjUF00VmlqblScFU1XEW1gdIjcmWekIpGq6E3HM//klOMWVQwYF2/V/5P7U6bow==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1I78uDw; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1I78uDw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS84d6Fz3btX
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:32 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8521A43667;
	Mon, 28 Dec 2026 22:22:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ED1B1F000D9;
	Mon, 28 Dec 2026 22:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496551;
	bh=LGgR880n4/BWSZ+m3b/kSPNo8Dl7JzTatOoKbjFFF3Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j1I78uDwDc1DylDcU8624EBzGzQ96vGrOdIdekx6IvzulpjuiwlzYmPkv7fgpOR/L
	 f50BpCHC9GuvojfsNgkMLZ0Nf1Ndoz/EChxFZWNcqj2oL4Uf6if8ItsC3P3ESbHeu8
	 TWIwXsbRZ2+9ga0vr+phWNq1sF5qBlU6E6tUa7FCTsjrYDbJh88CpY5YSMsxRv06fv
	 aq0NGJdo8+s9RsdWjk/+5KrXvFvAs/aXYZcQ9qrVqOD7+IOYOZpkVMkhxSYVc059zl
	 t+TkvJJ6HXe2at9GbGmTnfnz6zsR26G1bsY0/I2t2RWv88hi+JW7JLo/vjLiHbrbzg
	 mphTnJRcubr9w==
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
Subject: [PATCH 35/40] lib/crypto: powerpc/aes-ctr: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:38 -0800
Message-ID: <20261228222145.1157409-36-ebiggers@kernel.org>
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

Replace the "ctr-ppc-spe" and "p8_aes_ctr" crypto_skcipher algorithms
with implementations of the AES-CTR library hooks.  This simplifies the
code and results in both the AES-CTR library and crypto_skcipher being
optimized rather than just crypto_skcipher.  It also fixes the
longstanding issue where these optimizations were disabled by default.

Make the POWER8 code process the input in 4 KiB chunks to limit
preemption-disabled latency.  (Previously it relied on skcipher_walk's
undocumented behavior of handing back at most PAGE_SIZE per step.)
Also advance the counter in O(1) via aes_p8_ctr_add() instead of a
per-block crypto_inc() loop, and zeroize the partial-block keystream
buffer.

Re-enable ccm-aes-lib on PowerPC now that the ccm template is no longer
needed to utilize the PowerPC optimized AES-CTR code.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 MAINTAINERS                        |   1 -
 arch/powerpc/crypto/Kconfig        |   1 -
 arch/powerpc/crypto/Makefile       |   2 +-
 arch/powerpc/crypto/aes-spe-glue.c |  74 --------------
 arch/powerpc/crypto/aes_ctr.c      | 153 -----------------------------
 arch/powerpc/crypto/aesp8-ppc.h    |   1 -
 arch/powerpc/crypto/vmx.c          |  17 +---
 crypto/aes.c                       |  11 +--
 include/crypto/aes.h               |   4 -
 lib/crypto/powerpc/aes-spe.h       |  28 +++++-
 lib/crypto/powerpc/aes.h           |  60 ++++++++++-
 11 files changed, 91 insertions(+), 261 deletions(-)
 delete mode 100644 arch/powerpc/crypto/aes_ctr.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 03f0b96b08e10..4a989253e87cc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12992,7 +12992,6 @@ L:	linux-crypto@vger.kernel.org
 S:	Supported
 F:	arch/powerpc/crypto/Kconfig
 F:	arch/powerpc/crypto/Makefile
-F:	arch/powerpc/crypto/aes_ctr.c
 F:	arch/powerpc/crypto/aes_xts.c
 F:	arch/powerpc/crypto/aesp8-ppc.h
 F:	arch/powerpc/crypto/ppc-xlate.pl
diff --git a/arch/powerpc/crypto/Kconfig b/arch/powerpc/crypto/Kconfig
index 00b60746f44f8..b1aab9b50daf2 100644
--- a/arch/powerpc/crypto/Kconfig
+++ b/arch/powerpc/crypto/Kconfig
@@ -53,7 +53,6 @@ config CRYPTO_DEV_VMX_ENCRYPT
 	tristate "Encryption acceleration support on P8 CPU"
 	depends on CRYPTO_DEV_VMX
 	select CRYPTO_AES
-	select CRYPTO_CTR
 	select CRYPTO_XTS
 	default m
 	help
diff --git a/arch/powerpc/crypto/Makefile b/arch/powerpc/crypto/Makefile
index 38b3e34092f62..8c2683b34c401 100644
--- a/arch/powerpc/crypto/Makefile
+++ b/arch/powerpc/crypto/Makefile
@@ -11,7 +11,7 @@ obj-$(CONFIG_CRYPTO_DEV_VMX_ENCRYPT) += vmx-crypto.o
 
 aes-ppc-spe-y := aes-spe-glue.o
 aes-gcm-p10-crypto-y := aes-gcm-p10-glue.o aes-gcm-p10.o ghashp10-ppc.o aesp10-ppc.o
-vmx-crypto-objs := vmx.o aes_ctr.o aes_xts.o
+vmx-crypto-objs := vmx.o aes_xts.o
 
 ifeq ($(CONFIG_CPU_LITTLE_ENDIAN),y)
 override flavour := linux-ppc64le
diff --git a/arch/powerpc/crypto/aes-spe-glue.c b/arch/powerpc/crypto/aes-spe-glue.c
index 39127e3ab11d9..4459132364472 100644
--- a/arch/powerpc/crypto/aes-spe-glue.c
+++ b/arch/powerpc/crypto/aes-spe-glue.c
@@ -39,12 +39,6 @@
  */
 #define MAX_BYTES 768
 
-struct ppc_aes_ctx {
-	u32 key_enc[AES_MAX_KEYLENGTH_U32];
-	u32 key_dec[AES_MAX_KEYLENGTH_U32];
-	u32 rounds;
-};
-
 struct ppc_xts_ctx {
 	u32 key_enc[AES_MAX_KEYLENGTH_U32];
 	u32 key_dec[AES_MAX_KEYLENGTH_U32];
@@ -66,33 +60,6 @@ static void spe_end(void)
 	preempt_enable();
 }
 
-static int ppc_aes_setkey_skcipher(struct crypto_skcipher *tfm,
-				   const u8 *in_key, unsigned int key_len)
-{
-	struct ppc_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-
-	switch (key_len) {
-	case AES_KEYSIZE_128:
-		ctx->rounds = 4;
-		ppc_expand_key_128(ctx->key_enc, in_key);
-		break;
-	case AES_KEYSIZE_192:
-		ctx->rounds = 5;
-		ppc_expand_key_192(ctx->key_enc, in_key);
-		break;
-	case AES_KEYSIZE_256:
-		ctx->rounds = 6;
-		ppc_expand_key_256(ctx->key_enc, in_key);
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
 static int ppc_xts_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 		   unsigned int key_len)
 {
@@ -130,32 +97,6 @@ static int ppc_xts_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 	return 0;
 }
 
-static int ppc_ctr_crypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct ppc_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int nbytes;
-	int err;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while ((nbytes = walk.nbytes) != 0) {
-		nbytes = min(nbytes, MAX_BYTES);
-		if (nbytes < walk.total)
-			nbytes = round_down(nbytes, AES_BLOCK_SIZE);
-
-		spe_begin();
-		ppc_crypt_ctr(walk.dst.virt.addr, walk.src.virt.addr,
-			      ctx->key_enc, ctx->rounds, nbytes, walk.iv);
-		spe_end();
-
-		err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
-	}
-
-	return err;
-}
-
 static int ppc_xts_crypt(struct skcipher_request *req, bool enc)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
@@ -285,20 +226,6 @@ static int ppc_xts_decrypt(struct skcipher_request *req)
 
 static struct skcipher_alg aes_skcipher_algs[] = {
 	{
-		.base.cra_name		=	"ctr(aes)",
-		.base.cra_driver_name	=	"ctr-ppc-spe",
-		.base.cra_priority	=	300,
-		.base.cra_blocksize	=	1,
-		.base.cra_ctxsize	=	sizeof(struct ppc_aes_ctx),
-		.base.cra_module	=	THIS_MODULE,
-		.min_keysize		=	AES_MIN_KEY_SIZE,
-		.max_keysize		=	AES_MAX_KEY_SIZE,
-		.ivsize			=	AES_BLOCK_SIZE,
-		.setkey			=	ppc_aes_setkey_skcipher,
-		.encrypt		=	ppc_ctr_crypt,
-		.decrypt		=	ppc_ctr_crypt,
-		.chunksize		=	AES_BLOCK_SIZE,
-	}, {
 		.base.cra_name		=	"xts(aes)",
 		.base.cra_driver_name	=	"xts-ppc-spe",
 		.base.cra_priority	=	300,
@@ -333,6 +260,5 @@ MODULE_LICENSE("GPL");
 MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS, SPE optimized");
 
 MODULE_ALIAS_CRYPTO("aes");
-MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
 MODULE_ALIAS_CRYPTO("aes-ppc-spe");
diff --git a/arch/powerpc/crypto/aes_ctr.c b/arch/powerpc/crypto/aes_ctr.c
deleted file mode 100644
index 7dbd06f442dba..0000000000000
--- a/arch/powerpc/crypto/aes_ctr.c
+++ /dev/null
@@ -1,153 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * AES CTR routines supporting VMX instructions on the Power 8
- *
- * Copyright (C) 2015 International Business Machines Inc.
- *
- * Author: Marcelo Henrique Cerri <mhcerri@br.ibm.com>
- */
-
-#include <asm/simd.h>
-#include <asm/switch_to.h>
-#include <crypto/aes.h>
-#include <crypto/internal/simd.h>
-#include <crypto/internal/skcipher.h>
-#include <linux/err.h>
-#include <linux/kernel.h>
-#include <linux/module.h>
-#include <linux/uaccess.h>
-
-#include "aesp8-ppc.h"
-
-struct p8_aes_ctr_ctx {
-	struct crypto_skcipher *fallback;
-	struct p8_aes_key enc_key;
-};
-
-static int p8_aes_ctr_init(struct crypto_skcipher *tfm)
-{
-	struct p8_aes_ctr_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct crypto_skcipher *fallback;
-
-	fallback = crypto_alloc_skcipher("ctr(aes)", 0,
-					 CRYPTO_ALG_NEED_FALLBACK |
-					 CRYPTO_ALG_ASYNC);
-	if (IS_ERR(fallback)) {
-		pr_err("Failed to allocate ctr(aes) fallback: %ld\n",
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
-static void p8_aes_ctr_exit(struct crypto_skcipher *tfm)
-{
-	struct p8_aes_ctr_ctx *ctx = crypto_skcipher_ctx(tfm);
-
-	crypto_free_skcipher(ctx->fallback);
-}
-
-static int p8_aes_ctr_setkey(struct crypto_skcipher *tfm, const u8 *key,
-			     unsigned int keylen)
-{
-	struct p8_aes_ctr_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int ret;
-
-	preempt_disable();
-	pagefault_disable();
-	enable_kernel_vsx();
-	ret = aes_p8_set_encrypt_key(key, keylen * 8, &ctx->enc_key);
-	disable_kernel_vsx();
-	pagefault_enable();
-	preempt_enable();
-
-	ret |= crypto_skcipher_setkey(ctx->fallback, key, keylen);
-
-	return ret ? -EINVAL : 0;
-}
-
-static void p8_aes_ctr_final(const struct p8_aes_ctr_ctx *ctx,
-			     struct skcipher_walk *walk)
-{
-	const u8 *src = walk->src.virt.addr;
-	u8 *ctrblk = walk->iv;
-	u8 keystream[AES_BLOCK_SIZE];
-	u8 *dst = walk->dst.virt.addr;
-	unsigned int nbytes = walk->nbytes;
-
-	preempt_disable();
-	pagefault_disable();
-	enable_kernel_vsx();
-	aes_p8_encrypt(ctrblk, keystream, &ctx->enc_key);
-	disable_kernel_vsx();
-	pagefault_enable();
-	preempt_enable();
-
-	crypto_xor_cpy(dst, keystream, src, nbytes);
-	crypto_inc(ctrblk, AES_BLOCK_SIZE);
-}
-
-static int p8_aes_ctr_crypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	const struct p8_aes_ctr_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int nbytes;
-	int ret;
-
-	if (!crypto_simd_usable()) {
-		struct skcipher_request *subreq = skcipher_request_ctx(req);
-
-		*subreq = *req;
-		skcipher_request_set_tfm(subreq, ctx->fallback);
-		return crypto_skcipher_encrypt(subreq);
-	}
-
-	ret = skcipher_walk_virt(&walk, req, false);
-	while ((nbytes = walk.nbytes) >= AES_BLOCK_SIZE) {
-		preempt_disable();
-		pagefault_disable();
-		enable_kernel_vsx();
-		aes_p8_ctr32_encrypt_blocks(walk.src.virt.addr,
-					    walk.dst.virt.addr,
-					    nbytes / AES_BLOCK_SIZE,
-					    &ctx->enc_key, walk.iv);
-		disable_kernel_vsx();
-		pagefault_enable();
-		preempt_enable();
-
-		do {
-			crypto_inc(walk.iv, AES_BLOCK_SIZE);
-		} while ((nbytes -= AES_BLOCK_SIZE) >= AES_BLOCK_SIZE);
-
-		ret = skcipher_walk_done(&walk, nbytes);
-	}
-	if (nbytes) {
-		p8_aes_ctr_final(ctx, &walk);
-		ret = skcipher_walk_done(&walk, 0);
-	}
-	return ret;
-}
-
-struct skcipher_alg p8_aes_ctr_alg = {
-	.base.cra_name = "ctr(aes)",
-	.base.cra_driver_name = "p8_aes_ctr",
-	.base.cra_module = THIS_MODULE,
-	.base.cra_priority = 2000,
-	.base.cra_flags = CRYPTO_ALG_NEED_FALLBACK,
-	.base.cra_blocksize = 1,
-	.base.cra_ctxsize = sizeof(struct p8_aes_ctr_ctx),
-	.setkey = p8_aes_ctr_setkey,
-	.encrypt = p8_aes_ctr_crypt,
-	.decrypt = p8_aes_ctr_crypt,
-	.init = p8_aes_ctr_init,
-	.exit = p8_aes_ctr_exit,
-	.min_keysize = AES_MIN_KEY_SIZE,
-	.max_keysize = AES_MAX_KEY_SIZE,
-	.ivsize = AES_BLOCK_SIZE,
-	.chunksize = AES_BLOCK_SIZE,
-};
diff --git a/arch/powerpc/crypto/aesp8-ppc.h b/arch/powerpc/crypto/aesp8-ppc.h
index b7bdbbae1092b..3e02724d988f3 100644
--- a/arch/powerpc/crypto/aesp8-ppc.h
+++ b/arch/powerpc/crypto/aesp8-ppc.h
@@ -2,5 +2,4 @@
 #include <linux/types.h>
 #include <crypto/aes.h>
 
-extern struct skcipher_alg p8_aes_ctr_alg;
 extern struct skcipher_alg p8_aes_xts_alg;
diff --git a/arch/powerpc/crypto/vmx.c b/arch/powerpc/crypto/vmx.c
index 278f77812269b..1d3c2cbe28f1b 100644
--- a/arch/powerpc/crypto/vmx.c
+++ b/arch/powerpc/crypto/vmx.c
@@ -15,27 +15,12 @@
 
 static int __init p8_init(void)
 {
-	int ret;
-
-	ret = crypto_register_skcipher(&p8_aes_ctr_alg);
-	if (ret)
-		return ret;
-
-	ret = crypto_register_skcipher(&p8_aes_xts_alg);
-	if (ret)
-		goto err_unregister_aes_ctr;
-
-	return 0;
-
-err_unregister_aes_ctr:
-	crypto_unregister_skcipher(&p8_aes_ctr_alg);
-	return ret;
+	return crypto_register_skcipher(&p8_aes_xts_alg);
 }
 
 static void __exit p8_exit(void)
 {
 	crypto_unregister_skcipher(&p8_aes_xts_alg);
-	crypto_unregister_skcipher(&p8_aes_ctr_alg);
 }
 
 module_cpu_feature_match(PPC_MODULE_FEATURE_VEC_CRYPTO, p8_init);
diff --git a/crypto/aes.c b/crypto/aes.c
index a26deaf15a661..e7f84c0fe2f8f 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -699,6 +699,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_driver_name = "ctr-aes-lib",
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_PPC) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
@@ -1261,14 +1262,7 @@ static struct aead_alg aead_algs[] = {
 		.chunksize = AES_BLOCK_SIZE,
 	},
 #endif /* CONFIG_CRYPTO_GCM */
-	/*
-	 * Don't register library-based "ccm(aes)" on architectures where it
-	 * might block a "better" implementation from being instantiated via the
-	 * "ccm" template.  These exclusions are temporary and will go away as
-	 * the arch-optimized AES code is migrated into the library.
-	 */
-#if IS_ENABLED(CONFIG_CRYPTO_CCM) && \
-	!IS_ENABLED(CONFIG_PPC)
+#if IS_ENABLED(CONFIG_CRYPTO_CCM)
 	{
 		.base.cra_name = "ccm(aes)",
 		.base.cra_driver_name = "ccm-aes-lib",
@@ -1278,6 +1272,7 @@ static struct aead_alg aead_algs[] = {
 		 */
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_PPC) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 394dbed979bfd..701fe0095f632 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -202,8 +202,6 @@ void ppc_expand_key_256(u32 *key_enc, const u8 *key);
 void ppc_generate_decrypt_key(u32 *key_dec, u32 *key_enc, unsigned int key_len);
 void ppc_encrypt_ecb(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds,
 		     u32 bytes);
-void ppc_crypt_ctr(u8 *out, const u8 *in, u32 *key_enc, u32 rounds, u32 bytes,
-		   u8 *iv);
 void ppc_encrypt_xts(u8 *out, const u8 *in, u32 *key_enc, u32 rounds, u32 bytes,
 		     u8 *iv, u32 *key_twk);
 void ppc_decrypt_xts(u8 *out, const u8 *in, u32 *key_dec, u32 rounds, u32 bytes,
@@ -214,8 +212,6 @@ int aes_p8_set_decrypt_key(const u8 *userKey, const int bits,
 			   struct p8_aes_key *key);
 void aes_p8_encrypt(const u8 *in, u8 *out, const struct p8_aes_key *key);
 void aes_p8_decrypt(const u8 *in, u8 *out, const struct p8_aes_key *key);
-void aes_p8_ctr32_encrypt_blocks(const u8 *in, u8 *out, size_t len,
-				 const struct p8_aes_key *key, const u8 *iv);
 void aes_p8_xts_encrypt(const u8 *in, u8 *out, size_t len,
 			const struct p8_aes_key *key1,
 			const struct p8_aes_key *key2, u8 *iv);
diff --git a/lib/crypto/powerpc/aes-spe.h b/lib/crypto/powerpc/aes-spe.h
index 76c831de7d1e4..001fee279857a 100644
--- a/lib/crypto/powerpc/aes-spe.h
+++ b/lib/crypto/powerpc/aes-spe.h
@@ -27,7 +27,6 @@ EXPORT_SYMBOL_GPL(ppc_expand_key_192);
 EXPORT_SYMBOL_GPL(ppc_expand_key_256);
 EXPORT_SYMBOL_GPL(ppc_generate_decrypt_key);
 EXPORT_SYMBOL_GPL(ppc_encrypt_ecb);
-EXPORT_SYMBOL_GPL(ppc_crypt_ctr);
 EXPORT_SYMBOL_GPL(ppc_encrypt_xts);
 EXPORT_SYMBOL_GPL(ppc_decrypt_xts);
 
@@ -177,3 +176,30 @@ static bool aes_cbc_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 	return true;
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC */
+
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
+void ppc_crypt_ctr(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds,
+		   u32 bytes, u8 *iv);
+
+#define aes_ctr_arch aes_ctr_arch
+static bool aes_ctr_arch(u8 *dst, const u8 *src, size_t len,
+			 u8 ctr[AES_BLOCK_SIZE], const struct aes_enckey *key)
+{
+	const u32 rounds = key->nrounds / 2 - 1;
+
+	if (unlikely(len == 0))
+		return true;
+
+	do {
+		u32 bytes = min(len, SPE_AES_MAX_BYTES);
+
+		spe_begin();
+		ppc_crypt_ctr(dst, src, key->k.spe_enc_key, rounds, bytes, ctr);
+		spe_end();
+		dst += bytes;
+		src += bytes;
+		len -= bytes;
+	} while (len);
+	return true;
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_CTR */
diff --git a/lib/crypto/powerpc/aes.h b/lib/crypto/powerpc/aes.h
index f65042c02bcd8..b2d0070835489 100644
--- a/lib/crypto/powerpc/aes.h
+++ b/lib/crypto/powerpc/aes.h
@@ -15,6 +15,7 @@
 #include <linux/preempt.h>
 #include <linux/sizes.h>
 #include <linux/uaccess.h>
+#include <linux/unaligned.h>
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_vec_crypto);
 
@@ -22,7 +23,6 @@ EXPORT_SYMBOL_GPL(aes_p8_set_encrypt_key);
 EXPORT_SYMBOL_GPL(aes_p8_set_decrypt_key);
 EXPORT_SYMBOL_GPL(aes_p8_encrypt);
 EXPORT_SYMBOL_GPL(aes_p8_decrypt);
-EXPORT_SYMBOL_GPL(aes_p8_ctr32_encrypt_blocks);
 EXPORT_SYMBOL_GPL(aes_p8_xts_encrypt);
 EXPORT_SYMBOL_GPL(aes_p8_xts_decrypt);
 
@@ -214,6 +214,64 @@ static bool aes_cbc_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
+void aes_p8_ctr32_encrypt_blocks(const u8 *in, u8 *out, size_t blocks,
+				 const struct p8_aes_key *key, const u8 *iv);
+
+static inline void aes_p8_ctr_add(u8 ctr[AES_BLOCK_SIZE], u64 nblocks)
+{
+	u64 lo = get_unaligned_be64(&ctr[8]) + nblocks;
+
+	put_unaligned_be64(lo, &ctr[8]);
+	if (unlikely(lo < nblocks))
+		put_unaligned_be64(get_unaligned_be64(ctr) + 1, ctr);
+}
+
+#define aes_ctr_arch aes_ctr_arch
+static bool aes_ctr_arch(u8 *dst, const u8 *src, size_t len,
+			 u8 ctr[AES_BLOCK_SIZE], const struct aes_enckey *key)
+{
+	u8 keystream[AES_BLOCK_SIZE] __aligned(__alignof__(long));
+
+	if (!aes_p8_usable(&key->k.p8))
+		return false;
+
+	if (unlikely(len == 0))
+		return true;
+
+	/*
+	 * Despite its name, aes_p8_ctr32_encrypt_blocks() uses 128-bit counter
+	 * increments (via vadduqm), so there is no need to handle 32-bit
+	 * counter wraparound.
+	 */
+	do {
+		size_t bytes = min(len, SZ_4K);
+		size_t blocks = bytes / AES_BLOCK_SIZE;
+		size_t rem = bytes % AES_BLOCK_SIZE;
+
+		vsx_begin();
+		if (blocks) {
+			aes_p8_ctr32_encrypt_blocks(src, dst, blocks,
+						    &key->k.p8, ctr);
+			aes_p8_ctr_add(ctr, blocks);
+			src += blocks * AES_BLOCK_SIZE;
+			dst += blocks * AES_BLOCK_SIZE;
+		}
+		if (rem)
+			aes_p8_encrypt(ctr, keystream, &key->k.p8);
+		vsx_end();
+
+		if (rem) {
+			crypto_xor_cpy(dst, src, keystream, rem);
+			memzero_explicit(keystream, sizeof(keystream));
+			aes_p8_ctr_add(ctr, 1);
+		}
+		len -= bytes;
+	} while (len);
+	return true;
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_CTR */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
-- 
2.98.0


