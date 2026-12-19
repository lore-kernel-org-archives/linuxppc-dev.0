Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC233606A331
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 04:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASqjhY9O
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrs8k4bydz3c0H;
	Sat, 19 Dec 2026 15:33:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::2a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797654806;
	cv=none; b=AlfG4VvKNdbj8jfMDpv4KZgs2Zcd7RQ2uZW0W65nLOcE/r8YxRADCtJ7aKICSYT38+9a9L+lLc1JZ31TRm3q1JQ4Ejl1DYoG5tJZblaa8JKu1snYfqo8t2MS9fVCmK8FVcAkSHoIIY1j5sHX07ycjhC2N6+797yyu3wiR/QFwyxRV8yGicVaqe/pt17LOEqx6vvOK+/d+oAYqYDCbdJVTEkyYlnJNezREULk20WawZt0fJSLUCDfRwn9HPIcM4FzX9S0a9We6dVKrov3vWvSLuaddzRp1aauPvzUyHvhNUxCDjZ9QvLaQvZP+zxGxGx04+7Z2e0UmN9ZfE4EZmUyjw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797654806; c=relaxed/relaxed;
	bh=DfAVGJmN0qE7rn1lLyG2DnfrblB1UtLuJfRDi5PHc2Y=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=BGf4v9trjlAZGDz4xQdJOwfBchAzgUehySeqTXLfoJOUF/MvN+3BRC264AZnevDwocaDxItt8ZrSWUzq6VG4a/kSzL9fMWAyhy8a1a4aeoipSKE6Nvw+1Rn+Mr82jzy5R4hjjGPBaZIPX7C/08zikh7lPBkCXaCfR4FwhkRP/9FIKAUW3m1OPiooNXIp4nYoH9rt3PM2oCiLG9TZ71IifLlnr2W7b8c63fsLhh++prCm5Il0WzRpV002tYEvv244JO2b/JaonbvK9EbuedZNizJXvCdKR0ipm+hqUppUQBQWtZ4X3eYsIj42JJFcBTHft65Ks1JYXwOGTe2BnrgQWw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASqjhY9O; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASqjhY9O;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x2a.google.com (mail-oa1-x2a.google.com [IPv6:2001:4860:4864:20::2a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrs8h4hmGz3c18
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 15:33:24 +1100 (AEDT)
Received: by mail-oa1-x2a.google.com with SMTP id 586e51a60fabf-502576c8b06so1130773fac.3
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 20:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654802; x=1798259602; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DfAVGJmN0qE7rn1lLyG2DnfrblB1UtLuJfRDi5PHc2Y=;
        b=ASqjhY9Oysvcq2Nvooue9PfzOBAZu8MiPalUBSP1N3PjG+iYmA2b4QtYFhV2uFK1vM
         say9AyyqLgb2M2XosTD/75WdJcbn5NHmkm0I4V+W002eXmEeXkeGeq0bvdosPDX5AAP5
         o6OKp+XA4LzbEU9KI+uDfC97DOmgODsaY7ivGPRX9erjEjpLcjcQGXQGe6xC9+nI24f9
         4RUWfHU9vfzUnNVABKDiZQu3nbRxzcRUNT/oObPmfVyC5vo54QouXqX9C53OMjjetIRC
         Wj1gyR0g88hhkq81K9RvJGwNoyZZD2vZ+ituSd33NrjkBDeLZxrolcq1X5FdXKMFAYDz
         OuOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654802; x=1798259602;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DfAVGJmN0qE7rn1lLyG2DnfrblB1UtLuJfRDi5PHc2Y=;
        b=sNG75SjSTj/16529+bZFnOoNDol2KaKBxHVE4Pl1GNJU0YzodXb6tKnPKEcRyGBgj+
         5NVpZI95oTG5AaAVdjrr/sJx22IJEo331+raaNNfc9LLUcJp4ZFA9jOVhyDVGcKhTqNR
         3TiYG1G+jhZ1iNiYZEINvPuM0Dx+0kDnYIM6BSzzlOiekc/l0b15iNQ10wi3yu2yyR9d
         0W9alR/4TaZVrP+t6NomkUGBHBOJDUMdDqJPi4h5FPS6nlCT42x75QhAdBYoC1HkUpzt
         PfKsctDPuQXC5GtdCt1uloF1eg0GcQ1lSK+UgNI6tL83AnPDcC8WdBBvQJ/JHMEg0yyd
         DsvA==
X-Forwarded-Encrypted: i=1; AL+hErHSkQFQV0ZMPCNcSccIXwqlhXGjUY4MRip+XkGow8d4/Ffgn+JZ3jixUP1C1IAlAhk+fKlJ6taFRuKXyvY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEhGkHG/EOx95s0qjhLmcS0P7/i7OYVg9zkA7o+OMZ9rBJXYtaQ
	+Y5Y1dNXafVz5L8THy/oIsOZV40rCjsa8xiMS2Fk7m6iUSxLSQWiklWE
X-Gm-Gg: AZFdTZdw0viVBun00nHliDvUBX4rUOPZahrCCexfUv609U0syS3HR0R1OB/O+V8omqn
	gLXBfvMHujSq14hBIY8VqOuVIKwGxH+g4fg0WceUFYIOxLmwmAE+aFI36JD7Kdf6VKOQz9YuKoe
	wHxM7lrKgdFPOT0BLTl3VuaHLDR8nwTnbyYwSncVtZBPz2ExP9JjwkimGFuBn1ktiWG6f+diWqt
	Jdoe/8T6H+67QRuBMs1syOy3ayUIiLrB1iO93UCg7R+E1tRJEPkFMCOx9lVZ6S1IkFGYcK8PHn8
	Vk5gw+3W/VnzADjyjyf1iEa8x8G1CmQhIwYpz/ukLZeK3tjp6vO/VrWXrylaAxXHX/DnGFCFQ1B
	sYAsa1QShKjKM8lmIXPZUFAgmWq8qwMmY3wFSrVnLruCqRQUWzCGteWhOUhQbquiO5Ky040kt8P
	V781SMjeKja26zqVb2dBaw78OXUREtY+dVEvM9zAhxS0jAneTxvkuOm64mYaYxzbzRc0s6e0/dt
	sFJoVUG5FM6f+6ma/H/2sWWxjkb420O16Z1Jgca5Y3qB9b/qYDFhc7nkPkp09uGRGVSYrDhoycT
	WUV0nc18PXYgAZpRw1DgPT3u66FsFQKg4Z0LyitBgmizxjPsZN+bgsYOGzd0Nx0wDSAFOE217xP
	t+zWTwTuIA1eqc2VkCOYPouNfyhnMqyr+inW8/St792naUb2ZhQhbcoV4ZQKdnZ8T8mKAKtic5f
	j6M6jxRsK19FFNaTnTMSKYUPjIP3iv39Zz5JXOP7mocYHMn9Fl7kcVTBeFAx7OcwRfUYbmP9PyE
	Cog
X-Received: by 2002:a05:6870:3d88:b0:48f:e0f6:c45c with SMTP id 586e51a60fabf-5126e91c4cemr228505fac.42.1797654802086;
        Fri, 18 Dec 2026 20:33:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:58 -0700
Subject: [PATCH v18 08/15] serial: serialize asynchronous write wakeups
 with the port lock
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-8-02f62c3f636f@gmail.com>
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

uart_write_wakeup() expects the UART port lock to be held. Several worker,
DMA completion and interrupt paths call it without that lock, including
indirect calls from uart_handle_cts_change() and the transmit helpers.

Take the port lock around these notifications or their transmit helper.
Keep sleeping SPI and regmap accesses outside the locked region, and keep
the FSL LPUART completion lock held through its wakeup. Acquire the port
lock after releasing private channel locks to preserve the ordering used
by UART callbacks. In the MUX timer, publish available FIFO space under
the port lock and keep the hardware FIFO-drain wait outside it.

Use plain port locking in hard-IRQ handlers and in helpers whose callers
already mask interrupts. Atmel status handling is also called during
resume, where lock_suspended is acquired with interrupts disabled; JSM
interrupt processing holds its IRQ-saving board lock. Use IRQ-saving
locking when a caller can be interrupted.

Take the port lock after requesting the ST ASC interrupt and hold it
through startup's transmit servicing and RX interrupt enable. The transmit
helper can notify writers even when the FIFO is empty, and serial core
calls startup without holding the port spinlock.

Keep Atmel RX DMA status polling, cache maintenance and bulk TTY copies
interruptible. The RX tasklet owns the receive buffers until shutdown
drains it; use short port-lock sections for counters and UART updates
and drain the PIO ring in groups of up to 32 characters. End a group
on SysRq so the command runs unlocked before the next character.
Half-duplex TX can stop PDC reception while the RX tasklet copies data.
Check the PDC receiver-enable bit under the port lock before rearming
ENDRX and TIMEOUT, and enable PDC reception before unmasking those
interrupts at startup or restart. In PIO mode, check TXRDY before each
write and let a non-FIFO UART fill both the shifter and holding register.
Submit the full contiguous TX span to DMAengine or PDC and synchronize
only that range. This avoids cleaning unused bytes on short writes
without adding extra DMA completions or PDC interrupts on bulk writes.
Keep interrupts masked through TX setup: the status IRQ now takes the
same port lock, and a concurrent flush could otherwise reset the FIFO
and transfer accounting between preparation and submission.

On SB1250, wait for TX to drain with interrupts restored between
status checks; sample the TX state under the final lock before
programming the line.

On SB1250, lock modem-state updates after reading and filtering the change
status, and wake modem-status waiters after unlocking. Take the TX lock
inside its service routine so RX-only interrupts need no acquisition.
Keep that lock across x_char handling, FIFO consumption and the decision
to mask TX interrupts: a writer must not enqueue data and enable TX between
the empty-FIFO check and the interrupt-mask write. Each TX invocation sends
at most one character.

Serialize CLPS711x TX servicing and its interrupt-enable state with the
port lock. Disable TX interrupts without waiting in stop_tx(), since a
threaded handler may need that same lock. Have an already queued handler
leave stopped output untouched, and drain it outside the lock during
shutdown before the transmit FIFO can be released.

SCCNXP handles interrupts under a controller lock which its UART callbacks
acquire with the port lock already held. Collect the ports needing wakeups
in an unsigned long bitmap while servicing the controller, then release
that lock before visiting the set bits, taking each port lock and
rechecking the wakeup threshold. Removal drains the IRQ or timer before
unregistering the ports.

This serializes write notifications with port-locked serial-core state
changes, allowing port readiness to gate the notification without a
check-versus-shutdown race.

On JSM Classic, take the port lock once for TX and modem changes in the
same interrupt. Keep the modem status read and update together so a
concurrent line configuration cannot publish a newer sample first.

Cover DZ TX servicing as well. On DECstation ZS, acquire the port lock
before the SCC lock and notify writers after releasing the SCC lock.
Defer normal TX restart after console output with irq_work: console
output can already run under the port lock or workqueue scheduler
locks. Check transmitter readiness
before consuming another character and drain the pending restart during
shutdown and removal. Release Lantiq's hardware lock through the
transmit helper's completion hook before notifying the line discipline.
Bound each batch by the hardware FIFO depth, independent of the
FIFO size reported through TIOCSSERIAL.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/21285.c        |   2 +
 drivers/tty/serial/Kconfig        |   1 +
 drivers/tty/serial/atmel_serial.c | 101 +++++++++++++++++++++-----------------
 drivers/tty/serial/clps711x.c     |  23 ++++++---
 drivers/tty/serial/cpm_uart.c     |   2 +
 drivers/tty/serial/dz.c           |  10 ++--
 drivers/tty/serial/fsl_lpuart.c   |   2 +-
 drivers/tty/serial/jsm/jsm_cls.c  |  11 ++---
 drivers/tty/serial/jsm/jsm_neo.c  |   9 ++--
 drivers/tty/serial/lantiq.c       |  17 ++++---
 drivers/tty/serial/max3100.c      |   6 ++-
 drivers/tty/serial/max310x.c      |   9 ++--
 drivers/tty/serial/mux.c          |  13 +++--
 drivers/tty/serial/mvebu-uart.c   |   2 +
 drivers/tty/serial/mxs-auart.c    |   2 +
 drivers/tty/serial/sb1250-duart.c |  36 +++++++++-----
 drivers/tty/serial/sccnxp.c       |  43 ++++++++++++----
 drivers/tty/serial/st-asc.c       |   2 +
 drivers/tty/serial/ucc_uart.c     |   6 ++-
 drivers/tty/serial/zs.c           |  96 +++++++++++++++++++++++++++---------
 drivers/tty/serial/zs.h           |   3 ++
 21 files changed, 263 insertions(+), 133 deletions(-)

diff --git a/drivers/tty/serial/21285.c b/drivers/tty/serial/21285.c
index 4de0c975ebdc..c12b888c1b7e 100644
--- a/drivers/tty/serial/21285.c
+++ b/drivers/tty/serial/21285.c
@@ -157,6 +157,8 @@ static irqreturn_t serial21285_tx_chars(int irq, void *dev_id)
 	struct uart_port *port = dev_id;
 	u8 ch;
 
+	guard(uart_port_lock)(port);
+
 	uart_port_tx_limited(port, ch, 256,
 		!(*CSR_UARTFLG & 0x20),
 		*CSR_UARTDR = ch,
diff --git a/drivers/tty/serial/Kconfig b/drivers/tty/serial/Kconfig
index 1790c9672aad..d02b75cd16c2 100644
--- a/drivers/tty/serial/Kconfig
+++ b/drivers/tty/serial/Kconfig
@@ -361,6 +361,7 @@ config SERIAL_DZ_CONSOLE
 config SERIAL_ZS
 	tristate "DECstation Z85C30 serial support"
 	depends on MACH_DECSTATION
+	select IRQ_WORK
 	select SERIAL_CORE
 	default y
 	help
diff --git a/drivers/tty/serial/atmel_serial.c b/drivers/tty/serial/atmel_serial.c
index 3888e59cfda9..b671d2b99de1 100644
--- a/drivers/tty/serial/atmel_serial.c
+++ b/drivers/tty/serial/atmel_serial.c
@@ -37,6 +37,8 @@
 #include <asm/ioctls.h>
 
 #define PDC_BUFFER_SIZE		512
+/* Maximum number of PIO RX characters processed with interrupts off. */
+#define ATMEL_PIO_RX_BATCH	32
 /* Revisit: We should calculate this based on the actual port settings */
 #define PDC_RX_TIMEOUT		(3 * 10)		/* 3 bytes */
 
@@ -624,10 +626,10 @@ static void atmel_start_rx(struct uart_port *port)
 
 	if (atmel_use_pdc_rx(port)) {
 		/* enable PDC controller */
+		atmel_uart_writel(port, ATMEL_PDC_PTCR, ATMEL_PDC_RXTEN);
 		atmel_uart_writel(port, ATMEL_US_IER,
 				  ATMEL_US_ENDRX | ATMEL_US_TIMEOUT |
 				  port->read_status_mask);
-		atmel_uart_writel(port, ATMEL_PDC_PTCR, ATMEL_PDC_RXTEN);
 	} else {
 		atmel_uart_writel(port, ATMEL_US_IER, ATMEL_US_RXRDY);
 	}
@@ -836,9 +838,10 @@ static void atmel_tx_chars(struct uart_port *port)
 	bool pending;
 	u8 ch;
 
-	pending = uart_port_tx(port, ch,
-		atmel_uart_readl(port, ATMEL_US_CSR) & ATMEL_US_TXRDY,
-		atmel_uart_write_char(port, ch));
+	/* A non-FIFO UART can fill both its idle shifter and holding register. */
+	pending = uart_port_tx_limited(port, ch, max(atmel_port->fifo_size, 2U),
+				       atmel_uart_readl(port, ATMEL_US_CSR) & ATMEL_US_TXRDY,
+				       atmel_uart_write_char(port, ch), ({}));
 	if (pending) {
 		/* we still have characters to transmit, so we should continue
 		 * transmitting them when TX is ready, regardless of
@@ -939,11 +942,8 @@ static void atmel_tx_dma(struct uart_port *port)
 		 * and it is one page... Just adjust
 		 * offsets and lengths. Since it is a circular buffer,
 		 * we have to transmit till the end, and then the rest.
-		 * Take the port lock to get a
-		 * consistent xmit buffer state.
 		 */
-		tx_len = kfifo_out_linear(&tport->xmit_fifo, &tail,
-				UART_XMIT_SIZE);
+		tx_len = kfifo_out_linear(&tport->xmit_fifo, &tail, UART_XMIT_SIZE);
 
 		if (atmel_port->fifo_size) {
 			/* multi data mode */
@@ -989,8 +989,8 @@ static void atmel_tx_dma(struct uart_port *port)
 			return;
 		}
 
-		dma_sync_single_for_device(port->dev, atmel_port->tx_phys,
-					   UART_XMIT_SIZE, DMA_TO_DEVICE);
+		dma_sync_single_range_for_device(port->dev, atmel_port->tx_phys,
+						 tail, tx_len, DMA_TO_DEVICE);
 
 		atmel_port->desc_tx = desc;
 		dmaengine_desc_set_callback(desc, atmel_complete_tx_dma, NULL, atmel_port);
@@ -1104,18 +1104,19 @@ static void atmel_rx_from_dma(struct uart_port *port)
 	struct dma_chan *chan = atmel_port->chan_rx;
 	struct dma_tx_state state;
 	enum dma_status dmastat;
-	size_t count;
-
+	size_t count, received = 0;
 
 	/* Reset the UART timeout early so that we don't miss one */
-	atmel_uart_writel(port, ATMEL_US_CR, ATMEL_US_STTTO);
+	scoped_guard(uart_port_lock_irqsave, port)
+		atmel_uart_writel(port, ATMEL_US_CR, ATMEL_US_STTTO);
 	dmastat = dmaengine_tx_status(chan,
 				atmel_port->cookie_rx,
 				&state);
 	/* Restart a new tasklet if DMA status is error */
 	if (dmastat == DMA_ERROR) {
 		dev_dbg(port->dev, "Get residue error, restart tasklet\n");
-		atmel_uart_writel(port, ATMEL_US_IER, ATMEL_US_TIMEOUT);
+		scoped_guard(uart_port_lock_irqsave, port)
+			atmel_uart_writel(port, ATMEL_US_IER, ATMEL_US_TIMEOUT);
 		atmel_tasklet_schedule(atmel_port, &atmel_port->tasklet_rx);
 		return;
 	}
@@ -1150,7 +1151,7 @@ static void atmel_rx_from_dma(struct uart_port *port)
 
 		tty_insert_flip_string(tport, ring->buf + ring->tail, count);
 		ring->tail = 0;
-		port->icount.rx += count;
+		received += count;
 	}
 
 	/* Finally we read data from tail to head */
@@ -1162,7 +1163,7 @@ static void atmel_rx_from_dma(struct uart_port *port)
 		if (ring->head >= ATMEL_SERIAL_RX_SIZE)
 			ring->head = 0;
 		ring->tail = ring->head;
-		port->icount.rx += count;
+		received += count;
 	}
 
 	/* USART retrieves ownership of RX DMA buffer */
@@ -1171,6 +1172,8 @@ static void atmel_rx_from_dma(struct uart_port *port)
 
 	tty_flip_buffer_push(tport);
 
+	guard(uart_port_lock_irqsave)(port);
+	port->icount.rx += received;
 	atmel_uart_writel(port, ATMEL_US_IER, ATMEL_US_TIMEOUT);
 }
 
@@ -1369,6 +1372,8 @@ atmel_handle_status(struct uart_port *port, unsigned int pending,
 
 		if (status_change & (ATMEL_US_RI | ATMEL_US_DSR
 					| ATMEL_US_DCD | ATMEL_US_CTS)) {
+			guard(uart_port_lock)(port);
+
 			/* TODO: All reads to CSR will clear these interrupts! */
 			if (status_change & ATMEL_US_RI)
 				port->icount.rng++;
@@ -1457,13 +1462,9 @@ static void atmel_tx_pdc(struct uart_port *port)
 	if (!kfifo_is_empty(&tport->xmit_fifo) && !uart_tx_stopped(port)) {
 		unsigned int count, tail;
 
-		dma_sync_single_for_device(port->dev,
-					   pdc->dma_addr,
-					   pdc->dma_size,
-					   DMA_TO_DEVICE);
-
-		count = kfifo_out_linear(&tport->xmit_fifo, &tail,
-				UART_XMIT_SIZE);
+		count = kfifo_out_linear(&tport->xmit_fifo, &tail, UART_XMIT_SIZE);
+		dma_sync_single_range_for_device(port->dev, pdc->dma_addr,
+						 tail, count, DMA_TO_DEVICE);
 		pdc->ofs = count;
 
 		atmel_uart_writel(port, ATMEL_PDC_TPR, pdc->dma_addr + tail);
@@ -1501,15 +1502,17 @@ static int atmel_prepare_tx_pdc(struct uart_port *port)
 	return 0;
 }
 
-static void atmel_rx_from_ring(struct uart_port *port)
+static void atmel_rx_ring_batch(struct uart_port *port, struct circ_buf *ring)
 {
-	struct atmel_uart_port *atmel_port = to_atmel_uart_port(port);
-	struct circ_buf *ring = &atmel_port->rx_ring;
-	unsigned int status;
-	u8 flg;
+	guard(uart_port_lock_check_sysrq_irqsave)(port);
 
-	while (ring->head != ring->tail) {
+	for (unsigned int i = 0; i < ATMEL_PIO_RX_BATCH; i++) {
 		struct atmel_uart_char c;
+		unsigned int status;
+		u8 flg;
+
+		if (READ_ONCE(ring->head) == ring->tail)
+			break;
 
 		/* Make sure c is loaded after head. */
 		smp_rmb();
@@ -1553,13 +1556,19 @@ static void atmel_rx_from_ring(struct uart_port *port)
 				flg = TTY_FRAME;
 		}
 
-
-		if (uart_handle_sysrq_char(port, c.ch))
-			continue;
+		if (uart_prepare_sysrq_char(port, c.ch))
+			break;
 
 		uart_insert_char(port, status, ATMEL_US_OVRE, c.ch, flg);
 	}
+}
+
+static void atmel_rx_from_ring(struct uart_port *port)
+{
+	struct circ_buf *ring = &to_atmel_uart_port(port)->rx_ring;
 
+	while (READ_ONCE(ring->head) != ring->tail)
+		atmel_rx_ring_batch(port, ring);
 	tty_flip_buffer_push(&port->state->port);
 }
 
@@ -1588,10 +1597,12 @@ static void atmel_rx_from_pdc(struct uart_port *port)
 	unsigned int head;
 	unsigned int tail;
 	unsigned int count;
+	unsigned int received = 0;
 
 	do {
 		/* Reset the UART timeout early so that we don't miss one */
-		atmel_uart_writel(port, ATMEL_US_CR, ATMEL_US_STTTO);
+		scoped_guard(uart_port_lock_irqsave, port)
+			atmel_uart_writel(port, ATMEL_US_CR, ATMEL_US_STTTO);
 
 		pdc = &atmel_port->pdc_rx[rx_idx];
 		head = atmel_uart_readl(port, ATMEL_PDC_RPR) - pdc->dma_addr;
@@ -1627,7 +1638,7 @@ static void atmel_rx_from_pdc(struct uart_port *port)
 			dma_sync_single_for_device(port->dev, pdc->dma_addr,
 					pdc->dma_size, DMA_FROM_DEVICE);
 
-			port->icount.rx += count;
+			received += count;
 			pdc->ofs = head;
 		}
 
@@ -1636,6 +1647,8 @@ static void atmel_rx_from_pdc(struct uart_port *port)
 		 * the next one contains any additional data.
 		 */
 		if (head >= pdc->dma_size) {
+			guard(uart_port_lock_irqsave)(port);
+
 			pdc->ofs = 0;
 			atmel_uart_writel(port, ATMEL_PDC_RNPR, pdc->dma_addr);
 			atmel_uart_writel(port, ATMEL_PDC_RNCR, pdc->dma_size);
@@ -1647,8 +1660,12 @@ static void atmel_rx_from_pdc(struct uart_port *port)
 
 	tty_flip_buffer_push(tport);
 
-	atmel_uart_writel(port, ATMEL_US_IER,
-			  ATMEL_US_ENDRX | ATMEL_US_TIMEOUT);
+	guard(uart_port_lock_irqsave)(port);
+	port->icount.rx += received;
+	/* Half-duplex TX may have stopped RX while we copied the data. */
+	if (atmel_uart_readl(port, ATMEL_PDC_PTSR) & ATMEL_PDC_RXTEN)
+		atmel_uart_writel(port, ATMEL_US_IER,
+				  ATMEL_US_ENDRX | ATMEL_US_TIMEOUT);
 }
 
 static int atmel_prepare_rx_pdc(struct uart_port *port)
@@ -1700,10 +1717,8 @@ static void atmel_tasklet_rx_func(struct tasklet_struct *t)
 							  tasklet_rx);
 	struct uart_port *port = &atmel_port->uart;
 
-	/* The interrupt handler does not take the lock */
-	uart_port_lock(port);
+	/* Only this tasklet consumes the ring; shutdown drains it before free. */
 	atmel_port->schedule_rx(port);
-	uart_port_unlock(port);
 }
 
 static void atmel_tasklet_tx_func(struct tasklet_struct *t)
@@ -1712,10 +1727,9 @@ static void atmel_tasklet_tx_func(struct tasklet_struct *t)
 							  tasklet_tx);
 	struct uart_port *port = &atmel_port->uart;
 
