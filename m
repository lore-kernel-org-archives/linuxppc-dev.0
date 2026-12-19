Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC7E606A32D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 04:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOBVvH4Z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrs8q2pLtz3c4P;
	Sat, 19 Dec 2026 15:33:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::33"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797654811;
	cv=none; b=A8XTR4EGgrkOISwQDNHXyuU2+QEOKqswZY0vrNxqV1I9JplhiHPoopH1anBNMRAgoF7jmol4qX0OSzUx0bN4yu4GIAjCHJ0rIa0HVEhTilWZJMA2AceOIUnhhRJyy+Itgi/Pxi72wUzLUicJ1cZofpE3p90YKoE8p4Y/oAlnVpRzRV8Wxf5Ny6om1Rk+fOga3QD7MUP7RvWtq0Q5gzKm/QqI26sN+jjdE1mmxJhrjrGSLCXFpH2ZF8aJxuZprEqPYEK3zrReqIfbIHmQZdueckOMwjq0azIbgUNLO+BxXW6Cx9mEL5Q76QwiH0vRxQaW9ozx8jWcbAzZBXUsG7vs6g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797654811; c=relaxed/relaxed;
	bh=zJN/p97znw3m6K6m+c5OVm8vaIBsKNOeOTgPbzOgrus=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=bRl7A7tIyJYnFJGX1MZBkCDhuE/9GGLxOs0OqspZk20QU5G4gRNpAY+RidDEm7YQxqOb5a8kvtHRVzgI2069r8J+1HWUT8mSTeppF+VwQFZo6PF/TBfPibyHrIll1Vezk/GMLUEa4pWbEm/3hLL1UNwhAqX0JJK/1XTACtS99SLNm5iK0PN7h4Dto7YX1jc2kIDoqoyonZrQby3wjMgfPMtArSXlhjf/DWIRPLB0iha9ax7RNtMUqr9xxoWw0TlA8XQjC8aH4jirK4hVWIJjO2yp5I/LjoqMzH4SCcrdU5SwsTKUop0udOFUsN/VVUEv/mShSGaiQaZll7jzSPUecQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOBVvH4Z; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOBVvH4Z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com [IPv6:2001:4860:4864:20::33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrs8p2NgSz3cVg
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 15:33:30 +1100 (AEDT)
Received: by mail-oa1-x33.google.com with SMTP id 586e51a60fabf-49429181ce9so1615636fac.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 20:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654808; x=1798259608; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJN/p97znw3m6K6m+c5OVm8vaIBsKNOeOTgPbzOgrus=;
        b=uOBVvH4ZAKAkl5VXedz4CPVPUba6tSc2qHJgLzIwj2nuuimHn7IIq8lvdo9mx3VpMT
         mJVhBM8W9SLk00UVgJsfGjQzwz7DWv4Om1CzIIM5qDE56KhnmHlEPeV5x9OpGKwlCm0Y
         RfJYA72T0RvFA77+pb2OBqsS80cT/BseJpJPFBhX9GGI72tf9ZAikPTszPPcXJROQG92
         7oPoU4G06PqWe8nTZf/jax+SM4nKz2QO3wgpBinkBt9Yaut6BgFcHvh5P6Y0v/sza80o
         3mle0+iPXgEJyyMlhms68GuldpNeO6HHxkScmkruxiKd6TFXteQvUX2K7+aXtyihf0Ha
         i51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654808; x=1798259608;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJN/p97znw3m6K6m+c5OVm8vaIBsKNOeOTgPbzOgrus=;
        b=iCugSqYxGlPK/yHOm+/aR/Tp0N0b2+FV4eIcQhwqUcR6Lj/l6hjt48eswZXcEjYF9E
         OVKlMhA+7tEyZKiIMk2/59ayMUXCGOZ0FVINetwFnWvTeqzSuqkyOt2bgk/npqrubu2U
         jtI3bf111/+8sYsAx3wCxmiYwfOtOHHMig4T3r8CI52HbIO8qPX30+mxAltIjBNe2/Iv
         TA3OczUzrY1UntaRAqti/0NWQE1wa8jRorrDhnbP7a/uhrQP2+/YQIyw/DEWLZBthn70
         tJJ2iwLS229McXre3AK0bQemK1RlTvMjc4w1f/PpvdYDWLJcjzjBHfwf0ls+preclB+B
         of8g==
X-Forwarded-Encrypted: i=1; AL+hErE1poEuGHwA+Mxhgx315eqm7JI4J54atz6+WoYwELKn5ljfTP3xdUygtZOlCy4KPw46trrAy4FgKrP8c+Y=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEQ2PYuZguGTKC7dIzq4+q2V31tDdYsEBEm8yxIVeC77S5btZkA
	fk8DlKvBTBPI3Ikb3lXx4sHS6hbj8ik7Ws1MBntf8IhqfdThHH98FivA
X-Gm-Gg: AZFdTZfdnfzkUzCTTH4dXPQdNQXpvfoGESdIKk8jwTnFrTInNGNSSLRQHTR9zy/T4O9
	1/IDGQ9itMj5XXIuz6p7rPKMqLbhWNF/heV4ysoloCg4p7/pgp5tCs7OFs5ywIl9y8SKwdpOLy2
	+nz8zchiAZaOBfDJUtkE2QH5kQEXOQKKG67MNgujI5at5cZyQPB+WbIdA7Y1BlhGU61W5TGzmWE
	M4/o5QpLprb5s2fzPSNa+VcPow1BS0hx1/PMr75N5YekRu89AdtnJ/rDWkHF5VdGr4ihhavo0sT
	1H0vqJVvJcJtWFrEXgo8YvOQgXByucxjOkZEqnvmVcdsH7g7F6l2zab17ATfhipqrZnRbGpM3ab
	sC7vS+SkVltsCov1Ouf9CAjuh/yU/V0BimxUpChC+XJtDRBBxqvgQIUmag/i+3b+Iy/jVHVEhdd
	s3xi9fzIRFhwvOsEkiUcyn84a3gd5U85BmbjERcqxKIjcGrpksK2QCF78dx71Rc22l0QH99vbxp
	LriYOWbmWZdks+5uYzzSrlKT7IC8XcFmGi1Mlee5kvLKWbT8SyDIOsp7+OfSgNVKXiDCldyE4AT
	EAtNqu+A6Dr1iZFgoq8WaIfGVNceRxRRR3uJevhr2MXynANCzh/uq+/8pAbhnokHt1t5gEMjCsJ
	WUlEnGW3x8KKxpe8AbqJU4hUaBtF4PAfN9H5/TPg5V/FvaxqDPE/o2df2upRqxGVsWjN7rnEQin
	QEQo9hbf70YjO7Z9krOk9omTydu18McqNRQYjcXmVXk4NnXQsLlQTIjTIhgqY26RZxCbv730v90
	EJj
X-Received: by 2002:a05:6870:3921:b0:4a9:5267:fd9f with SMTP id 586e51a60fabf-5121db21620mr517148fac.15.1797654808171;
        Fri, 18 Dec 2026 20:33:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:33:01 -0700
Subject: [PATCH v18 11/15] serial: core: restart pending output when the
 port becomes ready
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-11-02f62c3f636f@gmail.com>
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

A CTS change can restart TX while the driver is still starting or
after shutdown has begun. Conversely, if CTS rises after the runtime
resume callback has checked for work but before the PM core reports
the device active, the request can be left pending until another
event starts TX.

Publish port readiness and restart pending output under the port
lock. Remember a CTS restart across runtime resume even when the
driver owns the only outstanding data. Mark the port ready for TX
at the callback's locked check and clear that indication when the
device suspends. Check readiness again in the PM callbacks.

Allow writes into a retained FIFO during suspend, but wait for
startup before notifying writers or sending data. Check the wakeup
threshold on restart and after generic and OMAP TX DMA completion.
Assert the port-lock requirement at uart_write_wakeup(). Report no
room if the port reference is no longer available.

Restart a queued XON or XOFF even during a software stop. Discard
stale priority characters on failed activation and final close,
and clear TTY_IO_ERROR on a successful in-place restart so the
port accepts new flow-control characters.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c |   4 +-
 drivers/tty/serial/serial_base.h   |   7 +++
 drivers/tty/serial/serial_core.c   | 107 +++++++++++++++++++++++++++++--------
 drivers/tty/serial/serial_port.c   |  32 +++++------
 include/linux/serial_core.h        |  25 ++++++++-
 5 files changed, 133 insertions(+), 42 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index f7117d89206f..00cbccf0539e 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -15,7 +15,6 @@ void serial8250_tx_dma_callback(void *param)
 {
 	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
-	struct tty_port		*tport = &p->port.state->port;
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -29,8 +28,7 @@ void serial8250_tx_dma_callback(void *param)
 
 	uart_xmit_advance(&p->port, dma->tx_size);
 
-	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
-		uart_write_wakeup(&p->port);
+	uart_write_wakeup_if_needed(&p->port);
 
 	serial8250_tx_dma_restart(p, dma->tx_dma == serial8250_tx_dma);
 }
diff --git a/drivers/tty/serial/serial_base.h b/drivers/tty/serial/serial_base.h
index 0d50db5b660b..5972a32f3b1f 100644
--- a/drivers/tty/serial/serial_base.h
+++ b/drivers/tty/serial/serial_base.h
@@ -23,8 +23,15 @@ struct serial_port_device {
 	struct device dev;
 	struct uart_port *port;
 	unsigned int tx_enabled:1;
+	unsigned int tx_pm_ready:1;	/* resume inspected the queue under the port lock */
+	unsigned int tx_restart:1;	/* CTS resumed driver-owned output */
 };
 
+static inline bool uart_xmit_can_start(const struct uart_port *port)
+{
+	return port->state->xmit_ready;
+}
+
 int serial_base_ctrl_init(void);
 void serial_base_ctrl_exit(void);
 
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index a2f9e27ea4ac..c665ef07ba65 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -102,6 +102,12 @@ static inline struct uart_port *uart_port_check(struct uart_state *state)
 	return state->uart_port;
 }
 
