Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A391F606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 10:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZKoUrKN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgnBg049xz3blF;
	Fri, 04 Dec 2026 21:03:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::235"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796378618;
	cv=none; b=V7fGg+xLBHCEOQlyzMpiTAm17ytN3iCDyMh8VdR4pte/N+EkTz9f4Crm2Ws2Zj0d6/0L0Rh8Ep78IU4VUPGJHVw10bQdul1UF04SwsFZbKU09ZFSf0VnVcQSU2OntoVbJMiNmOBV5bGC32vrmMz7x3BOhXKq69DzaZFyKVO1b3j/wcjFKAad65btnqK17VBLW/OrtpSKApzDSZxxZg8C45tazWPJVeQZbKGBldcS817E4JSvj0SySBuW8DjH6VBQqgSNH5WSa4EdX9OLJaDR7+5K65cElh2lku6iWFScGs77nzFYRh9WC7rA5WQCblQi3MBt6J0Xz54VHCTINA8fMg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796378618; c=relaxed/relaxed;
	bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=a3XwRcxj33r+uxzuLYzERgY6C6R6wouef82z9nZTvMk2w1j/ePFM+rvl1oqyIK3p8i0YoZajTp0J6HFV24pU03Buj1vhYnt4uVDNFaeUBEcbusGJq+mZjsfFqn9nc9cQbRmFyvpiGYkXmHtrxIBvBpkj0194opXJlnBz3lpIg+8RKBRt2GcpgxYQhTDYzQ/MesF/AHAAbqHCpx5THNGjtgG3r+1Uxo4G8XiQVyF1icncTNjUO3CGc1tDwkQKIRBbvW67CJpBiSb9kIRbGDppYk0HaPP0o+86QPNgc2Xjm72BUcDcggPNqueedXWicDsbwIWml5orxqHUF2YYve94pA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZKoUrKN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::235; helo=mail-oi1-x235.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZKoUrKN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::235; helo=mail-oi1-x235.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oi1-x235.google.com (mail-oi1-x235.google.com [IPv6:2607:f8b0:4864:20::235])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgnBf0ltmz3bjg
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 21:03:37 +1100 (AEDT)
Received: by mail-oi1-x235.google.com with SMTP id 5614622812f47-4c5d8c7f326so341173b6e.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 02:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378615; x=1796983415; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
        b=oZKoUrKNLQSRb+LezayLxSMqlb5gjtW0lvnZrzr+h/bY4hp70Zm/v7dMM64nh7Tnz/
         fuFIqva4A1KHho5RhwFPkZxvt/psyJydpdwQpHclUVlQWTGDEH4s38tmlqs8qPV2R4MY
         YZAogV0tCwbVm5UlOEHP4CPip3oZ7qSJLo1jJ6R3z6ZbsFfXxLRn2nEgYL2DVruBJSBh
         TdVHIqn9dzn8TSuRtI+n+xscmYkl+8SotxligVNCsbTRtjggUkJGBFr0VkwFt8VVnZS5
         EYBFziQQig7syZVty4Kd+EDQKnzX8LiU9GWS9NtQ2836aLgLZgvmEnvM7akSo6gQ556g
         iUiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378615; x=1796983415;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRytX3F5tAzuXH2gsqH5nJKv4e1kapdlvBn371p6lp0=;
        b=cdlLKWanmBHUt7FYD0bPvMHPhzb9Bv+SmB7QDB7ZGGiWJCFDnn/SaF57kc3PsRU//i
         lTxPTGXQ3aovPgsp/nqSfFOHyQsD7WnTVdNE4Wf2S8jvvm2JGa6/ICg/DCMbKkuaN4FV
         mriG1AyCyqYN7Z540/UkpNhXHK4zFxB6U8GrP4IRYBAYNm7nYV61wvrC4fxvNkN5Ps4Q
         wzLS8RMC1PAxSr/fSmBteEjUof3cb1xAGsI1nkn3Fm4uYpJkRaPh9EXMBtasglUOg4uD
         ItoDak9exdu2j03podVX1uvsL60m/4VLnJrwZtLrXJXzSX8aX2uDaw9OeFoEyD7S1v1h
         QQsQ==
