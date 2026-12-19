Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE700606A331
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 04:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYCeYynY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrs8g1XjNz3cPQ;
	Sat, 19 Dec 2026 15:33:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797654803;
	cv=none; b=DvFgDsckYHrNStWiv0B1F96TwDrSLNiRm2A7THnY5s7eqkKj5p+uwaf3zfzysoUSCGxdUD536OIUOt9wkkETy1D4O7ou32/n4hGMRllm1Lc/PacSeX1q36Kc0gKt9/MtLIQeQXhZWGPTOG487YkFT+Gyy1uzPJDxdnX4oiqFqHsVuj2rT7oDSSERA5GJJ+siVjd47fzNdOyrlgNcZQqKJ2qpBT0W8hdNV7IMrrPVYl7lBK2CE3PlyxeNd8SibalZN5iWwrqn+Ht0nbB8wDboTcA+fYFREX1DpeTAgQ9TAnhcM6rGFov6vlQeGEUKvjftAPpbzKuJrU/DT0H5NAs5GA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797654803; c=relaxed/relaxed;
	bh=mphxQE4L5u/cyLfNJN5kSZGakQ9KKDMVm9jez7Zpmvk=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=GuPogoGXoKAJXpyRJjRzo6NX+N/VtGhjnUZljDaPtCkqxF5ZrMlagyL3NB/28BUdrLGeYD0NJ7/3GW+mfXnRzF+Rsa+9wZBbW/u18gryJ6BvwvfAsOlSLGpqUTMffmwdt16Ox+Y0zJ0cvBxgX0HCX5LewSJ8UK058ISR3TTYsZ9xauFyZbvnZtbkeRFy0w/76coCCFGx32yTdaP0iaehfOrhVe3bI3uxA/agTzZRPEG699kbojv1eshp7pm50znPvXfhLFZ6rVpeSp5Ubkz+NUE8io2mhiUFpspWITlOtWuMpauBX+1ZPWGv2+2cVIa1HqsmrBY68PKK4ZeS0QyFiA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYCeYynY; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYCeYynY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com [IPv6:2607:f8b0:4864:20::336])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrs8f3hSQz3cLv
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 15:33:22 +1100 (AEDT)
Received: by mail-ot1-x336.google.com with SMTP id 46e09a7af769-8661bde0190so1756929a34.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 20:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654800; x=1798259600; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mphxQE4L5u/cyLfNJN5kSZGakQ9KKDMVm9jez7Zpmvk=;
        b=ZYCeYynY4CK1DyRk4CsbE+F2xTq6Fdgq0tuEKh45xI4RS5fow4fF43Wj5UoGvZAFzl
         sgEeNnf/daGWM3ApGxmzxjfo8kEef+8dG8mdK/xq6XsCmk4d1QppFQzVM8BMhM5ARIRT
         pwEjG+aUY5pBx4Jg+F87F93HW4AGbccTDJHLFvkP8Sq5HXvqslXDljH+iMOy1HRy3P5t
         PGEWQ0BO84miv2YRemycTOVSu8zsLFZKXH8Qy+8ECLofWQv0N1qRpvOvCOBFeUCzEfda
         YawGM1eHOfGrnZhpG0lZRV0yib8u7a5olL06gY6tYEefET1tDrYpbCGn5y53o+rBGRZR
         xUcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654800; x=1798259600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mphxQE4L5u/cyLfNJN5kSZGakQ9KKDMVm9jez7Zpmvk=;
        b=uxNI7EWEgNvUkwe49/JDkgNm7eGBaSAa5I9JKYt0d03gA5awCEo8lS1UnvjHvIWhkq
         Tq1/n6N1+uZI45prZ2ckWS9iYD4yJDNonC+XrHWpc+CDDmT2e+jjxflsSmqtoIDuOs9W
         WzyNLasFOBIQpQg5XEz9NcGD2Fd3m0FELVTxlfPaBHQ1w44HEZZMvJvZF3vktQ+F0ta2
         ixmZcOIUjgyyoNLejqZ87wq7RemX+vpsBNWtIPqcaEABuxlZWsC3hNlmI31dqbPwwKiY
         LF29A/wYfnS9W34Lb/PN6P6dbJfAxgepQaEy57onN+NYfXHZjk75srEhSHflFsorUIH4
         RNrA==
X-Forwarded-Encrypted: i=1; AL+hErHImOZ6L7rcsF9NLq6v/daZ7WQr+TxAGnUE4IOm0GDRbeTeGmUXKHyy/EbITrl/wXiy0pKZtvkiyEH/jbQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHHATxgQw4x+dENRxEZfeE1/NuAKVzQhQfvft+5A2NFr0jZIBHo
	llVF06fpm7/vlWxhWHp8DU+tVNz8TcfJSeJvTi+d7TOZ0C0MuQeQuXs9
