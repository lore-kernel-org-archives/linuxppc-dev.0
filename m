Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A1E606A32D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 04:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSd2L5v4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrs924nT8z3c6S;
	Sat, 19 Dec 2026 15:33:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797654822;
	cv=none; b=M38B0Z9+f7ordL7w46XBUpXIdtNxKdPUXtidilwV1tlvS/zKxaqoowe8efcmxtftXckuc/WlDDtfG1Cg7pySUuoto5p8bslycLtM61sOxSb4rl1qDSeS/EsspdgmYEVnWfpw+gZ9DBjt1MiIKHaV84F4+1e8I5Iw8S1YT5KtUmzde6Lc7x/4cwH4DKv1DAdeVu5/4t7oXYJFPmWTyFSCm4pyge0kL1NFzGnRheqTPSCSf4eg4BwvP6o2HqsokXeDuzfgerBlpy1RX2Lggdg9b8FGe4Lw+cubnZUqFTUHzhQnbrb+8tnjr8DPSUplkOnmx9PvtJj1rMzBSJbS61gF4g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797654822; c=relaxed/relaxed;
	bh=XxLx2OxVyD3MnuJjY0P/oU7kj2G64AgNRVefi2CVtP0=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=b2vd63EPGnCQCGDoqbSAMSjBCeIG0Cp0wVochNAcf+3zIL1s33V28KmECKrmXZ2AoyFxN9a5GZBVjoSR5S6b4vBBxREBxdbjvF47za41f68EzkzWttVk0HQF/QzOq3/7BD0L2RuEc4AZG+YrAZHaRFLvEVJUQ1A6ikc34tvAhTpNHmmH9uT/8ya+pM8aI1STqO+0X8wAxqaeMqd48xezajFL0VIcSeckqt8Ggd3n6zXDilJoPf7LlJzLfH3068BDOVv/TSzYjJDq6AfWz+PIRfbjpRoY87Ft6OfCu1mT8PkCfiIt8Iqb2WNF1Ggo6kpEnN1cyk7WUPIo7qk7FxAXTg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSd2L5v4; dkim-atps=neutral; spf=pass (client-ip=209.85.160.48; helo=mail-oa1-f48.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSd2L5v4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.160.48; helo=mail-oa1-f48.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrs903v14z3cVg
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 15:33:40 +1100 (AEDT)
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-50efcbd93deso1297632fac.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 20:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654817; x=1798259617; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XxLx2OxVyD3MnuJjY0P/oU7kj2G64AgNRVefi2CVtP0=;
        b=WSd2L5v4DKOzZjS0gevpKEcb6NZdfaBfK8pNP9Aeo5AvgnAkGGwh2gjax1d8alMxI5
         2uL4Mb9Jc5DxI6SvFxFkmV/LOsqIr3KcVaNFXTGHoQEIZBImIsrpnaDnuKiHfFCDku98
         5T5Oe+snqSA7c/rXRrOlt+Nq1DchpdNSdUQIhEEVCmK7TMU9PhlJCLvenRdzXhXttkmS
         yS1yOhb2dHw2pN3DZiK7YSWvjg5674R0lmbFyH2gbFhRipfLmNZjiWw2Iv9+HtT5G6Jk
         asMK43ZlXrRWag+Oho6boFLJT51TJO1R0RMpnE4dQcwlLFnfiCWZ6yFZyBQMSlGM/pzJ
         O4Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654817; x=1798259617;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XxLx2OxVyD3MnuJjY0P/oU7kj2G64AgNRVefi2CVtP0=;
        b=uwFb9A9JixHmhtf5Xt/ESb2nEIo6giKm53utYyIgD72OV9I6YETyKTMFmVKulgyxYu
         4Ui9mFCCpznwg/IKHxL/iWC77gn60JSiC3B+UksRN4k/Olmae/vkM+ZhUIU0xC0AmpOr
         QHb5tZrqtwqJsi7xtghV+fzxuRrNnTZD97EYj5FCTsgu/+koS+DVZPpOETxEIyY4FXLF
         KQzMjiyVoaRrelghvdW3i7AD8CY9Co9Yz6MWvznCFB2pOtOoMXjXDfrJ0S1mCOECa90k
         On230vWHmaqLYH94N9TuJMSbqPe+vPa+yiMTWSEF7CXMKX9LGrJRdYm2xEiP1xcmz7ye
         B2+A==
X-Forwarded-Encrypted: i=1; AL+hErFSL8MXrzdPnfl0O46UbY3wlxI0M0Xk4G+ooF3MGRYNlKaG7m1tHEu2oJSKoPL/6g79l+3RTRsCmcGRbPA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHLtCkK+Y70U49fdd8Pb6/kguKN5xe7y7SAf55+YKWM7rN3SHA8
	uoX7WUib4v+bcOIM4QMNth6lnQZgKlB4r5K62jeYxlV4n/dmvkV/ThmQ
X-Gm-Gg: AZFdTZeQ7yza9oFX1nrHZUizBRl0L1ZXw+uqgEcu8L1xxJRARDxI/Wy458WhM9fYe1V
	EEqD1ijgVV1j6f50TahW5ejjvkTIqiMZmc9I1druzp2TLvQKzL+XWHQNcmaPd2/J4t0wM/O06K0
	2fYTXiNQ5Hk9YzgeNwnMQ8DiASB8N7GliT5/j2ZYB7ercnwoaF/bSA4+g+mi9ZyCfhuJ5uY3Omr
	/wgcQVlRJjB7ZBnfEhhRvMjq87OGPVGttqLn59pZKb2K/q1dzBAHAbSHhpGkVQ4+aeRi2ysuKxA
	/hdi3/36h3U/LiT6gnUs6MbGS25Gwi5WimEYCmMmJIu/TOFHxGPkh1H57anrXKRxVx12jC6wugz
	jU8yRm0OAAguNFKdGTsxuOVSxjLSIyeZqq3RHg4CUPfHsP2+NX0pSQgI02yPzo6I7uA0hF/Jf8P
	xvaYcYVCg0gDYl8fC4GFc7znnshrLhvmgCK1g6K/D++tGX4VjUbf08eCYURU36k6Tl5DEjjoy3K
	iFvTWDFlR6a2iwHmJmjluDrnwqkjZO0cmHpYEXtXwyjNL8awnQx5EKC3sJd640rCJ3MYQiqyZPU
	wgRCHu3DKF8CxlsmyeJPN5nG/BbiNo8n63K6/4DG0uJfhXrFH5FjloUrRLgU1CT0J9gQo1U1QaR
	gxKMeJI4WT/1TasbNS1vv788f8j/MM3Uiv2Hgg0Jf0q7PXjKlqxUNVy50/PkEUhreD4I8K/y7Ax
	sF2QcLFO4r0F/nE6ShgntVhhq8tNj3PX/kBVI53Iu6m1Oqpzpk7MBjLe1ieGvw9AgJLvi0Ss85Q
	vYCrw==
X-Received: by 2002:a05:6871:5d14:b0:4a2:c175:d339 with SMTP id 586e51a60fabf-5126e0501e9mr275552fac.39.1797654817213;
        Fri, 18 Dec 2026 20:33:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:33:05 -0700
Subject: [PATCH v18 15/15] serial: 8250: defer DMA cleanup if a channel
 fails to stop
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-15-02f62c3f636f@gmail.com>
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

If a DMA provider returns an error from device_terminate_all(),
dmaengine_terminate_sync() returns without draining callbacks. Releasing
the mapping, buffer or callback state at that point lets a transfer or
callback access storage that no longer belongs to it. Retrying until the
provider succeeds can instead block close or suspend indefinitely and
stall unrelated UART registrations during removal.

Allocate a callback context per open. Keep it connected while stopping
the channels so a completed TX can advance the FIFO retained across
suspend. The shutdown flag already prevents a restart. If either stop
fails, disconnect the context and wait for readers before releasing
any resources. Later callbacks find no port.

Also wait for an RCU grace period when a stopped channel lacks a
synchronization hook. This covers a DMA tasklet that dropped its
channel lock but has not yet entered the callback.

Release each stopped channel and its mapping. If TX cannot stop, detach
its FIFO storage under the port lock so serial core cannot free or
reuse it. This discards queued output on that error path. Allocate a
replacement buffer on resume if necessary.

Keep the failed channels, mappings, buffers and callback context alive.
Hold device, runtime PM and module references and retry cleanup from
freezable work outside the serial locks. Back off from one second to
one minute independently for each failed port. Leave the UART powered
and return RS-485 to idle after the bounded drain without resetting
FIFOs that DMA may still access.

Reject registration, startup, FIFO changes and suspend while cleanup
is pending. Check for active DMA before replacing an existing port
and exclude new opens and ioctl restarts until removal. Skip busy
slots when choosing a free line, but reject an exact busy match.
A break-clearing LCR write can trigger DesignWare FIFO recovery.
If DMA cannot stop, clear the hardware break bit without resetting
or reading DMA-owned FIFOs. On DesignWare UARTs with shadow registers,
try the shadow break register if the LCR write was rejected, and warn
if the break remains asserted. Still wait for the last IRQ handlers.
Drop the old DMA pointer on fallback to ISA. A failed suspend gets no
matching resume: queue a hangup to wake the stranded tty's users,
restore console modem status handling and report the error to the PM
core. Preserve half-duplex console echo cleanup after close;
the console does not use DMA.

A device reference does not pin managed clocks or resets. Wait for
cleanup on removal after dropping the serial locks. A permanent stop
failure therefore keeps that UART unavailable and blocks its unbind,
but leaves other devices free to register.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Suggested-by: Raul E Rangel <rrangel@chromium.org>
Link: https://lore.kernel.org/r/20261029222734.3086943-2-rrangel@chromium.org/
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h       |  11 +-
 drivers/tty/serial/8250/8250_core.c  | 128 +++++++++++------
 drivers/tty/serial/8250/8250_dma.c   | 272 +++++++++++++++++++++++++++++++----
 drivers/tty/serial/8250/8250_dw.c    |  21 ++-
 drivers/tty/serial/8250/8250_dwlib.c |   2 +
 drivers/tty/serial/8250/8250_dwlib.h |   1 +
 drivers/tty/serial/8250/8250_mtk.c   |   6 +-
 drivers/tty/serial/8250/8250_omap.c  |  25 +++-
 drivers/tty/serial/8250/8250_port.c  |  70 +++++----
 drivers/tty/serial/serial_core.c     |  70 +++++++--
 include/linux/serial_8250.h          |   2 +-
 include/linux/serial_core.h          |   9 ++
 12 files changed, 496 insertions(+), 121 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index a8317f0da451..5540766f941d 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -29,6 +29,7 @@ struct uart_8250_dma {
 	void (*rx_recovered)(struct uart_8250_port *p);
 	/* Completion processing with the port lock held. */
 	void (*rx_complete)(struct uart_8250_port *p);
+	struct serial8250_dma_ctx *ctx;
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -81,6 +82,8 @@ struct uart_8250_dma {
 	bool			termios_pending;
 	bool			old_termios_valid;
 	bool			shutting_down;
+	/* Do not recover an LCR write by resetting a DMA-owned FIFO. */
+	bool			stop_failed;
 	bool			tx_flushed;
 	bool			rx_terminating;
 	/* Keep RX masked until the pending flush is retired. */
@@ -463,7 +466,9 @@ void serial8250_tx_dma_sync_buffer(struct uart_8250_port *p,
 extern int serial8250_rx_dma(struct uart_8250_port *);
 int serial8250_rx_dma_flush(struct uart_8250_port *p);
 extern int serial8250_request_dma(struct uart_8250_port *);
-extern void serial8250_release_dma(struct uart_8250_port *);
+bool serial8250_dma_busy(const struct uart_port *port);
+void serial8250_dma_wait(struct device *dev);
+bool serial8250_release_dma(struct uart_8250_port *p);
 
 static inline void serial8250_do_prepare_tx_dma(struct uart_8250_port *p)
 {
@@ -562,7 +567,9 @@ static inline int serial8250_request_dma(struct uart_8250_port *p)
 {
 	return -1;
 }
-static inline void serial8250_release_dma(struct uart_8250_port *p) { }
+static inline bool serial8250_release_dma(struct uart_8250_port *p) { return true; }
+static inline bool serial8250_dma_busy(const struct uart_port *port) { return false; }
+static inline void serial8250_dma_wait(struct device *dev) { }
 
 static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 86a7c7ed6e30..b53696bc408c 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -611,17 +611,28 @@ int __init early_serial_setup(struct uart_port *port)
 	return 0;
 }
 
+static void serial8250_resume_msr_work(struct uart_8250_port *up)
+{
+	guard(uart_port_lock_irq)(&up->port);
+
+	up->console_msr_work_allow = true;
+	if (up->msr_saved_flags)
+		serial8250_modem_status(up);
+}
+
 /**
  *	serial8250_suspend_port - suspend one serial port
  *	@up: serial port
  *
  *	Suspend one serial port.
  */
-void serial8250_suspend_port(struct uart_8250_port *up)
+int serial8250_suspend_port(struct uart_8250_port *up)
 {
 	struct uart_port *port = &up->port;
+	bool console = uart_console(port);
+	int ret;
 
-	if (uart_console(port)) {
+	if (console) {
 		/* No irq_work may be queued when suspending */
 		scoped_guard(uart_port_lock_irq, port)
 			up->console_msr_work_allow = false;
@@ -636,7 +647,12 @@ void serial8250_suspend_port(struct uart_8250_port *up)
 		}
 	}
 
-	uart_suspend_port(&serial8250_reg, port);
+	ret = uart_suspend_port(&serial8250_reg, port);
+	if (ret && console) {
+		up->canary = 0;
+		serial8250_resume_msr_work(up);
+	}
+	return ret;
 }
 EXPORT_SYMBOL(serial8250_suspend_port);
 
@@ -666,17 +682,8 @@ int serial8250_resume_port(struct uart_8250_port *up)
 	}
 	ret = uart_resume_port(&serial8250_reg, port);
 
-	if (uart_console(port)) {
-
-		guard(uart_port_lock_irq)(port);
-
-		/* irq_work allowed again */
-		up->console_msr_work_allow = true;
-
-		/* Handle any pending MSR changes */
-		if (up->msr_saved_flags)
-			serial8250_modem_status(up);
-	}
+	if (uart_console(port))
+		serial8250_resume_msr_work(up);
 
 	return ret;
 }
@@ -710,6 +717,13 @@ static bool serial8250_match_port(const struct uart_port *port1,
 		return false;
 }
 
+static bool serial8250_slot_unused(unsigned int line)
+{
+	struct uart_port *port = &serial8250_ports[line].port;
+
+	return port->type == PORT_UNKNOWN && !serial8250_dma_busy(port);
+}
+
 static struct uart_8250_port *serial8250_find_match_or_unused(const struct uart_port *port)
 {
 	int i;
@@ -723,8 +737,8 @@ static struct uart_8250_port *serial8250_find_match_or_unused(const struct uart_
 
 	/* try line number first if still available */
 	i = port->line;
-	if (i < nr_uarts && serial8250_ports[i].port.type == PORT_UNKNOWN &&
-			serial8250_ports[i].port.iobase == 0)
+	if (i < nr_uarts && serial8250_slot_unused(i) &&
+	    serial8250_ports[i].port.iobase == 0)
 		return &serial8250_ports[i];
 	/*
 	 * We didn't find a matching entry, so look for the first
@@ -732,7 +746,7 @@ static struct uart_8250_port *serial8250_find_match_or_unused(const struct uart_
 	 * used (indicated by zero iobase).
 	 */
 	for (i = 0; i < nr_uarts; i++)
-		if (serial8250_ports[i].port.type == PORT_UNKNOWN &&
+		if (serial8250_slot_unused(i) &&
 		    serial8250_ports[i].port.iobase == 0)
 			return &serial8250_ports[i];
 
@@ -741,7 +755,7 @@ static struct uart_8250_port *serial8250_find_match_or_unused(const struct uart_
 	 * doesn't have a real port associated with it.
 	 */
 	for (i = 0; i < nr_uarts; i++)
-		if (serial8250_ports[i].port.type == PORT_UNKNOWN)
+		if (serial8250_slot_unused(i))
 			return &serial8250_ports[i];
 
 	return NULL;
@@ -764,17 +778,10 @@ static void serial_8250_overrun_backoff_work(struct work_struct *work)
 }
 
 static int __serial8250_register_8250_port(struct uart_8250_port *uart,
-					   const struct uart_8250_port *up)
+					   const struct uart_8250_port *up, bool cons_flow)
 {
-	bool cons_flow;
 	int ret;
 
-	/* Preserve specified console flow control. */
-	cons_flow = uart_cons_flow_enabled(&uart->port);
-
-	if (uart->port.dev)
-		uart_remove_one_port(&serial8250_reg, &uart->port);
-
 	uart->port.ctrl_id	= up->port.ctrl_id;
 	uart->port.port_id	= up->port.port_id;
 	uart->port.iobase       = up->port.iobase;
@@ -916,18 +923,19 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
  *	serial8250_register_8250_port - register a serial port
  *	@up: serial port template
  *
- *	Configure the serial port specified by the request. If the
- *	port exists and is in use, it is hung up and unregistered
- *	first.
+ *	Configure the serial port specified by the request. Refuse to
+ *	replace a port with DMA resources in use. Otherwise hang up and
+ *	unregister an existing port first.
  *
  *	The port is then probed and if necessary the IRQ is autodetected
  *	If this fails an error is returned.
  *
- *	On success the port is ready to use and the line number is returned.
+ *	Return: the registered port on success or an error pointer on failure.
  */
 struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port *up)
 {
 	struct uart_8250_port *uart;
+	bool cons_flow;
 	int ret;
 
 	if (up->port.uartclk == 0)
@@ -935,6 +943,9 @@ struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port
 
 	guard(mutex)(&serial_mutex);
 
+	if (serial8250_dma_busy(&up->port))
+		return ERR_PTR(-EBUSY);
+
 	uart = serial8250_find_match_or_unused(&up->port);
 	if (!uart) {
 		/*
@@ -951,7 +962,30 @@ struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port
 	if (uart->port.type == PORT_8250_CIR)
 		return ERR_PTR(-ENODEV);
 
-	ret = __serial8250_register_8250_port(uart, up);
+	/* Preserve specified console flow control. */
+	cons_flow = uart_cons_flow_enabled(&uart->port);
+	if (uart->port.dev) {
+		if (serial8250_dma_busy(&uart->port))
+			return ERR_PTR(-EBUSY);
+		if (uart->port.port_dev) {
+			scoped_guard(mutex, &uart->port.state->port.mutex) {
+				/* Do not remove an open DMA port before it has stopped. */
+				if (serial8250_dma_busy(&uart->port) ||
+				    (uart->dma && uart->dma->ctx))
+					return ERR_PTR(-EBUSY);
+				/* Exclude both open and ioctl-driven restarts. */
+				uart->port.flags |= UPF_DEAD;
+			}
+		}
+		uart_remove_one_port(&serial8250_reg, &uart->port);
+		if (serial8250_dma_busy(&uart->port)) {
+			uart->port.dev = NULL;
+			uart->gpios = NULL;
+			return ERR_PTR(-EBUSY);
+		}
+	}
+
+	ret = __serial8250_register_8250_port(uart, up, cons_flow);
 	if (ret < 0) {
 		uart->port.dev = NULL;
 		uart->gpios = NULL;
@@ -962,17 +996,8 @@ struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port
 }
 EXPORT_SYMBOL(serial8250_register_8250_port);
 
-/**
- *	serial8250_unregister_port - remove a 16x50 serial port at runtime
- *	@uart: port
- *
- *	Remove one serial port.  This may not be called from interrupt
- *	context.  We hand the port back to the our control.
- */
-void serial8250_unregister_port(struct uart_8250_port *uart)
+static void __serial8250_unregister_port(struct uart_8250_port *uart)
 {
-	guard(mutex)(&serial_mutex);
-
 	/* Hang up the port before freeing timers used by its shutdown path. */
 	uart_remove_one_port(&serial8250_reg, &uart->port);
 
@@ -982,6 +1007,7 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	}
 
 	uart->gpios = NULL;
+	uart->dma = NULL;
 	uart->port.get_divisor = NULL;
 	uart->port.set_divisor = NULL;
 	/* The fallback port must use the generic RX trigger handlers. */
@@ -1001,6 +1027,26 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 		uart->port.dev = NULL;
 	}
 }
+
+/**
+ *	serial8250_unregister_port - remove a 16x50 serial port at runtime
+ *	@uart: port
+ *
+ *	Remove one serial port.  This may not be called from interrupt
+ *	context.  We hand the port back to the our control.
+ */
+void serial8250_unregister_port(struct uart_8250_port *uart)
+{
+	struct device *dev;
+
+	scoped_guard(mutex, &serial_mutex) {
+		dev = uart->port.dev;
+		__serial8250_unregister_port(uart);
+	}
+
+	/* Removal may now drop managed clocks and assert reset. */
+	serial8250_dma_wait(dev);
+}
 EXPORT_SYMBOL(serial8250_unregister_port);
 
 MODULE_LICENSE("GPL");
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 3d4763c6c0f5..29f49b1f5a09 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -6,7 +6,9 @@
  */
 #include <linux/jiffies.h>
 #include <linux/minmax.h>
+#include <linux/module.h>
 #include <linux/rcupdate.h>
+#include <linux/slab.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
 #include <linux/serial_reg.h>
@@ -14,6 +16,26 @@
 
 #include "8250.h"
 
+/* Descriptors can outlive both the port and its low-level driver. */
+struct serial8250_dma_ctx {
+	struct uart_8250_port __rcu *port;
+
+	/* State needed to release each mapping even after port removal. */
+	struct list_head node;
+	unsigned long next_retry;
+	unsigned long delay;
+	struct device *dev;
+	resource_size_t mapbase;
+	unsigned long iobase;
+	struct dma_chan *rxchan;
+	struct dma_chan *txchan;
+	void *rx_buf;
+	size_t rx_size;
+	dma_addr_t rx_addr;
+	u8 *tx_buf;
+	dma_addr_t tx_addr;
+};
+
 /* A FIFO transfer can wrap once. Return only the ranges given to DMA. */
 static void serial8250_tx_dma_sync_for_cpu(struct uart_8250_dma *dma)
 {
@@ -50,8 +72,15 @@ static void serial8250_tx_dma_restore(struct uart_8250_port *p)
 
 static void serial8250_tx_dma_callback(void *param)
 {
-	struct uart_8250_port *p = param;
-	struct uart_8250_dma *dma = p->dma;
+	struct serial8250_dma_ctx *ctx = param;
+	struct uart_8250_port *p;
+	struct uart_8250_dma *dma;
+
+	guard(rcu)();
+	p = rcu_dereference(ctx->port);
+	if (!p)
+		return;
+	dma = p->dma;
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
@@ -86,7 +115,7 @@ int serial8250_tx_dma_submit(struct uart_8250_port *p, struct dma_async_tx_descr
 	int ret;
 
 	dma->tx_running = 1;
-	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_tx_dma_callback, NULL, dma->ctx);
 	dma->tx_cookie = dmaengine_submit(desc);
 	ret = dma_submit_error(dma->tx_cookie);
 	if (ret) {
@@ -223,23 +252,34 @@ static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
 
 void serial8250_rx_dma_callback(void *param)
 {
-	struct uart_8250_port *p = param;
-	struct uart_8250_dma *dma = p->dma;
+	struct serial8250_dma_ctx *ctx = param;
+	struct uart_8250_port *p;
+
+	guard(rcu)();
+	p = rcu_dereference(ctx->port);
+	if (!p)
+		return;
 
 	guard(uart_port_lock_check_sysrq_irqsave)(&p->port);
 
-	if (!dma->shutting_down)
-		dma->rx_complete(p);
+	if (!p->dma->shutting_down)
+		p->dma->rx_complete(p);
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_callback);
 
 static void dma_rx_complete(void *param)
 {
-	struct uart_8250_port *p = param;
-	struct uart_8250_dma *dma = p->dma;
+	struct serial8250_dma_ctx *ctx = param;
+	struct uart_8250_port *p;
+	struct uart_8250_dma *dma;
 	struct dma_tx_state state;
 	enum dma_status status;
 
+	guard(rcu)();
+	p = rcu_dereference(ctx->port);
+	if (!p)
+		return;
+	dma = p->dma;
 	if (READ_ONCE(dma->rx_query) == current)
 		return;
 
@@ -523,7 +563,7 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 		return -EBUSY;
 
 	serial8250_do_prepare_rx_dma(p);
-	dmaengine_desc_set_callback(desc, dma_rx_complete, NULL, p);
+	dmaengine_desc_set_callback(desc, dma_rx_complete, NULL, dma->ctx);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 	if (dma_submit_error(dma->rx_cookie)) {
@@ -647,6 +687,13 @@ int serial8250_request_dma(struct uart_8250_port *p)
 	rx_dev = dmaengine_get_dma_device(dma->rxchan);
 	tx_dev = dmaengine_get_dma_device(dma->txchan);
 
+	dma->ctx = kzalloc_obj(*dma->ctx);
+	if (!dma->ctx) {
+		ret = -ENOMEM;
+		goto err;
+	}
+	RCU_INIT_POINTER(dma->ctx->port, p);
+
 	/* RX buffer */
 	if (!dma->rx_size)
 		dma->rx_size = PAGE_SIZE;
@@ -655,7 +702,7 @@ int serial8250_request_dma(struct uart_8250_port *p)
 					 GFP_KERNEL);
 	if (!dma->rx_buf) {
 		ret = -ENOMEM;
-		goto err;
+		goto free_ctx;
 	}
 
 	/* flush_buffer cannot allocate under the port lock. */
@@ -692,12 +739,16 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		dma->rx_tx_pending = false;
 		dma->rx_err = false;
 		dma->shutting_down = false;
+		dma->stop_failed = false;
 	}
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
 free_rx:
 	dma_free_coherent(rx_dev, dma->rx_size, dma->rx_buf, dma->rx_addr);
+free_ctx:
+	kfree(dma->ctx);
+	dma->ctx = NULL;
 err:
 	dma_release_channel(dma->txchan);
 release_rx:
@@ -706,45 +757,204 @@ int serial8250_request_dma(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_request_dma);
 
-void serial8250_release_dma(struct uart_8250_port *p)
+static LIST_HEAD(serial8250_dma_pending);
+static DEFINE_SPINLOCK(serial8250_dma_lock);
+static DECLARE_WAIT_QUEUE_HEAD(serial8250_dma_waiters);
+
+bool serial8250_dma_busy(const struct uart_port *port)
+{
+	struct serial8250_dma_ctx *ctx;
+
+	guard(spinlock)(&serial8250_dma_lock);
+	list_for_each_entry(ctx, &serial8250_dma_pending, node) {
+		if (port->mapbase && port->mapbase == ctx->mapbase)
+			return true;
+		if (port->iobase && port->iobase == ctx->iobase)
+			return true;
+		if (!port->mapbase && !port->iobase && port->dev == ctx->dev)
+			return true;
+	}
+	return false;
+}
+EXPORT_SYMBOL_GPL(serial8250_dma_busy);
+
+static bool serial8250_dma_device_busy(struct device *dev)
+{
+	struct serial8250_dma_ctx *ctx;
+
+	guard(spinlock)(&serial8250_dma_lock);
+	list_for_each_entry(ctx, &serial8250_dma_pending, node)
+		if (ctx->dev == dev)
+			return true;
+	return false;
+}
+
+void serial8250_dma_wait(struct device *dev)
+{
+	/* A device reference alone does not pin its managed resources. */
+	wait_event(serial8250_dma_waiters, !serial8250_dma_device_busy(dev));
+}
+EXPORT_SYMBOL_GPL(serial8250_dma_wait);
+
+/* Release each direction as soon as the provider has drained it. */
+static bool serial8250_dma_stop(struct serial8250_dma_ctx *ctx, struct device *dev)
+{
+	int rx = ctx->rxchan ? dmaengine_terminate_sync(ctx->rxchan) : 0;
+	int tx = ctx->txchan ? dmaengine_terminate_sync(ctx->txchan) : 0;
+	bool disconnect = dev && (rx || tx);
+
+	/* Let completed TX advance the FIFO retained across suspend. */
+	if (disconnect)
+		RCU_INIT_POINTER(ctx->port, NULL);
+
+	/*
+	 * A failed stop can leave readers of ctx->port. Providers without
+	 * device_synchronize can also have a tasklet between dropping the
+	 * channel lock and entering the callback, even on a successful stop.
+	 * Wait before releasing channels, callback storage or module text.
+	 */
+	if (disconnect ||
+	    (ctx->rxchan && !rx && !ctx->rxchan->device->device_synchronize) ||
+	    (ctx->txchan && !tx && !ctx->txchan->device->device_synchronize))
+		synchronize_rcu();
+
+	if (ctx->rxchan && !rx) {
+		dma_free_coherent(dmaengine_get_dma_device(ctx->rxchan), ctx->rx_size,
+				  ctx->rx_buf, ctx->rx_addr);
+		dma_release_channel(ctx->rxchan);
+		ctx->rxchan = NULL;
+	}
+
+	if (ctx->txchan && !tx) {
+		dma_unmap_single(dmaengine_get_dma_device(ctx->txchan), ctx->tx_addr,
+				 UART_XMIT_SIZE, DMA_TO_DEVICE);
+		dma_release_channel(ctx->txchan);
+		ctx->txchan = NULL;
+		kfree(ctx->tx_buf);
+	}
+
+	if ((rx || tx) && dev)
+		dev_err(dev, "DMA stop failed (RX %d, TX %d), deferring cleanup\n", rx, tx);
+	return !rx && !tx;
+}
+
+static void serial8250_dma_retry(struct work_struct *work);
+static DECLARE_DELAYED_WORK(serial8250_dma_work, serial8250_dma_retry);
+
+static void serial8250_dma_retry(struct work_struct *work)
+{
+	struct serial8250_dma_ctx *ctx, *next;
+	unsigned long now, delay = 60 * HZ;
+
+	/*
+	 * Only this worker removes entries. Shutdown adds at the head.
+	 * Never hold the list lock across a provider operation.
+	 */
+	spin_lock(&serial8250_dma_lock);
+	list_for_each_entry_safe(ctx, next, &serial8250_dma_pending, node) {
+		if (time_before(jiffies, ctx->next_retry))
+			continue;
+		spin_unlock(&serial8250_dma_lock);
+		if (!serial8250_dma_stop(ctx, NULL)) {
+			spin_lock(&serial8250_dma_lock);
+			ctx->delay = min(ctx->delay * 2, 60UL * HZ);
+			ctx->next_retry = jiffies + ctx->delay;
+			continue;
+		}
+		dev_info(ctx->dev, "DMA channels released after retry\n");
+		pm_runtime_put(ctx->dev);
+		spin_lock(&serial8250_dma_lock);
+		list_del(&ctx->node);
+		spin_unlock(&serial8250_dma_lock);
+		wake_up_all(&serial8250_dma_waiters);
+		put_device(ctx->dev);
+		kfree(ctx);
+		module_put(THIS_MODULE);
+		spin_lock(&serial8250_dma_lock);
+	}
+
+	/* A new failure must neither postpone nor accelerate other retries. */
+	now = jiffies;
+	list_for_each_entry(ctx, &serial8250_dma_pending, node) {
+		if (time_after_eq(now, ctx->next_retry)) {
+			delay = 0;
+			break;
+		}
+		delay = min(delay, ctx->next_retry - now);
+	}
+	if (!list_empty(&serial8250_dma_pending))
+		queue_delayed_work(system_freezable_wq, &serial8250_dma_work, delay);
+	spin_unlock(&serial8250_dma_lock);
+}
+
+/* Wait for the worker which dropped the last 8250_base reference. */
+static void __exit serial8250_dma_exit(void)
+{
+	cancel_delayed_work_sync(&serial8250_dma_work);
+}
+module_exit(serial8250_dma_exit);
+
+bool serial8250_release_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
+	struct serial8250_dma_ctx *ctx;
+	bool done;
 
-	if (!dma)
-		return;
+	if (!dma || !dma->ctx)
+		return true;
 
 	cancel_delayed_work_sync(&dma->tx_flush_work);
 	cancel_delayed_work_sync(&dma->rx_flush_work);
 
-	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
+	ctx = dma->ctx;
+	ctx->rxchan = dma->rxchan;
+	ctx->rx_addr = dma->rx_addr;
+	ctx->rx_buf = dma->rx_buf;
+	ctx->rx_size = dma->rx_size;
+	ctx->txchan = dma->txchan;
+	ctx->tx_addr = dma->tx_addr;
+
+	done = serial8250_dma_stop(ctx, p->port.dev);
+
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->stop_failed = !done;
+		dma->ctx = NULL;
+		dma->rxchan = NULL;
+		dma->rx_buf = NULL;
 		dma->rx_running = 0;
 		dma->rx_terminating = false;
 		dma->rx_pause_pending = false;
-	}
-	dma_free_coherent(dmaengine_get_dma_device(dma->rxchan), dma->rx_size,
-			  dma->rx_buf, dma->rx_addr);
-	dma_release_channel(dma->rxchan);
-	dma->rxchan = NULL;
-
-	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
-	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
-			 UART_XMIT_SIZE, DMA_TO_DEVICE);
-	dma_release_channel(dma->txchan);
-	dma->txchan = NULL;
-	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->rx_tx_pending = false;
+		dma->txchan = NULL;
 		dma->tx_running = 0;
 		dma->tx_terminating = false;
 		dma->tx_retry = false;
 		dma->tx_paused_for_flush = false;
-		serial8250_tx_dma_restore(p);
+		if (ctx->txchan)
+			ctx->tx_buf = uart_xmit_detach(&p->port);
+		else
+			serial8250_tx_dma_restore(p);
 	}
 
 	kfree(dma->tx_spare);
 	dma->tx_spare = NULL;
 
-	dev_dbg_ratelimited(p->port.dev, "dma channels released\n");
+	if (done) {
+		kfree(ctx);
+		return true;
+	}
+
+	/* Pin the DMA slave and callback code until the last retry. */
+	ctx->dev = get_device(p->port.dev);
+	pm_runtime_get_noresume(ctx->dev);
+	ctx->mapbase = p->port.mapbase;
+	ctx->iobase = p->port.iobase;
+	__module_get(THIS_MODULE);
+	ctx->delay = HZ;
+	ctx->next_retry = jiffies + ctx->delay;
+	guard(spinlock)(&serial8250_dma_lock);
+	list_add(&ctx->node, &serial8250_dma_pending);
+	mod_delayed_work(system_freezable_wq, &serial8250_dma_work, 0);
+	return false;
 }
 EXPORT_SYMBOL_GPL(serial8250_release_dma);
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index be234224e82e..12ee8b21409e 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -100,6 +100,7 @@ struct dw8250_data {
 	struct delayed_work	restore_work;
 	unsigned int		divisor_pending:1;
 	unsigned int		lcr_pending:1;
+	unsigned int		break_clear_failed:1;
 	unsigned int		quot;
 	unsigned int		quot_frac;
 };
@@ -296,6 +297,7 @@ static void dw8250_restore_work(struct work_struct *work)
 static void dw8250_check_lcr(struct uart_port *p, unsigned int offset, u32 value)
 {
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
 	u32 lcr;
 	int ret;
 
@@ -308,6 +310,17 @@ static void dw8250_check_lcr(struct uart_port *p, unsigned int offset, u32 value
 	if ((value & ~UART_LCR_SPAR) == (lcr & ~UART_LCR_SPAR))
 		return;
 
+	/*
+	 * Never enter the FIFO-clearing recovery path after a DMA stop
+	 * failure. Try the shadow break register if this UART has one.
+	 */
+	if (up->dma && up->dma->stop_failed) {
+		if (!(value & UART_LCR_SBC) && d->data.srbr != UART_RX)
+			dw8250_writel_ext(p, DW_UART_SBCR, 0);
+		d->break_clear_failed = !!(serial_port_in(p, UART_LCR) & UART_LCR_SBC);
+		return;
+	}
+
 	if (d->in_idle)
 		goto write_err;
 
@@ -743,7 +756,11 @@ static void dw8250_shutdown(struct uart_port *port)
 
 	/* tx_shutdown prevents the DMA callbacks from queuing another replay. */
 	cancel_delayed_work_sync(&d->restore_work);
+	d->break_clear_failed = false;
 	serial8250_do_shutdown(port);
+	if (d->break_clear_failed)
+		dev_warn_ratelimited(port->dev,
+				     "break remains asserted after failed DMA shutdown\n");
 	d->divisor_pending = false;
 	d->lcr_pending = false;
 	d->no_int_count = 0;
@@ -1014,9 +1031,7 @@ static int dw8250_suspend(struct device *dev)
 {
 	struct dw8250_data *data = dev_get_drvdata(dev);
 
-	serial8250_suspend_port(data->data.uport);
-
-	return 0;
+	return serial8250_suspend_port(data->data.uport);
 }
 
 static int dw8250_resume(struct device *dev)
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 2afe6c52ac19..58e026a4692d 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -291,6 +291,8 @@ static int dw8250_set_rxtrig(struct uart_port *p, u16 bytes)
 		return fcr;
 
 	guard(mutex)(&p->state->port.mutex);
+	if (serial8250_dma_busy(p))
+		return -EBUSY;
 
 	ret = dw8250_check_rxtrig(up);
 	if (ret)
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index b896dd9bebb7..acfd7420afcc 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -24,6 +24,7 @@
 #define DW_UART_TAR	0xc8 /* Transmit Address Register */
 #define DW_UART_LCR_EXT	0xcc /* Line Extended Control Register */
 #define DW_UART_CPR	0xf4 /* Component Parameter Register */
+#define DW_UART_SBCR	0x90 /* Shadow Break Control Register */
 #define DW_UART_UCV	0xf8 /* UART Component Version */
 
 /* Interrupt ID Register bits */
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index e8eea38e039e..2ba3227e0d6b 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -211,7 +211,7 @@ static void mtk8250_rx_dma(struct uart_8250_port *up)
 		goto retry;
 	}
 
-	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, up);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, dma->ctx);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 	if (dma_submit_error(dma->rx_cookie))
@@ -813,7 +813,9 @@ static int __maybe_unused mtk8250_suspend(struct device *dev)
 	int irq = data->rx_wakeup_irq;
 	int err;
 
-	serial8250_suspend_port(data->uport);
+	err = serial8250_suspend_port(data->uport);
+	if (err)
+		return err;
 
 	pinctrl_pm_select_sleep_state(dev);
 	if (irq >= 0) {
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 7d4a28d3b171..1c01c4196090 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -534,6 +534,9 @@ static void omap_8250_pm(struct uart_port *port, unsigned int state,
 	struct uart_8250_port *up = up_to_u8250p(port);
 	u8 efr;
 
+	if (port->ops->shutdown_pending(port))
+		return;
+
 	guard(serial8250_rpm)(up);
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irq)(port);
@@ -816,6 +819,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct omap8250_priv *priv = port->private_data;
 	bool keep_rx = serial8250_keep_rx(port);
+	bool dma_released;
 
 	guard(serial8250_rpm)(up);
 
@@ -851,16 +855,19 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
 			   ~UART_OMAP_IER2_RHR_IT_DIS);
 
-	serial8250_release_dma(up);
+	dma_released = serial8250_release_dma(up);
 	up->dma = NULL;
 
 	serial8250_em485_finish_shutdown(up);
 
-	/* Serialize the final FIFO reset with console writes. */
+	/* DMA may still own the FIFO, but break must end on either path. */
 	guard(uart_port_lock_irqsave)(port);
-	if (up->lcr & UART_LCR_SBC)
-		serial_out(up, UART_LCR, up->lcr & ~UART_LCR_SBC);
-	serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);
+	if (up->lcr & UART_LCR_SBC) {
+		up->lcr &= ~UART_LCR_SBC;
+		serial_out(up, UART_LCR, up->lcr);
+	}
+	if (dma_released)
+		serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);
 }
 
 static void omap_8250_throttle(struct uart_port *port)
