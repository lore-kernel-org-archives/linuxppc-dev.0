Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE78606A686
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 20:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBbgZfK/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjvJz3gwvz2xlh;
	Tue, 08 Dec 2026 07:46:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796676387;
	cv=none; b=F+xYSMesawSEfLKYBvty8T9HSVRb830zZRx0KFvEGVn2ksQV3a1w96bki5qElYkbUu3IywMdopsaDQmRCZphj4Bk9Iee+6CZI1zhF/Ya1s1jOdXzCrJESEnOXyS18cub2xVyTHrTMnuvb2Tb0azHeRV5UeaA6pzM329iEGEXC2u5Rq+wu8fyaWEKkxW5vt4iRARphbUtFVxdCWuGt3n4nAAwpD1v9PsRJhicVe3I5ylS5FrU9tnmGtQ+P+QHnvVuibXUxmxrsMu+4FbNZJbYowTKEd6so7JRFZyGu/wKlUZMNbTZsEOyHbPEGhoATzFTi8BBsTfvGUiP2BAmAWohfw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796676387; c=relaxed/relaxed;
	bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=mtCPV3tmCxbFID361H0OpFA+/AkuZe0jvYXvu32NxwULnKDpDC7FvS1WhzcozUaYNJME/hjb0BrPchoJPX5BBJdioleDPFtVZYAs8FrK8wNYCCaoa7k1aYtRtFRetjemSVvh3Z/A8aDxt0UCs81AOZBHsKW5Ypktk4mg8YzEp1aHfe8j0+Sjuflh5KdSNpaxxBQOGwV9hPB/aIAvTLrFC3AcLL6JR32EnGGu1itKeyxZMp0ZhljZIAQfe6GTR4Sxb4Sjim4qlAsoQxhCs58xhJVngBn5A/j37SLuJpCM4o7WSnuMiO9hzKlZGuDI8+kAI+2bcPQ7UjAeY8hGKnBYAA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBbgZfK/; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FBbgZfK/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com [IPv6:2607:f8b0:4864:20::32b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjvJx5whYz2xSF
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 07:46:24 +1100 (AEDT)
Received: by mail-ot1-x32b.google.com with SMTP id 46e09a7af769-86408192288so201851a34.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 12:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676381; x=1797281181; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=FBbgZfK/7ELw8eeaqoAXM9X32C7fBp3XLfbmbkoOf8QDZYlH+rgJ5dnyiUV1mVa4T7
         e8mkC8XpOf51mGYut001GT1tDUaAtJkotTTVmMftFO/0VlTdYvbuoAuYO2+Jtkr9qVCl
         1bgctAjBDkszWReE+hLnPtzPMFykXt/qAH4If8yH4ruKvlfLzEdCbMaPe1vBUKSeGjlo
         VBKsRJ1JHkKo4Hxhttw9OQMI2+smfljm1PWcLdwk9ck8KkF2iM8rGAA5J6uNQToDbK+l
         a4IXfZJmALchTYoHflzcsFVNmV3Wm9IvhtCikibIXDwxPmvpmjfcr3F15gs7K6d/Zaeo
         gE6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676381; x=1797281181;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=YHW5/yqKAWOV37mrtKegcskFLahqkFiRYY3Jg21CsuJsV44/4Ll7dwS6hl/M3fXS/M
         +Sby4YGBvMZZzQPpN0JnbiU6RB91UtT1OxNtsqNtkRgRC5wHc1yZnc9xQ8EdA12JvzIc
         kxtBLiiE87cOMWuUKlnpBasNBWfiJOdH2Y2WI1ztCBJzU9e5B6xlIJ51MhX6mSd38WpP
         mq3kZp0o5hpIXq9/wG0voxVAKuSoWrKaLBDXeCcI+aI5ULfasVOJDwBk2DlHDHL4eAsf
         +XoliQsaEFD/1k/eYu/IRE5Nc4UUXmZOP331+WuF7C0gXGLZ3jdQQGGdnuRDKg4aq6zC
         m3uA==
X-Forwarded-Encrypted: i=1; AL+hErEXSL8p1YiMMKn2Knra+3WveiqTfaAA3Y1sIhkuxGtGlqDbIshTSycn9aSk4ToVvXAXfroBzu58TXcg+ys=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+ilsiW0QTBf04FsxmRzwgkLYRaUkBALkZr9DGMr8s7V5pmpKe4
	2TiWsFxmaJLMkUefZmXVJffViOrB1u7oUK5NNKyIrbHL0YD4yIAM6trX
X-Gm-Gg: AZFdTZf2V9KbrmOm8FKgdpWch9OkI83zosrhLP5LdGFg6ZWydEc9J/Cve5eTj0giwxl
	ZyKUhL3vH96fyxiiM8TjKCpsZSx8Y8Fx/kTQCg/HrFkzsy5PSsu9MnNlT0FvzuFRB7kn+SpzQpH
	XHfx6wVnDMxn8ibN2AqXfrZtF4LmzTnF6RlZV/FAa8SjHgrgPVTEOsa0wYJG0vmtMD6tNYM8cAx
	YkTxrUdmYBtSiuFo+lx77R+h2coXheGzp/7/jCA/ZD7L8ucTkBUbLaJUgDOqeKQKwatn8Jxo/2C
	/qiNOuFJmt674TPlFrTyo7E+gbqXAAOMCbuE7+3Ml02CChxnpeWP3Vl02BmrXv7VB53+/aLIN/j
	8ekndzEMVSy0aBpuNYSlO7RkRP7E70GrpxgDxBRZJ1n19TefV+9EwZ8k0o/Hx75YFc3axNCtf6/
	qEJM5eiuQuXWz7+BdCjhPdzg/+AhN9mnncQdhe14Hc735hnR5CZ6mgQKUHJBEP+iVJSF0kDaEFD
	kCVb1kvtjgyRt+kCRC150CZUXtNOiD6AFuhJTZfRshohrH01EGgPqf+Nqq4+8p4h/0i25J+WIZA
	Q2+BpKEqRHlTG1ZQzLAwmA+rFmw8l+4grKToA2WexGvSu9xRoLsFfbJsyRrNMXTamHoYDkT/8qc
	a/yTvU/4esgtcj0BUpH3El9Nsh5gG7eUhF4ciPuwwgxpzDWMI2Kr2eyEps6kDYwp3SQ3H3UiYPG
	hFO8MLTYvfeP/CiOXUaBQYDSvcDhxlj0ZSdW6V2isHGNQGwKvjo95+ibE=
X-Received: by 2002:a05:6830:4ac9:b0:862:c9e8:5781 with SMTP id 46e09a7af769-8642a1eb6famr654113a34.1.1796676381407;
        Mon, 07 Dec 2026 12:46:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:10 -0700
Subject: [PATCH v15 1/8] serial: 8250_omap: separate locked TX DMA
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-1-89aa2d4c614c@gmail.com>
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

TX cancellation will need to finish a flushed transfer from process
context with the port lock already held. Calling the DMA callback
there would acquire the same lock a second time.

Move FIFO accounting, delayed register restore and THRI handling to a
typed helper and assert that the caller holds the port lock. Keep the
lock acquisition and shutdown check in the DMA callback.

Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4484bc25df66..f89eaf9962e5 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1080,17 +1080,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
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
+	lockdep_assert_held_once(&p->port.lock);
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -1123,6 +1120,18 @@ static void omap_8250_dma_tx_complete(void *param)
 	}
 }
 
+static void omap_8250_tx_dma_complete_cb(void *param)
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
@@ -1159,11 +1168,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * the DMA transfer. For transfers smaller than four bytes we
 		 * don't bother doing DMA at all. It seem not matter if there
 		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from omap_8250_dma_tx_complete()). Bytes
+		 * we got here directly from omap_8250_tx_dma_complete()). Bytes
 		 * leaving the FIFO seem not to trigger the DMA transfer. It is
 		 * really the byte that we put into the FIFO.
 		 * If the FIFO is already full then we most likely got here from
-		 * omap_8250_dma_tx_complete(). And this means the DMA engine
+		 * omap_8250_tx_dma_complete(). And this means the DMA engine
 		 * just completed its work. We don't have to wait the complete
 		 * 86us at 115200,8n1 but around 60us (not to mention lower
 		 * baudrates). So in that case we take the interrupt and try
@@ -1202,7 +1211,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	desc->callback = omap_8250_dma_tx_complete;
+	desc->callback = omap_8250_tx_dma_complete_cb;
 	desc->callback_param = p;
 
 	dma->tx_cookie = dmaengine_submit(desc);

-- 
2.53.0


