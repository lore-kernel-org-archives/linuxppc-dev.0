Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87213606A683
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYpTtbAb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr2hz3VgQz2yrN;
	Fri, 18 Dec 2026 07:40:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797540003;
	cv=none; b=AZy9yj6HGPoQvYbfbyVbE7dzFgKLnmcFSfPUN18yy6qEBJ6zxIXiFJO/K3jN44AQmhViM21sOtLNSgsh6bYaJo+mQft8Q6Re+m9I08Wr7JCi3rD5++f00dS5kaoRb3nFUWEnxD8aqpZeftnKAh1KJhw4o1JURssCpIELzNWjhfTJrC+smOdnV9s6ZF7p/3RsrHn8Vvw1B0CoMLvxFDMtignzczgirDmslkN2QFPDhL5iiMRaxfU2+DRdSntQJ2u81dIhLsw2KWw0W/il+P3dIG7jcVd6QUbUF4Xgr/N65br4yhslchE7kGbI66VnvIe8y0c6ij4AVrI/VWZvCGTK8g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797540003; c=relaxed/relaxed;
	bh=tTE+vm5hOrG2RpN+KrsqN930/McEfBHzF6cKtdiG5Wc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=H2uEtH0yxWhAK0UBQzn2yIceyDmTKSYJlH41IhoKS50e+Uc085pwAqkkrqJaxoFYkOiPSiIBX2kvfLl3rt+UCTcv5UvQyuIz7Ph0oeA8ndvSs28rOOFogSNT7yTqfUw/5Ia4b3VMU/6ecyvuKPnGZsBM7vHFqUhwN88Bf/renkos88u3j/dC9csHHihs4kf8doE2+QdSRB+LlAAg8M1yQovG1Vv9LdHMq24p5ttcoVV+XirPY0XMcqQzbwhY8PzstY0hxpqp67oRyYb4Vfw3+Zaab843skfW1yZ+u0nCKB6Bg9QHETFeqBym+JU6PRwVSBKWRw6BP8n1Wt0uTYgLAQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYpTtbAb; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYpTtbAb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr2hy4DVTz2yr7
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 07:40:02 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B26556205D;
	Thu, 17 Dec 2026 20:40:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97701F000DA;
	Thu, 17 Dec 2026 20:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540000;
	bh=tTE+vm5hOrG2RpN+KrsqN930/McEfBHzF6cKtdiG5Wc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fYpTtbAbNK45y2LsmVUwgdtdTfaCXDchgpdn4UaDA+OcUfI0bsLLTSdUU1qesk/32
	 zFzGlZ1lAe567vptDQdESou2CywKoV3KddJRT6TwL/pwWnec4/Fma+2/kLpDQwqEQV
	 iq0btOy1p4t1ABf+e5Wl+/002nAOheWf85AGGozzOagcZ5foalfsRde8+2NUt+XFyx
	 kGgUL2xTNPBrppG3HR4EsRNvWNYgQ6qd9mLR3FM1Z5UR4SChTlIcBJdqklBTBuFb/+
	 jrlLjWRBLqgXovYsjzpVLVytGEx4BHww502/kv6eayL8hO+Hy+VwdB2XAHVuKm8qif
	 xgqUEf0u13AAw==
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
Subject: [PATCH v4 3/7] xtensa: Use generic uapi/asm/msgbuf.h header file
Date: Thu, 17 Dec 2026 21:39:42 +0100
Message-ID: <20261217203946.4540-4-deller@kernel.org>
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
Cc: Chris Zankel <chris@zankel.net>
Cc: Max Filippov <jcmvbkbc@gmail.com>
---
 arch/xtensa/include/uapi/asm/msgbuf.h | 50 ---------------------------
 1 file changed, 50 deletions(-)
 delete mode 100644 arch/xtensa/include/uapi/asm/msgbuf.h

diff --git a/arch/xtensa/include/uapi/asm/msgbuf.h b/arch/xtensa/include/uapi/asm/msgbuf.h
deleted file mode 100644
index 1ed2c85b693a..000000000000
--- a/arch/xtensa/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,50 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-/*
- * include/asm-xtensa/msgbuf.h
- *
- * The msqid64_ds structure for the Xtensa architecture.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- *
- * Pad space is left for:
- * - 2 miscellaneous 32-bit values
- *
- * This file is subject to the terms and conditions of the GNU General
- * Public License.  See the file "COPYING" in the main directory of
- * this archive for more details.
- */
-
-#ifndef _XTENSA_MSGBUF_H
-#define _XTENSA_MSGBUF_H
-
-#include <asm/ipcbuf.h>
-
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-#ifdef __XTENSA_EB__
-	unsigned long  msg_stime_high;
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_ctime_high;
-	unsigned long  msg_ctime;	/* last change time */
-#elif defined(__XTENSA_EL__)
-	unsigned long  msg_stime;	/* last msgsnd time */
-	unsigned long  msg_stime_high;
-	unsigned long  msg_rtime;	/* last msgrcv time */
-	unsigned long  msg_rtime_high;
-	unsigned long  msg_ctime;	/* last change time */
-	unsigned long  msg_ctime_high;
-#else
-# error processor byte order undefined!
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
-#endif	/* _XTENSA_MSGBUF_H */
-- 
2.54.0


