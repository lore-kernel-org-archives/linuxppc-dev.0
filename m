Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4FB606A6A8
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 19:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPdy9/1l
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jljRy4LYbz2xlh;
	Fri, 11 Dec 2026 06:28:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796930926;
	cv=none; b=XsNapiEWD2eRBB4HHaiilG4vWAV/9wgelrUExfG6XM/aE5VqKbOyRxR5SwqvIl26YharpvBg3irpCYtnghbxwVWQ2c45UFLF2+OSMuVzbXUuuNqGPx5+5CBIbjLvrLyt7jRMkFzl9xyYKeTo/rXf0GsghuLtbFQuFchKUWUNbNwgESsGy8ffUpxjzPL23eJdRQ7uNB6sgaoVV4muMnvB9j5lqJdSb8JZLWYew944X3upUalBEHA+SSaogdIH8EIqbS89EPW2SarfqZzRSYVt+c5WxTM6IJsTh1NsnCn+j3qvMUAaK9DMM2uii/e8ldJD52TrI5SpiUxF10hW3VNb6w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796930926; c=relaxed/relaxed;
	bh=20MiRYg6iRCuTkiNHncQJ38RD1e3P9Wi4jaddTOXre0=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=VFt8FkVEFZcwY2VCrnlcOc/2wbl3/EJH024DYSsBxdw/vtTZKHMglYvAA8T+Apwu9P9hSl7sJeQC1Jf2w8Z4PVnIjDJ5DpN5Psz+i+CTmbFEGdWHASVuxTWKmM3GjeJ0uMkjtVXoaSusoi6ku+CdLrmVf2J3wMHSYx5At/lljzr0j4KqLoUb7wE4or2C7QDPofiEK2x1eHCdeJSmopKzVx8tEFQC5nTWM5GoiqSQIwkMj4AsXXVVX1kqKfwfVgCpBjqrsHo1TrKaSsKnN5QWOOwEt+MbMkPEIrTrbFNxdGA0jY5WOCR9XufAAnTrPpnhs9qeNisLokTtQ/4QhjIxEA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPdy9/1l; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPdy9/1l;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com [IPv6:2607:f8b0:4864:20::c2c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jljRw56cFz2xfK
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 06:28:43 +1100 (AEDT)
Received: by mail-oo1-xc2c.google.com with SMTP id 006d021491bc7-6d68de53053so145793eaf.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 11:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930921; x=1797535721; darn=lists.ozlabs.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=20MiRYg6iRCuTkiNHncQJ38RD1e3P9Wi4jaddTOXre0=;
        b=cPdy9/1lc5eAO3yXLWTyhSWb5Zd1bxarybmX9wBDRUrQPHsTOL67Ths09jhbsBAWKd
         9ZINKWOl2+aUIE7lVVkG/ZbXS8sMoii+095ugJKloeetPf++T2Y/q2M7PEPjEYSbxg6B
         u0onTIgjKPie3flSX/lYZjmNNy5+74fWhSeraKU6iY0o/JJHGY8ViN1U3wRfxa2hHFkl
         yH3WX2R1mmtTNtiuTsoA9g7PqpRuzeVfdZuzwQ91Px0HMmwwJRAbLN5RvNAAwplzaemy
         O97X+qP7F17CxLpUbHLrzL668vw8xYMHEafpmv8Imd7pf3HyQ52s+Sfx7wWpzcjdfuII
         oIPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930921; x=1797535721;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=20MiRYg6iRCuTkiNHncQJ38RD1e3P9Wi4jaddTOXre0=;
        b=EPXZ3Vg10t0mTm/diHkIE9MzHN/RniOTCnUiZu25q6bwc7V3c86JzOMv+E6XrkJr6l
         wErIJnje7fSEdiM7NYw0vhgt5LTn7tOYIBfKxVYVOcoFWhO9Te1g8k3m+gYUkTmdiOif
         ZoexTvhsNnr2hWZX3q2ELWRvheoI8G81hLmwo0tWWX/GDWsElDXU2tx177RA/Mnf7Qdx
         kOS5lGp0afRvGD6r2SmETQT1H2HZ7ryJ1UN8axaDGoJDVYtcIXwCGmw+ZnvdZekp3e51
         zsD7nZKdX9Hf8wa3cx2u+o9ULR9wrSX8aGKnpZ7Uzb5FWJ0v2FKew0QydryJ7D92dltr
         bLbg==
X-Forwarded-Encrypted: i=1; AL+hErHA7wXEW6B3/4niN8UgHMNj+tieVZw/ha0vukHBJ79+hgMSpej5dHKnVNFN8d/QHcisAr1sFrXAWqLY2Cw=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+pkVGOQ4bmpeumYVnwgRnHX/6x3Ax1YmgxCEPMgSZwJ5DriiGX
	9AtoYskRJBgDCc/0aHV/dL7qI+hPYZ1YRU4LCCezFzNHhuLIU2VAZPlu
X-Gm-Gg: AZFdTZdoTOL/UfkIUTOLMzFpgzjPaIo8GIPnws8CfllRvXd99MkAWGLUjJm+K1xgnih
	xntakIKw/2TLXBmimpIy+8J+9z8L+QmZiorYyJk6CvGKequMT03B1zXga9qL8qHc1fbIKM+jPUf
	UCn6N2etmIBrQbVqG/WL58aOufQs3ZyqBTboSUudw2wNdra0EcRY9tMYp7h+yqOiTqcZrWTnWUe
	Qwfj9gGwUeuWvJQo4LeTFteYpxHzuniQd6dTVUsADLcbzD9ITr1H1HImooCfECgdRMjPB+I3x3D
	Yng5omqdWTY6TuE0Qzk4Mjl+ql+JqbKhR3g6Vv02t4fuw/qfMfqZne67d1qV5xL5jyOVVupw9Ov
	wtZsgMmIRrAF/T1F/jYkB+cFYAu1/4+7BGl/0uN6cyYYYArjDM86IXO5ngMm0VmivKxCI8iHc+T
	nzNle0hNwQkWFIzFhpFKQonDKsDQAEc8B0PtO1p2j/QTA4rHaBAyUPTdES/k6b2cZ1ILg4/0ajp
	NeqimICrK9gsIQBCWQO9iHdGughIkvuVGrs5GfAEX5h7tPEDz8b0bMGZqDgut9P+/guPPaqQPUw
	ZO8sEuWGdMcNjyNsCWAyuEMyF5ZCnqwyy01KYrMsZwtipkrIHYwVyGyPkDEuOLJJ5nFJtKaPUqD
	BEJnYH9TZeCBT03uH+dXNx2ERn4DztervzcjtxOqj/JV8LnSgqYZ4OCV7TWNOKy9Tx9h3at7noA
	0a0Bzkc9qtZ9C2FgB76H/F3XZ5iWUnnLL6yulFb7rYgjndh4rcrD+HEYIak6omSUQQIGZcfzldn
	sny
X-Received: by 2002:a05:6820:c2ca:20b0:716:cf77:fa7d with SMTP id 006d021491bc7-71c29bf76ebmr3886325eaf.43.1796930920661;
        Thu, 10 Dec 2026 11:28:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 0/8] serial: add atomic framed transmit with 8250 DMA
 and io_uring
