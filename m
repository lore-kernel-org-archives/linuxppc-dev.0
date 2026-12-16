Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 599C0606A329
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 05:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0YNOfsj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq30w5R11z3cJr;
	Wed, 16 Dec 2026 16:50:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::2b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797400224;
	cv=none; b=ok8HTkVPI1gi363sSfETJpXL4kkGA0p4TgetL+/6utRcynb710bp/mhR5Owcnga5fQM7U8M0W19CKAsbRL2VP2hqiDmDUzlOXWaEnEYvyieD7QHkYLJSZD68RkwTSxt5bSDdWQ0XQM/m6GZv4Fzoi5ikszuaHJsWppLRR4idDheRBP8D0M2VTaE29al/5zw/D815JaKdQbTDxdzzS2hQ/NoEigvql8n37qHQy2pHhFK/oCe54zLhzn7M3BitXtAnaRiOgPGHj6wrNBNRyMZOeQLhRsDzKY6HwBA/LhXWtuntAYxUM5qtpgFh30D1Sq4wC/U338xh2lE9n16ojudwBg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797400224; c=relaxed/relaxed;
	bh=vYAgneHIjY5gOP7gq354X5ap/08EvR0AxP6l5fCg0dE=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=NFHyBBVfcFtQ0M2IKXnydrNR8G+fS5QEARb4cKLxvPGU14qIeUnocVjlbD2/hFOom1wrFgUo3+cu4W837sPIHnDZ7LDq9kL3UgRdfxtuaQNw9ieuGlmU7pVwDR2zVhVrhjX8cphr/t7x3ex8bXN64ElD1UbnENnTUU2W3oWpz20UOoJwBwaRLlabdXH7nycz47VzERspi8P55dfQVwzVVqbzeqjW8B2z5kgNFddoNqxShzzhWRTq+se7tU1syWJdxsSSiaR4+dsJlJI27I4UUYEMAVFR8e3YBzk9ES5CWPAHKwf998/DzAYYS9mk4MZjmYaJ3BQw7aKXtPGWGropRQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0YNOfsj; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0YNOfsj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com [IPv6:2001:4860:4864:20::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq30t6cg9z30TY
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 16:50:22 +1100 (AEDT)
Received: by mail-oa1-x2b.google.com with SMTP id 586e51a60fabf-4911df1e196so872650fac.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 21:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400220; x=1798005020; darn=lists.ozlabs.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vYAgneHIjY5gOP7gq354X5ap/08EvR0AxP6l5fCg0dE=;
        b=Z0YNOfsjjr/taznZ7xSTHLHdtwgz5VLuavvPrsxsTVuBQEwrxmw5zGfpghHvjGLpCL
         EH6EhR6PijYMkTfBylkQJ1GlGHl9cBXkr+feJ0888BvvGW7b7iip1w7XCHwgQGZoQe1f
         uVr/cqQ3wy3hy7fL2fYAMLPS/+u6LZzPcu+BDivbwJdGOjQn8uwy6cG4cc0in4dgwDTr
         o+g6dTlqTTlySYypCAx8q7CuSjhDHkvSBgMlWkzUCPlE6feWqhS+bBcD9A1T+5QrP5D9
         G1wq7hmz8tpjmD741WDGA18Vhx7af0ZcnfwkXsrmVRcGhVULbx41h7aBEUyRjpzFagO4
         dP4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400220; x=1798005020;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vYAgneHIjY5gOP7gq354X5ap/08EvR0AxP6l5fCg0dE=;
        b=DNRI6fvnsthCiHuYItwzeK9n+qJ/IT0sLUTvUBGQpf9NiVnpRLmbqrbhnAFQc5tZDF
         VpoHiPoi5Ha8+bE/rImwNsVgjm943H9UHyX8PcksE9JKXiDYQTNGbjIArNu9IWm/H9Yg
         +rUf/Dp62tfIAqCd5k/M/5KWy4BwPWxL7pkj0jn0Tnz4ddQwgX+yiJffMjfYQQ9tukhh
         W4Mhm6JJ0WEwz8z+zF0jqD0/Xl7jiVsGYhIqzOv+YfZgKkLtWCzSfBxsxRzhZna38t/e
         4BWaJFGxHBps1Ked7oQTTP8pbLskzKKPzECSzpxtOjFX4QMdmeJDO6yvKfKHYX4+1Hpl
         r3fA==
X-Forwarded-Encrypted: i=1; AL+hErEqWV0QdnHm47L9re3I42sRxMYG0yPPiGU2qi72hmNcXZxAzweGA/3dM6uxBbuAFUWpgmOnKdjqYcL3N4g=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uELsfSCFCJVUw+3tsUTmdN5/IXeni3MC5+rK/S4IfYxFg5Y+K+X
	1g8xJi/whmm0LcMaEyOTFnHGttIdqnOvRrb9U2g14Wm1gJiQ3o/0UHJE
X-Gm-Gg: AZFdTZf/EbCgXDw7aLoECJaNdI3KcPaS6ikwq8a1EXn9qVn9xY0TYEIeynyPzdEFAZe
	QvXk8tg/ZHCQjA0VYGwnjTxcbN3cxPGRTX+8AT3tJ+PCdi3mnXnidFPAnDZgVbFBlaA+vaQ2Hz0
	cJ5SgC1O27TzNJNNOT+lABEOyIrayeP8XfblBvzcKBMfJYWSfEWyZF7vihfl0ma6RbxLWhPD0u4
	SyiZiDIoXj06L2+v8F5ODaxe/tXLKgng/ViDgySDGB9Rx54kyyvH16F4tdRCSWi9DCIir/DQ1xF
	BwmkTdnA68485U3210F+bUSyQ8Gq/tcDXZ5eLRE9gN0VW8zpntagRfxRcRJuSnGlDV8XfuJUNef
	N+is1wGst9SUKfASwEZXLrKcmiOjK5fRjDvmpgPgquGil02tIr4JhF/ui3ns8Y1aeUkAzoaMgtD
	rnswG5OL1Qt/pasG/QAIuBUD7P/L/LaJwNgZdJrzLL25hP8mH658QMe3zSWv+bxSyqT7Q2ox055
	cI7SfQdzd3cjcuzmpClAdk2xVXk8BzhiZc9VvCVyvfdt3xA9LgL+hXNdrRHJduSmBkgEYe2Xbp2
	bBzClXO7+RAI1Clgctk5ksIelfQ2qNsEKbeF7p0nH+FAWeiP8UG3NwDxR4bHYlBdIolQAqYIfpc
	f44l8sWirthnRVUVwL8yw/pGK2Exa7YvV08qPN+jPI9z9SP/zeKuqVjnyoUFwb3isd2e4Dhy3FP
	iDgVPURXJ53TaCWisCOY3VKLoPhU2ZhI2DeDC8wK2QcykWFrRbyWXqsJBIh4mr12zJ492ZXb7jp
	EM=
X-Received: by 2002:a05:6870:ac96:b0:4c5:9caa:8286 with SMTP id 586e51a60fabf-509251bfabdmr1185724fac.48.1797400219524;
        Tue, 15 Dec 2026 21:50:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v17 0/9] serial: 8250: serialize DMA cancellation with
 buffer reuse
