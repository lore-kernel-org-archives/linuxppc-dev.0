Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0907C606A684
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 20:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kd62NJxI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjvK112s5z2ySW;
	Tue, 08 Dec 2026 07:46:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796676389;
	cv=none; b=YEipWUSEcsBNuXqj/0hJSr2etMoXGXjseeANU4EBB7WeISJ1wwXm/JDSOKLgEVvJNtWrgJ/M/K/D8BW9KHitsasSssMzFAIWAQgJ9L8Zc4hc9KNOhcGzI0yTKGnzpbm90xioTRhNULPn6xpSWfx/IFQTUUaE1BLI5LtXImqMDitWRs2wEDkZKXHFw9sX67PgU/E78tm7BMlNOHegiWWbVFXciE01NdZPzIzslUueq+ODCegVzSFtl2Tmu8sbosMpCn4E8D7ej2gx4Gkb/aUvm4jSZaD7PLCy9Mk+bQEJWpoG/Qtu3yaGXsWvzFrlWP0Bxdodt+3QVR5mWw6Q1Ts+1w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796676389; c=relaxed/relaxed;
	bh=GY1V7kkIQ/MtJsYzajairsHIZxZm3okPi+bqkldrKSg=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=OMc5nhoKRd8H7557B3MuQ6QdKNzRYQ7CiDXHNudyZeSKbM1UiQ1C+H16SvwRBjQHRi1euknx6oWii78PttdoQkGT3QKoxbEW2g7IVYQ+iXt4CkVKROao3VWxQEPa2N+lvFhy0G0E/jbbhHOFfBdodIrSJ7PIgXYhrfgvdBtdg+28B++pIGy3zTJkfDQuhOia/tv3DcSnO+nkScXuPRrp9UzU3sUczGfii3KqyMPR/pPi4PxhKGy5HqQ6ED6SupuHOrqy8Niq+iwM0l0zOVf2A3cd2pLJx+rYvkzNAAAc/BS0Fq7Dp7jGxjexfSOKJSd9mC3O7zfFSUzzxHG14pKM7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kd62NJxI; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kd62NJxI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com [IPv6:2607:f8b0:4864:20::c31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjvJy6vzwz2xkr
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 07:46:26 +1100 (AEDT)
Received: by mail-oo1-xc31.google.com with SMTP id 006d021491bc7-71c03f0e077so888018eaf.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 12:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676384; x=1797281184; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GY1V7kkIQ/MtJsYzajairsHIZxZm3okPi+bqkldrKSg=;
        b=Kd62NJxIyRWo/9uTpWT4YXn35gpmE+BNKBF+c4RxVs5QvyWRgXqSRXiKOvhM8HR8QT
         VV2UXMsbJGpgHOLYWceahQjoTei8kubamYQCfz8bzpy0MwoUbDqIj0i8PmS/hOI1b3oy
         JqFpIjcXj1htxbMMZ5Hyw7G4jjaoRpbvnUJkxBLSX3L2uaZYwhkhloygfKGIsMhO5wi+
         VXM3a7s8vUheb/9ytEDR4vdMJjYqf/bo9Y9AKFCScsVbyJ0xy1SE8B7D+LlCKx/9hwAg
         tfl4HKjSVO1JBl8C0HhS1dEs+lxyPMGlGhkusZZgt2NYDU8tboqDvvpgfsrsR03KWHqU
         zcuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676384; x=1797281184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GY1V7kkIQ/MtJsYzajairsHIZxZm3okPi+bqkldrKSg=;
        b=sNTZ++jWoapHC9sqg/jClpA6boDZzvFTjAEIH1HdCIY0Tp5wkKAmPgRls46q300zdd
         JphU46wbSyPr4WOK5fEgkbUdHbPvwkWMBFKjDKOPYSHQtdCzohc9JmhZRwyqI28T6vEg
         pxPBAsFMUiK1U8Sbc3KJSSvrHkBdd9o2MEBblQpMkdeAx7Rczk8yQf+pXwfMLbBAcXRw
         R4uR14c5Ppgnn1Djo4NMkNRCabYODRTybBo1qZw6WPXb2q2Zf9F63uq265bf08ijQjIc
         zLaZVpp8siB6HYGxGuC/axGJx4cbAOxb1I5deSe0PWZeuGmpc8abz7I1hyTBqkOiJd6J
         BpFw==
X-Forwarded-Encrypted: i=1; AL+hErHpkYsPj2TjC945/nHJnpUzVw9pzBcjzydFLln2Xw98b8R5ZdnHnGMR7/4E7LwR5m6TzNh/q/sq0/E26yE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8DxFkoU8W3frU1GFy1YiwasSnSFkdO3HpChS8oTU4H/by2izuA
	HIhwsAo1qjqMTUB+4cDKNbgPA9v5yjSGhImYex2+umvsOyKPvfGgwvJz
X-Gm-Gg: AZFdTZdo1arwh2cpjycCObq/+e6qYjYaLZPUq6Ru7RNVjY5ZlY3yBVRYEHO/ipdgg52
	p0K/FCoX9jPN02i61XAcAynUb5FreDtI989QnWIOyYvUrn4hlgnob1S465tl7XxNrVW/L1Fvu4C
	SWqdKGUiR/dBhoO+u3U+/JiyDT73T40h1BMXf+t/Xb7Lx9zjZAKZBoQ77M82Z5S+kd3fz20Fn5Q
	a2GlHgl0a9vlCfCkoR5xe9bFXwJymHeSNlJFJz2xMNJJ/DrsIgugI3JJhX8TFDqaDTb2Gu/hsS0
	hIOGCJchBE4uzH5AzvPD0/Td5MlRkumjVBIO87GhzJ+sb33c2PK4243mXVlcuDHdHHu0M1CzPKS
	I6nH6ifgTuF10tfu6/XcUpceyYppAILqCoTxOACGKWgFfNO91YnByuee9/kkwfMqnmvpq8O6eEP
	2dop7cKXW85PRboHue2UXni4yMx0C28avjtCC4jMpTqVrSAvT0abX3M7l4DAEPTrbs7N2XUFpj2
	81coTEgtQndEwTIDrtjQDoir294syXm+3iw5HJ+ktFqn9I7qIMjoTc5Naug7u4NT3dD47VH6ZUj
	ECc0nsJhtuZXn0oLtm6t9tKz4MO+MbKt4JVH9p4+OgjFX10B9nh0SkU08fIVrYiXqCcGcNS7+D/
	qtOIWSYciwbNMCQY7WeTzJb5kLgynxb6lHT9b+UQOwcQE86nYWRiXBUJsvWKT9Tr8r/dcDkV9LP
	gnZDqgGlz0C6zPUL3rSLw/MOIzlGeVp8+dHVwER/LaP9G3PLNr9wgkn/g=
X-Received: by 2002:a05:6820:c751:b0:71b:7d6f:d400 with SMTP id 006d021491bc7-71bf2038cd2mr6061039eaf.22.1796676384293;
        Mon, 07 Dec 2026 12:46:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:12 -0700
Subject: [PATCH v15 3/8] serial: 8250_omap: serialize RX DMA completion and
 flushing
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-3-89aa2d4c614c@gmail.com>
References: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
In-Reply-To: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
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
 Timur Tabi <timur@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When shutdown or runtime suspend flushes RX concurrently with the DMA
callback, both can account the same transfer and insert its bytes into
the flip buffer. The callback holds the port lock, while the flush paths
relied on a private RX DMA lock that the callback no longer takes.

Use the port lock for completion, submission and all flushes, and remove
the now redundant RX DMA lock. During runtime suspend, try the lock
before resetting the UART or changing its wakeup state: a port-lock
holder may already be waiting for this PM transition. If the port is
busy, leave the hardware active and let autosuspend retry.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 53 +++++++++++++++++++------------------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index f89eaf9962e5..cb4b95bf7113 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -147,7 +147,6 @@ struct omap8250_priv {
 	struct pm_qos_request pm_qos_request;
 	struct work_struct qos_work;
 	struct uart_8250_dma omap8250_dma;
-	spinlock_t rx_dma_lock;
 	bool rx_dma_broken;
 	bool throttled;
 
@@ -771,8 +770,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irq)(port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -898,7 +899,6 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -911,6 +911,8 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -992,15 +994,12 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 	struct omap8250_priv	*priv = p->port.private_data;
 	struct uart_8250_dma	*dma = p->dma;
 	struct dma_tx_state     state;
-	unsigned long		flags;
 	int ret;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
+	lockdep_assert_held_once(&p->port.lock);
 
-	if (!dma->rx_running) {
-		spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
+	if (!dma->rx_running)
 		return;
-	}
 
 	ret = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	if (ret == DMA_IN_PROGRESS) {
@@ -1009,16 +1008,13 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 			priv->rx_dma_broken = true;
 	}
 	__dma_rx_do_complete(p);
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
 }
 
 static int omap_8250_rx_dma(struct uart_8250_port *p)
 {
 	struct omap8250_priv		*priv = p->port.private_data;
 	struct uart_8250_dma            *dma = p->dma;
-	int				err = 0;
 	struct dma_async_tx_descriptor  *desc;
-	unsigned long			flags;
 	u32				reg;
 
 	/* Port locked to synchronize UART_IER access against the console. */
@@ -1030,8 +1026,6 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
-	spin_lock_irqsave(&priv->rx_dma_lock, flags);
-
 	if (dma->rx_running) {
 		enum dma_status state;
 
@@ -1044,16 +1038,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 			p->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
 			serial_out(p, UART_IER, p->ier);
 		}
-		goto out;
+		return 0;
 	}
 
 	desc = dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
 					   dma->rx_size, DMA_DEV_TO_MEM,
 					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
-	if (!desc) {
-		err = -EBUSY;
-		goto out;
-	}
+	if (!desc)
+		return -EBUSY;
 
 	dma->rx_running = 1;
 	desc->callback = __dma_rx_complete;
@@ -1073,9 +1065,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	}
 
 	dma_async_issue_pending(dma->rxchan);
