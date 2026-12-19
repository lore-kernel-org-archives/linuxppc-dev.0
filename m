Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29376606A332
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 04:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIecooiQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrs8b0yWkz3cJD;
	Sat, 19 Dec 2026 15:33:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::30"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797654799;
	cv=none; b=Y8QaQm9FTA6qMbqOg8anIiUqRMNUSiBSU1ikQJ2dX0OYOpCiM/GrSVV5n2OW5Px+uIM+sZ/WIswTh4Bmyz+GuyioWtRf5SxApehUXvt1FtZHLALxOoGC9hp0A2FC13iegYHiSm2OfQPwivrZOeus2M4Djo23yBSQ17ED/lqTWZQqL4Nwh5dPi7fKGlEWHv+Yy6KGgsBe/WAQWZbecjAMK1aTNN9YMzrrWV0VLHQtnNnx5/TTlDV2GENUbosvsHQg5yD4xe1jgxQnAcMFbofPaRDa4YI3fZmUqZUf9nF6BP35sfi3Zi/AqK3II5ewL5PDeaHgwTzPfYu/esmgwhOVwg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797654799; c=relaxed/relaxed;
	bh=89tzhvdyHQ6erQ4+0zuSDdgur7ZQDi63hpf9Kv1tvs4=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=cFDxUZZOXP5CV76nI4aiJ9r3OaWWOwMTgUvY4Yl9s8Y3tmkLGigf8UeXnEoG3roq4DjA8Cs1UimNd0t+4NUI2K5OOyh+7oi0dAnaOWsUipPyIqRLMc//fdF1q/XhIpWGA/Oij4gajM/8WAhT//Kk3PFlSf3CglPN7+vyBQ0c0uJJYy6QJ5eGkfr7a1KG70Xrjb7nZf0UolM6L45v1vOV7sukYL4u8C0jfe7eX9xBMDoHBG0LdPLXi30Vs09YQ+xzy3Agr0r1x196GKKnqll9eKtjAYVTzo25kOYzLKzCxH5dZEB7Vs2l1gRIy7kQtKi5ROsMkW4XZ9hcDjnWh2go4w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIecooiQ; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::30; helo=mail-oa1-x30.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIecooiQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::30; helo=mail-oa1-x30.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x30.google.com (mail-oa1-x30.google.com [IPv6:2001:4860:4864:20::30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrs8Y4WZ3z3c8Q
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 15:33:17 +1100 (AEDT)
Received: by mail-oa1-x30.google.com with SMTP id 586e51a60fabf-4d113bb814eso1160591fac.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 20:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654795; x=1798259595; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=89tzhvdyHQ6erQ4+0zuSDdgur7ZQDi63hpf9Kv1tvs4=;
        b=lIecooiQ7MC5iq85kvhFs8HB07wBZ01QTeJ9UZXeXLfSf1SrlpBIm57ib7GFUgbTkZ
         o9aZLWDLoVx8kDD5FH290LmZItuSCMh7DlgfUy6YXcz/MqqDGtiLtXfwK1oewXro/G5X
         Dxsr/BTgHCugBYo/XETTgUa+e2YkS/LP11K4FJvATJ47Neck2J2avTVvm4qJ4RSeh9TV
         N00Lm0h6tUmN12c9JTFuYPSjFm46Hl6Hue2Zyh0ABP/+jhXUbZvjYl3I4wqJ9qjSQawl
         4vYUr/KZxZmEkkHrkZBn63vJjFaUR5RC2QHHQR6DAwlgwFcZIAA2b2fpWx/2kUyZ8fxF
         M3yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654795; x=1798259595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89tzhvdyHQ6erQ4+0zuSDdgur7ZQDi63hpf9Kv1tvs4=;
        b=F2dG1PS96D3TCgi0DTbl4Qjmjpz3/lq1Zi+QdIEN5urL/B0HXfWq0RrI/GLxGd9IE6
         Xj0GC6A58RmUNxj44vTfKhwdC3SHFycnBG32o5LKe7M6A1BH2tNiV9Ekc2US/APugUKo
         uwp/FJchoOsZTUVSba/Y2rCf73rfQzFydh7HQOKZtdQP4upr1q/FlceJ+b+X4Edw90em
         IP40ECU7Tjy9EBSnrrE0Ts+M/UjuqTbmEnGESkPP63Tc9KDOPWUXQfplGbXB4qBslTRm
         ONGE02LGERDEY2xl1dXLSYDKL+DaC9BsQhUKAVf2PM2fO0PrspPbd0dJyiKEWLynMN8e
         YsGA==