Date: Tue, 15 Dec 2026 22:50:09 -0700
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WW224jNwyGXyXwdR2LlChRuep7FL0QKcp2N6e1J
 0EWi7x7OUnROmMUmB0bNjQWP/Hwk+Ofm7Odjnbe3N383Jzs9Xg+Pj36AspvNxs9tMe9bY/db2w
 wYIaAsD2/yMNx2s527X7LSGHbH9pW26Pa/fYVtoKBByfjqrBxzPPJxvHt44w//vxcO+Mv02nmz
 juknW0rJycc5lu+4WTfd/97QvmH6pte3OHpE/1J0acH9+7uJqeGFGPHki2W6ldUogoClqkMyZJ
 YYeC/x08ns7ubwzQ9n+92u/1xuv1mp0e7v3067XfPL7I768Pu/vj48rb7/GHes9ufbP/tsJumH
 7e+vPHv7aO9TR8OtkkPnry7G4XWyKxCjAGspNyGqeQxYg8ctWccuUSCr1a1pgAN4iCt0KJBK0z
 WrUNid72Hgol7lK9WReooFih69G3kym5AgxpRiuSv3odKpL6wCtYwkZWaQ+kNiDxBWUrL0Chr1
 DhE1eyrVY55UNUeyN3vZoEh9FYBC5QSQxF3videeJg4UzWy4ZENiaX0IIVgeCqChm4p14oZ9au
 VwWi5ZN8HhGrUTEIKmjly0cLWQyomHBZx1d5DjcPPIUNKHmDovmLmMtogkJxGTWVh1UVSSNIGD
 M5QGXXkltxL6rGqF48SI8ZFNmobJQDMqQuZtLUQBnYx75qaNApx1r48S8TV4HU1MamReVQihaq
 UO1czNCkMIvzVigA4tShoGhuk5OjSIRhRANbAmFoZpS4yH6lwla4aoptTwZxDVOwGysbJNSCBS
 lhoQyhb1wbVsZbZ9TU8d5VJugkycu1INBb1Kui1r4aOrKAqVDyfoXnekQUQ3N2MnrGFNloC0W4
 N0PvEUwy5uo5LY5dR8vR3D5EkLc7KFLKfJhiTelRemzJGAktefM8iY4OWYtzM0+dwPE9Ppx8fA
 +8VPgbH+tHm77C1YShcB8YQf98/tOP9rU+dD/grXgJxBRAdGJitEVjkCktgvATGFcDowF5cR5Y
 01YhLYPpVYJpDLlRdJhz9cwmkS2BaASQH+gDAmrki9ysP868CswPziNnnCgzKeQksl8CyAlhmD
 5maJ0i879MSyJfAugLIDvR+oCwtElpfAut/QCeuANbZQ/Dh25rXJfESCOGSyGuUHeY6Z2+d3qW
 SXCkR4BK5JmqYu8UfEmmeHzn2q8LARbv4tQaJH+KJyVOpPnboChkvkWv0DXPHCPufAjcpplcCh
 4uWwbBGkDD3jGRXoymHWq7qDXSJXCNJmLuGa2vYk2ZIeoW8aBv0Yq5Azn0DWof4o5WVvgT+/v7
 +N1Gh7JAcCgAA
