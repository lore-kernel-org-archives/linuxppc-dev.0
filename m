Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F69B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 19:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgEjqMnC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jljS45H7Hz30WF;
	Fri, 11 Dec 2026 06:28:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796930932;
	cv=none; b=gWXxGWo7KM2sCWR1zsJFs7rG9/yK8Qb9MlWmUQY3n0WsgODlhCe+FZC1Uk7gh2q3rKYmlia6+rP75EsMSwH1MqT++eWqP8jvCdRVfg9tpR9oqZrMuuxq+uArw3q4yoUUvEC1KvvBWTC50/+B7wo2B1HDK48ygTKe6i0Lyb39f81iFgKZfnfKtFdQ0qfySaafiWjr0ttdGt1FdGrz/No2NdX6tYiPUYOpLpfxvjQFwab8yKdiddblHJr78vjpm9THgHn07h0GzpYKXYZlRv6sLsimYkncgJxz/F5hX8HQyNKhqNZbm0HohLozc17U46IVKq6jGFvpl708HVqF20kl6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796930932; c=relaxed/relaxed;
	bh=COyDhy95fzwg+9qEHXCSNQfMV0hw4Ya9WksPvHykLfM=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=L+p4MREiMjOeHaeJNJ7fAgX36Dz+jQe9nJn8I6jUqSqp5d+C3u8pvrk8HzmKAoPi4wQ+DQOjo+iCR1OpJNs9+vIKg5X309g55cW3G2TvTBPHG1Sy0lVgzY4oiZYUSIsXF28A8Reszzd6p198vMl+z9/ubmXNMHLrizP6krsaeHQyObFzq4oKTDFLwpwIgsySD+1hgfAlkJsijTZmHvv1iEthKRpmS6UDS64pWmPyMMFCi/QJbOOzzZ0OOAlWyB6kGthKpMCElojlm3JezL2EAQWzromU+MvhNxQ/csdIPEUDJx5inHNBO1Ha7iISCvuY+U9ns70Q4ADrLYyUhgfVAA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgEjqMnC; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgEjqMnC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com [IPv6:2607:f8b0:4864:20::335])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jljS20d4Gz2xfK
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 06:28:49 +1100 (AEDT)
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-862df509ccbso140660a34.2
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 11:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930927; x=1797535727; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=COyDhy95fzwg+9qEHXCSNQfMV0hw4Ya9WksPvHykLfM=;
        b=sgEjqMnCkp+utIOhmEuk3QwVSiA8ukgJlbl6p5ZTHUvNFyOeVHtKvBAvWr1n8Fhpm7
         er5J2RIu+rzoS+qFYPcqcTGprgi07q2yrBDkKSvK2MnCc4x6vxIdR2+8DbkjaCFiCiNK
         YMS0nakZFULaMyziZlFpbfhPe9OqnsIoqWZWoSJdPhvCPdGplJet5YdlPsouGthh3Ax4
         R0MsbpLKGt1iLBUfrSZeyCmzTAKkRGsuGfN2H36VwNNsEv5t80vrnAf+qIxQwxKXmbs2
         YG5/OkovSEP22d/Mo40fA0d46xjpISGBivqtFEex13eRPU6qcTf52BPZrJaeuKgKLPX/
         v8KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930927; x=1797535727;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=COyDhy95fzwg+9qEHXCSNQfMV0hw4Ya9WksPvHykLfM=;
        b=j2Vpud4WFWATnKF0xNjctHswW76hiSOAq335TEjLVm5OxHvCnfSmvqBe/fcaOTjZsE
         WVFBW1ecwxHZzbqhqEtorUMLS3J+I0tZz97i9oLB1DB5ORLQ1U2WcejpDQhhi7AxsrFK
         bZCtsIcGfB52+4MjWvUWL7uB7bvqU7cxeJPqZEiaoflrdxFDSdTc0kxCPIUb0RHk4MQW
         dCjktGSre1TJi0IMWy1/rbmX24f6Ofr/N6H64OrKPnJc+YwnY+0Yg6u4Kfgy+xiaWSQ8
         GGkmfT7925npTGVBnbX1oAnK+LpsEx8peB3vRFHYy36YltdXzdWqMlSBorTN7airC/J7
         umGg==
