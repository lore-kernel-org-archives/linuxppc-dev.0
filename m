Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAFF606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muIqFf4A
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSC61yPz3c18;
	Tue, 29 Dec 2026 09:22:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496555;
	cv=none; b=AiTT+sH8fWXmJ97AwsxI8gkTyNUQDewKc0pLKyQqf2fqg9twGg18aGuaAIJGr1IdAoQ+09UG0lYMucOlT6QdpfCOevrKXiFYGa1/sqb+B6l6od6XzO0cCQ6qcvNt7gJuWDCBIps/alkNmKO8BlnQwRClZp+zye8hMkol+NePkj46nb9ZoRNnqCfskyJgRLIvHJKr5fVTxZTO70/21WiRhqljo5xF4qDXb/ZKT2CmU/ZKYSJXwt5ANkJquHUVIk2WXKxIJvasrbB+bs1uSbVfPuJseUWWQJf+OAXdV7F1w8CY/GY2ypwdlnIlgyPTW7WlyODMID81yyfRceqU2XUTow==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496555; c=relaxed/relaxed;
	bh=H7LhRv+9P8hmSdY4tO9HxYwAikGcn0d9HhUrSasOLJ0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=JOdcO+QhJR/I5zlG1PlxxVNHrgt/gmvAZL0QMp6kQAwED5oNY/0WWrLcgoPptTWtOxRF6OVmab8pzmQZUmUk3XNFxqlrkrYgcNSad+TXl04l7RHn4V6ZQ6Q+bJqM8/PV7CPuDypAbC9LMmNx1+fljfaghcO6xLFWhFlHM1cCcJpt0zGN/dAQOvu2EZYDf0EqoaBKH8b9l6agdAO4G2IemZVaU1zpV3bxpfvyE3p0/pypfEw4eLHsCHULz5FE4qsHA+UgQr5ZHPIMvQ0YNzCI3sGJNLEQBauBvjJUhef5pjZV7dUAT8B2VMddWHgTLmA9lpiHIe+PNj87Pu8ikPXXzA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muIqFf4A; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muIqFf4A;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS04C9pz3bgh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:24 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB09443ABD;
	Mon, 28 Dec 2026 22:22:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A931F000DB;
	Mon, 28 Dec 2026 22:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496542;
	bh=H7LhRv+9P8hmSdY4tO9HxYwAikGcn0d9HhUrSasOLJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=muIqFf4ABeenbshYKSu4CDlTjhca6sWsm7wfO+uhuhDCk0sp++31yLgs7Ctt7/BEE
	 TKo2l3JBBMRmATZ7u8NrsYI2Wr9I0aDyAy+KLYHYzHz8XxD3CpH3LfupOjLYg7Cgbh
	 UzMCrHu4HN4eiqJtocU6V3Vou3dumJgrr7P6/c4J+bImx/Z2lpQdZykV2objcPIRVI
	 hR9/gMMdJK24Wj9afAl0HekTT322ZND+VkOq67bz4AbSpJM9/KoV5W5Jh7qHEDg5lg
	 wK41clXKZiukQ7mVuFoWvmIMRngjHtY363zOdZStAvLK6j0ICXM6VF7VVAiKhJFuOb
	 art3JhP7gd3HQ==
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
Subject: [PATCH 18/40] lib/crypto: arm64/aes-gcm: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:21 -0800
Message-ID: <20261228222145.1157409-19-ebiggers@kernel.org>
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
"gcm-aes-lib" and "rfc4106-gcm-aes-lib" on arm64.  This simplifies the
code and results in both the AES-GCM library and crypto_aead being
optimized rather than just crypto_aead.  It also fixes the longstanding
issue where this optimization was disabled by default.

Key changes as part of fitting the code into lib/crypto/:

- Use pmull_gcm_{en,de}crypt() in the one-shot hooks for contiguous
  messages (preserving full-message stitching while avoiding
  skcipher_walk overhead) and in the data update hooks for full payload
  blocks in incremental and nonlinear requests (leaving J_0 encryption,
  partial blocks, and tag finalization to lib/crypto/aes.c).

- Export pmull_ghash_blocks_p64() from libgf128hash to libaes so the
  one-shot path hashes associated data in the same kernel-mode NEON
  section as the payload, avoiding the separate NEON sections that
  ghash-ce-glue.c used for associated data.

- Make pmull_gcm_decrypt() output the computed 16-byte tag and verify
  key->authtag_len bytes in C with crypto_memneq().  This avoids copying
  short tags into a 16-byte stack buffer before calling the assembly.

- Fix the old driver's 32-bit bit-length overflow (at 256 MiB for AAD
  and 512 MiB for payloads) by computing bit lengths in 64 bits.

This removes the ghash-ce module and its kconfig option
CRYPTO_GHASH_ARM64_CE.  The arm64 optimized AES-GCM code is now
automatically part of the libaes module when an in-kernel user needs
AES-GCM support.  The corresponding crypto_aead support is now provided
by the aes module, controlled by the pre-existing options CRYPTO_AES and
CRYPTO_GCM.