-	/* The interrupt handler does not take the lock */
-	uart_port_lock(port);
+	guard(uart_port_lock_irqsave)(port);
+
 	atmel_port->schedule_tx(port);
-	uart_port_unlock(port);
 }
 
 static void atmel_init_property(struct atmel_uart_port *atmel_port,
@@ -1939,6 +1953,7 @@ static int atmel_startup(struct uart_port *port)
 	timer_setup(&atmel_port->uart_timer, atmel_uart_timer_callback, 0);
 
 	if (atmel_use_pdc_rx(port)) {
+		atmel_uart_writel(port, ATMEL_PDC_PTCR, ATMEL_PDC_RXTEN);
 		/* set UART timeout */
 		if (!atmel_port->has_hw_timer) {
 			mod_timer(&atmel_port->uart_timer,
@@ -1952,8 +1967,6 @@ static int atmel_startup(struct uart_port *port)
 			atmel_uart_writel(port, ATMEL_US_IER,
 					  ATMEL_US_ENDRX | ATMEL_US_TIMEOUT);
 		}
-		/* enable PDC controller */
-		atmel_uart_writel(port, ATMEL_PDC_PTCR, ATMEL_PDC_RXTEN);
 	} else if (atmel_use_dma_rx(port)) {
 		/* set UART timeout */
 		if (!atmel_port->has_hw_timer) {
diff --git a/drivers/tty/serial/clps711x.c b/drivers/tty/serial/clps711x.c
index a3f3b304d736..905d6e104332 100644
--- a/drivers/tty/serial/clps711x.c
+++ b/drivers/tty/serial/clps711x.c
@@ -73,7 +73,8 @@ static void uart_clps711x_stop_tx(struct uart_port *port)
 	struct clps711x_port *s = dev_get_drvdata(port->dev);
 
 	if (s->tx_enabled) {
-		disable_irq(port->irq);
+		/* The handler also takes the port lock. */
+		disable_irq_nosync(port->irq);
 		s->tx_enabled = 0;
 	}
 }
@@ -146,9 +147,16 @@ static irqreturn_t uart_clps711x_int_tx(int irq, void *dev_id)
 {
 	struct uart_port *port = dev_id;
 	struct clps711x_port *s = dev_get_drvdata(port->dev);
-	struct tty_port *tport = &port->state->port;
+	struct tty_port *tport;
 	unsigned char c;
 
+	guard(uart_port_lock)(port);
+
+	if (!s->tx_enabled)
+		return IRQ_HANDLED;
+
+	tport = &port->state->port;
+
 	if (port->x_char) {
 		writew(port->x_char, port->membase + UARTDR_OFFSET);
 		port->icount.tx++;
@@ -157,10 +165,7 @@ static irqreturn_t uart_clps711x_int_tx(int irq, void *dev_id)
 	}
 
 	if (kfifo_is_empty(&tport->xmit_fifo) || uart_tx_stopped(port)) {
-		if (s->tx_enabled) {
-			disable_irq_nosync(port->irq);
-			s->tx_enabled = 0;
-		}
+		uart_clps711x_stop_tx(port);
 		return IRQ_HANDLED;
 	}
 
@@ -245,8 +250,14 @@ static void uart_clps711x_shutdown(struct uart_port *port)
 {
 	struct clps711x_port *s = dev_get_drvdata(port->dev);
 
+	scoped_guard(uart_port_lock_irqsave, port)
+		uart_clps711x_stop_tx(port);
+
 	/* Disable the port */
 	regmap_update_bits(s->syscon, SYSCON_OFFSET, SYSCON_UARTEN, 0);
+
+	/* Drain the non-waiting TX disable before releasing the FIFO. */
+	synchronize_irq(port->irq);
 }
 
 static void uart_clps711x_set_termios(struct uart_port *port,
diff --git a/drivers/tty/serial/cpm_uart.c b/drivers/tty/serial/cpm_uart.c
index 39f54bb7b485..3f1e51b04f9f 100644
--- a/drivers/tty/serial/cpm_uart.c
+++ b/drivers/tty/serial/cpm_uart.c
@@ -214,6 +214,8 @@ static void cpm_uart_int_tx(struct uart_port *port)
 {
 	pr_debug("CPM uart[%d]:TX INT\n", port->line);
 
+	guard(uart_port_lock)(port);
+
 	cpm_uart_tx_pump(port);
 }
 
diff --git a/drivers/tty/serial/dz.c b/drivers/tty/serial/dz.c
index 39d93e9c2d15..82f489ec6f53 100644
--- a/drivers/tty/serial/dz.c
+++ b/drivers/tty/serial/dz.c
@@ -254,6 +254,9 @@ static inline void dz_transmit_chars(struct dz_mux *mux)
 
 	status = dz_in(dport, DZ_CSR);
 	dport = &mux->dport[LINE(status)];
+
+	guard(uart_port_lock)(&dport->port);
+
 	tport = &dport->port.state->port;
 
 	if (dport->port.x_char) {		/* XON/XOFF chars */
@@ -265,9 +268,7 @@ static inline void dz_transmit_chars(struct dz_mux *mux)
 	/* If nothing to do or stopped or hardware stopped. */
 	if (uart_tx_stopped(&dport->port) ||
 			!uart_fifo_get(&dport->port, &tmp)) {
-		uart_port_lock(&dport->port);
 		dz_stop_tx(&dport->port);
-		uart_port_unlock(&dport->port);
 		return;
 	}
 
@@ -281,11 +282,8 @@ static inline void dz_transmit_chars(struct dz_mux *mux)
 		uart_write_wakeup(&dport->port);
 
 	/* Are we are done. */
-	if (kfifo_is_empty(&tport->xmit_fifo)) {
-		uart_port_lock(&dport->port);
+	if (kfifo_is_empty(&tport->xmit_fifo))
 		dz_stop_tx(&dport->port);
-		uart_port_unlock(&dport->port);
-	}
 }
 
 /*
diff --git a/drivers/tty/serial/fsl_lpuart.c b/drivers/tty/serial/fsl_lpuart.c
index 29c0a9886053..b20d740a5a79 100644
--- a/drivers/tty/serial/fsl_lpuart.c
+++ b/drivers/tty/serial/fsl_lpuart.c
@@ -540,10 +540,10 @@ static void lpuart_dma_tx_complete(void *arg)
 
 	uart_xmit_advance(&sport->port, sport->dma_tx_bytes);
 	sport->dma_tx_in_progress = false;
-	uart_port_unlock_irqrestore(&sport->port, flags);
 
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&sport->port);
+	uart_port_unlock_irqrestore(&sport->port, flags);
 
 	if (waitqueue_active(&sport->dma_wait)) {
 		wake_up(&sport->dma_wait);
diff --git a/drivers/tty/serial/jsm/jsm_cls.c b/drivers/tty/serial/jsm/jsm_cls.c
index 6e40792f92cf..0269297ac8eb 100644
--- a/drivers/tty/serial/jsm/jsm_cls.c
+++ b/drivers/tty/serial/jsm/jsm_cls.c
@@ -571,16 +571,13 @@ static inline void cls_parse_isr(struct jsm_board *brd, uint port)
 			spin_lock_irqsave(&ch->ch_lock, flags);
 			ch->ch_flags |= (CH_TX_FIFO_EMPTY | CH_TX_FIFO_LWM);
 			spin_unlock_irqrestore(&ch->ch_lock, flags);
-			cls_copy_data_from_queue_to_uart(ch);
 		}
 
-		/*
-		 * CTS/RTS change of state:
-		 * Don't need to do anything, the cls_parse_modem
-		 * below will grab the updated modem signals.
-		 */
+		guard(uart_port_lock)(&ch->uart_port);
+		if (isr & UART_IIR_THRI)
+			cls_copy_data_from_queue_to_uart(ch);
 
-		/* Parse any modem signal changes */
+		/* Serialize the MSR read and cached levels with cls_param(). */
 		cls_parse_modem(ch, readb(&ch->ch_cls_uart->msr));
 	}
 }
diff --git a/drivers/tty/serial/jsm/jsm_neo.c b/drivers/tty/serial/jsm/jsm_neo.c
index e8e13bf056e2..d27aa2166364 100644
--- a/drivers/tty/serial/jsm/jsm_neo.c
+++ b/drivers/tty/serial/jsm/jsm_neo.c
@@ -740,7 +740,8 @@ static void neo_parse_isr(struct jsm_board *brd, u32 port)
 			spin_lock_irqsave(&ch->ch_lock, lock_flags);
 			ch->ch_flags |= (CH_TX_FIFO_EMPTY | CH_TX_FIFO_LWM);
 			spin_unlock_irqrestore(&ch->ch_lock, lock_flags);
-			neo_copy_data_from_queue_to_uart(ch);
+			scoped_guard(uart_port_lock, &ch->uart_port)
+				neo_copy_data_from_queue_to_uart(ch);
 		}
 
 		if (isr & UART_17158_IIR_XONXOFF) {
@@ -895,7 +896,8 @@ static inline void neo_parse_lsr(struct jsm_board *brd, u32 port)
 		spin_unlock_irqrestore(&ch->ch_lock, lock_flags);
 
 		/* Transfer data (if any) from Write Queue -> UART. */
-		neo_copy_data_from_queue_to_uart(ch);
+		scoped_guard(uart_port_lock, &ch->uart_port)
+			neo_copy_data_from_queue_to_uart(ch);
 	}
 	else if (linestatus & UART_17158_TX_AND_FIFO_CLR) {
 		spin_lock_irqsave(&ch->ch_lock, lock_flags);
@@ -903,7 +905,8 @@ static inline void neo_parse_lsr(struct jsm_board *brd, u32 port)
 		spin_unlock_irqrestore(&ch->ch_lock, lock_flags);
 
 		/* Transfer data (if any) from Write Queue -> UART. */
-		neo_copy_data_from_queue_to_uart(ch);
+		scoped_guard(uart_port_lock, &ch->uart_port)
+			neo_copy_data_from_queue_to_uart(ch);
 	}
 }
 
diff --git a/drivers/tty/serial/lantiq.c b/drivers/tty/serial/lantiq.c
index 16e0b78f4e38..29127094a483 100644
--- a/drivers/tty/serial/lantiq.c
+++ b/drivers/tty/serial/lantiq.c
@@ -61,6 +61,7 @@
 
 #define ASCOPT_CSIZE		0x3
 #define TXFIFO_FL		1
+#define TXFIFO_SIZE		16
 #define RXFIFO_FL		1
 #define ASCCLC_DISS		0x2
 #define ASCCLC_RMCMASK		0x0000FF00
@@ -152,11 +153,12 @@ lqasc_start_tx(struct uart_port *port)
 	struct ltq_uart_port *ltq_port = to_ltq_uart_port(port);
 	u8 ch;
 
-	guard(spinlock_irqsave)(&ltq_port->lock);
-
-	uart_port_tx(port, ch,
-		lqasc_tx_ready(port),
-		writeb(ch, port->membase + LTQ_ASC_TBUF));
+	/* Drop the hardware lock before the helper notifies the line discipline. */
+	spin_lock(&ltq_port->lock);
+	uart_port_tx_limited(port, ch, TXFIFO_SIZE,
+			     lqasc_tx_ready(port),
+			     writeb(ch, port->membase + LTQ_ASC_TBUF),
+			     spin_unlock(&ltq_port->lock));
 }
 
 static void