X-Forwarded-Encrypted: i=1; AL+hErGS6jHLypmr7O/6o7Wo6Jv3hV7ZZCBWQQ9IjbxUUskhyI/l6lWFnv2FHEGzFKN1dDeg296KcISNoI/x/Q8=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9pDyGYbfN50RQjuiC7X39ZM9ZBLjni3rfJj1qtks1K389yyr+h
	iMVBpf46ooPEXJbdvBTuP4CGsHlUkyo8/j2T4Qsk8I+ZrA82c7J8KcTm
X-Gm-Gg: AZFdTZe0WDnw57onIo5sS6Yh8BOp4saJXccgwe0ql8ZNb2Uc6VJL1oQsEPet0/80wzZ
	SD/P4itdHuAk+A9ndTIpO5Wgt/sJJt6zvnXCDBml7Qdqa5ceXm+V4356dziVutlUKvcBRcyB93q
	UKvXWPy1vyl3/m74mmr6VLEX0zCc77fCBBeTwH6t14vRzcgFboF6I3TuJISxu+CL9hQEgaKaOCr
	5bYRyVdXfdORV8Ts3ngsXoaahhzBnPsIj+hH8YDJVawqLgO7XRtuL9/KviXvT80fvheoonqGrdQ
	a36ERfvuaEL/i4EOOboQBJg5TFaVR+LUoTIsqmB91fnAVSGCanbGNUwnKx+Pz3FAJL8rj/M/p2H
	fUuZnF31d734gSPqFgLrwM3Ed+1itxsBCnE94UWtA6Xxpn9zhS48uEXHPxgKVv7jLlAZRtqTO9m
	ntA1Amy25UM71CnWRmi5aTDOCjk2yBF8tbH/c/T6Yyx3K47Siz/RMLpNuUmEKcWk68v+zZgBAsF
	TaRoeTvldgB3aLi7JDk7BXhYaXsNuserXVehGUvHu/eh8dUDVn0tGOK4msKpIzJyydJfzkCurCk
	f+gLyXP77Nv+H9qT8/+PQ9prhOuVfrHQsJ4FwBBOWuqkKsSOQZU6ZjrqiiM2p9rNnL/5kA+I07p
	xlWsgeEB8OdaPDG15U0ao/7tztuy4I1j681yKBmXsUkM8VStSVgwgG4mokRgz+8Fz9Ml8rNOGc4
	8Uj3HNMKK3d9Cnj5JEszUhwFjj6wsOwlMrIh4L2EL33hyxBTllGGdpeLvUeqR49+8fZNTEALy0b
	dQp1P+GcEH4PUo8VZK1S8sAzQ==
X-Received: by 2002:a05:6820:a28f:20b0:6dd:9701:6305 with SMTP id 006d021491bc7-71c29beca25mr4470643eaf.65.1796930926336;
        Thu, 10 Dec 2026 11:28:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:33 -0700
Subject: [PATCH v2 3/8] serial: 8250: implement contiguous framed transmit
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-3-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An empty 8250 transmit FIFO can take a complete short frame without
an interrupt-driven refill. Derive the runtime limit from the active
FIFO configuration and TX load size, and recheck TEMT before loading
the FIFO. Front ends opt in explicitly.

Keep ordinary TX interrupts and backup polling from consuming data or
changing RS-485 direction while the framed writer owns the transmitter.
Wait for ordinary RS-485 TX to release the line before the first guard.
If a signal interrupts that handoff, restore ordinary TX service so it
can finish releasing RTS. Keep backup polling armed and preserve IER
changes made when it services the last ordinary byte.
Serialize unregister against the writer and clear the opt-in before the
8250 slot can be reused.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c |  27 +++++--
 drivers/tty/serial/8250/8250_port.c | 151 +++++++++++++++++++++++++++++++++++-
 2 files changed, 172 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index f79306d2f558..2eba25e02603 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -223,6 +223,9 @@ static void serial8250_backup_timeout(struct timer_list *t)
 
 	uart_port_lock_irqsave(&up->port, &flags);
 
