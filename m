Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720FB606A32D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 04:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tk5Au63k
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrs8x4tyvz3f25;
	Sat, 19 Dec 2026 15:33:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::2c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797654817;
	cv=none; b=OE0PtIpBKnFxc2YAz2mcQ92+xtq/ZpTNb6P+fw3NTf/U/HgndwRrWEzMOTYaNS+JjdVrURcFeyLeJSmUhlpaWzaoupoRCMCdzDOYxLlMKlimJITzIAeW+wezNxVoauffrMX12952DC+ewdLNAJNN8ItWFr1K0daLsAUk20g04USKKncpyCb/WPMfKWMuzzbBiqXzOdnh97533Wm+xXvznVz1KThzpobGPK7Ls1uHXAm0JL4KrpiHokdPZOKdc19rPhZHCzBC+fAEn4yENHukob02WZ7d5Vi8wWZFpabAQz4LKdIkSN1ud3y8akDDJT+5VnqaCG5ciBKFEiIXPfdYmw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797654817; c=relaxed/relaxed;
	bh=eVGqX2B9AekZOv2Lb0izn0K18KInff9bXoc+1wjTXpM=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=BRWRmlAptOaR0+BDpDwR5F/Rj7lVWAZr7mP7kzFYRHPVNdlIpwEQQUqcUsisiSnhYKQi2TgRk43anHdHFPn/wgSEKMgLz8a67QLFak2gudbswc0I5tk6/uzv313L0u+qXZ6GYYEKm8TRd+tgmeDrmcaNXYyKQkzmcBk47z92m1oW7dZ7um8reRHpE30P06FEMXfvVzd+V7BcQDXO71HNG/k/dfGwP/eHxeFzwVhUkxqKylbw/Ol+SbDeIjwDqnz4EeoogqFvR+XhpW48iW3IFCmoRZBwK0/TSVG6GCQfYSVqsatKw6JTA4b9wg8mXhu9PZ7uOxG2zc2ovb0d0KniXw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tk5Au63k; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tk5Au63k;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x2c.google.com (mail-oa1-x2c.google.com [IPv6:2001:4860:4864:20::2c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrs8v0Mq1z3f1n
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 15:33:35 +1100 (AEDT)
Received: by mail-oa1-x2c.google.com with SMTP id 586e51a60fabf-4932b13c4ccso1674058fac.3
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 20:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654813; x=1798259613; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eVGqX2B9AekZOv2Lb0izn0K18KInff9bXoc+1wjTXpM=;
        b=Tk5Au63ktjkk4nOE41JFvSWV6FH5gUogU9/p6TNv0DgdMIzJJK991/4ICf760wCHxy
         dyHjCbl++EBCSBq/XNI8aUL/zkEbkhvSMvzvPcWyiWX4doCS1C5Cyt7sfTSSNyB0ZCA7
         qLRAZOIDncJx1UomTBu7HYua7RfaS64hM4yyu7WpuYyDZiwIun/I0wHJ/sYtFDdtDX9X
         6pgA99L3GAatGALCSJEfENXonHoQ3bgbOVPL3Q91hHfO/yBLrvS984+RSjnVCU/oCVyl
         kpM2J6jRy8cYbAHltrBx/tWIBz5/hUIhbONBCO2TfwmovJa7MqdVFhkg4ScOzgpf2Xjs
         b0mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654813; x=1798259613;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eVGqX2B9AekZOv2Lb0izn0K18KInff9bXoc+1wjTXpM=;
        b=uteyieGzekFfs4JaY0jFaFqrKCyQBcCGaH7HkELAZwGAK7gw7aEnhC+T8P8iohARBK
         r0itE2/XNRw9307x2gjOsFUVoL44aoxRL+U3O1aIg2wzptBAdwH9QxEGkLPUoU3xnkv9
         hLzeNMZUKm4MAHC5vul/djSdW8DwJ3ILttB+vw4ncAlghSj0zaaHyAo7kIhqIyZ+rIiN
         qtq+NcwVQ5r8p8tBzh/BBIOiWPNtBJIVdMo3GipeU4UtbildwayMxc8LXpieIGDoUTWK
         i0PSkedBZu0L7tyKdR8DmvYBn7JcmE5sw51Fpojfo5ZjCcmsnFvAn82Z5fQ2HYyrTAdp
         4/eg==
X-Forwarded-Encrypted: i=1; AL+hErHLHOW6mBF7jOEppWuJkWsJ87eHXv0TItNg4W5r1/P+D5pL9v8XJlVjR5KWkMNjXHinS4Wv4KiBQ5Pf5e0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGAy2JRiXrLEHWCfb7nvs3WepanQ8zN32MYAWm4jGhINNk3583N
	aScOG70m8SM3mKHRNK9D5SpvZBDoyrjWL2wthOmKPZUVgyw8fEZs3rVP
X-Gm-Gg: AZFdTZfIf89Dm6HekgoEeJtC4P5wFcv2TdKZWeXfqt1vAUFunTb1VX7VgLvs0+g4qxL
	eUmMmpEribTDEjctmYfb+C/21Dh0SfDSOGR9tiYjxihJjK2KoUP8cFT8W3x00s41uCND+bnPmb6
	TRXLSFA27nCJUKjlAdd8RlkkLSUet5S/P/7AEVOTzp4rOTPBbMu2n6T8kt2wKApz3ErCyJj37Sq
	YrHkYCMrBdrdh/R/sRBEX3eq6sPrrld2XAd76Om98FtTZdAqW2QPghG6JD/Sfq4QNSAISc7RH2u
	CMeL98fzj/O2aIPGdd9FURGQlPKy+FWd9zo+X6wajVdRt6VbSbCIpfBZaOaJR3XrbcOgqsFKvAi
	XRCDtXOhIR1AqDViv1xFGy2HQP5Pmq/A2FHd5dQeQ+WtlUiAFpJlq0xX/zHg/IkOCuhGnFShp4w
	ZcJjsuf3Pxipcr7f8wACsDiRFSbXi9iX9uZ/qRtIwxxtS6t4IlFy4LtuGszNerjNtqe1tiLVhd7
	wSaYzZ9o64f55xkm9kRD0LNVoFNsNZnXqoNgMWdBqbWlCbOU76hhSIKcj2pbr44ImKeyQJov9iw
	cP0cJIx1KmoLiYvIdRUn4ulmdlTrcUcH9CF913W2IBCOgpxDIedZ3o0kpCGzo2OhxI41ykTVYE/
	3kRLcIR7e1zgafKEGLD1hKc1ZhtwPA2q0w4LPWLnUZtQ8hlFMRtjKvA5SArXm/xDJxRbeMGMf7n
	z9pIumPLoMg8oHTw2p8o2P+CIYpqp6UHuQkOpQc8YudrjrpMrGbnU3ZJXIXCFujzIg2G3u38vvQ
	IwI
X-Received: by 2002:a05:6871:d207:b0:506:ee9f:3eed with SMTP id 586e51a60fabf-51215db5d2amr543529fac.6.1797654812585;
        Fri, 18 Dec 2026 20:33:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:32 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:33:03 -0700
Subject: [PATCH v18 13/15] serial: 8250: retire canceled RX DMA before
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-13-02f62c3f636f@gmail.com>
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
DesignWare LCR recovery during shutdown.

Check pause failures before accessing the buffer. A successful pause is
the quiescence guarantee, even when a provider still reports IN_PROGRESS.
Also accept DMA_COMPLETE after a failed pause: completion can stop the
channel before its callback acquires the port lock, leaving nothing for
the provider to pause. Retire that completed transfer normally.

A failed pause with an incomplete cookie is ambiguous: hardware may have
finished while its completion interrupt is still pending. Initially retain
the transfer and retry pause and status in the worker. Mask receive
interrupts to prevent a timeout storm and keep callbacks from copying or
resubmitting this worker-owned transfer. Use freezable delayed work with
exponential backoff starting at one tick. An arriving completion brings
the next pause attempt forward.

If the pause remains inconclusive after one second, terminate the
transfer synchronously outside the port lock. Without a stable residue
the pending payload cannot safely be copied. Report that loss and allow
DMA again after the channel stops and callbacks retire, unless a
stop attempt failed.

On termination failure retain ownership and retry with a delay capped at
one second. Rate-limit diagnostics and keep RX masked if the channel
cannot stop. Shutdown cancels the work and takes over retirement.

RX DMA admission already requires cmd_pause. A provider whose hardware
cannot pause must advertise that correctly. If pause nevertheless returns
-ENOSYS or -EOPNOTSUPP for an incomplete transfer, enter synchronous
recovery immediately. Unsupported pause, DMA_ERROR and asynchronous
termination failure retain the error fallback to PIO until reopen.
Latch the same fallback if a worker's stop attempt fails.

Keep the requested enables in the existing IER shadow and filter hardware
writes during pause retries and recovery, including termios, RS485 and
overrun-backoff changes. Apply the current enables after retirement so
stop_rx() and shutdown remain effective. Hold a runtime PM reference
around worker register accesses.

On suspend, collect stable RX data before closing the shutdown gate,
including a completion that raced a pending pause retry. Ignore later
callbacks: some providers mark an aborted cookie complete, which could
otherwise make a partial buffer look full.

When a running transfer hands the FIFO back to PIO, sample line
status again before reading. DMA can take the last byte between
the initial interrupt status read and the pause.

Flush RX DMA before resetting the FIFO, including for RS-485 turnaround.
If the flush stalls, defer the RX reset and leave newer TX data alone.
Keep a half-duplex transmitter idle until RX releases the FIFO so local
echo cannot enter the old buffer. Retry queued output after recovery.
Stop the RZ/N1 request source before pausing and arm it only after
preparing a descriptor. Shut the request source back off if submission
fails.

Pass OMAP timeout and direction changes through the same retirement
gate. Only deliver a paused transfer after termination succeeds and any
in-flight bytes drain. On failure leave the FIFO alone until recovery
stops the channel. Clear the OMAP interrupt masks before falling back to
PIO, respecting throttle and half-duplex direction. Refuse runtime
suspend while a failed flush still owns the receiver. Retire the
descriptor even if the provider reports DMA_COMPLETE before its
callback runs. Restore receive interrupts on non-EFR2 ports and
apply the K3 empty timeout workaround on fallback to PIO. Check
for data or break again before reading a byte. On non-EFR2 ports
resample only after flushing a running transfer and retain the
clear-on-read error bits from the first line status read.

Defer DesignWare divisor and line-control updates while DMA recovery
prevents safe register access. Replay the requested settings once both
directions permit it. Retain a failed replay and check LCR readback
before clearing the request. Retry a busy UART from delayed work even
if there is no more DMA traffic. Cancel the retry at shutdown. Allow
the empty-FIFO timeout workaround after DMA releases the FIFO, including
while callbacks retire.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Suggested-by: Raul E Rangel <rrangel@chromium.org>
Link: https://lore.kernel.org/r/20261109162135.906262-1-rrangel@chromium.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  56 ++++++-
 drivers/tty/serial/8250/8250_core.c |   2 +-
 drivers/tty/serial/8250/8250_dma.c  | 301 ++++++++++++++++++++++++++++++------
 drivers/tty/serial/8250/8250_dw.c   | 119 ++++++++++----
 drivers/tty/serial/8250/8250_omap.c | 268 ++++++++++++++++++--------------
 drivers/tty/serial/8250/8250_port.c |  70 +++++++--
 6 files changed, 590 insertions(+), 226 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index c2002cb89999..21cabb3109bc 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -21,9 +21,12 @@ struct uart_8250_dma {
 	int (*tx_dma)(struct uart_8250_port *p);
 	int (*rx_dma)(struct uart_8250_port *p);
 	bool (*use_rx_pio)(struct uart_8250_port *p);
+	int (*flush_rx_dma)(struct uart_8250_port *p);
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
 	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
+	void (*finish_rx_dma)(struct uart_8250_port *p);
+	void (*rx_recovered)(struct uart_8250_port *p);
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -59,9 +62,14 @@ struct uart_8250_dma {
 	struct uart_8250_port	*port;
 	struct delayed_work	tx_flush_work;
 	struct ktermios		old_termios;
+	struct delayed_work	rx_flush_work;
+	unsigned long		rx_pause_deadline;
+	unsigned long		rx_retry_delay;
+	u8			rx_ier_mask;
 
 	unsigned char		tx_running;
 	unsigned char		tx_err;
+	/* RX DMA may access the FIFO; independent of callback retirement. */
 	unsigned char		rx_running;
 	/* Protected by the UART port lock. */
 	bool			tx_terminating;
@@ -72,6 +80,12 @@ struct uart_8250_dma {
 	bool			old_termios_valid;
 	bool			shutting_down;
 	bool			tx_flushed;
+	bool			rx_terminating;
+	/* Keep RX masked until the pending flush is retired. */
+	bool			rx_pause_pending;
+	bool			rx_clear_pending;
+	bool			rx_tx_pending;
+	bool			rx_err;
 };
 
 /* Suspend and live port reconfiguration retain the receiving tty. */
@@ -171,6 +185,30 @@ static inline void serial_out(struct uart_8250_port *up, int offset, int value)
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
+		ier &= ~(UART_IER_RDI | UART_IER_RLSI | UART_IER_RTOIE | up->dma->rx_ier_mask);
+	serial_out(up, UART_IER, ier);
+}
+
 /**
  *	serial_lsr_in - Read LSR register and preserve flags across reads
  *	@up:	uart 8250 port
@@ -232,7 +270,7 @@ static inline void serial8250_mask_rx(struct uart_8250_port *up)
 
 	guard(serial8250_rpm)(up);
 	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static inline u32 serial_dl_read(struct uart_8250_port *up)
@@ -253,7 +291,7 @@ static inline void serial8250_set_THRI(struct uart_8250_port *up)
 	if (up->ier & UART_IER_THRI)
 		return;
 	up->ier |= UART_IER_THRI;
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 
 	/* Some UARTs miss the interrupt if THRE is already asserted. */
 	if ((up->bugs & UART_BUG_TXEN) && (serial_lsr_in(up) & UART_LSR_THRE))
@@ -268,7 +306,7 @@ static inline bool serial8250_clear_THRI(struct uart_8250_port *up)
 	if (!(up->ier & UART_IER_THRI))
 		return false;
 	up->ier &= ~UART_IER_THRI;
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 	return true;
 }
 
@@ -420,7 +458,7 @@ int serial8250_tx_dma_submit(struct uart_8250_port *p, struct dma_async_tx_descr
 void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
 				   struct scatterlist *sgl, unsigned int nents);
 extern int serial8250_rx_dma(struct uart_8250_port *);
-extern void serial8250_rx_dma_flush(struct uart_8250_port *);
+int serial8250_rx_dma_flush(struct uart_8250_port *p);
 extern int serial8250_request_dma(struct uart_8250_port *);
 extern void serial8250_release_dma(struct uart_8250_port *);
 
@@ -511,7 +549,12 @@ static inline int serial8250_rx_dma(struct uart_8250_port *p)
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
@@ -536,7 +579,8 @@ static inline bool serial8250_em485_tx_busy(struct uart_8250_port *p)
 	lockdep_assert_held_once(&port->lock);
 
 	if ((p->em485 && (!p->em485->tx_stopped || p->em485->active_timer)) ||
-	    serial8250_tx_dma_running(p) || (p->ier & UART_IER_THRI))
+	    (p->dma && p->dma->rx_tx_pending) || serial8250_tx_dma_running(p) ||
+	    (p->ier & UART_IER_THRI))
 		return true;
 
 	if (!port->state || !tty_port_initialized(&port->state->port) ||
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index da816468d0d6..86a7c7ed6e30 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -760,7 +760,7 @@ static void serial_8250_overrun_backoff_work(struct work_struct *work)
 	     !(up->port.rs485.flags & SER_RS485_RX_DURING_TX)))
 		return;
 	up->ier |= UART_IER_RLSI | UART_IER_RDI;
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static int __serial8250_register_8250_port(struct uart_8250_port *uart,
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 7d7500e3d856..d1db5a9d834a 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -4,6 +4,8 @@
  *
  * Copyright (C) 2013 Intel Corporation
  */
+#include <linux/jiffies.h>
+#include <linux/minmax.h>
 #include <linux/rcupdate.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
@@ -135,55 +137,219 @@ static enum dma_status serial8250_rx_dma_status(struct uart_8250_port *p,
 	return status;
 }
 
-static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
+static void serial8250_dma_synchronize(struct dma_chan *chan)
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
-	dma_status = serial8250_rx_dma_status(p, &state);
-	if (dma_status == DMA_IN_PROGRESS)
-		return;
-
-	/* Only an explicit flush can consume a paused transfer at shutdown. */
-	if (dma->shutting_down && dma_status != DMA_COMPLETE &&
-	    !(flush && dma_status == DMA_PAUSED))
-		return;
+	if (chan->device->device_synchronize)
+		dmaengine_synchronize(chan);
+	else
+		/* A tasklet may have detached a completion before termination. */
+		synchronize_rcu();
+}
 
