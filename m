Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9642D606A32F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 20:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kLsxoymO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjvK26xGNz2yf5;
	Tue, 08 Dec 2026 07:46:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796676390;
	cv=none; b=IivoixWfKzfVHa/PSY5vtoR4MzfYVWtCEF1APSeVeriKxl0vpGtqHL8NQi5+3iNxZ9f9GSxlm9oSA9FHCD7e72NboL2EAtRRG5J1lF9JkQnS+aSvRuZ5bX2VEEGDRPi7ZTex6IS+RlCaGfxfhhWNQI4EpnvsAXm+16m68nFjvhdfajxxQZMa2zOrlJhO92PEZdsvoQYM9z+s/IjpDX0SdZyJjwaO05Mh8DuhJnjIzM+N6vOgMHvhF2g7K9GCSpCGqko3JnoEeB6ZoOre1MeguS9ZAUILaUDBMwlYiAVVJBoaxa8peSXsOycVRhXtpZVIwXyUaE2K3QCMHDewWX8O0g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796676390; c=relaxed/relaxed;
	bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=W7E6M2Udrol1Do6KJOIredPpdv0otFJ5pM54L/jRyEbODYPXAlk70ky9QpSaxEz3hjRnjVobuNaJTNXwr31vmqrX3hDgXlboVngaf3t7W7lQA8JkGC3ZokA6fAdWJJo0fATi0ru/o1m4WFI6GYhCbwcRB/yagWWkSJRL/igClZJw04htxrRJ3znRjCQ6jdSY5oIfgWj2skDUHUPeXiU4zvpX6ZJWE/HpXBDD5294MIVzJWoF82ymCoB5h0/WxbpiIorrtu0RgL/3kO8lvpRdbf51YM5NcsBRG8ROC7DHgaiaMf+GN3mtYYPSIXWH7DKPmW+No4dD7hUo5Aqh06oJTw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kLsxoymO; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kLsxoymO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com [IPv6:2607:f8b0:4864:20::330])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjvK06fsYz2ySJ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 07:46:28 +1100 (AEDT)
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-8470d7d430fso1899047a34.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 12:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676386; x=1797281186; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
        b=kLsxoymOqahu8l6tQc9qa8ZgYTTW/Q4oGitzud+dulAyjhatewyG5BzJL3b35n+/6E
         uQ4YokhLZC5VfpCkyK5ixC2PG+Lh4bq752uug7Ley8nsd7JC5k1SGcs7K1QEjg+XN7S0
         Ob3VEuSQK4uzQc8B6NTDNoNnkNraePh98z8PT9JParsXDnFXDUGkQtJlZvE3lBcYQuTF
         bj1P5+O6G+dtObjCG3zxBbV0/KlEjDYYEsW3rovCC7zNSGYcJEnNVI530mTR6H9zcDxC
         K7DpBEFxx0qZWX66+jtSvk6JB/zQazuAdZszrQKFt/UCfi7zhQXiH2qkJoupTvDag2Vx
         6SWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676386; x=1797281186;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5v+n5cnT280AElpwf9hIgZ3wkHwnkgTuIk2M6GDAgas=;
        b=jPv68l/5VMPAgBN49onOLE1GVrHOgU/znC+XLisE3hk2z5V+PtczzJjI1mmtW/lNzf
         kUkw5Fp254/5DovvUgDE5nfGpALkU1CLGSaRHtrC4pylsaR58pi6++/yNnhW9VAJs5Ny
         JSlQZeD7xKqLm6RAW8y3kF+3HB9bAocIi1VJt8Hx7lKVQAcuGP8NzX20XcOXDJ7o9fgx
         a1byfeFoZIrXt08jAydysBHPaWetQ3SR8gOheqwoPAuHjkq6ITMPaNnXs5LzT+uzDSqP
         ht3jLaGP9ONcB2l17ZykiSLVPFEf4bVCHWJvI/nu9IdGKdZqPkcdqMIQUb7ouEsZWxjY
         t9/w==
X-Forwarded-Encrypted: i=1; AL+hErH+dGEZQTkEC6DmUangh3deRVmzV510q9vJfAkaOoJFQCM67HVyrU+NPsnrWIqKneH/B57J/RWhSQbC+5c=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+TO6Cb0orDQiU4OR5eQDu5BWZkWOrA4Vgw2KQYNsqwM5GWICc1
	kXito2YRoJxgVh+tJCvXllWuDiC/xjwA0w0YJ9gvGJPjxi7UM4kvTXSl
X-Gm-Gg: AZFdTZdBN3PBSveA3VQgYbKXTjwt+eHgGUt/cgHO96xMoaEsSrJcUShm9i0HZIH3m1b
	OW8osqjW0wCYrUZ/GBkh1Y1fG/RNWjhAoOHPRRR9F8bWrvLCGW7RgfXUQt1cm9/IiHVNYueRY+a
	tFCm2WWog5vf1tIADJegyZi+R7Zt9J9iP3Q+b6QjXvs5TpkJrcqQHdfzc2WhfzqrfeAg0/WADGM
	B3sqphHBm2Kf62Gp5OBaBqpYuJLRFVSLe38mUyamoPsMxBbghOJ5z8uHdC+E1f+JrZJ8NzBnEkN
	IFwJ7SaOUfdrOfCAXLHcBw4p7967iZLm88aBwL6BT6PE5xrxGVBZnsuVRn43qPkBH303ww1ipDP
	Qu+ojN7Zt7EJVN8Ly4nV7QCGuLWqvt1j8t0mnWT2Ozte5TCPAPWu3wzlEjPGNekOTOBRaYW9Pao
	pHW/W9Bw5Ff5w/kxLElAmOY03hDnnfn2YbJ5FBQI3UHR4v+Ac6nn7TU1teHoxXB2LSMu6FC0MAV
	QW035odtNeOCJsPbqqpAdXOODpCHTVpMkz0VWDqYwA4K8zfiCgKPhJ3vq2exYNt74vX0gOFXRsj
	9+OYhVce+PoNB+cRhCc+rRadxTht9QqqZtxy3s097NgXD61a0LhSwAZT78VEXN5dAP0LbJ/VZR2
	MaBeMbZaNwPjokhLpbnKaBkscl/X1qhdvn0TuhfTRLQBU9cf3ETW98eetMnYb1v1sKv0adwzu1T
	ngjI8MhakKxMR3MDuc1yOG65T2sxiqZXAav1g8/JOVYGRJiv51gKjdnQ==
X-Received: by 2002:a05:6830:918:b0:829:8a9b:de79 with SMTP id 46e09a7af769-863f8911452mr13494726a34.4.1796676385877;
        Mon, 07 Dec 2026 12:46:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:13 -0700
Subject: [PATCH v15 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-4-89aa2d4c614c@gmail.com>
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
index cb4b95bf7113..66f277eeb438 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -770,24 +770,24 @@ static void omap_8250_shutdown(struct uart_port *port)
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
@@ -1314,6 +1314,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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