X-Change-ID: 20261021-submit-serial-8250-dma-cancel-v1-b208f84e89c1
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reserve canceled transmit and receive storage until DMA and its completion
callbacks have retired. Serial-core write backpressure protects a flushed
TX FIFO while normal transfers continue to DMA directly from that FIFO.

The preparatory patches share TX completion between generic 8250 and
OMAP, serialize asynchronous write wakeups, and fix OMAP RX locking and
shutdown ordering. Serial-core reservation helpers protect TX storage.
Flushing empties the logical queue immediately. While the old transfer owns
its storage, write_room() reports zero and write-ready notifications wait for
retirement. Failed termination retains the reservation until normal
completion, without advancing the reset FIFO. DMA retirement releases the
reservation independently of port readiness. Serial core keeps writes and
write-ready notifications gated during shutdown until successful startup
or resume. Flushes still notify threads waiting for the logical FIFO to
empty, independently of whether its storage can be reused.

RX delivers paused data before the PIO fallback and retires callbacks in
process context. Track FIFO access separately from buffer retirement so
PIO and the DesignWare empty-FIFO timeout handling can run once DMA has
released the FIFO. Initially retry ambiguous pause failures so a successful
pause or reported completion can make the buffer stable. Keep receive interrupts
masked meanwhile, preserving the requested enables in the IER shadow.
Back off pause retries from 1 ms and use synchronous termination after a
one-second retry budget. Report the discarded pending payload and allow new
RX DMA after the old transfer and callbacks have retired. Keep ownership
and RX masking while failed termination retries back off to one second;
completion and shutdown wake the worker immediately. Reset retry state for
each flush. Explicitly unsupported pause and confirmed DMA errors retain
the PIO fallback until reopen. Shutdown excludes new retirement work before
releasing the channels.

Shutdown disconnects callbacks from the port and releases each channel
that stops successfully. If a channel fails to stop, keep its mapping and
storage alive and retry from delayed work. This lets shutdown return
without waiting indefinitely for the provider to recover. Keep the UART
unavailable until the old DMA can no longer access its FIFO.

