Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB61606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 19:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCvByxKc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jljSC2RWPz3c2V;
	Fri, 11 Dec 2026 06:28:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796930939;
	cv=none; b=kAg5DVHOgCQwPClo9bcKFgv2lCoW7HoCxO4gqxRbPBkfhdWVS3+A79pHV75FrMRxd9wHIvt9SUHJ/WF86JxDg+VG4DkUrEIJqedRvhkIp569f1nyooN9DgwbrlawWlVjSiyS0q3M1w/c6gKGipSaxd/vk8tuTpVCi3uHUmooE555wILtXdZkKe5dAn7ZYyDefO+GACi+DBQhQ2WnkCLLesn5BkAB+V7bTnMQNqnCNSQh8fRJgAZ2W4a++/bHCry16xmX/E/MXDy6LrHZ5iTVwB6EJCoE5F/HKFJShfWUu9B/bG2YJXFMVlO5vu10EBgbos1S/0LFaofoq3X0aGNwqA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796930939; c=relaxed/relaxed;
	bh=bo1rW5yzE6ZqxRiUpiASNZ/RfgY5bg2tAe8PS9TH3v0=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=k6Ex/ciqomFA5f9ac1Z+CvSIiisKHUz49pb6u8/2Dg9lgAx9zu8bdKZOnwHmnVdDFbw/ZDhNF2KbVNp2RQ1R6rsGFixCYNvCgbfkuUxdkiyP6EPYkpskwOjjWuDTuoFMLhkfl8nOBv0UyNsQ5TNwxbLWSVlnyPdeVtMT6WlFSaaEfP6T0+W4WFAMuXCFRROx8xcLWEofYO1k+a4SJlxqFEp6FHFw23mfAyoLlmKvsjFsiYkJV+nZwzYIbccRR+HW41rwMmfLBlAVet7YqVXTtqmGPF0FVIJ3W9ARu30YGaZJZ9ewyQ6ao2jYiiBczEuxrCfOGYlBtVZZKPAEqtJCAQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCvByxKc; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCvByxKc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com [IPv6:2607:f8b0:4864:20::c2e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jljSB4ZXQz3c00
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 06:28:58 +1100 (AEDT)
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-6d290b10a35so90535eaf.2
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 11:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930936; x=1797535736; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bo1rW5yzE6ZqxRiUpiASNZ/RfgY5bg2tAe8PS9TH3v0=;
        b=DCvByxKcVKeGyjOfxwJgwOaO0icERFqtvTAth4udU0IEp8WNqqpLPfW5ybr98c1O92
         zmJ7p9jqitjs6SwkCF+JoCyfZHo0syQemWHeP5hgRCwA6kiWVB3BJL3cTIkM7o0Xyh0s
         tqrnafG6JrBK69r4YzwnDJFcezs8N1zSFaSbAXPcAa8U4mDPdVtYXDz4UTm+cGmwQhF0
         uDb8AfCliGiYNUctQpvbKE5ABegzM2UMiR/amXxIsr+5e0Qq2R1hszdwmSBbvzj+PPg2
         7BytBzm3bNsZVKD8IjLp1PnoYOvtdfGbidmQvg23VKPI/mN6ZO77jPUO8qVWIyRUqoNV
         5llA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930936; x=1797535736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bo1rW5yzE6ZqxRiUpiASNZ/RfgY5bg2tAe8PS9TH3v0=;
        b=vm7jQ6V/YiVie6UNY9ovPNemqr4N6xugX+FdNuaVp3XtJl9kAPa7GEMp1CTjpbJYI7
         kHp/c7LC0DZhsoQ4+QRtL9yZa12thtIyVtYn7rydiCPSuzDUSRVK6m4dGcCvwpuTFyCf
         XRatADXB6G25ATxRBDjWIHOUDQYEeNwW6jUp6J5H1rpytOZLWOQX9meQeL27REpoWLq2
         C+eTLPW79q4ih3jIMCzb+ROBIVMyo4MfR0CDJY+gzWjZ3+B/+ITv2npnYnNNp0nMAf/a
         HHuUW9My2JgicRl4+lw3Eptt2oM7z7XN/OCIKzdz3FwZF3c4pJafAYu3wBOm6dGSkS5a
         paoQ==
X-Forwarded-Encrypted: i=1; AL+hErG4HbKTZVrdobBjaJeqQHN9Iq9VcAq2jXw214EVxj66MzIO3eqcaAptuTxgER6P2+9lAj0sLoeUXcBSEQQ=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9V4sBI9MDVnKEKjShxve0AVXqYkM6xXiczuZuEQH5YG938e48Q
	M+psxvdlxusZS0GCokghNIJuGJ4r+cQX7dyxZNTGRoUPmOsYE9fTZU7a
X-Gm-Gg: AZFdTZf9TPQ8ASNa+KKeVlGW5weoNE8tP+uGcq1AA0WxVHNIUen3cvQFNkFcl47voWn
	+C1VV0a8e1tBS4Vmk9bDuWIKZJI2HXDgeLWX7IpCqab48PjHnjYZXFhxKIWrMb8bozkZ8y0ANDQ
	XM+knJJ6dXrgou6F1qpMFvNKgk2m6aXbJefPlLKEsTxf/I6fxSwJSvtR9i99dJNNlJkl7v01xP8
	BHpjRwSf1uXM+y6iZ79m51O0M58+EO7S1Ue7zwxRDQo5lQEGORMq6rWIXUbXYhLOKlOHPl9EdOz
	ZtJ5ijV/xKsZY2ptSieq8mcihnRwBRsBWwmJdj1hBsSMLHtJPyOYDlloa/p+0TZXFwWCNBe64iR
	8q1JmL5fPdC5t0Dc5dPSt4Ou+u4iS8MqzX594kFREcFuBO3XO5vHEf317V6YhLRHPkBYxGsBz5e
	lPjw4SDOI2i9PYbQm+hwCtAD6FFrsSTLrIB6TlnOOWARHsJwLMVqCLndXCP5FAF3JK1tBANC5vw
	sOYmfxjJLIhrtYspW3bqu+Cmc2ft2B+AWT+CEydgmYQUR3L4qtIEUHU97cz8Ne/YWgXaX0GZLE3
	3I3eoPqocOfV3ea5wpQuvPdCqm2wgFI5iZTJz+hqZJS9dahbW9DwZEoqiBoxZFIk3Y4mPZ1oiao
	Mg1LdO8LNsutHD3p8vDuwXE+QGx5Lz7N47ke86jfwFEzSX3NqcKHYj74l8KMqStf1KtjR8DsBip
	uDNIIV+B3Un80ICqVgxu49JAl+eAnpZMGKTu49QdMB7v0E/oqRKAUJ4XD8kNW0gcbxEEbw3HVFh
	Un7
X-Received: by 2002:a05:6820:169e:b0:71b:79df:90c with SMTP id 006d021491bc7-71c29ba2341mr5896847eaf.79.1796930936142;
        Thu, 10 Dec 2026 11:28:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:38 -0700
Subject: [PATCH v2 8/8] serial: core: submit framed messages with io_uring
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-8-60c1edb6974d@gmail.com>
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

Accept TIOCSERWRITEMSG as an io_uring command on writable serial TTYs.
Use the same copying, preflight, transmitter ownership and progress
reporting as the ioctl. Check the file access mode and TTY error state
before deferring the command. Use unbound workers for TTY commands that
wait for the transmitter or an idle interval.

A worker is not the submitting process for TTY job control. Reject async
transmission when TOSTOP is set, under the termios lock and before
accessing hardware. The synchronous ioctl remains available in that mode.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/serial_core.c | 54 +++++++++++++++++++++++++++++++++++-----
 drivers/tty/tty_io.c             |  2 ++
 include/uapi/linux/serial.h      |  7 ++++++
 3 files changed, 57 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index 30ba0f6c6b78..3b856d43a400 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -17,6 +17,9 @@
 #include <linux/ctype.h>
 #include <linux/gpio/consumer.h>
 #include <linux/hrtimer.h>
+#ifdef CONFIG_IO_URING
+#include <linux/io_uring/cmd.h>
+#endif
 #include <linux/kernel.h>
 #include <linux/of.h>
 #include <linux/pm_runtime.h>
@@ -1090,6 +1093,7 @@ struct uart_framed_message {
 	struct serial_ioc_transfer *transfers;
 	u8 *tx_buf;
 	size_t total_bytes;
+	bool async;
 };
 
 static void uart_framed_message_free(struct uart_framed_message *message)
@@ -1348,6 +1352,9 @@ static int uart_framed_preflight(struct tty_struct *tty,
 	if (!tty_port_initialized(&uport->state->port) || !uport->port_dev ||
 	    uport->suspended || uport->flags & UPF_DEAD)
 		return -EIO;
+	/* A worker cannot perform job control on behalf of the submitter. */
+	if (message->async && L_TOSTOP(tty))
+		return -EOPNOTSUPP;
 	if (uart_console_registered(uport) ||
 	    uport->iso7816.flags & SER_ISO7816_ENABLED)
 		return -EOPNOTSUPP;
@@ -1643,14 +1650,17 @@ static int uart_framed_write(struct tty_struct *tty,
 }
 
 static int uart_write_framed_message(struct tty_struct *tty,
-				     struct serial_ioc_message __user *user)
+				     struct serial_ioc_message __user *user,
+				     bool async)
 {
-	struct uart_framed_message message = {};
+	struct uart_framed_message message = { .async = async };
 	int ret;
 
-	ret = L_TOSTOP(tty) ? tty_check_change(tty) : 0;
-	if (ret)
-		return ret;
+	if (!async && L_TOSTOP(tty)) {
+		ret = tty_check_change(tty);
+		if (ret)
+			return ret;
+	}
 	ret = uart_framed_copy_header(user, &message.header);
 	if (ret)
 		return ret;
@@ -1665,6 +1675,35 @@ static int uart_write_framed_message(struct tty_struct *tty,
 	return ret;
 }
 
+#ifdef CONFIG_IO_URING
+static int uart_uring_cmd(struct tty_struct *tty, struct io_uring_cmd *cmd,
+			  unsigned int issue_flags)
+{
+	const struct io_uring_sqe *sqe = cmd->sqe;
+	int ret;
+
+	if (cmd->cmd_op != TIOCSERWRITEMSG)
+		return -EOPNOTSUPP;
+	if (!(cmd->file->f_mode & FMODE_WRITE))
+		return -EBADF;
+	if (tty_io_error(tty))
+		return -EIO;
+	if (READ_ONCE(sqe->ioprio) || READ_ONCE(sqe->__pad1) ||
+	    READ_ONCE(sqe->len) || READ_ONCE(sqe->uring_cmd_flags) ||
+	    READ_ONCE(sqe->buf_index) || READ_ONCE(sqe->file_index) ||
+	    READ_ONCE(sqe->addr3) || READ_ONCE(sqe->__pad2[0]))
+		return -EINVAL;
+
+	if (issue_flags & IO_URING_F_NONBLOCK)
+		return -EAGAIN;
+
+	ret = uart_write_framed_message(tty,
+					u64_to_user_ptr(READ_ONCE(sqe->addr)),
+					true);
+	return ret == -ERESTARTSYS ? -EINTR : ret;
+}
+#endif
+
 /**
  * uart_get_lsr_info - get line status register info
  * @tty: tty associated with the UART
@@ -2209,7 +2248,7 @@ uart_ioctl(struct tty_struct *tty, unsigned int cmd, unsigned long arg)
 	if (cmd == TIOCGSERMSGCAPS)
 		return uart_get_framed_caps(tty, uarg);
 	if (cmd == TIOCSERWRITEMSG)
-		return uart_write_framed_message(tty, uarg);
+		return uart_write_framed_message(tty, uarg, false);
 
 	/* This should only be used when the hardware is present. */
 	if (cmd == TIOCMIWAIT)
@@ -3363,6 +3402,9 @@ static const struct tty_operations uart_ops = {
 	.chars_in_buffer= uart_chars_in_buffer,
 	.flush_buffer	= uart_flush_buffer,
 	.ioctl		= uart_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= uart_uring_cmd,
+#endif
 	.throttle	= uart_throttle,
 	.unthrottle	= uart_unthrottle,
 	.send_xchar	= uart_send_xchar,
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index cdd7e7134bbc..11cc06da8139 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -491,6 +491,7 @@ static const struct file_operations tty_fops = {
 	.unlocked_ioctl	= tty_ioctl,
 	.compat_ioctl	= tty_compat_ioctl,
 #ifdef CONFIG_IO_URING
+	.fop_flags	= FOP_URING_CMD_UNBOUND,
 	.uring_cmd	= tty_uring_cmd,
 #endif
 	.open		= tty_open,
@@ -508,6 +509,7 @@ static const struct file_operations console_fops = {
 	.unlocked_ioctl	= tty_ioctl,
 	.compat_ioctl	= tty_compat_ioctl,
 #ifdef CONFIG_IO_URING
+	.fop_flags	= FOP_URING_CMD_UNBOUND,
 	.uring_cmd	= tty_uring_cmd,
 #endif
 	.open		= tty_open,
diff --git a/include/uapi/linux/serial.h b/include/uapi/linux/serial.h
index 309a91ea73c7..44865dd25d9a 100644
--- a/include/uapi/linux/serial.h
+++ b/include/uapi/linux/serial.h
@@ -194,6 +194,13 @@ struct serial_iso7816 {
  * interface guarantee that the frame can be queued to hardware without an
  * additional idle gap between its characters.  Timing values are in
  * nanoseconds.
+ *
+ * A message can also be submitted as an IORING_OP_URING_CMD with cmd_op
+ * TIOCSERWRITEMSG and addr pointing to its struct serial_ioc_message.
+ * Use the ioctl when TOSTOP is set; async submission returns EOPNOTSUPP.
+ * Keep the header, transfers and payloads valid until completion. Set
+ * completed_transfers and completed_bytes to zero before each submission;
+ * an error before the kernel accepts the header leaves them unchanged.
  */
 /* serial_ioc_message_caps.flags */
 #define SERIAL_MSG_CAP_RS485	_BITUL(0)

-- 
2.53.0


