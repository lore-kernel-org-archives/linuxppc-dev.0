Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C67606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHs/x3bD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSV3lHjz3cH0;
	Tue, 29 Dec 2026 09:22:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496570;
	cv=none; b=XnhwKA4CS8ORayrANjOiTyItMAT3uWU/kFao6XqrD9bLkwYajKtNdtzsuedr9/ar8TiyeS89B0NgWKHbIHfiqwVCbcSZV5g+NUYm9e6hyVMQ4EvIf/Resukq+GFpCGQ1+YTOGn64UKV7oCquNpMCyi0pzL/CiVH8sd3kKabMBnszGliKzFk2runMQfZrXJecozgcN972IpXmHJnTXUm1ZIak6oGdXwlUHUmvr6JviA/ha7uevlGjQSm3SebaHUvsh0bIFrJZK2ymbthxuVbLklvCe71LpfphfhKbzd9xSrvMpQmnA4QhWLQQCcbd6Lw6us/yV/EN23az4/b8Zrn9MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496570; c=relaxed/relaxed;
	bh=RtzWTy2tNtfpXhSB3GPpKjFPTa6n5LuNHOQu1rOq04s=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Vs0fah5GodRJyJpgdih61ngHLhXo7fEcPWT3w03ZGOsSawxdgH6flPiwoUoCie2HA09CrueBW9NpKxpCXDd3v7V+Rxy/94mmlN8/H3MPp3kmcx2xb5cSNjokY2ZzEuQJZn0fJtMLQvk0ljThrAZY2sjqg/Pi5iQB8xBq2YtBDRU4LTyNWmRB0COWdpQUNQ26ca3BQhc5I0tmckIyxyV5hZ1JwaMXGJSGhY6OlOJnsM41W/mhXOik5QPu9J9m6+RVKGxyuyEx9NbkCMoGiyFdDMA02FEzoSguezoOyYEbNcYY4/wB2BOdFxYdqq9BNuoxrFyoScFgSmumXvblb9tjxg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHs/x3bD; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHs/x3bD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrS80wZYz2yng
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:31 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F3A2A41B6E;
	Mon, 28 Dec 2026 22:22:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BE871F000DE;
	Mon, 28 Dec 2026 22:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496549;
	bh=RtzWTy2tNtfpXhSB3GPpKjFPTa6n5LuNHOQu1rOq04s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jHs/x3bDH1yxMSxEbuhmEPodLGjqSPnZjwBw2FxZ6XBv9E82cSqQrEd8O93MW4rCT
	 qY+nEnIZDdBgN1LcVP5vUvvqNGaTbjt4hLy56gGtF6rmbQumfLHgR3RQZG07lZmSMy
	 9b+z56W3mp6ZOfbWQtN3hsHVj+Rxpzob72hbWLK2wxt+Uu7lUReHeReA6boKHxL9df
	 MGJc9e2wCM5+G5JtAlV/kc4qNig3ELFDdXgKStYIqE6PY691zHbG+sAE0E48oww/Ne
	 S8U2aKFaHldBlHK3OFnV/B/6oYTQsCGPMjBllna6TRlmyFQLy6nqsR3hevvUzwcvdL
	 oy46Po/IDM5zQ==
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
Subject: [PATCH 32/40] lib/crypto: powerpc/aes: Split SPE code into aes-spe.h
Date: Mon, 28 Dec 2026 14:21:35 -0800
Message-ID: <20261228222145.1157409-33-ebiggers@kernel.org>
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

lib/crypto/powerpc/aes.h contains two independent sections:

1. Optimized functions for 32-bit e500 embedded processors with the
   Signal Processing Engine (SPE).  This is legacy / niche code.

2. Optimized functions for 64-bit POWER8 and higher CPUs.  This is the
   code used on modern PowerPC processors.

Move the SPE functions into their own sub-header so that they don't
clutter up aes.h.  No functional change.

Move Markus's copyright to the new file but not IBM's, matching the
original aes-spe-glue.c.  They had both ended up in aes.h only because I
had made it include both implementations earlier.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/powerpc/aes-spe.h | 69 ++++++++++++++++++++++++++++++++++
 lib/crypto/powerpc/aes.h     | 72 ++----------------------------------
 2 files changed, 73 insertions(+), 68 deletions(-)
 create mode 100644 lib/crypto/powerpc/aes-spe.h