DMA providers must drain completion callbacks before the serial driver
can release their storage. The classic DesignWare synchronization series
[0], DW AXI stop and pause series [1], and Tegra pause capability fix [2]
are tracked separately.

Apply the combined 8250 fixes v2 [3] and the serport write-wakeup
deferral [4] on tty-next first. The serport fix is in input/next as
4a3ba07716bd but is not yet in tty-next. The last prerequisite ID
identifies the posted v2 of that patch.

[0] https://lore.kernel.org/r/20261121-submit-dw-dma-synchronize-v1-v12-0-f51eb635209d@gmail.com/
[1] https://lore.kernel.org/r/20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com/
[2] https://lore.kernel.org/r/20261109-submit-tegra186-dma-pause-caps-v1-v2-1-accf568bf0cc@gmail.com/
[3] https://lore.kernel.org/r/20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com/
[4] https://lore.kernel.org/r/20261028-submit-serport-write-wakeup-v1-v2-1-c05d96259985@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v17:
- Keep full contiguous Atmel DMA and PDC TX spans on non-coherent
  systems while synchronizing only the bytes to transmit.
- Rebase on tty-next with the combined 8250 fixes v2 and serport v2.
  Share the TX completion callback and extend the existing flush worker
  to reserve FIFO storage on all DMA ports. Synchronize the occupied
  ranges after preparing the descriptor and before submitting it.
- Collect stable RX data under the port lock before shutdown and ignore
  callbacks for terminated transfers. Keep DesignWare divisor changes
  out of RX recovery while the channel still owns the FIFO.
- Queue RX retirement on system_long_wq for sleepable retries.
- Move DMA callback entry into 8250_base. Disconnect callbacks and
  defer cleanup of channels that fail to stop instead of retrying
  under the serial locks.
- Link to v16: https://patch.msgid.link/20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com

Changes in v16:
- Batch Atmel PIO receive and release the port lock for SysRq. Allow two
  TX writes on non-FIFO ports when TXRDY permits; limit DMA and PDC TX
  spans only on mappings that require cache synchronization.
- Retry OMAP runtime suspend after port-lock contention even when the
  autosuspend delay is zero. Drain the retry work before removing the port.
- Restart a queued XON/XOFF at startup or when a CTS stop is lifted,
  even if ordinary output remains software-stopped.
- Document what a permanently stuck DMA channel can block during teardown.
- Rebase on tty-next. Drop the MA35D1 TX locking change: the upstream
  interrupt handler now holds the port lock across transmit_chars().
- Link to v15: https://patch.msgid.link/20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com

Changes in v15:
- Use irq_work for DECstation console TX restarts, let interrupts run
  during the SB1250 drain, and narrow Atmel's IRQ-off sections. Keep
  Atmel PDC RX interrupts masked when half-duplex TX has stopped RX.
- Serialize OMAP RX with the port lock alone. Defer runtime suspend
  before touching the UART if the lock is busy.
- Gate CTS and runtime-PM TX restarts on FIFO ownership and port
  readiness. Report no write room after port detachment.
- Wake writers once per flushed transfer, after restoring OMAP
  registers. Keep the RS485 console path independent of DMA state.
- Link to v14: https://patch.msgid.link/20261204-submit-serial-8250-dma-cancel-v1-v14-0-b691fec8097d@gmail.com

Changes in v14:
- Rebase the TX reservation checks onto the split runtime-PM start path.
  Keep high-priority flow-control characters on the upstream PM path.
- Drop the independent BUSY-safe divisor fix from the prerequisites.
- Refresh the references to the DesignWare DMA provider series.
- Link to v13: https://patch.msgid.link/20261113-submit-serial-8250-dma-cancel-v1-v13-0-b857f2617ece@gmail.com

Changes in v13:
- Extract the locked RX flush retry step and tie the timeout diagnostic
  directly to the failed attempt, following Andy's review.
- Share the initial and repeated DMA termination calls in a do/while loop,
  retaining each channel's successful retirement and the retry timing.
- Group the serial-core transmit declarations after the write-wakeup helper
  and add the requested spacing before the DZ port-lock guard.