+	if (up->port.framed_tx_active)
+		goto unlock;
+
 	/*
 	 * Must disable interrupts or else we risk racing with the interrupt
 	 * based handler.
@@ -243,18 +246,27 @@ static void serial8250_backup_timeout(struct timer_list *t)
 	lsr = serial_lsr_in(up);
 	if ((iir & UART_IIR_NO_INT) && (up->ier & UART_IER_THRI) &&
 	    (!kfifo_is_empty(&up->port.state->port.xmit_fifo) ||
-	     up->port.x_char) &&
+	     up->port.x_char ||
+	     (up->em485 && !up->em485->tx_stopped && !up->em485->active_timer)) &&
 	    (lsr & UART_LSR_THRE)) {
 		iir &= ~(UART_IIR_ID | UART_IIR_NO_INT);
 		iir |= UART_IIR_THRI;
 	}
 
-	if (!(iir & UART_IIR_NO_INT))
+	if (!(iir & UART_IIR_NO_INT)) {
+		unsigned int old_ier = up->ier;
+		unsigned int changed;
+
 		serial8250_tx_chars(up);
+		/* Keep TX service's IER changes when restoring the hardware mask. */
+		changed = old_ier ^ up->ier;
+		ier = (ier & ~changed) | (up->ier & changed);
+	}
 
 	if (up->port.irq)
 		serial_out(up, UART_IER, ier);
 
+unlock:
 	uart_port_unlock_irqrestore(&up->port, flags);
 
 	/* Standard timer interval plus 0.2s to keep the port running */
@@ -753,6 +765,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.irqflags     = up->port.irqflags;
 	uart->port.uartclk      = up->port.uartclk;
 	uart->port.fifosize     = up->port.fifosize;
+	uart->port.framed_tx_max = up->port.framed_tx_max;
 	uart->port.regshift     = up->port.regshift;
 	uart->port.iotype       = up->port.iotype;
 	uart->port.flags        = up->port.flags | UPF_BOOT_AUTOCONF;