-out:
-	spin_unlock_irqrestore(&priv->rx_dma_lock, flags);
-	return err;
+	return 0;
 }
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
@@ -1535,7 +1525,6 @@ static int omap8250_probe(struct platform_device *pdev)
 	cpu_latency_qos_add_request(&priv->pm_qos_request, priv->latency);
 	INIT_WORK(&priv->qos_work, omap8250_uart_qos_work);
 
-	spin_lock_init(&priv->rx_dma_lock);
 
 	platform_set_drvdata(pdev, priv);
 
@@ -1795,13 +1784,20 @@ static int omap8250_runtime_suspend(struct device *dev)
 {
 	struct omap8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
+	bool flush_rx = up && up->dma && up->dma->rxchan;
+	unsigned long flags;
+	int ret = 0;
+
+	/* A port-lock holder may be waiting for this PM transition. */
+	if (flush_rx && !uart_port_trylock_irqsave(&up->port, &flags)) {
+		pm_runtime_mark_last_busy(dev);
+		return -EBUSY;
+	}
 
 	if (priv->habit & UART_ERRATA_CLOCK_DISABLE) {
-		int ret;
-
 		ret = omap8250_soft_reset(dev);
 		if (ret)
-			return ret;
+			goto out_unlock;
 
 		if (up) {
 			/* Restore to UART mode after reset (for wakeup) */
@@ -1811,8 +1807,13 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (up && up->dma && up->dma->rxchan)
+	if (flush_rx)
 		omap_8250_rx_dma_flush(up);
+out_unlock:
+	if (flush_rx)
+		uart_port_unlock_irqrestore(&up->port, flags);
+	if (ret)
+		return ret;
 
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);

-- 
2.53.0


