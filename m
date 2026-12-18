Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E548606A33A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7qVHhq5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrST03T0Zz3c13;
	Sat, 19 Dec 2026 00:01:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797598868;
	cv=none; b=awT5tnUz92t5Vi9xdetVH3MvhJgSIk3+yqnTJEsDh83Spjo2ivYT58bX034Hb9NLPT7PhKvsODCQGMe+TYlRCXg5Q11Dy71e6dkMDluC8xMlYV63Cwkiejaf8XIVSuQ35lO9got6dggSSUqBiq/sTM2kShj0KAyCDbeM1eQHiop+BZcuBid0fLjbS4Mo3CtJmYJ++WlR8kV4+JA6fkNJ/c9UHMinDYBEcLqc/c1c6jbJRh9GEHFIWjLSoNlvEtyNUteVStAsYI0MeDGbDIV/jIKCv2qsMH8rzvl/kEgMTOxLJIz7wmhd35Mq5TE9u8SjtiRtZLt2MIDQkDCSkfW2og==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797598868; c=relaxed/relaxed;
	bh=hujAykAxlT/4CRhURt1Sg0xYMUAer8UtL3vAJJA7b7E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=O514npj6zP8/2IlDXywrAD8sI7+8TO7T6VSRn7yGs8fIgPUyvK9C1ioNqGlU+7iF7B9M9WO+2B3dqH2Brci4ORbB0TGTMQE0AVAKqPaez4lR26AjpkDI+W9hTju2UOV7YdlcZAUEqnEnop/yPCtG7OefCfas+i9FaVIM+fLo8M/4Ms/uffDzPcuUv7jwOkiuk6QACOFmasxDYintBuRWdYk1sUhgejw71UKgM8v3Ki1ChWTkYypqFZmxF4eZ2lv0J9mx7929II9WYj0kmC62ZejWkGHYcutMhudTtMZlVum6o7cxQ48AphcQwjYtUxedWvIHsTn8V+kcgIk1duvlhA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7qVHhq5; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7qVHhq5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrST003nTz3bW7
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 00:01:08 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5820460A05;
	Fri, 18 Dec 2026 13:01:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0391F000D9;
	Fri, 18 Dec 2026 13:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598865;
	bh=hujAykAxlT/4CRhURt1Sg0xYMUAer8UtL3vAJJA7b7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I7qVHhq5Al+vkWquDC9ne9BdouDly9ybULLcMxfLlVh60QTdERPwyiErO4/Sz4fD6
	 KTaPK6YBF49CbxXexyolFpbKiDuOQLa1ZB2FS/uSU47V4FzG6IqROOZ9Rh4OnVwQdM
	 QAky62Mn7N5j5EqTSOP2WZpcGbVTAB97hk3L/AP+VjRJZbFmaAP2cGrXKkRSdisVfM
	 5v00tAKzXhlI21/LaIAMfmGrSH625zavUqfv/vQ8nDAK7L4EnTq0SxDF2PeFprjVJf
	 eJA8vDZlpUTXvMBc9S2YbryiwqoQVuOF+KGJJVoGxyEP02exSah2VIWqHja16t9quw
	 wwbq3pQoZwwzA==
From: Helge Deller <deller@kernel.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-mips@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	Chris Zankel <chris@zankel.net>,
	Arnd Bergmann <arnd@arndb.de>,
	sparclinux@vger.kernel.org,
	linux-parisc@vger.kernel.org,
	Max Filippov <jcmvbkbc@gmail.com>
Cc: Helge Deller <deller@gmx.de>
Subject: [PATCH v5 2/7] parisc: Use generic uapi/asm/msgbuf.h header file
Date: Fri, 18 Dec 2026 14:00:49 +0100
Message-ID: <20261218130054.3105-3-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218130054.3105-1-deller@kernel.org>
References: <20261218130054.3105-1-deller@kernel.org>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

Switch to the generic header which now supports big-endian targets too.

Signed-off-by: Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org
---
 arch/parisc/include/uapi/asm/msgbuf.h | 40 ---------------------------
 1 file changed, 40 deletions(-)
 delete mode 100644 arch/parisc/include/uapi/asm/msgbuf.h

diff --git a/arch/parisc/include/uapi/asm/msgbuf.h b/arch/parisc/include/uapi/asm/msgbuf.h
deleted file mode 100644
index 3b4de5b668c3..000000000000
--- a/arch/parisc/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,40 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef _PARISC_MSGBUF_H
-#define _PARISC_MSGBUF_H
-
-#include <asm/bitsperlong.h>
-#include <asm/ipcbuf.h>
-
-/* 
- * The msqid64_ds structure for parisc architecture, copied from sparc.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- *
- * Pad space is left for:
- * - 2 miscellaneous 32-bit values
- */
-
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-#if __BITS_PER_LONG == 64
-	long		 msg_stime;	/* last msgsnd time */
-	long		 msg_rtime;	/* last msgrcv time */
-	long		 msg_ctime;	/* last change time */
-#else
-	unsigned long	msg_stime_high;
-	unsigned long	msg_stime;	/* last msgsnd time */
-	unsigned long	msg_rtime_high;
-	unsigned long	msg_rtime;	/* last msgrcv time */
-	unsigned long	msg_ctime_high;
-	unsigned long	msg_ctime;	/* last change time */
-#endif
-	unsigned long	msg_cbytes;	/* current number of bytes on queue */
-	unsigned long	msg_qnum;	/* number of messages in queue */
-	unsigned long	msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t	msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t	msg_lrpid;	/* last receive pid */
-	unsigned long	__unused1;
-	unsigned long	__unused2;
-};
-
-#endif /* _PARISC_MSGBUF_H */
-- 
2.54.0