-	count = dma->rx_size - state.residue;
+static void serial8250_rx_dma_copy(struct uart_8250_port *p,
+				   const struct dma_tx_state *state)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct tty_port *tty_port = &p->port.state->port;
+	size_t count, copied;
 
+	if (WARN_ON_ONCE(state->residue > dma->rx_size))
+		return;
+	count = dma->rx_size - state->residue;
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
+	if (!dma->rx_pause_pending)
+		serial8250_out_IER(p, p->ier);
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
+	status = serial8250_rx_dma_status(p, &state);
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
+		if (!dma->rx_pause_pending) {
+			dma->rx_pause_pending = true;
+			dma->rx_pause_deadline = jiffies + HZ;
+			serial8250_out_IER(p, p->ier);
+		}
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
 
 	if (READ_ONCE(dma->rx_query) == current)
 		return;
 
-	uart_port_lock_irqsave(&p->port, &flags);
-	if (dma->rx_running)
-		__dma_rx_complete(p, false);
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (dma->shutting_down)
+		return;
+	if (dma->rx_pause_pending && !dma->rx_terminating) {
+		/* Completion can resolve a failed pause before the next retry. */
+		mod_delayed_work(system_freezable_wq, &dma->rx_flush_work, 0);
+		return;
+	}
+	if (dma->rx_terminating)
+		return;
+	if (dma->rx_running) {
+		status = serial8250_rx_dma_status(p, &state);
+		if (status == DMA_ERROR) {
+			if (dma->finish_rx_dma)
+				dma->finish_rx_dma(p);
+			serial8250_rx_dma_recover(p);
+			queue_delayed_work(system_freezable_wq, &dma->rx_flush_work, 0);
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
+static void serial8250_rx_dma_retry(struct uart_8250_dma *dma, unsigned long limit)
+{
+	unsigned long delay = dma->rx_retry_delay ?: 1;
+
+	dma->rx_retry_delay = min(delay * 2, (unsigned long)HZ);
+	queue_delayed_work(system_freezable_wq, &dma->rx_flush_work, min(delay, limit));
+}
+
+static void serial8250_rx_dma_flush_work(struct work_struct *work)
+{
+	struct uart_8250_dma *dma = container_of(to_delayed_work(work),
+						struct uart_8250_dma, rx_flush_work);
+	struct uart_8250_port *p = dma->port;
+	bool recover, restore_rx;
+	int ret;
+
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		/* Shutdown cancels this work and drains both channels. */
+		if (dma->shutting_down || (!dma->rx_pause_pending && !dma->rx_terminating))
+			return;
+
+		if (!dma->rx_terminating) {
+			ret = serial8250_rx_dma_try_flush(p);
+			if (!dma->rx_terminating) {
+				unsigned long now = jiffies;
+
+				if (time_before(now, dma->rx_pause_deadline)) {
+					serial8250_rx_dma_retry(dma, dma->rx_pause_deadline - now);
+					return;
+				}
+
+				dma->rx_terminating = true;
+				dev_warn_ratelimited(p->port.dev,
+						     "RX DMA pause timed out: %d; discarding pending data\n",
+						     ret);
+			}
+			dma->rx_retry_delay = 0;
+		}
+
+		recover = dma->rx_running;
+		restore_rx = recover || dma->rx_pause_pending;
+	}
 
-	/* Deliver a completed block on suspend, but don't rearm the UART. */
-	if (!dma->shutting_down && !dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
-		p->dma->rx_dma(p);
-	uart_port_unlock_irqrestore(&p->port, flags);
+	if (recover) {
+		ret = dmaengine_terminate_async(dma->rxchan);
+		if (ret) {
+			dev_err_ratelimited(p->port.dev, "failed to stop RX DMA: %d\n", ret);
+			guard(uart_port_lock_irqsave)(&p->port);
+			dma->rx_err = true;
+			if (!dma->shutting_down)
+				serial8250_rx_dma_retry(dma, HZ);
+			return;
+		}
+	}
+	serial8250_dma_synchronize(dma->rxchan);
+
+	if (restore_rx)
+		serial8250_rpm_get(p);
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->rx_pause_pending = false;
+		dma->rx_terminating = false;
+		dma->rx_running = 0;
+		dma->rx_retry_delay = 0;
+		if (dma->shutting_down || !restore_rx)
+			break;
+
+		if (dma->rx_clear_pending) {
+			/* New output may already be in the transmit FIFO. */
+			serial_out(p, UART_FCR, (p->fcr & ~UART_FCR_CLEAR_XMIT) |
+						UART_FCR_CLEAR_RCVR);
+			dma->rx_clear_pending = false;
+		}
+
+		/* Apply current enables, including any intervening stop_rx(). */
+		if (dma->rx_recovered)
+			dma->rx_recovered(p);
+		serial8250_out_IER(p, p->ier);
+		if (dma->rx_tx_pending) {
+			dma->rx_tx_pending = false;
+			if (p->port.x_char || (!uart_tx_stopped(&p->port) &&
+			    !kfifo_is_empty(&p->port.state->port.xmit_fifo)))
+				p->port.ops->start_tx(&p->port);
+		}
+		if (dma->rx_err)
+			dev_warn(p->port.dev, "RX DMA failed, using PIO\n");
+	}
+	if (restore_rx)
+		serial8250_rpm_put(p);
 }
 
 int serial8250_tx_dma(struct uart_8250_port *p)
@@ -251,15 +417,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	return ret;
 }
 
