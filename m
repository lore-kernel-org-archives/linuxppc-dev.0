Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EAB606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCcjDf0r
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrS827w8z3bSw;
	Tue, 29 Dec 2026 09:22:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496552;
	cv=none; b=Dgfp99qtMzXlq0Dy/QtKV/eioCNRYkAwO2O9BpqFzjW5RNZX3k+IMGF19EUyNqoJWtvkKyl156RxNe/K90uJ7TcoOoaqej3ID241H7EsN+N2pVBVqt7WDdoLkCuH8JsKt1SfTvRbFE5T9CFfA6B4118N684k1Y4QnBdDJgklm8hz6dgHV2WlMTOoQx1fe4DeZ9bh8+YQ6W0eSOwY3U+UPfZENdhPaSIuHbYIQKcd6wjCSrIWVejtl+AT3+/zONUi1Z+QlA33IvKk2Oul5MFNGxc2SBIIeZ/BcIDFnmV6S/Q31URxYQtXidKdV2oE9KzwWCda2R9PqULUwtryJXG8fA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496552; c=relaxed/relaxed;
	bh=HnJv5ty35H497iy0b2C6dXr8slg6CfQGgZnVCNBeJcg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=T37CzPyga1d1tVwvqKoTXUCoNPe/YbvmKOsHiOhTHcbE58uS+QaYIsET8jKCUh51y3hxUFLlko3l9wgbb3P/5O01nY3+/2VzM3se9ImHwjkFxcZfvj0PMb1M3BEpu0HTZ/jdwVCTFMkJ2ki6+LiTQhJ1+KMFkTZkQh169Ixx4IAJCOjmcwNDOI6sE7h4fj4R1lgOsyNNXzlzdEDFyU1FwbEi9UrMebGXwJqeGI3Jio7jRjiG3dn2yNX6xWTL9kPGe8do8peK2ux8nUubhKvY1fQEHJLDJ3wCBKlnx1/Lg/+LkTWezN4pwS2dVNwgRKCJxyQ/JmKDf2gwyhbACVkpzQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCcjDf0r; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCcjDf0r;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS04dNsz3bgw
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DE3940D8D;
	Mon, 28 Dec 2026 22:22:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5291F000D9;
	Mon, 28 Dec 2026 22:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496542;
	bh=HnJv5ty35H497iy0b2C6dXr8slg6CfQGgZnVCNBeJcg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FCcjDf0r9GUxqElSqN/HspVuaiO1+/FZfJryIao822mBrGvQs3Kv4aRlQ+db1b6Q1
	 C0AiJZRM1hDrJ+RqY2hBoG7riPMTOqmzVC1Q2O/dW3LnH6rFJBYW5EO5JOk4qeoumt
	 0jUWwHdT3SdFuaHmJDrSbfKiPvo/UjXdqc/rtfhK2FYaIIzfs630kwd1i/NlPDjoTf
	 6CnWaNgvokNu05D97BPHIMaqQsvIlAOKiy0JxG59X+80ec2uL55NKl/5URwP2Xxneu
	 HKNBzqPrlcKLZkMtxYRMaB+/EtvdD2aB+1BQg1rFvm6+Lln9PqszPPLlYDezbrbmJK
	 Y0Hs1T7POaRDg==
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
Subject: [PATCH 17/40] lib/crypto: arm64/gf128hash: Add 64-bit PMULL accelerated GHASH
Date: Mon, 28 Dec 2026 14:21:20 -0800
Message-ID: <20261228222145.1157409-18-ebiggers@kernel.org>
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

Previously, libgf128hash on arm64 accelerated POLYVAL with 64-bit PMULL
instructions, while GHASH block processing only used the 8-bit
polynomial multiply (ASIMD) fallback in ghash-neon-core.S.  The 4-way
64-bit PMULL GHASH routine still lives in
arch/arm64/crypto/ghash-ce-core.S alongside the AES-GCM assembly code.

Copy that routine into lib/crypto/arm64/ghash-ce-core.S as
pmull_ghash_blocks_p64(), avoiding loading H^2..H^4 when fewer than 4
blocks are processed so short inputs such as AAD do not pay for unused
key loads.  Store precomputed key powers H^1..H^4 in struct ghash_key on
arm64, and call pmull_ghash_blocks_p64() in ghash_blocks_arch() when
PMULL is available.

