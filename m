Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624DC606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 05:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejm4qtSz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq31B091Xz3dCH;
	Wed, 16 Dec 2026 16:50:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::2e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797400237;
	cv=none; b=EBsNhmg8p/3IgO+srUJNZbXdHr1w70FzqZFZPKYD3UtdFqds0KhvyWd7qh0GvvbePM3wFNRdjw0Mboy/5RwI1ugfjYJu7iPVtLjvGb6O6NTEuUh1I3daq46hDWC8zazPBBSssAozirHhBJIAGG9F4XldTdH4o5HUuqbsiA6nK80J4K10QrA+Zi4QStrIFREhA1JgPU8iid2uBiXzp9MLztoo61cIKuSOp+eMN5A9aMH7ErvTQVdzu/Y03pyW5EJR6vmi3jUa8ipezcFPkhTWFDcaWv+fTrU5ukZcpR6XHSlhz6TnxmK77h8ax1lhX/v/f0J88+flXSLFeykGBizDvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797400237; c=relaxed/relaxed;
	bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=dXWoNgh7lDO2671K96eqjNufgC6SqA0B7LYtaKKQuJX5dT/vWQ2bgbrO54rUTJLw5oh5AGpi/E5gcoqV6LDJIkRNqoWQDweXN/3/pOat4jbhGtjAVcpOmonfsq4J9DtEwjD5tMaHbWGbxlM+gdfdXrrZp/a3gGQB/XA6MqAlOIx1HpIOqtqJUNdLRR8zUCFLzT4CjuRVMCCj+D/JFhgU+RxHKVbbNSzHh92ZV+TEFkVG+qIuxo68bMzWvlkWxNHbuPhox7ByBzYAVvy3w7WjBo8Auk408dFTzI7fQMOQxWaTTlBibpQlKFDr9AxULj+kY1YDsrvTOYXqWMoDC/4/FA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejm4qtSz; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejm4qtSz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com [IPv6:2001:4860:4864:20::2e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq3190CFwz3d8T
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 16:50:37 +1100 (AEDT)
Received: by mail-oa1-x2e.google.com with SMTP id 586e51a60fabf-50a3033c316so33686fac.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 21:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400235; x=1798005035; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
        b=ejm4qtSzhAKDEdVneGD4C2vf94iHkuPVjP+OqHrZJWoMh9vRAEl3P+o3g6NeIVWQ4p
         8DUGq/7oDckZyL7tCWc7iZGdlT7pGt0OLAUBEWtzFdTWe2y2bLoxsDOURg71mK2Dl+cW
         XlklTDEJFckq6l6PkZ9tVbl7lZqOuLeG+RY5U8GatN/JZOUZAcaQaptoKxQTDY3CnJlI
         raoszCf1e10ism1Gaq1O0Xtr0HgP+s2gMALDNmRx3T7T1P0p6m3SPksgWYBRp7IwJu3Y
         BHTJX5LpCTPRCkaNpkzuXORMI24F3liHfrZCTQm34AdnpVZd3xDPApoDAg9JcTC2R9ee
         Xw0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400235; x=1798005035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yC7BxM0iY3kWbU6Q+t8IrqhZ2SUNj0DF0Ivwo3uSgQ=;
        b=Vkxi8tWmfmarklP2uD0H34NCEjsALooQD5EPjU9+IMuzjAbxCS4LYrNSm8UUpyNdXp
         4JUoRtzHFnPBJsBTjDpJGk2xW4nGlcyNbk5LYIabMYOK+VKVUfcAkS0+8lbkmGmvk8UB
         FfJetvaQ2DfzLrZjLlCwxoc5rGmGxHwbqkNfclRDEhiEMn7tOS3rDEpHnqaOO3F0iNhn
         x7Tw2zkzhik/S+MFQa9eRFE39BhiYFtdjuwCZ2KLvc/i7CscSHUrK8O/m62Fo9b3w6Jv
         1+08Sg7mqS+LBM4QH+wvXmfwnchtV+jFLrxhb9mPwc8RwpzxnXvxfE2wkXDaSXLIYD3b
         YGRQ==
X-Forwarded-Encrypted: i=1; AL+hErFCxrfMr0jYI1idQL+FGnuyYD5DIwv7QLIYiySmw4lxI6DStkyQGSG+KhW22H8g9vkvM37pxNZGzRfJHy8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFb8ofFhhGMSJmoJV1PZHXAlff26qvTC3HVQqcIk1Hisfd/Vxwz
	8qNwSS+5ICThqu1IrCbFWHnmajS2GELQenas2u32WMO22CizHa6keoN5
X-Gm-Gg: AZFdTZdgM2nWLvPZ4lCAc/jZjjt6B3Ut1/rvBx5A4w1Thx/zW/Z6xJhvGT1Z6/4cp2P
	L0fQt1GJtLjfm9oNwWCSOhOPQSiJTbPwutuHdFxwll6hczFF/eejbcYWnOnsr+NqvKqegN4nKTw
	d+D9fAOR26pvQgYUbnuuWY33EyC8iqJlt3LlRS6iFqVL2FOX1RIWqYZ1CWg1oXiir4w38pChz33
	XJ6Ys7bGSrZXyIcWb0q4lcWaTGdDYT0ngr61d7U18fcvuuyGjqtIDA1y8ICaB4koapT6n93tUnh
	IQQmTcHhG0f5lWLzsL0A/NyRcy9SsTlc1d/NiEjCs9G5oxcz/oRCil0J5xNMUDT2kaJGN2coHvd
	4bDldHYJjgbrpLCQ9wG7KnarkmS07OlAPjgqKvrN3qMqfBU5IJe3LiAy4nQgzBIYiE1gsKYTbRy
	yeSdbA8RzFsrqgUhT6A8GVaLa7MTzcZ+pe14Fl8lGyeH+xHsvjdwm7HaijXOk4MvldZnhwFh5Mg
	VGSSRAtyAjW22Im4CoiGuyCveWUdyqn4Ea01puO/NLYTilitmc0Sj4c12FZzWyqnevAiAuBQZp9
	bw1y/mEbrJZx2F9kDO3LZCYo8jl6Y1wnDP80QJOWwNaDLNmR744X414J8qo2PYxBR1UNpSNSoSV
	5xV4NlGbNDl2+LOze7dm6c4gep3TUG2D/N+ZnoAQ6eZzEimR77nDCgKP6n7pM4RtELD/EI/MpqD
	d0sHgCOf7T57eUGw7AOeP/6h5BDWOCPD7WDB1ts2m1RyEbNIq3S0gcz7kAabzuhsD71CWqI14c9
	j0=
X-Received: by 2002:a05:6870:3189:b0:4b6:4d25:7fe6 with SMTP id 586e51a60fabf-508c5483cd8mr1950330fac.24.1797400234703;
        Tue, 15 Dec 2026 21:50:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:17 -0700
Subject: [PATCH v17 8/9] serial: 8250: centralize RX DMA callback entry in
 8250_base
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-8-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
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
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A DMA descriptor can outlive the low-level driver if channel termination
fails at shutdown. Prepare to disconnect callbacks in one place before
allowing the driver to go away.

Move the OMAP and MediaTek RX callback entry points into the
same module as the channel lifetime management. Keep the generic RX
callback separate so descriptors submitted by the generic receive path
still use its own accounting. Serialize the MediaTek RX shutdown flag
with the callback under the port lock.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  3 +++
 drivers/tty/serial/8250/8250_dma.c  | 12 ++++++++++++
 drivers/tty/serial/8250/8250_mtk.c  | 20 +++++++++-----------
 drivers/tty/serial/8250/8250_omap.c | 11 ++++-------
 4 files changed, 28 insertions(+), 18 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 47c5fd704af4..d3700b8cfd2f 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -23,6 +23,8 @@ struct uart_8250_dma {
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
 	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
+	/* Completion processing with the port lock held. */
+	void (*rx_complete)(struct uart_8250_port *p);
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -416,6 +418,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
+void serial8250_rx_dma_callback(void *param);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 void serial8250_tx_dma_callback(void *param);
 void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index d53ee4d525d4..c9b2bbeae2d7 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -127,6 +127,18 @@ static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
 	return ret;
 }
 
+void serial8250_rx_dma_callback(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_irqsave)(&p->port);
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
index c6809c02383d..1fe0644aff14 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -91,22 +91,20 @@ enum {
 #ifdef CONFIG_SERIAL_8250_DMA
 static void mtk8250_rx_dma(struct uart_8250_port *up);
 
-static void mtk8250_dma_rx_complete(void *param)
+static void mtk8250_dma_rx_complete(struct uart_8250_port *up)
 {
-	struct uart_8250_port *up = param;
 	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
 	struct tty_port *tty_port = &up->port.state->port;
 	struct dma_tx_state state;
 	int copied, total, cnt;
 	unsigned char *ptr;
-	unsigned long flags;
+
+	lockdep_assert_held_once(&up->port.lock);
 
 	if (data->rx_status == DMA_RX_SHUTDOWN)
 		return;
 
-	uart_port_lock_irqsave(&up->port, &flags);
-
 	dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	total = dma->rx_size - state.residue;
 	cnt = total;
@@ -129,10 +127,7 @@ static void mtk8250_dma_rx_complete(void *param)
 
 	tty_flip_buffer_push(tty_port);
 
-	if (!dma->shutting_down)
-		mtk8250_rx_dma(up);
-
-	uart_port_unlock_irqrestore(&up->port, flags);
+	mtk8250_rx_dma(up);
 }
 
 static void mtk8250_rx_dma(struct uart_8250_port *up)
@@ -148,7 +143,7 @@ static void mtk8250_rx_dma(struct uart_8250_port *up)
 		return;
 	}
 
-	dmaengine_desc_set_callback(desc, mtk8250_dma_rx_complete, NULL, up);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, up);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
@@ -217,8 +212,10 @@ static void mtk8250_shutdown(struct uart_port *port)
 	int irq = data->rx_wakeup_irq;
 
 #ifdef CONFIG_SERIAL_8250_DMA
