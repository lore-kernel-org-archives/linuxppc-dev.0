Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD14606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 23:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqRIFTtF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpt192pt6z3cLN;
	Wed, 16 Dec 2026 10:05:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797375901;
	cv=none; b=XaPP6xsXwwtygLM5aHA539cg0hZrdhk568MOOOu4l+Jv+42xcl/G6xCT6X5FWHfPQ6KA1xaSUX6LA2eb9XB11dot5t4GX7sJJwBia5wckpUGM5Yxw6+NREKD8EeySEopKfr/oN2LDh2kdk0xaR2VvktamCKDZ9jIL7UTC7nthco2GLX9oQx04zqeAhv7s8Hpc67uox5N2RTJZjtXxGGW2gkAXwZ4/wxC8wLdjAv39Wa8s4YUNOTSTwkp9HW9UDP2zN3QjLB8HYxRwAa3J1rrP+dpQTKFfq/CbxfavykcZv66T7vbqCV7wOq0tTemJ7SXcqxlgr/GgQOA0+3HK9VT4g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797375901; c=relaxed/relaxed;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Tlm4AJ6MW5kzMANLtTjRQxT5Df2CWzwKcxxaGvN+mgXeqzx5Q+yEHdxSKBExXo6dx8z9hw87NfR09TQ//JZbcHQifsW+Fq7fc123I/YQ2Za/9ssL2IzAExthQZ9n7sRfLh4KtBYWL17JSoLRQpD60l9fCqD5EpH4NekZQAJmr7Mi3QWJf2adyS3FWDy4zDn48y5qWM9EFSc1haDpnVUisPJKrRNc6NiizBQRiIecgv1Qpb5ZdWwni6ZIu/jUXX/fuKKaCcMK2AW5nEzeNs3MTURbwlR3hnQ27616zocXkthg8LK6x4tH9XW15TJMoittxwdFFTr1DS7rPe+Rg1o3ew==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqRIFTtF; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqRIFTtF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpt183hJ7z30DK
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 10:05:00 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9E3AF62545;
	Tue, 15 Dec 2026 23:04:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3AEF1F01566;
	Tue, 15 Dec 2026 23:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375897;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TqRIFTtFJJ7MmrcA6HLNhYNtCM6wUIz20oXH7u2FkruScQfyTU5JzIhLzndwG8kqU
	 MjFgDVBCpIZz9T3sjTNL51vIH5PgRWleqJ4qUtC5213RYORHoWgttG0ne0lc3M2iQd
	 2kA9k2tLEMLRB3c/q9x1jP+Xjv2B+6UHiAZvUBnlX0CGJZriJXR8nAjvS0C/U9FXXh
	 RQfkkTN4m2w5h6usoftN0kk0hR6f6Gfe8qBmv7zCuEY7Y5xnG5e9o2cvjN5iv8vq1U
	 U1xvFmzJkJxaFRB0Z3mVRYiLjicA3i/HO1di6SQ8pi1RmUKwsyy4uLqGmJafrItBvJ
	 ErF3O2chXE/QQ==
From: Helge Deller <deller@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: deller@gmx.de,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 5/6] powerpc: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 00:04:45 +0100
Message-ID: <20261215230446.22864-6-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215230446.22864-1-deller@kernel.org>
References: <20261215230446.22864-1-deller@kernel.org>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


