Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F06606A693
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6Bs2W3G
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrRv1cNNz30MY;
	Tue, 29 Dec 2026 09:22:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496538;
	cv=none; b=mDpHKYPyo9C0tjtSOH5uMW0XZFD5qO9nOu0uSX+/kam82ejfnRMQVgDKuUxmCnKms61KCPRX+whEd0vNzWeGaS0EY+lxpw3Z2YrkAk0Pjh/WxYiG9iu/OovpVWxqnPzVg0miMH/Nxa5oP2qFMlTb6STqwX0m4UhShYBfpujz0RT4916M8Bwd493NLxzd6O2jAbXfPdv6+M7T6ERULamvj4w4CrahWRkYIXbScReG0v57L8FntY3PXyI81GgUv569MXlwB3tROoOgZ2S5lLhMmC+slW2kcbBvUMvCvyI/XduyFUliuRbomGTKMRQbHejmFZRl9/MbXRlE3W1nh7T32Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496538; c=relaxed/relaxed;
	bh=0yeuT+2/OecwWkrd/ku+HsvdYCuEV/PkaiNt78Ll/UU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=H3zU0F8GfJsao1/FhKnxXKo/ye/05v78p8x0qRmwisUEBjc/lseUOZmQBp46m48kfJ/Fsa/CXXLUGVAJW/8O1YMBCQ+Ig1b1B/hd4rjC5WfZ774iCl8pdc1ZmSjUp3UkH/lnphOqrklKhHvBhTGF3S9BorT6PY7fhepbHvJQRw6zebB+Hs5P190Tf60IKKuHRTOIFq9E0vxiNghXxAOaEkC5Fiju6t5PFE+1rzJil2IWzcLV0CWOLtO/p7+V+ssS3zpADe6WhrFIr9B3lDRkyQV0SnLDhZNCrwJWLKZbxp/2NALYRAzFX1EQtRbqq9QIogppyfojRspSnvSgnFa1HQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6Bs2W3G; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6Bs2W3G;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRs1yh9z2yhY
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:17 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 71FDB40670;
	Mon, 28 Dec 2026 22:22:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82F51F000D9;
	Mon, 28 Dec 2026 22:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496534;
	bh=0yeuT+2/OecwWkrd/ku+HsvdYCuEV/PkaiNt78Ll/UU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y6Bs2W3GscXM1kpX0rO8PSGoJAG1IoAH8FXTMjICMENHkAUAdW6rKoW9bTDGIHCl2
	 TMhAhHORtYuxMtzJoC+lnIPc/+WTh0DGhc285hR1AcGsAmuYuUxDyJxrsGd+Zs3BmH
	 GKEFE5H155zEsKizkoC6GVo4ateJxm97/2eNSIkLmOnvOYNjTLNQbNIjdj1GTSo9Xc
	 xk5dakob2yaKRcf8/vMq2sBkvJ3C48Ks15QikO02OwAYnq4I283G9vM1zcF2BP/9wz
	 EWls0sHckQ/2cblbnWrN1aIAw3mPujR3qioxe/OS0ro+qMlCBlsEQ6TRf3csGczHx/
	 TrS6fa32ENbIA==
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
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 02/40] crypto: arm/ghash-ce - Disable on big-endian kernels
Date: Mon, 28 Dec 2026 14:21:05 -0800
Message-ID: <20261228222145.1157409-3-ebiggers@kernel.org>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arch/arm/crypto/ghash-ce-core.S has two big-endian bugs:

- gcm_aes_setkey() expands the AES round keys as CPU-endian u32 words,
  whereas aes_encrypt loads them using vld1.8 rather than vld1.32.  On
  big-endian kernels this loads each round key word with its bytes
  reversed and produces wrong AES-GCM output.

- ghash_update loads the optional head block using vld1.64 rather than
  vld1.8 before unconditionally running vrev64.8 on it.  On big-endian
  kernels, the two byte-swaps cancel out and produce wrong GHASH output
  whenever a head block is passed.  This affects split AAD in AES-GCM,
  and in older kernels it also affects standalone GHASH.

For stable backports, just disable CRYPTO_GHASH_ARM_CE on big-endian
kernels so that a working implementation is used instead.  A later
commit migrating this code into lib/crypto/ will fix this to be
endian-independent.

Fixes: b575b5a1e625 ("ARM: 9286/1: crypto: Implement fused AES-CTR/GHASH version of GCM")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm/crypto/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/crypto/Kconfig b/arch/arm/crypto/Kconfig
index f884b8b2fd933..b3819016b8b45 100644
--- a/arch/arm/crypto/Kconfig
+++ b/arch/arm/crypto/Kconfig
@@ -4,7 +4,7 @@ menu "Accelerated Cryptographic Algorithms for CPU (arm)"
 
 config CRYPTO_GHASH_ARM_CE
 	tristate "AEAD cipher: AES in GCM mode (ARMv8 Crypto Extensions)"
-	depends on KERNEL_MODE_NEON
+	depends on KERNEL_MODE_NEON && !CPU_BIG_ENDIAN
 	select CRYPTO_AEAD
 	select CRYPTO_LIB_AES
 	select CRYPTO_LIB_GF128MUL
-- 
2.98.0


