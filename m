Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67547606A32F
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 15:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5dyC4c4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkN3w12p9z2ySN;
	Wed, 09 Dec 2026 02:21:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796743308;
	cv=none; b=fh8xhZMxQ5eBBoROaZsljBeHziARxxMD2fqvUSyY7njA+nxapE/ujO9Jsyo9PvoWz15c1ys33gpAQ65S6fAjHhnTeHCz9koCypd6PVm3ENl1xyeQ/8vpz4emY/RrHIe7aAYb9vg8RLwL953+/QDU5AJeU5VzgtreZjdyffu3sLSzWw20uIHJAYy3eL4x0i7xscwNM1LM+zy/LMsjSo31pFMQniXi+rsWQ/L19G0Hzrk8MGzrru1wrDDEM+x2eKrHcWpW9ffXZxchui7nLHXIoADEbLXQNnLbyHP0zZ9AnyycwkXenn08p5o2RuFWIVXhqb+VjcIx49hd4R7dVbrW0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796743308; c=relaxed/relaxed;
	bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=cnnbLKekjET9ZwytRoH3HdZF9zToS3V4A89zuRwB0S0yMs/G9rRM0wIb+dKwztSDmsSxtpCHNBE8DxnPuqlCo+VG/MtnxzAFlATdX2ww9c216pUGZbjitkgSvWdDiHD2sX8WFia4hoQ5OdRmCaQEFUu12QZJHEfTLCAhkFKIS+jxuNZttOEX940UruXvRi6abHkqrcxS4aDmdmfjzZ4NJBVvcvJd5pRT2/LO3r9Rrl5PzWLApW0xrAjhxPDlEnndtQmQn/EjuEp/hoBR47469fCpSRqyxf3fukNizXx2BAq1eGwFyqYvXqzfkVQLRHB3A/UTyLhvNTksY12GFJSrvA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5dyC4c4; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=allen.lkml@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5dyC4c4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=allen.lkml@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42a.google.com (mail-pf1-x42a.google.com [IPv6:2607:f8b0:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkN3t6vlQz2ySJ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 02:21:46 +1100 (AEDT)
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so1593800b3a.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 07:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743303; x=1797348103; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
        b=u5dyC4c4DQIP7oiXEz/1wwMTyv4/wMErSsh4NVMdJ1lI1Kq7c9Y78KZcIB8CfLIEuA
         2OZCr776zhAjOLSMW2+vuiSV7SLb27aPqGXs6RDfzJD+EitL3blIDOIVZ3h1BKnOHiFE
         dcqS+PyqBNuSeh7hYg77AMFtU7ehE1XT8LtHKEPQ6T7JZOB8apWLv17gvRA1GJeqqeBS
         1vC+D+eCPFSoSavMwYYzQ92L9mbxSc3VHbGaPUZQ7SkUDvGdJDqoShcHtmKw7o310ruB
         QDS1FZ8BtTeIeoq546TMxYa6MolknqkZyk89YyFjHDhEvj8Z5Pmjnvc5+d/ttCY/D26v
         rXAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743303; x=1797348103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kpOS4cHEtqZ8rEbZncQ3BEn8bRSGXwjsEkK0JUWkigM=;
        b=KieqFBkoKFe3MGZ1RxIgd9Na4ThTTZHkhaO9yi0UFvjN35s4G4vnBmk257t0AMIsMK
         48stxf8s5VcJD43S4MMmwlDPYxKryo9oxTw3VQWIKsgcN+xCeE6YwX6sDrGVZF9Zs2ix
         /04MbZXsJVBBP8mqqE9CL0Ck5GEM9XY+wBwSuq9x6OlcSzN4Ug+TQt/7Uf8Bi8GYo2Rt
         RJJ+2c3SuBSo1WID+hs2tVPY+p7okQBBfG5GllL0DHraMPN/6ZEYT9TNu6VPrrMNNZKu
         5if+z/CeFyHzXaWZDLDHXyC6UjnI21V/W3jG5F5s0E9F+XbSY89BQeyfX7vP2nw/gWDY
         fhbw==
X-Forwarded-Encrypted: i=1; AL+hErG6PItSjILS0wvIMSPfGZhC60HECdl4XMwBPFMbb+DDnr1t3LN9FcgfzQmSNYhwb3Mx/biQGWkayxPXgJM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEd2tGTyeqrde/s0zGoPRUMP8Vz50GQEvcNd8bVUolmWJhvj38P
	BPN1nkZwutqwbBwN6mz1D6loN7YLczL3Z0wPeR/GF5q6U2rHEPBbS6yY
X-Gm-Gg: AZFdTZdUipU6bAI6gbL75Fk2K2SaBMYvBE7LrNygxtuYmSWzqROzqMTlhVxqo56Uftt
	AHX50F5CNB7hKBYexxtCiqf1lGC+ew/QszLEVeJ0r0DqyPL25+bKeZW8WlvXDzKUPOU/X0VkSfk
	sXEucYPwmIG1A3kD/uqBY4KXIs8hgFGR4YpZYb0iVy5gQLvoTKPAGW3CH+NRa3Pt9pAM5HWQlT/
	Mwqgbxe5jeDHAJ5c1CmEYLDeJ1GDP45rv9yCgsT7zoQGN2UAft2ehBnXPdB+GtHgQ4GkcAG/2MC
	z8gtG7AUjBu5qw9emdW9R3m2oKmwZtmI+yM96P5wJ+dn6ORQt1US4zNCdmjgTVS34ccin/1IlP8
	iVEMBNIsXEbS5dUKx5i8+2NewME6NLqnL36yoy1PvxHN6eyiJauXXakTahaJo+xNWmLqmpMe6OL
	GxyMMlRlCfBS2py14YW3qus03oWGypO8xZx8WhyuqohOoBb0/erjIi0Mo5Zn3R3+AE7YLrWb7do
	NHiB4xSzX7/YF9jvZGEhb/vhifxDhksJjC5UVrKmzhoOh5H5w9lhnCrEqGLT3U6EETP7kRaJErn
	hUKyoo91bO/nJs81bJH4qGIIVziJQOk=
X-Received: by 2002:a17:90b:4ec6:b0:3ad:1b31:92d8 with SMTP id 98e67ed59e1d1-3b5e066c4fdmr12233890a91.60.1796743303074;
        Tue, 08 Dec 2026 07:21:43 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:42 -0800 (PST)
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
Subject: [PATCH v5 07/30] dmaengine: fsldma: migrate tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:24 -0800
Message-ID: <424962aa6379ebef8147255916fefdc47e36497f.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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