-static void serial8250_dma_synchronize(struct dma_chan *chan)
-{
-	if (chan->device->device_synchronize)
-		dmaengine_synchronize(chan);
-	else
-		/* A tasklet may have detached a completion before termination. */
-		synchronize_rcu();
-}
-
 static void serial8250_tx_dma_flush_work(struct work_struct *work)
 {
 	struct uart_8250_dma *dma = container_of(to_delayed_work(work), struct uart_8250_dma,
@@ -343,8 +500,9 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 
 	if (dma->shutting_down || dma->rx_running)
 		return 0;
-
-	serial8250_do_prepare_rx_dma(p);
+	/* A retiring transfer has released the FIFO, but not its buffer. */
+	if (dma->rx_err || dma->rx_terminating)
+		return -EIO;
 
 	desc = dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
 					   dma->rx_size, DMA_DEV_TO_MEM,
@@ -352,28 +510,57 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 	if (!desc)
 		return -EBUSY;
 
-	dma->rx_running = 1;
+	serial8250_do_prepare_rx_dma(p);
 	dmaengine_desc_set_callback(desc, dma_rx_complete, NULL, p);
 
 	dma->rx_cookie = dmaengine_submit(desc);
+	if (dma_submit_error(dma->rx_cookie)) {
+		if (dma->finish_rx_dma)
+			dma->finish_rx_dma(p);
+		return dma->rx_cookie;
+	}
 
+	dma->rx_running = 1;
 	dma_async_issue_pending(dma->rxchan);
 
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
-	/* A terminated cookie may later report COMPLETE with no valid residue. */
-	dma->rx_running = 0;
-	dmaengine_terminate_async(dma->rxchan);
+	if (!serial8250_rx_dma_running(p))
+		return 0;
+	/* A late interrupt must not hand a still-active receiver to PIO. */
+	if (dma->shutting_down)
+		return -ESHUTDOWN;
+	if (dma->rx_terminating)
+		return -EIO;
+	if (dma->flush_rx_dma) {
+		ret = dma->flush_rx_dma(p);
+		if (ret)
+			serial8250_rx_dma_recover(p);
+		else
+			dma->rx_terminating = true;
+		queue_delayed_work(system_freezable_wq, &dma->rx_flush_work, 0);
+		return ret;
+	}
+	if (dma->rx_pause_pending) {
+		/* Suspend owns the last chance to collect a completed transfer. */
+		if (p->port.suspended)
+			return serial8250_rx_dma_try_flush(p);
+		return -EAGAIN;
+	}
+
+	if (dma->finish_rx_dma)
+		dma->finish_rx_dma(p);
+	ret = serial8250_rx_dma_try_flush(p);
+	queue_delayed_work(system_freezable_wq, &dma->rx_flush_work, 0);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_flush);
 
@@ -478,6 +665,7 @@ int serial8250_request_dma(struct uart_8250_port *p)
 
 	dma->port = p;
 	INIT_DELAYED_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
+	INIT_DELAYED_WORK(&dma->rx_flush_work, serial8250_rx_dma_flush_work);
 
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		dma->tx_terminating = false;
@@ -485,6 +673,12 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		dma->tx_paused_for_flush = false;
 		dma->tx_flushed = false;
 		dma->termios_pending = false;
+		dma->rx_terminating = false;
+		dma->rx_pause_pending = false;
+		dma->rx_retry_delay = 0;
+		dma->rx_clear_pending = false;
+		dma->rx_tx_pending = false;
+		dma->rx_err = false;
 		dma->shutting_down = false;
 	}
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
@@ -508,10 +702,15 @@ void serial8250_release_dma(struct uart_8250_port *p)
 		return;
 
 	cancel_delayed_work_sync(&dma->tx_flush_work);
