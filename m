Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D086606A32D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 04:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mirZwwiz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrs8y16lLz3f41;
	Sat, 19 Dec 2026 15:33:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797654818;
	cv=none; b=JN55xjsFCCo8Mh0FoMZQBa0nwbCVdhl8RW5RSwCkeVxe3FGT/YxYWjMGemZAoRyKrKUT5sADNxa8GfWqO/UCVsjUFj4ya0o0vEZUgQYFQU9jORkAbKAZXPbivpf2F12Ngir4w7/eDb9Wf3Y0awRCPApnMWjgm3BjqQdgshW4LXXYYO/0AyVh+hMnUdxKhHSCE57go8TQvOWH/omEK+C0wMI/lsCxafGPKRCfPre7u47rn5xWyp1lsgvxGzXvIUL3fr5dKy1V+80Iq85f51LV4GET8bSq6NG3DjAhkwu087+2W/G+fJdZnLTofF8wdjZBIXwyJWRkZoavIyQbWaJYsw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797654818; c=relaxed/relaxed;
	bh=DENS6UXVJcnIWyEv8OtF7AOReOhrRASTXIxFrUB+/kg=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=hB/5Vt9BNxm5yZ531I9QLPEQaQ3HK7TRYmcQOVQ0puCWZPgw+SpdNWRJVejmstqsgooNgUikjwWKHmbCxK1BNCbKdkrSdknU8HvJJ/gwntzxGrlE25LcZo/S8eEIwrcLAVd+zg7483QNoSugJc2r26WTgbf0lvM6JLikoZcNr2SrkBKMx4LoCeYljWPvhbJTJx0QgmIHnGxNyht8GkhzmFjeKDeMqP3EVBt+uuCPr0yyCLHNXvEDshjx2QYdPRvuW1IY6cbfyju/Er+sh3lGKyVjx0Q9dYv6GqoCqf1N6ZwnzJ1Ildderr+zqIH0c/mtDlrFE3Ay/7/W5GpzJCHg9w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mirZwwiz; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mirZwwiz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com [IPv6:2607:f8b0:4864:20::c30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrs8x1Sf6z3cVg
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 15:33:37 +1100 (AEDT)
Received: by mail-oo1-xc30.google.com with SMTP id 006d021491bc7-717080a2d50so2687445eaf.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 20:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654815; x=1798259615; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DENS6UXVJcnIWyEv8OtF7AOReOhrRASTXIxFrUB+/kg=;
        b=mirZwwizd3fRHMdvjhI0B0JerQG9+1YfUo9152y4/aBJHxsJEzorfUv0pxIKUfiPpm
         bfCCtDQe+sRgwHR+cGCNjQt3/PGBbNg98MxZewQzLITWfQnPYHDm7HVKVVmFlToPtxB5
         4x0SnSIwtINJdyxi2gVSPc1VwKUSjvkHsjzIOHUXT6bK+MmcksqdiV+E3u15AmpwYcNR
         6LmLKNkHXLqBlhv8+hvA1Z/zjWHji4SxpPed2OPlauGVS6ntpdQrWlhqqMzQlvt9ct61
         Kffx/NEOhf3vWdfwhpj7HW7N+I4COohFsPGVg0jbn9DX7rcxc/GrFUweaft9D2fiPVJz
         8f7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654815; x=1798259615;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DENS6UXVJcnIWyEv8OtF7AOReOhrRASTXIxFrUB+/kg=;
        b=aF/GmQbSM6WYp3c5uvKNbPoydw6fa7zrGEBWLC0I+yZMTujIAnoJ5D8WalYfp0AAQ8
         VgELW4SQdmNfdkwAt1PdCrAp87z9ttbYJ4JUkm8VazdB7Cm9B6cVSEkxLlcRjeZgsf99
         3lovoElUkuOtFp7cXpeDo87du5gc5cWuabK2dyuPeogqreclbEq5isSf84l9VRJsXh+Y
         TQhgmtBo7t2wseAYNPJuSAiQDLfdK+2y9Yk/5Sbnp3B1EavIXh+pc2IqqhrAgJKDQm5F
         KWwjrsn3Tj8o7XeXTEeQaVT8cs+QyIFLnmO7UAmGo+qN7Nmy57PsoVSIMQBCsFoDdP1/
         icrA==
X-Forwarded-Encrypted: i=1; AL+hErGm2Li2waciNakl5p2P5xGPi3jvXSlqS+d0F8q3ZBC9QX+36bFnPPuDyt6oH3kfjCbQMPnrK59vAq9agK0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEfoCFApFI+XxY3sySHT8viqtXJ6PuhNUkc1Tp9+ki1J77Lx5qw
	YbpnNbDSE6qqxvD6gg5mM6EbAiPRXUwOTlyea+E1gw8VJZrerWdvS9eG
X-Gm-Gg: AZFdTZdO+OJcX/roGyxF5ifZyAFAWJ1urddnjzb98MYidiN8B+hxU00gg4VkKsostAB
	vkqlqnVfFZfdodMdrgEzyO+Xxc7vYuAf/DlFoW9rzFUZTqMtoeKWpRcWbdYb7GW9nMKojg3QUds
	dzxN5cZUR4Nkmy5j4rdeJfpmpNrrCWQDmdO8rZnEihv6dPGEBpuTnXSP/SWDw+a75rn8UtsdlF2
	bDdhd/TmaGTsy9SKUSkvt8a+XqFCsbjPO7j0AWKEqOAC5k5tuQB2pr+/SLSpOeYY+l0mvgbGIMo
	xQf/n3lwaD9/Ee3ySEYOrkN1L+nEVu5W2EnUX5jSKMAhfEZrbjjHq9h528uMVo3qawHnsvctOvS
	evfY50lEchrJibZ7bIMEo6WE0KAZ9965+Or0PEkP7taEn7tor+fpcvNNRV7EBgWiGmsQTabHKuT
	i4ePHZ0GxUlf6uaZX82lOHs3KD77gL2AII96Utfnm+LlTHpW7Tu2I2kX9Gl7k2whUVKIgHHNu2v
	f0WUi/fRkFkJXL0LbHugh847iUlAkUHEV0XWegdwKBjgDbHsgGQwE1R+Dr+ScFjlsHmcZg8Daoe
	x0kZDA0A/xvxEdHZf0h/+DH7ZcEBaziE14bN5YjuMdd49yMDu9dJ1CAVcIb82S9EQtmZYWtRg8M
	TTF6H1gl1wx9YG3Zy1zqNPB878mRHoNFuuXziGcJSthTCVFOS8lDSkldrlaPgSjjR7t1qFaNA11
	1h68AyriYsCYOdE9j90uccd+sZICqkbV6W7ep6V/mbOiY6bGCFIIg2QstiWcD65BB0g1Fb3iczw
	uKMBLkh3novR4GP14vuYQ7MYg==
X-Received: by 2002:a05:6820:1385:b0:71b:78f0:73b2 with SMTP id 006d021491bc7-72ec6472685mr316020eaf.32.1797654814868;
        Fri, 18 Dec 2026 20:33:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:33:04 -0700
Subject: [PATCH v18 14/15] serial: 8250: centralize RX DMA callback entry
 in 8250_base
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-14-02f62c3f636f@gmail.com>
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

A DMA descriptor can outlive the low-level driver if channel termination
fails at shutdown. Prepare to disconnect callbacks in one place before
allowing the driver to go away.

Move the OMAP and MediaTek RX callback entry points into the same
module as the channel lifetime management. Take the port lock and
check for shutdown before dispatching to the driver. Keep the MediaTek
ring's private RX cookie and rearm logic under that lock. Handle any
pending SysRq after dropping the port lock. Descriptors
submitted by the generic receive path retain their own accounting.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  3 +++
 drivers/tty/serial/8250/8250_dma.c  | 12 ++++++++++++
 drivers/tty/serial/8250/8250_mtk.c  | 10 +++++-----
 drivers/tty/serial/8250/8250_omap.c | 11 +++++------
 4 files changed, 25 insertions(+), 11 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21cabb3109bc..a8317f0da451 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -27,6 +27,8 @@ struct uart_8250_dma {
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
 	void (*finish_rx_dma)(struct uart_8250_port *p);
 	void (*rx_recovered)(struct uart_8250_port *p);
+	/* Completion processing with the port lock held. */
+	void (*rx_complete)(struct uart_8250_port *p);
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -453,6 +455,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
+void serial8250_rx_dma_callback(void *param);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 int serial8250_tx_dma_submit(struct uart_8250_port *p, struct dma_async_tx_descriptor *desc);
 void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index d1db5a9d834a..3d4763c6c0f5 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -221,6 +221,18 @@ static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
 	return ret;
 }
 
+void serial8250_rx_dma_callback(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_check_sysrq_irqsave)(&p->port);
+
+	if (!dma->shutting_down)
+		dma->rx_complete(p);
+}
+EXPORT_SYMBOL_GPL(serial8250_rx_dma_callback);
+
 static void dma_rx_complete(void *param)
 {
 	struct uart_8250_port *p = param;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 6aab0ff59a7a..e8eea38e039e 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -173,13 +173,12 @@ static void mtk8250_rx_drain(struct uart_8250_port *up)
 	tty_flip_buffer_push(tty_port);
 }
 
