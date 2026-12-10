Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A56606A339
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 21:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4KV1ll5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlmHV39m2z2xjP;
	Fri, 11 Dec 2026 08:36:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796938598;
	cv=none; b=jN968HJ/Wu3ru7gdMKmOvbRw7QKBzNJiTHEOpMSCxwTI4NuzT7Vj5F0WXPscEGu4ChOBWQMWRe5nDdlSOGQCFvO2bsvqc+ep4KBAHCJmCrOnDdugMXSGwmbP8r9XdnxGIGFl49VF2JoWnBVFO+fYrAUN9+Vx66JAL5T2be8r6nmo/NN27Cj464KB07w6U3nyWgLgGZYwM86QgXs5tMfbo5vdzxNyCZ1PBzWwrrsE3fdgD6L9ZgvqE/W7mGdqxPr4uX3bcO/sLegTL8dlK9grdyKEUNsXT4AH7OGJI6elVjYV9jFUY11U6pWaxsm3zxksBTrskPC+uguslmdbxjVqNw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796938598; c=relaxed/relaxed;
	bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=PBwwyTQ6EkYHeQrJLh5FZqdoBuMzZal4zCwaF1L4ROs5JSksc6iHN0p5UhickkTjUesJyCFYz4S4UJQ05saWSkcGeILbhMi+LUiNLVZCYiB02vyUXmfJhN7WbtAQ//g6rWWkgwofi0xovWJb0AxkrdgsVxPRWzRuJQBhCbcRNRhqpZunfK4InE5V2jRx72AJeyoq35sguJJPIPBNXFugN8yowXzl070bI5NssDAHstq9hDJFUGTEjVaE2gqjrqFgL2YnqbQgaG745955V/8UUKAmFlakRUgTL9j7cc40GZJD59WrVvPsYN8g7mNL+OmptMFDGOL29PoToSALbsiCqg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4KV1ll5; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4KV1ll5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com [IPv6:2607:f8b0:4864:20::c29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlmHS4rSzz2xgv
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 08:36:36 +1100 (AEDT)
Received: by mail-oo1-xc29.google.com with SMTP id 006d021491bc7-71c3e90bf4cso234631eaf.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 13:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938594; x=1797543394; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=n4KV1ll5U85ZdKssfq1swMZP1rVVMKApm1Z6u4RT9RGbOkov61mZjr6EcvdYmuAmSS
         3JteuU5s4jj2ckbsabhnXPvE5V+JnSBXThi7rXNpt08M0E7PrcDRyFRhhkI2ReCJ/Mnu
         0rbQhXi396Bw0FCjTxh0/i/OARhfe7bt8WEcL0+sXQeGrm/oAOFQ4gAErZwlvml3sdag
         C1FwST1aGL+Da4cecpsDKWdA+wqrmRJXbqZyX93yhyVnAa0C5A6cC11eaeMdXNfMe4+M
         2ZXu/mAu4P3E/atHoSBac7TUrd07k5GS1K65il+dD0v7SFZPWdsnf+wK1VNezdjglugw
         VQlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938594; x=1797543394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lUFOS0EpDqqPp2A1k4lUhb7TCjldsQ9k9BlKslpSto=;
        b=B4KzdVzx0Ezc6s/xGGNhwgeGjAym1wx2BtC2jpCbdql/nAZUPi60omCItyzPG/sVDy
         clISZxaCrykECw12gCCd+74kdjBJw6Wb7LXcaD2VslLxSlsGpjTI2fPjPOLlc+iWpBoO
         NBmywVr1XvtU5euMkzDgPJBYdDmK6cZSxAspe99swse19LSUZFrfzL2lCXiyoAAKVBOI
         VYTwY0xMFquwGnfmROnv6eS+xtgcTwPmkVZVGOgfqE6KTBZK5kGLsMigs27jLA8Fk4Vq
         +amN5bv7DropqLsvhV3MDp5ixatGq7X6R7t/d337llngvf487XQLbHk9QhaPgNSWPsSV
         5T+Q==
X-Forwarded-Encrypted: i=1; AL+hErE/Wnc37WU5q1GcGDuypMxVxIW6D3GGMG7EFw6QIDYvKQV5IRNRsQoqi1imeDcDMhHFCZCKmpglwRHaO3c=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/1kCEkvYfqc0XUnc5p/p8PTyErYqTs1Pwfh6Jf0JKDFBjs22Pn
	QcKi6zzHz6gK/bilkJt/9Gpr2m+xIV8wWeD0TTjBYLHC2PYBMvAZD1KF
