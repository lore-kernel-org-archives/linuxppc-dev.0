Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E499606A32F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1WQM1um
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrST64Ywyz3c5N;
	Sat, 19 Dec 2026 00:01:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797598874;
	cv=none; b=iJbRmcwB5GpREGRZj++IteOVtVatMRt8BHPz3O/SFB8Vfs1+Z9OrNFT/GG20aymE/9F0eLf4+qgGZXOXtZhFmMVi0MIFQ3ootX2dK3wpZ2ki4yWloOJUzZTSzhumQu5a6CI8L5XNQre2UazVa8qjKuNFJF9UUKKuOUEO+8pirl7M8P+HrjE3yM5FOfYgBHBfP2QwP3hjHnQnbiQq5U0GouLra/eaLZOg4Tsb8498hQn5iN3nk1hfQFIIHC7I4oS4L9rlO/EvjGRPBCYUunZdycn7vJQCjMdG6e1UxhIOhtmyPUanVDIEt7IuAhJIx7MjP7yra+cCzYuT11YPrQNRyA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797598874; c=relaxed/relaxed;
	bh=urBSxc49Q14xykU0d1fEqyu9MKULznI6Aq2bokn2auQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=C+YW+VyLZcwIqb4XrC7eNMLup+4iqXcD5oQAJedm2cEOFMiKrgIIGzNcgtyFR6GFOZjX9t4R2zxK5DkObnBW0Yg9j5KcqCpBPZrIp8vOCb50Y0Uyt5odXU/OR51Z1acGxT1l193qavGn98PISg1BMD9WLSadkqjDg1cVdwXMKsYmnh/pso2YtuECdpgukyBb+ZvFNOJZNwvMmFBdPwXwofEOlQqezc14zgVA1ILSgW+xBFhl3sZLXbN3w2KzSdVN4YUvCZLhJ0dzkh2mHrVkR6sTbFDkjmba+82Ta+HSo9Q5YzeJDLoSxhGkU8Qsfp9BTs6Zi9pINhwHDY4XRjzywA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1WQM1um; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1WQM1um;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrST6089Jz3bW7
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 00:01:14 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56C5C62809;
	Fri, 18 Dec 2026 13:01:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5C31F000D9;
	Fri, 18 Dec 2026 13:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598871;
	bh=urBSxc49Q14xykU0d1fEqyu9MKULznI6Aq2bokn2auQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V1WQM1umi2BmpxXM0s3O2viymoAiwRyKnygbJbz+Spq7icPSrw2sJXRPts72ywdyW
	 zvpRowBackT9xGdh7zg+EJ86GHtsOnVhY66pSflmJ7vyMtkUfL8YR5gYZirg7DZC1O
	 SIxXZOojFeZv9Lydbd5codk+jEr1JsVKZXMSUJP+sBTU7FfxYdJMoz2hO2avz9ASKz
	 as5l1V5DRhkHurI2oAIAseo1Cubi0EyCY18HZa7/2iGu4kEw1OkYsvCLoMiT3q0AAj
	 NQiRs9l27hbLJVmw8JiAeOqOYBTPCkVjycFQ33xRRK6uQlQ+yuKmXREnRs04Zgmldp
	 7JMh30TAEQUSw==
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
Subject: [PATCH v5 4/7] sparc: Use generic uapi/asm/msgbuf.h header file
Date: Fri, 18 Dec 2026 14:00:51 +0100
Message-ID: <20261218130054.3105-5-deller@kernel.org>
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
Cc: sparclinux@vger.kernel.org
---
 arch/sparc/include/uapi/asm/msgbuf.h | 37 ----------------------------
 1 file changed, 37 deletions(-)
 delete mode 100644 arch/sparc/include/uapi/asm/msgbuf.h

diff --git a/arch/sparc/include/uapi/asm/msgbuf.h b/arch/sparc/include/uapi/asm/msgbuf.h
deleted file mode 100644
index 0954552da188..000000000000
--- a/arch/sparc/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,37 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef _SPARC_MSGBUF_H
-#define _SPARC_MSGBUF_H
-
-#include <asm/ipcbuf.h>
-
-/*
- * The msqid64_ds structure for sparc64 architecture.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- *
- * Pad space is left for:
- * - 2 miscellaneous 32-bit values
- */
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-#if defined(__sparc__) && defined(__arch64__)
-	long msg_stime;			/* last msgsnd time */
-	long msg_rtime;			/* last msgrcv time */
-	long msg_ctime;			/* last change time */
-#else
-	unsigned long msg_stime_high;
-	unsigned long msg_stime;	/* last msgsnd time */
-	unsigned long msg_rtime_high;
-	unsigned long msg_rtime;	/* last msgrcv time */
-	unsigned long msg_ctime_high;
-	unsigned long msg_ctime;	/* last change time */
-#endif
-	unsigned long  msg_cbytes;	/* current number of bytes on queue */
-	unsigned long  msg_qnum;	/* number of messages in queue */
-	unsigned long  msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long  __unused1;
-	unsigned long  __unused2;
-};
-#endif /* _SPARC_MSGBUF_H */
-- 
2.54.0


