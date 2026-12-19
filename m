Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FE3606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 04:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNunZGCw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrs8S1KCdz3c6q;
	Sat, 19 Dec 2026 15:33:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::30"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797654792;
	cv=none; b=bGr59dFRKqF72xcRTxLgA8K/Za1L9PwwgM6mlH16M4LGuS8MkOAbrMmt8Z4RANOohslV10ad6MmBWZnMs4BpBf5ohP2geWpJj4NmACtop6Ce/XB0/UuQnXv0pX/1WIbKIQWl8ygdOmePRg/h3F90Ei7SnRowMFmzLkueXZ06xRwJXP6ar3PuhcRVbELoC2vDvLhQzP6qOD/4nwNgu2SQZJtpkATNMPkDloZgc4YPYOM3CNu+und3oG9a8dGWTR/NrLkVDr5GR3edrAqn3EjlyxdvRc9Ne4cvstEGSI+00wSvoNW/Sb3ycTzWLh2I0fiGxPr+NUVaXNbDLS0Uui+VeA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797654792; c=relaxed/relaxed;
	bh=oFTiTt3khHe4gcG/V7bH5yTLNv0gQMUUVpIM40nJp34=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=btmrM/TQyKAtN12FpuB7IMDRUhCIoCDFmZSOZ1DrPZXrUVysxxzpDrmCIrmr4kS+CC/D4IFCWUp6OK/2+b2gKiIiUit9OR4hmJ1MtUd1/5xB6MclYVM0mXcdFB4wnLUppOR9je+6mRayp+zFpuwGqQu7WwQx9KgKww24JNSzd7JxJbtnuH5T4QloXG6DeTkFk/kiTBLvju/LzLCczEdaLH+Rjhz5Z5cE7IEedfXtPNqPevPNb4pON0jN2hkKi+uqv6llYFtVprlsJtEL/u1o2rz9OYD9a6k2A5o1QIZvno2sSFhGNRbjNT9whjX3J4ZIYD+hgFZUV5oEzsjks1lqEw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNunZGCw; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::30; helo=mail-oa1-x30.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNunZGCw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::30; helo=mail-oa1-x30.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x30.google.com (mail-oa1-x30.google.com [IPv6:2001:4860:4864:20::30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrs8R03Mbz3bX3
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 15:33:10 +1100 (AEDT)
Received: by mail-oa1-x30.google.com with SMTP id 586e51a60fabf-49429181ce9so1615538fac.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 20:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654788; x=1798259588; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oFTiTt3khHe4gcG/V7bH5yTLNv0gQMUUVpIM40nJp34=;
        b=FNunZGCwdQ0v+SScRFHKjWDdLuWEK2RL/gJxhf4Bn0oZrxKtMjWbPcu5Bg36pR1cdB
         Mv5CgwZjVsnkQqYce3weNRHkQYyp95ppVeREitKjYtECKMpZGUbBE6Xp9ZrmpPQZ29Tg
         PAT9xUqP4SM5miqWVh0ZohaWoZYI4Vfl1XWWKet5wxGiWNWTVdhKPl47aeWejfhj6tqP
         vhAk03+6uC8bNalSwOgDskpf5ZuCmTqsGwNSoy47AEgpuzvOeZVfyoC+ZX687Jwl8Yfh
         Z80nH7MSBmtTF22ema9jD7FmLRjZbalRMSBXi4FeDOSCF7wKe/sbzJXA+qunAmFHbHyQ
         ng6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654788; x=1798259588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oFTiTt3khHe4gcG/V7bH5yTLNv0gQMUUVpIM40nJp34=;
        b=IW9mbMpCphhO4H1MelqfyiFIzEyDcZuAQOH92rf8SGRWskXJ5cARAQPAEnlA1k2kpm
         NS5l9WOYsBAGyyhPkQAh6aYPg/SkkKssz8U85MJG/8Mvuj3hruwQzn5ekW9/Mcrsq5Jv
         Vc7lnNYbb1zV9X5qevcK12D9UReyd2NWf9pFuGMjnyEg5xcNkAwwp4dhyDMmFY7lf3IG
         r+Nmwlh9KMOVZPrFoZ9CXY51ZQKHfiMzKCEuusxtPHf64MzWZZhIf/8HOj3gOC+/8JDi
         9VEmEcRZM9uT9KigkP1rK7aRDPoeO68efgpllVtZgHUnOHMEOkFp4gDJno9VbXvHupiA
         pD+w==
X-Forwarded-Encrypted: i=1; AL+hErHtPLGin8AbX9B9bgTxoV1FikTAVgRSCCmU8Dm73XGLEJW+y2bk72tyHt8JTZAMSaf0OAZO+tfajDwz4Gg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFcHiBCWwVB739uzzOboOw/XCbkLfDv8s8QmMot6f43I/Pw6oRx
	/KlWJfiwzeFmHlapWISTLQULHmLcyvXhMzMXLcqVapit8Zop9MSQsJyF
X-Gm-Gg: AZFdTZcvlmAQO3Frqe9iTnHrFfYi8d0RRxEAVXSEUeBulSNvatltuXotS+L4UojXqGK
	mAd2jtF+HZxOc+SCbuakrPQRjTpWeXS/dRkpA7ORgkJQkBrI+QmGuXh4yULcujt28KvTgmOF8/S
	cNWWZUyDftUGMzubze7NB6ao3oL1hHuF8uHlabl84Q9PDlgKVpNbFDaq/3c3Smu8BC3XimKA41X
	8kXWE6MFjwj+FGIRZBE9V3X7uLllq9C0akQAoCfK7krLBkn/FoXVVuEp4n2qRwAV8kIru6Iz9S4
	C56CL3/hnrG2NRdkMtDRtuyt4FfpPG5mfNNQQeuyLfPB/J9oGgAsG00jMCamqNo/QkopnLc2rP7
	1+IJe/87raieM07HuBd71nzBpTA0ejYEbwmUPwrkcNZFHqFr/EIR/oGCKJ7GeJIJ75jRrWWKlZ3
	0XKxwqDA/H9oae2VHF1YxtNT25JGbTJ2kbFKF8+pLHOziOFQs65rzwy1E4iMqJBT1CppwGQY3RH
	cA4Qcv6gTI6SOaWe89keWLPFfIF0n1+Ue/nxfA7GoWlclNLYWxhvlsChGmZUuOHP5kt/j/6IIZW
	lashdZuMLzCzFKdVeXpZ+dc/wEUrvnMGRB7n5lRqXqKIYep81k/86Q/cM6MAr356fizPIB7HJzz
	813FbsiQ5kgtx/ex18Mb4Qhkaa+aWTRb8118UDsZWxqdnqilcvVoUKcYJg6BREypLwMoKr7G8sl
	FwsLb+4qOxS4sMmuOFNjg9GYCSHPTg0TUW3G+N8V4qQaA1k7F1iuAllXstA8cYLcQgnLZ+3TjWF
	CWQ
X-Received: by 2002:a05:6870:e18f:b0:464:574:5b1 with SMTP id 586e51a60fabf-51219cd3feamr479158fac.7.1797654788148;
        Fri, 18 Dec 2026 20:33:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:52 -0700
Subject: [PATCH v18 02/15] serial: 8250_mtk: keep the APDMA receive ring
 private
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-2-02f62c3f636f@gmail.com>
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

A UART receive interrupt can submit generic 8250 RX DMA while the
MediaTek driver already owns an APDMA ring descriptor. The generic
descriptor overwrites the private cookie and marks generic RX as
running. The next timeout or line status interrupt can then pause
and terminate APDMA under the UART spinlock, although this provider
waits for IRQ completion and may sleep.

Configure APDMA after startup acquires the channels. Enable TX on
its own until the first RX submission succeeds. Leave RX in PIO
mode during that interval and back off on repeated failures.

APDMA uses the address of the first TX descriptor as the base of its
ring. Keep the FIFO aligned at startup, including on resume where
the FIFO can still contain unsent data. Move those bytes to offset
zero in order instead of discarding them. Fall back to PIO if the
temporary buffer cannot be allocated.

On a failed rearm, keep the FIFO in DMA mode and mask receive
interrupts to avoid repeatedly servicing the same source. Track an
explicit stop_rx() separately from temporary masking. The line
status mask still includes DR after stop_rx(), so it cannot tell
a delayed retry whether to restart the receiver. Serialize submission,
retry and shutdown with completion and drain the retry before releasing
the channel.

APDMA reports a batch of bytes without status for each one. Applying
saved line status to the first byte can discard a good byte or
insert a spurious break. Account saved errors separately. Pass each
saved break to uart_handle_break() so that enabling UPF_SAK without
a termios change takes effect even while DMA is running. Gate UART
RX requests before switching to PIO when the input settings require
per-byte status.

An active ring can already contain older bytes even when the DMA
interrupt has not run. Drain the readable bytes under the port lock
after gating requests, before PIO reads the FIFO. Remember how much
of this descriptor has been delivered so a late callback or another
mode switch copies only new bytes. An idle descriptor may never
complete once requests are gated, so do not wait for its callback.

Fixes: 85b5c1dd0456 ("serial: 8250-mtk: add uart DMA support")
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  13 ++
 drivers/tty/serial/8250/8250_dma.c  |   1 +
 drivers/tty/serial/8250/8250_mtk.c  | 315 +++++++++++++++++++++++++++++-------
 drivers/tty/serial/8250/8250_port.c |  28 ++--
 include/linux/serial_8250.h         |   1 +
 5 files changed, 289 insertions(+), 69 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index c3fef712d42a..26de0a64ba78 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -17,6 +17,7 @@
 struct uart_8250_dma {
 	int (*tx_dma)(struct uart_8250_port *p);
 	int (*rx_dma)(struct uart_8250_port *p);
+	bool (*use_rx_pio)(struct uart_8250_port *p);
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
 
@@ -48,6 +49,8 @@ struct uart_8250_dma {
 	size_t			rx_size;
 	size_t			tx_size;
 
+	struct uart_8250_port	*port;
+
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
@@ -192,6 +195,16 @@ void serial8250_rpm_put(struct uart_8250_port *p);
 DEFINE_GUARD(serial8250_rpm, struct uart_8250_port *,
 	     serial8250_rpm_get(_T), serial8250_rpm_put(_T));
 
+/* Throttle, overrun backoff and half duplex only mask RX temporarily. */
+static inline void serial8250_mask_rx(struct uart_8250_port *up)
+{
+	lockdep_assert_held_once(&up->port.lock);
+
+	guard(serial8250_rpm)(up);
+	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
+	serial_out(up, UART_IER, up->ier);
+}
+
 static inline u32 serial_dl_read(struct uart_8250_port *up)
 {
 	return up->dl_read(up);
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index ec4e69e5104e..ea488e4cd3b7 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -311,6 +311,7 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	dma->port = p;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 3b6444f42221..3913fb11959e 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -17,6 +17,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_reg.h>
+#include <linux/slab.h>
 #include <linux/console.h>
 #include <linux/dma-mapping.h>
 #include <linux/tty.h>
@@ -65,6 +66,7 @@ enum dma_rx_status {
 	DMA_RX_START = 0,
 	DMA_RX_RUNNING = 1,
 	DMA_RX_SHUTDOWN = 2,
+	DMA_RX_PIO,
 };
 #endif
 
@@ -77,6 +79,10 @@ struct mtk8250_data {
 	struct uart_8250_dma	*dma;
 #ifdef CONFIG_SERIAL_8250_DMA
 	enum dma_rx_status	rx_status;
+	unsigned int		rx_delivered;
+	struct delayed_work	rx_retry;
+	unsigned long		rx_retry_delay;
+	u8			rx_masked;
 #endif
 	int			rx_wakeup_irq;
 };
@@ -91,122 +97,308 @@ enum {
 #ifdef CONFIG_SERIAL_8250_DMA
 static void mtk8250_rx_dma(struct uart_8250_port *up);
 
-static void mtk8250_dma_rx_complete(void *param)
+/* APDMA has no per-character status. Never tag an arbitrary ring byte. */
+static void mtk8250_rx_status(struct uart_8250_port *up)
+{
+	u16 status = up->lsr_saved_flags;
+
+	up->lsr_saved_flags &= ~UART_LSR_BRK_ERROR_BITS;
+	if (status & UART_LSR_BI) {
+		up->port.icount.brk++;
+		uart_handle_break(&up->port);
+	} else if (status & UART_LSR_PE) {
+		up->port.icount.parity++;
+	} else if (status & UART_LSR_FE) {
+		up->port.icount.frame++;
+	}
+	if (status & UART_LSR_OE)
+		up->port.icount.overrun++;
+}
+
+static void mtk8250_mask_rx_irq(struct uart_8250_port *up)
+{
+	struct mtk8250_data *data = up->port.private_data;
+
+	data->rx_masked |= up->ier & (UART_IER_RDI | UART_IER_RLSI);
+	up->ier &= ~data->rx_masked;
+	serial_out(up, UART_IER, serial_in(up, UART_IER) & ~data->rx_masked);
+}
+
+static void mtk8250_restore_rx_irq(struct uart_8250_port *up)
+{
+	struct mtk8250_data *data = up->port.private_data;
+
+	if (!data->rx_masked)
+		return;
+	if (!up->rx_stopped) {
+		up->ier |= data->rx_masked;
+		serial_out(up, UART_IER, serial_in(up, UART_IER) | data->rx_masked);
+	}
+	data->rx_masked = 0;
+}
+
+static void mtk8250_rx_drain(struct uart_8250_port *up)
 {
-	struct uart_8250_port *up = param;
 	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
 	struct tty_port *tty_port = &up->port.state->port;
 	struct dma_tx_state state;
-	int copied, total, cnt;
-	unsigned char *ptr;
-	unsigned long flags;
+	unsigned int copied, total, pending, cnt;
+	u8 *buf = dma->rx_buf;
 
-	if (data->rx_status == DMA_RX_SHUTDOWN)
-		return;
-
-	uart_port_lock_irqsave(&up->port, &flags);
+	lockdep_assert_held_once(&up->port.lock);
 
 	dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
+	if (state.residue > dma->rx_size)
+		return;
 	total = dma->rx_size - state.residue;
-	cnt = total;
-
-	if ((data->rx_pos + cnt) > dma->rx_size)
-		cnt = dma->rx_size - data->rx_pos;
-
-	ptr = (unsigned char *)(data->rx_pos + dma->rx_buf);
-	copied = tty_insert_flip_string(tty_port, ptr, cnt);
-	data->rx_pos += cnt;
 
-	if (total > cnt) {
-		ptr = (unsigned char *)(dma->rx_buf);
-		cnt = total - cnt;
-		copied += tty_insert_flip_string(tty_port, ptr, cnt);
-		data->rx_pos = cnt;
+	/* The same descriptor can span several PIO intervals. */
+	if (total <= data->rx_delivered)
+		return;
+	pending = total - data->rx_delivered;
+	data->rx_delivered = total;
+	if (up->port.ignore_status_mask & UART_LSR_DR) {
+		data->rx_pos = (data->rx_pos + pending) % MTK_UART_RX_SIZE;
+		return;
 	}
 
+	cnt = min_t(unsigned int, pending, MTK_UART_RX_SIZE - data->rx_pos);
+	copied = tty_insert_flip_string(tty_port, buf + data->rx_pos, cnt);
+	if (pending > cnt)
+		copied += tty_insert_flip_string(tty_port, buf, pending - cnt);
+	data->rx_pos = (data->rx_pos + pending) % MTK_UART_RX_SIZE;
 	up->port.icount.rx += copied;
 
 	tty_flip_buffer_push(tty_port);
+}
 
-	mtk8250_rx_dma(up);
+static void mtk8250_dma_rx_complete(void *param)
+{
+	struct uart_8250_port *up = param;
+	struct uart_8250_dma *dma = up->dma;
+	struct mtk8250_data *data = up->port.private_data;
+
+	guard(uart_port_lock_check_sysrq_irqsave)(&up->port);
 
-	uart_port_unlock_irqrestore(&up->port, flags);
+	if (data->rx_status == DMA_RX_SHUTDOWN)
+		return;
+	if (data->rx_status == DMA_RX_RUNNING)
+		mtk8250_rx_status(up);
+	mtk8250_rx_drain(up);
+	dma->rx_cookie = 0;
+	if (data->rx_status == DMA_RX_RUNNING)
+		mtk8250_rx_dma(up);
 }
 
 static void mtk8250_rx_dma(struct uart_8250_port *up)
 {
 	struct uart_8250_dma *dma = up->dma;
+	struct mtk8250_data *data = up->port.private_data;
 	struct dma_async_tx_descriptor	*desc;
 
+	if (up->rx_stopped)
+		return;
+
+	/* A PIO interval can leave a descriptor posted with requests off. */
+	if (dma->rx_cookie)
+		goto enable;
+
 	desc = dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
 					   dma->rx_size, DMA_DEV_TO_MEM,
 					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 	if (!desc) {
-		pr_err("failed to prepare rx slave single\n");
-		return;
+		dev_err_ratelimited(up->port.dev, "failed to prepare RX DMA\n");
+		goto retry;
 	}
 
 	dmaengine_desc_set_callback(desc, mtk8250_dma_rx_complete, NULL, up);
 
 	dma->rx_cookie = dmaengine_submit(desc);
+	if (dma_submit_error(dma->rx_cookie))
+		goto retry;
 
+	data->rx_delivered = 0;
 	dma_async_issue_pending(dma->rxchan);
+enable:
+	mtk8250_restore_rx_irq(up);
+	data->rx_retry_delay = 0;
+	if (data->rx_status == DMA_RX_START) {
+		serial_out(up, MTK_UART_DMA_EN,
+			   MTK_UART_DMA_EN_RX | MTK_UART_DMA_EN_TX);
+		data->rx_status = DMA_RX_RUNNING;
+	}
+	return;
+
+retry:
+	/* A stopped ring can leave a level interrupt asserted until rearm. */
+	if (data->rx_status == DMA_RX_RUNNING)
+		mtk8250_mask_rx_irq(up);
+	dma->rx_cookie = 0;
+	data->rx_retry_delay = min(data->rx_retry_delay ?
+		data->rx_retry_delay * 2 : msecs_to_jiffies(10), HZ);
+	mod_delayed_work(system_freezable_wq, &data->rx_retry,
+			 data->rx_retry_delay);
 }
 
-static void mtk8250_dma_enable(struct uart_8250_port *up)
+static void mtk8250_rx_retry(struct work_struct *work)
+{
+	struct mtk8250_data *data = container_of(to_delayed_work(work),
+						 struct mtk8250_data, rx_retry);
+	struct uart_8250_port *up = data->dma->port;
+
+	guard(uart_port_lock_irqsave)(&up->port);
+	if ((data->rx_status == DMA_RX_START || data->rx_status == DMA_RX_RUNNING) &&
+	    !up->dma->rx_cookie)
+		mtk8250_rx_dma(up);
+}
+
+static bool mtk8250_use_rx_pio(struct uart_8250_port *up)
 {
-	struct uart_8250_dma *dma = up->dma;
 	struct mtk8250_data *data = up->port.private_data;
-	int lcr = serial_in(up, UART_LCR);
 
-	if (data->rx_status != DMA_RX_START)
+	/* A failed rearm does not switch the UART to PIO. */
+	lockdep_assert_held_once(&up->port.lock);
+	if (up->rx_stopped)
+		return false;
+	if (data->rx_status == DMA_RX_RUNNING)
+		mtk8250_rx_status(up);
+
+	return data->rx_status == DMA_RX_START || data->rx_status == DMA_RX_PIO;
+}
+
+static bool mtk8250_needs_pio(struct uart_port *port, const struct ktermios *termios)
+{
+	return uart_console(port) || !(termios->c_cflag & CREAD) ||
+	       (termios->c_iflag & (IGNBRK | BRKINT | PARMRK | INPCK | IGNPAR));
+}
+
+static void mtk8250_rx_mode(struct uart_8250_port *up, bool pio)
+{
+	struct mtk8250_data *data = up->port.private_data;
+
+	lockdep_assert_held_once(&up->port.lock);
+	if (!up->dma || !up->dma->rxchan || data->rx_status == DMA_RX_SHUTDOWN)
 		return;
 
+	if (pio) {
+		if (data->rx_status == DMA_RX_RUNNING) {
+			/*
+			 * Gate requests before sampling the ring. Bytes can
+			 * precede the DMA IRQ and must precede any RBR reads.
+			 */
+			serial_out(up, MTK_UART_DMA_EN, MTK_UART_DMA_EN_TX);
+			serial_in(up, MTK_UART_DMA_EN);
+			mtk8250_rx_status(up);
+			if (up->dma->rx_cookie)
+				mtk8250_rx_drain(up);
+		}
+		data->rx_status = DMA_RX_PIO;
+		mtk8250_restore_rx_irq(up);
+	} else if (data->rx_status == DMA_RX_PIO) {
+		data->rx_status = DMA_RX_START;
+		mtk8250_rx_dma(up);
+	}
+}
+
+/*
+ * APDMA takes the first TX descriptor's address as the base of a full
+ * UART_XMIT_SIZE ring. On resume even an empty FIFO can have a nonzero
+ * output offset. Rebase it before mapping, preserving any unsent bytes.
+ */
+static int mtk8250_realign_tx(struct uart_port *port)
+{
+	struct tty_port *tport = &port->state->port;
+	u8 *buf;
+	unsigned int count;
+
+	scoped_guard(uart_port_lock_irqsave, port) {
+		if (kfifo_is_empty(&tport->xmit_fifo)) {
+			kfifo_reset(&tport->xmit_fifo);
+			return 0;
+		}
+	}
+
+	buf = kmalloc(UART_XMIT_SIZE, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	scoped_guard(uart_port_lock_irqsave, port) {
+		count = kfifo_out_peek(&tport->xmit_fifo, buf, UART_XMIT_SIZE);
+		kfifo_reset(&tport->xmit_fifo);
+		kfifo_in(&tport->xmit_fifo, buf, count);
+	}
+	kfree(buf);
+	return 0;
+}
+
+static int mtk8250_dma_enable(struct uart_8250_port *up)
+{
+	struct uart_8250_dma *dma = up->dma;
+	struct mtk8250_data *data = up->port.private_data;
+	int ret, lcr;
+
 	dma->rxconf.src_port_window_size	= dma->rx_size;
 	dma->rxconf.src_addr				= dma->rx_addr;
 
 	dma->txconf.dst_port_window_size	= UART_XMIT_SIZE;
 	dma->txconf.dst_addr				= dma->tx_addr;
 
+	ret = dmaengine_slave_config(dma->rxchan, &dma->rxconf);
+	if (ret)
+		return ret;
+	ret = dmaengine_slave_config(dma->txchan, &dma->txconf);
+	if (ret)
+		return ret;
+
+	guard(uart_port_lock_irqsave)(&up->port);
+	lcr = serial_in(up, UART_LCR);
 	serial_out(up, UART_FCR, UART_FCR_ENABLE_FIFO | UART_FCR_CLEAR_RCVR |
 		UART_FCR_CLEAR_XMIT);
-	serial_out(up, MTK_UART_DMA_EN,
-		   MTK_UART_DMA_EN_RX | MTK_UART_DMA_EN_TX);
 
 	serial_out(up, UART_LCR, UART_LCR_CONF_MODE_B);
 	serial_out(up, MTK_UART_EFR, UART_EFR_ECB);
 	serial_out(up, UART_LCR, lcr);
 
-	if (dmaengine_slave_config(dma->rxchan, &dma->rxconf) != 0)
-		pr_err("failed to configure rx dma channel\n");
-	if (dmaengine_slave_config(dma->txchan, &dma->txconf) != 0)
-		pr_err("failed to configure tx dma channel\n");
-
-	data->rx_status = DMA_RX_RUNNING;
+	/* A failed first RX submission leaves TX working and RX in PIO. */
+	serial_out(up, MTK_UART_DMA_EN, MTK_UART_DMA_EN_TX);
+	data->rx_retry_delay = 0;
 	data->rx_pos = 0;
-	mtk8250_rx_dma(up);
+	data->rx_masked = 0;
+	dma->rx_cookie = 0;
+	data->rx_status = DMA_RX_PIO;
+	return 0;
 }
 #endif
 
 static int mtk8250_startup(struct uart_port *port)
 {
+	int ret;
 #ifdef CONFIG_SERIAL_8250_DMA
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct mtk8250_data *data = port->private_data;
 
-	/* disable DMA for console */
-	if (uart_console(port))
-		up->dma = NULL;
-
 	if (up->dma) {
-		data->rx_status = DMA_RX_START;
-		kfifo_reset(&port->state->port.xmit_fifo);
+		/* A previous open may have left DMA requests enabled. */
+		serial_out(up, MTK_UART_DMA_EN, 0);
+		data->rx_status = DMA_RX_PIO;
+		/* As with channel allocation failure, keep the port usable in PIO. */
+		if (!uart_console(port) && mtk8250_realign_tx(port))
+			up->dma = NULL;
 	}
 #endif
 	memset(&port->icount, 0, sizeof(port->icount));
 
-	return serial8250_do_startup(port);
+	ret = serial8250_do_startup(port);
+#ifdef CONFIG_SERIAL_8250_DMA
+	/* Only startup acquires channels; console setup and polling do not. */
+	if (!ret && up->dma) {
+		ret = mtk8250_dma_enable(up);
+		if (ret)
+			serial8250_do_shutdown(port);
+	}
+#endif
+	return ret;
 }
 
 static void mtk8250_shutdown(struct uart_port *port)
@@ -216,8 +408,11 @@ static void mtk8250_shutdown(struct uart_port *port)
 	int irq = data->rx_wakeup_irq;
 
 #ifdef CONFIG_SERIAL_8250_DMA
-	if (up->dma)
-		data->rx_status = DMA_RX_SHUTDOWN;
+	if (data->dma) {
+		scoped_guard(uart_port_lock_irqsave, port)
+			data->rx_status = DMA_RX_SHUTDOWN;
+		cancel_delayed_work_sync(&data->rx_retry);
+	}
 #endif
 
 	serial8250_do_shutdown(port);
@@ -319,17 +514,6 @@ mtk8250_set_termios(struct uart_port *port, struct ktermios *termios,
 	unsigned long flags;
 	int mode;
 
-#ifdef CONFIG_SERIAL_8250_DMA
-	if (up->dma) {
-		if (uart_console(port)) {
-			devm_kfree(up->port.dev, up->dma);
-			up->dma = NULL;
-		} else {
-			mtk8250_dma_enable(up);
-		}
-	}
-#endif
-
 	/*
 	 * Store the requested baud rate before calling the generic 8250
 	 * set_termios method. Standard 8250 port expects bauds to be
@@ -341,6 +525,13 @@ mtk8250_set_termios(struct uart_port *port, struct ktermios *termios,
 	 */
 	baud = tty_termios_baud_rate(termios);
 
+#ifdef CONFIG_SERIAL_8250_DMA
+	/* Gate RX before installing masks that require byte-level status. */
+	if (mtk8250_needs_pio(port, termios)) {
+		guard(uart_port_lock_irqsave)(port);
+		mtk8250_rx_mode(up, true);
+	}
+#endif
 	serial8250_do_set_termios(port, termios, NULL);
 
 	tty_termios_encode_baud_rate(termios, baud, baud);
@@ -417,6 +608,10 @@ mtk8250_set_termios(struct uart_port *port, struct ktermios *termios,
 	else
 		mode = MTK_UART_FC_NONE;
 
+#ifdef CONFIG_SERIAL_8250_DMA
+	if (!mtk8250_needs_pio(port, termios))
+		mtk8250_rx_mode(up, false);
+#endif
 	mtk8250_set_flow_ctrl(up, mode);
 
 	if (uart_console(port))
@@ -507,6 +702,8 @@ static int mtk8250_probe_of(struct platform_device *pdev, struct uart_port *p,
 			return -ENOMEM;
 
 		data->dma->fn = mtk8250_dma_filter;
+		INIT_DELAYED_WORK(&data->rx_retry, mtk8250_rx_retry);
+		data->dma->use_rx_pio = mtk8250_use_rx_pio;
 		data->dma->rx_size = MTK_UART_RX_SIZE;
 		data->dma->rxconf.src_maxburst = MTK_UART_RX_TRIGGER;
 		data->dma->txconf.dst_maxburst = MTK_UART_TX_TRIGGER;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 5647ea54d585..625a5bbd155c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1273,13 +1273,8 @@ static void serial8250_stop_rx(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
-	/* Port locked to synchronize UART_IER access against the console. */
-	lockdep_assert_held_once(&port->lock);
-
-	guard(serial8250_rpm)(up);
-
-	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
-	serial_port_out(port, UART_IER, up->ier);
+	up->rx_stopped = true;
+	serial8250_mask_rx(up);
 }
 
 /**
@@ -1478,7 +1473,7 @@ void serial8250_em485_start_tx(struct uart_8250_port *up, bool toggle_ier)
 	unsigned char mcr = serial8250_in_MCR(up);
 
 	if (!(up->port.rs485.flags & SER_RS485_RX_DURING_TX) && toggle_ier)
-		serial8250_stop_rx(&up->port);
+		serial8250_mask_rx(up);
 
 	if (up->port.rs485.flags & SER_RS485_RTS_ON_SEND)
 		mcr |= UART_MCR_RTS;
@@ -1773,6 +1768,10 @@ EXPORT_SYMBOL_GPL(serial8250_modem_status);
 
 static bool handle_rx_dma(struct uart_8250_port *up, unsigned int iir)
 {
+	/* Private rings also own timeout and line status interrupts. */
+	if (up->dma->use_rx_pio)
+		return up->dma->use_rx_pio(up);
+
 	switch (iir & 0x3f) {
 	case UART_IIR_THRI:
 		/*
@@ -2416,9 +2415,18 @@ EXPORT_SYMBOL_GPL(serial8250_do_startup);
 
 static int serial8250_startup(struct uart_port *port)
 {
+	struct uart_8250_port *up = up_to_u8250p(port);
+	int ret;
+
 	if (port->startup)
-		return port->startup(port);
-	return serial8250_do_startup(port);
+		ret = port->startup(port);
+	else
+		ret = serial8250_do_startup(port);
+	if (!ret) {
+		guard(uart_port_lock_irqsave)(port);
+		up->rx_stopped = false;
+	}
+	return ret;
 }
 
 void serial8250_do_shutdown(struct uart_port *port)
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index d55bce4d4709..925657257825 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -133,6 +133,7 @@ struct uart_8250_port {
 	unsigned char		mcr;
 	unsigned char		cur_iotype;	/* Running I/O type */
 	unsigned int		rpm_tx_active;
+	bool			rx_stopped;	/* Preserve an explicit stop_rx() request */
 	unsigned char		canary;		/* non-zero during system sleep
 						 *   if no_console_suspend
 						 */

-- 
2.53.0