X-Forwarded-Encrypted: i=1; AL+hErHTglybweA+XCCp1682+0l4pHk4LX/cZDJtXaZDpKDZ99jE9MdxkPvx1paPYfE4G+E+tuJWI/KpqQa039c=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHr5r2V8A69s5yo4x3R6jOsxSp/PWklU7lItbmMGPkkYD1zlXag
	hjamuKXYwSRaFHY3hgrrx0G+6uosqiDfuzjHr5TqRV483gLR5wAwGuxd
X-Gm-Gg: AZFdTZckzxoL2vfSwDLQq28jlAI1ltk5azGdF0e13UWJRjSl6MgLQgEBj+yH9RApKhd
	izyAc0h4vn8wJLErpYL36wLlDMqxl0v/Ykr4eN9TdE5mOhvaYslEJq/WSlaUELdgSj92W0sq6jt
	PxUt/4gpYPX6B9Izd/QMvKJ6+/S3ahSsdyxzfhtpIoxYSbb7ktzT1R9n2h+7aQL7KwcO+JY2P69
	9TonKzKve0b91INylfLcpuAo2yB9SaYn0xqOwiCnNL2lKp8fjlocN8+EMUD5/+TJXqsFTtF5Ze5
	zffIV/tuuNgN7iQcFUofbfwiFSb+2C2VsRMfJOQA1ZZUx/+rzHhJVXBEneyuXc2P+kRd61O0TZT
	V/GKHPSPcWXruVA7zc/twZvFhMUnA5u6uD09bAtGfz2tmxvno/H+mU+ubxACpz6TLDDFNQO20sj
	4GQo3rF6JR1qFHa/gO/FEYgPlJehhtOTItrq9XeaSCJq56f7XDcZiQFMFMpVpEjQvoD1hawCXgd
	dJ6Y4dx3pzL7BbmnofsC9wLwJqghndzAPDqyOKf7mCZ3REn4mUBMnBZ87SEyDWBZsH285EfIkMs
	0uxIJVpgg2+KfgYtNBCwX91lXxsdq9ug8wM3yTNPXptWo6RVgAHjhPP9dOWZ8HGd5mRfqf/Oqxo
	e8irxTj2dpFInABqkjP/AO2vkvkw/zInXdgkNIgWarSuSEd+HeamQ1AwB40Brx49W5tvMskud6a
	IkccY7vmQg+Xh86pVQrNE347MoJd/ZK+rJ0h10YdSM+2IhTcFdNT7zkfTXmTS39X0lCXv8Q5QXb
	D8M/w==
X-Received: by 2002:a05:6871:5229:b0:4a8:a36c:f3e2 with SMTP id 586e51a60fabf-51109b22791mr1382345fac.0.1797654795402;
        Fri, 18 Dec 2026 20:33:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:32:55 -0700
Subject: [PATCH v18 05/15] serial: 8250: serialize live RS-485 changes with
 transmission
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-5-02f62c3f636f@gmail.com>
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

Enabling software RS-485 during transmission can change RTS before
the last byte leaves the UART. A rejected TIOCSRS485 can also pulse
the termination or receive GPIO: serial core sets the pins before
asking the driver and restores them on error.

Reject live changes while DMA, a direction timer, a TX interrupt or
the transmitter is active. Check both the FIFO and the shifter with
a runtime PM reference on an active device. Pair the lockless
suspended check with WRITE_ONCE() in serial core. Allow serial core
to replay the saved settings on resume, since a failure would clear
them.

Check before changing MDR3 on OMAP and roll it back if switching to
emulation fails. When disabling emulation, return -EBUSY rather than
waiting under the port lock for a callback that may need that lock.

For ports with software direction control and RS-485 GPIOs, let the
driver accept the change before setting the pins. If all required
writes are atomic, update only the affected pins under the port lock.
Otherwise defer TX starts while applying the GPIO settings and retry
pending output afterwards. Reject changes requiring sleeping GPIO
writes on a console: console writers bypass start_tx(). Keep the
accepted UART settings on a GPIO error but hold off TX until both
pins have been set successfully. Report the error and retry the pins
even when the next request has identical flags. Retry a failed
initial setup on open. Track the last applied levels across a disable
so re-enabling need not touch a sleeping GPIO that already has the
right value.

If replay fails, power down the failed port unless the console still
needs it. Pass the resume error back through the 8250 wrapper and the
PM callbacks on ports using software direction control. On OMAP, drop
the extra suspend reference even when replay fails.

Set the new RTS polarity before selecting the idle level. When idle,
change only RTS: there is no echo to discard and restoring the RX
interrupts could undo a throttle.

Track a flushed DMA transfer until synchronization on every port
that can use software direction control. This includes ports currently
in RS-232 mode: an ioctl can enable RS-485 after a flush while an
asynchronous DMA callback can still refill the FIFO. Synchronizing
lazily in the ioctl would wait under the port lock needed by that
callback. Retry queued data as before, but only force a final idle
interrupt for direction control or TX runtime PM.