+	cancel_delayed_work_sync(&dma->rx_flush_work);
 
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
index 58f621dbca94..be234224e82e 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -93,9 +93,15 @@ struct dw8250_data {
 
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
-	unsigned int		lcr_pending:1;
 
 	u8			no_int_count;
+
+	/* Register updates deferred until DMA releases the UART. */
+	struct delayed_work	restore_work;
+	unsigned int		divisor_pending:1;
+	unsigned int		lcr_pending:1;
+	unsigned int		quot;
+	unsigned int		quot_frac;
 };
 
 static inline struct dw8250_data *to_dw8250_data(struct dw8250_port_data *data)
@@ -127,7 +133,7 @@ static void dw8250_idle_exit(struct uart_port *p)
 	if (up->capabilities & UART_CAP_FIFO)
 		serial_port_out(p, UART_FCR, up->fcr);
 	serial_port_out(p, UART_MCR, up->mcr);
-	serial_port_out(p, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 
 	/* DMA Rx is restarted by IRQ handler as needed. */
 	if (up->dma)
@@ -162,16 +168,17 @@ static int dw8250_idle_enter(struct uart_port *p)
 	if (d->uart_16550_compatible)
 		return 0;
 
+	/* Do not reset the FIFO while RX DMA still owns it. */
+	if (serial8250_rx_dma_running(up) && serial8250_rx_dma_flush(up))
+		return -EBUSY;
+
 	d->in_idle = 1;
 
 	/* Prevent triggering interrupt from RBR filling */
 	serial_port_out(p, UART_IER, 0);
 
-	if (up->dma) {
-		serial8250_rx_dma_flush(up);
-		if (serial8250_tx_dma_running(up))
-			serial8250_tx_dma_pause(up);
-	}
+	if (serial8250_tx_dma_running(up))
+		serial8250_tx_dma_pause(up);
 
 	/*
 	 * Wait until Tx becomes empty + one extra frame time to ensure all bits
@@ -214,35 +221,70 @@ static int dw8250_idle_enter(struct uart_port *p)
 static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 			       unsigned int quot, unsigned int quot_frac)
 {
+	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	struct uart_8250_port *up = up_to_u8250p(p);
 	int ret;
 
 	ret = dw8250_idle_enter(p);
 	if (ret < 0)
-		return;
+		goto defer;
 
 	serial_port_out(p, UART_LCR, up->lcr | UART_LCR_DLAB);
-	if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB))
-		goto idle_failed;
+	if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB)) {
+		dw8250_idle_exit(p);
+		goto defer;
+	}
 
 	dw8250_set_divisor_dlf(p, quot_frac);
 	serial_dl_write(up, quot);
+	d->divisor_pending = false;
 	serial_port_out(p, UART_LCR, up->lcr);
 
-idle_failed:
 	dw8250_idle_exit(p);
+	return;
+
+defer:
+	/* A failed replay must retain the latest request for the next retry. */
+	if (d->divisor_pending || serial8250_rx_dma_recovering(up) ||
+	    (up->dma && up->dma->tx_terminating)) {
+		d->quot = quot;
+		d->quot_frac = quot_frac;
+		d->divisor_pending = true;
+	}
 }
 
+/* Either channel can be the last one to release the FIFO. */
 static void dw8250_restore_pending(struct uart_8250_port *up)
 {
 	struct uart_port *p = &up->port;
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 
+	if (up->tx_shutdown || serial8250_rx_dma_recovering(up) ||
+	    serial8250_tx_dma_running(up))
+		return;
+
+	if (d->divisor_pending)
+		dw8250_set_divisor(p, 0, d->quot, d->quot_frac);
 	if (d->lcr_pending) {
 		serial_port_out(p, UART_LCR, up->lcr);
 		if (!((serial_port_in(p, UART_LCR) ^ up->lcr) & ~UART_LCR_SPAR))
 			d->lcr_pending = false;
 	}
+
+	/* BUSY can outlast the final DMA callback on an otherwise idle port. */
+	if (d->divisor_pending || d->lcr_pending)
+		queue_delayed_work(system_freezable_wq, &d->restore_work, msecs_to_jiffies(100));
+}
+
+static void dw8250_restore_work(struct work_struct *work)
+{
+	struct dw8250_data *d = container_of(to_delayed_work(work), struct dw8250_data,
+					       restore_work);
+	struct uart_8250_port *up = d->data.dma.port;
+
+	guard(serial8250_rpm)(up);
+	guard(uart_port_lock_irqsave)(&up->port);
+	dw8250_restore_pending(up);
 }
 
 /*
@@ -273,8 +315,8 @@ static void dw8250_check_lcr(struct uart_port *p, unsigned int offset, u32 value
 	if (ret < 0) {
 		struct uart_8250_port *up = up_to_u8250p(p);
 
-		/* Break control cannot wait for an unpaused TX cancellation. */
-		if (value == up->lcr && up->dma && up->dma->tx_terminating)
+		if (value == up->lcr && (serial8250_rx_dma_recovering(up) ||
+					 (up->dma && up->dma->tx_terminating)))
 			d->lcr_pending = true;
 		goto write_err;
 	}
@@ -432,9 +474,9 @@ static void dw8250_quirk_ier_kick(struct uart_port *p)
 	if (!(lsr & UART_LSR_THRE))
 		return;
 
-	serial_port_out(p, UART_IER, up->ier | UART_IER_THRI);
+	serial8250_out_IER(up, up->ier | UART_IER_THRI);
 	serial_port_in(p, UART_LCR);		/* safe, no side-effects */