+static bool uart_xmit_writable(const struct uart_state *state)
+{
+	/* Suspend retains the FIFO, including space already offered to N_TTY. */
+	return state->xmit_ready || tty_port_suspended(&state->port);
+}
+
 /**
  * uart_write_wakeup - schedule write processing
  * @port: port to be processed
@@ -116,15 +122,31 @@ static inline struct uart_port *uart_port_check(struct uart_state *state)
 void uart_write_wakeup(struct uart_port *port)
 {
 	struct uart_state *state = port->state;
+
+	lockdep_assert_held_once(&port->lock);
+
 	/*
 	 * This means you called this function _after_ the port was
 	 * closed.  No cookie for you.
 	 */
 	BUG_ON(!state);
+	if (!state->xmit_ready)
+		return;
 	tty_port_tty_wakeup(&state->port);
 }
 EXPORT_SYMBOL(uart_write_wakeup);
 
+static void uart_xmit_enable(struct uart_port *port)
+{
+	struct uart_state *state = port->state;
+
+	lockdep_assert_held_once(&port->lock);
+	if (state->xmit_ready)
+		return;
+	state->xmit_ready = true;
+	uart_write_wakeup_if_needed(port);
+}
+
 static void uart_stop(struct tty_struct *tty)
 {
 	struct uart_state *state = tty->driver_data;
@@ -142,6 +164,9 @@ static void uart_port_start_tx(struct uart_port *port)
 	struct serial_port_device *port_dev = port->port_dev;
 	int err;
 
+	if (!uart_xmit_can_start(port))
+		return;
+
 	/* Increment the runtime PM usage count for the active check below */
 	err = pm_runtime_get(&port_dev->dev);
 	if (err < 0 && err != -EINPROGRESS) {
@@ -154,8 +179,11 @@ static void uart_port_start_tx(struct uart_port *port)
 	 * enabled, serial_port_runtime_resume() calls start_tx() again
 	 * after enabling the device.
 	 */
-	if (!pm_runtime_enabled(port->dev) || pm_runtime_active(&port_dev->dev))
+	if (!pm_runtime_enabled(port->dev) || pm_runtime_active(&port_dev->dev) ||
+	    port_dev->tx_pm_ready) {
+		port_dev->tx_restart = false;
 		port->ops->start_tx(port);
+	}
 	pm_runtime_mark_last_busy(&port_dev->dev);
 	pm_runtime_put_autosuspend(&port_dev->dev);
 }
@@ -170,6 +198,24 @@ static void __uart_start(struct uart_state *state)
 	uart_port_start_tx(port);
 }
 
