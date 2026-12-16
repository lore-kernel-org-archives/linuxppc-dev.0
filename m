Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85890606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 05:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fasB6CIU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq3186J2Lz3ckQ;
	Wed, 16 Dec 2026 16:50:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::2a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797400236;
	cv=none; b=QjLNBUtLY6rlFMCikhlXAvrn8Mjoz6KVsOfn1mxOwmHNxJpllkiioIVYe6JWuROqeNwfGrmO347/NfxkH0EBi+v4SzoYHLkR2zrMb7zah/sbKqj3wVd6quFJdgAYRVqTS77BAywhDmfyljXzcO6cPeYeGQ9wBiTQoJ4zE2VlaN6bp2fZV5S3zjD/VWhnA9rZ6XJ8k8+B1c4AQwKfw6SvKi3NK/PTyA1Y3efA4jNo29NuoQY/8P+/Bs0zdLEFnZWTOGXupmXxz8xI9mq4ApqTypdxawuflLLJ6R5TDHspOgwxvFTozKaVeY+VkGAmtE3L9SgRjHxrsJk/jDldOQTFYA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797400236; c=relaxed/relaxed;
	bh=nXWrReBpO46jD9PVA3Pbe2Kkxgk2/ynzxRtWWJkGStI=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=Zto3cYoDYrshjGoioIH7Z4Ab34bpZ796ATv/Ec91fzqtqd4m5wHA0ot7Tk9klg357mQONjGQFlz+Yhva/mvElqtrGagku1IMCmiupHTfPT7TmqQTko7Gx6BOYx1RUCTNL/pm3IzFMEndOoj3esqAB61kR+aHy7aE+jMGDtRw1U5fvN1HOVQu/RxSKgGqNiVNxFrKBsXyoYVoqCm4sD2BjPwAJlBV9RTHGgobOEbcnXWsVvph6lscElk/9sDn1E1xc2jxaOM+5aWU8AnqHGQLsJmoDObcP8neafHbwETNHgirWyF+daAe+9KXG6xUN0K3SenR0x8GzA1PudU/qGyzEw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fasB6CIU; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fasB6CIU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x2a.google.com (mail-oa1-x2a.google.com [IPv6:2001:4860:4864:20::2a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq3171KgCz3d88
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 16:50:35 +1100 (AEDT)
Received: by mail-oa1-x2a.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so831205fac.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 21:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400233; x=1798005033; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nXWrReBpO46jD9PVA3Pbe2Kkxgk2/ynzxRtWWJkGStI=;
        b=fasB6CIU2UgkRuvloTwpgI1Qc2o7q4Mx1eQpXvT26zIpnpgTtMO4zVUslYSXWZ477l
         /aUQFxZJNBdUcFTx3BSrPJkxrS6wJqRaQunAenRXr2pXZCXA+Qon6tF8w5++yJFvaYYB
         +1eyoZWvnZsM6sNQawSRbr7SZrteWMx+ZSzwcpFj/iNBRyX8rSvvA8Dt2ULf8G1H0DRE
         OL8JsDx9sPcwa7D1FMiyDFlbb99K5GFrvd04cRSaQTfW9SPSz1Ex7T9ALDq7Ocbsca6m
         u1WvAiYvaHaQQCNRwpiPXbzQGrrcyx6DMku7XSh6qNES5v251jIt+1myVz6myQhtextx
         NjuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400233; x=1798005033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nXWrReBpO46jD9PVA3Pbe2Kkxgk2/ynzxRtWWJkGStI=;
        b=g+oKs3+krcUMKNO4k/07GaJRlluRlF9jrRutG+m5Q2I/QWo0Fb3iJMojq1gCMNZKkb
         rfY2kFXrST171rvfbIawbGyI1NWThqPKRKBUf4p8+krkX16LOwpc5oF/5bptW0HKcBHd
         LwEqBsGxSSJCK13hXxnAL29ZXokkq+G4ol062vWs3LHLW6nrYW9GoTKNz+fHWdyOHAm1
         InhkI+3TW/ORdoN3V8pvyDvxOx8j92eyBzq7Z+I6Qwv0efQH3HuTkvN5YnQbaydvoSIS
         vN80Q+u8Baq6yK6etz2Yw9KXOVPh74ZmNTzrXgKz54LnPLhHbyhU4DCochT/oSwUQ+4g
         THSw==
X-Forwarded-Encrypted: i=1; AL+hErEf3Bdt2wy8HzKz2jwvcSpHpoK/IFiHbnUFIfr6rK6yqD/vgOeF7O9QV4ChLi0B9e3T/buPccRvLIilW3o=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFyhVwunac4Ouj9B5bRukJOECyftxOD2xxCnVllPWU4EbZD0TUR
	9kADCT0B11HFQZaVokidN0SmCCmQOy6o3GD0TCf/xoVlqw0k74sj79mV
X-Gm-Gg: AZFdTZfmuXVjteLgPZ3ItyWiMAPSIM4m74t+eYvhhP5XOesHgRxjyM0flRQD3d4i3CZ
	GVrZuNUtjetonQkUdITsbMcqCBPepD02nHEGtJHkHNp77gCG23ErHeF/s3bJ05bXwQIFPRuvsy7
	mfYsewmxV/prflj/GLiO40RPAd8r+8+PjzbbaVTj51kRxBYDo/9u1chveTCznyFJ59UL2DppZ99
	5d29FXktv0M3iv6dT9mB6llaOUfm4Ta7mBTCxNdzG9GlxSFg+jSlW+sPwIEQ68y2Qhy7IAduu+c
	cHzei3O3b9GVMIJJ88yL7EWTUozNssYktKYVxSRzPp/z4tmxtga6EKt/mXduiaFfYQH3NlcUUqt
	9vkufN7Pm88wSeYkGkwa0DSd/ZH9EqZnOIts7QIehxC7fs5D1cI0lGyZiD8YC5LRjWorl95vRcK
	tOlsVD6Vy8DqAyQjFOqTsJVMiZdh4Sv9x5X8ePbHycqYJ3OqBug5F2Vmr1U9Y1AgrSxAW15uzH/
	lpCyibrl3tEEnlQv5EUqmktslWqDbjnalNpUmlv4ue2DsrnxzErNlDd8OMFpGY1rnv2S2mocY2B
	j/8GPQ8Mvqbk5lugITvyyh1WxIH2q63uTOmURxSJNrAXMOdJZTeoiChTnSQdSgR9BPJgAjVocLP
	uDBCtB9UtprPjbbqvgw0leZW1XsU/zhmt6PqBhtAUH7cHLY8HZQcpMUmrIHs90rcdGymDDRmK+E
	rS1Te2yXesuIB8mBitjYEAAPseHgzMOajHrYcNSLGsHhnkpZBggjZbu5oNZyMe2b1IBtA+1v9Lk
	IU=
X-Received: by 2002:a05:6870:9f0d:b0:48f:e137:d92f with SMTP id 586e51a60fabf-50924ec7609mr1307929fac.58.1797400232729;
        Tue, 15 Dec 2026 21:50:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:16 -0700
Subject: [PATCH v17 7/9] serial: 8250: retire canceled RX DMA before
 reusing the receive buffer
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-7-24b663105f8d@gmail.com>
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

The generic RX timeout path pauses a transfer, copies its data and
terminates it asynchronously. Clearing rx_running at that point lets a
new receive reuse the buffer and cookie while the old callback has not
yet run. Inspecting the new cookie cannot distinguish that callback from
the completion of a new transfer.

Reserve the receive buffer until a worker has drained the canceled
callbacks. Keep FIFO access separate from callback retirement: after a
successful pause and termination, clear rx_running while rx_terminating
prevents another descriptor from reusing the buffer. Deliver the paused
data before allowing the interrupt handler to drain the FIFO through PIO.
Normal retirement only releases ownership and leaves subsequent receive
handling to the UART interrupt.
Do not issue another transfer on the channel before dmaengine_synchronize()
returns, even to a different buffer. Bursts arriving during that interval
use PIO; normal retirement permits DMA again.

Preserve the normal completion-path LSR read and gate DMA resubmission on
the receive interrupt enable, so stop_rx() prevents another transfer while
the status read retains its existing side effects.

Reject new flush work and PIO receive handling during shutdown, including
late Intel MID DMA timeouts. Stop and drain retirement work before freeing
the channels and buffer. Once RX has stopped, allow the idle flush used by
DesignWare LCR recovery during shutdown. Clear the shutdown guard before
startup configures the UART and tests its interrupts.

Check pause failures before accessing the buffer. A successful pause is
the quiescence guarantee, even when a provider still reports IN_PROGRESS.
Also accept DMA_COMPLETE after a failed pause: completion can stop the
channel before its callback acquires the port lock, leaving nothing for
the provider to pause. Retire that completed transfer normally.

A failed pause with an incomplete cookie is ambiguous: hardware may have
finished while its completion interrupt is still pending. Initially retain
the transfer and retry pause and status in the worker. Mask receive
interrupts to prevent a timeout storm and keep callbacks from copying or
resubmitting this worker-owned transfer. Back off retries from 1 ms,
allowing completion and shutdown to wake the worker immediately.

After one second of unsuccessful pause retries, stop the transfer with
dmaengine_terminate_sync() outside the port lock. An indefinite wait could
otherwise leave a request/response peer waiting for data that is stuck in
a partial DMA buffer. Report that recovery discards the pending payload:
without a stable residue it cannot safely be copied. Keep rx_running,
rx_pause_pending and rx_terminating set until termination has stopped DMA
and drained its callbacks. Then restore receive handling and allow another
DMA descriptor, without latching a permanent PIO fallback for a pause
timeout. This trades the stalled transfer's data for continued reception.

If synchronous termination fails, retain ownership and retry with a delay
that doubles from 1 ms to one second. Report the first failure and ongoing
failures every five seconds for this recovery. Completion and shutdown
wake the retry wait; shutdown takes over final channel retirement. A
permanent termination failure still leaves RX masked and its storage
reserved: the pause retry budget does not guarantee recovery from a
provider that cannot stop. Each flush starts with a fresh retry budget.
Queue both RX retirement paths on system_long_wq so the waits do not
occupy a worker slot intended for short work.

RX DMA admission already requires cmd_pause. A provider whose hardware
cannot pause must advertise that correctly. If pause nevertheless returns
-ENOSYS or -EOPNOTSUPP for an incomplete transfer, enter synchronous
recovery immediately. Unsupported pause, DMA_ERROR and asynchronous
termination failure retain the error fallback to PIO until reopen.

Keep the requested enables in the existing IER shadow and filter hardware
writes during pause retries and recovery, including termios, RS485 and
overrun-backoff changes. Apply the current enables after retirement so
stop_rx() and shutdown remain effective. Hold a runtime PM reference
around worker register accesses.

Collect stable RX data under the port lock before closing the shutdown
gate. Ignore subsequent callbacks: some providers mark an aborted cookie
complete, which could otherwise make a partial buffer look full.

Keep DesignWare from pausing or resuming RX during recovery. Allow the
empty-FIFO timeout workaround once DMA has released the FIFO, including
while callbacks retire. Exclude FIFO resets during RX DMA recovery.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Suggested-by: Raul E Rangel <rrangel@chromium.org>
Link: https://lore.kernel.org/r/20261109162135.906262-1-rrangel@chromium.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  47 +++++-
 drivers/tty/serial/8250/8250_core.c |   2 +-
 drivers/tty/serial/8250/8250_dma.c  | 276 +++++++++++++++++++++++++++++++-----
 drivers/tty/serial/8250/8250_dw.c   |  22 ++-
 drivers/tty/serial/8250/8250_port.c |  42 ++++--
 5 files changed, 330 insertions(+), 59 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 56b139bd43c5..47c5fd704af4 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -12,6 +12,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
+#include <linux/wait.h>
 #include <linux/workqueue.h>
 
 #include "../serial_mctrl_gpio.h"
@@ -54,15 +55,24 @@ struct uart_8250_dma {
 
 	struct uart_8250_port	*port;
 	struct work_struct	tx_flush_work;
+	struct work_struct	rx_flush_work;
+	wait_queue_head_t	rx_pause_wait;
+	/* Written under the port lock; sampled locklessly by the wait condition. */
+	bool			rx_pause_wakeup;
 
 	unsigned char		tx_running;
 	unsigned char		tx_err;
+	/* RX DMA may access the FIFO; independent of callback retirement. */
 	unsigned char		rx_running;
 	/* Protected by the UART port lock. */
 	bool			tx_terminating;
 	bool			tx_paused_for_flush;
 	bool			shutting_down;
 	bool			tx_flushed;
+	bool			rx_terminating;
+	/* Keep RX masked until the pending flush is retired. */
+	bool			rx_pause_pending;
+	bool			rx_err;
 };
 
 struct old_serial_port {
@@ -148,6 +158,30 @@ static inline void serial_out(struct uart_8250_port *up, int offset, int value)
 	up->port.serial_out(&up->port, offset, value);
 }
 
+static inline bool serial8250_rx_dma_running(struct uart_8250_port *up)
+{
+	return up->dma && up->dma->rx_running;
+}
+
+static inline bool serial8250_rx_dma_recovering(struct uart_8250_port *up)
+{
+	return up->dma &&
+	       (up->dma->rx_pause_pending ||
+		((up->dma->rx_err || up->dma->rx_running) && up->dma->rx_terminating));
+}
+
+/* Keep the desired enables in up->ier while RX DMA recovery masks hardware. */
+static inline void serial8250_out_IER(struct uart_8250_port *up, u8 ier)
+{
+	lockdep_assert_held_once(&up->port.lock);
+
+	if (up->dma && up->dma->shutting_down)
+		ier = 0;
+	else if (serial8250_rx_dma_recovering(up))
+		ier &= ~(UART_IER_RDI | UART_IER_RLSI | UART_IER_RTOIE);
+	serial_out(up, UART_IER, ier);
+}
+
 /**
  *	serial_lsr_in - Read LSR register and preserve flags across reads
  *	@up:	uart 8250 port
@@ -220,7 +254,7 @@ static inline void serial8250_set_THRI(struct uart_8250_port *up)
 	if (up->ier & UART_IER_THRI)
 		return;
 	up->ier |= UART_IER_THRI;
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 
 	/* Some UARTs miss the interrupt if THRE is already asserted. */
 	if ((up->bugs & UART_BUG_TXEN) && (serial_lsr_in(up) & UART_LSR_THRE))
@@ -235,7 +269,7 @@ static inline bool serial8250_clear_THRI(struct uart_8250_port *up)
 	if (!(up->ier & UART_IER_THRI))
 		return false;
 	up->ier &= ~UART_IER_THRI;
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 	return true;
 }
 
@@ -387,7 +421,7 @@ void serial8250_tx_dma_callback(void *param);
 void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
 				   struct scatterlist *sgl, unsigned int nents);
 extern int serial8250_rx_dma(struct uart_8250_port *);