-	serial_port_out(p, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static int dw8250_handle_irq(struct uart_port *p)
@@ -471,6 +513,9 @@ static int dw8250_handle_irq(struct uart_port *p)
 
 	d->no_int_count = 0;
 
+	if (up->dma && up->dma->shutting_down)
+		return 1;
+
 	/*
 	 * There are ways to get Designware-based UARTs into a state where
 	 * they are asserting UART_IIR_RX_TIMEOUT but there is no actual
@@ -478,10 +523,11 @@ static int dw8250_handle_irq(struct uart_port *p)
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
@@ -495,16 +541,6 @@ static int dw8250_handle_irq(struct uart_port *p)
 			serial_port_in(p, d->data.srbr);
 	}
 
-	/* Manually stop the Rx DMA transfer when acting as flow controller */
-	if (quirks & DW_UART_QUIRK_IS_DMA_FC && up->dma && up->dma->rx_running && rx_timeout) {
-		status = serial_lsr_in(up);
-
-		if (status & (UART_LSR_DR | UART_LSR_BI)) {
-			dw8250_writel_ext(p, RZN1_UART_RDMACR, 0);
-			dw8250_writel_ext(p, DW_UART_DMASA, 1);
-		}
-	}
-
 	serial8250_handle_irq_locked(p, iir);
 
 	return 1;
@@ -624,6 +660,13 @@ static void dw8250_prepare_rx_dma(struct uart_8250_port *p)
 	dw8250_writel_ext(up, RZN1_UART_RDMACR, val);
 }
 
+/* Stop requests from the UART when it acts as the DMA flow controller. */
+static void dw8250_finish_rx_dma(struct uart_8250_port *p)
+{
+	dw8250_writel_ext(&p->port, RZN1_UART_RDMACR, 0);
+	dw8250_writel_ext(&p->port, DW_UART_DMASA, 1);
+}
+
 static int dw8250_ier_mask_startup(struct uart_port *p)
 {
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
@@ -675,6 +718,7 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		data->data.dma.rxconf.device_fc = 1;
 		data->data.dma.prepare_tx_dma = dw8250_prepare_tx_dma;
 		data->data.dma.prepare_rx_dma = dw8250_prepare_rx_dma;
+		data->data.dma.finish_rx_dma = dw8250_finish_rx_dma;
 	}
 	if (quirks & DW_UART_QUIRK_APMC0D08) {
 		p->iotype = UPIO_MEM32;
@@ -682,8 +726,10 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_in = dw8250_serial_in32;
 		data->uart_16550_compatible = true;
 	}
-	if (data->pdata->ier_mask)
+	if (data->pdata->ier_mask) {
+		data->data.dma.rx_ier_mask = data->pdata->ier_mask;
 		p->startup = dw8250_ier_mask_startup;
+	}
 }
 
 static void dw8250_reset_control_assert(void *data)
@@ -695,7 +741,11 @@ static void dw8250_shutdown(struct uart_port *port)
 {
 	struct dw8250_data *d = to_dw8250_data(port->private_data);
 
+	/* tx_shutdown prevents the DMA callbacks from queuing another replay. */
+	cancel_delayed_work_sync(&d->restore_work);
 	serial8250_do_shutdown(port);
+	d->divisor_pending = false;
+	d->lcr_pending = false;
 	d->no_int_count = 0;
 }
 
@@ -908,19 +958,20 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	data->uart_16550_compatible = device_property_read_bool(dev, "snps,uart-16550-compatible");
 
+	INIT_DELAYED_WORK(&data->restore_work, dw8250_restore_work);
+	p->shutdown = dw8250_shutdown;
+	data->data.dma.rx_recovered = dw8250_restore_pending;
+	data->data.dma.finish_tx_dma = dw8250_restore_pending;
 	data->pdata = device_get_match_data(p->dev);
 	if (data->pdata)
 		dw8250_quirks(p, data);
 
 	/* If the Busy Functionality is not implemented, don't handle it */
-	if (data->uart_16550_compatible) {
+	if (data->uart_16550_compatible)
 		p->handle_irq = NULL;
-	} else if (data->pdata) {
+	else if (data->pdata)
 		p->handle_irq = dw8250_handle_irq;
-		p->shutdown = dw8250_shutdown;
-	}
 