+static void uart_restart_tx(struct uart_state *state, bool cts)
+{
+	struct uart_port *port = state->uart_port;
+
+	if (!port || port->flags & UPF_DEAD || !uart_xmit_can_start(port))
+		return;
+
+	if (!port->x_char && uart_tx_stopped(port))
+		return;
+
+	/* A driver may have dequeued the whole FIFO before CTS dropped. */
+	if (cts)
+		port->port_dev->tx_restart = true;
+	else if (!port->x_char && kfifo_is_empty(&state->port.xmit_fifo))
+		return;
+	uart_port_start_tx(port);
+}
+
 static void uart_start(struct tty_struct *tty)
 {
 	struct uart_state *state = tty->driver_data;
@@ -177,7 +223,8 @@ static void uart_start(struct tty_struct *tty)
 	unsigned long flags;
 
 	port = uart_port_ref_lock(state, &flags);
-	__uart_start(state);
+	if (port)
+		__uart_start(state);
 	uart_port_unlock_deref(port, flags);
 }
 
@@ -244,7 +291,7 @@ static void uart_change_line_settings(struct tty_struct *tty, struct uart_state
 		if (!old_hw_stopped)
 			uport->ops->stop_tx(uport);
 		else
-			__uart_start(state);
+			uart_restart_tx(state, true);
 	}
 }
 