- Reference the posted DW AXI termination and pause fixes v5.
- Link to v12: https://patch.msgid.link/20261111-submit-serial-8250-dma-cancel-v1-v12-0-9e3456bc2555@gmail.com

Changes in v12:
- Move the OMAP EFR2 clear after IRQ draining so DMA handlers and the PIO
  timeout workaround cannot restore timeout behavior during shutdown.
- Collect Raul's Reviewed-by for RX DMA retirement.
- Link to v11: https://patch.msgid.link/20261109-submit-serial-8250-dma-cancel-v1-v11-0-6364edca63d6@gmail.com

Changes in v11:
- Bound ambiguous RX pause retries to one second, then stop and drain the
  old transfer before permitting new RX DMA, following Raul's proposal.
  Report the discarded payload without disabling DMA until reopen.
- Retry failed synchronous RX termination with exponential backoff, keeping
  FIFO and buffer ownership reserved and allowing shutdown to take over.
- Handle explicitly unsupported pause immediately and reference the latest
  posted provider synchronization, stop/pause and capability fixes.
- Keep the SB1250 modem-change condition on one line and use __set_bit()
  for the SCCNXP wakeup bitmap, following Andy's review.
- Collect Raul's Reviewed-by for retaining DMA resources on termination
  failure.
- Link to v10: https://patch.msgid.link/20261108-submit-serial-8250-dma-cancel-v1-v10-0-e6227ddb95b1@gmail.com

Changes in v10:
- Rebase onto tty-next at 6628e7d4c6b2, retaining the latest posted versions
  of the prerequisites.
- Warn once per stalled RX flush without a shared rate limit, so concurrent
  stalls on different ports and later stalls on the same port are reported.
- Remove OMAP shutdown notifications for the unused generic RX pause worker.
- Use consistent TX cancellation predicates and the shared RX-running helper,
  simplify condition formatting, and describe OMAP locking with Context:.
- Spell retry intervals as explicit multiples of the time-unit constants.
- Use the public bitmap header for SCCNXP wakeup iteration and leave the
  unrelated event-handler iterator type unchanged.
- Share and document the low-water write-wakeup check used by serial-core
  readiness and generic 8250/OMAP TX DMA completion.
- Explain why ambiguous pause failures retain the transfer instead of using
  timeout-triggered PIO recovery, distinguishing data preservation from
  termination safety and documenting the possible indefinite RX stall.
- Track final-termination progress reporting separately for each teardown,
  reporting ongoing failures at five-second intervals without a shared
  rate limiter. Keep the initial failure and recovery reports
  unconditional.
- Collect Raul's Reviewed-by tags for the first six patches.
- Link to v9: https://patch.msgid.link/20261102-submit-serial-8250-dma-cancel-v1-v9-0-9159caade148@gmail.com

Changes in v9:
- Back off pending RX pause retries from 1 ms to one second, wake the worker
  on completion and shutdown, and report prolonged stalls once per flush
  through a rate-limited warning. Reset the delay for each new flush.
- Lock ST ASC startup's transmit servicing and RX interrupt enable after
  requesting the IRQ, covering write wakeups from an empty FIFO as well.
- Wake logical-FIFO drain waiters after a flush even while TX storage is
  reserved or the port is not ready, keeping line-discipline write-ready
  callbacks deferred until writes are allowed.
- Use plain port locking where interrupt context or an enclosing IRQ-saving
  lock already supplies the required exclusion, retaining IRQ-saving locks
  in workers, tasklets and mixed-context callers.
- Separate OMAP RX completion/flush locking and shutdown IRQ draining into
  two preparatory fixes, with their own rationale and Fixes tags.
- Place the new delay header before the existing include block.
- Back off failed final DMA termination retries from 1 ms to a one-second
  cap. Report the initial failure, rate-limit ongoing failures with elapsed
  time and current RX/TX errors, and report successful recovery.
- Link to v8: https://patch.msgid.link/20261029-submit-serial-8250-dma-cancel-v1-v8-0-3fd56ba352ed@gmail.com

Changes in v8:
- Retain RX transfers after ambiguous pause failures and retry in the worker
  until pause succeeds or completion is reported, preserving delayed data
  while masking RX interrupts and allowing shutdown to take over.