@@ -1126,7 +1133,7 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	if (!desc)
 		return -EBUSY;
 
-	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, p);
+	dmaengine_desc_set_callback(desc, serial8250_rx_dma_callback, NULL, dma->ctx);
 
 	dma->rx_cookie = dmaengine_submit(desc);
 	if (dma_submit_error(dma->rx_cookie))
@@ -1737,7 +1744,11 @@ static int omap8250_suspend(struct device *dev)
 		return err;
 	}
 
-	serial8250_suspend_port(up);
+	err = serial8250_suspend_port(up);
+	if (err) {
+		pinctrl_select_default_state(dev);
+		return err;
+	}
 
 	err = pm_runtime_resume_and_get(dev);
 	if (err)
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 98d007df9654..8a34faf90976 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1346,8 +1346,8 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 			if (!p->rx_stopped && !p->rx_throttled)
 				p->ier |= UART_IER_RLSI | UART_IER_RDI;
 			serial8250_out_IER(p, p->ier);
-		} else {
-			/* The console clears its own IER and never uses DMA. */
+		} else if (!p->tx_shutdown || uart_console(&p->port)) {
+			/* Console output survives close and does not use DMA. */
 			serial8250_clear_and_reinit_fifos(p);
 		}
 	}
@@ -2507,6 +2507,10 @@ static int serial8250_startup(struct uart_port *port)
 	struct uart_8250_port *up = up_to_u8250p(port);
 	int ret;
 