X-Gm-Gg: AZFdTZc0R1cZyWgalZnq5no4d9NtVfrB+h0gJtUMUUFi1JBVMepQKVwlu4fzlbqDEuA
	W338syeag2AwwSVXXZL/zWZ1BWgtPLl8yfzCooegb1D7/OhSjRa1OhYPi07IzcavIABi4LMYO2x
	ZFJ4zNJem8Kw6PVaWxiiGe/cXXWnGHCWo1Kekb/lb0EQSRy1lCsj13BEckkWhRl4coyq7BufL62
	bp0ZnNWV9/OXuLj6dh8b2wQe+kbM9tUw1t1kH8/GILFhg7THw9nTw4IHhAZscVtuvgQYa/xDwKV
	Qtxo0FrmWsG05UEXFwdUwrZw9YSxCLF73FJ+HHQ21YWR+Ni4CrSRi41tp/Miw5BTSXQkMFsvPA2
	cNds8subj3dV4iUUggtxWFEXkLhIsjJIv9/SsDd7pHMEdZsbs4XtVcsGuxrdjAMEr7eSLNnP4FS
	rcFLiKzjAUvr9lRAbYMSbNRDKmgziXYIzYqzSYWohwei4g/YyDgO1Jtfz+ZMqY+O/PVH33oMAVy
	WaJ9ytYXPZXgPNw9izRrQvhPmAzHDTG22f/8jBEvVZ+Mrv2UiacqhS1sX4FF2bO4wCYkhGDRVKR
	M24e0iGRWe8gu76Db0ktyg2ncNYqpulnedntUZWm46WhS/PwRoUoCizbS2RZjrZlO07QIRUCUj1
	XHKiuflICuBspV2Psedi5U19azKHA7yzSOgiR6PtZotnopYcTdt/oCDZfXYZy1ppJD2f9uu/j6+
	c4VCLxZO4fZ8RufKOYZ2HIWkOoFpAVF9CJRVqphk1DmgSOS++q+5HNQPtSc/UPSo3wsszY1okkr
	aXXmLAxAvQg9ysMyIyTnjSgjQ==
X-Received: by 2002:a05:6820:290a:b0:71a:ed81:a2e4 with SMTP id 006d021491bc7-71c4cd5986fmr355956eaf.12.1796938594127;
        Thu, 10 Dec 2026 13:36:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:24 -0700
Subject: [PATCH v16 1/8] serial: 8250_omap: separate locked TX DMA
 completion processing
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
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-1-1c9fbfa68c5e@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TX cancellation will need to finish a flushed transfer from process
context with the port lock already held. Calling the DMA callback
there would acquire the same lock a second time.

Move FIFO accounting, delayed register restore and THRI handling to a
typed helper and assert that the caller holds the port lock. Keep the
lock acquisition and shutdown check in the DMA callback.

Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 4484bc25df66..f89eaf9962e5 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1080,17 +1080,14 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 
 static int omap_8250_tx_dma(struct uart_8250_port *p);
 
-static void omap_8250_dma_tx_complete(void *param)
+static void omap_8250_tx_dma_complete(struct uart_8250_port *p)
 {
-	struct uart_8250_port	*p = param;
 	struct uart_8250_dma	*dma = p->dma;
 	struct tty_port		*tport = &p->port.state->port;
 	bool			en_thri = false;
 	struct omap8250_priv	*priv = p->port.private_data;
 
-	guard(uart_port_lock_irqsave)(&p->port);
-	if (dma->shutting_down)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
 
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
@@ -1123,6 +1120,18 @@ static void omap_8250_dma_tx_complete(void *param)
 	}
 }
 
+static void omap_8250_tx_dma_complete_cb(void *param)
+{
+	struct uart_8250_port *p = param;
+	struct uart_8250_dma *dma = p->dma;
+
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (dma->shutting_down)
+		return;
+	omap_8250_tx_dma_complete(p);
+}
+
 static int omap_8250_tx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
@@ -1159,11 +1168,11 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 		 * the DMA transfer. For transfers smaller than four bytes we
 		 * don't bother doing DMA at all. It seem not matter if there
 		 * are still bytes in the FIFO from the last transfer (in case
-		 * we got here directly from omap_8250_dma_tx_complete()). Bytes
+		 * we got here directly from omap_8250_tx_dma_complete()). Bytes
 		 * leaving the FIFO seem not to trigger the DMA transfer. It is
 		 * really the byte that we put into the FIFO.
 		 * If the FIFO is already full then we most likely got here from
-		 * omap_8250_dma_tx_complete(). And this means the DMA engine
+		 * omap_8250_tx_dma_complete(). And this means the DMA engine
 		 * just completed its work. We don't have to wait the complete
 		 * 86us at 115200,8n1 but around 60us (not to mention lower
 		 * baudrates). So in that case we take the interrupt and try
@@ -1202,7 +1211,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	dma->tx_size = sg_dma_len(&sg);
 	dma->tx_running = 1;
 
-	desc->callback = omap_8250_dma_tx_complete;
+	desc->callback = omap_8250_tx_dma_complete_cb;
 	desc->callback_param = p;
 
 	dma->tx_cookie = dmaengine_submit(desc);

-- 
2.53.0


