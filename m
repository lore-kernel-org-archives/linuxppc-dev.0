Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC3D606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 21:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkGSYgNh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlmHk1ldMz2xjN;
	Fri, 11 Dec 2026 08:36:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796938610;
	cv=none; b=cfkMFbXJAvgVQettmtSNuCgidNnodK0B+XgOEV6DPE5nEJSSWZWcUrL+FdhAvc5VQMUXv8efTKrIXa/XiFgTCM66CNAYAxo8AUVcFcwA1g7V+CqQMyoQco6MAWZ+N1al3bHMfqN6Xquzq6Nty71S2x4WIXywlxM160h0tkEwudiVHf466Aa9nO+K5d/JyvXF9OFYYxv2LBdCgEl8tMJeEKfQaO11CyydOVDcExJgm5p2HYNjewUcIy8btCczR/Cd+Ic8HK3pUtc3E1EyvbSs2BPdmE64tcbLx5LJt/J7KDsD1v9vlyxH1498k9e9hsX5JVvOF6Zu8nydxJf0mmJP/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796938610; c=relaxed/relaxed;
	bh=nw9e4hHwVhnyhyZLM6SKdDaDG2omeQG2+SSukzHZygI=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=VAesKKJmk6mrxepbt907t3oI8mrzwhapTcrbOW1NdGvR/A4EElJ7KXSKxNhZUnEA1wBJrOC+5DeGVlFHbiLXl4NQBG/Z92Q9rvNihr2SRsOp/mgFxUKUUdyBpWH3pGMcZesuEpybuLik+WN7Ha42A/rkuzevBJnEsuZMrW+8ddPyvd5Rc5Q/yWsyauNgtVMSiPKrsacuJitc+92IbdXb0cy2m8f8T25RWSKKVcCwMZtMVJgRcUfoUgrZvQmy4inJvR+sAARmyJ9V6sbtR7cWL1P1p16ji3nhkAzVr24vifab5R9OBBtZTYgKziT2UKCsD/vQeDD1lohlghiXusFu/Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkGSYgNh; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkGSYgNh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com [IPv6:2607:f8b0:4864:20::c29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlmHf4Sj0z2xjP
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 08:36:46 +1100 (AEDT)
Received: by mail-oo1-xc29.google.com with SMTP id 006d021491bc7-70b875f6f13so81831eaf.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 13:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938604; x=1797543404; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nw9e4hHwVhnyhyZLM6SKdDaDG2omeQG2+SSukzHZygI=;
        b=jkGSYgNheUTbG4rOccQ1cyY4K4ZWg+hc9qXUlV86hNO3oazToJZl5Vi2wnDfL4/z30
         ZaRVq9FNu4NFNQApmyZtCOCmPN0ziKGaEZq6AF/PTQ6e1hOQHCwsjsXV9FLAPzQ2xlDD
         l/a85ZepgKpqEwYNsk0gGd5+QSxTVOyZxG8n5uXcYjmqs27xI5ia/zqXVjnZ+3TCgi+4
         36zDSkHlVS4T6nDnM8Enbogrlei36uf6qT9SnJfsPrWrTbYeTn82CWZRwzTf7lTSjRaK
         Yk9xU1PpQBzJrkS5kIQXxwlSHfYK865M4k6nsWF1UkLRCPdJ1qzy2rfwGZEXYRzQHrCb
         IoQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938604; x=1797543404;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nw9e4hHwVhnyhyZLM6SKdDaDG2omeQG2+SSukzHZygI=;
        b=UJUYWdYhUr8CfVcRwG5FQr1DidnPZmKNenH4LSapin5Te1qsU5sQweGpEfDQ/87bSK
         HPoMzjphLMr1LvIn/5dtzcPHtaqbRb4dfCn/qshZnUKIBR3jfFN/JWj5q87RCsBNNxkf
         rNX+lcHocMp92LhwSWolFaLEGv58ry8BioB4gtaTv0fP+yqTh1kmL1daB2d7ZZ8JV1x5
         woBCHxreXi7GQ8x0bZ3VyeafdjEYjd2YtLYmG0fFH4rTLYVn2g/e6m8f6q+IfDcfiwga
         Fs2n47eLxc2nH+V7aqMfT/kjsyWgQyL1lqMR6SHkv9ACbDrKUy27aLldpBxBEexNQrup
         sPYg==
X-Forwarded-Encrypted: i=1; AL+hErFHqdZJFXmSv/HVcXnrQwXrqgUc6tP9St6Xdza8+IQI8qJA0h3mp0nK633//ryse2aRPnT1j63/Jky9gmg=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+AvJ0E83nVD4LbY7+BvdFXqWGBZNuTntYsWHgGixcr0floUa4p
	fs0pTNigttgAdcmci1XwSFx4IyHnW/q/RwDAeO9fslIclAYvc1ly6O38
X-Gm-Gg: AZFdTZdflzu74r0CpnzlJ2mW83hIXJ7X7GGCtCRFYoc/Dd52vKEYet9Bgilt62Z87yO
	dH9mHkfhXeU+P5688Ioy+/VLd5D0y0/5cES7lwrqDrSCtqWdaNxYLlQym7hyQ6jiago4K2Jmw5o
	u9DaG60htds2px/TQGO9LHncpMj1qw/oW6Jk00hEZ7ZMqrhmjHaAFhOBeGCLic14UkvtbQLp5ce
	sHA/RS2qBlVqj7KJWbemgp3aE7xKIG1hs5dLtsGZ3QwrUO7dyPyX/URgXCS3670ZT5nGgNF1MZv
	8RTIVFDOdlMzNxoa5OAAl5MZIPqG3nR/vKs1PdzC2ZUiXyUpHgM11zg5UnBLYaZXbpVfvjMQZY5
	vGMPL1pfbibl2OToIY42oIrlEe+XrnnjK1qNp0PmrdECfAJg3UDRmQOdF7VqgCGu9XzRGrJut+8
	x1B6kzRQ/VCcdwpeN4G5KYWngf3laG6VRWY/hbZEPPjZOZiXzgn1CuFDTau2b/kRGHaKt5duSjF
	YllNuNoYEg1odmzHnshOHjoggInAgush6DhEMtkE5TFolOzbPb4Lmn9yhTp3tSZVZbPWv6OXPwO
	9c+UFEgP6wHJLJcZm1u1Mqa6aXfQCsz01Vpk4ffomt1VUQtwdPN0WCCBrzC5J6LYnZbPELik8qF
	+AWzTTeiZlB/I/eiRsgW2+d42G0BtTRZsRhZl+SG3eBP4jg9W/va5oaUfk2sZ9XW/V6JjVmkweD
	ufoZ0Lk5SEjuLPl2ac/KJrvqGMUVCovCQJn+SsK7DpucykJYYqEytrghFxWAjgnIuZmcHAzygzf
	JIY
X-Received: by 2002:a05:6820:1889:b0:71b:7a02:9597 with SMTP id 006d021491bc7-71c4cf62d7emr297355eaf.50.1796938604425;
        Thu, 10 Dec 2026 13:36:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:31 -0700
Subject: [PATCH v16 8/8] serial: 8250: retain DMA resources when
 termination fails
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
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-8-1c9fbfa68c5e@gmail.com>
References: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
In-Reply-To: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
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

serial8250_release_dma() ignores the return from dmaengine_terminate_sync()
before freeing the coherent RX buffer, unmapping the TX FIFO and releasing
the channels. If the provider fails to stop a channel, the DMAengine
wrapper returns the error without synchronizing its callbacks. Hardware
or a detached callback can then access the released storage and state.

Checking the error and returning early would not preserve their lifetime:
serial core frees the TX FIFO after the driver's shutdown callback returns,
and port removal can then release the callback context as well.

Require successful synchronous termination of both channels before
releasing any DMA resources. Retry failed channels after a sleep outside
the port lock, leaving channels that have already stopped and drained
alone. Keep the shutdown gate and storage reservation in place throughout
the retries.

Start retries with a 1 ms sleep and double it up to one second. This
makes short-lived failures responsive while bounding sustained retry
activity; neither delay is a hardware timeout. Report the initial failure
and ongoing failures with the elapsed time and current RX/TX error codes.
Track the five-second progress-report interval separately for each
teardown, so failures on different ports are reported independently.
Report recovery once both channels have stopped and drained.

A channel that never stops can block close, hangup or system suspend. If
this happens during unregister, the caller also holds the serial port
registration mutex, so unrelated UART registrations can block. Returning
after a timeout would let the caller free the TX FIFO, power down the UART
or reuse the port before DMA and its callbacks are finished.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 48 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 768193845734..bad7a0a3e5c7 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -577,6 +577,51 @@ int serial8250_request_dma(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_request_dma);
 
+static void serial8250_terminate_dma(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+	unsigned int delay_us = 1 * USEC_PER_MSEC;
+	ktime_t start = 0, last_report = 0;
+	bool first = true;
+	int rx_ret = 0, tx_ret = 0;
+
+	/*
+	 * Shutdown cannot return while DMA owns storage or callback state:
+	 * close can free the TX FIFO and removal can release port-private data.
+	 * Retry outside the port lock. A permanent failure can block system
+	 * suspend or, during unregister, other serial port registrations.
+	 */
+	do {
+		if (first || rx_ret)
+			rx_ret = dmaengine_terminate_sync(dma->rxchan);
+		if (first || tx_ret)
+			tx_ret = dmaengine_terminate_sync(dma->txchan);
+		if (rx_ret || tx_ret) {
+			ktime_t now = ktime_get();
+
+			if (first) {
+				start = now;
+				last_report = now;
+				first = false;
+				dev_err(p->port.dev,
+					"DMA termination failed: RX %d, TX %d; teardown blocked\n",
+					rx_ret, tx_ret);
+			} else if (ktime_ms_delta(now, last_report) >= 5 * MSEC_PER_SEC) {
+				dev_err(p->port.dev,
+					"DMA termination still failing after %lld ms: RX %d, TX %d\n",
+					ktime_ms_delta(now, start), rx_ret, tx_ret);
+				last_report = now;
+			}
+			fsleep(delay_us);
+			/* Retry promptly at first, then limit sustained retry activity. */
+			delay_us = min(delay_us * 2, 1 * USEC_PER_SEC);
+		}
+	} while (rx_ret || tx_ret);
+	if (!first)
+		dev_info(p->port.dev, "DMA termination recovered after %lld ms\n",
+			 ktime_ms_delta(ktime_get(), start));
+}
+
 void serial8250_release_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
@@ -586,9 +631,9 @@ void serial8250_release_dma(struct uart_8250_port *p)
 
 	cancel_work_sync(&dma->tx_flush_work);
 	cancel_work_sync(&dma->rx_flush_work);
+	serial8250_terminate_dma(p);
 
 	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		dma->rx_running = 0;
 		dma->rx_terminating = false;
@@ -600,7 +645,6 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	dma->rxchan = NULL;
 
 	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);

-- 
2.53.0