@@ -236,7 +238,8 @@ lqasc_tx_int(int irq, void *_port)
 	scoped_guard(spinlock_irqsave, &ltq_port->lock)
 		__raw_writel(ASC_IRNCR_TIR, port->membase + LTQ_ASC_IRNCR);
 
-	lqasc_start_tx(port);
+	scoped_guard(uart_port_lock, port)
+		lqasc_start_tx(port);
 
 	return IRQ_HANDLED;
 }
@@ -837,7 +840,7 @@ static int lqasc_probe(struct platform_device *pdev)
 	port->iotype	= SERIAL_IO_MEM;
 	port->flags	= UPF_BOOT_AUTOCONF | UPF_IOREMAP;
 	port->ops	= &lqasc_pops;
-	port->fifosize	= 16;
+	port->fifosize	= TXFIFO_SIZE;
 	port->type	= PORT_LTQ_ASC;
 	port->line	= line;
 	port->dev	= &pdev->dev;
diff --git a/drivers/tty/serial/max3100.c b/drivers/tty/serial/max3100.c
index f858a6669011..5a8817eb82ad 100644
--- a/drivers/tty/serial/max3100.c
+++ b/drivers/tty/serial/max3100.c
@@ -287,8 +287,10 @@ static void max3100_work(struct work_struct *w)
 			tty_flip_buffer_push(&s->port.state->port);
 			rxchars = 0;
 		}
