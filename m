Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D02606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEkhzXG2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSc5bXdz3c0n;
	Tue, 29 Dec 2026 09:22:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496576;
	cv=none; b=h9z1vzrfz3kctnpLnFge9LXnqOqSr5v1U/z1gwdhCoZ/99+h0wjpD7TRz9oovXRgU0TrLMwvcS59L7hX4H/DvPsurfbJAAjPD5Ug61O3og4OMCF6+J7K1xS3xAFno3TMNd37D8iWBfWSN+2Qi4LevlaGB22UVq11SJAvV/R3wJE47Ygfaf2269OEuCqr/odVKDvq0++6lOfeQ9Or74Jzky97S621c7SOtNx691NnSLahkYlvYw2xoeCh/Ma9QdGD+8ZSQ2fmMvAhGbz8EvVvACj0OWzBlFEgn+uTsbwHEGSQOy9VAHQuqD5/0wYhWPo2yiyKTRZjVD3qZvoQCQIBGg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496576; c=relaxed/relaxed;
	bh=qbNU1WNpRz54vT9VF6wl2j9yrZdZKvnMHbeW/9LMtyw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=cj43sRLGIKTWX8O2ldS8MBlVLVaSgnjQDbbeWlF5mWu7aROBHdb8B15imy+Pky/wg6PCznZyZ7fBFVZLh5J+PMHxxH8uogYq1/LFUrrxLA/yPzsQ7j/hb+1VXAA0H/0xqFJWc15G6ZHZmm/+wFBc2qkedWsNnjtoUgD7l3ELQa12dSTVi1ZNKWXV+ytW9NQYLBagTV1n9Yx584YwgTQgUqyV3Yts6OtWZJXn8+5ObmBh/ANbw6PxP6lxvImki2g2sR59f9pEPn2BebNSuAVLpKh5XW1KsiFwJXmwwFTeUEGEpS9m8uG+SnCjbLHKV8F5TMuDytd5o/vdkE0to82Hjg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEkhzXG2; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEkhzXG2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrSG1G7yz3c2l
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:38 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 336C260F0A;
	Mon, 28 Dec 2026 22:22:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 858A41F000E7;
	Mon, 28 Dec 2026 22:22:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496550;
	bh=qbNU1WNpRz54vT9VF6wl2j9yrZdZKvnMHbeW/9LMtyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QEkhzXG2jTep3643/HUr+k+guQ0wNmKgII/ZOxrsRtSl5+JKAHiiyTODuY5F+G/nS
	 vwzvPXAVXH32Y/HJ8kbPV4Q6VMEDuT6cxsVgpmeR3vFryYBtToFxYcS4K2arm5fbLw
	 tjqnD7CkLFmoNhT11q13/Af46YqxX6HwADB6eM6gv+P/9DExIjq5PSAhf85I8WX14v
	 yhFouY5vrebgkF8AFN1xBKq9hvN3eYiUkmAEiO6nqzMVOVddrdSp87VKuWmzrmnQWH
	 E4RhmhwPVSlrfY6QNedWN4fN7aasCpFuXcbCvCPLar/PWH7XgSdUxG8NObLr7hBJOd
	 g+fTXKvT0Ah8g==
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
Subject: [PATCH 34/40] lib/crypto: powerpc/aes-cbc: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:37 -0800
Message-ID: <20261228222145.1157409-35-ebiggers@kernel.org>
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

Replace the "cbc-ppc-spe" and "p8_aes_cbc" crypto_skcipher algorithms
with implementations of the AES-CBC library hooks.  This simplifies the
code and results in both the AES-CBC library and crypto_skcipher being
optimized rather than just crypto_skcipher.  It also fixes the
longstanding issue where these optimizations were disabled by default.

Make the POWER8 code process the input in 4 KiB chunks to limit
preemption-disabled latency.  (Previously it relied on skcipher_walk's
undocumented behavior of handing back at most PAGE_SIZE per step.)

To avoid duplicating code, introduce and use helper functions
vsx_begin(), vsx_end(), and aes_p8_usable().

