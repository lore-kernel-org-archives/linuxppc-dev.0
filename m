Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C880606A682
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfNj3Ajl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyrSd0W95z3cQX;
	Tue, 29 Dec 2026 09:22:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798496577;
	cv=none; b=hwoTub9AucvImGGUID13SCNCppl2QGy/Rd25EFe8tsedMgd2pnawa48GQYYu7YiMMqG6qqSGURBqKAUThp28PaS4TMayxD2PCkTXxRWMyZXSqUf7zG54qG4dVyqwxu878HvLXxgG9RZoAtFuO7WlI1zDAZSgYPJ5A/vVadfR6ASZ5jeb/f6Jw7MgoXucllMCAi7aygJZenQVM0i80T7oXkpuzhNeXuDhGsEu7MnuHzes6OiNGSTiIwzdhChLrJ7LgnrQUw8FwiuiffNwBjzo+G5PQLJBdF4mA9KPp6krIbuRAN5xuVElIlAuEwSi13DLSnz0RTI/AP7kzLWhSxi77w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798496577; c=relaxed/relaxed;
	bh=hpYotxyGcWkcJTTq8NTS1by3Ssp9V3g1aA4vMPNuL9A=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=J/eOVCzw4NZvZ33a/E2N68dmGOlMw5HbgUJ+sdZ9OTmfEN13Rbna801T3tWcEakH9rPcX8NPXT2dhaE8clBMzzImgvW6IwuscRwiN2jSlxt89t9yJQIlSn1cNCrlFmW1Tcnera/0ck2n0qMaLjJnTklM59hCk9SNO/3xbAKj/gFdWr7H0pmMx+LdB2Ru3/r3TboLmomOLlsnz0DmSnryQiRTvEj/OQLFAmkEtyXG0kV+MiHACZQxSe+ARELcOB7W3lw2/zmr7J3fHeZiESMW5Z53BsC2wliKMrRywogKZFHo1nbueG2h1Rz1HjxBFqjItuzD2OZHDrxqi+uRp9jfPQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfNj3Ajl; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfNj3Ajl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ebiggers@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyrSQ05hHz3c9g
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 09:22:45 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 41DB6612BF;
	Mon, 28 Dec 2026 22:22:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935B81F000E7;
	Mon, 28 Dec 2026 22:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496553;
	bh=hpYotxyGcWkcJTTq8NTS1by3Ssp9V3g1aA4vMPNuL9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KfNj3AjlSr/aezc4IQUheBkPf3tXyZL4JbE7vZSJhcncAtkWHHg9lw0xg1beLgr1m
	 P12x6CJgOMsoZWYp1oSSNAZSWjiQCXH1+Fy68GkcMzH+UraU+S1wa9oLIcB3qEEtKk
	 omkmHQP7bd54/QEqDGaXomN6HGpVfCA9EHoX1NEAOL4eeZBTyydjd/z7dRZDJTVkxA
	 aHGRTaEhlSs9OSx4lVHOQTT3yRPli1DkHX9PmJx82MMsyh4C21zT0DdJKzSfo3FW7t
	 DIOI4mAXzEgKMM8fUuS335evvG7C+dtDn5Cx0U8KWA1r6ezJlWtZCtAH3pJdx02dnt
	 LKE8EFhMN0hcA==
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
Subject: [PATCH 38/40] lib/crypto: powerpc/gf128hash: Limit VSX sections to 4 KiB
Date: Mon, 28 Dec 2026 14:21:41 -0800
Message-ID: <20261228222145.1157409-39-ebiggers@kernel.org>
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

In ghash_blocks_arch(), limit each preempt-disabled VSX section to 4 KiB
to bound preemption latency, matching the PowerPC AES mode functions.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/powerpc/gf128hash.h | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/lib/crypto/powerpc/gf128hash.h b/lib/crypto/powerpc/gf128hash.h
index 22f5c86a6de3d..026c5145da90e 100644
--- a/lib/crypto/powerpc/gf128hash.h
+++ b/lib/crypto/powerpc/gf128hash.h
@@ -11,7 +11,9 @@
 #include <asm/switch_to.h>
 #include <linux/cpufeature.h>
 #include <linux/jump_label.h>
+#include <linux/minmax.h>
 #include <linux/preempt.h>
+#include <linux/sizes.h>
 #include <linux/uaccess.h>
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_vec_crypto);
@@ -111,12 +113,17 @@ static void ghash_blocks_arch(struct polyval_elem *acc,
 		u8 ghash_acc[GHASH_BLOCK_SIZE];
 
 		polyval_acc_to_ghash(acc, ghash_acc);
+		do {
+			size_t n = min(nblocks, SZ_4K / GHASH_BLOCK_SIZE);
 
-		vsx_begin();
-		gcm_ghash_p8(ghash_acc, key->htable, data,
-			     nblocks * GHASH_BLOCK_SIZE);
-		vsx_end();
+			vsx_begin();
+			gcm_ghash_p8(ghash_acc, key->htable, data,
+				     n * GHASH_BLOCK_SIZE);
+			vsx_end();
 
+			data += n * GHASH_BLOCK_SIZE;
+			nblocks -= n;
+		} while (nblocks);
 		ghash_acc_to_polyval(ghash_acc, acc);
 		memzero_explicit(ghash_acc, sizeof(ghash_acc));
 	} else {
-- 
2.98.0


