Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1EF606A683
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpfsYmR/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrRs4hXgz2yjm;
	Tue, 29 Dec 2026 09:22:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496537;
	cv=none; b=i7SxsJx6jfZa52lhxZLKaIaN1hVHKmg70dOWkPsw9KCiwbIERMNz9UyiV/VfAzwB5+IaT578juCSzY1rlH3TQ99q8tnSy1V+WRAtophsbhUlP0kXoAguoXa1YWZNuVtOkm60dYGc+LO/ffpTneiaeGOG3tbOrZdAmoDk5BqbrQYv7BUECmGULg+2UGjO/FrDe8Taj3eie8tROJn/7MwGqH/4hGsPHbAq2I7wjEiDAEgvytmeCU6hmszfZHKPTKQTOY23fQt9sXmgSnqSNQyvveoopFdRuUMMdIW5PrqBbjWkLfrRSxw74HKCeqMWhQx9o0mqqsFZNzVdqkcqn1/kkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496537; c=relaxed/relaxed;
	bh=SaCskmUeuM+3PPMx+qGMVG5dMWe1OFwsyOQ6wv/hWFk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VWL217SKvIC8mbG9/jA27/R1ofVSUvto2/TvUHJvgA1u5dcGFgXqNqVo1TT1yyMkag+EhNX1mJFsUdqrU1RhCgGjtv1FWATrV7Q8MRyoTJn0EUEpf53lC9Ymsx6+Xa5ISqyt+sin3Z67h4YoBBeWC+QkVQAVHilK9x4aw1oyyJbsO1+3GFxbi/uKXsFXP+Iya0njW0n1XE6OXnuvvqHdLHap9vpIjbGKY6fxruJ22fsfJqARvZ3jGuxRjmi0sU8dBoBNnBsaBpUa9mzzeU0JHu8yN/7qEfkfmqXXv+Tj+6Gu/X0UNqZQn3Zuxaz8EYQf/SSjS/3Lp341zYc7kFlvtA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpfsYmR/; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpfsYmR/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrRr0zLYz2ygm
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E127243F0D;
	Mon, 28 Dec 2026 22:22:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639C71F000DB;
	Mon, 28 Dec 2026 22:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496533;
	bh=SaCskmUeuM+3PPMx+qGMVG5dMWe1OFwsyOQ6wv/hWFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NpfsYmR/umaTYRiPaNjxtmJb3wry5aZ5qaHLVZh7S4REu+kcDOmWM+0LA+WPckE8c
	 eRTKeAluqmqzykP/6KAjqRn8jV+c1ZH5ZR29fAUxdFojs5Z7iJdy/1qHJKxDEZFXNe
	 44/xzXYGN9dZcdk8+OT9chRie9ercW0+YWGVbrU+5B2f1Y4DNXhouE8EPDHRJwvd/+
	 6bnZpLTKyissLK3Ur0AFQxBBc3D9Kp5bJK4BqcReeDV5Urm1fYXsjwmO4RsADfg6Sy
	 5v3DILuUXq4yGmvtq0OgPQEaNNACKzsrzSwHcADPr8Davi/bjRee6XO7as1ACuTkxZ
	 D9VGvbIlm1s5g==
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
Subject: [PATCH 01/40] crypto: aes - Prioritize library modes over template instances
Date: Mon, 28 Dec 2026 14:21:04 -0800
Message-ID: <20261228222145.1157409-2-ebiggers@kernel.org>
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

The "*-aes-lib" crypto_skcipher and crypto_aead algorithms directly
implement various AES modes without using the corresponding template.
Currently, several of these algorithms have the same priority as the
underlying algorithms (or in some cases, even lower).  This specifically
affects: "cts", "xts", "gcm", "rfc4106", and "ccm".

This makes them tie (or lose to) the template instances if those get
instantiated too.  That's undesirable since it can make the less
efficient template instances be used instead of the proper direct
implementation of the modes.

Of course, normally the existence of the direct implementations blocks
the templates from being instantiated.  However, it's still possible for
it to happen, e.g. via a user requesting "xts(ecb-aes-lib)".

Fix this by bumping up the priorities of the direct algorithm
implementations to be above that of the underlying algorithms.

Fixes: 20df21a482aa ("crypto: aes - Add CBC and CBC-CTS support using library")
Fixes: 94efa0c9fb36 ("crypto: aes - Add XTS support using library")
Fixes: 8ca62072faa1 ("crypto: aes - Add GCM support using library")
Fixes: f70ad727d1d6 ("crypto: aes - Add CCM support using library")
Cc: stable@vger.kernel.org
Acked-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/aes.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/crypto/aes.c b/crypto/aes.c
index 2d884ff8c6945..71f4bf9f31c79 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -672,9 +672,10 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "cts(cbc(aes))",
 		.base.cra_driver_name = "cts-cbc-aes-lib",
+		/* 10 above cts(cbc-aes-lib) */
 		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -726,9 +727,10 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "xts(aes)",
 		.base.cra_driver_name = "xts-aes-lib",
+		/* 10 above xts(ecb-aes-lib) */
 		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_xts_key),
 		.base.cra_module = THIS_MODULE,
@@ -1209,7 +1211,10 @@ static struct aead_alg aead_algs[] = {
 	{
 		.base.cra_name = "gcm(aes)",
 		.base.cra_driver_name = "gcm-aes-lib",
-		.base.cra_priority = IS_ENABLED(CONFIG_X86) ? 500 : 110,
+		/* 10 above gcm_base(ctr-aes-lib,ghash-lib) */
+		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_SPARC) ||
+				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_gcm_key),
 		.base.cra_module = THIS_MODULE,
@@ -1224,7 +1229,10 @@ static struct aead_alg aead_algs[] = {
 	{
 		.base.cra_name = "rfc4106(gcm(aes))",
 		.base.cra_driver_name = "rfc4106-gcm-aes-lib",
-		.base.cra_priority = IS_ENABLED(CONFIG_X86) ? 500 : 110,
+		/* 10 above rfc4106(gcm-aes-lib) */
+		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_SPARC) ||
+				      IS_ENABLED(CONFIG_X86)) ? 520 : 130,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_rfc4106_key),
 		.base.cra_module = THIS_MODULE,
@@ -1251,7 +1259,13 @@ static struct aead_alg aead_algs[] = {
 	{
 		.base.cra_name = "ccm(aes)",
 		.base.cra_driver_name = "ccm-aes-lib",
-		.base.cra_priority = 110,
+		/*
+		 * 10 above ccm_base(ctr-aes-lib,cbcmac-aes-lib), which averages
+		 * ctr-aes-lib (500 or 110) and cbcmac-aes-lib (300).
+		 */
+		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_SPARC) ||
+				      IS_ENABLED(CONFIG_X86)) ? 410 : 215,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_ccm_key),
 		.base.cra_module = THIS_MODULE,
-- 
2.98.0


