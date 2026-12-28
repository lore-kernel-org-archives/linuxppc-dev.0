Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE88C606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWY4uT3w
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrS16DsYz3bkG;
	Tue, 29 Dec 2026 09:22:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496545;
	cv=none; b=E1FuQwquSm1QyaE7x3egWZxLVJIAU0bHB2IZJseTLA2MqeRyg5zUcMhtjl1Hg0CmiKGACdwrlGhAxFAvJzjIUKTHVxLnCShehoU8+foo/Uprrlldjxf1rCN2urDqsqMo4uZnv43NLmQimtjpDvPbW7y97+S6JJgLvC8A9mc0f39u4kdJC3ciitArmsobxTljxO+ecpLsOg8oK7l7Cp6AisghXvIBG4zh6adZzn/kFZ0sledZaBjrv2p3DFPc+GpTw5tAJ+zID6v0LwemmMr00ElLvEdOHkmudRIglkxx9OZ4zGNZKS59k07YKUtizzoB3V2JLbpj2XZnmzXzdfJTjg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496545; c=relaxed/relaxed;
	bh=BDJHGAirZlaCap8N9dBecfS4tz+BKcFOonCqDPvISR4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=PRvmdlWzofgMq2Kfuoncl7ZKrrFc1CIHMxdGQr3rELCI9hwngWy7p90ACnckBUuj2G7issZB2z6bzPIUMngvwqZFM0+4NcrJQPZ6fCpJiI0dIIHVjkXgpoDHfEScBBHt5ZJoxj9nOPlfz1tz3mRnXhJq2zGBP97uf9rJqvtu/zzcsDyIFnESO658wtiR2NPYt/5C85uCNn3UtFukZO2ooQtaPVW1YFedaBVOCSaKgfI3dsu0Kr0DvIhFB4vdwicHJzTSKcyziofpB8lCpmyZ2jsfTicZFEzdBVfzhDX9+UuONMDDFRJYvf7wFyKRLOzj9+NNUlzSEOvJ9VTwadDXJg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWY4uT3w; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWY4uT3w;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRw3bqWz30hp
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:20 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 30F1C611DD;
	Mon, 28 Dec 2026 22:22:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7A91F000DA;
	Mon, 28 Dec 2026 22:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496538;
	bh=BDJHGAirZlaCap8N9dBecfS4tz+BKcFOonCqDPvISR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PWY4uT3wt8hUWv7L1tigaSR3pB9s+xExKx4c/iOCnYlrBVUAjoFjTC65vzHBnfOmD
	 jBmAT0QysWXJF+DcVwZ6h0Sox4gSco01ivjvgXXPYpstZWoaHC+ebt2EFerzThO1BK
	 B/yMnrOZlAClb6IrDjn9nJDxmsvLHGm10V80IrkS75F88N3f5cAwfJRRiRfyF6sv4U
	 L1EMwef7gBV0yRR0pdnkwI9m0mS+fmXsEVtqWTlw2j7P+5fVo+mYy1B5vxNvroyBtg
	 fy/s93OYTP72SQtK9Ut2Bs2pS4WR8W8HO7SDRhDPP5mL6ScVz1k1mF/x9DIz4RkVGv
	 SQrTjaBGu0gwg==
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
Subject: [PATCH 09/40] crypto: arm64/ghash-ce - Use 32-bit register for 'int rounds'
Date: Mon, 28 Dec 2026 14:21:12 -0800
Message-ID: <20261228222145.1157409-10-ebiggers@kernel.org>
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

Per AAPCS64, the upper 32 bits of registers holding 32-bit integer
arguments are unspecified.  Zero-extend 'int rounds' in load_round_keys
rather than relying on the upper 32 bits of x7 being zero, and use w7
consistently in enc_block and pmull_gcm_enc_4x.

In practice, this bug was very unlikely to be hit with the existing
callers in ghash-ce-glue.c.  On arm64, 32-bit loads zero the upper 32
bits of the destination register.  'rounds' is always loaded directly
from the u32 field ctx->aes_key.nrounds, with no adjacent field accessed
that a compiler might coalesce into a 64-bit load.  Still, the assembly
should comply with the ABI.

'bytes' has the same bug.  A later commit will fix that separately.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/crypto/ghash-ce-core.S | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/crypto/ghash-ce-core.S b/arch/arm64/crypto/ghash-ce-core.S
index ba350d57fc766..68b2de8009e75 100644
--- a/arch/arm64/crypto/ghash-ce-core.S
+++ b/arch/arm64/crypto/ghash-ce-core.S
@@ -203,7 +203,7 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	add		\tmp, \rk, #64
 	ld1		{K0.4s-K3.4s}, [\rk]
 	ld1		{K4.4s-K5.4s}, [\tmp]
-	add		\tmp, \rk, \rounds, lsl #4
+	add		\tmp, \rk, \rounds, uxtw #4
 	sub		\tmp, \tmp, #32
 	ld1		{KK.4s-KM.4s}, [\tmp]
 	.endm
@@ -254,7 +254,7 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	.macro		pmull_gcm_do_crypt, enc
 	frame_push	1
 
-	load_round_keys	x7, x6, x8
+	load_round_keys	w7, x6, x8
 
 	ld1		{SHASH.2d}, [x3], #16
 	ld1		{HH.2d-HH4.2d}, [x3]
@@ -354,7 +354,7 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	ld1		{KS0.16b}, [x5]
 	mov		KS0.s[3], w11
 
-	enc_block	KS0, x7, x6, x12
+	enc_block	KS0, w7, x6, x12
 
 	ext		XL.16b, XL.16b, XL.16b, #8
 	rev64		XL.16b, XL.16b
@@ -538,7 +538,7 @@ SYM_FUNC_START_LOCAL(pmull_gcm_enc_4x)
 	enc_qround	KS0, KS1, KS2, KS3, \key
 	.endr
 
-	tbnz		x7, #2, .Lnot128
+	tbnz		w7, #2, .Lnot128
 	.subsection	1
 .Lnot128:
 	ld1		{K8.4s-K9.4s}, [x10], #32
@@ -549,7 +549,7 @@ SYM_FUNC_START_LOCAL(pmull_gcm_enc_4x)
 	.irp		key, K8, K9
 	enc_qround	KS0, KS1, KS2, KS3, \key
 	.endr
-	tbz		x7, #1, .Lout192
+	tbz		w7, #1, .Lout192
 	b		.Lout256
 	.previous
 
-- 
2.98.0