The hardware FIFO can become empty while the RS-485 post-transmit
direction timer is still active. Continue rejecting a mode change until
that timer finishes, even if tcdrain() has returned. A successful
tcdrain() only establishes that the UART has sent its characters; it
does not finish the configured direction hold time.

A disable request leaves the GPIOs alone unless a failed update
requires both pins to be returned to idle. On rejection, restore
the old pin levels only if this request actually wrote them. Record
that fact before calling the driver, which may change request flags.

Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Fixes: 07c30ea5861f ("serial: Do not hold the port lock when setting rx-during-tx GPIO")
Cc: "Matwey V. Kornilov" <matwey@sai.msu.ru>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h            |  33 ++++++-
 drivers/tty/serial/8250/8250_bcm2835aux.c |   4 +-
 drivers/tty/serial/8250/8250_core.c       |  17 +++-
 drivers/tty/serial/8250/8250_dma.c        |   9 +-
 drivers/tty/serial/8250/8250_dw.c         |   4 +-
 drivers/tty/serial/8250/8250_of.c         |   4 +-
 drivers/tty/serial/8250/8250_omap.c       |  20 +++-
 drivers/tty/serial/8250/8250_port.c       |  28 +++++-
 drivers/tty/serial/serial_core.c          | 155 ++++++++++++++++++++++++------
 drivers/tty/serial/serial_port.c          |   3 +
 include/linux/serial_8250.h               |   2 +-
 include/linux/serial_core.h               |   5 +
 12 files changed, 236 insertions(+), 48 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index b879d7fa5c1e..cb6cdd364036 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -8,9 +8,10 @@
  */
 
 #include <linux/bits.h>
+#include <linux/dmaengine.h>
+#include <linux/pm_runtime.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
-#include <linux/dmaengine.h>
 #include <linux/tty.h>
 
 #include "../serial_mctrl_gpio.h"
@@ -461,6 +462,9 @@ static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
 		return;
 	}
 
+	if (port->rs485_configuring)
+		return;
+
 	if (p->dma->tx_dma(p) || (force_thri && !p->dma->tx_running))
 		serial8250_set_THRI(p);
 }
@@ -510,6 +514,33 @@ static inline void serial8250_tx_dma_pause(struct uart_8250_port *p) { }
 static inline void serial8250_tx_dma_resume(struct uart_8250_port *p) { }
 #endif
 
+static inline bool serial8250_em485_tx_busy(struct uart_8250_port *p)
+{
+	struct uart_port *port = &p->port;
+	int pm_ref = -EINVAL;
+	bool busy;
+
+	lockdep_assert_held_once(&port->lock);
+
+	if ((p->em485 && (!p->em485->tx_stopped || p->em485->active_timer)) ||
+	    serial8250_tx_dma_running(p) || (p->ier & UART_IER_THRI))
+		return true;
+
+	if (!port->state || !tty_port_initialized(&port->state->port) ||
+	    READ_ONCE(port->suspended))
+		return false;
+	if (port->dev) {
+		pm_ref = pm_runtime_get_if_active(port->dev);
+		if (!pm_ref)
+			return false;
+	}
+
+	busy = !uart_lsr_tx_empty(serial_lsr_in(p));
+	if (pm_ref > 0)
+		pm_runtime_put_autosuspend(port->dev);
+	return busy;
+}
+
 static inline int ns16550a_goto_highspeed(struct uart_8250_port *up)
 {
 	unsigned char status;
diff --git a/drivers/tty/serial/8250/8250_bcm2835aux.c b/drivers/tty/serial/8250/8250_bcm2835aux.c
index 8624c46ade64..74c5c521c567 100644
--- a/drivers/tty/serial/8250/8250_bcm2835aux.c
+++ b/drivers/tty/serial/8250/8250_bcm2835aux.c
@@ -411,9 +411,7 @@ static int bcm2835aux_resume(struct device *dev)
 			return ret;
 	}
 
-	serial8250_resume_port(data->uport);
-
-	return 0;
+	return serial8250_resume_port(data->uport);
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(bcm2835aux_dev_pm_ops, bcm2835aux_suspend, bcm2835aux_resume);
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index cb99e542c3d7..1f983729d64c 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -349,6 +349,11 @@ struct uart_8250_port *serial8250_get_port(int line)
 static inline void serial8250_apply_quirks(struct uart_8250_port *up)
 {
 	up->port.quirks |= skip_txen_test ? UPQ_NO_TXEN_TEST : 0;
+	if (up->rs485_start_tx &&
+	    (up->port.rs485_term_gpio || up->port.rs485_rx_during_tx_gpio))
+		up->port.quirks |= UPQ_RS485_GPIO_AFTER_CONFIG;
+	else
+		up->port.quirks &= ~UPQ_RS485_GPIO_AFTER_CONFIG;
 }
 
 struct uart_8250_port *serial8250_setup_port(int index)