-		if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-			uart_write_wakeup(&s->port);
+		scoped_guard(uart_port_lock_irqsave, &s->port) {
+			if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
+				uart_write_wakeup(&s->port);
+		}
 
 	} while (!s->force_end_work &&
 		 !freezing(current) &&
diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index f9898e6f7d59..c8f418ad2147 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -991,8 +991,10 @@ static void max310x_handle_tx(struct uart_port *port)
 	if (!pushed)
 		max310x_delayed_stop_tx(port);
 
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(port);
+	scoped_guard(uart_port_lock_irqsave, port) {
+		if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
+			uart_write_wakeup(port);
+	}
 }
 
 /*
@@ -1084,7 +1086,8 @@ static irqreturn_t max310x_port_irq(struct max310x_port *s, int portno)
 
 		if (ists & MAX310X_IRQ_CTS_BIT) {
 			lsr = max310x_port_read(port, MAX310X_LSR_IRQSTS_REG);
-			uart_handle_cts_change(port, lsr & MAX310X_LSR_CTS_BIT);
+			scoped_guard(uart_port_lock_irqsave, port)
+				uart_handle_cts_change(port, lsr & MAX310X_LSR_CTS_BIT);
 		}
 		if (rxlen)
 			max310x_handle_rx(port, rxlen);
diff --git a/drivers/tty/serial/mux.c b/drivers/tty/serial/mux.c
index 3a77a7e5c7bc..8be5b3031749 100644
--- a/drivers/tty/serial/mux.c
+++ b/drivers/tty/serial/mux.c
@@ -189,11 +189,14 @@ static void mux_write(struct uart_port *port)
 {
 	u8 ch;
 
-	uart_port_tx_limited(port, ch,
-		port->fifosize - UART_GET_FIFO_CNT(port),
-		true,
-		UART_PUT_CHAR(port, ch),
-		mux_tx_done(port));
+	scoped_guard(uart_port_lock_irqsave, port) {
+		uart_port_tx_limited(port, ch,
+			port->fifosize - UART_GET_FIFO_CNT(port),
+			true,
+			UART_PUT_CHAR(port, ch),
+			({}));
+	}
+	mux_tx_done(port);
 }
 
 /**
diff --git a/drivers/tty/serial/mvebu-uart.c b/drivers/tty/serial/mvebu-uart.c
index f40a14b032e5..271b2fc04881 100644
--- a/drivers/tty/serial/mvebu-uart.c
+++ b/drivers/tty/serial/mvebu-uart.c
@@ -332,6 +332,8 @@ static void mvebu_uart_tx_chars(struct uart_port *port, unsigned int status)
 {
 	u8 ch;
 
+	guard(uart_port_lock)(port);
+
 	uart_port_tx_limited(port, ch, port->fifosize,
 		!(readl(port->membase + UART_STAT) & STAT_TX_FIFO_FUL),
 		writel(ch, port->membase + UART_TSH(port)),
diff --git a/drivers/tty/serial/mxs-auart.c b/drivers/tty/serial/mxs-auart.c
index 46fb0dda3e8d..293e4ad9dded 100644
--- a/drivers/tty/serial/mxs-auart.c
+++ b/drivers/tty/serial/mxs-auart.c
@@ -521,6 +521,8 @@ static void dma_tx_callback(void *param)
 
 	dma_unmap_sg(s->dev, &s->tx_sgl, 1, DMA_TO_DEVICE);
 
+	guard(uart_port_lock_irqsave)(&s->port);
+
 	/* clear the bit used to serialize the DMA tx. */
 	clear_bit(MXS_AUART_DMA_TX_SYNC, &s->flags);
 	smp_mb__after_atomic();