+	/* Even PIO must not race an old transfer on this UART. */
+	if (serial8250_dma_busy(port))
+		return -EBUSY;
+
 	if (port->startup)
 		ret = port->startup(port);
 	else
@@ -2585,6 +2589,7 @@ void serial8250_do_shutdown(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 	bool keep_rx = serial8250_keep_rx(port);
+	bool dma_released;
 	u32 lcr;
 
 	serial8250_rpm_get(up);
@@ -2605,35 +2610,40 @@ void serial8250_do_shutdown(struct uart_port *port)
 
 	synchronize_irq(port->irq);
 
-	if (up->dma)
-		serial8250_release_dma(up);
-
+	/* A failed stop leaves the FIFO and data registers owned by DMA. */
+	dma_released = serial8250_release_dma(up);
 	serial8250_em485_finish_shutdown(up);
 
 	scoped_guard(uart_port_lock_irqsave, port) {
-		if (port->flags & UPF_FOURPORT) {
-			/* reset interrupts on the AST Fourport board */
-			inb((port->iobase & 0xfe0) | 0x1f);
-			port->mctrl |= TIOCM_OUT1;
-		} else
-			port->mctrl &= ~TIOCM_OUT2;
-
-		serial8250_set_mctrl(port, port->mctrl);
+		up->lcr &= ~UART_LCR_SBC;
+		if (dma_released) {
+			if (port->flags & UPF_FOURPORT) {
+				/* reset interrupts on the AST Fourport board */
+				inb((port->iobase & 0xfe0) | 0x1f);
+				port->mctrl |= TIOCM_OUT1;
+			} else {
+				port->mctrl &= ~TIOCM_OUT2;
+			}
 
-		/* Disable break condition */
-		lcr = serial_port_in(port, UART_LCR);
-		lcr &= ~UART_LCR_SBC;
-		serial_port_out(port, UART_LCR, lcr);
+			serial8250_set_mctrl(port, port->mctrl);
 
-		/* A console write can still start after the RS-485 drain. */
-		serial8250_clear_fifos(up);
+			/* Even an LCR write can trigger FIFO recovery on DW. */
+			lcr = serial_port_in(port, UART_LCR);
+			serial_port_out(port, UART_LCR, lcr & ~UART_LCR_SBC);
+			serial8250_clear_fifos(up);
+			serial_port_in(port, UART_RX);
+		} else {
+			/*
+			 * Only change the break bit. Even when the stop failed,
+			 * the hardware must not keep sending break after close.
+			 * Do not reset FIFOs or read data registers owned by DMA.
+			 */
+			lcr = serial_port_in(port, UART_LCR);
+			if (lcr & UART_LCR_SBC)
+				serial_port_out(port, UART_LCR,
+						lcr & ~UART_LCR_SBC);
+		}
 	}
-
-	/*
-	 * Read data port to reset things, and then unlink from
-	 * the IRQ chain.
-	 */
-	serial_port_in(port, UART_RX);
 	/*
 	 * LCR writes on DW UART can trigger late (unmaskable) IRQs.
 	 * Handle them before releasing the handler.
@@ -3153,7 +3163,8 @@ void serial8250_do_pm(struct uart_port *port, unsigned int state,
 {
 	struct uart_8250_port *p = up_to_u8250p(port);
 
-	serial8250_set_sleep(p, state != 0);
+	if (!serial8250_dma_busy(port))
+		serial8250_set_sleep(p, state != 0);
 }
 EXPORT_SYMBOL(serial8250_do_pm);
 
@@ -3318,6 +3329,9 @@ static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 	if (!(up->capabilities & UART_CAP_FIFO) || uport->fifosize <= 1)
 		return -EINVAL;
 
+	if (serial8250_dma_busy(uport))
+		return -EBUSY;
+
 	rxtrig = bytes_to_fcr_rxtrig(up, bytes);
 	if (rxtrig < 0)
 		return rxtrig;
@@ -3381,6 +3395,9 @@ static void serial8250_config_port(struct uart_port *port, int flags)
 	struct uart_8250_port *up = up_to_u8250p(port);
 	int ret;
 
+	if (serial8250_dma_busy(port))
+		return;
+
 	/*
 	 * Find the region that we can probe for.  This in turn
 	 * tells us whether we can probe for the type of port.
@@ -3442,6 +3459,7 @@ static const struct uart_ops serial8250_pops = {
 	.enable_ms	= serial8250_enable_ms,
 	.break_ctl	= serial8250_break_ctl,
 	.startup	= serial8250_startup,
+	.shutdown_pending = serial8250_dma_busy,
 	.shutdown	= serial8250_shutdown,
 	.flush_buffer	= serial8250_flush_buffer,
 	.set_termios	= serial8250_set_termios,
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index c63a8a760280..adc6864a3acc 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -378,6 +378,32 @@ static int uart_alloc_xmit_buf(struct tty_port *port)
 	return 0;
 }
 
+static u8 *uart_take_xmit_buf(struct tty_port *port)
+{
+	u8 *buf = port->xmit_buf;
+
+	port->xmit_buf = NULL;
+	INIT_KFIFO(port->xmit_fifo);
+	return buf;
+}
+
+/**
+ * uart_xmit_detach - take ownership of TX storage still in use by DMA
+ * @port: UART being shut down
+ *
+ * If shutdown cannot stop DMA, discard queued output and keep the old
+ * storage out of both the close and resume paths. The caller must kfree()
+ * the returned buffer after DMA has stopped and the mapping is released.
+ *
+ * Context: driver's shutdown callback with @port->lock held.
+ */
+u8 *uart_xmit_detach(struct uart_port *port)
+{
+	lockdep_assert_held_once(&port->lock);
+	return uart_take_xmit_buf(&port->state->port);
+}
+EXPORT_SYMBOL_GPL(uart_xmit_detach);
+
 static void uart_free_xmit_buf(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
@@ -394,14 +420,17 @@ static void uart_free_xmit_buf(struct tty_port *port)
 	uport = uart_port_ref_lock(state, &flags);
 	if (uport)
 		uport->x_char = 0;
-	xmit_buf = port->xmit_buf;
-	port->xmit_buf = NULL;
-	INIT_KFIFO(port->xmit_fifo);
+	xmit_buf = uart_take_xmit_buf(port);
 	uart_port_unlock_deref(uport, flags);
 
 	kfree(xmit_buf);
 }
 
+static bool uart_shutdown_pending(struct uart_port *uport)
+{
+	return uport->ops->shutdown_pending && uport->ops->shutdown_pending(uport);
+}
+
 /*
  * Startup the port.  This will be called once per open.  All calls
  * will be serialised by the per-port mutex.
@@ -412,6 +441,9 @@ static int uart_port_startup(struct tty_struct *tty, struct uart_state *state,
 	struct uart_port *uport = uart_port_check(state);
 	int retval;
 
+	/* Even a configuration-only open must wait for hardware release. */
+	if (uart_shutdown_pending(uport))
+		return -EBUSY;
 	if (uport->type == PORT_UNKNOWN)
 		return 1;
 
@@ -1040,9 +1072,9 @@ static int uart_set_info(struct tty_struct *tty, struct tty_port *port,
 
 	/*
 	 * TTY_IO_ERROR is also set on a port that could not be started, and
-	 * this is how such a port is configured. Only refuse a hung up port.
+	 * this is how such a port is configured. Exclude hangup and removal.
 	 */
-	if (!uport || !tty_port_active(port))
+	if (!uport || (uport->flags & UPF_DEAD) || !tty_port_active(port))
 		return -EIO;
 
 	new_port = new_info->port;
@@ -1128,6 +1160,8 @@ static int uart_set_info(struct tty_struct *tty, struct tty_port *port,
 		 * port/type/irq combination.
 		 */
 		uart_shutdown(tty, state);
+		if (uart_shutdown_pending(uport))
+			return -EBUSY;
 	}
 
 	if (change_port) {
@@ -1300,14 +1334,16 @@ static int uart_do_autoconfig(struct tty_struct *tty, struct uart_state *state)
 	 */
 	scoped_cond_guard(mutex_intr, return -ERESTARTSYS, &port->mutex) {
 		uport = uart_port_check(state);
-		/* As in uart_set_info(), only refuse a hung up port. */
-		if (!uport || !tty_port_active(port))
+		/* As in uart_set_info(), exclude hangup and removal. */
+		if (!uport || (uport->flags & UPF_DEAD) || !tty_port_active(port))
 			return -EIO;
 
 		if (tty_port_users(port) != 1)
 			return -EBUSY;
 
 		uart_shutdown(tty, state);
+		if (uart_shutdown_pending(uport))
+			return -EBUSY;
 
 		/*
 		 * If we already have a port type configured,
@@ -2583,6 +2619,9 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 
 	guard(mutex)(&port->mutex);
 
+	if (uart_shutdown_pending(uport))
+		return -EBUSY;
+
 	tty_dev = device_find_child(&uport->port_dev->dev, &match, serial_match_port);
 	if (tty_dev && device_may_wakeup(tty_dev)) {
 		enable_irq_wake(uport->irq);
@@ -2638,6 +2677,18 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 
 		ops->shutdown(uport);
 		uport->mctrl = mctrl;
+		if (uart_shutdown_pending(uport)) {
+			/*
+			 * A failed suspend has no matching resume. Hang up the
+			 * dead session so blocked I/O wakes and the tty can be
+			 * reopened after cleanup. Hangup takes port->mutex.
+			 */
+			uart_shutdown(port->tty, state);
+			tty_port_tty_hangup(port, false);
+			WRITE_ONCE(uport->suspended, 0);
+			uart_change_pm(state, UART_PM_STATE_OFF);
+			return -EBUSY;
+		}
 	}
 
 	/*
@@ -2713,7 +2764,10 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 			/* Protected by port mutex for now */
 			struct tty_struct *tty = port->tty;
 
-			ret = ops->startup(uport);
+			/* Shutdown may have detached a still-mapped TX buffer. */
+			ret = port->xmit_buf ? 0 : uart_alloc_xmit_buf(port);
+			if (!ret)
+				ret = ops->startup(uport);
 			if (ret == 0) {
 				if (tty)
 					uart_change_line_settings(tty, state, NULL);
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index 585c39daf01b..f92c34acd8cf 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -189,7 +189,7 @@ static inline struct uart_8250_port *up_to_u8250p(struct uart_port *up)
 
 struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port *);
 void serial8250_unregister_port(struct uart_8250_port *);
-void serial8250_suspend_port(struct uart_8250_port *);
+int serial8250_suspend_port(struct uart_8250_port *up);
 int serial8250_resume_port(struct uart_8250_port *);
 
 int early_serial_setup(struct uart_port *port);
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 09ab1e95ed4a..38ebfdbe8b23 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -203,6 +203,13 @@ struct gpio_desc;
  *	Locking: port_sem taken.
  *	Interrupts: caller dependent.
  *
+ * @shutdown_pending: ``bool ()(const struct uart_port *port)``
+ *
+ *	Return true while a previous shutdown still owns hardware resources
+ *	that preclude startup, reconfiguration and system suspend.
+ *
+ *	Locking: caller holds tty_port->mutex
+ *
  * @flush_buffer: ``void ()(struct uart_port *port)``
  *
  *	Flush any write buffers, reset any DMA state and stop any ongoing DMA
@@ -389,6 +396,7 @@ struct uart_ops {
 	void		(*break_ctl)(struct uart_port *, int ctl);
 	int		(*startup)(struct uart_port *);
 	void		(*shutdown)(struct uart_port *);
+	bool		(*shutdown_pending)(const struct uart_port *port);
 	void		(*flush_buffer)(struct uart_port *);
 	void		(*set_termios)(struct uart_port *, struct ktermios *new,
 				       const struct ktermios *old);
@@ -933,6 +941,7 @@ static inline void uart_write_wakeup_if_needed(struct uart_port *port)
 		uart_write_wakeup(port);
 }
 
+u8 *uart_xmit_detach(struct uart_port *port);
 
 /**
  * enum UART_TX_FLAGS -- flags for uart_port_tx_flags()

-- 
2.53.0


