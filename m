Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA48606A33D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 04:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3E6Ec9t
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrs8N6XSWz3bZf;
	Sat, 19 Dec 2026 15:33:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797654788;
	cv=none; b=g0jR0DuyxMNgKmt8T4Br7/BGgTZUa17cDb9gNlIh8CD4+q6fy8JQic1EjYyaCSD2U7uvGkCEeU3cflSnkjFOF6NrlOvuI6o+KDiQQLdjaPHUiCiMhdAZfDyjZA2JGTGvSExZrh7jxXXjTZMTpxvWiTLYV2eY5JWEFB7IaCyg5+Crsd+mgWWTC6dxLfvRUi1iI9p02J1EthaiRJNT3VyORjfTPJrp1W0QJq9kBNTx4gxQYG67Jrzpy5/O42v+FzImmlYNk4TR9KIW5VXHMewp7dscb+ZskDQUBTRglmpGCYse3D0cF6jkhxxmNwXQoCStP1+kcIDW1SmP90vP7c0scA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797654788; c=relaxed/relaxed;
	bh=CbXddPPCA8YpoM/NKxh3Y7a6d4u4Tik9NNKV3Usp1o8=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=Lm0teDLzZ5b9/jBnedfwxM/R42dtYGV/DU3MxoliUf29FhrOxjfzqBoR6dCEzURw/pWFeoCYPWj8jQj3ZWRBTFgbyAC5U1sNxn7CiFkpjGpuUnj/ltxDbp2T2/IW9Nrnf40D83LMyqqHW59b86+ntDAdSaSl4XHHsaaTIXUBTVAuPKqBeYz7rM7oWGiGA1osHR/t+6IxQtIRx5oOawRahTI+0hToYe0/wYX4OoCudYaKHoi2m5Sl/l9aIa5rwHz4M5s9JQGif86Xq+PAzVDh/EqmkAoHF0+7gMoX8YfWWmFVaTkWD4e31V6Q3u4+LfDbjDBIPpFPDy5vTZqZYDb0iw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3E6Ec9t; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3E6Ec9t;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com [IPv6:2607:f8b0:4864:20::c35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrs8L4dJsz3bX3
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 15:33:06 +1100 (AEDT)
Received: by mail-oo1-xc35.google.com with SMTP id 006d021491bc7-70b875f6f1fso2364057eaf.2
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 20:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654784; x=1798259584; darn=lists.ozlabs.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CbXddPPCA8YpoM/NKxh3Y7a6d4u4Tik9NNKV3Usp1o8=;
        b=V3E6Ec9tuLNbwRTPmO7/FsDb5joSIPoQboNNpT0+ljDfom3sx50GNEJU0vHzJoND94
         0+fQoQh8A0nDxkC87e6SI2Ga2bPD2xclfEPxDIomM3mxWxtmluOmbm19hDzvjknfVK93
         T2/VkgG2hpwTqP1xgGIvBRZAKqqGNlnesrLKCIU0R6TWLXgxgdCEOB/PTWPvkypiLaeh
         Wf8CRh6cET/ou3bkwErOOP5u5D1uxoLhG+pE+Z0DRhC8Qk0Z9gYMuu7gw4/05Btm9oEy
         kxL4TTCON/PjdqCbYX8nZB3bM1FRK5ZxwKeGEkwuo+PiBeNULWHrA6BJ0uXEOveN/24F
         M7ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654784; x=1798259584;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CbXddPPCA8YpoM/NKxh3Y7a6d4u4Tik9NNKV3Usp1o8=;
        b=Io/p21xVVa/hVKLbTi91lYZcOChVHlXVIXoiYWKOVrodciAraMk1Hq0wI5dXOP1FeW
         0HmtE9mF4/3SHyKmuHgbnSM+Ypd9n6yELKfsqVcTIKMNpy0JZzpdEp9Eg9nS6co4eRHF
         O98pebMisxes5oifwOrBbMLkuU61ZxvoW3HFW32fomklcn6xYSx9+otem4YKSSHirG5m
         JmGEtoL0RFUF9YOV9Rpv10sa+/8IdwKF28NT0iSfz5ixSoDJWOxvw2jgfbkAbKLxBRyL
         XfCoEJVU2lEhsLV/cQdWz1pxlhsUzrazF15EBeQA+aHUswvb+CUY++p/E4KOYZgCXWvG
         C+Ww==
X-Forwarded-Encrypted: i=1; AL+hErES3vDuskLKw4KdRBG41KyifI7T7mdhG2Y1Rrx7tSJ49iiF2CeDO0qHn8tyLJdzTMDGi4wTykbc0GFrysY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uErw2H4ElEhGNMmLJJrBtSGzcelTvWanuYLN9h4HQKQkx7l0N9i
	+Wpjv0v83ZKVDKfOcNpNmvuqwEvK4+2t/sl4UOAz6aNUUQK/N2R74RAa
X-Gm-Gg: AZFdTZcOQ44TJOXC5S2uMLULQFrNwSqN07k2B7Y70HqGZYt7Y2RxJjbJzpCMWVQtU/D
	zcpKG+aDYhw16iiw2jg2tKkXbpGktD1bOsEp3Z+nxrfOabquKJGJgx5jr/OulP3X1BX6Smee4AZ
	1Imqbv11fWM509FsHh0JHGDnsaMLxDNmIW03Sdhp/Rv3xn8EiVI1qzr7qk0TOjx7OSVoQu5SgNN
	X4qrbEY5SGFs68GI8OhmIFRa+D4UzQnE+ecrxASCHnMOzfsZdZhdxrCJNxOWQE+2LoXpla7Q+ZM
	VDrwGFBAioL45vk0GWDMhUrOZEAp7BxdgKq71yvmuoJ2AZDq80VkwIt95WDOtvg7t61JXff3EjM
	OtCH3biYPxYciRQOZSltmTAUwiwAfe/A7e9XyNaSphf/bMBp50wUg4cPQErMs617NsLJQ+q6TOS
	827T519BP5sDqzMFoXWWA+AzGpKJravLAdbvAZaPnwACk7fid9AFCQd8kkDjnDizzpM6tYiVgI+
	72+By3CKYRKmSwIlcQVA2CullE7MamIJfMaOBU282gk1HUZWeHpy0ldHCKgnhGgWcv6qapy0nJ8
	nDUrmIwp8kRKHdkK9zTT1uMHJT/WkBr1gGHqgNPHaov9zLmgPMRjhYuCWJbk9FwrF5DBI1VdZx1
	8gRJ8gz9PYu8Ug1qF9xwNdGad89kbIAvMEMgXb9bsxZCLvb8kek7dBOseM6hBPA/jFjMCukPthH
	zSDT4wEIqN3Yd7FTb3RzbhuJx4/lQz4K64T+uj0TfWNkoGlZQHT/xElNDb06A+hmc7f6N/LyDuK
	hqD
X-Received: by 2002:a05:6820:c3c5:10b0:71a:fb0f:8148 with SMTP id 006d021491bc7-72ecbd97398mr207846eaf.51.1797654783670;
        Fri, 18 Dec 2026 20:33:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b81985csm798154fac.16.2026.12.18.20.33.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v18 00/15] serial: 8250: serialize DMA cancellation and
 RS-485 shutdown