-	data->data.dma.finish_tx_dma = dw8250_restore_pending;
 	dw8250_setup_dma_filter(p, data);
 
 	if (data->pdata && data->pdata->setup)
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index b3eb78d870a5..9381be0e39a7 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -148,7 +148,6 @@ struct omap8250_priv {
 	struct work_struct qos_work;
 	struct delayed_work suspend_retry_work;
 	struct uart_8250_dma omap8250_dma;
-	bool rx_dma_broken;
 
 	struct pinctrl *pinctrl;
 	struct pinctrl_state *pinctrl_wakeup;
@@ -165,12 +164,6 @@ struct omap8250_platdata {
 	u8 habit;
 };
 
-#ifdef CONFIG_SERIAL_8250_DMA
-static void omap_8250_rx_dma_flush(struct uart_8250_port *p);
-#else
-static inline void omap_8250_rx_dma_flush(struct uart_8250_port *p) { }
-#endif
-
 static u32 uart_read(struct omap8250_priv *priv, u32 reg)
 {
 	return readl(priv->membase + (reg << OMAP_UART_REGSHIFT));
@@ -336,7 +329,7 @@ static void omap8250_restore_regs(struct uart_8250_port *up)
 	/* drop TCR + TLR access, we setup XON/XOFF later */
 	serial8250_out_MCR(up, mcr);
 
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 
 	serial_out(up, UART_LCR, UART_LCR_CONF_MODE_B);
 	serial_dl_write(up, priv->quot);
@@ -642,6 +635,32 @@ static void omap8250_retry_autosuspend(struct work_struct *work)
 static int omap_8250_dma_handle_irq(struct uart_port *port);
 #endif
 
+static void omap8250_rx_timeout_quirk(struct uart_8250_port *up, u8 iir)
+{
+	struct omap8250_priv *priv = up->port.private_data;
+	unsigned char efr2, timeout_h, timeout_l;
+
+	/*
+	 * On K3 a timeout can remain asserted after the FIFO drains.
+	 * See erratum i2310 in https://www.ti.com/lit/pdf/sprz536.
+	 */
+	if (!(priv->habit & UART_RX_TIMEOUT_QUIRK) ||
+	    (iir & UART_IIR_RX_TIMEOUT) != UART_IIR_RX_TIMEOUT ||
+	    serial_in(up, UART_OMAP_RX_LVL))
+		return;
+
+	efr2 = serial_in(up, UART_OMAP_EFR2);
+	timeout_h = serial_in(up, UART_OMAP_TO_H);
+	timeout_l = serial_in(up, UART_OMAP_TO_L);
+	serial_out(up, UART_OMAP_TO_H, 0xFF);
+	serial_out(up, UART_OMAP_TO_L, 0xFF);
+	serial_out(up, UART_OMAP_EFR2, UART_OMAP_EFR2_TIMEOUT_BEHAVE);
+	serial_in(up, UART_IIR);
+	serial_out(up, UART_OMAP_EFR2, efr2);
+	serial_out(up, UART_OMAP_TO_H, timeout_h);
+	serial_out(up, UART_OMAP_TO_L, timeout_l);
+}
+
 static irqreturn_t omap8250_irq(int irq, void *dev_id)
 {
 	struct omap8250_priv *priv = dev_id;
@@ -671,27 +690,9 @@ static irqreturn_t omap8250_irq(int irq, void *dev_id)
 	iir = serial_port_in(port, UART_IIR);
 	ret = serial8250_handle_irq(port, iir);
 
-	/*
-	 * On K3 SoCs, it is observed that RX TIMEOUT is signalled after
-	 * FIFO has been drained or erroneously.
-	 * So apply solution of Errata i2310 as mentioned in
-	 * https://www.ti.com/lit/pdf/sprz536
-	 */
-	if (priv->habit & UART_RX_TIMEOUT_QUIRK &&
-	    (iir & UART_IIR_RX_TIMEOUT) == UART_IIR_RX_TIMEOUT &&
-	    serial_port_in(port, UART_OMAP_RX_LVL) == 0) {
-		unsigned char efr2, timeout_h, timeout_l;
-
-		efr2 = serial_in(up, UART_OMAP_EFR2);
-		timeout_h = serial_in(up, UART_OMAP_TO_H);
-		timeout_l = serial_in(up, UART_OMAP_TO_L);
-		serial_out(up, UART_OMAP_TO_H, 0xFF);
-		serial_out(up, UART_OMAP_TO_L, 0xFF);
-		serial_out(up, UART_OMAP_EFR2, UART_OMAP_EFR2_TIMEOUT_BEHAVE);
-		serial_in(up, UART_IIR);
-		serial_out(up, UART_OMAP_EFR2, efr2);
-		serial_out(up, UART_OMAP_TO_H, timeout_h);
-		serial_out(up, UART_OMAP_TO_L, timeout_l);
+	if (priv->habit & UART_RX_TIMEOUT_QUIRK) {
+		guard(uart_port_lock)(port);
+		omap8250_rx_timeout_quirk(up, iir);
 	}
 
 	/* Stop processing interrupts on input overrun */
@@ -703,7 +704,7 @@ static irqreturn_t omap8250_irq(int irq, void *dev_id)
 		up->ier = serial_port_in(port, UART_IER);
 		if (up->ier & (UART_IER_RLSI | UART_IER_RDI)) {
 			up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-			serial_out(up, UART_IER, up->ier);
+			serial8250_out_IER(up, up->ier);
 		} else {
 			/* Keep restarting the timer until
 			 * the input overrun subsides.
@@ -726,6 +727,7 @@ static bool omap_8250_rx_blocked(struct uart_8250_port *p)
 {
 	return p->rx_throttled || p->rx_stopped ||
 	       (p->dma && p->dma->shutting_down) ||
+	       serial8250_rx_dma_recovering(p) ||
 	       (p->em485 && !p->em485->tx_stopped &&
 		!(p->port.rs485.flags & SER_RS485_RX_DURING_TX));
 }
@@ -737,7 +739,7 @@ static void omap_8250_enable_rx(struct uart_8250_port *up)
 		return;
 
 	up->ier |= UART_IER_RLSI | UART_IER_RDI;
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static int omap_8250_startup(struct uart_port *port)
@@ -789,7 +791,7 @@ static int omap_8250_startup(struct uart_port *port)
 		else
 			port->status &= ~UPSTAT_SYNC_FIFO;
 		up->ier = omap_8250_rx_blocked(up) ? 0 : UART_IER_RLSI | UART_IER_RDI;
-		serial_out(up, UART_IER, up->ier);
+		serial8250_out_IER(up, up->ier);
 	}
 	tty_kref_put(tty);
 
@@ -824,13 +826,15 @@ static void omap_8250_shutdown(struct uart_port *port)
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
 		if (up->dma) {
+			if (keep_rx) {
+				if (serial8250_rx_dma_flush(up))
+					dev_warn_ratelimited(port->dev, "discarding pending RX DMA data\n");
+			} else {
+				up->dma->rx_running = 0;
+			}
 			/* Prevent a completion from rearming RX after the flush. */
 			up->dma->shutting_down = true;
 			priv->delayed_restore = 0;
-			if (keep_rx)
-				omap_8250_rx_dma_flush(up);
-			else
-				up->dma->rx_running = 0;
 		}
 		up->ier = 0;
 		port->status &= ~UPSTAT_SYNC_FIFO;
@@ -870,7 +874,7 @@ static void omap_8250_throttle(struct uart_port *port)
 	port->status |= UPSTAT_SYNC_FIFO;
 	up->rx_throttled = true;
 	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static void omap_8250_unthrottle(struct uart_port *port)
@@ -976,64 +980,46 @@ static int omap8250_rs485_config(struct uart_port *port,
 #ifdef CONFIG_SERIAL_8250_DMA
 static int omap_8250_rx_dma(struct uart_8250_port *p);
 
-static void __dma_rx_do_complete(struct uart_8250_port *p)
+static void omap_8250_rx_fifo_irq(struct uart_8250_port *p)
 {
-	struct uart_8250_dma    *dma = p->dma;
-	struct tty_port         *tty_port = &p->port.state->port;
-	struct omap8250_priv	*priv = p->port.private_data;
-	struct dma_chan		*rxchan = dma->rxchan;
-	dma_cookie_t		cookie;
-	struct dma_tx_state     state;
-	int                     count;
-	int			ret;
-	u32			reg;
-
-	lockdep_assert_held_once(&p->port.lock);
+	struct omap8250_priv *priv = p->port.private_data;
 
-	if (!dma->rx_running)
-		goto out;
+	if (priv->habit & UART_HAS_RHR_IT_DIS)
+		serial_out(p, UART_OMAP_IER2, serial_in(p, UART_OMAP_IER2) &
+			   ~UART_OMAP_IER2_RHR_IT_DIS);
+}
 
-	cookie = dma->rx_cookie;
+static void omap_8250_rx_recovered(struct uart_8250_port *p)
+{
+	struct omap8250_priv *priv = p->port.private_data;
 
-	/* Re-enable RX FIFO interrupt now that transfer is complete */
-	if (priv->habit & UART_HAS_RHR_IT_DIS) {
-		reg = serial_in(p, UART_OMAP_IER2);
-		reg &= ~UART_OMAP_IER2_RHR_IT_DIS;
-		serial_out(p, UART_OMAP_IER2, reg);
+	omap_8250_rx_fifo_irq(p);
+	if (priv->habit & UART_HAS_EFR2) {
+		serial_in(p, UART_IIR);
+		serial_out(p, UART_OMAP_EFR2, 0);
 	}
+	omap_8250_enable_rx(p);
+}
 
-	dmaengine_tx_status(rxchan, cookie, &state);
-
-	count = dma->rx_size - state.residue + state.in_flight_bytes;
-	if (count < dma->rx_size) {
-		dmaengine_terminate_async(rxchan);
-
-		/*
-		 * Poll for teardown to complete which guarantees in
-		 * flight data is drained.
-		 */
-		if (state.in_flight_bytes) {
-			int poll_count = 25;
-
-			while (dmaengine_tx_status(rxchan, cookie, NULL) &&
-			       poll_count--)
-				cpu_relax();
+static void omap_8250_rx_dma_copy(struct uart_8250_port *p,
+				   const struct dma_tx_state *state)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct tty_port *port = &p->port.state->port;
+	size_t count, copied;
 
-			if (poll_count == -1)
-				dev_err(p->port.dev, "teardown incomplete\n");
-		}
-	}
+	lockdep_assert_held_once(&p->port.lock);
 
+	omap_8250_rx_fifo_irq(p);
 	dma->rx_running = 0;
-	if (!count)
-		goto out;
-	ret = tty_insert_flip_string(tty_port, dma->rx_buf, count);
-
-	p->port.icount.rx += ret;
-	p->port.icount.buf_overrun += count - ret;
-out:
-
-	tty_flip_buffer_push(tty_port);
+	if (WARN_ON_ONCE(state->residue > dma->rx_size ||
+			 state->in_flight_bytes > state->residue))
+		return;
+	count = dma->rx_size - state->residue + state->in_flight_bytes;
+	copied = tty_insert_flip_string(port, dma->rx_buf, count);
+	p->port.icount.rx += copied;
+	p->port.icount.buf_overrun += count - copied;
+	tty_flip_buffer_push(port);
 }
 
 static void __dma_rx_complete(void *param)
@@ -1045,7 +1031,7 @@ static void __dma_rx_complete(void *param)
 
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down || !dma->rx_running)
+	if (dma->shutting_down || dma->rx_terminating || !dma->rx_running)
 		return;
 
 	/*
@@ -1056,33 +1042,53 @@ static void __dma_rx_complete(void *param)
 	if (dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state) != DMA_COMPLETE)
 		return;
 
-	__dma_rx_do_complete(p);
+	omap_8250_rx_dma_copy(p, &state);
 	omap_8250_enable_rx(p);
 	if (!(priv->habit & UART_HAS_EFR2))
 		omap_8250_rx_dma(p);
 }
 
-static void omap_8250_rx_dma_flush(struct uart_8250_port *p)
+static int omap_8250_rx_dma_flush(struct uart_8250_port *p)
 {
-	struct omap8250_priv	*priv = p->port.private_data;
-	struct uart_8250_dma	*dma = p->dma;
-	struct dma_tx_state     state;
+	struct omap8250_priv *priv = p->port.private_data;
+	struct uart_8250_dma *dma = p->dma;
+	struct dma_chan *chan = dma->rxchan;
+	struct dma_tx_state state;
+	enum dma_status status;
 	int ret;
 
 	lockdep_assert_held_once(&p->port.lock);
 
-	if (!dma->rx_running)
-		return;
+	status = dmaengine_tx_status(chan, dma->rx_cookie, &state);
+	if (status == DMA_IN_PROGRESS) {
+		ret = dmaengine_pause(chan);
+		status = dmaengine_tx_status(chan, dma->rx_cookie, &state);
+		if (ret && status != DMA_COMPLETE)
+			return ret;
+	}
+	if (status == DMA_ERROR)
+		return -EIO;
+	/* Completion status can precede callback retirement in the provider. */
+	ret = dmaengine_terminate_async(chan);
+	if (ret)
+		return ret;
 
-	ret = dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
-	if (ret == DMA_IN_PROGRESS) {
-		ret = dmaengine_pause(dma->rxchan);
-		if (WARN_ON_ONCE(ret))
-			priv->rx_dma_broken = true;
+	/* UDMA may still be draining data accepted before the pause. */
+	if (status != DMA_COMPLETE && state.in_flight_bytes) {
+		int retries = 25;
+
+		while (dmaengine_tx_status(chan, dma->rx_cookie, NULL) != DMA_COMPLETE) {
+			if (!retries--)
+				return -ETIMEDOUT;
+			cpu_relax();
+		}
 	}
-	__dma_rx_do_complete(p);
+
+	omap_8250_rx_dma_copy(p, &state);
+	/* On EFR2 ports the timeout handler acknowledges IIR before unmasking. */
 	if (!(priv->habit & UART_HAS_EFR2))
 		omap_8250_enable_rx(p);
+	return 0;
 }
 
 static int omap_8250_rx_dma(struct uart_8250_port *p)
@@ -1098,8 +1104,8 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (omap_8250_rx_blocked(p))
 		return 0;
 
-	if (priv->rx_dma_broken)
-		return -EINVAL;
+	if (dma->rx_err || dma->rx_terminating)
+		return -EIO;
 
 	if (dma->rx_running) {
 		enum dma_status state;
@@ -1111,7 +1117,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 			 * callback to run.
 			 */
 			p->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-			serial_out(p, UART_IER, p->ier);
+			serial8250_out_IER(p, p->ier);
 		}
 		return 0;
 	}
@@ -1122,10 +1128,12 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (!desc)
 		return -EBUSY;
 
-	dma->rx_running = 1;
 	dmaengine_desc_set_callback(desc, __dma_rx_complete, NULL, p);
 
 	dma->rx_cookie = dmaengine_submit(desc);
+	if (dma_submit_error(dma->rx_cookie))
+		return dma->rx_cookie;
+	dma->rx_running = 1;
 
 	/*
 	 * Disable RX FIFO interrupt while RX DMA is enabled, else
@@ -1256,8 +1264,7 @@ static bool handle_rx_dma(struct uart_8250_port *up, unsigned int iir)
 	case UART_IIR_RLSI:
 	case UART_IIR_RX_TIMEOUT:
 	case UART_IIR_RDI:
-		omap_8250_rx_dma_flush(up);
-		return true;
+		return !serial8250_rx_dma_flush(up);
 	}
 	return omap_8250_rx_dma(up);
 }
@@ -1266,8 +1273,17 @@ static u16 omap_8250_handle_rx_dma(struct uart_8250_port *up, u8 iir, u16 status
 {
 	if ((status & (UART_LSR_DR | UART_LSR_BI)) &&
 	    (iir & UART_IIR_RDI)) {
+		bool running = serial8250_rx_dma_running(up);
+
 		if (handle_rx_dma(up, iir)) {
-			status = serial8250_rx_chars(up, status);
+			/*
+			 * DMA may have drained the last byte. Refresh DR, but
+			 * retain errors cleared by the IRQ handler's LSR read.
+			 */
+			if (running)
+				status = serial_lsr_in(up) | (status & UART_LSR_BRK_ERROR_BITS);
+			if (status & (UART_LSR_DR | UART_LSR_BI))
+				status = serial8250_rx_chars(up, status);
 			omap_8250_rx_dma(up);
 		}
 	}
@@ -1300,8 +1316,17 @@ static void am654_8250_handle_rx_dma(struct uart_8250_port *up, u8 iir,
 	 */
 	if ((status & (UART_LSR_DR | UART_LSR_BI)) &&
 	    (up->ier & UART_IER_RDI) && !(status & UART_LSR_OE)) {
+		if (up->dma->rx_err || up->dma->rx_terminating) {
+			serial8250_rx_chars(up, status);
+			return;
+		}
 		am654_8250_handle_uart_errors(up, iir, status);
-		omap_8250_rx_dma(up);
+		if (omap_8250_rx_dma(up)) {
+			status = serial_lsr_in(up);
+			if (status & (UART_LSR_DR | UART_LSR_BI))
+				serial8250_rx_chars(up, status);
+			return;
+		}
 		serial_out(up, UART_OMAP_EFR2, UART_OMAP_EFR2_TIMEOUT_BEHAVE);
 	} else if ((iir & 0x3f) == UART_IIR_RX_TIMEOUT) {
 		/*
@@ -1310,8 +1335,9 @@ static void am654_8250_handle_rx_dma(struct uart_8250_port *up, u8 iir,
 		 * periodic timeouts, re-enable interrupts.
 		 */
 		up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-		serial_out(up, UART_IER, up->ier);
-		omap_8250_rx_dma_flush(up);
+		serial8250_out_IER(up, up->ier);
+		if (serial8250_rx_dma_flush(up))
+			return;
 		serial_in(up, UART_IIR);
 		serial_out(up, UART_OMAP_EFR2, 0x0);
 		omap_8250_enable_rx(up);
@@ -1346,12 +1372,14 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	status = serial_port_in(port, UART_LSR);
 
-	if ((iir & 0x3f) != UART_IIR_THRI) {
+	if ((iir & 0x3f) != UART_IIR_THRI && !omap_8250_rx_blocked(up)) {
 		if (priv->habit & UART_HAS_EFR2)
 			am654_8250_handle_rx_dma(up, iir, status);
 		else
 			status = omap_8250_handle_rx_dma(up, iir, status);
 	}
+	if (!serial8250_rx_dma_running(up) && !serial8250_rx_dma_recovering(up))
+		omap8250_rx_timeout_quirk(up, iir);
 
 	serial8250_modem_status(up);
 	/* RS-485 can leave THRI enabled until the shifter is empty. */
@@ -1600,6 +1628,8 @@ static int omap8250_probe(struct platform_device *pdev)
 		dma->tx_dma = omap_8250_tx_dma;
 		dma->finish_tx_dma = omap_8250_finish_tx_dma;
 		dma->rx_dma = omap_8250_rx_dma;
+		dma->flush_rx_dma = omap_8250_rx_dma_flush;
+		dma->rx_recovered = omap_8250_rx_recovered;
 		if (pdata)
 			dma_params = pdata->dma_params;
 
@@ -1822,7 +1852,16 @@ static int omap8250_runtime_suspend(struct device *dev)
 		return -EBUSY;
 	}
 
-	/* RX completion must not rearm the channel between reset and flush. */
+	/* Never reset the UART while RX DMA may still own the FIFO. */
+	if (flush_rx && up->dma->rx_running) {
+		if (serial8250_rx_dma_flush(up)) {
+			uart_port_unlock_irqrestore(&up->port, flags);
+			return -EBUSY;
+		}
+		/* The flush consumed the completion that would unmask RX. */
+		omap_8250_enable_rx(up);
+	}
+
 	if (priv->habit & UART_ERRATA_CLOCK_DISABLE) {
 		ret = omap8250_soft_reset(dev);
 		if (ret)
@@ -1836,11 +1875,6 @@ static int omap8250_runtime_suspend(struct device *dev)
 		}
 	}
 
-	if (flush_rx && up->dma->rx_running) {
-		omap_8250_rx_dma_flush(up);
-		/* The flush consumed the completion that would unmask RX. */
-		omap_8250_enable_rx(up);
-	}
 out_unlock:
 	if (flush_rx)
 		uart_port_unlock_irqrestore(&up->port, flags);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 47396cca52fa..98d007df9654 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1293,6 +1293,17 @@ static void serial8250_stop_rx(struct uart_port *port)
 	serial8250_mask_rx(up);
 }
 
+/* A failed flush leaves RX masked until the worker can reset the FIFO. */
+static void serial8250_clear_rx_fifo(struct uart_8250_port *up)
+{
+	if (serial8250_rx_dma_flush(up)) {
+		up->dma->rx_clear_pending = true;
+		return;
+	}
+
+	serial8250_clear_and_reinit_fifos(up);
+}
+
 /**
  * serial8250_em485_stop_tx() - generic ->rs485_stop_tx() callback
  * @p: uart 8250 port
@@ -1320,8 +1331,6 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 	 * Enable previously disabled RX interrupts.
 	 */
 	if (!(p->port.rs485.flags & SER_RS485_RX_DURING_TX)) {
-		serial8250_clear_and_reinit_fifos(p);
-
 		if (toggle_ier) {
 			/*
 			 * Port locked to synchronize UART_IER access against
@@ -1333,9 +1342,13 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 			 */
 			lockdep_assert_held_once(&p->port.lock);
 
+			serial8250_clear_rx_fifo(p);
 			if (!p->rx_stopped && !p->rx_throttled)
 				p->ier |= UART_IER_RLSI | UART_IER_RDI;
-			serial_port_out(&p->port, UART_IER, p->ier);
+			serial8250_out_IER(p, p->ier);
+		} else {
+			/* The console clears its own IER and never uses DMA. */
+			serial8250_clear_and_reinit_fifos(p);
 		}
 	}
 }