-extern void serial8250_rx_dma_flush(struct uart_8250_port *);
+int serial8250_rx_dma_flush(struct uart_8250_port *p);
 extern int serial8250_request_dma(struct uart_8250_port *);
 extern void serial8250_release_dma(struct uart_8250_port *);
 
@@ -458,7 +492,12 @@ static inline int serial8250_rx_dma(struct uart_8250_port *p)
 {
 	return -1;
 }
-static inline void serial8250_rx_dma_flush(struct uart_8250_port *p) { }
+
+static inline int serial8250_rx_dma_flush(struct uart_8250_port *p)
+{
+	return 0;
+}
+
 static inline int serial8250_request_dma(struct uart_8250_port *p)
 {
 	return -1;
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index e985a36ade79..d9344fad1791 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -747,7 +747,7 @@ static void serial_8250_overrun_backoff_work(struct work_struct *work)
 
 	guard(uart_port_lock_irqsave)(&up->port);
 	up->ier |= UART_IER_RLSI | UART_IER_RDI;
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static int __serial8250_register_8250_port(struct uart_8250_port *uart,
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 18c7f53eba65..d53ee4d525d4 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -4,6 +4,9 @@
  *
  * Copyright (C) 2013 Intel Corporation
  */
+#include <linux/delay.h>
+#include <linux/ktime.h>
+#include <linux/minmax.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
 #include <linux/serial_reg.h>
@@ -55,52 +58,225 @@ void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
 }
 EXPORT_SYMBOL_GPL(serial8250_tx_dma_sync_buffer);
 
-static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
+static void serial8250_rx_dma_copy(struct uart_8250_port *p,
+				   const struct dma_tx_state *state)
 {
-	struct uart_8250_dma	*dma = p->dma;
-	struct tty_port		*tty_port = &p->port.state->port;
-	struct dma_tx_state	state;
-	enum dma_status		dma_status;
-	int			count, copied;
-
-	/*
-	 * New DMA Rx can be started during the completion handler before it
-	 * could acquire port's lock and it might still be ongoing. Don't to
-	 * anything in such case.
-	 */
-	dma_status = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
-	if (dma_status == DMA_IN_PROGRESS)
-		return;
-
-	/* Only an explicit flush can consume a paused transfer at shutdown. */
-	if (dma->shutting_down && dma_status != DMA_COMPLETE &&
-	    !(flush && dma_status == DMA_PAUSED))
-		return;
-
-	count = dma->rx_size - state.residue;
+	struct uart_8250_dma *dma = p->dma;
+	struct tty_port *tty_port = &p->port.state->port;
+	size_t count = dma->rx_size - state->residue;
+	size_t copied;
 
 	copied = tty_insert_flip_string(tty_port, dma->rx_buf, count);
 	p->port.icount.buf_overrun += count - copied;
 	p->port.icount.rx += count;
-	dma->rx_running = 0;
 
 	tty_flip_buffer_push(tty_port);
 }
 
+static void serial8250_rx_dma_recover(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+
+	/* Keep PIO and new descriptors out until the worker stops the channel. */
+	dma->rx_err = true;
+	dma->rx_terminating = true;
+	serial8250_out_IER(p, p->ier);
+}
+
+/* Try to obtain a stable residue before retiring the current descriptor. */
+static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct dma_tx_state state;
+	enum dma_status status;
+	int ret;
+
+	lockdep_assert_held_once(&p->port.lock);
+
+	ret = dmaengine_pause(dma->rxchan);
+	status = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
+	if (status == DMA_ERROR) {
+		ret = -EIO;
+		goto recover;
+	}
+	if (ret && status != DMA_COMPLETE) {
+		if (ret == -ENOSYS || ret == -EOPNOTSUPP)
+			goto recover;
+		/*
+		 * Hardware may be idle before the provider publishes completion.
+		 * Leave the descriptor alive and retry outside interrupt context;
+		 * copying its buffer is not safe until it stops.
+		 */
+		dma->rx_pause_pending = true;
+		serial8250_out_IER(p, p->ier);
+		return ret;
+	}
+	/* Some providers still report IN_PROGRESS after a successful pause. */
+	serial8250_rx_dma_copy(p, &state);
+	dma->rx_terminating = true;
+	ret = dmaengine_terminate_async(dma->rxchan);
+	if (ret)
+		goto recover;
+
+	/* DMA released the FIFO; retain the buffer until callbacks retire. */
+	dma->rx_running = 0;
+	return 0;
+
+recover:
+	serial8250_rx_dma_recover(p);
+	return ret;
+}
+
 static void dma_rx_complete(void *param)
 {
 	struct uart_8250_port *p = param;
 	struct uart_8250_dma *dma = p->dma;
-	unsigned long flags;
+	struct dma_tx_state state;
+	enum dma_status status;
 
-	uart_port_lock_irqsave(&p->port, &flags);
-	if (dma->rx_running)
-		__dma_rx_complete(p, false);
+	guard(uart_port_lock_irqsave)(&p->port);
 
-	/* Deliver a completed block on suspend, but don't rearm the UART. */
-	if (!dma->shutting_down && !dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
-		p->dma->rx_dma(p);
-	uart_port_unlock_irqrestore(&p->port, flags);
+	if (dma->shutting_down)
+		return;
+	if (serial8250_rx_dma_recovering(p)) {
+		/* Let the worker observe completion without waiting for its timeout. */
+		WRITE_ONCE(dma->rx_pause_wakeup, true);
+		wake_up(&dma->rx_pause_wait);
+		return;
+	}
+	if (dma->rx_terminating)
+		return;
+	if (dma->rx_running) {
+		status = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
+		if (status == DMA_ERROR) {
+			serial8250_rx_dma_recover(p);
+			queue_work(system_long_wq, &dma->rx_flush_work);
+			return;
+		}
+		if (status != DMA_COMPLETE)
+			return;
+		serial8250_rx_dma_copy(p, &state);
+		dma->rx_running = 0;
+	}
+
+	/* Preserve LSR read side effects when stop_rx() has disabled resubmission. */
+	if ((serial_lsr_in(p) & UART_LSR_DR) && (p->ier & UART_IER_RDI))
+		dma->rx_dma(p);
+}
+
+static int serial8250_rx_dma_terminate(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+	unsigned int delay_us = 1 * USEC_PER_MSEC;
+	ktime_t start = ktime_get();
+	ktime_t last_report = start;
+	bool warned = false;
+	int ret;
+
+	for (;;) {
+		scoped_guard(uart_port_lock_irqsave, &p->port) {
+			/* Let shutdown take over without waiting for the retry delay. */
+			if (dma->shutting_down)
+				return -ESHUTDOWN;
+			WRITE_ONCE(dma->rx_pause_wakeup, false);
+		}
+		ret = dmaengine_terminate_sync(dma->rxchan);
+		if (!ret)
+			return 0;
+
+		if (!warned || ktime_ms_delta(ktime_get(), last_report) >= 5 * MSEC_PER_SEC) {
+			dev_err(p->port.dev, "failed to stop RX DMA after %lld ms: %d\n",
+				ktime_ms_delta(ktime_get(), start), ret);
+			last_report = ktime_get();
+			warned = true;
+		}
+		/* Failed termination cannot release the buffer or the UART FIFO. */
+		wait_event_hrtimeout(dma->rx_pause_wait, READ_ONCE(dma->rx_pause_wakeup),
+				     ns_to_ktime(delay_us * NSEC_PER_USEC));
+		delay_us = min(delay_us * 2, 1 * USEC_PER_SEC);
+	}
+}
+
+static bool serial8250_rx_dma_retry_flush(struct uart_8250_port *p, ktime_t start,
+					int *timeout_error)
+{
+	struct uart_8250_dma *dma = p->dma;
+	int ret;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	*timeout_error = 0;
+	/* Shutdown cancels this work and drains both DMA channels. */
+	if (dma->shutting_down)
+		return false;
+	/* Serialize reset with completion and shutdown notifications. */
+	WRITE_ONCE(dma->rx_pause_wakeup, false);
+	if (!dma->rx_pause_pending || dma->rx_terminating)
+		return false;
+
+	ret = serial8250_rx_dma_try_flush(p);
+	if (!dma->rx_pause_pending || dma->rx_terminating)
+		return false;
+	if (ktime_ms_delta(ktime_get(), start) < 1 * MSEC_PER_SEC)
+		return true;
+
+	dma->rx_terminating = true;
+	*timeout_error = ret;
+	return false;
+}
+
+static void serial8250_rx_dma_flush_work(struct work_struct *work)
+{
+	struct uart_8250_dma *dma = container_of(work, struct uart_8250_dma, rx_flush_work);
+	struct uart_8250_port *p = dma->port;
+	unsigned int delay_us = 1 * USEC_PER_MSEC;
+	ktime_t start = ktime_get();
+	bool recover, restore_rx, fallback;
+	int timeout_error;
+
+	guard(serial8250_rpm)(p);
+
+	while (serial8250_rx_dma_retry_flush(p, start, &timeout_error)) {
+		/* Notifications also cover completion or shutdown before sleeping. */
+		wait_event_hrtimeout(dma->rx_pause_wait, READ_ONCE(dma->rx_pause_wakeup),
+				     ns_to_ktime(delay_us * NSEC_PER_USEC));
+		delay_us = min(delay_us * 2, 1 * USEC_PER_SEC);
+	}
+
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		if (dma->shutting_down)
+			return;
+		recover = dma->rx_err || (dma->rx_running && dma->rx_terminating);
+		fallback = dma->rx_err;
+	}
+
+	if (timeout_error)
+		dev_warn(p->port.dev, "RX DMA pause timed out: %d; discarding pending data\n",
+			 timeout_error);
+
+	if (recover) {
+		if (serial8250_rx_dma_terminate(p))
+			return;
+	} else {
+		dmaengine_synchronize(dma->rxchan);
+	}
+
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		restore_rx = recover || dma->rx_pause_pending;
+		dma->rx_pause_pending = false;
+		dma->rx_terminating = false;
+		dma->rx_running = 0;
+		if (dma->shutting_down)
+			return;
+
+		if (!restore_rx)
+			return;
+
+		/* Apply the current enables, including any intervening stop_rx(). */
+		serial8250_out_IER(p, p->ier);
+	}
+	if (fallback)
+		dev_warn(p->port.dev, "RX DMA failed, using PIO\n");
 }
 
 int serial8250_tx_dma(struct uart_8250_port *p)
