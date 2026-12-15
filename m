Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E020606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 04:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=apI43nQC;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=apI43nQC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpP9L3cSpz30NF;
	Tue, 15 Dec 2026 15:25:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=45.249.212.187
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797305231;
	cv=none; b=W2Nng25ycsivbgyzu0V3y/2idGE5sxS1Wu90/zUFbQzMAPB8oyCjPkfaHDVC7GdyXxmWHgBwL7t5ensec3HO2TdedjslhIdXNJ9lNyiABVk4f/UYjbbFal//YRUFBdRa16B4TqqqKaOeJjn4aikjoiOqLbzEK1e/IAd9zEr7nVlZaa1aKfwAyhcZRAob7lQmgn2whPHRpGy7VfUP/n+QhIFdLJ3kvJbDNhK6C+idcPhMGZM0f6O/ym7mRe+ODns2DxGYOiOHHJ2dYm7rZxDVasAq3l5CZwi6KB9RpKQYnHmv2bprbAJwxNTLis5L/eefGXb3Np45ctAeIZYH/rKVjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797305231; c=relaxed/relaxed;
	bh=cp86+aR6AmHO05hFB4ZokcpNFC2YqfmQ3bNEUFQLHSI=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:Content-Type; b=kRutQ4Var+OYe7xsMZSW6BUQMGRgKe9tsugLQFCY9q8W5Fds1jT35tChJ2rqb5JYGs7bIx375Eiy3Ax1VlFc3ZH18hN4j/tqOaGvl3u5xsDdWIF77NZNbW/IwVr5D93qj+CS51NgprdR3K8d3vfUl4E7IRdfSnptdUu0k26vkaI2pXDodCB9xVUm9M2N//j35nbQMjHC8le0Lsz4+U/qRo+/P6sN9S7fDU/9Cw5JFvUSjhH9nHWbKvpXDrJJOE3du5YQIi42zBZg3+bJY2DeBbZu/nnxIBUnKic+8zqmYfM2r64IOqBypNEvL6gk4AzFnljfe7KMj4XBOuzYhhijtw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com; dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=apI43nQC; dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=apI43nQC; dkim-atps=neutral; spf=pass (client-ip=45.249.212.187; helo=szxga01-in.huawei.com; envelope-from=yeweihua4@huawei.com; receiver=lists.ozlabs.org) smtp.mailfrom=huawei.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=apI43nQC;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=apI43nQC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=huawei.com (client-ip=45.249.212.187; helo=szxga01-in.huawei.com; envelope-from=yeweihua4@huawei.com; receiver=lists.ozlabs.org)
Received: from szxga01-in.huawei.com (szxga01-in.huawei.com [45.249.212.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpMt449Sgz30NF
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 14:27:06 +1100 (AEDT)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=cp86+aR6AmHO05hFB4ZokcpNFC2YqfmQ3bNEUFQLHSI=;
	b=apI43nQC/8SdxyQLvqqT0Bj+5s9V5FlyXkoDCgrclZl1x5Pm64qHcn0v5VJVFk05uS/eLyUun
	jSEo/CMi0m9xxdZnLIgN56an1rhwoT6MOKRA0+ckFBbvniJYj6uvIuyduxU/oy6G7msRyyWLkyp
	Qzzf7QvcEjExzRhHCEAIr9k=
Received: from canpmsgout08.his.huawei.com (unknown [172.19.92.156])
	by szxga01-in.huawei.com (SkyGuard) with ESMTPS id 4jpMWC42qDz1BGmk
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 11:10:47 +0800 (CST)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=cp86+aR6AmHO05hFB4ZokcpNFC2YqfmQ3bNEUFQLHSI=;
	b=apI43nQC/8SdxyQLvqqT0Bj+5s9V5FlyXkoDCgrclZl1x5Pm64qHcn0v5VJVFk05uS/eLyUun
	jSEo/CMi0m9xxdZnLIgN56an1rhwoT6MOKRA0+ckFBbvniJYj6uvIuyduxU/oy6G7msRyyWLkyp
	Qzzf7QvcEjExzRhHCEAIr9k=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jpMTJ15MPzmVCp;
	Tue, 15 Dec 2026 11:09:08 +0800 (CST)
Received: from whupemo500017.china.huawei.com (unknown [7.152.184.243])
	by mail.maildlp.com (Postfix) with ESMTPS id 9C5D44055B;
	Tue, 15 Dec 2026 11:10:46 +0800 (CST)
Received: from huawei.com (10.67.174.49) by whupemo500017.china.huawei.com
 (7.152.184.243) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 11:10:45 +0800
From: Ye Weihua <yeweihua4@huawei.com>
To: <stable@vger.kernel.org>
CC: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>,
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Stefan
 Ghetu <stefan.ghetu@nxp.com>, <linux-sound@vger.kernel.org>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>, Ye Weihua
	<yeweihua4@huawei.com>
Subject: [PATCH 6.6.y 1/2] ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params
Date: Tue, 15 Dec 2026 02:40:36 +0000
Message-ID: <20261215024037.2817460-1-yeweihua4@huawei.com>
X-Mailer: git-send-email 2.34.1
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

An already-owned pair can be requested again by a repeated hw_params()
issued without an intervening hw_free().  The 6.6.y backport of the
upstream pair ownership fix kept this tree's manual
spin_lock_irqsave()/spin_unlock_irqrestore() locking, so the newly added
early returns leave asrc->lock held with IRQs disabled:

	if (asrc->pair[pair->index] == pair) {
		if (asrc->channel_avail + pair->channels < channels)
			return -EINVAL;
		...
		return 0;
	}

Once this branch is taken the lock is never released and the local CPU
stays in IRQ-off context; any later fsl_asrc_request_pair() or
fsl_asrc_release_pair() on the same controller deadlocks.

Use guard(spinlock_irqsave), as upstream does, so every return path
releases the lock.  This is a 6.6.y-only fix; mainline uses guard() and
is not affected.

Fixes: d2f41139f27c ("ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
---
 sound/soc/fsl/fsl_asrc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/sound/soc/fsl/fsl_asrc.c b/sound/soc/fsl/fsl_asrc.c
index 01e3bab9a5d8..960b2bf02a26 100644
--- a/sound/soc/fsl/fsl_asrc.c
+++ b/sound/soc/fsl/fsl_asrc.c
@@ -216,14 +216,13 @@ static void fsl_asrc_sel_proc(int inrate, int outrate,
 static int fsl_asrc_request_pair(int channels, struct fsl_asrc_pair *pair)
 {
 	enum asrc_pair_index index = ASRC_INVALID_PAIR;
 	struct fsl_asrc *asrc = pair->asrc;
 	struct device *dev = &asrc->pdev->dev;
-	unsigned long lock_flags;
 	int i, ret = 0;
 
-	spin_lock_irqsave(&asrc->lock, lock_flags);
+	guard(spinlock_irqsave)(&asrc->lock);
 
 	if (asrc->pair[pair->index] == pair) {
 		if (asrc->channel_avail + pair->channels < channels) {
 			dev_err(dev, "can't afford required channels: %d\n", channels);
 			return -EINVAL;
@@ -257,12 +256,10 @@ static int fsl_asrc_request_pair(int channels, struct fsl_asrc_pair *pair)
 		asrc->pair[index] = pair;
 		pair->channels = channels;
 		pair->index = index;
 	}
 
-	spin_unlock_irqrestore(&asrc->lock, lock_flags);
-
 	return ret;
 }
 
 /**
  * fsl_asrc_release_pair - Release ASRC pair
-- 
2.34.1


