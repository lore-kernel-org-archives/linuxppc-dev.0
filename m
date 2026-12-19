Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3389D606A6A2
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 04:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPwo/ZKn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrs8T6hXZz3bX3;
	Sat, 19 Dec 2026 15:33:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::2e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797654793;
	cv=none; b=nPcMDf4/3TSGcVC8ZCQDhPpuvzM1h4U+MfHirqHyyXpFm7/ugcpY8NVTh2Wka/AfZCpFqpjd2PiNEcUYQXOqSscbl99o8EKpP5zZbqrdM14jESDgvSSyoWFvmVCfN6LkegLNWlDNcXOgU6ApLEsDFsKfpT1KUElOr6g27l9tW2HbTI076VqW5CvrXd1P9b1iqVkxJ3w+MZXOLYJybvZftNa7F/q7tOhIQpytfT8a3NVx7Wiydh9FKu4MvYKVFymxI95CW3RIAgBwp22YlZvvvz7klGqaJr2ct5PJfsoJeTdDijtEdQubLY57CxMs1CcfReGGOD9V+V6W46RmfJHTiA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797654793; c=relaxed/relaxed;
	bh=Gwa8Ld1/r8+0gsj42eguoq8U2cwgtaeX2y6gRDn4dEM=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=aFY+aaHow7VyJJ9vfdta9iLOi/qd50gHr20GQaWdt5AHD/7Ry1ZRya76mkSFmz/+B2azcxOSdwJCjW/Q4lbBE814KhnUU7tLud/Utbaf1HE6w1VrFQD+ULbWoI12/rIzCxYqpP3yemCyU4H3rW3tGifvliRyZ/mpMTj6JxFUiXX3d5zLqqPBhyOWq0V6PTa9u/SQDz8mcD835uEJXlpfqrcyUb3vDB3Dn2nw5R+95cuGn3tMX1gM0k6pxUHktxln3zdCPsJT45FfcXv6vrOeMVxqhFMaFB+LIKjNILkUFwTk8EydxHPIqJXVt2on7FlFDZzGHQ0mQN1hMx51h+dyHw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPwo/ZKn; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPwo/ZKn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com [IPv6:2001:4860:4864:20::2e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrs8T0x5Sz3c9y
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 15:33:13 +1100 (AEDT)
Received: by mail-oa1-x2e.google.com with SMTP id 586e51a60fabf-5102fa0e0ddso721459fac.2
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 20:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654786; x=1798259586; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gwa8Ld1/r8+0gsj42eguoq8U2cwgtaeX2y6gRDn4dEM=;
        b=IPwo/ZKnBHPvXhzxJt8EbC7vUJkO7f6OkbzzQWRZuMBKTxyxnwviLp+hg5VmfFIPzM
         QXEh+E1elIgWRi11cyJCsuHVuJZE1LngUmtNpXVBMvWl2obTV/KpQQjsrYfrTNq6Lzr8
         xoexYhtgmA8ALjbZSfjQFZRECktp+X7Qn7fua5ADa9+7Rm731+bBiHKK8f6g3pewDU9T
         /ncTHIAKgEGIJdQ1WcQYQ/tmwQGOfBfme4tuv2xf770Whsdm9t9OuM8KD7Xt94VxzkUF
         bYn51StItUCdqkqqohSjWpVuysXs3C+Ly/BpWlSBf9O7KMI3CBRzWSspUoTI5VYcED43
         XLtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654786; x=1798259586;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gwa8Ld1/r8+0gsj42eguoq8U2cwgtaeX2y6gRDn4dEM=;
        b=rAJoV55CJWyb4QY0m9NLJWO1g98UJtdLO0BK6dMLvGer7rUhsOlRYcEdx8+ddvYcSk
         qXrH3o8rDNnYs8tvbD5otD7OQv3xowfN7SzNqRighiI28RnyZ7TkYtnVMUnrCOfzzso9
         PeuzP//OmmRQz6ruOcqCxKbjZubKiRpisyG4F73a5LI1bDQYHV8tXSM0CW6NTWzzfe/0
         9mXSH6XSP/lNmyHAWO4UcV+BfzomOunXUJV/4qwDFySLW+ThQ0Lpl+RKTidVcjkTpAia
         m76DSnB+rZ0yJz9HuqNvVZeRPNWo0q/aeCrXS4D334r0qARukbXib0v81gPEahyKLrO0
         nwAw==
X-Forwarded-Encrypted: i=1; AL+hErEjL+nurN44DmSgyJRGUUUZoomie9GalFIq1ynJTbqWvLY3sUWrsuPI9Aku0uQLGr5BsvSOPElK4JBZ1h0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEO6W0IvsP2likLoUXjbMKPmCdeUybFRnyCPK4Tt+1maWY7NQEP
	vvnhGgNIdYXV5oUjEWRDtoluGlq1FgnXpgUt4j4TRMV9ZeoFbIzta5ID
X-Gm-Gg: AZFdTZeTijDoibJ3FDxEDYOYbbSmtRn6NiP1oYDnfWnV+fkETWYjFcjjZPOaWmLGhdr
	KZp1Q1IGt/gVOjEtrrKj2IQqIiudF7STQ82GijghH597fAPnw9udHDhXKsnR0EQpNBcKqcUNfom
	pM0bgykkGeCmn50cC91L/8TIDC6SK/N/7KcR8pb3y+xQYnqnGjP1CMBtlfiAEerSwGsCvh+ayWd
	CrYbf9MnyssJNdAVOnkF+NluBAZCVb+qPVDys9d+4Zq3raAeDJQh6M+nUoJnl1KaOdGhK5GSD69
	618TiiNzLqGAPXcY2Lrm2LORVwARd1kcyfk0YTPcAH3C0VTmZSCZLJZWwNMJD9WKIQ9Oj+AhAhK
	nDU4guQUnWr12CCwrSTcJaTtROK4n9bRXcKd2pDnlqsimBr4etZzzvW+uI531z1QTxWIDzhXohy
	EFROYP6taLATZGWvy5DlJFeO4Fdv4cYsIltgntjhtUK4M1RavbBsV8DWEt8q9D+3W30vAOLWn5E
	rfsifjF9Qn7qpUhUS+76rxLGAx63okjIzAezUPuaneuf8gziB2Xf4iHuTE9KJOPD/QgKK0ywTgo
	tvtt5Nb9c61Pvitjd5siQYWSwZLa3jnO5fBe0m232/IW4+rOVQYv9pVvKmLpLhHOzkWt8YhjVio
	g87Wz7IyXtON/mCEixkOCxTsy2cVhTKXTLaTZQ3oioN5H2DXNS8PGrPXPlrWZIPkViOC40O06rO
	v3FwuCOFPDNWPX07w3FDqYwOB8aldUILCoH8fMrMRvVWLaLeEGkRm47CgoqHRJIYqktmv7z469R
	kj8f9a3DoxFR8rUFhMzKA3qKQ==
X-Received: by 2002:a05:6808:1a27:b0:54f:c850:fa53 with SMTP id 5614622812f47-5854195b4c0mr661658b6e.17.1797654785857;
        Fri, 18 Dec 2026 20:33:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:51 -0700
Subject: [PATCH v18 01/15] dmaengine: mediatek: report unread UART RX bytes
 before the interrupt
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-1-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Lino Sanfilippo <l.sanfilippo@kunbus.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 Sean Wang <sean.wang@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A UART switching from DMA to PIO can read newer FIFO bytes ahead of
older data in the APDMA ring. Until the RX interrupt runs, a status
query returns the previous transfer's residue even if the active
descriptor has already received data.

Read the hardware's valid byte count for the active RX cookie. Take
the channel lock across the cookie and residue checks so the caller
sees either the live count or the count saved when the interrupt
advanced the ring's read pointer. Keep an empty interrupt from
completing the descriptor with stale residue.

Clear the active descriptor when terminating the channel, before
freeing it, so a later status query cannot follow a stale pointer.

Fixes: 9135408c3ace ("dmaengine: mediatek: Add MediaTek UART APDMA support")
Fixes: 2537b40b0a4f ("dmaengine: mediatek: do not issue a new desc if one is still current")
Cc: Sean Wang <sean.wang@mediatek.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: dmaengine@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/mediatek/mtk-uart-apdma.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-uart-apdma.c b/drivers/dma/mediatek/mtk-uart-apdma.c
index bf242c4c262f..67666a067819 100644
--- a/drivers/dma/mediatek/mtk-uart-apdma.c
+++ b/drivers/dma/mediatek/mtk-uart-apdma.c
@@ -208,7 +208,7 @@ static void mtk_uart_apdma_tx_handler(struct mtk_chan *c)
 	mtk_uart_apdma_write(c, VFF_EN, VFF_EN_CLR_B);
 }
 
