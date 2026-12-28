Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD035606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ78tLCM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSg2BxKz3cYX;
	Tue, 29 Dec 2026 09:22:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496579;
	cv=none; b=NRinhXdOgJurdzVphTzzKDskBknR46cSyz/++TRy0obrKb3HeL/Ny5cEQqRqLX7C3ss42rFCYnQyfylkiqal02q8F4h3PdivI0LlNQexfvPfsZbbAlVJSUxm/Z3pNKxF0d5bORt8grSgFL7StxBuitgBtpMk4ilfvXnEeQ/yL8Nno2hgcuE7IN/BvihnMCKMviiAv8JMjoVbg58EDonrl3vyAMcduNfVi7nR0Fi1G6Zz9hX3eCTeR1kLlTGi1nes1767MAWd+HruDowExw9Uzt0hL/dJvDGusq3Ll+0HNfl8Iqo4zjWVzLcfRCawiluEJ8TSVvawng6eLXrAHnFHgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496579; c=relaxed/relaxed;
	bh=1kaPhml4xyD/Y+bhOuVrSceA7s439kCdKYM7nTNXmzg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=b65CJ6CmQQsWz0lmezfG5FkVcj0YiAfmfoFbhjwmPu9S6fNu2hiBuVWZMnHARk6nT3/F5XX6jK9wl69WaheBV4LpKYjl+Cjl+RdLAeYKMza/bX1nc8lZM0wRcOiYvHxpqalN+ferdQPUqaIXk7IvtFGWUouf30bd7lujfsxj7laBTl2Y70/AtnOxUgtWOFQo7gcbvuX3wuOpEsFbqrSFVDjfwoVwfTrL3iRbyPGqo4tTJT3OSReN7z+3v+A/+aHcbM5zZ9zZIZH8b1F434os6STjUaKjOoA3QC2aMEzUpRqIlNG1EIfnniYItHEXHHZ3+t/VPx+uRr+dA2d52FWmjQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ78tLCM; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ78tLCM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrSQ1XVvz3c9l
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:46 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 51BCD612E0;
	Mon, 28 Dec 2026 22:22:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26F71F000DA;
	Mon, 28 Dec 2026 22:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496554;
	bh=1kaPhml4xyD/Y+bhOuVrSceA7s439kCdKYM7nTNXmzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iZ78tLCMfFO+uQCOQRLSo5YoAHvj5g+vRM1ZEWJzaLZhZKaAQp7VSntw9C9CHTIpq
	 EmfMLmrBJYauQ6pYUC2G8hCpmvc2QqzlL5dTJBPWnfT62ArifEWiGBfsPLaU1tnYxZ
	 SRzEJvkcMP7HlL/G2/ZlhfwDBUQhhzUfO8VycDQuA4Fy8Zygnzqvz/z0kfivKeVr3E
	 MInFkJMyDJAvji10idWJE6atszlQOve12fM0Ost3rkuAl7Np5lOg64dpCeA1kDHuAE
	 ER9LwgCfwL4r6U8N/GGSWegz8gW7X4i55eLu0jBlgSaM5g+yw2IlOfb6KCT5rUpfJ4
	 wWC9ZzvO/NTwg==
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
Subject: [PATCH 40/40] crypto: aes - Drop obsolete per-architecture priority adjustments
Date: Mon, 28 Dec 2026 14:21:43 -0800
Message-ID: <20261228222145.1157409-41-ebiggers@kernel.org>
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

Now that all architecture-optimized implementations of AES modes have
been migrated into lib/crypto/, there's no longer any need for *-aes-lib
algorithms to artificially lower their cra_priority on certain
architectures to prevent masking the algorithms in arch/*/crypto/.

Therefore, drop the IS_ENABLED() conditions and just use fixed
priorities like what the hash algorithms do.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/aes.c | 69 ++++++++--------------------------------------------
 1 file changed, 10 insertions(+), 59 deletions(-)

diff --git a/crypto/aes.c b/crypto/aes.c
index 5d45de5fa3389..5f61abe7bd2c1 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -631,13 +631,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "ecb(aes)",
 		.base.cra_driver_name = "ecb-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_priority = 500,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -652,13 +646,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "cbc(aes)",
 		.base.cra_driver_name = "cbc-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_priority = 500,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -675,13 +663,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_name = "cts(cbc(aes))",
 		.base.cra_driver_name = "cts-cbc-aes-lib",
 		/* 10 above cts(cbc-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
+		.base.cra_priority = 510,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -697,13 +679,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "ctr(aes)",
 		.base.cra_driver_name = "ctr-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_priority = 500,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_enckey),
 		.base.cra_module = THIS_MODULE,
@@ -720,8 +696,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "xctr(aes)",
 		.base.cra_driver_name = "xctr-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_priority = 500,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_enckey),
 		.base.cra_module = THIS_MODULE,
@@ -739,13 +714,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_name = "xts(aes)",
 		.base.cra_driver_name = "xts-aes-lib",
 		/* 10 above xts(ecb-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
+		.base.cra_priority = 510,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_xts_key),
 		.base.cra_module = THIS_MODULE,
@@ -1216,13 +1185,7 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_name = "gcm(aes)",
 		.base.cra_driver_name = "gcm-aes-lib",
 		/* 10 above gcm_base(ctr-aes-lib,ghash-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
+		.base.cra_priority = 510,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_gcm_key),
 		.base.cra_module = THIS_MODULE,
@@ -1238,13 +1201,7 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_name = "rfc4106(gcm(aes))",
 		.base.cra_driver_name = "rfc4106-gcm-aes-lib",
 		/* 10 above rfc4106(gcm-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 520 : 130,
+		.base.cra_priority = 520,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_rfc4106_key),
 		.base.cra_module = THIS_MODULE,
@@ -1263,15 +1220,9 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_driver_name = "ccm-aes-lib",
 		/*
 		 * 10 above ccm_base(ctr-aes-lib,cbcmac-aes-lib), which averages
-		 * ctr-aes-lib (500 or 110) and cbcmac-aes-lib (300).
+		 * ctr-aes-lib (500) and cbcmac-aes-lib (300).
 		 */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 410 : 215,
+		.base.cra_priority = 410,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_ccm_key),
 		.base.cra_module = THIS_MODULE,
-- 
2.98.0


