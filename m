Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96C2606A69A
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 10:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9BKu1uU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgnBP4jssz2yD3;
	Fri, 04 Dec 2026 21:03:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::236"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796378605;
	cv=none; b=RLHGiT+fgfTMGqyTf/uIF7nRW5QWS5CWXpeLW6NKWNHfQlnUkl5jwMTBAIyYeJf8zPtODytSM0gqJys0z1n27PNceqXDaW8f0lCOfM1KaYdr/hlH3MubWIc8s2fOYpmriNnZevtCeNmabZ3v957zvOLestc6Xlh1RBILfA8gFu0lcJ7CeS2ljWkUnm9RKuzREtTXQFxyWduCwPesOZ0qkT9ut7THhIdpQWGFTAmWcwJisplJmIqL79lC9JQLLCvCE/2bbL3c3o6///wlqgNV2zRS22TDdIuxmPF42MZ5tWsXFcZ92QgLaDl1q5kbRHCdYgTpF1LbqHMcM7zj2aDIbw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796378605; c=relaxed/relaxed;
	bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=IlTINa9kazRvQuIWTA9hx4lQ235gGid1QLrSXHQ0/pmVhZL5Tfh+hAj09zLgITqoZsa1uXG5gUvn4PKpxdES+Dby/WEfr5Sw/uS/W0I9oeULienZsrvmWK8kd77/sgAaye3BajzkMmQKktOg6NU1KHvgLy2JMIo+6tpUs/B/nQF8ji9cmqFHjYyUu2dnVQEh0wSnVamKZGWecNIQ0fZIAdrzMjE9wSqODNHF5ZNMKHVA2QLePgZT6d+RRuXUlUpJfbn6Ib1b11+pKDWKKOpc3fl4axcbUYGu+9kqTYyFNJJZ5ijUnUgHyu3smckhmIbkRi21lAKsrTx4/WUccADaxA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9BKu1uU; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::236; helo=mail-oi1-x236.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9BKu1uU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::236; helo=mail-oi1-x236.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oi1-x236.google.com (mail-oi1-x236.google.com [IPv6:2607:f8b0:4864:20::236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgnBN0Hrtz2y2J
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 21:03:23 +1100 (AEDT)
Received: by mail-oi1-x236.google.com with SMTP id 5614622812f47-4c5d8c7f326so341076b6e.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 02:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378601; x=1796983401; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
        b=b9BKu1uUn8TjaYcXHXuhmqbhLmDCQJYq5tKhSfmQ5ONWqR0gDON7dwaRHfn4ip3NDI
         6F1w3lWZ94OgDZQqYq89MLkqBDHOiLmuL5Y68cjh+pPQej/zvIcMJ2/ehCwqkrEGpPyC
         cVZtJ+affODLbHoBxL2uZYIiSBZvIZRU4TFM8/MMQhf6cfuEr35ycCoottSx1BSlqjfd
         rnxufD1lDzoTpj+G/yVmhqkWdzsjV+cKAaXPeBQ/0QGr3IjD+HDEPkPXlGSmuU5eZip0
         ZF0Il36aKZzvov2+1WxGrN7XQGs3HpX7n/+9V7a6SzfEMj2nHfBR9mqj/GYU4d1T9DYc
         1xaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378601; x=1796983401;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=omHqD60FAGwrNKe8TR49n6n3ORjjzDb4BMCf9mwrdH8=;
        b=B6S3PVsHodulqEgOpE3xvK9AOSZB4VZsBTxt08TgTAVJZGJL456SqyrENe47rPCR+m
         UsiUNW/72Y1qUrhrqsykwslFaptZ/4WMixCHE3rNjLbmKunvKxt0Cmzr6mb1X8MTpy75
         uj+17kKjgWkQ9cZuaeIMk0mGnqmlC43b4AKXt8N2uVdfh96cKS0oHzuzgF/YEz0j5q+o
         JCCPdl6tXvKhw/Ru/pjGiTIw+TFCVKTcBCLh62jza3EEj2MYebDQmqeC7kT4o+oALTz+
         4GKpxK/zheOVUuoI5z0PVVDV1jfhf4mAm1SqOy9hJ4tUHbcp6y9A/rKSehwaIBcSJXmA
         LhmQ==
X-Forwarded-Encrypted: i=1; AL+hErGmCV+I3UprhNXZae7RhBKTpWC17UOB92xMJVbYb7xzsx2MVBBjRuPjOkEYh3IG3c3m+KYHIe6o0y17Yw0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9n7JcMQPXCVIyfWTcPMJhKQuVTrT8JySMrrxS+3hj/eaJnpNas
	xjGoAsFUCfUl/4QNSDgUOfG+odGMTf1tefrhNj4LyYQ0m0ElXS6OV5jZ
X-Gm-Gg: AZFdTZc8RfeDvOirrziZoBAOn745bIaBgVgUSPHdXg43CzS/JeOfjNn7Ws3fsoRynl8
	w86o5fG9Jn9Sm/TVOlUMhBpp1RH0mnMobVdzpCTLLUkBIRcoUpw1gowGJi15t03kyiHY+2FnYfW
	oY2e6IbUjb5pozEtIzLnpb4TA7pUtPnIzmtuo4ghviThRK77+7ZtJHtgLAXRmZ5/u37EHWD32Zf
	BdQGyhpSLy/BAlcEtp88jLKlGMYCJG81E1RWTzj28jC3LIdCbDs/o34QpmYyIrhJM8OTBj8lM3B
	C6+eMPMuX6K7Oiikauhkiq4ds1kRyyGhGSlqEZQP4LofBt0DgIc2oYkAU/kjJgz1rcxMmS3xbSL
	pl1OkQbB38pEVTHsp19POj2MtKNIAq/fUuf+j0e5LaliNoPyAcG8QOYswkh59QjVf4xKzQyFM2v
	BFfbHqg15K+UsRGpUnv5xqjsR1VIc2w7M5aF7rAnTuQnxY349/+iQSfHA08NhIIJa6Yx6rX/Gwb
	zaaBvNUNb9Laemxr0lZBiGZxp5E8JmChMwWhvnZaVbI4gqcTwih6Kb1YbdLM4vHaqTjIbepbVn7
	wm2K7rtVFPykt7CztTISqMG7PSMcwqQe9DZ9Dpq6vkpQcaZfeb5UBkYPFXZztbb8IXdWgdtoLSg
	uKoOZCEVUWA1nTePfi8JnTP+FG+dyLzbgxzu0+Z4m8Q5pBFjHnz48Gfzxz7C+XQbuT9yR68sxAF
	uoC6y2PVvfo8UZfa91O+Evu5RN6o1aiayO0nWTs5EegP2H/PP5j57MYVA=
X-Received: by 2002:a05:6808:c168:b0:567:f784:f939 with SMTP id 5614622812f47-57f2080c652mr1167827b6e.51.1796378601345;
        Fri, 04 Dec 2026 02:03:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:20 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:10 -0700
Subject: [PATCH v14 1/8] serial: 8250_omap: separate locked TX DMA
 completion processing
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-1-b691fec8097d@gmail.com>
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

Separate the port-locked completion processing from the DMA callback
wrapper. Keep the shutdown check and locking in the callback, and retain
the existing FIFO accounting, delayed register restore and THRI handling
in the helper.

Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4f672b037102..d18dca27a4c2 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1080,18 +1080,13 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
 
-static void omap_8250_dma_tx_complete(void *param)
+static void omap_8250_tx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	bool			en_thri = false;
 	struct omap8250_priv	*priv = p->port.private_data;
 
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
-		return;
-
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
@@ -1123,6 +1118,18 @@ static void omap_8250_dma_tx_complete(void *param)
 	}
 }
 
+static void omap_8250_dma_tx_complete(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (dma->shutting_down)
+		return;
+	omap_8250_tx_dma_complete(p);
+}
+
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;

-- 
2.53.0