- Retain both DMA channels and their storage during final shutdown until
  synchronous termination succeeds, retrying failures outside the port lock.
- Update the serport write-wakeup prerequisite to the posted v2.
- Cover DZ transmit servicing, DECstation ZS TX/modem handling and
  JSM Classic modem notifications with the port lock.
- Defer ZS console-triggered TX restart to a worker, preserving the
  port-before-SCC lock order and draining work during teardown.
- Release Lantiq's private hardware lock before write-wakeup callbacks.
- Assert the port-lock contract in uart_write_wakeup().
- Retain the tx_running guard in generic and OMAP TX callbacks.
- Publish OMAP's shutdown gate before the final RX flush, serialize
  RX completion and runtime-suspend flushes with port and RX DMA locks,
  and drain its UART interrupt before releasing DMA state.
- Link to v7: https://patch.msgid.link/20261027-submit-serial-8250-dma-cancel-v1-v7-0-985a023ba4b4@gmail.com

Changes in v7:
- Rebase onto tty-next at 6b4b543fa187.
- Use v4 of the DesignWare BUSY-safe fractional-divisor prerequisite.
- Use an unsigned long bitmap and for_each_set_bit() for SCCNXP
  deferred write wakeups, with unsigned port indices.
- Narrow SB1250 modem-status locking to shared-state updates and
  avoid taking the port lock for RX-only interrupts. Keep TX FIFO
  consumption and interrupt masking serialized with writers.
- Link to v6: https://lore.kernel.org/r/20261024-submit-serial-8250-dma-cancel-v1-v6-0-6f366591f566@gmail.com

Changes in v6:
- Use v2 of the DesignWare BUSY-safe fractional-divisor prerequisite.
- Serialize CLPS711x TX servicing and interrupt-enable state with the
  port lock. Use non-waiting IRQ disable in stop_tx(), skip queued TX
  interrupts after stopping, and drain the handler outside the lock
  during shutdown.
- Make the Atmel RX/TX tasklets and SB1250 termios locking IRQ-safe
  alongside their interrupt-handler locking, preserving the caller's
  interrupt state when releasing the port lock.
- Report RX DMA recovery after releasing the port lock, keeping the
  state changes and interrupt-enable restoration serialized.
- Link to v5: https://patch.msgid.link/20261024-submit-serial-8250-dma-cancel-v1-v5-0-9e52968928d2@gmail.com

Changes in v5:
- Add the posted serport write-wakeup deferral as a prerequisite for the
  caller-locking preparation.
- Add a preparatory patch serializing asynchronous write-wakeup callers
  with the port lock, including indirect CTS and transmit-helper calls.
  Keep sleeping register accesses outside the lock and defer SCCNXP
  notifications until its controller lock is released.
- Use the separately posted DesignWare BUSY-safe fractional-divisor fix
  and Intel MID RX DMA timeout locking fix as prerequisites, leaving five
  patches in this series.
- Separate serial-core write readiness from DMA storage reservations. Record
  retirement during startup and shutdown while keeping writes and wakeups
  gated until the port is ready.
- Wake deferred writers after successful startup or resume, including when
  reopening with a retained FIFO, and restart any retained queued output.
- Keep the write-ready notification pending while retained output is at or
  above the normal wakeup threshold, until TX completion drains it.
- Publish resume readiness under the TX restart lock without releasing a
  reservation that may belong to a newly flushed transfer.
- Release 8250's TX reservation after shutdown has stopped DMA and unmapped
  the source; serial core retains control of write readiness.
- Link to v4: https://patch.msgid.link/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com

Changes in v4:
- Retain flushed TX reservations through shutdown and failed resume. Release
  them after successful resume, or when allocating a new FIFO on reopen,
  so retirement cannot wake writers into a closing port.
- Treat RX flush as complete once the channel is inactive, and clear the
  shutdown guard before startup configures the UART and tests interrupts.
- Check completion after a failed pause so a transfer that finished before
  its callback acquired the port lock is delivered and retired normally.
- Keep DesignWare's BUSY-safe divisor setter after fractional-divisor
  discovery, writing DLF and DLL/DLH only after confirming DLAB.
