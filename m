Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18666606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 10:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4vCAVNL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgnBV6Nxwz3bNr;
	Fri, 04 Dec 2026 21:03:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::22f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796378610;
	cv=none; b=JwAXacrjrThrsYrQprNfJGfB3RNzTCcbuIP6vRMgrDj9p/xPYQJZwwwY1+gmVaefxFMJ7Kfoi+AOKQQ5J5IqpHIksPh2VQlZgOh59kXW/u5FDxVI3/U1XLrJsQ4yCszl5YbLUVrp+4TdUpRgqf1krAz3H/ztb6qLKDsEnvssYe6z1ePC0KBqCpwqJRGvH4Ey/f3hvFZ5F5hg6FGCJNzImjU5P7gbuFE1UZQ8JkQ8N3lq6ioO1K5iJBbTSpiFQiEv0UJzo9v6lk6UtGbLzf6YxPPplhKHNLbyWNgCRR9Ws35Lo66iI+nixCQjcYA6XorVeMz3QFGGI9MXK7nc/kQQMA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796378610; c=relaxed/relaxed;
	bh=8JWDW9mst+xMefWJ5yU0vm48caQYfX+fUYS/IM/RK4U=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=Q5Y2l73w10L5z6FOnr5is5uQO8VQtSq3JX2QkSBVxIMxit2a31UJOQdr62a4qfrXyqS0hMRjNNa1kec6XDfHlHxuQoUqs3fgZNYtnpEw/ebrQOmQ8JE4YkmgWBL1I5eeF6/NTasxPKnVzTCJG8WqESJeR14FTZfxDIggmK7eZrXhwwrM/oOF/aPOMJw1wufaDGS7Py8RNfL/0D8eA3mW9w497uhjtoJO8UZ8oH/Fmsy/5nZUx4jPxuu2WhyWY2F23ePYPERoTcM101J2qTWCEhbdqqcFFeYRlBUVlb8QuTX5EQkStLdY4eaYrP1PDj7S4bA1i8f35BLi1rBHiH+Znw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4vCAVNL; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::22f; helo=mail-oi1-x22f.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4vCAVNL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::22f; helo=mail-oi1-x22f.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oi1-x22f.google.com (mail-oi1-x22f.google.com [IPv6:2607:f8b0:4864:20::22f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgnBT4hvZz30V6
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 21:03:29 +1100 (AEDT)
Received: by mail-oi1-x22f.google.com with SMTP id 5614622812f47-53ec92375d2so247239b6e.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 02:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378607; x=1796983407; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8JWDW9mst+xMefWJ5yU0vm48caQYfX+fUYS/IM/RK4U=;
        b=J4vCAVNL9waw7pcT+90TkJVY4ER11URR6a1gnnQGDdKUr3MgC0NxFYXfZKFiknHvXe
         GEYXwtZmquJCcWq/qmH0X+2EsuUeXlwdAibwQmkaiH9GEfCV8SCq/fMpg+V/cNv4g997
         ygONS++oEWm1DBeGpPxSJTEbZ14luwL2JbdeBvjjZ/GLMxsvVmLvdDCKRKJxo4RKLeQj
         lemIPRHRfPhY/ZkwdOAZW0CHBFFvK6ZTHGMc1adRC4dAuJFaeJ58JX2bkQ87FvXMwDA7
         1c2zgi3nSUxdEJGzXTmqCdkgooeMKufmJSWJVJKWnwQjzq6c9rCigfujvcWLLvJhU0+O
         nbZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378607; x=1796983407;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JWDW9mst+xMefWJ5yU0vm48caQYfX+fUYS/IM/RK4U=;
        b=L3/iCJfXo/T8hZtXlDTYLwPYbb3D57jDzpwEVYp6i0iKLePWbcsCineVpJ/TuYd/2a
         g528Lhvooq2JD+NcS783mvY2eiFEW15rWcbXECoEqTvPYL6xmOEhDCqnHV/ShLS/T1kZ
         MIfBKUo2htS80QBcnTNMkL97tM6YejmNlbrKp8IMyq75CyL3GQiIJsuh2USJTvIMjMIu
         O+2Lrg0UDIztxF4twaQVD19NX909ATyJxB9pa9DBiiW51HjHuwrTHtVYqI07YFR7utrv
         o93lZBGKrrAiai1ynzwCoOOXZe6bT0E9Ns0/iWy/UXS+KEHAGAPD1yrVHG4qta/zlrt9
         4rVQ==
X-Forwarded-Encrypted: i=1; AL+hErE4YR07+aZmqq9t57jreQQ2IVevC3fcSUNSOt+T3KQD5U7E3IgNlWD4gUYtfk2plqgW6bPfdGBemfA9CEs=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+6TL/rj4rQCtVdhmwWBPVWOgnGEUl5UUO/C1fYt2ydCCN+LRKC
	8fAowRxw/QHx1lMS9H6JH8oHDICkRxNyyyJ6lWSqYtv3uE/3TRuqEsR1
X-Gm-Gg: AZFdTZdgDLSnliBG4iekWGqBS5+ePEDHOaACPSTMoRBk0SNinbM0vdl90wVY25CYpvf
	X+ILfZS3FgfR5cfIO2/PaeIG0jja4W1gWexmJtE2ncLC0GUU3/X3UZ9syScyZR65uPW58W7JKBd
	nZrBvj2PgfMbIhtBw6gHUS/AEpJm7d5EmHNh/9OC0clu0mHZK1cLcpW32ihe65BfK3Bv2XrcQId
	kEdjaJe0JzrnWKFBTSIlMFVPazz/OUMXnXZVdU7Jctee7VvdwyHwdra398gXcZWkWIaGEDNgkpZ
	YL+CvxTRUYotFWY1qrGrvsaD8QAsyKcQyAGnD16Gg59wqot2V1+6XJQCLP+m/NjzSC4p45Yn2sR
	ZJ+LVTFBOguKxWDgCLWngkgd8AjqH19zA4u2BposmaQMU38floopDUvFEAfk3SgEo1JnLsHbc4N
	vTRchgi2fkdeH/qT+Vr9+UGeFPOdcTvKly3TRbWjlV3XrPBn4joNvAmPE9e11PL5/RqSpVLEPfT
	lkzGanUkcg/J7vzCmo1RDck5vKRXDMbp5OHCeTQ9azJEUs73WvLrccvnPQUtCztBADPnJd0I0JP
	4gvDrLBhf3yVWQfxSBDH8M+7XjigumjlullwePlEt+HHUaRk6lOCODS1rc1iCZ9+clIlBoPH8Ty
	rVFWr/CMHIUW1mM88tfBY3twvZz84yHKrY6KcWDy6qRDSdWYXoh31v4APtFt5Mfpk4+E8/9GTcj
	SRcZHmB2fG2O7xoQDQDTSaBQpPPFkJ9DtqZE+XrpLIr9z+1I5GOt6Cb6hs
X-Received: by 2002:a05:6808:4fe4:b0:573:2541:17fe with SMTP id 5614622812f47-57f20706156mr1530057b6e.25.1796378607229;
        Fri, 04 Dec 2026 02:03:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:13 -0700
Subject: [PATCH v14 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
 shutdown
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-4-b691fec8097d@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

disable_irq_nosync() masks the UART interrupt without waiting for a
running handler. That handler can have observed up->dma and continue
using it while shutdown releases the DMA channels and clears the pointer.
Synchronizing the IRQ later in serial core does not protect those accesses.

Publish the DMA shutdown gate under the port lock before the final RX
flush and interrupt masking. Have DMA IRQ handling check the same gate
under the lock, so a queued interrupt cannot restart receive processing
after the final flush.

Drain the UART IRQ outside the port lock before releasing DMA state.
The lock excludes competing RX processing during the flush, while
disable_irq() also waits for a handler that observed up->dma before
acquiring the lock.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 5e8a5aafdb6d..12a68f295b51 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -771,24 +771,24 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma) {
-		guard(uart_port_lock_irq)(port);
-		omap_8250_rx_dma_flush(up);
-	}
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
-		if (up->dma)
+		if (up->dma) {
 			up->dma->shutting_down = true;
+			omap_8250_rx_dma_flush(up);
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	/* An in-flight handler may still be using up->dma. */
+	disable_irq(port->irq);
+
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
@@ -1330,6 +1330,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	uart_port_lock(port);
 
+	if (up->dma->shutting_down) {
+		uart_port_unlock(port);
+		return IRQ_HANDLED;
+	}
+
 	status = serial_port_in(port, UART_LSR);
 
 	if ((iir & 0x3f) != UART_IIR_THRI) {

-- 
2.53.0


