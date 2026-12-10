Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B80606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 21:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgyByHtT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlmHb3m7wz30W9;
	Fri, 11 Dec 2026 08:36:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796938603;
	cv=none; b=RZPBJpkcMY+cLzoBQzw2gBuZHfw2+YRPEVfihI7j4KiTnnffTTQNGrF3OOxdqmhrHLOJtxlaOb+iYznKnZDtf7AHMcAWObiQHvHr1CYEflGLWS49YRI7eRj+yHIf6Jwq5/JD28ryxGVEyPI4ypFu8rSSODX42alR0E2hvQYf/+KeC69QpQyCj6U682xr7lD/cFFW8VmxrqUGMOeA/DnOXpVzx+L9ajuBPIEoXN32AftqFtqeUwzOoo9KRe3UgTHX01QBaBEOvsr0N5c9LWy/0XRqMfxpknoqH/q6SCDMFAQjM1fkShnMDUFcLn3WiuvxhfcnVZGJEnFzuLt4dBRS7A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796938603; c=relaxed/relaxed;
	bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=b6RFrlXht1Xo5hYd4yGz7Rq+udrlD3xAJph8eHG+ZLi7++uRUlY7fpD3kNp9M0JRmv1bo9+tR+H1qG+41AE9dMed/2uIjDJXFn9pf0kNJBoDXoQncPY2LCMcKSTVTG8Stqc2TOXm1hjuN6ZSFjiAs8kW3cmUszMEC7K7eXBWssdqnb9CTzuoR9P51d2vv8L9L+ipWEN4CepV6jn/fMi36jxSd26z1pM6OekTO3AxbY2DiLt/CHdS+hDuI0ev9ZesRXZty5utnh+aC9xvAvv3MdGxmrnjvqG/NNw7nKnD9jXN3YF5R5vMj//Varrnu9mxpq9YeZzmuUJyxI85qZPQ3g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgyByHtT; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgyByHtT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com [IPv6:2607:f8b0:4864:20::c29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlmHX4Cmmz2ygm
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 08:36:40 +1100 (AEDT)
Received: by mail-oo1-xc29.google.com with SMTP id 006d021491bc7-71bb0f27587so209577eaf.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 13:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938598; x=1797543398; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
        b=fgyByHtTnAsYizLqIwbZ8lQ3tKRzgZlUUeT6ixUl3GBQICtyIAGghMZ0QwtQWzF6cs
         pQRGD4QMDfxgBDSdDx5myN2FjnWXES6XSV4ypaXtSQ5jRSyh3RieMCHTQ3cRbxumAkKg
         D/487L3tjEJ/hPItd5VnPHkpg/FSsiTJPx+Ohwur88MFYOPl2tUK8Vn771ugwOhGA6eU
         wUrTawNQBSeSk/4a5TB0fqOn+i04DeoUQm4RubxgRPu7bKJeOaH75rhnNkwq28yGYmL3
         lVM3HmOYnqUEWun341LtISQH8WFJty8zRa6uIA9RlU6o90rJ82FpThzUIigGgCeAg7ym
         KCSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938598; x=1797543398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
        b=OHc5MHzWSVYax3SAF0AC0CAyeSmltWdxNUbXyXo79D5bwn3h0FCEJCOR15MK/7MO0W
         lgKacocGvnPgElJBkXVf18Iy7efhytrKfeOi4LUvkMUxRcBafk/ZN57Xlozdos816/8I
         6IS6ei09S8nL60FfJV1Jlg6iN/lQ+w+fcuW1KjuoG0Rrt/2dln9oki5ft0atjqLrUBoz
         3gs/Nb3StiPGejReqmftyMWHoywowp54OimeFw6qokmJDaXDUB1Nz7aIvpM5SDBlfK0X
         A3eAFsFO8C4PAqC82liutmTNo5UbEUo895rZyjA3iaHT44gphmF00ne+slYiXI0DgeEH
         MXLg==
X-Forwarded-Encrypted: i=1; AL+hErHrBwa3ER9PtU9/jYSoYO7arP9+BVuo5aofzbHzfkapo7+SdPAemSUu0ZCGoePqkYl4LqV8nm8CAR6+4gY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+mH1MMgpRZM/p/RE/vXAtM4Ahg4l3SdrGD/T2nj73of7R6Nv5h
	36B9TN2q73DnmSgiULxUyd/jSa0FRjhXNxUP/ugB8TRjKFLbQ2xAP3Ww
X-Gm-Gg: AZFdTZefcRoe9aR8lZS/nKV8iE452tj+kzLuS1kVZi3vmxxopL/co2JEgwxxfPGfkUs
	2g+SRASEkwmzl61Om9jsFssSNChuVZovBYnUDvZ1iYE+2/GWJ1alAXe9gIsnzPd6wm2uyaMsN07
	/ClWijZPqOBSuwoBRITHoqIxMr3QtU4vrIaijYOzcx/+WGK7wR7ACxmJru6sMNEaOUsOqL+ajka
	FZJ9Q6GUmcFD9BZZGDKqeRYDLr+TmwCwQaayhQGFZVvUmBXvtQYYPCDAJ7foWi5ju7TzIiuymH0
	jDNgbZ6is7HAQLNXdF1u4OXt27sfU7WAFtbFWoMEfGEy5Zev6G9ES6sGOsimfJR7e1+hpLiG6HK
	5HNGVS5lgLlsRH0B5449tYjnZJ7NjE+vnGszkydCzwpG2+HKuYHKphIEwfFrK8c6n32l3Mf2DPw
	10mGvcSorz1K6IoHg+uBAQuNxYpuAhKwll+OrlRDEa+eekhOO/8fcHxr/5pA2bYtyrtD/xuxkiJ
	M6SdLIpULuY8sA5dVtFhBdRHIY9q8r58+ZFxY/f4EUxHhQO566AHxFegg9dmkT0qMKCfW9Z0LW2
	OqwthHfBGVHzDkgYix1VDFlXShMLUdz5qLCRk6wctIkXTkKHeypKYSu2nXg9qKlqrGQzEPUMPCg
	Qr0hb6z+etUh4XD1pu+nfI5bl2BDa/2JL9cmiI/EN/KlEzn0GyYsNlI86acG8N9rT2j0uXmDcIA
	XBVSugR4Ob8Tp3My3RF58NVz8Zet3KZTHLzooDtp341UrOvDdnHqSV/P5X1U8eVE8LFYKqnKUkz
	ID8
X-Received: by 2002:a05:6820:4de4:b0:71a:cf71:ead2 with SMTP id 006d021491bc7-71c4cf2ae98mr281118eaf.42.1796938598427;
        Thu, 10 Dec 2026 13:36:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:27 -0700
Subject: [PATCH v16 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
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
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-4-1c9fbfa68c5e@gmail.com>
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
index 8f328246fac3..a05b5f6fae4f 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -779,24 +779,24 @@ static void omap_8250_shutdown(struct uart_port *port)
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
@@ -1323,6 +1323,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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


