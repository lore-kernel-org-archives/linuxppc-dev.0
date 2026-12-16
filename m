Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28DD606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 05:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQXavg1S
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq3122NHVz3cd1;
	Wed, 16 Dec 2026 16:50:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::32"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797400230;
	cv=none; b=kKaDdk2EVpQo4WcFsQDLnJdElo6/MERQMSuXNrIIQRrC/GmzI5RUP+hQ4xuqE7ZQOeWNV0kKe4D3Z1YDSxjmr0Dd0TvjAzU8R0CNtqAzams2Nd7rh2ayy3kwNKaF3/J8wGtUP4k80AxmKHpfg6//R0ydPyoBMaBW9F+Gxh1Cme7Rn+GJoN43AUL4kkOghUmFwixI8Utdp6h2mExTW8QBEDHQ2mdrvx4KiJoeGCyJoAmHsPF5jPovulL6WkJzrKcTSVEfqNN9H2/Hz4WcYLSERVetBtaQh+W9DlVZtitzA2D4EP1FbM2YRI9Qa9Su3Q68Ba2HZhfyo1CtJbQWWaE1vg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797400230; c=relaxed/relaxed;
	bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=Ep07HEZkrBqmpdQckq7foI9H2rh9Hcrc0zLj2UYzbw4+iRmCXFs15AJmbits58kWy4iiKfRLiOmtFNtmyo4pR4HMDXrY1kQoBilSI6bdcCXyAoWQIsXhkCgAWUnSctLX+I8OvD4gRs8glBmUYgghe2oi5K3q9Mhs2MxQu9qe6y/i6imozce9uf/td+VbLCu3/CPSyIua1STC5AJ2f9NFJWhptjvYW/opj6pd+EQ4fvgUqTrKllgpYtrPJGNaoJFdOS7x/kZD9gmlIr+vxTgVfM6qOLTuUe30TDo4PnwAzOLn9fekd6kKfj9q/Bb1/KRNHt8YLROX9P9Oobw6QJLZIw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQXavg1S; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::32; helo=mail-oa1-x32.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQXavg1S;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::32; helo=mail-oa1-x32.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x32.google.com (mail-oa1-x32.google.com [IPv6:2001:4860:4864:20::32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq3112lFdz3cRB
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 16:50:29 +1100 (AEDT)
Received: by mail-oa1-x32.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so680336fac.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 21:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400227; x=1798005027; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
        b=YQXavg1SMi2mulqlyAfSmq+Yg5bOHjHeu3givt25Zc6bCgKWF3WSQteSHcdIZtkCdw
         XLhrUz6SIgKDGkzSeDQ8JqSfc7Zm/3ctxSkqxNVIJ63nxdkHzCy04AqrE7nTpy/NRrE3
         PFSVHhUDqaVm1Rg3T2hmoFJK00SXDHRkU9TkDLrbiUgYbBM0cO378qrPcke6pRiJl4i3
         jBkt+qUelIWcsL26xnEaRjNbNYsPLwoIe1dtXid1Q48vmiU/FEfIHn2YMsN8GaoSC4fx
         OTD/uxR94+5wW8kCrHGSNXJnVzY6N9RFN8EwxHoyq4Hda4NFISQnA/EuwcMquclewi+w
         rLlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400227; x=1798005027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
        b=eWfhXTV0qnWltnb04zqpjvnyW6r30IA0gNyn1RszbkkAdNCIIUhqtRic3An9Juyj9B
         YUQ2d4KXPUjsEdJea+Lm7BdQWIEkn438kLRsnZkiRfDM55y4cwcBKw0myPVN0OgfzSa+
         yWLqVFgT4TfBuaOvUDhn5R9FdWZNtzmqINJfZX1bC2kr2mUil8QVzy6Z9bpYsCQLf2Xr
         cUQ9FQWX53qBnQr30AgboH/ZxOGYSjEn7ps9JSPedQ6mHb1wUkoy00fcamk/VV4EqmGE
         QvYyuAfYnJdJHqlx6Vmv5AX5wGcJXF492chzHAopt1nPNkQfMn93QyQ988dCIv5/8yTP
         pGYg==
X-Forwarded-Encrypted: i=1; AL+hErHuUFYs/M4q1stH+jtVCITxfiK9Z/Uj8aFI/NdiO3x2hwbsW34d2bEgJB0QiK1MV3bpYNaCozk9MyphbVY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHcT2E52qDxiVuL9ED5xW7KqyxlqhW8pzyFvZB2Aqsox3NYFw2S
	g++hAeBKIZZC9r2q5PlUQYB5fAj/+aPrnWdwOklotx6fmnYUSIfS7of6
X-Gm-Gg: AZFdTZdg4OxZzPZCKQ/3lEp5G6NhD+NeQ4/wQ9kfGWs7O01q+s343gcT2KgZ8fp/qHb
	ox4HHtcIunM/2LHT5uIC1T3oATuHdsK05OVYMyCP42RSeMI30Jt5UdY/JYhA4E7C0Hgn4ferXst
	wFtCVf06K7TlvsLYCGoFgCsmI8mesfNfbRktkl14VX0tvWfg9C2vTkIlbQhVvfk0FyXEfnBgxsc
	0KXtC6oL1Dg3sNFFTc24DrKlYnnd+MNKOSlk2GpYlRWLGuOGhGlFfQFNnoQgrYBpveHLRC0Ignz
	xV933PgIOigYOCe3l+CqRXQoxS05c4sbxIOd0XIKX1SkFB1aQNRD29cYsEs+6ums4/NexYDal19
	F8WVddToC6M7CD84+zJZDDaQvvJZI1vAbus8qAH2QmcXepZk8g2mKdHBqZ47Om8PiAa5FR/aUTV
	PZEic68mGwLkjjTnAi9AxSZVhXIeDSRyN04GMXd2Vxqz/PuxxuG8sOO4hqPq2qSqdvEK5IAfHP2
	iEwhguVQ0TAOwyhN0vjzeYpnjZyM9wAJ3YamO6ddE9Seb3Pt+JgzfCqHwp50Qsuq8KuhxDkVTzT
	pzgQk9ikEmyclkaqqK6KdxIW3E86gWKP66sz5rtlrLCN5YkxhvADJhQpi5Dc2cKtuwZY1GJx9fW
	qqqZyVrW7uD/c+6hYDVSS8VshWS+JUoWhQC0NmKDbvjobI8JWWuXbJlsT4ZaA6YIc+fW7JdBV36
	8BIoSckUNKYdzMClJtOg74x9IzbRMdz+pQIDbPGPAo4rcXuoglr+2EgYHxpoaHVr0f4LeG4uX0Y
	RQ=
X-Received: by 2002:a05:6870:d40c:b0:4a7:4a7a:1e27 with SMTP id 586e51a60fabf-509288cd091mr1431151fac.48.1797400227084;
        Tue, 15 Dec 2026 21:50:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:13 -0700
Subject: [PATCH v17 4/9] serial: 8250_omap: quiesce DMA IRQ handling before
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-4-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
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
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A pending UART interrupt can restart RX DMA after the final flush or
restore TIMEOUT_BEHAVE after shutdown has cleared EFR2. Draining the IRQ
before releasing DMA resources does not undo those register writes.

Check the existing DMA shutdown gate under the port lock in the IRQ
handler so a queued interrupt cannot restart receive processing after
the final flush.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 818524da0d7c..6bc147769682 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -789,8 +789,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	flush_work(&priv->qos_work);
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
@@ -804,8 +802,12 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
+	/* An in-flight handler may still be using up->dma. */
 	disable_irq(port->irq);
 
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
+
 	serial8250_release_dma(up);
 	up->dma = NULL;
 
@@ -1302,6 +1304,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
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


