Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB0E606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRODPLqf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrS06cjvz30DZ;
	Tue, 29 Dec 2026 09:22:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496544;
	cv=none; b=nyxBq/mlwE/Ifduczd5sg3sGEqmgH4oIUs9WCLLYTzRDbX3/KA0nioc0IZ9EiI1OBilb8wjLRMLQHbEQJbOUE96/KroZHrYu+5YbWi9I+/fUWNv8ghWokGpnUxdgs1Fy6bm7rzXNX20T74I+cCaw6hNMBeFs0YLSxmumIPBbb6CAmBQ5pTNKPgSP6jM69S4t6bQK9LqwutWkiC2Ce30HFGwceele2gO1tsXmkXaVXwmajQHRArP7wigm4be+LanhCUY840QRLFk47OA1xYJ+gHGE7i8w9LZw5JsNkih7nFjRFO8dw8u4ls60ydVzsprYX1jrsmg88qIi/UkIe9p3LA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496544; c=relaxed/relaxed;
	bh=EI8xtO76HzES0iidHBaOd/ahXGUkvigUJP0XP7YNnpw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Q5jmPk4HIQ9R61FeDbwd3YWAYCyQx0O2QbEV8+zttolfiWxFhlxSkWge8mso1ERBqFWRl/4NN3Rh47w0L1PcFLWAaHaAxMThO2YLTSy/jZFw9p/IqjAmgwtdsPeUwuMNYb7tneMcydIQHr1PHwV5hdEOqbriRd9AO10Cyeifej5rejWw5DETL2RhQYGjNX4W/mRT/O9FbrpAHbFpveXYmOvr5A2tQkIdNAO2CyfbN90KednMwqyjOK+O6ypvhS2bcVEjPR/zEAQPhm+Rmi18LI0x9bZuZiVBKzHU2IV0nJxxw/H3JZ59myova4jP3q7Ne2FL8W/nK9HsKpuszrDlKQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRODPLqf; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRODPLqf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRv6z1Kz30WF
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:19 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C602E60091;
	Mon, 28 Dec 2026 22:22:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21EEE1F000D9;
	Mon, 28 Dec 2026 22:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496537;
	bh=EI8xtO76HzES0iidHBaOd/ahXGUkvigUJP0XP7YNnpw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hRODPLqfuJLf99c3B4Jh8/WTSFz5LBotaiLq69M1hKEmMZssbfo0+iYI74zEZ2V+g
	 EtHL4RwkbK1wILWzxYF7ymKQrFx5dkFyxhf6yP+/i2TxgoejetiToJ0vQYq6cG/iht
	 CBgLLeGLzXbvzInmPU6IAEcGpqD/PWWOGfAQUu7BLuyIJLcdAgpJKSEafp/acpKl09
	 XsmP2qpdHhXTv8r8xPYzh9tDh9YA2urIT7gNcaK5TvdTI/Lx62tkXRVsE2X6SR4Py6
	 bc65P5sKNGyUiDqJ8X0wHDO964DniU7DZ050Vh7ivDKPGDvCWxLroT3AjoMR7u8LPj
	 7S0b7xO5VrubA==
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
Subject: [PATCH 08/40] crypto: arm64/aes-neonbs - Use 32-bit registers for 'int rounds'
Date: Mon, 28 Dec 2026 14:21:11 -0800
Message-ID: <20261228222145.1157409-9-ebiggers@kernel.org>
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
arguments are unspecified.  Use 32-bit registers when operating on
'int rounds' in aes-neonbs-core.S.

In practice, this bug was very unlikely to be hit with the existing
callers in aes-neonbs-glue.c.  On arm64, 32-bit loads and arithmetic
instructions zero the upper 32 bits of the destination register.
'rounds' is always a small positive 32-bit integer, never narrowed from
a 64-bit value, and has no adjacent struct field to coalesce into a
64-bit load.  Still, the assembly should comply with the ABI.

'blocks' has the same bug.  Later commits will fix that separately.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/crypto/aes-neonbs-core.S | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/crypto/aes-neonbs-core.S b/arch/arm64/crypto/aes-neonbs-core.S
index ba1f981a5464d..74c7db2d76101 100644
--- a/arch/arm64/crypto/aes-neonbs-core.S
+++ b/arch/arm64/crypto/aes-neonbs-core.S
@@ -20,7 +20,7 @@
 
 	.text
 
-	rounds		.req	x11
+	rounds		.req	w11
 	bskey		.req	x12
 
 	.macro		in_bs_ch, b0, b1, b2, b3, b4, b5, b6, b7
@@ -395,7 +395,7 @@ SYM_FUNC_START(aesbs_convert_key)
 	movi		v15.16b, #0x80
 	ldr		q16, M0
 
-	sub		x2, x2, #1
+	sub		w2, w2, #1
 	str		q7, [x0], #16		// save round 0 key
 
 .Lkey_loop:
@@ -415,7 +415,7 @@ SYM_FUNC_START(aesbs_convert_key)
 	not		v5.16b, v5.16b
 	not		v6.16b, v6.16b
 
-	subs		x2, x2, #1
+	subs		w2, w2, #1
 	stp		q0, q1, [x0], #128
 	stp		q2, q3, [x0, #-96]
 	stp		q4, q5, [x0, #-64]
@@ -493,7 +493,7 @@ SYM_FUNC_END(aesbs_encrypt8)
 
 	.align		4
 SYM_FUNC_START_LOCAL(aesbs_decrypt8)
-	lsl		x9, rounds, #7
+	lsl		w9, rounds, #7
 	add		bskey, bskey, x9
 
 	ldr		q9, [bskey, #-112]!		// round 0 key
@@ -568,7 +568,7 @@ SYM_FUNC_END(aesbs_decrypt8)
 	mov		x19, x0
 	mov		x20, x1
 	mov		x21, x2
-	mov		x22, x3
+	mov		w22, w3
 	mov		x23, x4
 
 99:	mov		x5, #1
@@ -594,7 +594,7 @@ SYM_FUNC_END(aesbs_decrypt8)
 	ld1		{v7.16b}, [x20], #16
 
 0:	mov		bskey, x21
-	mov		rounds, x22
+	mov		rounds, w22
 	bl		\do8
 
 	st1		{\o0\().16b}, [x19], #16
@@ -641,7 +641,7 @@ SYM_FUNC_START(aesbs_cbc_decrypt)
 	mov		x19, x0
 	mov		x20, x1
 	mov		x21, x2
-	mov		x22, x3
+	mov		w22, w3
 	mov		x23, x4
 	mov		x24, x5
 
@@ -675,7 +675,7 @@ SYM_FUNC_START(aesbs_cbc_decrypt)
 	ld1		{v7.16b}, [x20]
 
 0:	mov		bskey, x21
-	mov		rounds, x22
+	mov		rounds, w22
 	bl		aesbs_decrypt8
 
 	ld1		{v24.16b}, [x24]		// load IV
@@ -764,7 +764,7 @@ SYM_FUNC_START_LOCAL(__xts_crypt8)
 	stp		q16, q17, [x6]
 
 	mov		bskey, x2
-	mov		rounds, x3
+	mov		rounds, w3
 	br		x16
 SYM_FUNC_END(__xts_crypt8)
 
@@ -838,7 +838,7 @@ SYM_FUNC_START(aesbs_ctr_encrypt)
 	next_ctr	v7
 
 	mov		bskey, x2
-	mov		rounds, x3
+	mov		rounds, w3
 	bl		aesbs_encrypt8
 
 	ld1		{ v8.16b-v11.16b}, [x1], #64
-- 
2.98.0