@@ -941,10 +954,14 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 {
 	guard(mutex)(&serial_mutex);
 
-	if (uart->em485) {
-		guard(uart_port_lock_irqsave)(&uart->port);
-		serial8250_em485_destroy(uart);
+	/* Finish any framed message before removing its direction control. */
+	if (uart->port.state) {
+		guard(mutex)(&uart->port.state->port.mutex);
+		scoped_guard(uart_port_lock_irqsave, &uart->port)
+			uart->port.framed_tx_max = 0;
 	}
+	scoped_guard(uart_port_lock_irqsave, &uart->port)
+		serial8250_em485_destroy(uart);
 
 	uart_remove_one_port(&serial8250_reg, &uart->port);
 	uart->gpios = NULL;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..5ea438482471 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1375,6 +1375,11 @@ static inline void __stop_tx(struct uart_8250_port *p)
 {
 	struct uart_8250_em485 *em485 = p->em485;
 
+	if (p->port.framed_tx_active) {
+		serial8250_clear_THRI(p);
+		return;
+	}
+
 	if (em485) {
 		u16 lsr = serial_lsr_in(p);
 		u64 stop_delay = 0;
@@ -1429,6 +1434,9 @@ static inline void __start_tx(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
 
+	if (port->framed_tx_active)
+		return;
+
 	if (up->dma && !up->dma->tx_dma(up))
 		return;
 
@@ -1536,7 +1544,8 @@ static void serial8250_start_tx(struct uart_port *port)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo))
+	if (port->framed_tx_active ||
+	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo)))
 		return;
 
 	serial8250_rpm_get_tx(up);
@@ -1686,6 +1695,11 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 	struct tty_port *tport = &port->state->port;
 	int count;
 
+	if (port->framed_tx_active) {
+		serial8250_clear_THRI(up);
+		return;
+	}
+
 	if (port->x_char) {
 		uart_xchar_out(port, UART_TX);
 		return;
@@ -1908,6 +1922,128 @@ static int serial8250_tx_threshold_handle_irq(struct uart_port *port)
 	return serial8250_handle_irq(port, iir);
 }
 
+static unsigned int serial8250_frame_limit(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+
+	lockdep_assert_held_once(&port->lock);
+	if (up->dma || port->type == PORT_16C950 ||
+	    !(up->capabilities & UART_CAP_FIFO) ||
+	    !(up->fcr & UART_FCR_ENABLE_FIFO) ||
+	    (up->capabilities & (UART_CAP_HFIFO | UART_CAP_MINI |
+				 UART_CAP_RPM)) ||
+	    (up->bugs & UART_BUG_TXRACE) ||
+	    (up->lcr & UART_LCR_SBC))
+		return 0;
+
+	return min3(port->framed_tx_max, port->fifosize, up->tx_loadsz);
+}
+
+static int serial8250_handoff_frame_tx(struct uart_port *port, bool synced)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485 = up->em485;
+
+	lockdep_assert_held_once(&port->lock);
+	if (!serial8250_frame_limit(port))
+		return -EOPNOTSUPP;
+	if (!uart_lsr_tx_empty(serial_lsr_in(up)))
+		return -EAGAIN;
+	if (em485 && (!up->rs485_start_tx || !up->rs485_stop_tx))
+		return -EBUSY;
+	if (em485 && em485->active_timer)
+		return -EAGAIN;
+
+	if (!synced) {
+		/* Backup polling may have restored THRI after its cache was cleared. */
+		up->ier &= ~UART_IER_THRI;
+		serial_out(up, UART_IER, up->ier);
+		return 0;
+	}
+	if (em485 && !em485->tx_stopped) {
+		__stop_tx_rs485(up, 0);
+		if (em485->active_timer)
+			return -EAGAIN;
+	}
+	return 0;
+}
+
+static void serial8250_release_frame_tx(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485 = up->em485;
+
+	lockdep_assert_held_once(&port->lock);
+	if (em485 && !em485->tx_stopped && !em485->active_timer) {
+		/* The handoff was interrupted before ordinary TX released RTS. */
+		serial8250_set_THRI(up);
+		__stop_tx(up);
+	}
+}
+
+static int serial8250_write_frame(struct uart_port *port, const u8 *buf,
+				  size_t len, ktime_t *start)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	unsigned int limit = serial8250_frame_limit(port);
+	size_t i;
+
+	if (!limit)
+		return -EOPNOTSUPP;
+	if (!len || len > limit)
+		return -EMSGSIZE;
+	if (port->x_char || !uart_lsr_tx_empty(serial_lsr_in(up)))
+		return -EBUSY;
+
+	serial_out(up, UART_TX, buf[0]);
+	*start = ktime_get();
+	for (i = 1; i < len; i++)
+		serial_out(up, UART_TX, buf[i]);
+	port->icount.tx += len;
+
+	return 0;
+}
+
+static int serial8250_prepare_frame(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485;
+
+	guard(uart_port_lock_irqsave)(port);
+	if (!serial8250_frame_limit(port))
+		return -EOPNOTSUPP;
+	em485 = up->em485;
+	if (!(port->rs485.flags & SER_RS485_ENABLED) || !em485)
+		return 0;
+	if (em485->active_timer || !em485->tx_stopped)
+		return -EBUSY;
+
+	em485->tx_stopped = false;
+	up->rs485_start_tx(up, true);
+
+	return 0;
+}
+
+static int serial8250_finish_frame(struct uart_port *port)
+{
+	struct uart_8250_port *up = up_to_u8250p(port);
+	struct uart_8250_em485 *em485;
+
+	guard(uart_port_lock_irqsave)(port);
+	em485 = up->em485;
+	if (!(port->rs485.flags & SER_RS485_ENABLED) || !em485)
+		return 0;
+	if (em485->active_timer)
+		return -EBUSY;
+	if (em485->tx_stopped)
+		return 0;
+
+	up->rs485_stop_tx(up, true);
+	em485->tx_stopped = true;
+
+	return 0;
+}
+
 static unsigned int serial8250_tx_empty(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
@@ -2444,6 +2580,13 @@ void serial8250_do_shutdown(struct uart_port *port)
 
 	serial8250_clear_fifos(up);
 
+	scoped_guard(uart_port_lock_irqsave, port) {
+		if (port->framed_tx_failed && up->em485 && !up->em485->tx_stopped) {
+			up->rs485_stop_tx(up, false);
+			up->em485->tx_stopped = true;
+		}
+	}
+
 	/*
 	 * Read data port to reset things, and then unlink from
 	 * the IRQ chain.
@@ -3174,6 +3317,12 @@ static const char *serial8250_type(struct uart_port *port)
 
 static const struct uart_ops serial8250_pops = {
 	.tx_empty	= serial8250_tx_empty,
+	.frame_limit	= serial8250_frame_limit,
+	.handoff_frame_tx = serial8250_handoff_frame_tx,
+	.release_frame_tx = serial8250_release_frame_tx,
+	.write_frame	= serial8250_write_frame,
+	.prepare_frame	= serial8250_prepare_frame,
+	.finish_frame	= serial8250_finish_frame,
 	.set_mctrl	= serial8250_set_mctrl,
 	.get_mctrl	= serial8250_get_mctrl,
 	.stop_tx	= serial8250_stop_tx,

-- 
2.53.0


