Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A13A606A339
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQr+EyJx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr2hv4qZ5z30V4;
	Fri, 18 Dec 2026 07:39:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797539999;
	cv=none; b=MavuGI/JqTFdsKzqPj4KgU7a43f1DFULUL+G/hYQdc5atJWMCVftEY18petwQWs9M1QTC+rSUXF3NYjelSMvvW9KX6ivh8udcHo1qncQgzUAsQnIkOVPvH9e2J9Z1kQRrWvIUOvTbc4KIfoxAg/0l46eyVKdwFd0E3xyRLUGCuSkRJoczlotJMMInTPbItPFT0TRUvf8gUUajpNQ5moNt79xNBdwCmJutm/FY72LFX95o1ADrKjJ0m00lj892kFs6A4rhwj6GdEz9G6QVHq2eCqHGEvIJ8k7mWiDkcNcGwPApWGflb8CAzj5iHt1AMw52m3AL3miNgXeXwU0xLq+6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797539999; c=relaxed/relaxed;
	bh=hujAykAxlT/4CRhURt1Sg0xYMUAer8UtL3vAJJA7b7E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=eNwCW3315GVdNGb3rg+5D/v+G6kweSE7Wa1mCIXldQbUwpdIt45UVajPQb3tM2VYpL3U9wKKwQMQmfaGN7sjwsTHTpalw3oFoyqlovykiltWc+O9iF6IzeNvl+KpfZWgAEBGv2xyalZW2+UQUw1aQUSVxZk2IiRMH9GYwMYMKstOYOzYalOhsxv3Ex2MmGk9Tek3wHPuadmVsu3iPrmBTCMAKNX/56ZtbLZnx5StLbADlF72K7AQ8WBEReYzWeh4SL++0e9ERbssnfp9JF0Oqlujn8TR9CA4lSi2zW0IRsKsjWN7Cx/9GSQh37IFbSHwDzOPMtWF1nqBglYUgdhCAQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQr+EyJx; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQr+EyJx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr2hv17bgz2yr7
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 07:39:59 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7659941B26;
	Thu, 17 Dec 2026 20:39:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7A761F000DA;
	Thu, 17 Dec 2026 20:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539997;
	bh=hujAykAxlT/4CRhURt1Sg0xYMUAer8UtL3vAJJA7b7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iQr+EyJx7d6lQ2gT23w6L8DoFlX1P1KCUi+/LvbEsxtcd5QTuOHfWf6uB7V0dvJGI
	 Vtm1u99BQoNIGL85m8r+sg4a1eW+IrdhJVSJFmQf9V+taiCH/D2HOeEJfBXk167qYG
	 hjHN/877k0ca3Wpo8xPGtVK6XL0xst2M6/+RVjYVV/ErNTyGT8rt64mkhgIvOr4+vF
	 ETmB1Ozpm8vWtOUekg1K4OOx24E+AJ2R8ByJCRItfGUKjkNlfWM2E/uBZjl27UcX/y
	 9MAYMFS1pjRRY+/1jg6ohbeXOxSplD3LaibPQQujht+Cwhf9JjaiPqkJ1x02priJx5
	 1WNp4qnvX8NAg==
From: Helge Deller <deller@kernel.org>
To: Max Filippov <jcmvbkbc@gmail.com>,
	linux-kernel@vger.kernel.org,
	sparclinux@vger.kernel.org,
	Chris Zankel <chris@zankel.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-parisc@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Andreas Schwab <schwab@linux-m68k.org>
Cc: Helge Deller <deller@gmx.de>
Subject: [PATCH v4 2/7] parisc: Use generic uapi/asm/msgbuf.h header file
Date: Thu, 17 Dec 2026 21:39:41 +0100
Message-ID: <20261217203946.4540-3-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217203946.4540-1-deller@kernel.org>
References: <20261217203946.4540-1-deller@kernel.org>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