Re-enable cts-cbc-aes-lib on PowerPC now that the cts template is no
longer needed to utilize the PowerPC optimized AES-CBC code.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 MAINTAINERS                        |   1 -
 arch/powerpc/crypto/Kconfig        |   1 -
 arch/powerpc/crypto/Makefile       |   2 +-
 arch/powerpc/crypto/aes-spe-glue.c |  55 ------------
 arch/powerpc/crypto/aes_cbc.c      | 137 -----------------------------
 arch/powerpc/crypto/aesp8-ppc.h    |   1 -
 arch/powerpc/crypto/vmx.c          |   9 +-
 crypto/aes.c                       |  11 +--
 include/crypto/aes.h               |   6 --
 lib/crypto/powerpc/aes-spe.h       |  53 ++++++++++-
 lib/crypto/powerpc/aes.h           |  95 +++++++++++++++-----
 11 files changed, 128 insertions(+), 243 deletions(-)
 delete mode 100644 arch/powerpc/crypto/aes_cbc.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 27f21172bfaad..03f0b96b08e10 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12992,7 +12992,6 @@ L:	linux-crypto@vger.kernel.org
 S:	Supported
 F:	arch/powerpc/crypto/Kconfig
 F:	arch/powerpc/crypto/Makefile
-F:	arch/powerpc/crypto/aes_cbc.c
 F:	arch/powerpc/crypto/aes_ctr.c
 F:	arch/powerpc/crypto/aes_xts.c
 F:	arch/powerpc/crypto/aesp8-ppc.h
diff --git a/arch/powerpc/crypto/Kconfig b/arch/powerpc/crypto/Kconfig
index 3a20bd98f0e7e..00b60746f44f8 100644
--- a/arch/powerpc/crypto/Kconfig
+++ b/arch/powerpc/crypto/Kconfig
@@ -53,7 +53,6 @@ config CRYPTO_DEV_VMX_ENCRYPT
 	tristate "Encryption acceleration support on P8 CPU"
 	depends on CRYPTO_DEV_VMX
 	select CRYPTO_AES
-	select CRYPTO_CBC
 	select CRYPTO_CTR
 	select CRYPTO_XTS
 	default m
diff --git a/arch/powerpc/crypto/Makefile b/arch/powerpc/crypto/Makefile
index a1fe102a90aea..38b3e34092f62 100644
--- a/arch/powerpc/crypto/Makefile
+++ b/arch/powerpc/crypto/Makefile
@@ -11,7 +11,7 @@ obj-$(CONFIG_CRYPTO_DEV_VMX_ENCRYPT) += vmx-crypto.o
 
 aes-ppc-spe-y := aes-spe-glue.o
 aes-gcm-p10-crypto-y := aes-gcm-p10-glue.o aes-gcm-p10.o ghashp10-ppc.o aesp10-ppc.o
-vmx-crypto-objs := vmx.o aes_cbc.o aes_ctr.o aes_xts.o
+vmx-crypto-objs := vmx.o aes_ctr.o aes_xts.o
 
 ifeq ($(CONFIG_CPU_LITTLE_ENDIAN),y)
 override flavour := linux-ppc64le
diff --git a/arch/powerpc/crypto/aes-spe-glue.c b/arch/powerpc/crypto/aes-spe-glue.c
index 06a842b21d5f1..39127e3ab11d9 100644
--- a/arch/powerpc/crypto/aes-spe-glue.c
+++ b/arch/powerpc/crypto/aes-spe-glue.c
@@ -130,47 +130,6 @@ static int ppc_xts_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 	return 0;
 }
 
-static int ppc_cbc_crypt(struct skcipher_request *req, bool enc)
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
-		nbytes = round_down(nbytes, AES_BLOCK_SIZE);
-
-		spe_begin();
-		if (enc)
-			ppc_encrypt_cbc(walk.dst.virt.addr, walk.src.virt.addr,
-					ctx->key_enc, ctx->rounds, nbytes,
-					walk.iv);
-		else
-			ppc_decrypt_cbc(walk.dst.virt.addr, walk.src.virt.addr,
-					ctx->key_dec, ctx->rounds, nbytes,
-					walk.iv);
-		spe_end();
-
-		err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
-	}
-
-	return err;
-}
-
-static int ppc_cbc_encrypt(struct skcipher_request *req)
-{
-	return ppc_cbc_crypt(req, true);
-}
-
-static int ppc_cbc_decrypt(struct skcipher_request *req)
-{
-	return ppc_cbc_crypt(req, false);
-}
-
 static int ppc_ctr_crypt(struct skcipher_request *req)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