Date: Fri, 18 Dec 2026 21:32:50 -0700
Message-Id: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XTzY7bIBAA4FeJfK5jhj9DTn2Pqgd+BsfdxEltE
 u1qlXcvJJVK7QsbOZawzcfAzHw2C84jLs1h99nMeB+X8TKlAahvu8YdzTRgO/r0oKGESiAU2uV
 mz2Ns8zxzahUVpPVn0zozOTy1d2gtJSoojko7aBJznTGM7881fvx8jZPxC13Mbv7CmgVbOyfhm
 B/F+NGlfxtxieM0/DVm/H1L4cUX9JoTZ8TD7hjjdTl03TDG/RvOE572l3norjfbLe7cncbp9t6
 9XuRvumHG4e2Yl9in4a5cKsd3HJd4mT+eR3KH52L1m08XaTEgtUoHygj7PpzNeNq7y/mJ32kJ0
 gqQJpAohUYAMqVhDbISZBUgS6DvVdDIHdeMrkH+VZDnLfdCewTF0n0NihLkFaBIoEZBtVSaKr+
 JUH4VlAmUgUkpNAQh5RrsS7CvAPscoRImHZA13PI1qEpQV4AqgSx4Ia1hgqJfg/ofmMQKUOcIQ
 WhnTMoLV2sQSCmqmsomOc+S0t57q4XdVCJASdbsGnK3SCY5emck85vEQNEu6VdD0mfxMJ6O0lE
 hxIZkJVlT35A7xirRhzSlR7cpcChahpKagoTcM1amakSniO43+QZRkjUlCblrlDaGeu4kcLchi
 7ahKZkVZO4bcDrYYKRyYrvxviRFDZk7h3IrJQMigvpv44/H4w8BOP3WkQYAAA==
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A flush can let a writer overwrite data that the UART is still
transmitting by DMA. A late DMA callback can restart a closing port,
and an RS-485 transmitter can release the bus before the last byte
has left the UART.