Replace CRYPTO_GHASH_ARM64_CE=y with CRYPTO_GCM=y in arm64 defconfig so
that AES-GCM support stays enabled.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/configs/defconfig                  |   2 +-
 arch/arm64/crypto/Kconfig                     |  12 -
 arch/arm64/crypto/Makefile                    |   3 -
 arch/arm64/crypto/ghash-ce-glue.c             | 400 ------------------
 crypto/aes.c                                  |   7 +-
 lib/crypto/Makefile                           |   3 +
 .../crypto/arm64/aes-ce-gcm.S                 | 195 ++-------
 lib/crypto/arm64/aes.h                        | 180 +++++++-
 lib/crypto/arm64/gf128hash.h                  |   1 +
 9 files changed, 219 insertions(+), 584 deletions(-)
 delete mode 100644 arch/arm64/crypto/ghash-ce-glue.c
 rename arch/arm64/crypto/ghash-ce-core.S => lib/crypto/arm64/aes-ce-gcm.S (68%)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index a580f9f16d1b2..73ef6e04307a3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1807,11 +1807,11 @@ CONFIG_CRYPTO_BENCHMARK=m
 CONFIG_CRYPTO_CHACHA20=m
 CONFIG_CRYPTO_XTS=y
 CONFIG_CRYPTO_CCM=y
+CONFIG_CRYPTO_GCM=y
 CONFIG_CRYPTO_ECHAINIV=y
 CONFIG_CRYPTO_SHA3=m
 CONFIG_CRYPTO_SM3=m
 CONFIG_CRYPTO_USER_API_RNG=m
-CONFIG_CRYPTO_GHASH_ARM64_CE=y
 CONFIG_CRYPTO_DEV_SUN8I_CE=m
 CONFIG_CRYPTO_DEV_FSL_CAAM=m
 CONFIG_CRYPTO_DEV_FSL_DPAA2_CAAM=m
diff --git a/arch/arm64/crypto/Kconfig b/arch/arm64/crypto/Kconfig
index ee60bffc55400..7104d461ac4e6 100644
--- a/arch/arm64/crypto/Kconfig
+++ b/arch/arm64/crypto/Kconfig
@@ -2,18 +2,6 @@
 
 menu "Accelerated Cryptographic Algorithms for CPU (arm64)"
 
-config CRYPTO_GHASH_ARM64_CE
-	tristate "AEAD cipher: AES in GCM mode (ARMv8 Crypto Extensions)"
-	depends on KERNEL_MODE_NEON
-	select CRYPTO_LIB_AES
-	select CRYPTO_LIB_GF128MUL
-	select CRYPTO_AEAD
-	help
-	  AEAD cipher: AES-GCM
-
-	  Architecture: arm64 using:
-	  - ARMv8 Crypto Extensions
-
 config CRYPTO_SM4_ARM64_CE
 	tristate "Ciphers: SM4 (ARMv8.2 Crypto Extensions)"
 	depends on KERNEL_MODE_NEON
diff --git a/arch/arm64/crypto/Makefile b/arch/arm64/crypto/Makefile
index 96ed301cf939d..d3216217c521e 100644
--- a/arch/arm64/crypto/Makefile
+++ b/arch/arm64/crypto/Makefile
@@ -19,6 +19,3 @@ sm4-ce-gcm-y := sm4-ce-gcm-glue.o sm4-ce-gcm-core.o
 
 obj-$(CONFIG_CRYPTO_SM4_ARM64_NEON_BLK) += sm4-neon.o
 sm4-neon-y := sm4-neon-glue.o sm4-neon-core.o
