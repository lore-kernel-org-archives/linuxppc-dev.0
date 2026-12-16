Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA48606A33A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 21:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6W2VOvP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqRtT365rz3fLJ;
	Thu, 17 Dec 2026 08:31:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797456673;
	cv=none; b=d/UbMjQUzYXgPdh5zMzgg8GHYvfOmfkwsC0IShKD9djIb1lDyNu0XsMXCTHWOz4DI3wglTN1yZNjLYFUgPUSDPDtJ1s0iwpoLAoZXPqVOTosVbUlhSaS8XkYnU7QowhW/ZpU/mdn8cUTFUXhs4cYv2RqQQPHwUAVAyQqCkHvMlpCaEeiUFMPjeBfUn42hnvzgjk/PPhcURUteghAbNmmBZqPDzTO35dUwId7pE1HGW2nhPjjIAr2Uq5X2tUsoTGArLwMSzx9MGhu5bOR0roPycSwGgBwfaAuiyMDc6JGrVCCBT/mCIEEiEHzqNzghP+mOm2uAQjHZhPXxy59QTQvzA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797456673; c=relaxed/relaxed;
	bh=hujAykAxlT/4CRhURt1Sg0xYMUAer8UtL3vAJJA7b7E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=oKkT8vCJ+UyKau8eJu/ht8OdYF9dNAvQ0qYde2EN4sAr7HhlKZAm7YFG/PGOedSCmt19yhme9vTzPBoR+OS8SK0pfyFHCXNYvsqiYciFIzU6DGNOuZRUqFey84l4H6vZr+AzmXEeulDTgNJnNb+1CdeevU6QmEJyKJ+PtLGmy9D4HPL3yGhNd/Do2OYrLRODCVIHRezg4tfnaETo4zGxVn41ZQqOzgWzZdt1gDaojPotolZs8OcyO2HgQNNCqUMu8iDGhsuA1aF7kZIftcDXfkGPRDqLWIpXGMcMaRO1O1BrCpt9SSzTs2Zq2P689jnMBf3LMz1tMV0XHMaD+0owlw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6W2VOvP; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6W2VOvP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqRtS5W5Qz3cdT
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 08:31:12 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B935542E77;
	Wed, 16 Dec 2026 21:31:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0181D1F01566;
	Wed, 16 Dec 2026 21:31:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456670;
	bh=hujAykAxlT/4CRhURt1Sg0xYMUAer8UtL3vAJJA7b7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i6W2VOvPfXVY0CzNxFZH3hNFDtWWekFN39JAcLznxAMNN1Xvk9TYrGM4GKt3hUhgj
	 RkIXTv9Cn0hdfuAeABzwZ4sW3Q2IXKRaoAIJccBG61iJv2JARbJ5rPoDySZ4HA8B76
	 nmerP+TDBrGPbnF0LQZ8ndv6WU+PaFJvxymWSCxF/VDQD/BSsBrtViWLLUjFq5B7so
	 8vU78QeymtV5yfHrkgxAwntLiDcQAm6zHV0NZI6CsP3ldMIfSMW+sB4wSoOYPyJgPp
	 7TIaZ16gth7wmubiUCQMOhCd/AHN2V6wvYUPgnGedYHSaWoBPoW28loyWN0myrWYdM
	 I1yplAUiUatMg==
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
Subject: [PATCH v2 2/6] parisc: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 22:30:55 +0100
Message-ID: <20261216213059.23508-3-deller@kernel.org>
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