diff --git a/drivers/tty/serial/sb1250-duart.c b/drivers/tty/serial/sb1250-duart.c
index b4e1b90e5960..82ac8b57ebc9 100644
--- a/drivers/tty/serial/sb1250-duart.c
+++ b/drivers/tty/serial/sb1250-duart.c
@@ -219,7 +219,7 @@ static int sbd_transmit_empty(struct sbd_port *sport)
 	return read_sbdchn(sport, R_DUART_STATUS) & M_DUART_TX_EMT;
 }
 
-static int sbd_line_drain(struct sbd_port *sport)
+static int __maybe_unused sbd_line_drain(struct sbd_port *sport)
 {
 	int loops = 10000;
 
@@ -387,6 +387,9 @@ static void sbd_transmit_chars(struct sbd_port *sport)
 	unsigned int mask;
 	int stop_tx;
 
+	/* Serialize FIFO consumption and interrupt masking with start_tx(). */
+	guard(uart_port_lock)(uport);
+
 	/* XON/XOFF chars.  */
 	if (sport->port.x_char) {
 		write_sbdchn(sport, R_DUART_TX_HOLD, sport->port.x_char);
@@ -424,15 +427,18 @@ static void sbd_status_handle(struct sbd_port *sport)
 	delta = read_sbdshr(sport, R_DUART_INCHREG((uport->line) % 2));
 	delta >>= (uport->line) % 2;
 
-	if (delta & (M_DUART_IN_PIN0_VAL << S_DUART_IN_PIN_CHNG))
-		uart_handle_cts_change(uport, !(delta & M_DUART_IN_PIN0_VAL));
+	if (!(delta & ((M_DUART_IN_PIN2_VAL | M_DUART_IN_PIN0_VAL) << S_DUART_IN_PIN_CHNG)))
+		return;
 
-	if (delta & (M_DUART_IN_PIN2_VAL << S_DUART_IN_PIN_CHNG))
-		uport->icount.dsr++;
+	scoped_guard(uart_port_lock, uport) {
+		if (delta & (M_DUART_IN_PIN0_VAL << S_DUART_IN_PIN_CHNG))
+			uart_handle_cts_change(uport, !(delta & M_DUART_IN_PIN0_VAL));
 
-	if (delta & ((M_DUART_IN_PIN2_VAL | M_DUART_IN_PIN0_VAL) <<
-		     S_DUART_IN_PIN_CHNG))
-		wake_up_interruptible(&uport->state->port.delta_msr_wait);
+		if (delta & (M_DUART_IN_PIN2_VAL << S_DUART_IN_PIN_CHNG))
+			uport->icount.dsr++;
+	}
+
+	wake_up_interruptible(&uport->state->port.delta_msr_wait);
 }
 
 static irqreturn_t sbd_interrupt(int irq, void *dev_id)
@@ -540,6 +546,8 @@ static void sbd_set_termios(struct uart_port *uport, struct ktermios *termios,
 	unsigned int oldmode1, oldmode2, oldaux;
 	unsigned int baud, brg;
 	unsigned int command;
+	unsigned long flags;
+	unsigned int tries = 10000;
 
 	mode1mask |= ~(M_DUART_PARITY_MODE | M_DUART_PARITY_TYPE_ODD |
 		       M_DUART_BITS_PER_CHAR);
@@ -611,7 +619,12 @@ static void sbd_set_termios(struct uart_port *uport, struct ktermios *termios,
 	else
 		aux &= ~M_DUART_CTS_CHNG_ENA;
 
-	uart_port_lock(uport);
+	uart_port_lock_irqsave(uport, &flags);
+	while (!sport->tx_stopped && !sbd_transmit_empty(sport) && --tries) {
+		uart_port_unlock_irqrestore(uport, flags);
+		udelay(2);
+		uart_port_lock_irqsave(uport, &flags);
+	}
 
 	if (sport->tx_stopped)
 		command |= M_DUART_TX_DIS;
@@ -622,8 +635,6 @@ static void sbd_set_termios(struct uart_port *uport, struct ktermios *termios,
 	oldmode2 = read_sbdchn(sport, R_DUART_MODE_REG_2) & mode2mask;
 	oldaux = read_sbdchn(sport, R_DUART_AUXCTL_X) & auxmask;
 
-	if (!sport->tx_stopped)
-		sbd_line_drain(sport);
 	write_sbdchn(sport, R_DUART_CMD, M_DUART_TX_DIS | M_DUART_RX_DIS);
 
 	write_sbdchn(sport, R_DUART_MODE_REG_1, mode1 | oldmode1);
@@ -632,8 +643,7 @@ static void sbd_set_termios(struct uart_port *uport, struct ktermios *termios,
 	write_sbdchn(sport, R_DUART_AUXCTL_X, aux | oldaux);
 
 	write_sbdchn(sport, R_DUART_CMD, command);
-
-	uart_port_unlock(uport);
+	uart_port_unlock_irqrestore(uport, flags);
 }
 
 
diff --git a/drivers/tty/serial/sccnxp.c b/drivers/tty/serial/sccnxp.c
index b8f81dd6e7db..a7c14d38b40c 100644
--- a/drivers/tty/serial/sccnxp.c
+++ b/drivers/tty/serial/sccnxp.c
@@ -7,6 +7,7 @@
  *  Based on sc26xx.c, by Thomas Bogendörfer (tsbogend@alpha.franken.de)
  */
 
+#include <linux/bitmap.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -435,7 +436,7 @@ static void sccnxp_handle_rx(struct uart_port *port)
 	tty_flip_buffer_push(&port->state->port);
 }
 
-static void sccnxp_handle_tx(struct uart_port *port)
+static bool sccnxp_handle_tx(struct uart_port *port)
 {
 	u8 sr;
 	struct tty_port *tport = &port->state->port;
@@ -445,7 +446,7 @@ static void sccnxp_handle_tx(struct uart_port *port)
 		sccnxp_port_write(port, SCCNXP_THR_REG, port->x_char);
 		port->icount.tx++;
 		port->x_char = 0;
-		return;
+		return false;
 	}
 
 	if (kfifo_is_empty(&tport->xmit_fifo) || uart_tx_stopped(port)) {
@@ -457,7 +458,7 @@ static void sccnxp_handle_tx(struct uart_port *port)
 			if (s->chip->flags & SCCNXP_HAVE_IO)
 				sccnxp_set_bit(port, DIR_OP, 0);
 		}
-		return;
+		return false;
 	}
 
 	while (1) {
@@ -473,12 +474,12 @@ static void sccnxp_handle_tx(struct uart_port *port)
 		sccnxp_port_write(port, SCCNXP_THR_REG, ch);
 	}
 
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(port);
+	return kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS;
 }
 
-static void sccnxp_handle_events(struct sccnxp_port *s)
+static unsigned long sccnxp_handle_events(struct sccnxp_port *s)
 {
+	unsigned long wakeup = 0;
 	int i;
 	u8 isr;
 
@@ -491,20 +492,40 @@ static void sccnxp_handle_events(struct sccnxp_port *s)
 		for (i = 0; i < s->uart.nr; i++) {
 			if (s->opened[i] && (isr & ISR_RXRDY(i)))
 				sccnxp_handle_rx(&s->port[i]);
-			if (s->opened[i] && (isr & ISR_TXRDY(i)))
-				sccnxp_handle_tx(&s->port[i]);
+			if (s->opened[i] && (isr & ISR_TXRDY(i)) &&
+			    sccnxp_handle_tx(&s->port[i]))
+				__set_bit(i, &wakeup);
 		}
 	} while (1);
+
+	return wakeup;
+}
+
+static void sccnxp_write_wakeup(struct sccnxp_port *s, unsigned long wakeup)
+{
+	unsigned int i;
+
+	/* UART callbacks take s->lock with the port lock already held. */
+	for_each_set_bit(i, &wakeup, s->uart.nr) {
+		struct uart_port *port = &s->port[i];
+
+		scoped_guard(uart_port_lock_irqsave, port) {
+			if (kfifo_len(&port->state->port.xmit_fifo) < WAKEUP_CHARS)
+				uart_write_wakeup(port);
+		}
+	}
 }
 
 static void sccnxp_timer(struct timer_list *t)
 {
 	struct sccnxp_port *s = timer_container_of(s, t, timer);
 	unsigned long flags;
+	unsigned long wakeup;
 
 	spin_lock_irqsave(&s->lock, flags);
-	sccnxp_handle_events(s);
+	wakeup = sccnxp_handle_events(s);
 	spin_unlock_irqrestore(&s->lock, flags);
+	sccnxp_write_wakeup(s, wakeup);
 
 	mod_timer(&s->timer, jiffies + usecs_to_jiffies(s->pdata.poll_time_us));
 }
