Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77216606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 04:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4hLw6+my;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4hLw6+my
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpP9d1X2qz30NF;
	Tue, 15 Dec 2026 15:25:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.249.212.187
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797305231;
	cv=none; b=CcMHruEanAmENEIuyyMpUn46t9RYQHp5Zk1cUZ6ET1ae5N756jaFbLLl31/HuNPraXKBzrkl23XHQiHGtmgJMo/lCFMy9e8SMRSlRdmOOMYPxHETxIjSP8qo/TGrLEls0BS0j3VqDqd9kh/Ul/d888qyGC+3Pp6G6AMHSo4kAmFrRrphEL8f4A3iy96l8tI1Eo2XysQidkFGoaHsV/4ZrgiunQITOgQPJ/1tuRMFo3vBzTgR9vdp+Ye4HoV8jKcXYdVkQBEIHVFTVSQ4J5omfgP5BQlF7zJ1sgtnInv39Vvvoam2ntyXaZafP8clX/06fahwrc+gfxykvaYCmNlpeg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797305231; c=relaxed/relaxed;
	bh=BK4sdcxlh6GobxcOW32cxmiS4gT4Yl/s7UjLh5liA8o=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Q1jw0c+myoww9sxlHu/r1Akez/4+xQNzSSof2W39QIYsi+/iOtYfum4r8bdjnUPBED2vojRZ9pGqORW3hvswjEYBXV0jMa250l7KkeC5Dw6yNEkxVxrSkNdITLhLdFuvdWabJkTqk593QaFDMPnTitGlR92dc+d6C3YKIJhzfa2zR+DBCenMtKDzyTPmcyd0aGQKUcIq00npQ0/xPowxwUe6fw1thKGawAbACCedsRXUcg5Mn9kxNQUBe10Tkin7YHT/18F/BkeQqvv09sFKKNIMtiAdv+SkCH+rXmje9lZOwF6AJOKYe0LJyxMbfhMbRWfGd3TMkun+2BE6hY0wOQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com; dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4hLw6+my; dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4hLw6+my; dkim-atps=neutral; spf=pass (client-ip=45.249.212.187; helo=szxga01-in.huawei.com; envelope-from=yeweihua4@huawei.com; receiver=lists.ozlabs.org) smtp.mailfrom=huawei.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4hLw6+my;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4hLw6+my;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=huawei.com (client-ip=45.249.212.187; helo=szxga01-in.huawei.com; envelope-from=yeweihua4@huawei.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 959 seconds by postgrey-1.37 at boromir; Tue, 15 Dec 2026 14:27:08 AEDT
Received: from szxga01-in.huawei.com (szxga01-in.huawei.com [45.249.212.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpMt444Lhz2y06
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 14:27:06 +1100 (AEDT)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BK4sdcxlh6GobxcOW32cxmiS4gT4Yl/s7UjLh5liA8o=;
	b=4hLw6+myVhUgFozryzYpWZv5BL51c5EgKmwZlY3dH0ZRzDhlugCE2wkIdt2nSgnr/C/d+99ri
	023SmuLIsxj4u1Twy1VQU0y1iCG9vt55xX+w6WeyvzBc5u1gS/ENvpQ/KyqOK1V/OrBWhuZWrjt
	c0n24yQl/mGG3yubMOJscYc=
Received: from canpmsgout12.his.huawei.com (unknown [172.19.92.144])
	by szxga01-in.huawei.com (SkyGuard) with ESMTPS id 4jpMWC3yJcz1BGmF
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 11:10:47 +0800 (CST)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BK4sdcxlh6GobxcOW32cxmiS4gT4Yl/s7UjLh5liA8o=;
	b=4hLw6+myVhUgFozryzYpWZv5BL51c5EgKmwZlY3dH0ZRzDhlugCE2wkIdt2nSgnr/C/d+99ri
	023SmuLIsxj4u1Twy1VQU0y1iCG9vt55xX+w6WeyvzBc5u1gS/ENvpQ/KyqOK1V/OrBWhuZWrjt
	c0n24yQl/mGG3yubMOJscYc=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jpMTH0sbTznTVr;
	Tue, 15 Dec 2026 11:09:07 +0800 (CST)
Received: from whupemo500017.china.huawei.com (unknown [7.152.184.243])
	by mail.maildlp.com (Postfix) with ESMTPS id 919374058A;
	Tue, 15 Dec 2026 11:10:47 +0800 (CST)
Received: from huawei.com (10.67.174.49) by whupemo500017.china.huawei.com
 (7.152.184.243) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 11:10:46 +0800
From: Ye Weihua <yeweihua4@huawei.com>
To: <stable@vger.kernel.org>
CC: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>,
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Stefan
 Ghetu <stefan.ghetu@nxp.com>, <linux-sound@vger.kernel.org>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>, Ye Weihua
	<yeweihua4@huawei.com>
Subject: [PATCH 6.6.y 2/2] ASoC: fsl_easrc: fix lock leak in release_context()
Date: Tue, 15 Dec 2026 02:40:37 +0000
Message-ID: <20261215024037.2817460-2-yeweihua4@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215024037.2817460-1-yeweihua4@huawei.com>
References: <20261215024037.2817460-1-yeweihua4@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemo500017.china.huawei.com (7.152.184.243)
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 6.6.y backport of the upstream context ownership fix converted
upstream's guard(spinlock_irqsave) to manual
spin_lock_irqsave()/spin_unlock_irqrestore() locking, but the new
"context is not owned" early return returns with easrc->lock still held:

	if (easrc->pair[ctx->index] != ctx)
		return;

This is precisely the ownership check the commit promises to support, so
when it is taken the lock is never released and the local CPU keeps IRQs
disabled; the next easrc lock user deadlocks.

Guard the whole function with guard(spinlock_irqsave), as upstream does,
so every return path releases the lock.  This is a 6.6.y-only fix;
mainline uses guard() and is not affected.

Fixes: a8da2b929a20 ("ASoC: fsl_easrc: fix context ownership on repeated hw_params")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
---
 sound/soc/fsl/fsl_easrc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index 9fc67b1e79f0..9a0febbddcda 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -1341,30 +1341,27 @@ static int fsl_easrc_request_context(int channels, struct fsl_asrc_pair *ctx)
  *
  * This function is mainly doing the revert thing in request context
  */
 static void fsl_easrc_release_context(struct fsl_asrc_pair *ctx)
 {
-	unsigned long lock_flags;
 	struct fsl_asrc *easrc;
 
 	if (!ctx)
 		return;
 
 	easrc = ctx->asrc;
 
-	spin_lock_irqsave(&easrc->lock, lock_flags);
+	guard(spinlock_irqsave)(&easrc->lock);
 
 	/* Nothing to release if the context is not owned by @ctx */
 	if (easrc->pair[ctx->index] != ctx)
 		return;
 
 	fsl_easrc_release_slot(easrc, ctx->index);
 
 	easrc->channel_avail += ctx->channels;
 	easrc->pair[ctx->index] = NULL;
-
-	spin_unlock_irqrestore(&easrc->lock, lock_flags);
 }
 
 /*
  * Start the context
  *
-- 
2.34.1