@@ -326,19 +285,6 @@ static int ppc_xts_decrypt(struct skcipher_request *req)
 
 static struct skcipher_alg aes_skcipher_algs[] = {
 	{
-		.base.cra_name		=	"cbc(aes)",
-		.base.cra_driver_name	=	"cbc-ppc-spe",
-		.base.cra_priority	=	300,
-		.base.cra_blocksize	=	AES_BLOCK_SIZE,
-		.base.cra_ctxsize	=	sizeof(struct ppc_aes_ctx),
-		.base.cra_module	=	THIS_MODULE,
-		.min_keysize		=	AES_MIN_KEY_SIZE,
-		.max_keysize		=	AES_MAX_KEY_SIZE,
-		.ivsize			=	AES_BLOCK_SIZE,
-		.setkey			=	ppc_aes_setkey_skcipher,
-		.encrypt		=	ppc_cbc_encrypt,
-		.decrypt		=	ppc_cbc_decrypt,
-	}, {
 		.base.cra_name		=	"ctr(aes)",
 		.base.cra_driver_name	=	"ctr-ppc-spe",
 		.base.cra_priority	=	300,
@@ -387,7 +333,6 @@ MODULE_LICENSE("GPL");
 MODULE_DESCRIPTION("AES-ECB/CBC/CTR/XTS, SPE optimized");
 
 MODULE_ALIAS_CRYPTO("aes");
-MODULE_ALIAS_CRYPTO("cbc(aes)");
 MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
 MODULE_ALIAS_CRYPTO("aes-ppc-spe");
diff --git a/arch/powerpc/crypto/aes_cbc.c b/arch/powerpc/crypto/aes_cbc.c
deleted file mode 100644
index 9c271b4642c84..0000000000000
--- a/arch/powerpc/crypto/aes_cbc.c
+++ /dev/null
@@ -1,137 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * AES CBC routines supporting VMX instructions on the Power 8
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
-struct p8_aes_cbc_ctx {
-	struct crypto_skcipher *fallback;
-	struct p8_aes_key enc_key;
-	struct p8_aes_key dec_key;
-};
-
-static int p8_aes_cbc_init(struct crypto_skcipher *tfm)
-{
-	struct p8_aes_cbc_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct crypto_skcipher *fallback;
-
-	fallback = crypto_alloc_skcipher("cbc(aes)", 0,
-					 CRYPTO_ALG_NEED_FALLBACK |
-					 CRYPTO_ALG_ASYNC);
-	if (IS_ERR(fallback)) {
-		pr_err("Failed to allocate cbc(aes) fallback: %ld\n",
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
-static void p8_aes_cbc_exit(struct crypto_skcipher *tfm)
-{
-	struct p8_aes_cbc_ctx *ctx = crypto_skcipher_ctx(tfm);
-
-	crypto_free_skcipher(ctx->fallback);
-}
-
-static int p8_aes_cbc_setkey(struct crypto_skcipher *tfm, const u8 *key,
-			     unsigned int keylen)
-{
-	struct p8_aes_cbc_ctx *ctx = crypto_skcipher_ctx(tfm);
-	int ret;
-
-	preempt_disable();
-	pagefault_disable();
-	enable_kernel_vsx();
-	ret = aes_p8_set_encrypt_key(key, keylen * 8, &ctx->enc_key);
-	ret |= aes_p8_set_decrypt_key(key, keylen * 8, &ctx->dec_key);
-	disable_kernel_vsx();
-	pagefault_enable();
-	preempt_enable();
-
-	ret |= crypto_skcipher_setkey(ctx->fallback, key, keylen);
-
-	return ret ? -EINVAL : 0;
-}
-
-static int p8_aes_cbc_crypt(struct skcipher_request *req, bool enc)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	const struct p8_aes_cbc_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int nbytes;
-	int ret;
-
-	if (!crypto_simd_usable()) {
-		struct skcipher_request *subreq = skcipher_request_ctx(req);
-
-		*subreq = *req;
-		skcipher_request_set_tfm(subreq, ctx->fallback);
-		return enc ? crypto_skcipher_encrypt(subreq) :
-			     crypto_skcipher_decrypt(subreq);
-	}
-
-	ret = skcipher_walk_virt(&walk, req, false);
-	while ((nbytes = walk.nbytes) != 0) {
-		preempt_disable();
-		pagefault_disable();
-		enable_kernel_vsx();
-		aes_p8_cbc_encrypt(walk.src.virt.addr,
-				   walk.dst.virt.addr,
-				   round_down(nbytes, AES_BLOCK_SIZE),
-				   enc ? &ctx->enc_key : &ctx->dec_key,
-				   walk.iv, enc);
-		disable_kernel_vsx();
-		pagefault_enable();
-		preempt_enable();
-
-		ret = skcipher_walk_done(&walk, nbytes % AES_BLOCK_SIZE);
-	}
-	return ret;
-}
-
-static int p8_aes_cbc_encrypt(struct skcipher_request *req)
-{
-	return p8_aes_cbc_crypt(req, true);
-}
-
-static int p8_aes_cbc_decrypt(struct skcipher_request *req)
-{
-	return p8_aes_cbc_crypt(req, false);
-}
-
-struct skcipher_alg p8_aes_cbc_alg = {
-	.base.cra_name = "cbc(aes)",
-	.base.cra_driver_name = "p8_aes_cbc",
-	.base.cra_module = THIS_MODULE,
-	.base.cra_priority = 2000,
-	.base.cra_flags = CRYPTO_ALG_NEED_FALLBACK,
-	.base.cra_blocksize = AES_BLOCK_SIZE,
-	.base.cra_ctxsize = sizeof(struct p8_aes_cbc_ctx),
-	.setkey = p8_aes_cbc_setkey,
-	.encrypt = p8_aes_cbc_encrypt,
-	.decrypt = p8_aes_cbc_decrypt,
-	.init = p8_aes_cbc_init,
-	.exit = p8_aes_cbc_exit,
-	.min_keysize = AES_MIN_KEY_SIZE,
-	.max_keysize = AES_MAX_KEY_SIZE,
-	.ivsize = AES_BLOCK_SIZE,
-};
diff --git a/arch/powerpc/crypto/aesp8-ppc.h b/arch/powerpc/crypto/aesp8-ppc.h
index c68f5b6965fa1..b7bdbbae1092b 100644
--- a/arch/powerpc/crypto/aesp8-ppc.h
+++ b/arch/powerpc/crypto/aesp8-ppc.h
@@ -2,6 +2,5 @@
 #include <linux/types.h>
 #include <crypto/aes.h>
 
-extern struct skcipher_alg p8_aes_cbc_alg;
 extern struct skcipher_alg p8_aes_ctr_alg;
 extern struct skcipher_alg p8_aes_xts_alg;
diff --git a/arch/powerpc/crypto/vmx.c b/arch/powerpc/crypto/vmx.c
index 8abc4db8ee4eb..278f77812269b 100644
--- a/arch/powerpc/crypto/vmx.c
+++ b/arch/powerpc/crypto/vmx.c
@@ -17,13 +17,9 @@ static int __init p8_init(void)
 {
 	int ret;
 
-	ret = crypto_register_skcipher(&p8_aes_cbc_alg);
-	if (ret)
-		return ret;
-
 	ret = crypto_register_skcipher(&p8_aes_ctr_alg);
 	if (ret)
-		goto err_unregister_aes_cbc;
+		return ret;
 
 	ret = crypto_register_skcipher(&p8_aes_xts_alg);
 	if (ret)
@@ -33,8 +29,6 @@ static int __init p8_init(void)
 
 err_unregister_aes_ctr:
 	crypto_unregister_skcipher(&p8_aes_ctr_alg);
-err_unregister_aes_cbc:
-	crypto_unregister_skcipher(&p8_aes_cbc_alg);
 	return ret;
 }
 
@@ -42,7 +36,6 @@ static void __exit p8_exit(void)
 {
 	crypto_unregister_skcipher(&p8_aes_xts_alg);
 	crypto_unregister_skcipher(&p8_aes_ctr_alg);
-	crypto_unregister_skcipher(&p8_aes_cbc_alg);
 }
 
 module_cpu_feature_match(PPC_MODULE_FEATURE_VEC_CRYPTO, p8_init);
diff --git a/crypto/aes.c b/crypto/aes.c
index 9050dccacf067..a26deaf15a661 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -654,6 +654,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_driver_name = "cbc-aes-lib",
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_PPC) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
@@ -669,20 +670,14 @@ static struct skcipher_alg skcipher_algs[] = {
 		.decrypt = crypto_aes_cbc_decrypt,
 	},
 #endif
-	/*
-	 * Don't register library-based "cts(cbc(aes))" on architectures where
-	 * it might block a "better" implementation from being instantiated via
-	 * the "cts" template.  These exclusions are temporary and will go away
-	 * as the arch-optimized AES code is migrated into the library.
-	 */
-#if IS_ENABLED(CONFIG_CRYPTO_CTS) && \
-	!IS_ENABLED(CONFIG_PPC)
+#if IS_ENABLED(CONFIG_CRYPTO_CTS)
 	{
 		.base.cra_name = "cts(cbc(aes))",
 		.base.cra_driver_name = "cts-cbc-aes-lib",
 		/* 10 above cts(cbc-aes-lib) */
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_PPC) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 1d8521cb31221..394dbed979bfd 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -202,10 +202,6 @@ void ppc_expand_key_256(u32 *key_enc, const u8 *key);
 void ppc_generate_decrypt_key(u32 *key_dec, u32 *key_enc, unsigned int key_len);
 void ppc_encrypt_ecb(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds,
 		     u32 bytes);
-void ppc_encrypt_cbc(u8 *out, const u8 *in, u32 *key_enc, u32 rounds, u32 bytes,
-		     u8 *iv);
-void ppc_decrypt_cbc(u8 *out, const u8 *in, u32 *key_dec, u32 rounds, u32 bytes,
-		     u8 *iv);
 void ppc_crypt_ctr(u8 *out, const u8 *in, u32 *key_enc, u32 rounds, u32 bytes,
 		   u8 *iv);
 void ppc_encrypt_xts(u8 *out, const u8 *in, u32 *key_enc, u32 rounds, u32 bytes,
@@ -218,8 +214,6 @@ int aes_p8_set_decrypt_key(const u8 *userKey, const int bits,
 			   struct p8_aes_key *key);
 void aes_p8_encrypt(const u8 *in, u8 *out, const struct p8_aes_key *key);
 void aes_p8_decrypt(const u8 *in, u8 *out, const struct p8_aes_key *key);
-void aes_p8_cbc_encrypt(const u8 *in, u8 *out, size_t len,
-			const struct p8_aes_key *key, u8 *iv, bool enc);
 void aes_p8_ctr32_encrypt_blocks(const u8 *in, u8 *out, size_t len,
 				 const struct p8_aes_key *key, const u8 *iv);
 void aes_p8_xts_encrypt(const u8 *in, u8 *out, size_t len,
diff --git a/lib/crypto/powerpc/aes-spe.h b/lib/crypto/powerpc/aes-spe.h
index d5cf3c8c8a3af..76c831de7d1e4 100644
--- a/lib/crypto/powerpc/aes-spe.h
+++ b/lib/crypto/powerpc/aes-spe.h
@@ -27,8 +27,6 @@ EXPORT_SYMBOL_GPL(ppc_expand_key_192);
 EXPORT_SYMBOL_GPL(ppc_expand_key_256);
 EXPORT_SYMBOL_GPL(ppc_generate_decrypt_key);
 EXPORT_SYMBOL_GPL(ppc_encrypt_ecb);
-EXPORT_SYMBOL_GPL(ppc_encrypt_cbc);
-EXPORT_SYMBOL_GPL(ppc_decrypt_cbc);
 EXPORT_SYMBOL_GPL(ppc_crypt_ctr);
 EXPORT_SYMBOL_GPL(ppc_encrypt_xts);
 EXPORT_SYMBOL_GPL(ppc_decrypt_xts);
@@ -128,3 +126,54 @@ static bool aes_ecb_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 	return true;
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_ECB */
+
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
+void ppc_encrypt_cbc(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds,
+		     u32 bytes, u8 *iv);
+void ppc_decrypt_cbc(u8 *out, const u8 *in, const u32 *key_dec, u32 rounds,
+		     u32 bytes, u8 *iv);
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_cbc_encrypt_arch aes_cbc_encrypt_arch
+static bool aes_cbc_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 iv[AES_BLOCK_SIZE],
+				 const struct aes_enckey *key)
+{
+	const u32 rounds = key->nrounds / 2 - 1;
+
+	do {
+		u32 bytes = min(len, SPE_AES_MAX_BYTES);
+
+		spe_begin();
+		ppc_encrypt_cbc(dst, src, key->k.spe_enc_key, rounds, bytes,
+				iv);
+		spe_end();
+		src += bytes;
+		dst += bytes;
+		len -= bytes;
+	} while (len);
+	return true;
+}
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_cbc_decrypt_arch aes_cbc_decrypt_arch
+static bool aes_cbc_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 iv[AES_BLOCK_SIZE],
+				 const struct aes_key *key)
+{
+	const u32 rounds = key->nrounds / 2 - 1;
+
+	do {
+		u32 bytes = min(len, SPE_AES_MAX_BYTES);
+
+		spe_begin();
+		ppc_decrypt_cbc(dst, src, key->inv_k.spe_dec_key, rounds, bytes,
+				iv);
+		spe_end();
+		src += bytes;
+		dst += bytes;
+		len -= bytes;
+	} while (len);
+	return true;
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_CBC */
diff --git a/lib/crypto/powerpc/aes.h b/lib/crypto/powerpc/aes.h
index 1e625d4391cb7..f65042c02bcd8 100644
--- a/lib/crypto/powerpc/aes.h
+++ b/lib/crypto/powerpc/aes.h
@@ -11,7 +11,9 @@
 #include <asm/switch_to.h>
 #include <linux/cpufeature.h>
 #include <linux/jump_label.h>
+#include <linux/minmax.h>
 #include <linux/preempt.h>
+#include <linux/sizes.h>
 #include <linux/uaccess.h>
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_vec_crypto);
@@ -20,16 +22,35 @@ EXPORT_SYMBOL_GPL(aes_p8_set_encrypt_key);
 EXPORT_SYMBOL_GPL(aes_p8_set_decrypt_key);
 EXPORT_SYMBOL_GPL(aes_p8_encrypt);
 EXPORT_SYMBOL_GPL(aes_p8_decrypt);
-EXPORT_SYMBOL_GPL(aes_p8_cbc_encrypt);
 EXPORT_SYMBOL_GPL(aes_p8_ctr32_encrypt_blocks);
 EXPORT_SYMBOL_GPL(aes_p8_xts_encrypt);
 EXPORT_SYMBOL_GPL(aes_p8_xts_decrypt);
 
+static void vsx_begin(void)
+{
+	preempt_disable();
+	pagefault_disable();
+	enable_kernel_vsx();
+}
+
+static void vsx_end(void)
+{
+	disable_kernel_vsx();
+	pagefault_enable();
+	preempt_enable();
+}
+
 static inline bool is_vsx_format(const struct p8_aes_key *key)
 {
 	return key->nrounds != 0;
 }
 
+static bool aes_p8_usable(const struct p8_aes_key *key)
+{
+	return static_branch_likely(&have_vec_crypto) &&
+	       likely(is_vsx_format(key) && may_use_simd());
+}
+
 /*
  * Convert a round key from VSX to generic format by reflecting all 16 bytes (if
  * little endian) or reflecting the bytes in each 4-byte word (if big endian),
@@ -70,9 +91,7 @@ static void aes_preparekey_arch(union aes_enckey_arch *k,
 	int ret;
 
 	if (static_branch_likely(&have_vec_crypto) && likely(may_use_simd())) {
-		preempt_disable();
-		pagefault_disable();
-		enable_kernel_vsx();
+		vsx_begin();
 		ret = aes_p8_set_encrypt_key(in_key, keybits, &k->p8);
 		/*
 		 * aes_p8_set_encrypt_key() should never fail here, since the
@@ -85,9 +104,7 @@ static void aes_preparekey_arch(union aes_enckey_arch *k,
 			/* ... and likewise for aes_p8_set_decrypt_key(). */
 			WARN_ON_ONCE(ret);
 		}
-		disable_kernel_vsx();
-		pagefault_enable();
-		preempt_enable();
+		vsx_end();
 	} else {
 		aes_expandkey_generic(k->rndkeys,
 				      inv_k ? inv_k->inv_rndkeys : NULL,
@@ -103,15 +120,10 @@ static void aes_encrypt_arch(const struct aes_enckey *key,
 			     u8 out[AES_BLOCK_SIZE],
 			     const u8 in[AES_BLOCK_SIZE])
 {
-	if (static_branch_likely(&have_vec_crypto) &&
-	    likely(is_vsx_format(&key->k.p8) && may_use_simd())) {
-		preempt_disable();
-		pagefault_disable();
-		enable_kernel_vsx();
+	if (aes_p8_usable(&key->k.p8)) {
+		vsx_begin();
 		aes_p8_encrypt(in, out, &key->k.p8);
-		disable_kernel_vsx();
-		pagefault_enable();
-		preempt_enable();
+		vsx_end();
 	} else if (unlikely(is_vsx_format(&key->k.p8))) {
 		/*
 		 * This handles (the hopefully extremely rare) case where a key
@@ -132,15 +144,10 @@ static void aes_encrypt_arch(const struct aes_enckey *key,
 static void aes_decrypt_arch(const struct aes_key *key, u8 out[AES_BLOCK_SIZE],
 			     const u8 in[AES_BLOCK_SIZE])
 {
-	if (static_branch_likely(&have_vec_crypto) &&
-	    likely(is_vsx_format(&key->inv_k.p8) && may_use_simd())) {
-		preempt_disable();
-		pagefault_disable();
-		enable_kernel_vsx();
+	if (aes_p8_usable(&key->inv_k.p8)) {
+		vsx_begin();
 		aes_p8_decrypt(in, out, &key->inv_k.p8);
-		disable_kernel_vsx();
-		pagefault_enable();
-		preempt_enable();
+		vsx_end();
 	} else if (unlikely(is_vsx_format(&key->inv_k.p8))) {
 		/*
 		 * This handles (the hopefully extremely rare) case where a key
@@ -165,6 +172,48 @@ static void aes_decrypt_arch(const struct aes_key *key, u8 out[AES_BLOCK_SIZE],
 	}
 }
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
+void aes_p8_cbc_encrypt(const u8 *in, u8 *out, size_t len,
+			const struct p8_aes_key *key, u8 *iv, bool enc);
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+static bool aes_p8_cbc_crypt(u8 *dst, const u8 *src, size_t len,
+			     u8 iv[AES_BLOCK_SIZE],
+			     const struct p8_aes_key *key, bool enc)
+{
+	if (!aes_p8_usable(key))
+		return false;
+
+	do {
+		size_t bytes = min(len, SZ_4K);
+
+		vsx_begin();
+		aes_p8_cbc_encrypt(src, dst, bytes, key, iv, enc);
+		vsx_end();
+		src += bytes;
+		dst += bytes;
+		len -= bytes;
+	} while (len);
+	return true;
+}
+
+#define aes_cbc_encrypt_arch aes_cbc_encrypt_arch
+static bool aes_cbc_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 iv[AES_BLOCK_SIZE],
+				 const struct aes_enckey *key)
+{
+	return aes_p8_cbc_crypt(dst, src, len, iv, &key->k.p8, true);
+}
+
+#define aes_cbc_decrypt_arch aes_cbc_decrypt_arch
+static bool aes_cbc_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 iv[AES_BLOCK_SIZE],
+				 const struct aes_key *key)
+{
+	return aes_p8_cbc_crypt(dst, src, len, iv, &key->inv_k.p8, false);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_CBC */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
-- 
2.98.0