@@ -513,10 +534,12 @@ static irqreturn_t sccnxp_ist(int irq, void *dev_id)
 {
 	struct sccnxp_port *s = (struct sccnxp_port *)dev_id;
 	unsigned long flags;
+	unsigned long wakeup;
 
 	spin_lock_irqsave(&s->lock, flags);
-	sccnxp_handle_events(s);
+	wakeup = sccnxp_handle_events(s);
 	spin_unlock_irqrestore(&s->lock, flags);
+	sccnxp_write_wakeup(s, wakeup);
 
 	return IRQ_HANDLED;
 }
diff --git a/drivers/tty/serial/st-asc.c b/drivers/tty/serial/st-asc.c
index 6ed9a327702b..5fefa3325a1f 100644
--- a/drivers/tty/serial/st-asc.c
+++ b/drivers/tty/serial/st-asc.c
@@ -422,6 +422,8 @@ static int asc_startup(struct uart_port *port)
 		return -ENODEV;
 	}
 
+	guard(uart_port_lock_irqsave)(port);
+
 	asc_transmit_chars(port);
 	asc_enable_rx_interrupts(port);
 
diff --git a/drivers/tty/serial/ucc_uart.c b/drivers/tty/serial/ucc_uart.c
index 6b7dcbbacd13..4c4e8e4621ec 100644
--- a/drivers/tty/serial/ucc_uart.c
+++ b/drivers/tty/serial/ucc_uart.c
@@ -570,8 +570,10 @@ static irqreturn_t qe_uart_int(int irq, void *data)
 	if (events & UCC_UART_UCCE_RX)
 		qe_uart_int_rx(qe_port);
 
