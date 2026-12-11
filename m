Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E09B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLniduuO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmGSX5TWHz30VX;
	Sat, 12 Dec 2026 04:16:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797009372;
	cv=none; b=mZrMrJGHAQ3aIjBa694Fj561mvVz1oW1RUWEJZHt3zmnkn9ODAUnCFGyfFD8IXPq2JpcYTRq6g2MP6XhUDnbaT/vuUM9Jq893N5xrV/4oGSmv7RWjXhw/tUV/7jnh48CjON17ibEWmNls/FLBqj2+S3bsMJql4p9TeFEtMHu2cUiYo8qB8I4sqFqL5nGdiszORCt91JvQL0Td+olP7nJoDEeq4Iij54U0JKQn07HI56GcwWsXRM80f7SxNe+QHy8WyvFiv7zzw4fF0RNlH6P8l+kmRt+2FygkvxOW2WqUBXo4NcBlV8IeVRt7e3cPwTKsfKqxvRwtANGQrFHL5bX4A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797009372; c=relaxed/relaxed;
	bh=YlgrAzwNs+SECUS8ZjVqyMwnXUvIpA02ooauPrjPjLM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=aFausrOdD1H9bGIUIt58AXK5bwRRO4rQpxzdx8EZkayzOZmCygEy/Xc+19xd3PvEcf/yceF+UnmaedrU+mRxqA/zIKw9odWwunhK4Yt3JrFM2l4QAhmbW918N/AXCsH9YuMZVMRsANDWIRriswsT/1W2wCIXYK0kWBAgC6qUf/ArY2tTUlxSzMmqi73ILilwgXK4Dhgsh3euq1nTQiCBWg+haio8orS4mP7CZRQ3mR/7kdTOvCotiZkPOMheFyrbkHkjcBmILyRMUeLzJDw7Y2W6npOT3QCoQoeBAC7Q2Xr1YlmzbFWNvdckyiaZdxWPxbO30zfd0hwJjcivZClepA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLniduuO; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLniduuO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmGSX1DDSz2xjv
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 04:16:12 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 48A256374D;
	Fri, 11 Dec 2026 17:16:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6D71F01567;
	Fri, 11 Dec 2026 17:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009370;
	bh=YlgrAzwNs+SECUS8ZjVqyMwnXUvIpA02ooauPrjPjLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iLniduuOL674SVnVsER4OFIt+uCo61I1ttKd2cLx+0rT28kjFG4Wg7HJQEuygGiEb
	 lX1WtdLptANccF3TAp2E9jS3FHk79b3erwQ9oxYEECMJ3r3KhRmT7q9i9QNMW9GHo8
	 pP+Hlr2z89M/VbJxIAE+AqCOhhr3Gw7kTBxKwgVzfDgJ/RZvKUBIMonJUR3rh0U9xM
	 aId3i0wQxvyoLyVxTLYjcdu7jZiYD8y/ZJDkEbRKLdcaZjKSaGM+O1BYIcon9aVHzK
	 3RLNY7cP4ty4N9aqNHP+6qWfHPcVmiHJXHAsDHlAhKiX45P6KnskC5N+TZBO2An0ub
	 A1D2kdT9bwD4Q==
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
Subject: [PATCH 05/12] crypto: nx - Avoid 32-bit unsigned overflow in decompress() input check
Date: Fri, 11 Dec 2026 17:14:12 +0000
Message-ID: <20261211171522.144882-6-lee@kernel.org>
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

In decompress(), padding + slen is evaluated in 32-bit unsigned
arithmetic, so a large slen near UINT_MAX can wrap around and bypass
the p->iremain bounds check, causing out-of-bounds reads from p->in.

Check padding > p->iremain || slen > p->iremain - padding instead.

Fixes: ed70b479c2c0 ("crypto: nx - add hardware 842 crypto comp alg")
Closes: https://sashiko.dev/#/bug/linux-5aca89f4-0bff-4de2-a1c4-fd752c3496a9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/nx/nx-842.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/nx/nx-842.c b/drivers/crypto/nx/nx-842.c
index a5c3f1d61d0f..2ab601536f61 100644
--- a/drivers/crypto/nx/nx-842.c
+++ b/drivers/crypto/nx/nx-842.c
@@ -355,7 +355,8 @@ static int decompress(struct nx842_crypto_ctx *ctx,
 	if (!slen || !required_len)
 		return -EINVAL;
 
-	if (p->iremain <= 0 || padding + slen > p->iremain)
+	if (p->iremain <= 0 || padding > p->iremain ||
+	    slen > p->iremain - padding)
 		return -EOVERFLOW;
 
 	if (p->oremain <= 0 || required_len - ignore > p->oremain)
-- 
2.56.1.987.g2ec0ab4260-goog


