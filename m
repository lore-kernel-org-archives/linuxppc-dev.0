Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0729606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 20:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKbrvzU0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjvKB1xcjz3064;
	Tue, 08 Dec 2026 07:46:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796676398;
	cv=none; b=lO/bMUHUHzEgqaEX3pnlsJ8c8C2CTb2Qh42Ug5gNMlnLXqZpnlDvdk0E8ig+h9H94v556Klw+H+5iiz/WniqGvyWfo6tAket4IyNk1nptUwUujTC663SQSFADMo412Dayy417LaF+Bk0krITZa0v3LaT1SToqb3887XR+G7B4e5pzJTRqrOH3p/Ug3xv21zbsps7BnKs8VL/1xahaMD79pyUHIXfgY4A+dmIITtR3Jk6pw5pkxA3kCtAgMKXGepHxEB81yNRt41RLBFf03fXPflpIA/ADqgXiClB9uGeHVpFWSeVruRmlYKWkKuBthJA8XUunQrffY9OAchN8xlAXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796676398; c=relaxed/relaxed;
	bh=sLNs+GTGaCJ5FKzlZo2JLkR8rGNjbvSXbyP5lTJePk0=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=AZyi3WwL7FZ3a40Sp4gu/EiAfH/bK55vSpgHvrGwDwi3fZOjA8HZpuXRZIWAekieeSkgGSPRmahTMnoWYX4bfeVgytM/B0xZfcRm2XSYEZxAiJ/sBnqKxUMBYAiz3VnLm+nmhWDbIHyOQoiqaH9GvvTRbhYn8R8+7mDaizDSDbx6FPgyD1x1OX15WsY75K/AMXmOq02O+eq5VrHPEGaxRm6bppdLhXVj5nb6tNdZf1+RNlVxU8eY0ottq6/EhloZu/HDYWVHh05v0r5vV+fkOpDxfxSLCQVc34L8ijRChWhjZbiV2cDj7kzeUzcFYQNPNg/9vYiW/A6SUcXs7L6H9g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKbrvzU0; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKbrvzU0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com [IPv6:2607:f8b0:4864:20::334])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjvK63hWHz2yjm
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 07:46:34 +1100 (AEDT)
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-86408192288so201986a34.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 12:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676391; x=1797281191; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLNs+GTGaCJ5FKzlZo2JLkR8rGNjbvSXbyP5lTJePk0=;
        b=ZKbrvzU0iZWEKqUXxkhbCoalVgwJG4xnfGtITdCXEF/NkaMs3NrEODhkqtn2OZuEka
         INlRzHOxqbfrDdwOYgjJGF2dMv7I8L9szFAsLWvBWEyUzorKe+j2aZFSGO13w0i52Ys2
         fDKNX3aB5zDcxMgKmMkX4hW3BzYuoq/jna+WqbUfIhuCCP+jlmbMWjOI+JuogNmBVxmq
         F+vXhlMfBPIKoRtJtuNnv6tvAAYfxYzQuSZI/V9w3TxrUe7A0kpys4QW2cl7YnMDcpjB
         JSUHqbL0dDM4QWU78eMhjicolpJT5E8CMSAtTJ0niSSAYBS9/hx1I8v6oLaLDrGA0EyF
         nS4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676391; x=1797281191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sLNs+GTGaCJ5FKzlZo2JLkR8rGNjbvSXbyP5lTJePk0=;
        b=KrRn/BPRcLRXNoUTyYd2+xakGpZuK7HphPlGxPyeKaG1L6tRdQnwrtFFrhNrKBPR2P
         E2wORLyp3dw7qny8YIGR859s7sxuBMXstvZ8c+XRoETgiFJXXRoGIcOUreKMfJHQ6gc2
         opNpawwq7hUr9GKojNn5hfFgo4zG5ejO07vb2002WgEgN6MCgVeDKSZXz+723cQCfN16
         RSwSk4CrMDKA1ScVrvcGlt/eGEk8WlNVgSIqaW3vln1fK2IuAbVa+hMa440oszR+9gdS
         96wnmPqn88UM1Rl2KG024sUQgNsy9zHtnxJ2SkCfE3gDvm//M+731MckmPL2zYV1cvh8
         fg2Q==
X-Forwarded-Encrypted: i=1; AL+hErGg/tSCyxivHCGSo+/4aIUmE3j89UOdYiGQePeL2/ydbHj/2vSbk5A6Us8QyYSiYs4zZqtRwj5phF1TLzY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8YaEUDpCUDPFExYJzgEZPyc89KC5MdL2NUKwVIIe6M2FzxXv4I
	a1qeSH4Ld3o4UPODDFe2sLnXZ/k5BInVO2R8q0uTtBcpYVtCEBxAViAd
X-Gm-Gg: AZFdTZdSt5N5RLlhkPhPQdC2GjIQA7IVCaMXp3Lu/ZUW/0KDrUkCqjsgY4/vsMLqyOG
	XKjzPqPk6GUrwr7Gfzd+RH7qADcoupGtfokWRTPpX6ZfwhGQ7fnH+DnxywtHi5t3m2xGNQDTrTM
	gley08iC6NZBUlb02JstqDcN62qYmFRsln/zMUoD2FaICOMqZN9XfnG4QdTLfOq2Hcg9MQeBb5b
	I/NGwKJwystgVTqj1tUgVP9H5FTU6juhiRpDh1/z5EkmZiHkaJrQkjlLqbeFkVY4XSfOpyNoquK
	YNlbP340aD+W1VR32e9hr4L+xCzmisqfY+H2Z7IMpVdfqtAAwYW0Dowz1Q63qwkOYc5+rhS2iRU
	Pr3PwtKMf7lETv/B/R+HkD9KtJVCUzp1mxLKL8wdtVCQuPu7//NruycCrjVIqh1mbLismKKBE2m
	dUUs0p4BLTZgWX4/b3xfsBOkoImZVR4ahpmVrvCvaFe4DEX47kPJ+ffFjzwoTHQ9hOTVBja6x+r
	pR76f5CNublF+HQT+zUDgazE8nhe4KKMgiM/QIn6Nv9tFWwWpZGY2Wovd95O1XQSEPllSe0PYtB
	EkoCNf5Z4UMukBvMg7HqIukfxgYgFNmvUCymFSsa0Updq53I/Ic0+QONC6hiOXBp2B7F4q3Zy59
	IqcWBH+mFJNWkdVC1NDG71pF2m5OHTlOXqOEUYfBE9WG8Q1ganHWPWHft/kFofBF6RSVWeVHeTR
	wn85NNUiRj8PEUvAxWPdY6alLlceIXKzRF0DO5sGVgCsoG8qRXwJNMkw==
X-Received: by 2002:a05:6830:44a0:b0:862:a9cc:75cb with SMTP id 46e09a7af769-8642a2f19f1mr576180a34.34.1796676391551;
        Mon, 07 Dec 2026 12:46:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12553573a34.6.2026.12.07.12.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:46:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 13:46:17 -0700
Subject: [PATCH v15 8/8] serial: 8250: retain DMA resources when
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
Message-Id: <20261207-submit-serial-8250-dma-cancel-v1-v15-8-89aa2d4c614c@gmail.com>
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

A permanently failed DMA engine blocks close or removal. This deliberately
retains the buffers, mappings, channels and callback context until the
provider can establish that they are no longer in use.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 48 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 768193845734..fad00d510652 100644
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
+	 * serial core frees the TX FIFO afterwards, and removal frees the port.
+	 * Retain both channels and retry outside the port lock. A permanently
+	 * failed DMA engine therefore prevents teardown from completing.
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