@@ -295,6 +342,8 @@ static void uart_free_xmit_buf(struct tty_port *port)
 	 * can end up in printk() recursion.
 	 */
 	uport = uart_port_ref_lock(state, &flags);
+	if (uport)
+		uport->x_char = 0;
 	xmit_buf = port->xmit_buf;
 	port->xmit_buf = NULL;
 	INIT_KFIFO(port->xmit_fifo);
@@ -382,6 +431,11 @@ static int uart_startup(struct tty_struct *tty, struct uart_state *state,
 	retval = uart_port_startup(tty, state, init_hw);
 	if (retval) {
 		set_bit(TTY_IO_ERROR, &tty->flags);
+		uport = uart_port_check(state);
+		if (uport) {
+			guard(uart_port_lock_irqsave)(uport);
+			uport->x_char = 0;
+		}
 		return retval;
 	}
 
@@ -391,6 +445,11 @@ static int uart_startup(struct tty_struct *tty, struct uart_state *state,
 		return -EIO;
 
 	serial_base_port_startup(uport);
+	scoped_guard(uart_port_lock_irq, uport) {
+		clear_bit(TTY_IO_ERROR, &tty->flags);
+		uart_xmit_enable(uport);
+		uart_restart_tx(state, false);
+	}
 
 	return 0;
 }
@@ -413,8 +472,11 @@ static void uart_shutdown(struct tty_struct *tty, struct uart_state *state)
 	if (tty)
 		set_bit(TTY_IO_ERROR, &tty->flags);
 
-	if (uport)
+	if (uport) {
+		scoped_guard(uart_port_lock_irq, uport)
+			state->xmit_ready = false;
 		serial_base_port_shutdown(uport);
+	}
 
 	if (tty_port_initialized(port)) {
 		tty_port_set_initialized(port, false);
@@ -621,12 +683,7 @@ static int uart_put_char(struct tty_struct *tty, u8 c)
 	int ret = 0;
 
 	port = uart_port_ref_lock(state, &flags);
-	if (!state->port.xmit_buf) {
-		uart_port_unlock_deref(port, flags);
-		return 0;
-	}
-
-	if (port)
+	if (port && state->port.xmit_buf && uart_xmit_writable(state))
 		ret = kfifo_put(&state->port.xmit_fifo, c);
 	uart_port_unlock_deref(port, flags);
 	return ret;
@@ -652,12 +709,12 @@ static ssize_t uart_write(struct tty_struct *tty, const u8 *buf, size_t count)
 		return -EL3HLT;
 
 	port = uart_port_ref_lock(state, &flags);
-	if (!state->port.xmit_buf) {
+	if (!port || !state->port.xmit_buf) {
 		uart_port_unlock_deref(port, flags);
 		return 0;
 	}
 
-	if (port)
+	if (uart_xmit_writable(state))
 		ret = kfifo_in(&state->port.xmit_fifo, buf, count);
 
 	__uart_start(state);
@@ -673,7 +730,7 @@ static unsigned int uart_write_room(struct tty_struct *tty)
 	unsigned int ret;
 
 	port = uart_port_ref_lock(state, &flags);
-	if (!state->port.xmit_buf)
+	if (!port || !state->port.xmit_buf || !uart_xmit_writable(state))
 		ret = 0;
 	else
 		ret = kfifo_avail(&state->port.xmit_fifo);
@@ -750,10 +807,14 @@ static void uart_send_xchar(struct tty_struct *tty, u8 ch)
 		port->ops->send_xchar(port, ch);
 	else {
 		guard(uart_port_lock_irqsave)(port);
-		port->x_char = ch;
-		/* It goes out even if the transmission is stopped */
-		if (ch && !(port->flags & UPF_DEAD))
-			uart_port_start_tx(port);
+		/* A failed restart must not leave a character for the next open. */
+		if (!tty_io_error(tty) && !test_bit(TTY_HUPPING, &tty->flags) &&
+		    !test_bit(TTY_HUPPED, &tty->flags)) {
+			port->x_char = ch;
+			/* It goes out even if the transmission is stopped */
+			if (ch && !(port->flags & UPF_DEAD))
+				uart_port_start_tx(port);
+		}
 	}
 	uart_port_deref(port);
 }
@@ -1868,8 +1929,10 @@ static void uart_tty_port_shutdown(struct tty_port *port)
 	if (WARN(!uport, "detached port still initialized!\n"))
 		return;
 
-	scoped_guard(uart_port_lock_irq, uport)
+	scoped_guard(uart_port_lock_irq, uport) {
+		state->xmit_ready = false;
 		uport->ops->stop_rx(uport);
+	}
 
 	serial_base_port_shutdown(uport);
 	uart_port_shutdown(port);
@@ -2514,9 +2577,10 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 		unsigned int mctrl;
 
 		tty_port_set_suspended(port, true);
-		tty_port_set_initialized(port, false);
 
 		scoped_guard(uart_port_lock_irq, uport) {
+			state->xmit_ready = false;
+			tty_port_set_initialized(port, false);
 			ops->stop_tx(uport);
 			if (!(uport->rs485.flags & SER_RS485_ENABLED))
 				ops->set_mctrl(uport, 0);
@@ -2630,8 +2694,9 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 					if (!(uport->rs485.flags & SER_RS485_ENABLED))
 						ops->set_mctrl(uport, uport->mctrl);
 					ops->start_tx(uport);
+					tty_port_set_initialized(port, true);
+					uart_xmit_enable(uport);
 				}
-				tty_port_set_initialized(port, true);
 			} else {
 				/*
 				 * Failed to resume - maybe hardware went away?
@@ -3681,7 +3746,7 @@ void uart_handle_cts_change(struct uart_port *uport, bool active)
 		if (uport->hw_stopped) {
 			if (active) {
 				uport->hw_stopped = false;
-				uport->ops->start_tx(uport);
+				uart_restart_tx(uport->state, true);
 				uart_write_wakeup(uport);
 			}
 		} else {
diff --git a/drivers/tty/serial/serial_port.c b/drivers/tty/serial/serial_port.c
index 7dd0dad3deae..f5d93d3f9917 100644
--- a/drivers/tty/serial/serial_port.c
+++ b/drivers/tty/serial/serial_port.c
@@ -26,8 +26,10 @@ static int __serial_port_busy(struct uart_port *port)
 	/* The GPIO update retries TX once the pins are safe. */
 	if (port->rs485_configuring)
 		return 0;
+	if (!uart_xmit_can_start(port))
+		return 0;
 	return port->x_char || (!uart_tx_stopped(port) &&
-		!kfifo_is_empty(&port->state->port.xmit_fifo));
+		(port->port_dev->tx_restart || !kfifo_is_empty(&port->state->port.xmit_fifo)));
 }
 
 static int serial_port_runtime_resume(struct device *dev)