-static void mtk_uart_apdma_rx_handler(struct mtk_chan *c)
+static bool mtk_uart_apdma_rx_handler(struct mtk_chan *c)
 {
 	struct mtk_uart_apdma_desc *d = c->desc;
 	unsigned int len, wg, rg;
@@ -216,8 +216,9 @@ static void mtk_uart_apdma_rx_handler(struct mtk_chan *c)
 
 	mtk_uart_apdma_write(c, VFF_INT_FLAG, VFF_RX_INT_CLR_B);
 
-	if (!mtk_uart_apdma_read(c, VFF_VALID_SIZE))
-		return;
+	/* An empty interrupt must not complete with the previous residue. */
+	if (!d || !mtk_uart_apdma_read(c, VFF_VALID_SIZE))
+		return false;
 
 	mtk_uart_apdma_write(c, VFF_EN, VFF_EN_CLR_B);
 	mtk_uart_apdma_write(c, VFF_INT_EN, VFF_INT_EN_CLR_B);
@@ -236,6 +237,7 @@ static void mtk_uart_apdma_rx_handler(struct mtk_chan *c)
 
 	c->rx_status = d->avail_len - cnt;
 	mtk_uart_apdma_write(c, VFF_RPT, wg);
+	return true;
 }
 
 static void mtk_uart_apdma_chan_complete_handler(struct mtk_chan *c)
