Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4343606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZvRo0Av
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr2j8497Sz308H;
	Fri, 18 Dec 2026 07:40:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797540012;
	cv=none; b=mlxIug7/hBx/LsWIDr1q0kz3CqO0Gsl6NKMyzWVZRSRkVlwb5kJMclD7MCPXUOWIAScTk9BZSJnbM4YF7R/uDrznBySYBi16h/ALGaUGnIww+s9y/V931CjydeWixlHJUUc6e2dalyrlDZyhk2WzSsIoX4FavMSKuOtt4Mr5o77+OzbxRQ5fOhLd4P4gYHyxRNs86JamOKqhGvJUfCOAF7t6Wu2kMaIwx2mpG/T/gVGGfCFgywPJmu9TVQDEZaQTtxDeBHakK7q1BhaQ8/SwU3IJe0sW4LU0xWb0mR3aWTTeppJ7YzPgeyuweckghbHqjZryPeo/rojNTzfGc6V3ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797540012; c=relaxed/relaxed;
	bh=+WU5qxzaFapFC+iko0EkcTuDcTK8m7nRP7RVmNVzBSM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=XFwXZqxQT1wqzdfhOoZu7B+6J5jkcx3fZf+kGWjef6Pc4GJ+hdeMKpAIySTdoQsP3LvN5fUv8XSiaQiT4c7lAPiBgHUcOGCL87XnqRXBu0bmja3bw3JZUeZZzwSw2vNFgScfvtFxI+IXp7xOnMVBRjk1VZskLy2mIi8V32JyAbIkUU1mPoDbD8weh4EzJflTLlghV+31W/8pTr8ci6S+/0ik5UorxFMmvZsf/KhZ1OvAarQ74wcDFuOcsFUOsudrd1nNFEBua5ctIaIhBlgU8P0sKETlFSdaX7Azimw0yQ4q9SoPSr0sxoPPY8g+2E+t+X/F3Yr69LhmoC3hYWJcOQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZvRo0Av; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZvRo0Av;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr2j75klMz3080
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 07:40:11 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E68826253C;
	Thu, 17 Dec 2026 20:40:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09CA61F000D9;
	Thu, 17 Dec 2026 20:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540009;
	bh=+WU5qxzaFapFC+iko0EkcTuDcTK8m7nRP7RVmNVzBSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XZvRo0AvZCnwINaxJOil3FxPY0LkYcLmc4NKv1LRoeF0BjhdJhF3LGO2Fc12KhVxO
	 3EwcIKAE8HuKcUsH5C7E4lUXj1cyoilY8/i/CTQ/gK4i0pBfjqv27RBCK6ao3ltMN0
	 Dw85orUovgjcAqmCWzxqMWvCAnsPfr1RDRwjb7PIe53cdiMn1WLC1SOKJV8MRcQ5c+
	 kKhiJ/TwjBPlpFgJ1c7O+UioKPqYoIidSYQjnLJE4XNGOt8ymj77/78JpLk2LsuRpq
	 8DsBOFM34T/QWuDGcSLzpqdOhnk88wK13NCAbXGsNet4nCwiiFb/wBnXasZMY/CRS4
	 3wASHtgr0+Zuw==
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
Subject: [PATCH v4 6/7] mips: Use generic uapi/asm/msgbuf.h header file
Date: Thu, 17 Dec 2026 21:39:45 +0100
Message-ID: <20261217203946.4540-7-deller@kernel.org>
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


