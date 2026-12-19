Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AF1606A32D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 04:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4qzSVXK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrs8n2tX3z3cRy;
	Sat, 19 Dec 2026 15:33:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::2b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797654809;
	cv=none; b=OsxbqYEOnLab42OJBxuZX0ovz5ZXZpUWxLzepIsygnIX/WcB+BzBkvnffG+42z9MjOBX7LB2fTpKI0suF4C8tD3rsg9ibeF+Eu/GMNp+zq6lPWnE2DeLukZRgAroAvpVyc4jH8V7IjCikEQh8lZpdCOR9d2Tuqm+4Eg52odi7xxdmIh91/JgocTZq8UMMvrq1sMygcctCncvuNhGldxiGWRD8SzEV073CILGArDMorvTih6bLtIULpGkv3tTrIEtnaPx1L8eeqYGxlpAFOU+k7+qAZf7bC7vjswGuq2PMByi3lS6z/xOt3I5VGT6z8m6VNlH9oHzqAfw29MlYXP+QA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797654809; c=relaxed/relaxed;
	bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=NVha3X8TpznE2VXEdSepJABu3z30bbUrDmobO7g4OQICpM4B7E91lfBYAIJlERfNPx5g/xUfTp18aKWWP4ZFjPn/3E9V+fSQO3OGIhNBc6sBBPDRtMvCJkcLuTLXzOSICODDRga5OovPLmtYoxp5rwOpfVjrJaubub0ilaxPAEdfFUVSPfYYQW4S/VF/tR2TksittVnMVG176dvHpM4Ab7PssOWx1zD9TUfoMO40fBRDcFxMjAktwt/0hXVTFrWLACZScZb/spnITFlExkRiAJQ49YMshVda42sGL2ZLO+DU4Q1O0ZV4THE7JkPhAPdmcfnlGG5HFa5LMVmjNVIzfA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4qzSVXK; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4qzSVXK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com [IPv6:2001:4860:4864:20::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrs8m4JK9z3cVg
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 15:33:28 +1100 (AEDT)
Received: by mail-oa1-x2b.google.com with SMTP id 586e51a60fabf-50a3033c316so1618502fac.0
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 20:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654806; x=1798259606; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=;
        b=p4qzSVXK96eqPQkResg4hgkdRwUCTmZ/ngFnZbsR+T0NdvsqJ4MKhrRSVyaZrbjWpO
         zzWA8rDEXce5Dq/M4tem+wuRmF2qH3g6WNmKY24rcQcAMtLNN33qRXlxrkJRrmOWaEJV
         lBkcjtWw+yMJZvq21VQAu6Nmc8FZ3egfb6jkvp0tOTDU/DfWKZKMZKTAvMpGNMkT+n2Z
         0NDCUAOKzBMyZRNfFaxndVXkBl86jcHhnE+5jqF1pI1vPbzDhomQktgUY291KmAY6aK9
         1n2dKgVdZcqKijrLBajzXqhS0yG5hdMng/P6WLEKm4JLRcKA1/onqv1qNCj/WZrVcbOS
         u72A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654806; x=1798259606;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bZFgF+3iPeohmqq/9/wO2oKHSEMjsyYfFZAqjmgkiIw=;
        b=lSzsQ5LmgYcsDXhYzvZ4Sj0sZNl5o8XbRAavRfve3CNLdWrYRscSGdj8e+sSAg6jOn
         134BKzAfYq7WX3zMutuhVgHExCadf01NmjnJHOHQ9T990Vp9oAn5v69sNxc9Fq6vXRdP
         XVR4oFCP9nW2udY2ePDZOo4BUsPB3JlCEKawhL2QIy/4OfU3txHXAJwV9Y+kWY4O5uZp
         lS2o1lcD3gAVHUTJ1uYmqENz7v8xBmHZCcOYwWWjYfLi8WEnJhntGkNiT7m92dBF0jCA
         yoFgJvNc0AQbogox+POgHGmqvEI5jqtApBXadjaheLdOU8VQ7tCZF7dpP9pIsC6j65ea
         dyLw==
X-Forwarded-Encrypted: i=1; AL+hErG32xzG8oSvfDCntQMMK1juNgxN4vYyVaQaBpa6kJo5ex99P6gsZdfrp9Sul34mVLc+Bh6sPLKc5Fpb9jw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF0X/49mxuZqT4sTIFvpzoCzhGO/mrBSFH0sw0+TRQfZaYRLmZJ
	sGGFl1JFW7LG3pQIUn5umYgC6Rq8pt5UFaKbi1AsWmzZrweA1hpsRvv1
X-Gm-Gg: AZFdTZegbUvBB6cCI+xdCpFVg/FHMXr2kjNfAlK/YvZohgoAmSB9yFx6ykyL+Ec77w8
	yfU5TuOUnqKVw/O9cMjjUkpeFZ4xBS81H50P6t1iEKBv3tuO0f10EN9TeboSlamV9WfLcAV9bAt
	MXFilSC3ziVjwQ2iPzHU+v5aZK7qXlAiZ5VrkQNrpbIPWr25N1v0elPk8acINyJXLEZIIlF4AxV
	JyNSO730guLc8DAQpDyj5Kho1zK0+WuFdwlo+KZtUAtPsj3BSpihtMQAIMG3abyQnuXMWr8w/HR
	o23+aITPcMWWNRdXP3pP80RhEu2ft0kaQiAOAXhquyJNXUFpF1xc3nQ11bMn26zXxxT5DVH9Ag4
	csT/7nvBEx+ROspSP2uz1XqK6CxvRDiwJFMZx9vQiswSdNFlhYVzOUqnd4/hLwxEcbY//5Pt1uU
	hUIwKd3e3M7+iUWgjuGzqXwWGijrLgMF76Vx9A2UApwYzy+v8DabgOlnFtVqOJly4sJ16Cw0om0
	4iTQ5zG7n70Gb9GWu9EqkM/OwkiOqF7hnevzA7BRV3JQFzaCI/hUWGOeMCGy+lxvy/xWuYa7Uzy
	6bH0Psj4wlrSW60OQnL0m4U0tphY5xKRQDkEP7iEK1sHbD5vUfmiWHeGvJOPM7kST2vOH6wi6Hc
	XiMczGRiNmw2nL07rIAjKP2Gm8qSVRlEBd1ozJFLkxubT10rwNcccxfiEkJ6M9dV3YMhghGGMeO
	859UCDUkaUPdZwZTP5PuVA+a8f/bvovxbwHZQhhhKN4Dno4RQbDlHbVQvZ5VcIhc/phn2nQ6svP
	w7z
X-Received: by 2002:a05:6871:3856:b0:485:d31b:7764 with SMTP id 586e51a60fabf-5121f6e9e78mr460257fac.34.1797654806139;
        Fri, 18 Dec 2026 20:33:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 21:33:00 -0700
Subject: [PATCH v18 10/15] serial: 8250_omap: quiesce DMA IRQ handling
 before shutdown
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
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-10-02f62c3f636f@gmail.com>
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

A pending UART interrupt can re-enable receive interrupts or restore
TIMEOUT_BEHAVE after shutdown clears IER and EFR2. Draining the IRQ
before releasing DMA resources does not undo those register writes.

The shutdown gate already blocks new DMA submissions. Check it in
the IRQ handler under the port lock as well, before processing RX
or changing the interrupt mask.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: 9e91597f2423 ("serial: 8250_omap: provide complete custom startup & shutdown callbacks")
Fixes: c26389f998a8 ("serial: 8250: 8250_omap: Add DMA support for UARTs on K3 SoCs")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index dbbba5af69f8..e1fc84cebfb1 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -820,8 +820,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	flush_work(&priv->qos_work);
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
@@ -839,8 +837,11 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
+	/* An in-flight handler may still be using up->dma. */
 	disable_irq(port->irq);
 
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 	/* Discarding RX bypasses the normal end-of-transfer unmask. */
 	if (priv->habit & UART_HAS_RHR_IT_DIS)
 		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
@@ -1344,6 +1345,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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