- Link to v3: https://patch.msgid.link/20261023-submit-serial-8250-dma-cancel-v1-v3-0-d78f9e4c4932@gmail.com

Changes in v3:
- Defer write-ready wakeups while flushed TX storage is reserved, and
  serialize the flush wakeup with the reservation under the port lock.
- Suppress ordinary TX starts during the reservation while preserving
  high-priority flow-control characters, which use separate storage.
- Separate RX FIFO access from callback retirement, allowing PIO and the
  DesignWare empty-FIFO timeout workaround after a successful pause and
  termination while keeping the receive buffer reserved.
- Use the existing IER shadow for requested enables and a shared register
  writer to keep receive interrupts masked throughout DMA error recovery,
  including termios, RS485, modem-status and overrun-backoff updates.
- Preserve the timeout-enable bit across stop_rx(), exclude late shutdown
  interrupts from PIO, and avoid FIFO resets during RX DMA recovery.
- Preserve the completion-path LSR read after stop_rx(), while gating DMA
  resubmission on the receive interrupt enable.
- Pack the cancellation flags after moving all their accesses under the
  port lock, including the recovery worker's snapshot and initialization.
- Apply the early-return, shared-helper and line-wrapping cleanups.
- Link to v2: https://patch.msgid.link/20261022-submit-serial-8250-dma-cancel-v1-v2-0-088ea51e3891@gmail.com

Changes in v2:
- Add serial-core helpers to reserve flushed transmit storage until DMA
  retirement. Apply write backpressure during that interval and keep normal
  TX using the FIFO directly, replacing the private transmit buffer in v1.
- Document the flush callback's reservation, writer backpressure and
  retirement requirements, including release before shutdown returns.
- Split the OMAP completion refactor into a preparatory patch and move
  the RZ/N1 preparation-order and shutdown PM fixes to independent
  submissions, keeping four patches in this series.
- Take runtime PM references around worker UART accesses, and leave normal
  RX retirement to release ownership without reading LSR or restarting DMA.
- Synchronize the queued TX ranges before preparing the descriptor and
  return the mapping to CPU ownership before releasing the reservation.
- Keep the TX transfer length separate from FIFO cancellation, so a failed
  termination can account completion without advancing the reset FIFO.
- Exclude late RX flush work during shutdown, including Intel MID DMA
  timeout interrupts which are independent of UART_IER.
- Accept DMA_IN_PROGRESS after successful pause, and recover from failed
  pause, termination or DMA_ERROR before handing the receiver to PIO.
- Preserve stop_rx() and shutdown across recovery, and retain the
  DesignWare empty-FIFO timeout workaround when receiving through PIO.
- Apply the requested guard spacing and container_of() formatting.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-cancel-v1-v1-0-efe2b89f2303@gmail.com

To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
To: Richard Genoud <richard.genoud@bootlin.com>
To: Nicolas Ferre <nicolas.ferre@microchip.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
To: "Maciej W. Rozycki" <macro@orcam.me.uk>
To: Jacky Huang <ychuang3@nuvoton.com>
To: Shan-Chun Hung <schung@nuvoton.com>
To: Pali Rohár <pali@kernel.org>
To: Frank Li <Frank.Li@nxp.com>
To: Sascha Hauer <s.hauer@pengutronix.de>
To: Pengutronix Kernel Team <kernel@pengutronix.de>
To: Fabio Estevam <festevam@gmail.com>
To: Timur Tabi <timur@kernel.org>
To: Peter Ujfalusi <peter.ujfalusi@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>
To: Tony Lindgren <tony@atomide.com>
To: Raul E Rangel <rrangel@chromium.org>
To: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: imx@lists.linux.dev
Cc: linuxppc-dev@lists.ozlabs.org