diff --git a/lib/crypto/powerpc/aes-spe.h b/lib/crypto/powerpc/aes-spe.h
new file mode 100644
index 0000000000000..48cd32ca4bd1f
--- /dev/null
+++ b/lib/crypto/powerpc/aes-spe.h
@@ -0,0 +1,69 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2015 Markus Stockhausen <stockhausen@collogia.de>
+ * Copyright 2026 Google LLC
+ */
+#include <asm/switch_to.h>
+#include <linux/preempt.h>
+
+EXPORT_SYMBOL_GPL(ppc_expand_key_128);
+EXPORT_SYMBOL_GPL(ppc_expand_key_192);
+EXPORT_SYMBOL_GPL(ppc_expand_key_256);
+EXPORT_SYMBOL_GPL(ppc_generate_decrypt_key);
+EXPORT_SYMBOL_GPL(ppc_encrypt_ecb);
+EXPORT_SYMBOL_GPL(ppc_decrypt_ecb);
+EXPORT_SYMBOL_GPL(ppc_encrypt_cbc);
+EXPORT_SYMBOL_GPL(ppc_decrypt_cbc);
+EXPORT_SYMBOL_GPL(ppc_crypt_ctr);
+EXPORT_SYMBOL_GPL(ppc_encrypt_xts);
+EXPORT_SYMBOL_GPL(ppc_decrypt_xts);
+
+void ppc_encrypt_aes(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds);
+void ppc_decrypt_aes(u8 *out, const u8 *in, const u32 *key_dec, u32 rounds);
+
+static void spe_begin(void)
+{
+	/* disable preemption and save user's SPE registers if required */
+	preempt_disable();
+	enable_kernel_spe();
+}
+
+static void spe_end(void)
+{
+	disable_kernel_spe();
+	/* reenable preemption */
+	preempt_enable();
+}
+
+static void aes_preparekey_arch(union aes_enckey_arch *k,
+				union aes_invkey_arch *inv_k, const u8 *in_key,
+				int key_len, int nrounds)
+{
+	if (key_len == AES_KEYSIZE_128)
+		ppc_expand_key_128(k->spe_enc_key, in_key);
+	else if (key_len == AES_KEYSIZE_192)
+		ppc_expand_key_192(k->spe_enc_key, in_key);
+	else
+		ppc_expand_key_256(k->spe_enc_key, in_key);
+
+	if (inv_k)
+		ppc_generate_decrypt_key(inv_k->spe_dec_key, k->spe_enc_key,
+					 key_len);
+}
+
+static void aes_encrypt_arch(const struct aes_enckey *key,
+			     u8 out[AES_BLOCK_SIZE],
+			     const u8 in[AES_BLOCK_SIZE])
+{
+	spe_begin();
+	ppc_encrypt_aes(out, in, key->k.spe_enc_key, key->nrounds / 2 - 1);
+	spe_end();
+}
+
+static void aes_decrypt_arch(const struct aes_key *key, u8 out[AES_BLOCK_SIZE],
+			     const u8 in[AES_BLOCK_SIZE])
+{
+	spe_begin();
+	ppc_decrypt_aes(out, in, key->inv_k.spe_dec_key, key->nrounds / 2 - 1);
+	spe_end();
+}
diff --git a/lib/crypto/powerpc/aes.h b/lib/crypto/powerpc/aes.h
index 5a36b637e6b96..1e625d4391cb7 100644
--- a/lib/crypto/powerpc/aes.h
+++ b/lib/crypto/powerpc/aes.h
@@ -1,9 +1,12 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * Copyright (c) 2015 Markus Stockhausen <stockhausen@collogia.de>
  * Copyright (C) 2015 International Business Machines Inc.
  * Copyright 2026 Google LLC
  */
+#ifdef CONFIG_SPE
+#include "aes-spe.h"
+#else /* CONFIG_SPE */
+
 #include <asm/simd.h>
 #include <asm/switch_to.h>
 #include <linux/cpufeature.h>
@@ -11,73 +14,6 @@
 #include <linux/preempt.h>
 #include <linux/uaccess.h>
 
-#ifdef CONFIG_SPE
-
-EXPORT_SYMBOL_GPL(ppc_expand_key_128);
-EXPORT_SYMBOL_GPL(ppc_expand_key_192);
-EXPORT_SYMBOL_GPL(ppc_expand_key_256);
-EXPORT_SYMBOL_GPL(ppc_generate_decrypt_key);
-EXPORT_SYMBOL_GPL(ppc_encrypt_ecb);
-EXPORT_SYMBOL_GPL(ppc_decrypt_ecb);
-EXPORT_SYMBOL_GPL(ppc_encrypt_cbc);
-EXPORT_SYMBOL_GPL(ppc_decrypt_cbc);
-EXPORT_SYMBOL_GPL(ppc_crypt_ctr);
-EXPORT_SYMBOL_GPL(ppc_encrypt_xts);
-EXPORT_SYMBOL_GPL(ppc_decrypt_xts);
-
-void ppc_encrypt_aes(u8 *out, const u8 *in, const u32 *key_enc, u32 rounds);
-void ppc_decrypt_aes(u8 *out, const u8 *in, const u32 *key_dec, u32 rounds);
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
-static void aes_preparekey_arch(union aes_enckey_arch *k,
-				union aes_invkey_arch *inv_k,
-				const u8 *in_key, int key_len, int nrounds)
-{
-	if (key_len == AES_KEYSIZE_128)
-		ppc_expand_key_128(k->spe_enc_key, in_key);
-	else if (key_len == AES_KEYSIZE_192)
-		ppc_expand_key_192(k->spe_enc_key, in_key);
-	else
-		ppc_expand_key_256(k->spe_enc_key, in_key);
-
-	if (inv_k)
-		ppc_generate_decrypt_key(inv_k->spe_dec_key, k->spe_enc_key,
-					 key_len);
-}
-
-static void aes_encrypt_arch(const struct aes_enckey *key,
-			     u8 out[AES_BLOCK_SIZE],
-			     const u8 in[AES_BLOCK_SIZE])
-{
-	spe_begin();
-	ppc_encrypt_aes(out, in, key->k.spe_enc_key, key->nrounds / 2 - 1);
-	spe_end();
-}
-
-static void aes_decrypt_arch(const struct aes_key *key,
-			     u8 out[AES_BLOCK_SIZE],
-			     const u8 in[AES_BLOCK_SIZE])
-{
-	spe_begin();
-	ppc_decrypt_aes(out, in, key->inv_k.spe_dec_key, key->nrounds / 2 - 1);
-	spe_end();
-}
-
-#else /* CONFIG_SPE */
-
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_vec_crypto);
 
 EXPORT_SYMBOL_GPL(aes_p8_set_encrypt_key);
-- 
2.98.0