X-Forwarded-Encrypted: i=1; AL+hErGA/u26yzCHhwrjyg2pbs1iAYLiwgdYfu8pTAgqt2rXF7M0Jcd56MIo4bzJ4a2ppoih03oj3oQ4FFTMRNs=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9RokKgYHDpYGyXNhtp/u971c5QdSCRKkI40Dw/PhKOIppG8eYs
	IOH13KO8AZdy4Lpt6WAqSkhUE07RNgbdSUc7EljBcMcKg1eA8vW9Saj3
X-Gm-Gg: AZFdTZc2ofIlzly5eIRa4c3agu0TO8mKACJSXS9d8vlzTB1nP88i6+KKSXg4T15BuIt
	/CJbmZ2QT0xIEbLGOck9aokFJeEotxHOkwysaoihriIkrz166grfc0jfXFs1ZYmWcqHtKxEP7fy
	Cy/zdwPFVJYDwXZaPy/3e6GuQ33Ru57usmURvoixXBdSXEheD5laNxegXOFy68ftSvEAEeBFGT8
	UPMTGbo5v1j3oJvHLCtsPLlc+EHP9SCIhi2s1I4EkbbKDLgg/CTV3MzoZVPW7gXf8RsyctTjUCV
	JrfNzXWHwyiMJHJNpxnRLX/L7u4PcbjBcuFvimKhor/etnUtvbLi4OtawZNSugAGG+Va4JK2w6g
	blzDvwyTpc4Qh697HFPqtNzjlhhMlkW29PzqlhZIYEUA8MJaw3fWjJ1RKoatHQrSTBR4DkumJQU
	Xnd4ru1yAbPIOiAN1adrSnjhjR1zd6XZf0N8ity3KRA9JKRLurAdnp6R3m9SmE8a4je0wMyG1pU
	6VVJOfT47ly9m1LUYuOdl/p0pfkG+Z6QrN0mO0E+EXVRz5d3dm2E8Dfl3izkguSE3NQBqsgKoTU
	I20vrIHn312qCROi7QT+vqDb4L5cipY7MbFqiJVj9Rok31GT6waVW1++X8h/bzUJw6zIX69+siJ
	yFCIlRSUDnp/6Ug0cfR+nMBZy+DjzpzBVT1+tdc/Qx7QmWK55bF6cCph0993nFCJlaTd5MmeKNB
	+yaHk9hgNU7IO3f6FjR6iID8GBXbeFEms5KJNhMyjygyZ5OHkNxJqCOcE=
X-Received: by 2002:a05:6808:124e:b0:4f5:7723:4c9c with SMTP id 5614622812f47-57f207134b3mr1303912b6e.30.1796378615302;
        Fri, 04 Dec 2026 02:03:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f750f13sm1172320b6e.16.2026.12.04.02.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:03:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:03:17 -0700
Subject: [PATCH v14 8/8] serial: 8250: retain DMA resources when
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
Message-Id: <20261204-submit-serial-8250-dma-cancel-v1-v14-8-b691fec8097d@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
index 1d7c3c5b7564..0719fd4c3129 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -578,6 +578,51 @@ int serial8250_request_dma(struct uart_8250_port *p)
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
@@ -587,9 +632,9 @@ void serial8250_release_dma(struct uart_8250_port *p)
 
 	cancel_work_sync(&dma->tx_flush_work);
 	cancel_work_sync(&dma->rx_flush_work);
+	serial8250_terminate_dma(p);
 
 	/* Release RX resources */
-	dmaengine_terminate_sync(dma->rxchan);
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		dma->rx_running = 0;
 		dma->rx_terminating = false;
@@ -601,7 +646,6 @@ void serial8250_release_dma(struct uart_8250_port *p)
 	dma->rxchan = NULL;
 
 	/* Release TX resources */
-	dmaengine_terminate_sync(dma->txchan);
 	dma_unmap_single(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 			 UART_XMIT_SIZE, DMA_TO_DEVICE);
 	dma_release_channel(dma->txchan);

-- 
2.53.0