This series supersedes the four 8250 fixes in v3 [3] and DMA
cancellation v17 [5]. Please apply the 15 patches in order directly
to tty-testing.

Patch 1 lets the MediaTek UART query the receive ring before its
DMA interrupt runs. Patch 2 needs that byte count to deliver DMA
input before reading newer bytes from the UART FIFO.

Patches 2-6 keep the MediaTek RX ring private, stop DMA callbacks from
restarting a closing port and keep RS-485 transmit direction until the
UART drains. They also serialize live RS-485 changes with transmission
and release the transmit runtime PM reference on close.

Patches 7-10 share TX completion with OMAP, serialize asynchronous
write wakeups, and fix OMAP RX locking and shutdown ordering.

Patches 11-12 restart pending output when the port is ready. On a
flush, switch writers to a spare FIFO until the canceled transfer
retires. This preserves the space already offered to writers. Retry
failed stops even if the provider discarded the callback, and apply
pending line settings before restarting TX.

Patch 13 delivers stable RX data before switching to PIO. It defers
buffer reuse until callbacks retire and masks RX interrupts while DMA
still owns the FIFO. If a pause remains inconclusive for one second,
the driver stops the transfer and reports the discarded data. Defer
half-duplex transmission until RX releases the FIFO.

Patches 14-15 disconnect callbacks on shutdown. When a channel fails to
stop, retain its resources and retry from delayed work. Keep the port
unavailable until DMA can no longer access it. Wait for cleanup on
removal before releasing managed hardware resources.

DMA providers must drain completion callbacks before the serial driver
can release their storage. The classic DesignWare synchronization series
[0], DW AXI stop and pause series [1], and Tegra pause capability fix [2]
are tracked separately.