@@ -227,6 +403,9 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 
 	if (dma->shutting_down || dma->rx_running)
 		return 0;
+	/* A retiring transfer has released the FIFO, but not its buffer. */
+	if (dma->rx_err || dma->rx_terminating)
+		return -EIO;
 
 	serial8250_do_prepare_rx_dma(p);
 
@@ -246,16 +425,26 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 	return 0;
 }
 
-void serial8250_rx_dma_flush(struct uart_8250_port *p)
+int serial8250_rx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
+	int ret;
 
-	if (!dma || !dma->rxchan || !dma->rx_running)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
 
-	dmaengine_pause(dma->rxchan);
-	__dma_rx_complete(p, true);
-	dmaengine_terminate_async(dma->rxchan);
+	if (!serial8250_rx_dma_running(p))
+		return 0;
+	/* A late interrupt must not hand a still-active receiver to PIO. */
+	if (dma->shutting_down)
+		return -ESHUTDOWN;
+	if (dma->rx_terminating)
+		return -EIO;
+	if (dma->rx_pause_pending)
+		return -EAGAIN;
+
+	ret = serial8250_rx_dma_try_flush(p);
+	queue_work(system_long_wq, &dma->rx_flush_work);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_flush);
 
@@ -354,11 +543,17 @@ int serial8250_request_dma(struct uart_8250_port *p)
 
 	dma->port = p;
 	INIT_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
