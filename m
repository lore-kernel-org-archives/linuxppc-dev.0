Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23C1606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 10:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eld4bk34
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgnBS67Jgz2xmV;
	Fri, 04 Dec 2026 21:03:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::236"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796378608;
	cv=none; b=JUN9Ipt5Hy5barP5Cj69ywX+0O/OqU6v/IW1LZuIqwPGWRzhwacAa3vgLipcLrdO2ZrIG5UZBApOYUpPSbx6awIF7hw8aGq0fJgkQZykDqyahG6IcnBBtXAHVigoGdjMsL18n/ZS4oiKS5YKMEcbQBqaEJMvb4r9azkpnxX0pzT6eNaZJXLmIrF5XhPt84pCK2dLfE0PoiFoU51W+2s55M8HOYiptI9hFqSln9RHXcL7GEs6ITuLDVbXeUuKPWKhpkoWjscLC6hxA6GPhUfBY/6A8xWsMuOqGOPbnzx6q72XdnoqA1LR/fYOFBbCiWvQlBL0lErzxDXyV499rXl1RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796378608; c=relaxed/relaxed;
	bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=P7OMq/fdAdlsp79d2qNXgCcML9aYfytYrgZBLPEcb5RUtaJdUvVEoQdCsP7FJsYWYkdXxs6kkZ1IK2/wDjLb39FJCh9S1NsZn5PihzBSLMzk6VcYKGsxd3aHojSfMYIG4zlynOPn+NCaqKoY/uT1+dJ/3Y9SqQYB/zbLxmqeRPF6m1qAvd2Q2EAZ4QUEK5IlGLFNscQaQWx54+xLm661BQhXH3dSU/TupZYmkdxAeOLuCn16QRmqcFIMOF5oXIblHpvsUe8TqzPifmVLOw/GEOYfowyS5BKx1RYze8YTrEEm2iYmEH1cYrPeEunN1h6sRFRHD6XyfwprLwTwCAY63g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eld4bk34; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::236; helo=mail-oi1-x236.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eld4bk34;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::236; helo=mail-oi1-x236.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oi1-x236.google.com (mail-oi1-x236.google.com [IPv6:2607:f8b0:4864:20::236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgnBR3Vchz2yS4
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 21:03:27 +1100 (AEDT)
Received: by mail-oi1-x236.google.com with SMTP id 5614622812f47-4af81963f35so552203b6e.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 02:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378605; x=1796983405; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
        b=eld4bk34fPBkhtRCT7uoBm4yqts1+Nh2lJ5lAdcc42LLq/ibq/7OrUCQmYoT1l8/Aw
         Zwm4Xvcm/O+w5WsViDGSJXla9gTU8OHqqdJqRezXh8C3L3ZQtUfCkpu3Li3m5xMxPVY5
         JE7HVB8nSIDUdrCHENW2oUquB3OHgnciGjwnVMnzHHxxWXOBAg1rrXsDxKWqgcjTW5V0
         mr13lOHQDhbzEARWPZYCz5NwAizWlD2m7v0ZOcDKZp4Q1HjoFjMRrJOsc8FnPVewY3cl
         siTTFvbfGsulGL+QfWmDDsOm0T1EFwDLJZHQEHpwDpQ8PYpKB8eI9sv8xWJ0UiP2s7jr
         xSDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378605; x=1796983405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yOfgauObaf3xbUacdNW+xyygUkdWPJwVUp38uCIB70E=;
        b=WtOKCZ2ADNy67gIQz6xUAUZDfBr+bDIEyFe3bFXQPf1ZgF6S7FveJAz9/r0BKjN4XA
         735DNd3jaLpdX6HpJsO11xPEcnxYBQ/Q7dKs41mikUI3DrFIWYoKJD36cP+5Q2PbF/RJ
         Ce27BhEuM94nHKDYlRcR8lUcLtVUS4t0w3zLts/fqP6yYHosv0v43i39FtLk8VyYCIvN
         uEX4RFDEE6GDigJ1lwAKKCURdygj+E1WkbtjKk+ytt7JrfG8wfh9Y6twvEAKNd08R66f
         5P09axXaN9x0W43leLJTOqYQec5si8HNesQIA/1+iXqos2XXTYZHGCuB9RII6n8RflVN
         ALmA==
X-Forwarded-Encrypted: i=1; AL+hErFCw5picWLAAmFPKHKvk9EZvvPu3JMTsu0R73gRKd+yK3fGevaJ6ZKRHVDpGcpq/gEPCFblpjZsDpP6DTc=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/kPXsH9rXVLEwe+b5BWHdk2o0VwQ6JWNCGoG/R1KKnokxkyH6v
	yboMK8SsZx0B9g2oHHHMuD3mJ/sNhmmU9GJs0SzQZNL6FxGGsbWFI3Nh
X-Gm-Gg: AZFdTZdAN/qidqre2HAF/V/d+yIAu69grYU5joM+urQJIFja7ACHI5e3l2/PNBkOAfS
	uuLL8Gm0lYoOtU0JVsGMkpXuiZ1WcbyMBaegjjDVnbHNIz5DshvsoIzmw/GyoDH7jtfgPCeOHCJ
	CYKy1UGlqz3EOFr9ZTWt3d/Ws3DmD2+o5A7QNoWrRetX4OErAZKZZ0VgEAXul/VqAuGDRjP8XpY
	4zHEVo694H+4urN7+VzjkWh1chonRllmNYY5CErqXKULn02nfyufkJvReBcK+a31vwA07F3Mcyp
	ptYeEAih/e2ZGIVWOqXPm5D20L5AXKifxdCkbHa+ImMhCWwoFRsSQ8dIaEceuy2TXJTndecsvdU
	2l57OnUTIq5JKz1T7kwFqmCdqfqQE7aXmpHJuJV/3/zULmXWnlBZF5VHUYiRTo5bLDoWj3OaFIT
	LXQ7sx8aeJ9/YxZrGCTFfEQzrDkoV5fiXmXjv2rpOuxoBjiDtmB5nvBMYsSDsrDNcWhvfA4BlrX
	U5ZfGvKmP/Far3mqxKCt5V4jHIlmUi3xbFH8KTB6SmVE4wVkMHK8Fkn6UIgVv+5fXV0qq4aknb0
	5cJFrN16vIl/NwU5RQaN/pNcRdZ6suX6WUmghAR5rIPXju01PSis+5A7hOyIx3kbgWvQWoHhTAv
	sC0wDvwnFOvRgl2cdxegaif3ROfXEr1Mn7XGx48zxwoFSZkhVahoHmTs+HYtNb87t/Szf15D0dt
	CoA1pqqRa4dCm6g+fQGNmgx7ypqyfdVfx2oB33KXyVwQ0Z9aN/sqkdqZg=
X-Received: by 2002:a05:6808:4481:b0:572:8f69:6b0b with SMTP id 5614622812f47-57f206020a4mr1321728b6e.25.1796378605313;
        Fri, 04 Dec 2026 02:03:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:12 -0700
Subject: [PATCH v14 3/8] serial: 8250_omap: serialize RX DMA completion and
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-3-b691fec8097d@gmail.com>
References: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
In-Reply-To: <20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com>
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

Moving RX DMA locking out of __dma_rx_do_complete() left the DMA
completion callback calling it without rx_dma_lock. Shutdown and runtime
suspend flush RX under rx_dma_lock but without the port lock, allowing
these paths to overlap the callback's buffer accounting and flip-buffer
insertion. RX submission and UART interrupt handling also require the
port lock.

Take rx_dma_lock inside the port lock in the completion callback. Hold
the port lock around the shutdown and runtime-suspend flushes, matching
the existing interrupt-path lock order. Assert both locks in the common
completion helper and the port lock at the flush entry point.

Fixes: 789898416749 ("serial: 8250: 8250_omap: Move locking out from __dma_rx_do_complete()")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index d18dca27a4c2..5e8a5aafdb6d 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -771,8 +771,10 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irq)(port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	serial_out(up, UART_OMAP_WER, 0);
 	if (priv->habit & UART_HAS_EFR2)
@@ -898,7 +900,7 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-/* Must be called while priv->rx_dma_lock is held */
+/* Context: port lock and priv->rx_dma_lock held. */
 static void __dma_rx_do_complete(struct uart_8250_port *p)
 {
 	struct uart_8250_dma    *dma = p->dma;
@@ -911,6 +913,9 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	int			ret;
 	u32			reg;
 
+	lockdep_assert_held_once(&p->port.lock);
+	lockdep_assert_held_once(&priv->rx_dma_lock);
+
 	if (!dma->rx_running)
 		goto out;
 
@@ -977,7 +982,8 @@ static void __dma_rx_complete(void *param)
 	if (dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state) != DMA_COMPLETE)
 		return;
 
-	__dma_rx_do_complete(p);
+	scoped_guard(spinlock, &priv->rx_dma_lock)
+		__dma_rx_do_complete(p);
 	if (priv->throttled)
 		return;
 
@@ -995,6 +1001,8 @@ static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
 	unsigned long		flags;
 	int ret;
 
+	lockdep_assert_held_once(&p->port.lock);
+
 	spin_lock_irqsave(&priv->rx_dma_lock, flags);
 
 	if (!dma->rx_running) {
@@ -1811,8 +1819,10 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (up && up->dma && up->dma->rxchan)
+	if (up && up->dma && up->dma->rxchan) {
+		guard(uart_port_lock_irqsave)(&up->port);
 		omap_8250_rx_dma_flush(up);
+	}
 
 	priv->latency = PM_QOS_CPU_LATENCY_DEFAULT_VALUE;
 	schedule_work(&priv->qos_work);

-- 
2.53.0