Date: Thu, 10 Dec 2026 12:28:30 -0700
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ7CIBREr9Kw9htALcSV9zBdUPi235TWADY1T
 e8u1L3JbF4y82ZlEQNhZNdqZQFnijSNGeShYrY3Y4dALjOTXNZcSwHx3XpKUGZmgEcwHh2kBWY
 BGvWplVJJYWuWBa+AD1p2+b35cV4/0aZiLI2eYprCZ3+fRentR0Jy/e8ohwNXVqnL2bUO8dZ5Q
 8PRTp4127Z9AWc8eyrWAAAA
X-Change-ID: 20260821-submit-serial-framed-tx-v1-8e83b22721c6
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some UART protocols use idle time on the wire to delimit frames. They
need each frame to be contiguous, and the idle interval must start only
after the last stop bit has left the transmitter. Ordinary TTY writes
can be split across driver refills; tcdrain() does not reserve the port
through the following delay.

TIOCGSERMSGCAPS reports the port's limits. TIOCSERWRITEMSG submits an
ordered array of opaque frames, either as an ioctl or as the cmd_op of
IORING_OP_URING_CMD. Each frame requests a guard after physical TX empty
and can also specify a minimum interval from its start to its boundary.
Serial core copies all input before acquiring the writer lock, drains
older output, and holds the port through the final boundary. Progress
counts complete frames and their payload bytes.