@@ -256,11 +258,13 @@ static irqreturn_t mtk_uart_apdma_irq_handler(int irq, void *dev_id)
 	unsigned long flags;
 
 	spin_lock_irqsave(&c->vc.lock, flags);
-	if (c->dir == DMA_DEV_TO_MEM)
-		mtk_uart_apdma_rx_handler(c);
-	else if (c->dir == DMA_MEM_TO_DEV)
+	if (c->dir == DMA_DEV_TO_MEM) {
+		if (mtk_uart_apdma_rx_handler(c))
+			mtk_uart_apdma_chan_complete_handler(c);
+	} else if (c->dir == DMA_MEM_TO_DEV) {
 		mtk_uart_apdma_tx_handler(c);
-	mtk_uart_apdma_chan_complete_handler(c);
+		mtk_uart_apdma_chan_complete_handler(c);
+	}
 	spin_unlock_irqrestore(&c->vc.lock, flags);
 
 	return IRQ_HANDLED;
@@ -324,13 +328,23 @@ static enum dma_status mtk_uart_apdma_tx_status(struct dma_chan *chan,
 					 struct dma_tx_state *txstate)
 {
 	struct mtk_chan *c = to_mtk_uart_apdma_chan(chan);
+	struct mtk_uart_apdma_desc *d;
 	enum dma_status ret;
 
+	guard(spinlock_irqsave)(&c->vc.lock);
 	ret = dma_cookie_status(chan, cookie, txstate);
-	if (!txstate)
+	if (!txstate || c->dir != DMA_DEV_TO_MEM)
 		return ret;
 
-	dma_set_residue(txstate, c->rx_status);
+	/* The IRQ advances RPT and saves the completed count under this lock. */
+	d = c->desc;
+	if (cookie == txstate->last) {
+		dma_set_residue(txstate, c->rx_status);
+	} else if (d && d->vd.tx.cookie == cookie) {
+		unsigned int valid = mtk_uart_apdma_read(c, VFF_VALID_SIZE);
+
+		dma_set_residue(txstate, d->avail_len - min(valid, d->avail_len));
+	}
 
 	return ret;
 }
@@ -432,6 +446,7 @@ static int mtk_uart_apdma_terminate_all(struct dma_chan *chan)
 	synchronize_irq(c->irq);
 
 	spin_lock_irqsave(&c->vc.lock, flags);
+	c->desc = NULL;
 	vchan_get_all_descriptors(&c->vc, &head);
 	spin_unlock_irqrestore(&c->vc.lock, flags);
 

-- 
2.53.0