Patches 8 and 11 also need commit 4a3ba07716bd ("Input: serport - defer
write wakeups to a worker") [4] at runtime. It is already in input/next.
Without it, a write wakeup can call back into uart_write() through
serport and I-Force while the UART port lock is held, deadlocking on
the same lock.

[0] https://lore.kernel.org/r/20261121-submit-dw-dma-synchronize-v1-v12-0-f51eb635209d@gmail.com/
[1] https://lore.kernel.org/r/20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com/
[2] https://lore.kernel.org/r/20261109-submit-tegra186-dma-pause-caps-v1-v2-1-accf568bf0cc@gmail.com/
[3] https://lore.kernel.org/r/20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com/
[4] https://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git/commit/?id=4a3ba07716bdedf0c0e1b9058b88d0bfac036637
[5] https://lore.kernel.org/r/20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v18:
- Fold the four outstanding fixes from 8250 fixes v3 into this series
  and rebase directly onto tty-testing.
- Report the live APDMA receive count and keep the descriptor
  active on an empty interrupt.
- Separate the MediaTek RX ring from generic DMA. Use PIO for input
  modes requiring per-byte status. Mask receive interrupts on a failed
  rearm and retry without blocking TX. Deliver the unread ring bytes
  at the switch to PIO, even before the DMA interrupt, and respect
  an explicit receiver stop.
- Skip GPIO rollback after a rejected RS-485 disable request when no
  GPIO was changed, including when the driver modifies request flags.
- Reference the serport fix in input/next instead of listing the
  posted patch as a prerequisite.
- Handle JSM TX and modem changes under one port lock.
- Preserve the OMAP autosuspend deadline on retry and correct the
  shutdown fix's commit references.
- Restart driver-owned output when CTS rises even if the core FIFO
  is empty. Clear stale flow-control characters on final close.
- Preserve write room across flush by switching to a spare FIFO.
  Return only the submitted TX ranges to CPU ownership. Handle failed
  submissions and retry cancellation without relying on a callback.
- Serialize FIFO resets with RX DMA, stop RZ/N1 DMA requests on flush
  and defer DesignWare register restoration until recovery completes.
- Retry RX recovery from freezable delayed work with bounded backoff.
  Keep half-duplex TX idle during recovery, collect stable RX data on
  suspend and discard it on hangup. Check for stale OMAP completions
  and keep RX masked until failed OMAP flushes retire.
- Guard termios changes before updating the clock or CTS. Retry busy
  DesignWare register restores even if the port stays idle. Preserve
  the previous baud rate for validation when replaying line settings.
- Report RS-485 GPIO errors and retry failed writes. Apply idle RTS
  polarity from the new settings and keep the shifter delay on suspend.
- Drain callbacks on shutdown, keep failed channels powered and block
  reconfiguration and suspend until deferred cleanup completes.
  Track retry deadlines per port and wait for cleanup on removal.
  Refuse replacement while DMA owns the port and hang up an active
  tty if DMA shutdown aborts suspend.
- Replay the latest line settings after unpaused TX DMA retires.
  Track applied RS-485 pin levels across disable and re-enable. Keep
  TX stopped after a GPIO error until both pins have been reconciled.
- Cover the TX restart window before runtime PM publishes active state.
  Clear stale priority characters on failed startup and restore output
  on a successful in-place restart.
- Skip busy UART slots and exclude reconfiguration during replacement.
  Drain IRQ handlers even when shutdown cannot stop DMA.
- Keep temporary RX masking separate from stopping the receiver.
  Restore OMAP receive interrupts after a flush and handle empty
  timeout interrupts when falling back to PIO.
- Link to v17: https://patch.msgid.link/20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com
- Link to 8250 fixes v3: https://patch.msgid.link/20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com

DMA cancellation revision history:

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

8250 DMA and RS-485 fixes revision history:

Changes in v3:
- Rebase onto tty-testing and resend only the four outstanding DMA
  and RS-485 patches.
- Flush receive DMA before releasing it on shutdown and clear the
  running flag before a late callback can consume terminated data.
- Wait for an unpaused TX DMA cancellation before applying termios
  changes so a DesignWare divisor update is not silently skipped.
- Keep the existing console GPIO behavior where sleeping writes
  cannot be fenced against atomic console output.
- Link to v2: https://patch.msgid.link/20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com

Changes in v2:
- Keep DesignWare UARTs in loopback through divisor programming and
  LCR restore. Pause DMA across the bank switch and avoid clearing
  the FIFOs when the UART is idle.
- Use the TXEN workaround for the final TX interrupt after DMA
  completion, cancellation or a delayed start.
- Check both THRE and TEMT before live RS-485 changes. Update GPIOs
  under the port lock when possible and reject changes that would
  need sleeping GPIO writes on a console.
- Cap the shutdown drain at one second and avoid repeating the
  serial core drain on suspend. Preserve the post-send delay.
- Link to v1: https://patch.msgid.link/20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com

Changes since the separate submissions:
- Clear stale divisor callbacks on removal and direct replacement.
- Pick up Leo's Tested-by for the DesignWare divisor fix. Try DLAB
  first on fractional ports, retry the full update on BUSY and
  preserve the console's interrupt mask.
- Split RX trigger cleanup on removal from replacement on registration.
- Keep a full aligned RZ/N1 buffer in one DMA block and synchronize
  the buffer and arm the UART before submitting the descriptor.
- Account for completed TX DMA blocks during shutdown on both generic
  8250 and OMAP so resume does not retransmit them. Preserve RX data
  from completed transfers and paused timeout flushes, and serialize
  the final OMAP RX flush with its callback. Let an in-flight MediaTek
  RX callback finish copying data without submitting another transfer.
- Separate OMAP removal, RS-485 timer expiry, DMA flushes and live
  configuration changes from the TX runtime PM fix.
- Mask THRI and clear pending DMA retries when blocking TX at shutdown.
  Honor the RS-485 post-send delay even when shutdown precedes the
  final TX interrupt. Keep the original deadline if already armed.
- Consume the RS-485 start timer before synchronous TX and ignore
  stale callbacks when either timer has been rearmed.

Previous submissions and their revision histories:

DMA shutdown (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-shutdown-v1-v2-1-ebc7ee4852f1@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-shutdown-v1-v1-1-3d3ce383c614@gmail.com

TX runtime PM (v4)
https://lore.kernel.org/r/20261213-submit-serial-8250-tx-pm-shutdown-v1-v4-1-5047034d69be@gmail.com/

Changes in v4:
- Restore the RS-485 idle direction after masking IRQs and releasing DMA,
  before the final FIFO reset.
- Stop late TX interrupts and DMA callbacks from refilling the transmitter.
- Link to v3: https://patch.msgid.link/20261210-submit-serial-8250-tx-pm-shutdown-v1-v3-1-4b7771301ee2@gmail.com

Changes in v3:
- Drain software RS-485 timers before generic or OMAP shutdown.
- Serialize the final TX PM put with CTS changes and allow TX on reopen.
- Link to v2: https://patch.msgid.link/20261204-submit-serial-8250-tx-pm-shutdown-v1-v2-1-f32936284ef7@gmail.com

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-tx-pm-shutdown-v1-v1-1-0e894afa3bb8@gmail.com

---
James Hilliard (15):
      dmaengine: mediatek: report unread UART RX bytes before the interrupt
      serial: 8250_mtk: keep the APDMA receive ring private
      serial: 8250: prevent DMA callbacks from restarting a closing port
      serial: 8250: keep RS-485 direction through TX DMA completion and flush
      serial: 8250: serialize live RS-485 changes with transmission
      serial: 8250: release the transmit PM reference on shutdown
      serial: 8250: share TX DMA completion with OMAP
      serial: serialize asynchronous write wakeups with the port lock
      serial: 8250_omap: serialize RX DMA completion and flushing
      serial: 8250_omap: quiesce DMA IRQ handling before shutdown
      serial: core: restart pending output when the port becomes ready
      serial: 8250: drain canceled TX DMA before reusing its buffer
      serial: 8250: retire canceled RX DMA before reusing the receive buffer
      serial: 8250: centralize RX DMA callback entry in 8250_base
      serial: 8250: defer DMA cleanup if a channel fails to stop

 drivers/dma/mediatek/mtk-uart-apdma.c     |  33 +-
 drivers/tty/serial/21285.c                |   2 +
 drivers/tty/serial/8250/8250.h            | 188 ++++++-
 drivers/tty/serial/8250/8250_bcm2835aux.c |   8 +-
 drivers/tty/serial/8250/8250_core.c       | 175 +++++--
 drivers/tty/serial/8250/8250_dma.c        | 832 ++++++++++++++++++++++++++----
 drivers/tty/serial/8250/8250_dw.c         | 163 ++++--
 drivers/tty/serial/8250/8250_dwlib.c      |   2 +
 drivers/tty/serial/8250/8250_dwlib.h      |   1 +
 drivers/tty/serial/8250/8250_fsl.c        |   2 +-
 drivers/tty/serial/8250/8250_mtk.c        | 321 +++++++++---
 drivers/tty/serial/8250/8250_mxpcie.c     |   2 +-
 drivers/tty/serial/8250/8250_of.c         |   4 +-
 drivers/tty/serial/8250/8250_omap.c       | 561 ++++++++++++--------
 drivers/tty/serial/8250/8250_port.c       | 457 +++++++++++++---
 drivers/tty/serial/Kconfig                |   1 +
 drivers/tty/serial/atmel_serial.c         | 101 ++--
 drivers/tty/serial/clps711x.c             |  23 +-
 drivers/tty/serial/cpm_uart.c             |   2 +
 drivers/tty/serial/dz.c                   |  10 +-
 drivers/tty/serial/fsl_lpuart.c           |   2 +-
 drivers/tty/serial/jsm/jsm_cls.c          |  11 +-
 drivers/tty/serial/jsm/jsm_neo.c          |   9 +-
 drivers/tty/serial/lantiq.c               |  17 +-
 drivers/tty/serial/max3100.c              |   6 +-
 drivers/tty/serial/max310x.c              |   9 +-
 drivers/tty/serial/mux.c                  |  13 +-
 drivers/tty/serial/mvebu-uart.c           |   2 +
 drivers/tty/serial/mxs-auart.c            |   2 +
 drivers/tty/serial/sb1250-duart.c         |  36 +-
 drivers/tty/serial/sccnxp.c               |  43 +-
 drivers/tty/serial/serial_base.h          |   7 +
 drivers/tty/serial/serial_core.c          | 409 ++++++++++++---
 drivers/tty/serial/serial_port.c          |  35 +-
 drivers/tty/serial/st-asc.c               |   2 +
 drivers/tty/serial/ucc_uart.c             |   6 +-
 drivers/tty/serial/zs.c                   |  96 +++-
 drivers/tty/serial/zs.h                   |   3 +
 include/linux/serial_8250.h               |   7 +-
 include/linux/serial_core.h               |  40 +-
 40 files changed, 2811 insertions(+), 832 deletions(-)
---
base-commit: c8b3ebc879ac946457c9c316eec02c249f79c07d
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
change-id: 20261021-submit-serial-8250-dma-cancel-v1-b208f84e89c1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


