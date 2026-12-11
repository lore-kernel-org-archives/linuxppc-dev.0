Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8D3606A33E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=He3Jyj2/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmGSP5YQHz2yVF;
	Sat, 12 Dec 2026 04:16:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797009365;
	cv=none; b=k/OzXJuHpMDSf7/dlzfT1Ahgd8kw5Tn6t/L+DIH66wdUi1/2GdJL5lN4cX+SJnvePQS8NMK/vQJsxPZrpHQ8Tiif44bmKC5LcW9rH4qgEJSqhTU8pMNDBdPAOJyYK52opkv36PDboURVoiLIR524H/xdUKdrzC7kM6X0xGz3xrTjWwiuxD5pJDBssIa9njLft5oJOrAHibyqY3Yr3eHjjmZ19yaSqcMQhuNXdNi3HzfX9emmgWJAPg/QAQT4kgzrImjlMMWHh6yEvW/2NmB+VNZtWj8ZGN82vuDlptiUbLHy1+Iz2ipp+dTBLY5YDlDlvFx0pYyQLoFr/dSQOXOvGA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797009365; c=relaxed/relaxed;
	bh=HP4y/cb14K3PG8AFazovDgwrh5fWoK4CJtjGmpOEk5Y=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=oCf/GunLwVnmRzjoXDUmW4OH32xCfuaqLTdJFmkVRWYrIbodIhJR02lEQuTFbPGhLmq6vVjJ9bPJt6gyNzs8vbHDGioVaWvp37sawhCcJ57iWVDr4EIuqy/sdG60wArbfLmpPrPzHpaTt5V/8W5z7HaYZOtj+Wp41JD191x8LZlOjYl/AGi5sP/xYY0oM3e3IOSQT8b9ejLzwZ91V5OmftVS9Oml9+lK1s5BKsJHVWI7kdI/JhN+J5shPe1v8BKHKsr1mJkaIgDOkniaZ69WA1O3SMKYV/2IkyyHeIk7VRIG3Zyr7MoJmz8JnQSUuRmUDEjuwJN9pSeREiFJw+zP1g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=He3Jyj2/; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=He3Jyj2/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmGSN2s5Bz2xjv
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 04:16:04 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2221763737;
	Fri, 11 Dec 2026 17:16:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0889B1F01562;
	Fri, 11 Dec 2026 17:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009361;
	bh=HP4y/cb14K3PG8AFazovDgwrh5fWoK4CJtjGmpOEk5Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=He3Jyj2/aYpM9plRJKemcCf0j2SyADFvlTzTQWPvnfGpuAYDyc75NpYKVmOzDnpSr
	 RVGKWZHBhcoeLGjJ07dqBPRD5NDmy7xnIfuNudRYqCQG4PG7EZ8QWpo860VIi1mYwA
	 sW1O0f53Pghx2tXf9g2EJnburC/rc+mxz5p3rc+fOlGvmkDl/L+n6NHbbjH9INGWlH
	 SntuotpZszoiv/7qFC+GUQk0V4hdCYLD1IaNWA/AHqhaMV5D4FM17cnfP5f0Cd+xlG
	 JxsXi4qihTKr4OdPdr9K492Eb3/QLcbgGHVMQFn2GjTyNdXQAZxNjhrN1Zwa8H0xzB
	 Dg9qPnY19wszg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Haren Myneni <haren@us.ibm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Bulent Abali <abali@us.ibm.com>,
	Robert Jennings <rcj@linux.vnet.ibm.com>,
	Seth Jennings <sjenning@linux.vnet.ibm.com>,
	Dan Streetman <ddstreet@ieee.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/12] crypto: nx - Account for hdrsize when sizing compress() bounce output
Date: Fri, 11 Dec 2026 17:14:11 +0000
Message-ID: <20261211171522.144882-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211171522.144882-1-lee@kernel.org>
References: <20261211171522.144882-1-lee@kernel.org>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When compress() falls back to the bounce buffer at nospc:, it sets dlen
to min(p->oremain, BOUNCE_BUFFER_SIZE) without subtracting hdrsize.
After compression succeeds, dskip is incremented by hdrsize and dlen
bytes are copied to p->out + dskip, overflowing p->out by up to hdrsize
bytes.

Subtract hdrsize from p->oremain when computing dlen in the bounce
buffer path (p->oremain >= hdrsize + c->minimum is already verified
earlier in compress()).

Fixes: ed70b479c2c0 ("crypto: nx - add hardware 842 crypto comp alg")
Closes: https://sashiko.dev/#/bug/linux-f0b43673-8815-4f13-a7d9-658940af36b2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/nx/nx-842.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/nx/nx-842.c b/drivers/crypto/nx/nx-842.c
index 4f96c2b2397b..a5c3f1d61d0f 100644
--- a/drivers/crypto/nx/nx-842.c
+++ b/drivers/crypto/nx/nx-842.c
@@ -207,7 +207,7 @@ static int compress(struct nx842_crypto_ctx *ctx,
 	if (dlen < c->minimum) {
 nospc:
 		dst = ctx->dbounce;
-		dlen = min(p->oremain, BOUNCE_BUFFER_SIZE);
+		dlen = min(p->oremain - hdrsize, BOUNCE_BUFFER_SIZE);
 		dlen = round_down(dlen, c->multiple);
 		dskip = 0;
 		pr_debug("using comp dbounce buffer, len %x\n", dlen);
-- 
2.56.1.987.g2ec0ab4260-goog