-	if (events & UCC_UART_UCCE_TX)
-		qe_uart_tx_pump(qe_port);
+	if (events & UCC_UART_UCCE_TX) {
+		scoped_guard(uart_port_lock, &qe_port->port)
+			qe_uart_tx_pump(qe_port);
+	}
 
 	return events ? IRQ_HANDLED : IRQ_NONE;
 }
diff --git a/drivers/tty/serial/zs.c b/drivers/tty/serial/zs.c
index 8f92b4129a38..55e273915449 100644
--- a/drivers/tty/serial/zs.c
+++ b/drivers/tty/serial/zs.c
@@ -431,20 +431,23 @@ static void zs_stop_tx(struct uart_port *uport)
 	spin_unlock(&scc->zlock);
 }
 
-static void zs_raw_transmit_chars(struct zs_port *);
+static bool zs_raw_transmit_chars(struct zs_port *);
 
 static void zs_start_tx(struct uart_port *uport)
 {
 	struct zs_port *zport = to_zport(uport);
 	struct zs_scc *scc = zport->scc;
+	bool wakeup = false;
 
 	spin_lock(&scc->zlock);
 	if (zport->tx_stopped) {
 		zs_transmit_drain(zport, 0);
 		zport->tx_stopped = 0;
-		zs_raw_transmit_chars(zport);
+		wakeup = zs_raw_transmit_chars(zport);
 	}
 	spin_unlock(&scc->zlock);
+	if (wakeup)
+		uart_write_wakeup(uport);
 }
 
 static void zs_stop_rx(struct uart_port *uport)