-	if (up->dma)
+	if (up->dma) {
+		guard(uart_port_lock_irqsave)(port);
 		data->rx_status = DMA_RX_SHUTDOWN;
+	}
 #endif
 
 	serial8250_do_shutdown(port);
@@ -508,6 +505,7 @@ static int mtk8250_probe_of(struct platform_device *pdev, struct uart_port *p,
 			return -ENOMEM;
 
 		data->dma->fn = mtk8250_dma_filter;
+		data->dma->rx_complete = mtk8250_dma_rx_complete;
 		data->dma->rx_size = MTK_UART_RX_SIZE;
 		data->dma->rxconf.src_maxburst = MTK_UART_RX_TRIGGER;
 		data->dma->txconf.dst_maxburst = MTK_UART_TX_TRIGGER;
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index a8b8ec7d4f06..208284ba01fd 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -992,17 +992,13 @@ static void __dma_rx_do_complete(struct uart_8250_port *p)
 	tty_flip_buffer_push(tty_port);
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
-	if (dma->shutting_down)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1081,7 +1077,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 		return -EBUSY;
 
 	dma->rx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, p);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 
@@ -1563,6 +1559,7 @@ static int omap8250_probe(struct platform_device *pdev)
 		dma->tx_dma = omap_8250_tx_dma;
 		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
+		dma->rx_complete = omap_8250_rx_dma_complete;
 		if (pdata)
 			dma_params = pdata->dma_params;
 

-- 
2.53.0


