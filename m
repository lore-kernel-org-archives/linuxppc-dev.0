Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1104B606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1iikxcB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrS46plYz3bpM;
	Tue, 29 Dec 2026 09:22:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496548;
	cv=none; b=HkWhf7EEjz7DInTwyFma4QzcubpQujNwHavFuErk6VAS6BX9phHFE7M8KrDZQ99UzQfY1KfM/VHlG29x12GJfJpQTw20eeMFW73n1g/yg/3szatqOBE5y0VlEYHApmQO205fmstzTitvr2yR4QbBcvzE5LG5iW5cPqE6lVHiFawI1Gk46aHRI4mjT+CglYJiGCEG2Ago4M+I5ZiVH2yiFJxy6uDLZB91tKBGm6SRFyWxXuKD9XfeS8PlLsL5CO1lPtJ35FXwKX2onU6RoC3HOV3ahp+Z2qoYJoU7gQtsbvPqam44ORS79BGXOpAfcKuqN3Tj+EdwsDT8hiEHcmi8cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496548; c=relaxed/relaxed;
	bh=5rxSqjqzuvNSg2PgFnIpn4Xi70JVPFqJEnxUpXC5xq8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=mQ7lURmF37ypZKnrQkqh05jHKOFadr67iCc8qh1qdLU/0ZdGu9NK2sajcYQyEX4MOR+nVHxNvcZ/nlssQfFH4LWSYf/2rWwLM20ldrVAgCRBw6qSYAKPI33B89NgDwZOnnc48Ej3HJcys/2JtTOEcSRBWKsjqXg8LyUxeWJ7DMLHsR1RmDTOk0rquGo8LVkwTzFNMCRErzWxt2oWS/gnFCsPhg75pPmjoAgdW1POlTjiuq1VSkfDAFdYT7oxNrJv5qmU2HxeCPNUWmC7/G1Tv+vGkH73/DTOTNZAKF5LvKKC6XThVdjDjevjMg7x3hRIS8Twnrt4RSv+zct0DsVurg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1iikxcB; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1iikxcB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRx1q50z3bSw
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:20 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2910640670;
	Mon, 28 Dec 2026 22:22:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A670A1F000DA;
	Mon, 28 Dec 2026 22:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496539;
	bh=5rxSqjqzuvNSg2PgFnIpn4Xi70JVPFqJEnxUpXC5xq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O1iikxcB4nGbpV5JhxpuCImjiJLxFL5EixygiYpJxVPES13ZIhjk0rZCLqkKFvMXI
	 sK3qgBFoWy63XjiZvw59Fyk3eTYZH3instMCUJcv5yKM6Vv98QrMp63V0eQrIOvfaR
	 Uqa/EeY5maIsaXbXE1W7hATpE6QSt3PsTLWFzc2B24mU3Un7JGsbzqejQjevOURzta
	 B4C2k6cLHef9V/WXtJ9jwujMrmSaQBgIMI5S2Nh6QifjxSKiu58Q2Bwn9s4Bqt2aNB
	 ln9rl+Hgv7ZTApIQTwu3rgddSuhLT0RVWuSQ6pWb6j3M78BF8rHWDCXK2+LWTcQb4u
	 kRcoAx94/KCKQ==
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
Subject: [PATCH 11/40] lib/crypto: arm64/aes: Move aes-neonbs-core.S into library
Date: Mon, 28 Dec 2026 14:21:14 -0800
Message-ID: <20261228222145.1157409-12-ebiggers@kernel.org>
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

Move aes-neonbs-core.S into lib/crypto/arm64/ (and thus into libaes) in
preparation for optimizing the AES mode library functions on arm64.

Declare and export the aesbs_* assembly functions so
arch/arm64/crypto/aes-neonbs-glue.c continues to work until each mode is
migrated.

To avoid a CONFIG_CFI link failure in intermediate commits when
CONFIG_CRYPTO_AES_ARM64_BS=n, guard the indirectly called functions (the
ones that use SYM_TYPED_FUNC_START) by
IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS).

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/crypto/Makefile                     |  2 +-
 arch/arm64/crypto/aes-neonbs-glue.c            | 18 ------------------
 include/crypto/aes.h                           | 14 ++++++++++++++
 lib/crypto/Makefile                            |  3 ++-
 .../crypto/arm64}/aes-neonbs-core.S            |  4 ++++
 lib/crypto/arm64/aes.h                         | 10 ++++++++++
 6 files changed, 31 insertions(+), 20 deletions(-)
 rename {arch/arm64/crypto => lib/crypto/arm64}/aes-neonbs-core.S (99%)

diff --git a/arch/arm64/crypto/Makefile b/arch/arm64/crypto/Makefile
index a169f9033401c..551dff414f59f 100644
--- a/arch/arm64/crypto/Makefile
+++ b/arch/arm64/crypto/Makefile
@@ -33,4 +33,4 @@ obj-$(CONFIG_CRYPTO_AES_ARM64_NEON_BLK) += aes-neon-blk.o
 aes-neon-blk-y := aes-glue-neon.o
 
 obj-$(CONFIG_CRYPTO_AES_ARM64_BS) += aes-neon-bs.o
-aes-neon-bs-y := aes-neonbs-core.o aes-neonbs-glue.o
+aes-neon-bs-y := aes-neonbs-glue.o
diff --git a/arch/arm64/crypto/aes-neonbs-glue.c b/arch/arm64/crypto/aes-neonbs-glue.c
index 20b2b23ffa1f2..74fe14cd858b2 100644
--- a/arch/arm64/crypto/aes-neonbs-glue.c
+++ b/arch/arm64/crypto/aes-neonbs-glue.c
@@ -25,24 +25,6 @@ MODULE_ALIAS_CRYPTO("cbc(aes)");
 MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
 
-asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
-
-asmlinkage void aesbs_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks);
-asmlinkage void aesbs_ecb_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks);
-
-asmlinkage void aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
-
-asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
-
-asmlinkage void aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
-asmlinkage void aesbs_xts_decrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int blocks, u8 iv[]);
-
 struct aesbs_ctx {
 	u8	rk[13 * (8 * AES_BLOCK_SIZE) + 32];
 	int	rounds;
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index caaee0bda9e43..0438ba3e1e6a2 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -250,6 +250,20 @@ asmlinkage void ce_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
 asmlinkage void ce_aes_mac_update(u8 const in[], u32 const rk[], int rounds,
 				  size_t blocks, u8 dg[], int enc_before,
 				  int enc_after);
+
+asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
+asmlinkage void aesbs_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks);
+asmlinkage void aesbs_ecb_decrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks);
+asmlinkage void aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks, u8 iv[]);
+asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks, u8 iv[]);
+asmlinkage void aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks, u8 iv[]);
+asmlinkage void aesbs_xts_decrypt(u8 out[], u8 const in[], u8 const rk[],
+				  int rounds, int blocks, u8 iv[]);
 #elif defined(CONFIG_PPC)
 void ppc_expand_key_128(u32 *key_enc, const u8 *key);
 void ppc_expand_key_192(u32 *key_enc, const u8 *key);
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index ccd702f58f3d6..8fadfcbe70ccc 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -61,7 +61,8 @@ libaes-$(CONFIG_ARM) += arm/aes-cipher-core.o
 libaes-$(CONFIG_ARM64) += arm64/aes-cipher-core.o \
 			  arm64/aes-ce-core.o \
 			  arm64/aes-ce.o \
-			  arm64/aes-neon.o
+			  arm64/aes-neon.o \
+			  arm64/aes-neonbs-core.o
 
 ifeq ($(CONFIG_PPC),y)
 ifeq ($(CONFIG_SPE),y)
diff --git a/arch/arm64/crypto/aes-neonbs-core.S b/lib/crypto/arm64/aes-neonbs-core.S
similarity index 99%
rename from arch/arm64/crypto/aes-neonbs-core.S
rename to lib/crypto/arm64/aes-neonbs-core.S
index 74c7db2d76101..9e2a95bb2a6ed 100644
--- a/arch/arm64/crypto/aes-neonbs-core.S
+++ b/lib/crypto/arm64/aes-neonbs-core.S
@@ -556,6 +556,7 @@ SYM_FUNC_START_LOCAL(aesbs_decrypt8)
 	ret
 SYM_FUNC_END(aesbs_decrypt8)
 
+#if IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
 	/*
 	 * aesbs_ecb_encrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
 	 *		     int blocks)
@@ -629,6 +630,7 @@ SYM_FUNC_END(aesbs_ecb_encrypt)
 SYM_TYPED_FUNC_START(aesbs_ecb_decrypt)
 	__ecb_crypt	aesbs_decrypt8, v0, v1, v6, v4, v2, v7, v3, v5
 SYM_FUNC_END(aesbs_ecb_decrypt)
+#endif /* CONFIG_CRYPTO_AES_ARM64_BS */
 
 	/*
 	 * aesbs_cbc_decrypt(u8 out[], u8 const in[], u8 const rk[], int rounds,
@@ -721,6 +723,7 @@ SYM_FUNC_START(aesbs_cbc_decrypt)
 	ret
 SYM_FUNC_END(aesbs_cbc_decrypt)
 
+#if IS_ENABLED(CONFIG_CRYPTO_AES_ARM64_BS)
 	.macro		next_tweak, out, in, const, tmp
 	sshr		\tmp\().2d,  \in\().2d,   #63
 	and		\tmp\().16b, \tmp\().16b, \const\().16b
@@ -807,6 +810,7 @@ SYM_FUNC_END(aesbs_xts_encrypt)
 SYM_TYPED_FUNC_START(aesbs_xts_decrypt)
 	__xts_crypt	aesbs_decrypt8, v0, v1, v6, v4, v2, v7, v3, v5
 SYM_FUNC_END(aesbs_xts_decrypt)
+#endif /* CONFIG_CRYPTO_AES_ARM64_BS */
 
 	.macro		next_ctr, v
 	mov		\v\().d[1], x8
diff --git a/lib/crypto/arm64/aes.h b/lib/crypto/arm64/aes.h
index b8efad0c9d0cc..086cd150fbe8c 100644
--- a/lib/crypto/arm64/aes.h
+++ b/lib/crypto/arm64/aes.h
@@ -154,6 +154,16 @@ EXPORT_SYMBOL_NS_GPL(ce_aes_xts_decrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_mac_update, "CRYPTO_INTERNAL");
 #endif
 
+#if IS_MODULE(CONFIG_CRYPTO_AES_ARM64_BS)
+EXPORT_SYMBOL_NS_GPL(aesbs_convert_key, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_ecb_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_ecb_decrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_cbc_decrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_ctr_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_xts_encrypt, "CRYPTO_INTERNAL");
+EXPORT_SYMBOL_NS_GPL(aesbs_xts_decrypt, "CRYPTO_INTERNAL");
+#endif
+
 static void aes_encrypt_arch(const struct aes_enckey *key,
 			     u8 out[AES_BLOCK_SIZE],
 			     const u8 in[AES_BLOCK_SIZE])
-- 
2.98.0