This speeds up standalone GHASH as well as AES-GCM associated data
processing, and prepares for migrating the arm64 AES-GCM code into
libaes.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 include/crypto/gf128hash.h       |   5 +
 lib/crypto/Makefile              |   3 +-
 lib/crypto/arm64/gf128hash.h     |  65 +++++++++---
 lib/crypto/arm64/ghash-ce-core.S | 176 +++++++++++++++++++++++++++++++
 4 files changed, 232 insertions(+), 17 deletions(-)
 create mode 100644 lib/crypto/arm64/ghash-ce-core.S

diff --git a/include/crypto/gf128hash.h b/include/crypto/gf128hash.h
index 5c38fc38fd9c4..e2c0fe1091d01 100644
--- a/include/crypto/gf128hash.h
+++ b/include/crypto/gf128hash.h
@@ -80,6 +80,11 @@ struct ghash_key {
 #if defined(CONFIG_CRYPTO_LIB_GF128HASH_ARCH) && defined(CONFIG_X86_64)
 	/** @k: Prepared key in x86_64 format */
 	struct gf128hash_key_x86 k;
+#elif defined(CONFIG_CRYPTO_LIB_GF128HASH_ARCH) && defined(CONFIG_ARM64)
+	/**
+	 * @h_powers: Powers of the hash key H^1 through H^4, in POLYVAL format
+	 */
+	struct polyval_elem h_powers[4];
 #else
 #if defined(CONFIG_CRYPTO_LIB_GF128HASH_ARCH) && defined(CONFIG_PPC64)
 	/** @htable: GHASH key format used by the POWER8 assembly code */
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index b269a9d6edc95..e727b8a36d063 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -28,7 +28,8 @@ libgf128hash-y := gf128hash.o
 ifeq ($(CONFIG_CRYPTO_LIB_GF128HASH_ARCH),y)
 CFLAGS_gf128hash.o += -I$(src)/$(SRCARCH)
 libgf128hash-$(CONFIG_ARM) += arm/ghash-neon-core.o
-libgf128hash-$(CONFIG_ARM64) += arm64/ghash-neon-core.o \
+libgf128hash-$(CONFIG_ARM64) += arm64/ghash-ce-core.o \
+				arm64/ghash-neon-core.o \
 				arm64/polyval-ce-core.o
 
 ifeq ($(CONFIG_PPC),y)
diff --git a/lib/crypto/arm64/gf128hash.h b/lib/crypto/arm64/gf128hash.h
index 1d1179f87f8d1..0b73478a7d1f4 100644
--- a/lib/crypto/arm64/gf128hash.h
+++ b/lib/crypto/arm64/gf128hash.h
@@ -7,7 +7,8 @@
 #include <asm/simd.h>
 #include <linux/cpufeature.h>
 
-#define NUM_H_POWERS 8
+#define GHASH_NUM_H_POWERS 4
+#define POLYVAL_NUM_H_POWERS 8
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_asimd);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_pmull);
@@ -15,32 +16,57 @@ static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_pmull);
 asmlinkage void pmull_ghash_update_p8(size_t blocks, struct polyval_elem *dg,
 				      const u8 *src,
 				      const struct polyval_elem *h);
+asmlinkage void
+pmull_ghash_blocks_p64(size_t blocks, struct polyval_elem *dg, const u8 *src,
+		       const struct polyval_elem h[GHASH_NUM_H_POWERS]);
 asmlinkage void polyval_mul_pmull(struct polyval_elem *a,
 				  const struct polyval_elem *b);
 asmlinkage void polyval_blocks_pmull(struct polyval_elem *acc,
 				     const struct polyval_key *key,
 				     const u8 *data, size_t nblocks);
 