+	INIT_WORK(&dma->rx_flush_work, serial8250_rx_dma_flush_work);
+	init_waitqueue_head(&dma->rx_pause_wait);
 
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		dma->tx_terminating = false;
 		dma->tx_paused_for_flush = false;
 		dma->tx_flushed = false;
+		dma->rx_terminating = false;
+		dma->rx_pause_pending = false;
+		WRITE_ONCE(dma->rx_pause_wakeup, false);
+		dma->rx_err = false;
 		dma->shutting_down = false;
 	}
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
@@ -382,10 +577,15 @@ void serial8250_release_dma(struct uart_8250_port *p)
 		return;
 
 	cancel_work_sync(&dma->tx_flush_work);
+	cancel_work_sync(&dma->rx_flush_work);
 
 	/* Release RX resources */
 	dmaengine_terminate_sync(dma->rxchan);
-	dma->rx_running = 0;
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->rx_running = 0;
+		dma->rx_terminating = false;
+		dma->rx_pause_pending = false;
+	}
 	dma_free_coherent(dmaengine_get_dma_device(dma->rxchan), dma->rx_size,
 			  dma->rx_buf, dma->rx_addr);
 	dma_release_channel(dma->rxchan);
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 76fdb1d9272f..8fd8c65f98f9 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -117,6 +117,10 @@ static int dw8250_pause_dma(struct uart_8250_dma *dma)
 	if (!dma)
 		return 0;
 