@@ -640,10 +645,13 @@ EXPORT_SYMBOL(serial8250_suspend_port);
  *	@up: serial port
  *
  *	Resume one serial port.
+ *
+ *	Return: 0 on success or a negative error from uart_resume_port().
  */
-void serial8250_resume_port(struct uart_8250_port *up)
+int serial8250_resume_port(struct uart_8250_port *up)
 {
 	struct uart_port *port = &up->port;
+	int ret;
 
 	up->canary = 0;
 
@@ -656,7 +664,7 @@ void serial8250_resume_port(struct uart_8250_port *up)
 		serial_port_out(port, UART_LCR, 0);
 		port->uartclk = 921600*16;
 	}
-	uart_resume_port(&serial8250_reg, port);
+	ret = uart_resume_port(&serial8250_reg, port);
 
 	if (uart_console(port)) {
 
@@ -669,6 +677,8 @@ void serial8250_resume_port(struct uart_8250_port *up)
 		if (up->msr_saved_flags)
 			serial8250_modem_status(up);
 	}
+
+	return ret;
 }
 EXPORT_SYMBOL(serial8250_resume_port);
 
@@ -781,6 +791,9 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.rs485_config	= up->port.rs485_config;
 	uart->port.rs485_supported = up->port.rs485_supported;
 	uart->port.rs485	= up->port.rs485;
+	uart->port.rs485_configuring = false;
+	uart->port.rs485_gpio_failed = false;
+	uart->port.rs485_gpio_flags = 0;
 	uart->rs485_start_tx	= up->rs485_start_tx;
 	uart->rs485_stop_tx	= up->rs485_stop_tx;
 	uart->lsr_save_mask	= up->lsr_save_mask;
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index c0820bf2ed29..b00475335635 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -186,7 +186,8 @@ static void serial8250_tx_dma_flush_work(struct work_struct *work)
 	guard(uart_port_lock_irqsave)(&p->port);
 	dma->tx_terminating = false;
 	dma->tx_paused_for_flush = false;
-	serial8250_tx_dma_restart(p, true);
+	/* Only direction control and TX runtime PM need a final idle IRQ. */
+	serial8250_tx_dma_restart(p, p->em485 || (p->capabilities & UART_CAP_RPM));
 }
 
 void serial8250_tx_dma_flush(struct uart_8250_port *p)
@@ -208,14 +209,16 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	 * We can't use `dmaengine_terminate_sync` because `uart_flush_buffer` is
 	 * holding the uart port spinlock.
 	 */