Standard DesignWare ports opt in. The 8250 implementation can prefill a
FIFO or submit a whole frame in one DMA descriptor. Frame data sits
after the TTY FIFO in the same TX allocation, so echo can queue without
changing a frame in flight. Software RS-485 direction changes bracket
each frame when supported. The io_uring path uses unbound workers for
blocking TTY commands. Applications using TOSTOP must use the
synchronous ioctl so job control runs in the calling process.

For Modbus RTU, for example, userspace supplies the ADU including its
CRC as one frame and requests t3.5 as its guard. A related earlier
discussion considered a global inter-character delay [0].

[0] https://lore.kernel.org/linux-serial/200802181336.26328.rgetz@blackfin.uclinux.org/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Drop the explicit UAPI version fields. Use reserved fields and flags
  for compatible extensions. Limit a message to 64 transfers and 4 KiB
  of payload, and cap its execution deadline at two seconds.
- Require write access on both submission paths, copy input before
  locking, and validate the active hardware limit before taking ownership.
- Reserve time for each frame using its FIFO or DMA timing reference
  and the RS-485 direction delays. Count only complete boundaries.
- Synchronize flushed ordinary DMA before releasing RS-485 direction
  and timing the first guard. Restore ordinary TX service if the handoff
  is interrupted. Keep ordinary and framed DMA states separate.
- Allow unbound workers for device commands, preserve the worker class
  across links, and restrict async serial writes to TOSTOP-clear TTYs.
- Link to v1: https://patch.msgid.link/20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com

---
James Hilliard (8):
      uapi: serial: define framed transmit message ioctls
      serial: core: add atomic framed transmit execution
      serial: 8250: implement contiguous framed transmit
      serial: 8250_dw: enable framed transmit on standard ports
      serial: 8250: transmit complete frames with DMA
      tty: forward io_uring commands to drivers
      io_uring: allow device commands to use unbound workers
      serial: core: submit framed messages with io_uring

 arch/alpha/include/uapi/asm/ioctls.h   |   2 +
 arch/mips/include/uapi/asm/ioctls.h    |   2 +
 arch/parisc/include/uapi/asm/ioctls.h  |   2 +
 arch/powerpc/include/uapi/asm/ioctls.h |   2 +
 arch/sh/include/uapi/asm/ioctls.h      |   2 +
 arch/sparc/include/uapi/asm/ioctls.h   |   2 +
 arch/xtensa/include/uapi/asm/ioctls.h  |   2 +
 drivers/tty/serial/8250/8250.h         |  20 +-
 drivers/tty/serial/8250/8250_core.c    |  29 +-
 drivers/tty/serial/8250/8250_dma.c     | 126 +++++-
 drivers/tty/serial/8250/8250_dw.c      |   7 +-
 drivers/tty/serial/8250/8250_port.c    | 178 ++++++++-
 drivers/tty/serial/serial_core.c       | 708 +++++++++++++++++++++++++++++++--
 drivers/tty/tty.h                      |   3 -
 drivers/tty/tty_io.c                   |  45 +++
 include/linux/fs.h                     |   2 +
 include/linux/serial_core.h            |  75 ++++
 include/linux/tty.h                    |   3 +
 include/linux/tty_driver.h             |  15 +
 include/uapi/asm-generic/ioctls.h      |   2 +
 include/uapi/linux/serial.h            |  49 +++
 io_uring/io-wq.c                       |  15 +-
 io_uring/io_uring.c                    |  58 ++-
 io_uring/io_uring.h                    |   3 +-
 24 files changed, 1287 insertions(+), 65 deletions(-)
---
base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20260821-submit-serial-framed-tx-v1-8e83b22721c6

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


