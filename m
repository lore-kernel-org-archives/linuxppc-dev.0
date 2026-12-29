Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA78606A686
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 15:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QYCKa02z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzGjc4537z30B9;
	Wed, 30 Dec 2026 02:05:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1031"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798556740;
	cv=none; b=UuP6MPQqKjNeL5mSy3rw+T5rzwjF7heFxxDq+7o8RtRciSODFSgO13CD/tBsAp+raS8YjtftOfJgq/cYrmdpGKoJHvR7qNr3I6HHUDrGDR7UcspcY4hQCeTPIQI5Yydj3ldbZ+wOSSdrwnyVIHnUi1cNp4UGRpVTBjjfiTnGZix5Zx44uBdUQFOUfcIU7sHbMoHHyXyYVS5nzaWoppr8tYMFXjpRXMaHZeiX/rCc6tYPPAzWpNX+MnzhnIIjhD0nE1CHoQ0DEI3SxTZzCI53unlYMHxuWnaYxQzNGQ5idT6r6FlXIEOTW5i9YRjY4dj2/GWo/tmMj6viqhjvdl87qw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798556740; c=relaxed/relaxed;
	bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=V9iy6jgAgsNZF+Qd0/Djnsp1UV76hYqfkVIngCxapJi4fHsgCL8pl8lqlC2wdYtC5pj4Haw84dh0YaplkoYwpEUZq3uRyzCvjEm9lA1zQAVlFW+gGjwt10cY0fmqNJ9V6Cw4olQZ4mIiBvIscP3UrD7XksXlu1Q4Bh79vTi990Ki1xw0Ch87udtQdQqs/8Gx5G5Rn3q5gCL+nBA24IPcJScvlw+Iiwb4JZG3083OCKlnJPBWeGOpFwAJcvTBSR16/ShxiFXewQdx0bPN7lL+Pw52iAs+aFlOtyWoWyP0umm2QeUTbMZFBu2F9NwOrssi2TZi91MvrkqsQCYAtCv1Pw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QYCKa02z; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1031; helo=mail-pj1-x1031.google.com; envelope-from=allen.lkml@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QYCKa02z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1031; helo=mail-pj1-x1031.google.com; envelope-from=allen.lkml@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1031.google.com (mail-pj1-x1031.google.com [IPv6:2607:f8b0:4864:20::1031])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzGjZ6vJ2z309N
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 02:05:38 +1100 (AEDT)
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3bca87acdd7so864039a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 07:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556735; x=1799161535; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
        b=QYCKa02z+HC2Tu67IAM5OlhaRWfgHjOuEJvyuSRAdt83yTxjOp4l0jg6RgT0LGlFLh
         Ghuc55hHKTvzYOGEVwQu0+ilVPE2D/XUHCVVPZLHx6GdaecdAyCgD+qUKSKEFWfXLgAY
         wLPHig9koXZE8+aSwhE//YI3Ll5fE1F4bm0Kk0xG+uDHK69YT6mVcKbmal7DJIUF5Fhl
         lmKuFFl72kOMZErQAC6rF+HKGHWDVSoCpEzGzEG9YSJD6kriYHtqfB6UNnpu/WmTSiZh
         U5f9SQuTQ0NIaFzkpEWRXrZf3UVMQIYF4X72a3qOq67XVIkiZLIgZMtGZsd5v/DGfXpW
         w3AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556735; x=1799161535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
        b=YTrwV/9mm9aypHnHuOH+fAe+Zxl413Zz7s3N6NFeIzlfpP/OvkKM7h2the7qwtAewW
         b07vFomATVBCvYEqWSEgmuEEEhrvxKhSIEte99i+W43ZwUalBaGElIBNiU0yXPqX9geh
         NC3k8WdsQuKHErd+7jiXi5ZbcZ5JKKIewuJE/U0jM9nVYhsWdlhZBFvbtr42CraevEfR
         cnaI3oLIHO9K3qbBzT4A54TiFNvwhclBByDOppMI+Ps787rh38BySAT6ykBBQKxrO0GF
         GvH0E/7aJ/X1AbsGkp/A9qBmDnhim+4r+4jgHaseqZGlpF0xv8qs+1sST26HA/t/C4RS
         Y/dQ==
X-Forwarded-Encrypted: i=1; AL+hErE6kJu8BKLK6ZkIuRmRdM41xcVzAkvqx0BM765SAl+urznARfP5lcKwna7fkJcR+IRK4NE16DDiwh86aLA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGF+01nFLgtVEZZ7r9ig4p/2wl6maLuPM/4aAUZc1g4KX6F6hWe
	akSnB0ker+E1H+/oOPeEhQ9qtsxhp/HEcpIF+cdGfyJdWWU9KC98t/cN