@@ -43,10 +45,14 @@ static int serial_port_runtime_resume(struct device *dev)
 
 	/* Flush any pending TX for the port */
 	uart_port_lock_irqsave(port, &flags);
+	/* Cover the interval before the PM core publishes RPM_ACTIVE. */
+	port_dev->tx_pm_ready = true;
 	if (!port_dev->tx_enabled)
 		goto unlock;
-	if (__serial_port_busy(port))
+	if (__serial_port_busy(port)) {
+		port_dev->tx_restart = false;
 		port->ops->start_tx(port);
+	}
 
 unlock:
 	uart_port_unlock_irqrestore(port, flags);
@@ -67,22 +73,14 @@ static int serial_port_runtime_suspend(struct device *dev)
 	if (port->flags & UPF_DEAD)
 		return 0;
 
-	/*
-	 * Nothing to do on pm_runtime_force_suspend(), see
-	 * DEFINE_RUNTIME_DEV_PM_OPS.
-	 */
-	if (!pm_runtime_enabled(dev))
-		return 0;
-
 	uart_port_lock_irqsave(port, &flags);
-	if (!port_dev->tx_enabled) {
-		uart_port_unlock_irqrestore(port, flags);
-		return 0;
-	}
-
-	busy = __serial_port_busy(port);
-	if (busy)
+	/* Do not restart TX during pm_runtime_force_suspend(). */
+	busy = pm_runtime_enabled(dev) && port_dev->tx_enabled && __serial_port_busy(port);
+	port_dev->tx_pm_ready = busy;
+	if (busy) {
+		port_dev->tx_restart = false;
 		port->ops->start_tx(port);
+	}
 	uart_port_unlock_irqrestore(port, flags);
 
 	if (busy)
