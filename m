Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4C2606A324
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 21:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1qzOjjl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqRtk2hY6z3fSK;
	Thu, 17 Dec 2026 08:31:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797456686;
	cv=none; b=XcbfnqNWbHIEtyMixLJB3XZUBQt+hXvluOkjP51rgX30JN3zNiLDYwNdfgGFGlQlcKPUhxE/oOHBY4Y9QUV28eFMfdG5gAYRtk+Gkxg4h5JSYRvkvMc+JeJGwfQUMSEfViBro7R2qYQDWR4EhP9vCoa52oN7ynHDMqMejMudjKVifE1XJVjc08fTPs9b98Yn9b/9Knsl/R32Cew1W0/hUz0UoFB3ak86PSXRh5vIEJusy8YbC02QORgcAPfcipsT7kytM9J4STS+o7NZcguoW1hZQ9jLudBFaxxWUNWsM3kSTYVCRKiwHqp0SBIk5xuq1llCAk0M/VZjgWE5Qx3IZw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797456686; c=relaxed/relaxed;
	bh=+WU5qxzaFapFC+iko0EkcTuDcTK8m7nRP7RVmNVzBSM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=SZAtiDVTrBLg3oTLlaiB2pJBpRHttHInT89kOtMqckH2n/1WKo/bna3Gg4c4knBXtHt5/SaUKhP+QfYPEu0aOR3dBwe3Rcyzus3BW3hHGV8RSLnVPG7DUlgXNW5PP4j9LoFxVUN5w+joXXvtkV/eWqlJJ0saCPsPRJA7GRgo2S5C1uiv45/8DNPS9/AmJCw/PjbMzY7vjMgaYy50nV0oNsoK7QqOsxdUkZDp1XLVPvZ+yDJBcW6zdlr6VVEtmN1ISkKYCyeFKyTz58a4sHf0FRboqNJwxVRemnJm7Lq91FjxQ8t6YVWmbpbRnvpDQOgRiOh14Bt9imwRYgbzq5qUIg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1qzOjjl; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1qzOjjl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqRtj4Rh5z3fSC
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 08:31:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8DA9160D20;
	Wed, 16 Dec 2026 21:31:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D0F31F01569;
	Wed, 16 Dec 2026 21:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456683;
	bh=+WU5qxzaFapFC+iko0EkcTuDcTK8m7nRP7RVmNVzBSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P1qzOjjlDbPyBzIpWH8rTxuDYbLnuaZbtXA2EVqKPxRL1aemn8NzqsctRo91uR9vI
	 tjLPGh49+q1vyBYDtwPfsWBQsW7lb7SDl0P467GiXvxAluIuaBYMmRIq2rBuId6BzF
	 oreO1nqK1HkIM7J+kjQrP89RcrKfHLxAHZn7FtHZgdf8RpKZOEhmhyZn+qpgTdmIaG
	 G983xhvCSLuvXwyY+Nu9mhARubTiNXn5v/F4GBRDyBY0GDzCKcMDbDDKWwjEmT8dal
	 kQYWUD/vryg6C9c3CImukIfOpgsNGl5tIk8DgZiQeE+xe6DftrL2A7/jDrrzXwDvLT
	 89mUgCb/nCZAg==
From: Helge Deller <deller@kernel.org>
To: sparclinux@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Chris Zankel <chris@zankel.net>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Max Filippov <jcmvbkbc@gmail.com>,
	linux-parisc@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	linux-mips@vger.kernel.org
Cc: deller@gmx.de
Subject: [PATCH v2 6/6] mips: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 22:30:59 +0100
Message-ID: <20261216213059.23508-7-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216213059.23508-1-deller@kernel.org>
References: <20261216213059.23508-1-deller@kernel.org>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

The generic header now handles the big-endian case correctly.

Signed-off-by: Helge Deller <deller@gmx.de>
Cc: linux-mips@vger.kernel.org
---
 arch/mips/include/uapi/asm/msgbuf.h | 68 -----------------------------
 1 file changed, 68 deletions(-)
 delete mode 100644 arch/mips/include/uapi/asm/msgbuf.h

diff --git a/arch/mips/include/uapi/asm/msgbuf.h b/arch/mips/include/uapi/asm/msgbuf.h
deleted file mode 100644
index d546642fc67e..000000000000
--- a/arch/mips/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,68 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef _ASM_MSGBUF_H
-#define _ASM_MSGBUF_H
-
-#include <asm/ipcbuf.h>
-
-/*
- * The msqid64_ds structure for the MIPS architecture.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- *
- * Pad space is left for:
- * - 2 miscellaneous unsigned long values
- */
-
-#if defined(__mips64)
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-	long msg_stime;			/* last msgsnd time */
-	long msg_rtime;			/* last msgrcv time */
-	long msg_ctime;			/* last change time */
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused4;
-	unsigned long  __unused5;
-};
-#elif defined (__MIPSEB__)
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-	unsigned long  msg_stime_high;
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_ctime_high;
-	unsigned long  msg_ctime;	/* last change time */
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused4;
-	unsigned long  __unused5;
-};
-#elif defined (__MIPSEL__)
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_stime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_ctime;	/* last change time */
-	unsigned long  msg_ctime_high;
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused4;
-	unsigned long  __unused5;
-};
-#else
-#warning no endianness set
-#endif
-
-#endif /* _ASM_MSGBUF_H */
-- 
2.54.0