@@ -1523,7 +1536,7 @@ void serial8250_em485_start_tx(struct uart_8250_port *up, bool toggle_ier)
 }
 EXPORT_SYMBOL_GPL(serial8250_em485_start_tx);
 
-/* Returns false, if start_tx_timer was setup to defer TX start */
+/* Return false when RX retirement or the pre-send timer defers TX. */
 static bool start_tx_rs485(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
@@ -1535,6 +1548,14 @@ static bool start_tx_rs485(struct uart_port *port)
 	em485->active_timer = NULL;
 
 	if (em485->tx_stopped) {
+		/* Retire RX before changing direction or generating local echo. */
+		if (!(port->rs485.flags & SER_RS485_RX_DURING_TX) &&
+		    serial8250_rx_dma_flush(up)) {
+			up->dma->rx_tx_pending = true;
+			serial8250_clear_THRI(up);
+			serial8250_rpm_put_tx(up);
+			return false;
+		}
 		em485->tx_stopped = false;
 
 		up->rs485_start_tx(up, true);
@@ -1575,7 +1596,7 @@ static void serial8250_start_tx(struct uart_port *port)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (up->tx_shutdown ||
+	if (up->tx_shutdown || (up->dma && up->dma->rx_tx_pending) ||
 	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo)))
 		return;
 
@@ -1616,7 +1637,7 @@ static void serial8250_disable_ms(struct uart_port *port)
 	mctrl_gpio_disable_ms_no_sync(up->gpios);
 
 	up->ier &= ~UART_IER_MSI;
-	serial_port_out(port, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static void serial8250_enable_ms(struct uart_port *port)
@@ -1635,7 +1656,7 @@ static void serial8250_enable_ms(struct uart_port *port)
 	up->ier |= UART_IER_MSI;
 
 	guard(serial8250_rpm)(up);
-	serial_port_out(port, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 void serial8250_read_char(struct uart_8250_port *up, u16 lsr)
@@ -1731,6 +1752,7 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 
 	/* A late or backup interrupt must not bypass RS-485 setup. */
 	if (up->tx_shutdown || port->rs485_configuring ||
+	    (up->dma && up->dma->rx_tx_pending) ||
 	    (up->em485 && up->em485->active_timer == &up->em485->start_tx_timer))
 		return;
 
@@ -1817,7 +1839,7 @@ unsigned int serial8250_modem_status(struct uart_8250_port *up)
 }
 EXPORT_SYMBOL_GPL(serial8250_modem_status);
 
-static bool handle_rx_dma(struct uart_8250_port *up, unsigned int iir)
+static bool handle_rx_dma(struct uart_8250_port *up, unsigned int iir, u16 *status)
 {
 	/* Private rings also own timeout and line status interrupts. */
 	if (up->dma->use_rx_pio)
@@ -1841,8 +1863,14 @@ static bool handle_rx_dma(struct uart_8250_port *up, unsigned int iir)
 		fallthrough;
 	case UART_IIR_RLSI:
 	case UART_IIR_RX_TIMEOUT:
-		serial8250_rx_dma_flush(up);
-		return true;
+		if (!serial8250_rx_dma_running(up))
+			return true;
+		if (serial8250_rx_dma_flush(up))
+			return false;
+
+		/* DMA may have consumed the last byte since the IRQ's LSR read. */
+		*status = serial_lsr_in(up);
+		return *status & (UART_LSR_DR | UART_LSR_BI);
 	}
 	return up->dma->rx_dma(up);
 }
@@ -1862,6 +1890,9 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 
 	lockdep_assert_held_once(&port->lock);
 
+	if (up->dma && up->dma->shutting_down)
+		return;
+
 	status = serial_lsr_in(up);
 
 	/*
@@ -1869,7 +1900,14 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 	 * stuck in the ISR.
 	 */
 	if (!(status & UART_LSR_DR) && (status & UART_LSR_FIFOE))
-		serial8250_clear_and_reinit_fifos(up);
+		serial8250_clear_rx_fifo(up);
+
+	if (serial8250_rx_dma_recovering(up))
+		skip_rx = true;
+	/* A modem IRQ can report DR even while the RX IRQs are masked. */
+	if (up->em485 && !up->em485->tx_stopped &&
+	    !(port->rs485.flags & SER_RS485_RX_DURING_TX))
+		skip_rx = true;
 
 	/*
 	 * If port is stopped and there are no error conditions in the
@@ -1897,7 +1935,7 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 				tty_kref_put(tty);
 			}
 		}
-		if (!up->dma || handle_rx_dma(up, iir))
+		if (!up->dma || handle_rx_dma(up, iir, &status))
 			status = serial8250_rx_chars(up, status);
 	}
 	serial8250_modem_status(up);
@@ -2557,11 +2595,9 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 */
 	scoped_guard(uart_port_lock_irqsave, port) {
 		if (up->dma) {
-			up->dma->shutting_down = true;
-			if (keep_rx)
+			if (keep_rx && up->dma->rx_running)
 				serial8250_rx_dma_flush(up);
-			else
-				up->dma->rx_running = 0;
+			up->dma->shutting_down = true;
 		}
 		up->ier = 0;
 		serial_port_out(port, UART_IER, 0);
@@ -2973,7 +3009,7 @@ static void serial8250_set_ier(struct uart_port *port, struct ktermios *termios)
 	if (up->capabilities & UART_CAP_RTOIE)
 		up->ier |= UART_IER_RTOIE;
 
-	serial_port_out(port, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static void serial8250_set_efr(struct uart_port *port, struct ktermios *termios)

-- 
2.53.0