+#define ghash_preparekey_arch ghash_preparekey_arch
+static void ghash_preparekey_arch(struct ghash_key *key,
+				  const u8 raw_key[GHASH_BLOCK_SIZE])
+{
+	struct polyval_elem *h = &key->h_powers[0];
+
+	static_assert(ARRAY_SIZE(key->h_powers) == GHASH_NUM_H_POWERS);
+	ghash_key_to_polyval(raw_key, h);
+	if (static_branch_likely(&have_pmull) && may_use_simd()) {
+		scoped_ksimd() {
+			for (int i = 1; i < GHASH_NUM_H_POWERS; i++) {
+				key->h_powers[i] = key->h_powers[i - 1];
+				polyval_mul_pmull(&key->h_powers[i], h);
+			}
+		}
+	} else {
+		for (int i = 1; i < GHASH_NUM_H_POWERS; i++) {
+			key->h_powers[i] = key->h_powers[i - 1];
+			polyval_mul_generic(&key->h_powers[i], h);
+		}
+	}
+}
+
 #define polyval_preparekey_arch polyval_preparekey_arch
 static void polyval_preparekey_arch(struct polyval_key *key,
 				    const u8 raw_key[POLYVAL_BLOCK_SIZE])
 {
-	static_assert(ARRAY_SIZE(key->h_powers) == NUM_H_POWERS);
-	memcpy(&key->h_powers[NUM_H_POWERS - 1], raw_key, POLYVAL_BLOCK_SIZE);
+	struct polyval_elem *h = &key->h_powers[POLYVAL_NUM_H_POWERS - 1];
+
+	static_assert(ARRAY_SIZE(key->h_powers) == POLYVAL_NUM_H_POWERS);
+	memcpy(h, raw_key, POLYVAL_BLOCK_SIZE);
 	if (static_branch_likely(&have_pmull) && may_use_simd()) {
 		scoped_ksimd() {
-			for (int i = NUM_H_POWERS - 2; i >= 0; i--) {
+			for (int i = POLYVAL_NUM_H_POWERS - 2; i >= 0; i--) {
 				key->h_powers[i] = key->h_powers[i + 1];
-				polyval_mul_pmull(
-					&key->h_powers[i],
-					&key->h_powers[NUM_H_POWERS - 1]);
+				polyval_mul_pmull(&key->h_powers[i], h);
 			}
 		}
 	} else {
-		for (int i = NUM_H_POWERS - 2; i >= 0; i--) {
+		for (int i = POLYVAL_NUM_H_POWERS - 2; i >= 0; i--) {
 			key->h_powers[i] = key->h_powers[i + 1];
-			polyval_mul_generic(&key->h_powers[i],
-					    &key->h_powers[NUM_H_POWERS - 1]);
+			polyval_mul_generic(&key->h_powers[i], h);
 		}
 	}
 }
@@ -73,14 +99,14 @@ static void polyval_mul_arm64(struct polyval_elem *a,
 static void ghash_mul_arch(struct polyval_elem *acc,
 			   const struct ghash_key *key)
 {
-	polyval_mul_arm64(acc, &key->h);
+	polyval_mul_arm64(acc, &key->h_powers[0]);
 }
 
 #define polyval_mul_arch polyval_mul_arch
 static void polyval_mul_arch(struct polyval_elem *acc,
 			     const struct polyval_key *key)
 {
-	polyval_mul_arm64(acc, &key->h_powers[NUM_H_POWERS - 1]);
+	polyval_mul_arm64(acc, &key->h_powers[POLYVAL_NUM_H_POWERS - 1]);
 }
 
 #define ghash_blocks_arch ghash_blocks_arch
@@ -89,10 +115,16 @@ static void ghash_blocks_arch(struct polyval_elem *acc,
 			      const u8 *data, size_t nblocks)
 {
 	if (static_branch_likely(&have_asimd) && may_use_simd()) {
-		scoped_ksimd()
-			pmull_ghash_update_p8(nblocks, acc, data, &key->h);
+		scoped_ksimd() {
+			if (static_branch_likely(&have_pmull))
+				pmull_ghash_blocks_p64(nblocks, acc, data,
+						       key->h_powers);
+			else
+				pmull_ghash_update_p8(nblocks, acc, data,
+						      &key->h_powers[0]);
+		}
 	} else {
-		ghash_blocks_generic(acc, &key->h, data, nblocks);
+		ghash_blocks_generic(acc, &key->h_powers[0], data, nblocks);
 	}
 }
 
@@ -105,7 +137,8 @@ static void polyval_blocks_arch(struct polyval_elem *acc,
 		scoped_ksimd()
 			polyval_blocks_pmull(acc, key, data, nblocks);
 	} else {
-		polyval_blocks_generic(acc, &key->h_powers[NUM_H_POWERS - 1],
+		polyval_blocks_generic(acc,
+				       &key->h_powers[POLYVAL_NUM_H_POWERS - 1],
 				       data, nblocks);
 	}
 }
diff --git a/lib/crypto/arm64/ghash-ce-core.S b/lib/crypto/arm64/ghash-ce-core.S
new file mode 100644
index 0000000000000..781d94fd5fe4a
--- /dev/null
+++ b/lib/crypto/arm64/ghash-ce-core.S
@@ -0,0 +1,176 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Accelerated GHASH implementation with ARMv8 PMULL instructions.
+ *
+ * Copyright (C) 2014 - 2018 Linaro Ltd. <ard.biesheuvel@linaro.org>
+ */
+
+#include <linux/linkage.h>
+#include <asm/assembler.h>
+
+	SHASH		.req	v0
+	SHASH2		.req	v1
+	T1		.req	v2
+	T2		.req	v3
+	MASK		.req	v4
+	XM		.req	v5
+	XL		.req	v6
+	XH		.req	v7
+	IN1		.req	v7
+
+	XL2		.req	v8
+	XM2		.req	v9
+	XH2		.req	v10
+	XL3		.req	v11
+	XM3		.req	v12
+	XH3		.req	v13
+	TT3		.req	v14
+	TT4		.req	v15
+	HH		.req	v16
+	HH3		.req	v17
+	HH4		.req	v18
+	HH34		.req	v19
+
+	.text
+	.arch		armv8-a+crypto
+
+	.macro		__pmull_reduce_p64
+	pmull		T2.1q, XL.1d, MASK.1d
+	eor		XM.16b, XM.16b, T1.16b
+
+	mov		XH.d[0], XM.d[1]
+	mov		XM.d[1], XL.d[0]
+
+	eor		XL.16b, XM.16b, T2.16b
+	ext		T2.16b, XL.16b, XL.16b, #8
+	pmull		XL.1q, XL.1d, MASK.1d
+	.endm
+
+	/*
+	 * void pmull_ghash_blocks_p64(size_t blocks, struct polyval_elem *dg,
+	 *			       const u8 *src,
+	 *			       const struct polyval_elem h[4]);
+	 *
+	 * Requires blocks > 0.
+	 */
+SYM_FUNC_START(pmull_ghash_blocks_p64)
+	ld1		{SHASH.2d}, [x3], #16
+	ld1		{XL.2d}, [x1]
+
+	movi		MASK.16b, #0xe1
+	shl		MASK.2d, MASK.2d, #57
+
+	/* Process leading blocks one by one until blocks is a multiple of 4. */
+	tst		x0, #3
+	b.eq		.L4blocks_setup
+
+	ext		SHASH2.16b, SHASH.16b, SHASH.16b, #8
+	eor		SHASH2.16b, SHASH2.16b, SHASH.16b
+
+.L1block_loop:
+	ld1		{T1.16b}, [x2], #16
+	sub		x0, x0, #1
+
+	/* compute XL = (XL ^ T1) * SHASH in GF(2^128) */
+	rev64		T1.16b, T1.16b
+
+	ext		T2.16b, XL.16b, XL.16b, #8
+	ext		IN1.16b, T1.16b, T1.16b, #8
+	eor		T1.16b, T1.16b, T2.16b
+	eor		XL.16b, XL.16b, IN1.16b
+
+	pmull2		XH.1q, XL.2d, SHASH.2d		// a1 * b1
+	eor		T1.16b, T1.16b, XL.16b
+	pmull		XL.1q, XL.1d, SHASH.1d		// a0 * b0
+	pmull		XM.1q, T1.1d, SHASH2.1d		// (a1 + a0)(b1 + b0)
+
+	eor		T2.16b, XL.16b, XH.16b
+	ext		T1.16b, XL.16b, XH.16b, #8
+	eor		XM.16b, XM.16b, T2.16b
+
+	__pmull_reduce_p64
+
+	eor		T2.16b, T2.16b, XH.16b
+	eor		XL.16b, XL.16b, T2.16b
+
+	tst		x0, #3
+	b.ne		.L1block_loop
+	cbz		x0, .Ldone
+
+.L4blocks_setup:
+	ld1		{HH.2d-HH4.2d}, [x3]
+
+	trn1		SHASH2.2d, SHASH.2d, HH.2d
+	trn2		T1.2d, SHASH.2d, HH.2d
+	eor		SHASH2.16b, SHASH2.16b, T1.16b
+
+	trn1		HH34.2d, HH3.2d, HH4.2d
+	trn2		T1.2d, HH3.2d, HH4.2d
+	eor		HH34.16b, HH34.16b, T1.16b
+
+.L4blocks_loop:
+	ld1		{XM3.16b-TT4.16b}, [x2], #64
+
+	sub		x0, x0, #4
+
+	rev64		T1.16b, XM3.16b
+	rev64		T2.16b, XH3.16b
+	rev64		TT4.16b, TT4.16b
+	rev64		TT3.16b, TT3.16b
+
+	ext		IN1.16b, TT4.16b, TT4.16b, #8
+	ext		XL3.16b, TT3.16b, TT3.16b, #8
+
+	eor		TT4.16b, TT4.16b, IN1.16b
+	pmull2		XH2.1q, SHASH.2d, IN1.2d	// a1 * b1
+	pmull		XL2.1q, SHASH.1d, IN1.1d	// a0 * b0
+	pmull		XM2.1q, SHASH2.1d, TT4.1d	// (a1 + a0)(b1 + b0)
+
+	eor		TT3.16b, TT3.16b, XL3.16b
+	pmull2		XH3.1q, HH.2d, XL3.2d		// a1 * b1
+	pmull		XL3.1q, HH.1d, XL3.1d		// a0 * b0
+	pmull2		XM3.1q, SHASH2.2d, TT3.2d	// (a1 + a0)(b1 + b0)
+
+	ext		IN1.16b, T2.16b, T2.16b, #8
+	eor		XL2.16b, XL2.16b, XL3.16b
+	eor		XH2.16b, XH2.16b, XH3.16b
+	eor		XM2.16b, XM2.16b, XM3.16b
+
+	eor		T2.16b, T2.16b, IN1.16b
+	pmull2		XH3.1q, HH3.2d, IN1.2d		// a1 * b1
+	pmull		XL3.1q, HH3.1d, IN1.1d		// a0 * b0
+	pmull		XM3.1q, HH34.1d, T2.1d		// (a1 + a0)(b1 + b0)
+
+	eor		XL2.16b, XL2.16b, XL3.16b
+	eor		XH2.16b, XH2.16b, XH3.16b
+	eor		XM2.16b, XM2.16b, XM3.16b
+
+	ext		IN1.16b, T1.16b, T1.16b, #8
+	ext		TT3.16b, XL.16b, XL.16b, #8
+	eor		XL.16b, XL.16b, IN1.16b
+	eor		T1.16b, T1.16b, TT3.16b
+
+	pmull2		XH.1q, HH4.2d, XL.2d		// a1 * b1
+	eor		T1.16b, T1.16b, XL.16b
+	pmull		XL.1q, HH4.1d, XL.1d		// a0 * b0
+	pmull2		XM.1q, HH34.2d, T1.2d		// (a1 + a0)(b1 + b0)
+
+	eor		XL.16b, XL.16b, XL2.16b
+	eor		XH.16b, XH.16b, XH2.16b
+	eor		XM.16b, XM.16b, XM2.16b
+
+	eor		T2.16b, XL.16b, XH.16b
+	ext		T1.16b, XL.16b, XH.16b, #8
+	eor		XM.16b, XM.16b, T2.16b
+
+	__pmull_reduce_p64
+
+	eor		T2.16b, T2.16b, XH.16b
+	eor		XL.16b, XL.16b, T2.16b
+
+	cbnz		x0, .L4blocks_loop
+
+.Ldone:
+	st1		{XL.2d}, [x1]
+	ret
+SYM_FUNC_END(pmull_ghash_blocks_p64)
-- 
2.98.0