X-Gm-Gg: AZFdTZeiD39NT6mWYuFA8ecNfNK6afdOYkorWoEkYYCvdef4kYtRLL/y8mZ9DGPQMCf
	uTKQPORQ8LkpPSQrJMrKsuC99QdlS9CgeSvXJcHrXIFHKE43ZvRpYeZDslEa1oHfZRWDO3AglvF
	NSrdXnh5a+aVMpl+ArUdVk4beOsJa7FiBTwkUL5UtM8lnt93+5XQnCgCeOKvPWc7tYKuGjENjWO
	UaVys3OrOK9QEPRNf5PV+QFOzt1wDEcz8ymtxG/W8L2kFiKXrvDyZrqBBjYLq1BIJ6Qtb+v6PMV
	0e6RXO6FjflyDPFbGLq/Rq6fbvriN+DZj3qNX7wjG2kj/IEHmDBT0Qa70CwZ26fl/RwuWvSt6yE
	FRr1/YXvohSENL7tNM03mhtobI817b6tZnIEyfR5PAC5OFOukdyItFq5iKCC+wNkLKZRgWwYa1z
	NN/0NgfxpfIylW5ocNFBuF8+G4XlecbiRH2WDRG4kh+s2PNQj3akLx4qS1LiKTnC0DDkokOu1BZ
	vnOJ22dNHU+JoAqisy2PzY0loKtG2D8dmJ1QQql5uNXd3wKKy8EBFsoUKABOaMtFy93ryeEZNW9
	xg1Y2RXTcYvGzerbuMC2L4wieNqkdolsMcS4QZDpQh+lFQhocAU=
X-Received: by 2002:a17:90a:6090:b0:3bc:be52:4250 with SMTP id 98e67ed59e1d1-3bcbe52440emr601341a91.38.1798556735411;
        Tue, 29 Dec 2026 07:05:35 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:35 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhang Wei <zw@zh-kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v6 07/29] dmaengine: fsldma: migrate tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:39 -0800
Message-ID: <adb23f2dd0129d91759b3684b61a6ed04574b1f6.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/fsldma.c | 12 ++++++------
 drivers/dma/fsldma.h |  1 -
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/fsldma.c b/drivers/dma/fsldma.c
index 99a878ed14445..f069d1bbff17c 100644
--- a/drivers/dma/fsldma.c
+++ b/drivers/dma/fsldma.c
@@ -970,18 +970,18 @@ static irqreturn_t fsldma_chan_irq(int irq, void *data)
 		chan_err(chan, "irq: unhandled sr 0x%08x\n", stat);
 
 	/*
-	 * Schedule the tasklet to handle all cleanup of the current
+	 * Queue the BH worker to handle all cleanup of the current
 	 * transaction. It will start a new transaction if there is
 	 * one pending.
 	 */
-	tasklet_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	chan_dbg(chan, "irq: Exit\n");
 	return IRQ_HANDLED;
 }
 
-static void dma_do_tasklet(struct tasklet_struct *t)
+static void dma_do_tasklet(struct dma_chan *c)
 {
-	struct fsldma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct fsldma_chan *chan = to_fsl_chan(c);
 
 	chan_dbg(chan, "tasklet entry\n");
 
@@ -1154,7 +1154,7 @@ static int fsl_dma_chan_probe(struct fsldma_device *fdev,
 	}
 
 	fdev->chan[chan->id] = chan;
-	tasklet_setup(&chan->tasklet, dma_do_tasklet);
+	dmaengine_init_bh(&chan->common, dma_do_tasklet);
 	snprintf(chan->name, sizeof(chan->name), "chan%d", chan->id);
 
 	/* Initialize the channel */
@@ -1207,7 +1207,7 @@ static int fsl_dma_chan_probe(struct fsldma_device *fdev,
 
 static void fsl_dma_chan_remove(struct fsldma_chan *chan)
 {
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 	irq_dispose_mapping(chan->irq);
 	list_del(&chan->common.device_node);
 	iounmap(chan->regs);
diff --git a/drivers/dma/fsldma.h b/drivers/dma/fsldma.h
index d7b7a3138b85c..cab33d010d516 100644
--- a/drivers/dma/fsldma.h
+++ b/drivers/dma/fsldma.h
@@ -173,7 +173,6 @@ struct fsldma_chan {
 	struct device *dev;		/* Channel device */
 	int irq;			/* Channel IRQ */
 	int id;				/* Raw id of this channel */
-	struct tasklet_struct tasklet;
 	u32 feature;
 	bool idle;			/* DMA controller is idle */
 #ifdef CONFIG_PM
-- 
2.43.0


