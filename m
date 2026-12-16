Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168D9606A320
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 21:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL5E9llU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqRtb5QYHz3fQR;
	Thu, 17 Dec 2026 08:31:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797456679;
	cv=none; b=lQQPQ3+Sv17Ab9TpS8Tx1cLwwy0itdnTT8TAnC6Jimxi1uLuFV3VqDmwYjFe5RN1pO0E64pE4Hi3F1CBpXojgJdr6njlVwrNdeGPZMvDgbIhgCIqsVcdMuLnX0QgSd0rZOFGfePYN8fk+nDTwh9hxL0a7yKH7D4Ex9+QrddM07aiWGw0tqnNuJh4QSIxew4rykCStzxjE5zFJxJ2GXv/eyaTx545aYvWIRPbXXLymcehKo4rSFp6cE9/mfc2UPIj66U5pVDRn5siQyOqe58Z/7z1DXj6H1vBCzf7Ft53t9eHEIDASlMDdh/18E8UPJ5QIEK1PfaMw2CNbLc1Wnk5eA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797456679; c=relaxed/relaxed;
	bh=urBSxc49Q14xykU0d1fEqyu9MKULznI6Aq2bokn2auQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZC+3lF9DPWCYhrNh7Taz7Cdoeex02D8Hpyrvmxgwfyv5K4u09QPxYMm/D1RKBAnlnDRL6gBoViRA/qupHAPhz4KPwrB1zkWfmRmh87QnO91zRnIcOlIVYbEmXKWGdo9r+a2rV//QLokUgZaO2romrxdLb4JBV/6P0c+cySMjphsInOm/BSdBdVkvixnAVulbC+NLJVyLleiaMcxHwzed2kupFOWtaf92Fwuen8jGU4GoMjmWesOTQ/zVdm/mIRFK0ZKHjNo5zDiA82XFWyhfYDMI3UN3XRqZTPMXCqJs3VM0CZyD77dRsHqcON2foALrwxK/MhEutpdGYHQjc22wlg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL5E9llU; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL5E9llU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqRtb1VdLz3cdT
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 08:31:19 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 539BF62062;
	Wed, 16 Dec 2026 21:31:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ACBF1F00936;
	Wed, 16 Dec 2026 21:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456677;
	bh=urBSxc49Q14xykU0d1fEqyu9MKULznI6Aq2bokn2auQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aL5E9llU2r2u1a+xe5ubGYudQwmQdSwiQgutBPFNpC0rCCYdByhtQO/arShTy02lQ
	 nEAesm1wwqElo/ygNr6oYd6YXqWrRnwB7PfljjznAZOEGRaJ1izHBPaqGiFejmODEP
	 UCklTBr/yvX4g4sZDpObapmjqqsrfUSWJo0jlrLgpyOso41YM153x7eMx2KCcC9E2x
	 SVMxlggn5Lmxtfy29srpO+ghL1zz4AWyZH5JempwzNQER+jgaj58LYB3vvod2LnZRS
	 Iz4UqR5p4712Q3LBsO0S1M35d1O/NMjACY6cLrCTvTQ8Kr2NXKzMh1Mwd3PU0zgbdm
	 n4dxJSraYnXcg==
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
Subject: [PATCH v2 4/6] sparc: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 22:30:57 +0100
Message-ID: <20261216213059.23508-5-deller@kernel.org>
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