---
James Hilliard (9):
      serial: 8250: share TX DMA completion with OMAP
      serial: serialize asynchronous write wakeups with the port lock
      serial: 8250_omap: serialize RX DMA completion and flushing
      serial: 8250_omap: quiesce DMA IRQ handling before shutdown
      serial: core: allow drivers to reserve flushed transmit storage
      serial: 8250: drain canceled TX DMA before reusing its buffer
      serial: 8250: retire canceled RX DMA before reusing the receive buffer
      serial: 8250: centralize RX DMA callback entry in 8250_base
      serial: 8250: defer DMA cleanup if a channel fails to stop

 drivers/tty/serial/21285.c          |   2 +
 drivers/tty/serial/8250/8250.h      |  58 +++-
 drivers/tty/serial/8250/8250_core.c |   2 +-
 drivers/tty/serial/8250/8250_dma.c  | 626 ++++++++++++++++++++++++++++--------
 drivers/tty/serial/8250/8250_dw.c   |  22 +-
 drivers/tty/serial/8250/8250_mtk.c  |  20 +-
 drivers/tty/serial/8250/8250_omap.c | 122 ++++---
 drivers/tty/serial/8250/8250_port.c |  40 ++-
 drivers/tty/serial/Kconfig          |   1 +
 drivers/tty/serial/atmel_serial.c   | 101 +++---
 drivers/tty/serial/clps711x.c       |  23 +-
 drivers/tty/serial/cpm_uart.c       |   2 +
 drivers/tty/serial/dz.c             |  10 +-
 drivers/tty/serial/fsl_lpuart.c     |   2 +-
 drivers/tty/serial/jsm/jsm_cls.c    |   6 +-
 drivers/tty/serial/jsm/jsm_neo.c    |   9 +-
 drivers/tty/serial/lantiq.c         |  12 +-
 drivers/tty/serial/max3100.c        |   6 +-
 drivers/tty/serial/max310x.c        |   9 +-
 drivers/tty/serial/mux.c            |  13 +-
 drivers/tty/serial/mvebu-uart.c     |   2 +
 drivers/tty/serial/mxs-auart.c      |   2 +
 drivers/tty/serial/sb1250-duart.c   |  36 ++-
 drivers/tty/serial/sccnxp.c         |  43 ++-
 drivers/tty/serial/serial_base.h    |   7 +
 drivers/tty/serial/serial_core.c    | 168 ++++++++--
 drivers/tty/serial/serial_port.c    |   2 +
 drivers/tty/serial/st-asc.c         |   2 +
 drivers/tty/serial/ucc_uart.c       |   6 +-
 drivers/tty/serial/zs.c             |  94 ++++--
 drivers/tty/serial/zs.h             |   3 +
 include/linux/serial_core.h         |  36 ++-
 32 files changed, 1113 insertions(+), 374 deletions(-)
---
base-commit: 64a2533d276e3799993c5591b1e657fb6b48c1f2
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261021-submit-serial-8250-dma-cancel-v1-b208f84e89c1
prerequisite-patch-id: c1aa5ee913301e746afecb6ff3d083cd62f67351
prerequisite-patch-id: 99401a13f5c91a3e1a785eded1488c1d07248d3b
prerequisite-patch-id: 7b9f7e053253af698ded5f5a55435353ddfcb35d
prerequisite-patch-id: 70ea245e79607da155b6b6b7a61a56c3c3fbccee
prerequisite-patch-id: 636f59cd05673dee0810da9127177307b13fd48b
prerequisite-patch-id: 48659e5ef3f5fb377d0b751f0830c0de4699262c
prerequisite-patch-id: e1fa67651f152ce5aeb040c68387c78ed047eb80
prerequisite-patch-id: 79dd093ffb35e254e790dffb8887faf51b64f947
prerequisite-patch-id: 7dbb404baf1f861982cf6a4b755d39cfec548223
prerequisite-patch-id: 69af70115b6b065caa00f2dbe10294c3b586cd47
prerequisite-patch-id: bb6af85eebeb9388f955c19c56d89ee2eb781bb8
prerequisite-patch-id: 51184a3b2ec3a1445867d10e55018c0824a7f79b
prerequisite-patch-id: 35789bdcc031845726603c2de1c8e840eab0570d
prerequisite-patch-id: b56edca19082e68b9ff7fa985bdeb28289d255fc
prerequisite-patch-id: 723fd9e2ab091ccb574ba0a88728b1217d1629af
prerequisite-patch-id: 4a41bcdea12e7422316953a7a848b455dde555b4
prerequisite-patch-id: 76506fd9b234c7268227ff41e4d0989e82a1a433

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