-
-obj-$(CONFIG_CRYPTO_GHASH_ARM64_CE) += ghash-ce.o
-ghash-ce-y := ghash-ce-glue.o ghash-ce-core.o
diff --git a/arch/arm64/crypto/ghash-ce-glue.c b/arch/arm64/crypto/ghash-ce-glue.c
deleted file mode 100644
index 0884f812a3152..0000000000000
--- a/arch/arm64/crypto/ghash-ce-glue.c
+++ /dev/null
@@ -1,400 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * AES-GCM using ARMv8 Crypto Extensions
- *
- * Copyright (C) 2014 - 2018 Linaro Ltd. <ard.biesheuvel@linaro.org>
- */
-
-#include <crypto/aes.h>
-#include <crypto/b128ops.h>
-#include <crypto/gcm.h>
-#include <crypto/ghash.h>
-#include <crypto/gf128mul.h>
-#include <crypto/internal/aead.h>
-#include <crypto/internal/skcipher.h>
-#include <crypto/scatterwalk.h>
-#include <linux/cpufeature.h>
-#include <linux/errno.h>
-#include <linux/kernel.h>
-#include <linux/module.h>
-#include <linux/string.h>
-#include <linux/unaligned.h>
-
-#include <asm/simd.h>
-
-MODULE_DESCRIPTION("AES-GCM using ARMv8 Crypto Extensions");
-MODULE_AUTHOR("Ard Biesheuvel <ard.biesheuvel@linaro.org>");
-MODULE_LICENSE("GPL v2");
-MODULE_ALIAS_CRYPTO("gcm(aes)");
-MODULE_ALIAS_CRYPTO("rfc4106(gcm(aes))");
-
-#define RFC4106_NONCE_SIZE	4
-
-struct arm_ghash_key {
-	be128			k;
-	u64			h[4][2];
-};
-
-struct gcm_aes_ctx {
-	struct aes_enckey	aes_key;
-	u8			nonce[RFC4106_NONCE_SIZE];
-	struct arm_ghash_key	ghash_key;
-};
-
-asmlinkage void pmull_ghash_update_p64(int blocks, u64 dg[], const char *src,
-				       u64 const h[4][2], const char *head);
-
-asmlinkage void pmull_gcm_encrypt(int bytes, u8 dst[], const u8 src[],
-				  u64 const h[4][2], u64 dg[], u8 ctr[],
-				  u32 const rk[], int rounds, u8 tag[]);
-asmlinkage int pmull_gcm_decrypt(int bytes, u8 dst[], const u8 src[],
-				 u64 const h[4][2], u64 dg[], u8 ctr[],
-				 u32 const rk[], int rounds, const u8 l[],
-				 const u8 tag[], u64 authsize);
-
-static void ghash_do_simd_update(int blocks, u64 dg[], const char *src,
-				 struct arm_ghash_key *key, const char *head)
-{
-	scoped_ksimd()
-		pmull_ghash_update_p64(blocks, dg, src, key->h, head);
-}
-
-static void ghash_reflect(u64 h[], const be128 *k)
-{
-	u64 carry = be64_to_cpu(k->a) & BIT(63) ? 1 : 0;
-
-	h[0] = (be64_to_cpu(k->b) << 1) | carry;
-	h[1] = (be64_to_cpu(k->a) << 1) | (be64_to_cpu(k->b) >> 63);
-
-	if (carry)
-		h[1] ^= 0xc200000000000000UL;
-}
-
-static int gcm_aes_setkey(struct crypto_aead *tfm, const u8 *inkey,
-			  unsigned int keylen)
-{
-	struct gcm_aes_ctx *ctx = crypto_aead_ctx(tfm);
-	u8 key[GHASH_BLOCK_SIZE];
-	be128 h;
-	int ret;
-
-	ret = aes_prepareenckey(&ctx->aes_key, inkey, keylen);
-	if (ret)
-		return -EINVAL;
-
-	aes_encrypt(&ctx->aes_key, key, (u8[AES_BLOCK_SIZE]){});
-
-	/* needed for the fallback */
-	memcpy(&ctx->ghash_key.k, key, GHASH_BLOCK_SIZE);
-
-	ghash_reflect(ctx->ghash_key.h[0], &ctx->ghash_key.k);
-
-	h = ctx->ghash_key.k;
-	gf128mul_lle(&h, &ctx->ghash_key.k);
-	ghash_reflect(ctx->ghash_key.h[1], &h);
-
-	gf128mul_lle(&h, &ctx->ghash_key.k);
-	ghash_reflect(ctx->ghash_key.h[2], &h);
-
-	gf128mul_lle(&h, &ctx->ghash_key.k);
-	ghash_reflect(ctx->ghash_key.h[3], &h);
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
-			   int *buf_count, struct gcm_aes_ctx *ctx)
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
-		ghash_do_simd_update(blocks, dg, src, &ctx->ghash_key,
-				     *buf_count ? buf : NULL);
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
-	struct gcm_aes_ctx *ctx = crypto_aead_ctx(aead);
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
-		scatterwalk_done_src(&walk, n);
-		len -= n;
-	} while (len);
-
-	if (buf_count) {
-		memset(&buf[buf_count], 0, GHASH_BLOCK_SIZE - buf_count);
-		ghash_do_simd_update(1, dg, buf, &ctx->ghash_key, NULL);
-	}
-}
-
-static int gcm_encrypt(struct aead_request *req, char *iv, int assoclen)
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	struct gcm_aes_ctx *ctx = crypto_aead_ctx(aead);
-	struct skcipher_walk walk;
-	u8 buf[AES_BLOCK_SIZE];
-	u64 dg[2] = {};
-	be128 lengths;
-	u8 *tag;
-	int err;
-
-	lengths.a = cpu_to_be64(assoclen * 8);
-	lengths.b = cpu_to_be64(req->cryptlen * 8);
-
-	if (assoclen)
-		gcm_calculate_auth_mac(req, dg, assoclen);
-
-	put_unaligned_be32(2, iv + GCM_AES_IV_SIZE);
-
-	err = skcipher_walk_aead_encrypt(&walk, req, false);
-
-	do {
-		const u8 *src = walk.src.virt.addr;
-		u8 *dst = walk.dst.virt.addr;
-		int nbytes = walk.nbytes;
-
-		tag = (u8 *)&lengths;
-
-		if (unlikely(nbytes > 0 && nbytes < AES_BLOCK_SIZE)) {
-			src = dst = memcpy(buf + sizeof(buf) - nbytes,
-					   src, nbytes);
-		} else if (nbytes < walk.total) {
-			nbytes &= ~(AES_BLOCK_SIZE - 1);
-			tag = NULL;
-		}
-
-		scoped_ksimd()
-			pmull_gcm_encrypt(nbytes, dst, src, ctx->ghash_key.h,
-					  dg, iv, ctx->aes_key.k.rndkeys,
-					  ctx->aes_key.nrounds, tag);
-
-		if (unlikely(!nbytes))
-			break;
-
-		if (unlikely(nbytes > 0 && nbytes < AES_BLOCK_SIZE))
-			memcpy(walk.dst.virt.addr,
-			       buf + sizeof(buf) - nbytes, nbytes);
-
-		err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
-	} while (walk.nbytes);
-
-	if (err)
-		return err;
-
-	/* copy authtag to end of dst */
-	scatterwalk_map_and_copy(tag, req->dst, req->assoclen + req->cryptlen,
-				 crypto_aead_authsize(aead), 1);
-
-	return 0;
-}
-
-static int gcm_decrypt(struct aead_request *req, char *iv, int assoclen)
-{
-	struct crypto_aead *aead = crypto_aead_reqtfm(req);
-	struct gcm_aes_ctx *ctx = crypto_aead_ctx(aead);
-	unsigned int authsize = crypto_aead_authsize(aead);
-	struct skcipher_walk walk;
-	u8 otag[AES_BLOCK_SIZE];
-	u8 buf[AES_BLOCK_SIZE];
-	u64 dg[2] = {};
-	be128 lengths;
-	u8 *tag;
-	int ret;
-	int err;
-
-	lengths.a = cpu_to_be64(assoclen * 8);
-	lengths.b = cpu_to_be64((req->cryptlen - authsize) * 8);
-
-	if (assoclen)
-		gcm_calculate_auth_mac(req, dg, assoclen);
-
-	put_unaligned_be32(2, iv + GCM_AES_IV_SIZE);
-
-	scatterwalk_map_and_copy(otag, req->src,
-				 req->assoclen + req->cryptlen - authsize,
-				 authsize, 0);
-
-	err = skcipher_walk_aead_decrypt(&walk, req, false);
-
-	do {
-		const u8 *src = walk.src.virt.addr;
-		u8 *dst = walk.dst.virt.addr;
-		int nbytes = walk.nbytes;
-
-		tag = (u8 *)&lengths;
-
-		if (unlikely(nbytes > 0 && nbytes < AES_BLOCK_SIZE)) {
-			src = dst = memcpy(buf + sizeof(buf) - nbytes,
-					   src, nbytes);
-		} else if (nbytes < walk.total) {
-			nbytes &= ~(AES_BLOCK_SIZE - 1);
-			tag = NULL;
-		}
-
-		scoped_ksimd()
-			ret = pmull_gcm_decrypt(nbytes, dst, src,
-						ctx->ghash_key.h,
-						dg, iv, ctx->aes_key.k.rndkeys,
-						ctx->aes_key.nrounds, tag, otag,
-						authsize);
-
-		if (unlikely(!nbytes))
-			break;
-
-		if (unlikely(nbytes > 0 && nbytes < AES_BLOCK_SIZE))
-			memcpy(walk.dst.virt.addr,
-			       buf + sizeof(buf) - nbytes, nbytes);
-
-		err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
-	} while (walk.nbytes);
-
-	if (err)
-		return err;
-
-	return ret ? -EBADMSG : 0;
-}
-
-static int gcm_aes_encrypt(struct aead_request *req)
-{
-	u8 iv[AES_BLOCK_SIZE];
-
-	memcpy(iv, req->iv, GCM_AES_IV_SIZE);
-	return gcm_encrypt(req, iv, req->assoclen);
-}
-
-static int gcm_aes_decrypt(struct aead_request *req)
-{
-	u8 iv[AES_BLOCK_SIZE];
-
-	memcpy(iv, req->iv, GCM_AES_IV_SIZE);
-	return gcm_decrypt(req, iv, req->assoclen);
-}
-
-static int rfc4106_setkey(struct crypto_aead *tfm, const u8 *inkey,
-			  unsigned int keylen)
-{
-	struct gcm_aes_ctx *ctx = crypto_aead_ctx(tfm);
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
-	struct gcm_aes_ctx *ctx = crypto_aead_ctx(aead);
-	u8 iv[AES_BLOCK_SIZE];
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
-	struct gcm_aes_ctx *ctx = crypto_aead_ctx(aead);
-	u8 iv[AES_BLOCK_SIZE];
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
-	.base.cra_priority	= 300,
-	.base.cra_blocksize	= 1,
-	.base.cra_ctxsize	= sizeof(struct gcm_aes_ctx),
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
-	.base.cra_priority	= 300,
-	.base.cra_blocksize	= 1,
-	.base.cra_ctxsize	= sizeof(struct gcm_aes_ctx),
-	.base.cra_module	= THIS_MODULE,
-}};
-
-static int __init ghash_ce_mod_init(void)
-{
-	/* ASIMD is implied by PMULL, but better be safe than sorry */
-	if (!cpu_have_named_feature(ASIMD))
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
-module_cpu_feature_match(PMULL, ghash_ce_mod_init);
-module_exit(ghash_ce_mod_exit);
diff --git a/crypto/aes.c b/crypto/aes.c
index da6749e51ffed..6acce3c3cd201 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -1214,14 +1214,14 @@ static struct aead_alg aead_algs[] = {
 	 */
 #if IS_ENABLED(CONFIG_CRYPTO_GCM) && \
 	!(IS_ENABLED(CONFIG_ARM) || \
-	  IS_ENABLED(CONFIG_ARM64) || \
 	  IS_ENABLED(CONFIG_PPC) || \
 	  IS_ENABLED(CONFIG_S390))
 	{
 		.base.cra_name = "gcm(aes)",
 		.base.cra_driver_name = "gcm-aes-lib",
 		/* 10 above gcm_base(ctr-aes-lib,ghash-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = 1,
@@ -1239,7 +1239,8 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_name = "rfc4106(gcm(aes))",
 		.base.cra_driver_name = "rfc4106-gcm-aes-lib",
 		/* 10 above rfc4106(gcm-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 520 : 130,
 		.base.cra_blocksize = 1,
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index e727b8a36d063..124419b49ec16 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -67,6 +67,9 @@ libaes-$(CONFIG_ARM64) += arm64/aes-cipher-core.o \
 ifneq ($(CONFIG_CRYPTO_LIB_AES_CCM),)
 libaes-$(CONFIG_ARM64) += arm64/aes-ce-ccm.o
 endif
+ifneq ($(CONFIG_CRYPTO_LIB_AES_GCM),)
+libaes-$(CONFIG_ARM64) += arm64/aes-ce-gcm.o
+endif
 
 ifeq ($(CONFIG_PPC),y)
 ifeq ($(CONFIG_SPE),y)
diff --git a/arch/arm64/crypto/ghash-ce-core.S b/lib/crypto/arm64/aes-ce-gcm.S
similarity index 68%
rename from arch/arm64/crypto/ghash-ce-core.S
rename to lib/crypto/arm64/aes-ce-gcm.S
index 68b2de8009e75..5d17c70a322c6 100644
--- a/arch/arm64/crypto/ghash-ce-core.S
+++ b/lib/crypto/arm64/aes-ce-gcm.S
@@ -21,9 +21,6 @@
 	XL2		.req	v8
 	XM2		.req	v9
 	XH2		.req	v10
-	XL3		.req	v11
-	XM3		.req	v12
-	XH3		.req	v13
 	TT3		.req	v14
 	TT4		.req	v15
 	HH		.req	v16
@@ -34,22 +31,6 @@
 	.text
 	.arch		armv8-a+crypto
 
-	.macro		__pmull_pre_p64
-	add		x8, x3, #16
-	ld1		{HH.2d-HH4.2d}, [x8]
-
-	trn1		SHASH2.2d, SHASH.2d, HH.2d
-	trn2		T1.2d, SHASH.2d, HH.2d
-	eor		SHASH2.16b, SHASH2.16b, T1.16b
-
-	trn1		HH34.2d, HH3.2d, HH4.2d
-	trn2		T1.2d, HH3.2d, HH4.2d
-	eor		HH34.16b, HH34.16b, T1.16b
-
-	movi		MASK.16b, #0xe1
-	shl		MASK.2d, MASK.2d, #57
-	.endm
-
 	.macro		__pmull_reduce_p64
 	pmull		T2.1q, XL.1d, MASK.1d
 	eor		XM.16b, XM.16b, T1.16b
@@ -62,119 +43,6 @@
 	pmull		XL.1q, XL.1d, MASK.1d
 	.endm
 
-	/*
-	 * void pmull_ghash_update_p64(int blocks, u64 dg[], const char *src,
-	 *			       u64 const h[4][2], const char *head)
-	 */
-SYM_FUNC_START(pmull_ghash_update_p64)
-	ld1		{SHASH.2d}, [x3]
-	ld1		{XL.2d}, [x1]
-
-	__pmull_pre_p64
-
-	/* do the head block first, if supplied */
-	cbz		x4, 0f
-	ld1		{T1.2d}, [x4]
-	mov		x4, xzr
-	b		3f
-
-0:
-	tbnz		w0, #0, 2f		// skip until #blocks is a
-	tbnz		w0, #1, 2f		// round multiple of 4
-
-1:	ld1		{XM3.16b-TT4.16b}, [x2], #64
-
-	sub		w0, w0, #4
-
-	rev64		T1.16b, XM3.16b
-	rev64		T2.16b, XH3.16b
-	rev64		TT4.16b, TT4.16b
-	rev64		TT3.16b, TT3.16b
-
-	ext		IN1.16b, TT4.16b, TT4.16b, #8
-	ext		XL3.16b, TT3.16b, TT3.16b, #8
-
-	eor		TT4.16b, TT4.16b, IN1.16b
-	pmull2		XH2.1q, SHASH.2d, IN1.2d	// a1 * b1
-	pmull		XL2.1q, SHASH.1d, IN1.1d	// a0 * b0
-	pmull		XM2.1q, SHASH2.1d, TT4.1d	// (a1 + a0)(b1 + b0)
-
-	eor		TT3.16b, TT3.16b, XL3.16b
-	pmull2		XH3.1q, HH.2d, XL3.2d		// a1 * b1
-	pmull		XL3.1q, HH.1d, XL3.1d		// a0 * b0
-	pmull2		XM3.1q, SHASH2.2d, TT3.2d	// (a1 + a0)(b1 + b0)
-
-	ext		IN1.16b, T2.16b, T2.16b, #8
-	eor		XL2.16b, XL2.16b, XL3.16b
-	eor		XH2.16b, XH2.16b, XH3.16b
-	eor		XM2.16b, XM2.16b, XM3.16b
-
-	eor		T2.16b, T2.16b, IN1.16b
-	pmull2		XH3.1q, HH3.2d, IN1.2d		// a1 * b1
-	pmull		XL3.1q, HH3.1d, IN1.1d		// a0 * b0
-	pmull		XM3.1q, HH34.1d, T2.1d		// (a1 + a0)(b1 + b0)
-
-	eor		XL2.16b, XL2.16b, XL3.16b
-	eor		XH2.16b, XH2.16b, XH3.16b
-	eor		XM2.16b, XM2.16b, XM3.16b
-
-	ext		IN1.16b, T1.16b, T1.16b, #8
-	ext		TT3.16b, XL.16b, XL.16b, #8
-	eor		XL.16b, XL.16b, IN1.16b
-	eor		T1.16b, T1.16b, TT3.16b
-
-	pmull2		XH.1q, HH4.2d, XL.2d		// a1 * b1
-	eor		T1.16b, T1.16b, XL.16b
-	pmull		XL.1q, HH4.1d, XL.1d		// a0 * b0
-	pmull2		XM.1q, HH34.2d, T1.2d		// (a1 + a0)(b1 + b0)
-
-	eor		XL.16b, XL.16b, XL2.16b
-	eor		XH.16b, XH.16b, XH2.16b
-	eor		XM.16b, XM.16b, XM2.16b
-
-	eor		T2.16b, XL.16b, XH.16b
-	ext		T1.16b, XL.16b, XH.16b, #8
-	eor		XM.16b, XM.16b, T2.16b
-
-	__pmull_reduce_p64
-
-	eor		T2.16b, T2.16b, XH.16b
-	eor		XL.16b, XL.16b, T2.16b
-
-	cbz		w0, 5f
-	b		1b
-
-2:	ld1		{T1.2d}, [x2], #16
-	sub		w0, w0, #1
-
-3:	/* multiply XL by SHASH in GF(2^128) */
-	rev64		T1.16b, T1.16b
-
-	ext		T2.16b, XL.16b, XL.16b, #8
-	ext		IN1.16b, T1.16b, T1.16b, #8
-	eor		T1.16b, T1.16b, T2.16b
-	eor		XL.16b, XL.16b, IN1.16b
-
-	pmull2		XH.1q, XL.2d, SHASH.2d		// a1 * b1
-	eor		T1.16b, T1.16b, XL.16b
-	pmull		XL.1q, XL.1d, SHASH.1d		// a0 * b0
-	pmull		XM.1q, T1.1d, SHASH2.1d		// (a1 + a0)(b1 + b0)
-
-4:	eor		T2.16b, XL.16b, XH.16b
-	ext		T1.16b, XL.16b, XH.16b, #8
-	eor		XM.16b, XM.16b, T2.16b
-
-	__pmull_reduce_p64
-
-	eor		T2.16b, T2.16b, XH.16b
-	eor		XL.16b, XL.16b, T2.16b
-
-	cbnz		w0, 0b
-
-5:	st1		{XL.2d}, [x1]
-	ret
-SYM_FUNC_END(pmull_ghash_update_p64)
-
 	KS0		.req	v8
 	KS1		.req	v9
 	KS2		.req	v10
@@ -223,7 +91,7 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	.macro		enc_block, state, rounds, rk, tmp
 	add		\tmp, \rk, #96
 	ld1		{K6.4s-K7.4s}, [\tmp], #32
-	.irp		key, K0, K1, K2, K3, K4 K5
+	.irp		key, K0, K1, K2, K3, K4, K5
 	enc_round	\state, \key
 	.endr
 
@@ -296,10 +164,10 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	 * 47 bytes    |        |xxxxxxxx|xxxxxxxx|xxxxxxx |
 	 * etc etc
 	 *
-	 * Note that this code may read up to 15 bytes before the start of
-	 * the input. It is up to the calling code to ensure this is safe if
-	 * this happens in the first iteration of the loop (i.e., when the
-	 * input size is < 16 bytes)
+	 * Note that this code may read and write up to 15 bytes before the
+	 * start of the input and output buffers.  It is up to the calling code
+	 * to ensure this is safe if this happens in the first iteration of the
+	 * loop (i.e., when the input size is < 16 bytes).
 	 */
 1:	mov		x15, #16
 	ands		x19, x0, #0xf
@@ -359,30 +227,12 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	ext		XL.16b, XL.16b, XL.16b, #8
 	rev64		XL.16b, XL.16b
 	eor		XL.16b, XL.16b, KS0.16b
-
-	.if		\enc == 1
 	st1		{XL.16b}, [x10]			// store tag
-	.else
-	ldp		x11, x12, [sp, #40]		// load tag pointer and authsize
-	adr_l		x17, .Lpermute_table
-	ld1		{KS0.16b}, [x11]		// load supplied tag
-	add		x17, x17, x12
-	ld1		{KS1.16b}, [x17]		// load permute vector
-
-	cmeq		XL.16b, XL.16b, KS0.16b		// compare tags
-	mvn		XL.16b, XL.16b			// -1 for fail, 0 for pass
-	tbl		XL.16b, {XL.16b}, KS1.16b	// keep authsize bytes only
-	sminv		b0, XL.16b			// signed minimum across XL
-	smov		w0, v0.b[0]			// return b0
-	.endif
 
 4:	frame_pop
 	ret
 
-5:
-	rev		w8, w8
-	str		w8, [x5, #12]			// store lower counter
-	st1		{XL.2d}, [x4]
+5:	st1		{XL.2d}, [x4]
 	b		4b
 
 6:	ld1		{T1.16b-T2.16b}, [x17], #32	// permute vectors
@@ -413,19 +263,38 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	.endm
 
 	/*
-	 * void pmull_gcm_encrypt(int bytes, u8 dst[], const u8 src[],
-	 *			  u64 const h[4][2], u64 dg[], u8 ctr[],
-	 *			  u32 const rk[], int rounds, u8 tag[])
+	 * void pmull_gcm_encrypt(size_t bytes, u8 dst[], const u8 src[],
+	 *			  const struct polyval_elem h[4],
+	 *			  struct polyval_elem *dg,
+	 *			  const __be32 ctr[4], const u32 rk[],
+	 *			  int rounds, u8 tag[]);
+	 *
+	 * If tag != NULL, it holds the 16-byte big-endian length block on entry
+	 * and is overwritten with the computed 16-byte tag on exit; *dg is not
+	 * updated.  In this case, if 0 < bytes < 16, src and dst must have
+	 * 16 - bytes accessible bytes before them.
+	 *
+	 * If tag == NULL, bytes must be a multiple of 16 and *dg is updated
+	 * with the new GHASH value.
 	 */
 SYM_FUNC_START(pmull_gcm_encrypt)
 	pmull_gcm_do_crypt	1
 SYM_FUNC_END(pmull_gcm_encrypt)
 
 	/*
-	 * int pmull_gcm_decrypt(int bytes, u8 dst[], const u8 src[],
-	 *			 u64 const h[4][2], u64 dg[], u8 ctr[],
-	 *			 u32 const rk[], int rounds, const u8 l[],
-	 *			 const u8 tag[], u64 authsize)
+	 * void pmull_gcm_decrypt(size_t bytes, u8 dst[], const u8 src[],
+	 *			  const struct polyval_elem h[4],
+	 *			  struct polyval_elem *dg,
+	 *			  const __be32 ctr[4], const u32 rk[],
+	 *			  int rounds, u8 tag[]);
+	 *
+	 * If tag != NULL, it holds the 16-byte big-endian length block on entry
+	 * and is overwritten with the computed 16-byte tag on exit; *dg is not
+	 * updated.  In this case, if 0 < bytes < 16, src and dst must have
+	 * 16 - bytes accessible bytes before them.
+	 *
+	 * If tag == NULL, bytes must be a multiple of 16 and *dg is updated
+	 * with the new GHASH value.
 	 */
 SYM_FUNC_START(pmull_gcm_decrypt)
 	pmull_gcm_do_crypt	0
diff --git a/lib/crypto/arm64/aes.h b/lib/crypto/arm64/aes.h
index 3ccd502307a7d..067312db49c56 100644
--- a/lib/crypto/arm64/aes.h
+++ b/lib/crypto/arm64/aes.h
@@ -18,6 +18,7 @@
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_neon);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_aes);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_aes_pmull);
 
 struct aes_block {
 	u8 b[AES_BLOCK_SIZE];
@@ -747,6 +748,178 @@ static bool aes_xts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_XTS */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_GCM)
+static_assert(IS_ENABLED(CONFIG_CRYPTO_LIB_GF128HASH_ARCH));
+static_assert(sizeof_field(struct ghash_key, h_powers) ==
+	      4 * sizeof(struct polyval_elem));
+
+asmlinkage void pmull_ghash_blocks_p64(size_t blocks, struct polyval_elem *dg,
+				       const u8 *src,
+				       const struct polyval_elem h[4]);
+asmlinkage void pmull_gcm_encrypt(size_t bytes, u8 dst[], const u8 src[],
+				  const struct polyval_elem h[4],
+				  struct polyval_elem *dg, const __be32 ctr[4],
+				  const u32 rk[], int rounds, u8 tag[]);
+asmlinkage void pmull_gcm_decrypt(size_t bytes, u8 dst[], const u8 src[],
+				  const struct polyval_elem h[4],
+				  struct polyval_elem *dg, const __be32 ctr[4],
+				  const u32 rk[], int rounds, u8 tag[]);
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_gcm_encrypt_update_arch aes_gcm_encrypt_update_arch
+static bool aes_gcm_encrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					struct polyval_elem *ghash_acc,
+					const __be32 ctr32[4],
+					const struct aes_gcm_key *key)
+{
+	if (!static_branch_likely(&have_aes_pmull) || unlikely(!may_use_simd()))
+		return false;
+
+	scoped_ksimd()
+		pmull_gcm_encrypt(len, dst, src, key->ghash.h_powers,
+				  ghash_acc, ctr32, key->aes.k.rndkeys,
+				  key->aes.nrounds, NULL);
+	return true;
+}
+
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+#define aes_gcm_decrypt_update_arch aes_gcm_decrypt_update_arch
+static bool aes_gcm_decrypt_update_arch(u8 *dst, const u8 *src, size_t len,
+					struct polyval_elem *ghash_acc,
+					const __be32 ctr32[4],
+					const struct aes_gcm_key *key)
+{
+	if (!static_branch_likely(&have_aes_pmull) || unlikely(!may_use_simd()))
+		return false;
+
+	scoped_ksimd()
+		pmull_gcm_decrypt(len, dst, src, key->ghash.h_powers,
+				  ghash_acc, ctr32, key->aes.k.rndkeys,
+				  key->aes.nrounds, NULL);
+	return true;
+}
+
+static void aes_gcm_process_ad_arm64(const struct aes_gcm_key *key,
+				     struct polyval_elem *ghash_acc,
+				     const u8 *ad, size_t ad_len)
+{
+	size_t ad_blocks = ad_len / GHASH_BLOCK_SIZE;
+	size_t ad_rem = ad_len % GHASH_BLOCK_SIZE;
+
+	if (ad_blocks)
+		pmull_ghash_blocks_p64(ad_blocks, ghash_acc, ad,
+				       key->ghash.h_powers);
+	if (ad_rem) {
+		u8 buf[GHASH_BLOCK_SIZE] = {};
+
+		memcpy(buf, ad + ad_blocks * GHASH_BLOCK_SIZE, ad_rem);
+		pmull_ghash_blocks_p64(1, ghash_acc, buf, key->ghash.h_powers);
+	}
+}
+
+static __always_inline bool
+aes_gcm_crypt_arm64(u8 *dst, const u8 *src, size_t data_len, u8 *authtag,
+		    const u8 *ad, size_t ad_len, const u8 nonce[12],
+		    const struct aes_gcm_key *key, bool enc, int *err)
+{
+	/*
+	 * Holds the (ad_len, data_len) bit-lengths on input to
+	 * pmull_gcm_{en,de}crypt(), which overwrites it with the computed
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
+	u8 *orig_dst = dst;
+	__be32 ctr32[4];
+
+	if (!static_branch_likely(&have_aes_pmull) || unlikely(!may_use_simd()))
+		return false;
+
+	memcpy(ctr32, nonce, 12);
+	ctr32[3] = cpu_to_be32(2);
+
+	/*
+	 * When 0 < data_len < 16, the assembly code uses overlapping 16-byte
+	 * loads and stores ending at src + data_len and dst + data_len.  Bounce
+	 * through the end of a 16-byte stack buffer so those accesses stay in
+	 * bounds.
+	 */
+	if (unlikely(data_len > 0 && data_len < AES_BLOCK_SIZE)) {
+		u8 *p = &buf[sizeof(buf) - data_len];
+
+		memset(buf, 0, sizeof(buf) - data_len);
+		memcpy(p, src, data_len);
+		src = p;
+		dst = p;
+	}
+
+	scoped_ksimd() {
+		if (ad_len)
+			aes_gcm_process_ad_arm64(key, &ghash_acc, ad, ad_len);
+		if (enc)
+			pmull_gcm_encrypt(data_len, dst, src,
+					  key->ghash.h_powers, &ghash_acc,
+					  ctr32, key->aes.k.rndkeys,
+					  key->aes.nrounds, tail.tag);
+		else
+			pmull_gcm_decrypt(data_len, dst, src,
+					  key->ghash.h_powers, &ghash_acc,
+					  ctr32, key->aes.k.rndkeys,
+					  key->aes.nrounds, tail.tag);
+	}
+
+	if (enc) {
+		if (unlikely(data_len > 0 && data_len < AES_BLOCK_SIZE)) {
+			memcpy(orig_dst, dst, data_len);
+			memzero_explicit(buf, sizeof(buf));
+		}
+		memcpy(authtag, tail.tag, key->authtag_len);
+	} else {
+		*err = crypto_memneq(tail.tag, authtag, key->authtag_len) ?
+			       -EBADMSG :
+			       0;
+		if (unlikely(data_len > 0 && data_len < AES_BLOCK_SIZE)) {
+			if (likely(*err == 0))
+				memcpy(orig_dst, dst, data_len);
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
+	return aes_gcm_crypt_arm64(dst, src, data_len, authtag, ad, ad_len,
+				   nonce, key, true, NULL);
+}
+
+#define aes_gcm_decrypt_arch aes_gcm_decrypt_arch
+static bool aes_gcm_decrypt_arch(u8 *dst, const u8 *src, size_t data_len,
+				 const u8 *authtag, const u8 *ad, size_t ad_len,
+				 const u8 nonce[12],
+				 const struct aes_gcm_key *key, int *err)
+{
+	return aes_gcm_crypt_arm64(dst, src, data_len, (u8 *)authtag, ad,
+				   ad_len, nonce, key, false, err);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_GCM */
+
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CCM)
 asmlinkage void ce_aes_ccm_encrypt_blocks(u8 out[], const u8 in[],
 					  size_t blocks, const u32 rk[],
@@ -794,10 +967,13 @@ static bool aes_ccm_decrypt_update_arch(u8 *dst, const u8 *src, size_t len,
 static void aes_mod_init_arch(void)
 {
 	if (cpu_have_named_feature(ASIMD)) {
-		if (cpu_have_named_feature(AES))
+		if (cpu_have_named_feature(AES)) {
 			static_branch_enable(&have_aes);
-		else
+			if (cpu_have_named_feature(PMULL))
+				static_branch_enable(&have_aes_pmull);
+		} else {
 			aesbs_init();
+		}
 		static_branch_enable(&have_neon);
 	}
 }
diff --git a/lib/crypto/arm64/gf128hash.h b/lib/crypto/arm64/gf128hash.h
index 0b73478a7d1f4..ed7e4931a51f4 100644
--- a/lib/crypto/arm64/gf128hash.h
+++ b/lib/crypto/arm64/gf128hash.h
@@ -19,6 +19,7 @@ asmlinkage void pmull_ghash_update_p8(size_t blocks, struct polyval_elem *dg,
 asmlinkage void
 pmull_ghash_blocks_p64(size_t blocks, struct polyval_elem *dg, const u8 *src,
 		       const struct polyval_elem h[GHASH_NUM_H_POWERS]);
+EXPORT_SYMBOL_FOR_MODULES(pmull_ghash_blocks_p64, "libaes");
 asmlinkage void polyval_mul_pmull(struct polyval_elem *a,
 				  const struct polyval_elem *b);
 asmlinkage void polyval_blocks_pmull(struct polyval_elem *acc,
-- 
2.98.0