+	/* The RX worker owns pause and termination until the FIFO is safe. */
+	if (dma->rx_running && (dma->rx_terminating || dma->rx_pause_pending))
+		return -EBUSY;
+
 	/* A cancelled transfer may still write to THR until synchronized. */
 	if (dma->tx_terminating && !dma->tx_paused_for_flush)
 		return -EBUSY;
@@ -434,9 +438,9 @@ static void dw8250_quirk_ier_kick(struct uart_port *p)
 	if (!(lsr & UART_LSR_THRE))
 		return;
 
-	serial_port_out(p, UART_IER, up->ier | UART_IER_THRI);
+	serial8250_out_IER(up, up->ier | UART_IER_THRI);
 	serial_port_in(p, UART_LCR);		/* safe, no side-effects */
-	serial_port_out(p, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static int dw8250_handle_irq(struct uart_port *p)
@@ -473,6 +477,9 @@ static int dw8250_handle_irq(struct uart_port *p)
 
 	d->no_int_count = 0;
 
+	if (up->dma && up->dma->shutting_down)
+		return 1;
+
 	/*
 	 * There are ways to get Designware-based UARTs into a state where
 	 * they are asserting UART_IIR_RX_TIMEOUT but there is no actual
@@ -480,10 +487,11 @@ static int dw8250_handle_irq(struct uart_port *p)
 	 * read.  If we don't do this then the "RX TIMEOUT" interrupt will
 	 * fire forever.
 	 *
-	 * This problem has only been observed so far when not in DMA mode
-	 * so we limit the workaround only to non-DMA mode.
+	 * Only read the FIFO when DMA no longer owns it, including PIO fallback
+	 * after a DMA error.
 	 */
-	if (!(quirks & DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ) && !up->dma && rx_timeout) {
+	if (!(quirks & DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ) &&
+	    !serial8250_rx_dma_running(up) && rx_timeout) {
 		status = serial_lsr_in(up);
 
 		/*
@@ -498,7 +506,9 @@ static int dw8250_handle_irq(struct uart_port *p)
 	}
 
 	/* Manually stop the Rx DMA transfer when acting as flow controller */
-	if (quirks & DW_UART_QUIRK_IS_DMA_FC && up->dma && up->dma->rx_running && rx_timeout) {
+	if ((quirks & DW_UART_QUIRK_IS_DMA_FC) && rx_timeout &&
+	    serial8250_rx_dma_running(up) &&
+	    !up->dma->rx_terminating && !up->dma->rx_pause_pending) {
 		status = serial_lsr_in(up);
 
 		if (status & (UART_LSR_DR | UART_LSR_BI)) {
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 8a6ebde2ca02..b26a722520af 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1292,7 +1292,7 @@ static void serial8250_stop_rx(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-	serial_port_out(port, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 /**
@@ -1318,7 +1318,9 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 	 * Enable previously disabled RX interrupts.
 	 */
 	if (!(p->port.rs485.flags & SER_RS485_RX_DURING_TX)) {
-		serial8250_clear_and_reinit_fifos(p);
+		/* The console clears its own IER and never uses DMA. */
+		if (!toggle_ier || !serial8250_rx_dma_recovering(p))
+			serial8250_clear_and_reinit_fifos(p);
 
 		if (toggle_ier) {
 			/*
@@ -1332,7 +1334,7 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 			lockdep_assert_held_once(&p->port.lock);
 
 			p->ier |= UART_IER_RLSI | UART_IER_RDI;
-			serial_port_out(&p->port, UART_IER, p->ier);
+			serial8250_out_IER(p, p->ier);
 		}
 	}
 }
@@ -1615,7 +1617,7 @@ static void serial8250_disable_ms(struct uart_port *port)
 	mctrl_gpio_disable_ms_no_sync(up->gpios);
 
 	up->ier &= ~UART_IER_MSI;
-	serial_port_out(port, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static void serial8250_enable_ms(struct uart_port *port)
@@ -1634,7 +1636,7 @@ static void serial8250_enable_ms(struct uart_port *port)
 	up->ier |= UART_IER_MSI;
 
 	guard(serial8250_rpm)(up);
-	serial_port_out(port, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 void serial8250_read_char(struct uart_8250_port *up, u16 lsr)
@@ -1836,8 +1838,7 @@ static bool handle_rx_dma(struct uart_8250_port *up, unsigned int iir)
 		fallthrough;
 	case UART_IIR_RLSI:
 	case UART_IIR_RX_TIMEOUT:
-		serial8250_rx_dma_flush(up);
-		return true;
+		return !serial8250_rx_dma_flush(up);
 	}
 	return up->dma->rx_dma(up);
 }
@@ -1857,15 +1858,22 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 
 	lockdep_assert_held_once(&port->lock);
 
+	if (up->dma && up->dma->shutting_down)
+		return;
+
 	status = serial_lsr_in(up);
 
 	/*
 	 * Recover from no-data-ready and FIFO error condition to avoid getting
 	 * stuck in the ISR.
 	 */
-	if (!(status & UART_LSR_DR) && (status & UART_LSR_FIFOE))
+	if (!(status & UART_LSR_DR) && (status & UART_LSR_FIFOE) &&
+	    !serial8250_rx_dma_running(up))
 		serial8250_clear_and_reinit_fifos(up);
 
+	if (serial8250_rx_dma_recovering(up))
+		skip_rx = true;
+
 	/*
 	 * If port is stopped and there are no error conditions in the
 	 * FIFO, then don't drain the FIFO, as this may lead to TTY buffer
@@ -2362,6 +2370,12 @@ int serial8250_do_startup(struct uart_port *port)
 
 	guard(serial8250_rpm)(up);
 
+	/* The previous shutdown has drained DMA and its callbacks. */
+	scoped_guard(uart_port_lock_irqsave, port) {
+		if (up->dma)
+			up->dma->shutting_down = false;
+	}
+
 	serial8250_startup_special(port);
 
 	/*
@@ -2536,8 +2550,16 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 * Synchronize UART_IER access against the console.
 	 */
 	scoped_guard(uart_port_lock_irqsave, port) {
-		if (up->dma)
+		if (up->dma) {
+			/* Collect stable RX data before termination can complete the cookie. */
+			if (up->dma->rx_running)
+				serial8250_rx_dma_flush(up);
 			up->dma->shutting_down = true;
+			if (up->dma->rx_pause_pending || up->dma->rx_terminating) {
+				WRITE_ONCE(up->dma->rx_pause_wakeup, true);
+				wake_up(&up->dma->rx_pause_wait);
+			}
+		}
 		up->ier = 0;
 		serial_port_out(port, UART_IER, 0);
 	}
@@ -2890,7 +2912,7 @@ static void serial8250_set_ier(struct uart_port *port, struct ktermios *termios)
 	if (up->capabilities & UART_CAP_RTOIE)
 		up->ier |= UART_IER_RTOIE;
 
-	serial_port_out(port, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static void serial8250_set_efr(struct uart_port *port, struct ktermios *termios)

-- 
2.53.0