@@ -603,51 +606,81 @@ static void zs_receive_chars(struct zs_port *zport)
 	tty_flip_buffer_push(&uport->state->port);
 }
 
-static void zs_raw_transmit_chars(struct zs_port *zport)
+static bool zs_raw_transmit_chars(struct zs_port *zport)
 {
 	struct tty_port *tport = &zport->port.state->port;
 	unsigned char ch;
+	bool wakeup;
+
+	/* A deferred console restart can race a pending TX interrupt. */
+	if (!(read_zsreg(zport, R0) & Tx_BUF_EMP))
+		return false;
 
 	/* XON/XOFF chars.  */
 	if (zport->port.x_char) {
 		write_zsdata(zport, zport->port.x_char);
 		zport->port.icount.tx++;
 		zport->port.x_char = 0;
-		return;
+		return false;
 	}
 
 	/* If nothing to do or stopped or hardware stopped.  */
 	if (uart_tx_stopped(&zport->port) ||
 			!uart_fifo_get(&zport->port, &ch)) {
 		zs_raw_stop_tx(zport);
-		return;
+		return false;
 	}
 
 	/* Send char.  */
 	write_zsdata(zport, ch);
 
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&zport->port);
+	wakeup = kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS;
 
 	/* Are we are done?  */
 	if (kfifo_is_empty(&tport->xmit_fifo))
 		zs_raw_stop_tx(zport);
+
+	return wakeup;
 }
 
 static void zs_transmit_chars(struct zs_port *zport)
 {
 	struct zs_scc *scc = zport->scc;
+	bool wakeup;
+
+	guard(uart_port_lock)(&zport->port);
 
 	spin_lock(&scc->zlock);
-	zs_raw_transmit_chars(zport);
+	wakeup = zs_raw_transmit_chars(zport);
 	spin_unlock(&scc->zlock);
+	if (wakeup)
+		uart_write_wakeup(&zport->port);
+}
+
+static void zs_tx_work(struct irq_work *work)
+{
+	struct zs_port *zport = container_of(work, struct zs_port, tx_work);
+	struct uart_port *uport = &zport->port;
+	bool wakeup = false;
+
+	guard(uart_port_lock_irqsave)(uport);
+
+	if (!uport->state || !uport->state->port.xmit_buf)
+		return;
+
+	scoped_guard(spinlock, &zport->scc->zlock) {
+		if (!zport->tx_stopped)
+			wakeup = zs_raw_transmit_chars(zport);
+	}
+	if (wakeup)
+		uart_write_wakeup(uport);
 }
 
 static void zs_status_handle(struct zs_port *zport, struct zs_port *zport_a)
 {
 	struct uart_port *uport = &zport->port;
 	struct zs_scc *scc = zport->scc;
-	unsigned int delta;
+	unsigned int delta, mctrl;
 	u8 status, brk;
 
 	spin_lock(&scc->zlock);
@@ -670,18 +703,19 @@ static void zs_status_handle(struct zs_port *zport, struct zs_port *zport_a)
 
 	if (zport != zport_a) {
 		delta = zs_raw_xor_mctrl(zport);
+		mctrl = zport->mctrl;
 		spin_unlock(&scc->zlock);
 
-		if (delta & TIOCM_CTS)
-			uart_handle_cts_change(uport,
-					       zport->mctrl & TIOCM_CTS);
-		if (delta & TIOCM_CAR)
-			uart_handle_dcd_change(uport,
-					       zport->mctrl & TIOCM_CAR);
-		if (delta & TIOCM_RNG)
-			uport->icount.rng++;
-		if (delta & TIOCM_DSR)
-			uport->icount.dsr++;
+		scoped_guard(uart_port_lock, uport) {
+			if (delta & TIOCM_CTS)
+				uart_handle_cts_change(uport, mctrl & TIOCM_CTS);
+			if (delta & TIOCM_CAR)
+				uart_handle_dcd_change(uport, mctrl & TIOCM_CAR);
+			if (delta & TIOCM_RNG)
+				uport->icount.rng++;
+			if (delta & TIOCM_DSR)
+				uport->icount.dsr++;
+		}
 
 		if (delta)
 			wake_up_interruptible(&uport->state->port.delta_msr_wait);
@@ -809,13 +843,20 @@ static void zs_shutdown(struct uart_port *uport)
 	unsigned long flags;
 	int irq_guard;
 
-	spin_lock_irqsave(&scc->zlock, flags);
+	uart_port_lock_irqsave(uport, &flags);
+	spin_lock(&scc->zlock);
+	zs_raw_stop_tx(zport);
+	zport->regs[1] &= ~TxINT_ENAB;
+	write_zsreg(zport, R1, zport->regs[1]);
 
 	zport->regs[3] &= ~RxENABLE;
 	write_zsreg(zport, R5, zport->regs[5]);
 	write_zsreg(zport, R3, zport->regs[3]);
 
-	spin_unlock_irqrestore(&scc->zlock, flags);
+	spin_unlock(&scc->zlock);
+	uart_port_unlock_irqrestore(uport, flags);
+	if (IS_ENABLED(CONFIG_SERIAL_ZS_CONSOLE))
+		irq_work_sync(&zport->tx_work);
 
 	irq_guard = atomic_add_return(-1, &scc->irq_guard);
 	if (!irq_guard)
@@ -1066,6 +1107,7 @@ static int __init zs_probe(struct platform_device *pdev)
 
 		zport->scc	= &zs_sccs[chip];
 		zport->clk_mode	= 16;
+		init_irq_work(&zport->tx_work, zs_tx_work);
 
 		uport->dev	= &pdev->dev;
 		uport->has_sysrq = IS_ENABLED(CONFIG_SERIAL_ZS_CONSOLE);
@@ -1098,8 +1140,11 @@ static void __exit zs_remove(struct platform_device *pdev)
 		struct zs_port *zport = &zs_sccs[chip].zport[side];
 		struct uart_port *uport = &zport->port;
 
-		if (uport->dev)
+		if (uport->dev) {
 			uart_remove_one_port(&zs_reg, uport);
+			if (IS_ENABLED(CONFIG_SERIAL_ZS_CONSOLE))
+				irq_work_sync(&zport->tx_work);
+		}
 	}
 }
 
@@ -1161,9 +1206,12 @@ static void zs_console_write(struct console *co, const char *s,
 		zport->regs[1] |= TxINT_ENAB;
 		write_zsreg(zport, R1, zport->regs[1]);
 
-		/* Resume any transmission as the TxIP bit won't be set.  */
+		/*
+		 * TxIP won't be set. Defer the restart: console output may be
+		 * called with the port lock held, and TX must acquire it first.
+		 */
 		if (!zport->tx_stopped)
-			zs_raw_transmit_chars(zport);
+			irq_work_queue(&zport->tx_work);
 	}
 	spin_unlock_irqrestore(&scc->zlock, flags);
 }
diff --git a/drivers/tty/serial/zs.h b/drivers/tty/serial/zs.h
index e0d3c189b33f..54937bb1b353 100644
--- a/drivers/tty/serial/zs.h
+++ b/drivers/tty/serial/zs.h
@@ -14,6 +14,8 @@
 
 #ifdef __KERNEL__
 
+#include <linux/irq_work.h>
+
 #define ZS_NUM_REGS 16
 
 /*
@@ -22,6 +24,7 @@
 struct zs_port {
 	struct zs_scc	*scc;			/* Containing SCC.  */
 	struct uart_port port;			/* Underlying UART.  */
+	struct irq_work tx_work;		/* Restart after console output. */
 
 	int		clk_mode;		/* May be 1, 16, 32, or 64.  */
 

-- 
2.53.0