X-Gm-Gg: AZFdTZfJUzv8aDSMqgwVO6+0D72EPnoRKS1q5puQoWdOW5/mA+4P0dJ3wwWGRe8O0Ur
	NTQN8MxnqcnrTtMWrkHCw3z+TZlJ8to/LyqN+w89NRYiP7VyAQzDjsTHh8spy7lY0+vWdFvssH6
	z87IaONpR2MqMSD3fS17CqKZ8kokC2JU3xO3KT3EU9SmoFsIHCW+TJYVcZNcNE56fA17mBdpS5Z
	0zu7UXDWYIwb6GAq4U8Uj5BXEmsBnTCkgLuyXKSYOQBL47HaNI/UGYLnFPC3GpP6atQ8R0H+db6
	5d7SVAzBMBUWqeQfCH6NLQmSpp9Zqb+8/jEgOnzZ5TUKwzDJQ3DFgxZfTygEjtiwk1rzlDUTOCD
	JvQG3+WciQ122q0zbnp8RbtEbjdmgInFfiskyN7zWLIXCieFZz+Z0zrhs2m5gUp/Z1++C3lBHxp
	K38ibnIaRGBnRUxPe0FOV4WVsdk6VUYWixklWaQhhEFcCx+0WH8rauf+rkn+Qf+nVS2d4XDa8GK
	vEcP+GdriWUxJ6E0fDARX6iVrH+zOCYcEmlA6ewdov9Y1dRhMy/Dc1pvKnfBVUuQ42JtdCoAQ6d
	od7tYgUt+iveNf8axjRnBB3P3kjMUHA5tdB+YOtdHGRBBVJJzPsBiADJuR1p/zwAnIaLIX701DG
	uBsmKoIS8vTfyTGDwF0OamB7NdWAqY4XUOGvpli2AmFR8MgO/R0gabKzddJXRIjy4O5libKozfK
	8+9CvdTDTFF8jj8J9U4PAhpnJkLLA4sz0PvMW58zIrHHWK629dQvLZ8Nk8etTqNyVRGAvU6cVY8
	EHa
X-Received: by 2002:a05:6820:f012:b0:71b:bfc0:11e3 with SMTP id 006d021491bc7-72eca93e403mr295037eaf.45.1797654799680;
        Fri, 18 Dec 2026 20:33:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:57 -0700
Subject: [PATCH v18 07/15] serial: 8250: share TX DMA completion with OMAP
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-7-02f62c3f636f@gmail.com>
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

The generic and OMAP callbacks now use the same restart helper. They
differ only in whether to request a final transmit interrupt when the
channel stays idle. Share a callback in 8250_base so both paths account
for a flushed FIFO in the same place.

Keep the existing interrupt policy: request the final interrupt for the
generic TX implementation and let the OMAP implementation decide when
it needs one.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_dma.c  | 17 +++++++----------
 drivers/tty/serial/8250/8250_omap.c | 30 +++---------------------------
 3 files changed, 11 insertions(+), 37 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 2620f3408955..24e901a9a6e7 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -407,6 +407,7 @@ static inline int is_omap1510_8250(struct uart_8250_port *pt)
 #ifdef CONFIG_SERIAL_8250_DMA
 extern int serial8250_tx_dma(struct uart_8250_port *);
 extern void serial8250_tx_dma_flush(struct uart_8250_port *);
+void serial8250_tx_dma_callback(void *param);
 extern int serial8250_rx_dma(struct uart_8250_port *);
 extern void serial8250_rx_dma_flush(struct uart_8250_port *);
 extern int serial8250_request_dma(struct uart_8250_port *);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index accdd112bc19..f7117d89206f 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -11,20 +11,19 @@
 
 #include "8250.h"
 
-static void __dma_tx_complete(void *param)
+void serial8250_tx_dma_callback(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
-	unsigned long	flags;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	uart_port_lock_irqsave(&p->port, &flags);
+	guard(uart_port_lock_irqsave)(&p->port);
 
 	if (dma->tx_terminating)
-		goto out;
+		return;
 
 	dma->tx_running = 0;
 
@@ -33,11 +32,9 @@ static void __dma_tx_complete(void *param)
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&p->port);
 
-	serial8250_tx_dma_restart(p, true);
-
-out:
-	uart_port_unlock_irqrestore(&p->port, flags);
+	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
+EXPORT_SYMBOL_GPL(serial8250_tx_dma_callback);
 
 /*
  * Some controllers (notably classic DW DMA) can invoke the callback
@@ -158,7 +155,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	}
 
 	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, __dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma_sync_single_for_device(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				   UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -201,7 +198,7 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 
 	/*
 	 * kfifo_reset() has been called by the serial core, avoid
-	 * advancing and underflowing in __dma_tx_complete().
+	 * advancing and underflowing in serial8250_tx_dma_callback().
 	 */
 	dma->tx_size = 0;
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 45ab1ea5f505..3039773b1b30 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1122,30 +1122,6 @@ static void omap_8250_finish_tx_dma(struct uart_8250_port *p)
 	}
 }
 
-static void omap_8250_dma_tx_complete(void *param)
-{
-	struct uart_8250_port	*p = param;
-	struct uart_8250_dma	*dma = p->dma;
-	struct tty_port		*tport = &p->port.state->port;
-
-	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-				UART_XMIT_SIZE, DMA_TO_DEVICE);
-
-	guard(uart_port_lock_irqsave)(&p->port);
-
-	if (dma->tx_terminating)
-		return;
-
-	dma->tx_running = 0;
-
-	uart_xmit_advance(&p->port, dma->tx_size);
-
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
-
-	serial8250_tx_dma_restart(p, false);
-}
-
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
@@ -1183,11 +1159,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * the DMA transfer. For transfers smaller than four bytes we
 		 * don't bother doing DMA at all. It seem not matter if there
 		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from omap_8250_dma_tx_complete()). Bytes
+		 * we got here directly from serial8250_tx_dma_callback()). Bytes
 		 * leaving the FIFO seem not to trigger the DMA transfer. It is
 		 * really the byte that we put into the FIFO.
 		 * If the FIFO is already full then we most likely got here from
-		 * omap_8250_dma_tx_complete(). And this means the DMA engine
+		 * serial8250_tx_dma_callback(). And this means the DMA engine
 		 * just completed its work. We don't have to wait the complete
 		 * 86us at 115200,8n1 but around 60us (not to mention lower
 		 * baudrates). So in that case we take the interrupt and try
@@ -1226,7 +1202,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	dmaengine_desc_set_callback(desc, omap_8250_dma_tx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
 
 	dma->tx_cookie = dmaengine_submit(desc);
 

-- 
2.53.0