@@ -99,6 +97,8 @@ static void serial_base_port_set_tx(struct uart_port *port,
 
 	uart_port_lock_irqsave(port, &flags);
 	port_dev->tx_enabled = enabled;
+	if (!enabled)
+		port_dev->tx_restart = false;
 	uart_port_unlock_irqrestore(port, flags);
 }
 
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index c226914ab423..c11a1209d86c 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -208,8 +208,10 @@ struct gpio_desc;
  *	Flush any write buffers, reset any DMA state and stop any ongoing DMA
  *	transfers.
  *
- *	This will be called whenever the @port->state->xmit circular buffer is
- *	cleared.
+ *	This is called after the transmit FIFO has been cleared, with @port->lock
+ *	still held. Drivers cancelling a transfer asynchronously must provide
+ *	writable storage before returning, without overwriting data that DMA
+ *	can still access.
  *
  *	Locking: @port->lock taken.
  *	Interrupts: locally disabled.
@@ -837,6 +839,8 @@ enum uart_pm_state {
  */
 struct uart_state {
 	struct tty_port		port;
+	/* TX readiness; protected by the UART port lock. */
+	bool			xmit_ready;
 
 	enum uart_pm_state	pm_state;
 
@@ -913,6 +917,23 @@ struct uart_driver {
 
 void uart_write_wakeup(struct uart_port *port);
 
+/**
+ * uart_write_wakeup_if_needed - notify writers when queued output is low
+ * @port: port to be processed
+ *
+ * Keep one-shot write-wakeup notifications pending until fewer than
+ * %WAKEUP_CHARS remain in the transmit FIFO. This also applies to output
+ * retained across suspend and resume.
+ *
+ * Context: @port->lock held.
+ */
+static inline void uart_write_wakeup_if_needed(struct uart_port *port)
+{
+	if (kfifo_len(&port->state->port.xmit_fifo) < WAKEUP_CHARS)
+		uart_write_wakeup(port);
+}
+
+
 /**
  * enum UART_TX_FLAGS -- flags for uart_port_tx_flags()
  *

-- 
2.53.0


