Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B20E3606A6B5
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4H98blY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrST81lddz3c85;
	Sat, 19 Dec 2026 00:01:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797598876;
	cv=none; b=IG7ppy0cUz/z7anLvYNWiBv8qXw9SOJPOnZknT991pTAFo3Ijl0hSMr8WGfok2BLKdWWDaaP6KWhXuhPQ2xqOplTaxusMI3IO1LYEzDgzDo7WIPcoe+pCUvBcoPhXtqEj4dL0eQph7lXMjWDDbulZ9PkYbauVTqnNmSe09zqA+yfpukwx1QnWfxqgjezPQtl+AOK7/9F8uiVJa2nhAWz1Q9AlYdtmg0B8eGdQcnfrT+yUMLcrVSESdTO099MSnh2JLB5GJzz14QIvBzTf/gQZdUyvnXy26SucXDZF+FV8jyA8oHz6nSrl50gFSzmcOgDt07oi47jtE35sdHJPMn9oA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797598876; c=relaxed/relaxed;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DLh/Rp4k/nvBtbwPHcUeeK1igNzNhwjeQqQLiSBNoOhmlFHkgKBs0eGlsMmIv4ucniQopc23v5ln6ngydaSuvhF7hIqa5dXhNlK5ESBEroQy8BddiDatZx7uSVmBurjO04g1AyMkpIV6EW8FtXtzmBPnUVjIFWiHa4HSYS7+LQR5yYVdgSZO5UFmbs9l8ETlMp2mLK6kvBStTWCkzFNNoEP9/nPganX0v4pUk0cVexIo0nrdkCzxHcnWfb5eE7cB+RX5hzRMz5+w/y+1qJptzaWZYMykEFs8pom0y5/C4y1HVQ1bTxAWi3qF4FbxMYGi2cqbSYf1wiIpWFzcAj8UOA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4H98blY; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4H98blY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrST74nWCz3bW7
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 00:01:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C36045938;
	Fri, 18 Dec 2026 13:01:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D1041F000E4;
	Fri, 18 Dec 2026 13:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598874;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k4H98blYMe05Epy5dyxbRtKcNkOhCJGomv1XXAOB0m1IFWih+oFbtFMZL4UYpI6W8
	 H+rN2+AiwZkfGDXvuFc9x0WK7kRcVA+5+OSh2J6NcPh97cTLIi+NZxqIH/Uv5j9iCP
	 kBt+zgUSLDoTu3gsUWoFmNNTA417nBQp5S05nwi9DyoV42KJWnIQw08C8dBeBAw0Td
	 yhgbdum+XTayBDi1/7hA2buqIST6NXiAVR1h7HkTF0zUgH9kLVC0cpdGP9vpVPg8p6
	 mTVX4OrYkVcIoRaBFZJd0aXrKfwPy3jCNyAKbX+1Jw8wG96iHKMXCQsRFO11rk73Yd
	 BYLhlQviZ2p5w==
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
Subject: [PATCH v5 5/7] powerpc: Use generic uapi/asm/msgbuf.h header file
Date: Fri, 18 Dec 2026 14:00:52 +0100
Message-ID: <20261218130054.3105-6-deller@kernel.org>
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
Cc: linuxppc-dev@lists.ozlabs.org
---
 arch/powerpc/include/uapi/asm/msgbuf.h | 36 --------------------------
 1 file changed, 36 deletions(-)
 delete mode 100644 arch/powerpc/include/uapi/asm/msgbuf.h

diff --git a/arch/powerpc/include/uapi/asm/msgbuf.h b/arch/powerpc/include/uapi/asm/msgbuf.h
deleted file mode 100644
index 7919b2ba41b5..000000000000
--- a/arch/powerpc/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,36 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef _ASM_POWERPC_MSGBUF_H
-#define _ASM_POWERPC_MSGBUF_H
-
-#include <asm/ipcbuf.h>
-
-/*
- * The msqid64_ds structure for the PowerPC architecture.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- */
-
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-#ifdef __powerpc64__
-	long		 msg_stime;	/* last msgsnd time */
-	long		 msg_rtime;	/* last msgrcv time */
-	long		 msg_ctime;	/* last change time */
-#else
-	unsigned long  msg_stime_high;
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_ctime_high;
-	unsigned long  msg_ctime;	/* last change time */
-#endif
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused4;
-	unsigned long  __unused5;
-};
-
-#endif	/* _ASM_POWERPC_MSGBUF_H */
-- 
2.54.0