-	if (p->em485 && !dma->shutting_down) {
+	if (p->rs485_start_tx && !dma->shutting_down) {
 		/* A paused channel cannot write THR while DLAB selects DLL. */
 		paused = !dmaengine_pause(dma->txchan);
 
 		/*
 		 * Cancellation can suppress the callback that requests the
 		 * final TX interrupt. Don't change direction or submit more
-		 * data until DMA can no longer refill the FIFO.
+		 * data until DMA can no longer refill the FIFO. TIOCSRS485
+		 * can enable emulation after the flush even on a port
+		 * without RS-485 GPIOs.
 		 */
 		ret = dmaengine_terminate_async(dma->txchan);
 		if (ret) {
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index d795a8f0bebe..58f621dbca94 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -972,9 +972,7 @@ static int dw8250_resume(struct device *dev)
 {
 	struct dw8250_data *data = dev_get_drvdata(dev);
 
-	serial8250_resume_port(data->data.uport);
-
-	return 0;
+	return serial8250_resume_port(data->data.uport);
 }
 
 static int dw8250_runtime_suspend(struct device *dev)
diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/8250_of.c
index 9d92668d7772..d1990cdbd676 100644
--- a/drivers/tty/serial/8250/8250_of.c
+++ b/drivers/tty/serial/8250/8250_of.c
@@ -378,9 +378,7 @@ static int of_serial_resume(struct device *dev)
 		clk_prepare_enable(info->clk);
 	}
 
-	serial8250_resume_port(port8250);
-
-	return 0;
+	return serial8250_resume_port(port8250);
 }
 #endif
 static SIMPLE_DEV_PM_OPS(of_serial_pm_ops, of_serial_suspend, of_serial_resume);
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 019bf0346c8a..1ddaa022c0df 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -855,6 +855,10 @@ static int omap8250_rs485_config(struct uart_port *port,
 	u32 fixed_delay_rts_after_send = 0;
 	unsigned int baud;
 
+	/* Check live changes before touching MDR3; resume replays saved settings. */
+	if (termios && serial8250_em485_tx_busy(up))
+		return -EBUSY;
+
 	/*
 	 * There is a fixed delay of 3 bit clock cycles after the TX shift
 	 * register is going empty to allow time for the stop bit to transition
@@ -884,11 +888,21 @@ static int omap8250_rs485_config(struct uart_port *port,
 	    mctrl_gpio_to_gpiod(up->gpios, UART_GPIO_RTS) ||
 	    rs485->delay_rts_after_send  > fixed_delay_rts_after_send ||
 	    rs485->delay_rts_before_send > fixed_delay_rts_before_send) {
+		u8 old_mdr3 = priv->mdr3;
+		int ret;
+
 		priv->mdr3 &= ~UART_OMAP_MDR3_DIR_EN;
 		serial_out(up, UART_OMAP_MDR3, priv->mdr3);
 
+		ret = serial8250_em485_config(port, termios, rs485);
+		if (ret) {
+			priv->mdr3 = old_mdr3;
+			serial_out(up, UART_OMAP_MDR3, old_mdr3);
+			return ret;
+		}
+
 		port->rs485_config = serial8250_em485_config;
-		return serial8250_em485_config(port, termios, rs485);
+		return 0;
 	}
 
 	rs485->delay_rts_after_send  = fixed_delay_rts_after_send;
@@ -1720,12 +1734,12 @@ static int omap8250_resume(struct device *dev)
 			return err;
 	}
 
-	serial8250_resume_port(up);
+	err = serial8250_resume_port(up);
 	/* Paired with pm_runtime_resume_and_get() in omap8250_suspend() */
 	pm_runtime_mark_last_busy(dev);
 	pm_runtime_put_autosuspend(dev);
 
-	return 0;
+	return err;
 }
 
 static int omap8250_lost_context(struct uart_8250_port *up)
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 32935123aac9..949eed84fdf7 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -526,6 +526,7 @@ EXPORT_SYMBOL_GPL(serial8250_rpm_put);
 /**
  *	serial8250_em485_init() - put uart_8250_port into rs485 emulating
  *	@p:	uart_8250_port port instance
+ *	@flags:	new RS-485 mode and RTS polarity
  *
  *	The function is used to start rs485 software emulating on the
  *	&struct uart_8250_port* @p. Namely, RTS is switched before/after
@@ -543,7 +544,7 @@ EXPORT_SYMBOL_GPL(serial8250_rpm_put);
  *
  *	Return 0 - success, -errno - otherwise
  */
-static int serial8250_em485_init(struct uart_8250_port *p)
+static int serial8250_em485_init(struct uart_8250_port *p, u32 flags)
 {
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
@@ -564,6 +565,8 @@ static int serial8250_em485_init(struct uart_8250_port *p)
 	p->em485->tx_stopped = true;
 
 deassert_rts:
+	/* The idle callback reads the polarity from the port. */
+	p->port.rs485.flags = flags;
 	if (p->em485->tx_stopped)
 		p->rs485_stop_tx(p, true);
 
@@ -619,12 +622,22 @@ int serial8250_em485_config(struct uart_port *port, struct ktermios *termios,
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
+	/* A live change cannot describe an earlier transfer; resume replays it. */
+	if (termios && serial8250_em485_tx_busy(up))
+		return -EBUSY;
+
 	/*
 	 * Both serial8250_em485_init() and serial8250_em485_destroy()
 	 * are idempotent.
 	 */
 	if (rs485->flags & SER_RS485_ENABLED)
-		return serial8250_em485_init(up);
+		return serial8250_em485_init(up, rs485->flags);
+
+	/* A stale callback may be waiting for the port lock held by the caller. */
+	if (up->em485 &&
+	    (hrtimer_try_to_cancel(&up->em485->start_tx_timer) < 0 ||
+	     hrtimer_try_to_cancel(&up->em485->stop_tx_timer) < 0))
+		return -EBUSY;
 
 	serial8250_em485_destroy(up);
 	return 0;
@@ -1294,6 +1307,10 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 		mcr &= ~UART_MCR_RTS;
 	serial8250_out_MCR(p, mcr);
 
+	/* Idle reconfiguration sets RTS only; no TX disabled the receiver. */
+	if (toggle_ier && p->em485->tx_stopped)
+		return;
+
 	/*
 	 * Empty the RX FIFO, we are not interested in anything
 	 * received during the half-duplex transmission.
@@ -1536,6 +1553,9 @@ static void serial8250_start_tx(struct uart_port *port)
 	if (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo))
 		return;
 
+	if (port->rs485_configuring)
+		return;
+
 	serial8250_rpm_get_tx(up);
 
 	if (em485) {
@@ -1683,6 +1703,10 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 	struct tty_port *tport = &port->state->port;
 	int count;
 
+	/* A late or backup interrupt must not bypass RS-485 setup. */
+	if (port->rs485_configuring)
+		return;
+
 	if (port->x_char) {
 		uart_xchar_out(port, UART_TX);
 		return;
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index a242c01b35df..a2f9e27ea4ac 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -58,6 +58,7 @@ static void uart_change_pm(struct uart_state *state,
 			   enum uart_pm_state pm_state);
 
 static void uart_port_shutdown(struct tty_port *port);
+static int uart_rs485_config(struct uart_port *port);
 
 static int uart_dcd_enabled(struct uart_port *uport)
 {
@@ -320,6 +321,16 @@ static int uart_port_startup(struct tty_struct *tty, struct uart_state *state,
 	 */
 	uart_change_pm(state, UART_PM_STATE_ON);
 
+	/* Retry a failed initial pin setup before enabling the port. */
+	if (uport->rs485_gpio_failed) {
+		retval = uart_rs485_config(uport);
+		if (retval) {
+			if (!uart_console(uport))
+				uart_change_pm(state, UART_PM_STATE_OFF);
+			return retval;
+		}
+	}
+
 	retval = uart_alloc_xmit_buf(&state->port);
 	if (retval)
 		return retval;
@@ -1445,40 +1456,56 @@ static void uart_sanitize_serial_rs485(struct uart_port *port, struct serial_rs4
 	memset(rs485->padding1, 0, sizeof(rs485->padding1));
 }
 
-static void uart_set_rs485_termination(struct uart_port *port,
-				       const struct serial_rs485 *rs485)
+static int uart_set_rs485_gpios(struct uart_port *port, u32 flags,
+				bool set_term, bool set_rx, bool sleep)
 {
-	if (!(rs485->flags & SER_RS485_ENABLED))
-		return;
+	int ret = 0, err = 0;
 
-	gpiod_set_value_cansleep(port->rs485_term_gpio,
-				 !!(rs485->flags & SER_RS485_TERMINATE_BUS));
-}
+	if (set_term && port->rs485_term_gpio) {
+		bool value = flags & SER_RS485_TERMINATE_BUS;
 
-static void uart_set_rs485_rx_during_tx(struct uart_port *port,
-					const struct serial_rs485 *rs485)
-{
-	if (!(rs485->flags & SER_RS485_ENABLED))
-		return;
+		ret = sleep ? gpiod_set_value_cansleep(port->rs485_term_gpio, value) :
+			      gpiod_set_value(port->rs485_term_gpio, value);
+	}
+	if (set_rx && port->rs485_rx_during_tx_gpio) {
+		bool value = flags & SER_RS485_RX_DURING_TX;
 
-	gpiod_set_value_cansleep(port->rs485_rx_during_tx_gpio,
-				 !!(rs485->flags & SER_RS485_RX_DURING_TX));
+		err = sleep ? gpiod_set_value_cansleep(port->rs485_rx_during_tx_gpio, value) :
+			      gpiod_set_value(port->rs485_rx_during_tx_gpio, value);
+	}
+	return ret ?: err;
 }
 
 static int uart_rs485_config(struct uart_port *port)
 {
 	struct serial_rs485 *rs485 = &port->rs485;
+	bool deferred = port->quirks & UPQ_RS485_GPIO_AFTER_CONFIG;
+	u32 flags;
 	int ret;
 
-	if (!(rs485->flags & SER_RS485_ENABLED))
+	if (!(rs485->flags & SER_RS485_ENABLED) && !port->rs485_gpio_failed)
 		return 0;
 
 	uart_sanitize_serial_rs485(port, rs485);
-	uart_set_rs485_termination(port, rs485);
-	uart_set_rs485_rx_during_tx(port, rs485);
-
-	scoped_guard(uart_port_lock_irqsave, port)
+	flags = (rs485->flags & SER_RS485_ENABLED) ? rs485->flags : 0;
+	if (deferred) {
+		guard(uart_port_lock_irqsave)(port);
+		port->rs485_configuring = true;
+	}
+	ret = uart_set_rs485_gpios(port, flags, true, true, true);
+	scoped_guard(uart_port_lock_irqsave, port) {
+		if (deferred) {
+			if (!ret)
+				ret = port->rs485_config(port, NULL, rs485);
+			/* Keep the requested mode for retry, not a partial rollback. */
+			if (!ret)
+				port->rs485_gpio_flags = flags;
+			port->rs485_gpio_failed = ret;
+			port->rs485_configuring = ret;
+			return ret;
+		}
 		ret = port->rs485_config(port, NULL, rs485);
+	}
 	if (ret) {
 		memset(rs485, 0, sizeof(*rs485));
 		/* unset GPIOs */
@@ -1503,10 +1530,27 @@ static int uart_get_rs485_config(struct uart_port *port,
 	return 0;
 }
 
+static void uart_finish_rs485_config(struct uart_port *port)
+{
+	guard(uart_port_lock_irqsave)(port);
+
+	/* CTS and runtime PM can request TX while the pins are being updated. */
+	port->rs485_configuring = false;
+
+	if (port->flags & UPF_DEAD)
+		return;
+	if (port->x_char || (!uart_tx_stopped(port) &&
+			     !kfifo_is_empty(&port->state->port.xmit_fifo)))
+		uart_port_start_tx(port);
+}
+
 static int uart_set_rs485_config(struct tty_struct *tty, struct uart_port *port,
 			 struct serial_rs485 __user *rs485_user)
 {
 	struct serial_rs485 rs485;
+	bool defer_gpios, gpio_sleep = false, set_gpios, finish_gpios = false;
+	bool set_term = false, set_rx = false;
+	u32 gpio_flags;
 	int ret;
 
 	if (!(port->rs485_supported.flags & SER_RS485_ENABLED))
@@ -1519,10 +1563,34 @@ static int uart_set_rs485_config(struct tty_struct *tty, struct uart_port *port,
 	if (ret)
 		return ret;
 	uart_sanitize_serial_rs485(port, &rs485);
-	uart_set_rs485_termination(port, &rs485);
-	uart_set_rs485_rx_during_tx(port, &rs485);
+	gpio_flags = (rs485.flags & SER_RS485_ENABLED) ? rs485.flags : 0;
+
+	/* A busy rejection cannot undo a GPIO transition during TX. */
+	defer_gpios = port->quirks & UPQ_RS485_GPIO_AFTER_CONFIG;
+	set_gpios = !defer_gpios && (rs485.flags & SER_RS485_ENABLED);
+	if (set_gpios)
+		uart_set_rs485_gpios(port, rs485.flags, true, true, true);
 
 	scoped_guard(uart_port_lock_irqsave, port) {
+		if (defer_gpios &&
+		    ((rs485.flags & SER_RS485_ENABLED) || port->rs485_gpio_failed)) {
+			u32 changed = port->rs485_gpio_flags ^ gpio_flags;
+
+			/* A failed update must reconcile both pins before TX resumes. */
+			if (port->rs485_gpio_failed)
+				changed = SER_RS485_TERMINATE_BUS | SER_RS485_RX_DURING_TX;
+
+			set_term = port->rs485_term_gpio && (changed & SER_RS485_TERMINATE_BUS);
+			set_rx = port->rs485_rx_during_tx_gpio &&
+				 (changed & SER_RS485_RX_DURING_TX);
+			gpio_sleep = (set_term && gpiod_cansleep(port->rs485_term_gpio)) ||
+				     (set_rx && gpiod_cansleep(port->rs485_rx_during_tx_gpio));
+
+			/* Console output bypasses the start_tx() fence. */
+			if (gpio_sleep && uart_console(port))
+				return -EOPNOTSUPP;
+		}
+
 		ret = port->rs485_config(port, &tty->termios, &rs485);
 		if (!ret) {
 			port->rs485 = rs485;
@@ -1530,16 +1598,38 @@ static int uart_set_rs485_config(struct tty_struct *tty, struct uart_port *port,
 			/* Reset RTS and other mctrl lines when disabling RS485 */
 			if (!(rs485.flags & SER_RS485_ENABLED))
 				port->ops->set_mctrl(port, port->mctrl);
+
+			if (defer_gpios &&
+			    ((rs485.flags & SER_RS485_ENABLED) || port->rs485_gpio_failed)) {
+				/* A failed pin write leaves the new mode fenced from TX. */
+				port->rs485_configuring = true;
+				if (!gpio_sleep) {
+					ret = uart_set_rs485_gpios(port, gpio_flags, set_term,
+								   set_rx, false);
+					port->rs485_gpio_failed = ret;
+					finish_gpios = !ret;
+				}
+			}
 		}
 	}
-	if (ret) {
+	if (ret && set_gpios) {
 		/* restore old GPIO settings */
 		gpiod_set_value_cansleep(port->rs485_term_gpio,
 			!!(port->rs485.flags & SER_RS485_TERMINATE_BUS));
 		gpiod_set_value_cansleep(port->rs485_rx_during_tx_gpio,
 			!!(port->rs485.flags & SER_RS485_RX_DURING_TX));
-		return ret;
 	}
+	if (!ret && gpio_sleep) {
+		ret = uart_set_rs485_gpios(port, gpio_flags, set_term, set_rx, true);
+		port->rs485_gpio_failed = ret;
+		finish_gpios = !ret;
+	}
+	if (finish_gpios) {
+		port->rs485_gpio_flags = gpio_flags;
+		uart_finish_rs485_config(port);
+	}
+	if (ret)
+		return ret;
 
 	if (copy_to_user(rs485_user, &port->rs485, sizeof(port->rs485)))
 		return -EFAULT;
@@ -2416,7 +2506,7 @@ int uart_suspend_port(struct uart_driver *drv, struct uart_port *uport)
 		return 0;
 	}
 
-	uport->suspended = 1;
+	WRITE_ONCE(uport->suspended, 1);
 
 	if (tty_port_initialized(port)) {
 		const struct uart_ops *ops = uport->ops;
@@ -2479,7 +2569,7 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 		return 0;
 	}
 	put_device(tty_dev);
-	uport->suspended = 0;
+	WRITE_ONCE(uport->suspended, 0);
 
 	/*
 	 * Re-enable the console device after suspending.
@@ -2526,7 +2616,16 @@ int uart_resume_port(struct uart_driver *drv, struct uart_port *uport)
 			if (ret == 0) {
 				if (tty)
 					uart_change_line_settings(tty, state, NULL);
-				uart_rs485_config(uport);
+				ret = uart_rs485_config(uport);
+				if (ret && (uport->quirks & UPQ_RS485_GPIO_AFTER_CONFIG)) {
+					/* Pair the successful startup with a shutdown. */
+					tty_port_set_initialized(port, true);
+					uart_shutdown(tty, state);
+					/* The console has already resumed independently. */
+					if (!uart_console(uport))
+						uart_change_pm(state, UART_PM_STATE_OFF);
+					return ret;
+				}
 				scoped_guard(uart_port_lock_irq, uport) {
 					if (!(uport->rs485.flags & SER_RS485_ENABLED))
 						ops->set_mctrl(uport, uport->mctrl);
@@ -2656,7 +2755,8 @@ uart_configure_port(struct uart_driver *drv, struct uart_state *state,
 				port->ops->set_mctrl(port, port->mctrl);
 		}
 
-		uart_rs485_config(port);
+		if (uart_rs485_config(port))
+			dev_err(port->dev, "failed to configure RS-485\n");
 
 		if (uart_console(port))
 			console_unlock();
@@ -3753,6 +3853,7 @@ int uart_get_rs485_mode(struct uart_port *port)
 	if (IS_ERR(desc))
 		return dev_err_probe(dev, PTR_ERR(desc), "Cannot get rs485-rx-during-tx-gpios\n");
 	port->rs485_rx_during_tx_gpio = desc;
+	port->rs485_gpio_flags = rs485conf->flags & SER_RS485_RX_DURING_TX;
 	if (port->rs485_rx_during_tx_gpio)
 		port->rs485_supported.flags |= SER_RS485_RX_DURING_TX;
 
diff --git a/drivers/tty/serial/serial_port.c b/drivers/tty/serial/serial_port.c
index a78862536cc1..7dd0dad3deae 100644
--- a/drivers/tty/serial/serial_port.c
+++ b/drivers/tty/serial/serial_port.c
@@ -23,6 +23,9 @@
 /* Only considers pending TX for now. Caller must take care of locking */
 static int __serial_port_busy(struct uart_port *port)
 {
+	/* The GPIO update retries TX once the pins are safe. */
+	if (port->rs485_configuring)
+		return 0;
 	return port->x_char || (!uart_tx_stopped(port) &&
 		!kfifo_is_empty(&port->state->port.xmit_fifo));
 }
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index 925657257825..dd3a00553b7a 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -188,7 +188,7 @@ static inline struct uart_8250_port *up_to_u8250p(struct uart_port *up)
 struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port *);
 void serial8250_unregister_port(struct uart_8250_port *);
 void serial8250_suspend_port(struct uart_8250_port *);
-void serial8250_resume_port(struct uart_8250_port *);
+int serial8250_resume_port(struct uart_8250_port *);
 
 int early_serial_setup(struct uart_port *port);
 int early_serial8250_setup(struct earlycon_device *device, const char *options);
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index f2bce9591125..c226914ab423 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -488,6 +488,8 @@ struct uart_port {
 
 	/* internal quirks must be updated while holding port mutex */
 #define UPQ_NO_TXEN_TEST	BIT(0)
+/* Reject busy TX in rs485_config() and defer starts while GPIOs change. */
+#define UPQ_RS485_GPIO_AFTER_CONFIG	BIT(1)
 
 	enum uart_iotype	iotype;			/* io access style */
 
@@ -572,6 +574,9 @@ struct uart_port {
 
 	bool			hw_stopped;		/* sw-assisted CTS flow state */
 	bool			cons_flow;		/* user specified console flow control */
+	bool			rs485_configuring;	/* GPIO update, protected by port lock */
+	bool			rs485_gpio_failed;	/* retry even if flags match */
+	u32			rs485_gpio_flags;	/* last applied GPIO levels */
 	unsigned int		mctrl;			/* current modem ctrl settings */
 	unsigned int		frame_time;		/* frame timing in ns */
 	unsigned int		type;			/* port type */

-- 
2.53.0