-static void mtk8250_dma_rx_complete(void *param)
+static void mtk8250_dma_rx_complete(struct uart_8250_port *up)
 {
-	struct uart_8250_port *up = param;
 	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
 
-	guard(uart_port_lock_check_sysrq_irqsave)(&up->port);
+	lockdep_assert_held_once(&up->port.lock);
 
 	if (data->rx_status == DMA_RX_SHUTDOWN)
 		return;
@@ -187,7 +186,7 @@ static void mtk8250_dma_rx_complete(void *param)
 		mtk8250_rx_status(up);
 	mtk8250_rx_drain(up);
 	dma->rx_cookie = 0;
-	if (data->rx_status == DMA_RX_RUNNING && !dma->shutting_down)
+	if (data->rx_status == DMA_RX_RUNNING)
 		mtk8250_rx_dma(up);
 }
 
@@ -212,7 +211,7 @@ static void mtk8250_rx_dma(struct uart_8250_port *up)
 		goto retry;
 	}
 
-	dmaengine_desc_set_callback(desc, mtk8250_dma_rx_complete, NULL, up);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, up);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 	if (dma_submit_error(dma->rx_cookie))
@@ -704,6 +703,7 @@ static int mtk8250_probe_of(struct platform_device *pdev, struct uart_port *p,
 		data->dma->fn = mtk8250_dma_filter;
 		INIT_DELAYED_WORK(&data->rx_retry, mtk8250_rx_retry);
 		data->dma->use_rx_pio = mtk8250_use_rx_pio;
+		data->dma->rx_complete = mtk8250_dma_rx_complete;
 		data->dma->rx_size = MTK_UART_RX_SIZE;
 		data->dma->rxconf.src_maxburst = MTK_UART_RX_TRIGGER;
 		data->dma->txconf.dst_maxburst = MTK_UART_TX_TRIGGER;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 9381be0e39a7..7d4a28d3b171 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1022,16 +1022,14 @@ static void omap_8250_rx_dma_copy(struct uart_8250_port *p,
 	tty_flip_buffer_push(port);
 }
 
-static void __dma_rx_complete(void *param)
+static void omap_8250_rx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port *p = param;
 	struct omap8250_priv *priv = p->port.private_data;
 	struct uart_8250_dma *dma = p->dma;
 	struct dma_tx_state     state;
 
-	/* Synchronize UART_IER access against the console. */
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down || dma->rx_terminating || !dma->rx_running)
+	lockdep_assert_held_once(&p->port.lock);
+	if (dma->rx_terminating || !dma->rx_running)
 		return;
 
 	/*
@@ -1128,7 +1126,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (!desc)
 		return -EBUSY;
 
-	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, p);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 	if (dma_submit_error(dma->rx_cookie))
@@ -1630,6 +1628,7 @@ static int omap8250_probe(struct platform_device *pdev)
 		dma->rx_dma = omap_8250_rx_dma;
 		dma->flush_rx_dma = omap_8250_rx_dma_flush;
 		dma->rx_recovered = omap_8250_rx_recovered;
+		dma->rx_complete = omap_8250_rx_dma_complete;
 		if (pdata)
 			dma_params = pdata->dma_params;
 

-- 
2.53.0


