Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040E2606A334
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 21:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+/SBm2p
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqRtY3jHsz3fMT;
	Thu, 17 Dec 2026 08:31:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797456677;
	cv=none; b=BOGbMeGf+CxVPavQXlmUyWbEfwUDMUuxuysaX99R/Umfpn4RB6xm/DzAl7TmFVkGX9ds9m5X5fzLlBqC0tHfQ/JwHneeS2u2P+rTVEQnQnGZaHTicQNfUUWl5YCjNLi1/PMlv1Vx6hlj05Y5dS2NqqXYMQC66nH9eYsHm4Caiaps+Y2B1xItCb0p55qRJiyGBCC8BzEUoRWPS0RNPb7mTs4dQAZ+r8PYhRNcro8k73VmEy8vkpdoLeCDFlec3CHTrR71ykmTOqBo2N6xsqfqwfTdTFTkMdJlw5b1vajUhBxCvN/IMzLmM/ZI4YryOKVH8eZfECbkUJnLvHR72gMd5w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797456677; c=relaxed/relaxed;
	bh=tTE+vm5hOrG2RpN+KrsqN930/McEfBHzF6cKtdiG5Wc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WIpJ1p8apBIuszrA3l/ZxfHJP1BNXkurVkvXd39zJ831bPieS4n8ZPq4YyQ2x/wK4mMyFkfCNpaDXFZwh9N7QPNVjR+jqx1e1Z1MJMthtoNmr9rZJ7s/cEIenB9t7ak1ZEZsebgsbNAq1TUDew3VvjhFi2cRKze4oPv92EMYn5ejt7nyjwIK+A+Z2N3CqIieeMDHzuEAMr3zjmA3htq33/RF4Gr6647aYPL0cItFMa2P/xQMueY2JLnx5UOnkfLn20vIahaDKHTUZtJAj/4IdaeGKLtkgtv59mS6ZnvjWgrsWVXPxgbCtfjp7zN2czfyXt7DNr761VDwlaB9kq16Lw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+/SBm2p; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+/SBm2p;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqRtX6FXbz3cdT
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 08:31:16 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1E28D62058;
	Wed, 16 Dec 2026 21:31:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2209D1F01562;
	Wed, 16 Dec 2026 21:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456673;
	bh=tTE+vm5hOrG2RpN+KrsqN930/McEfBHzF6cKtdiG5Wc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J+/SBm2p1UJpSTiZea9Fzj5zvf9+qzq7U4xRf/gVLVJY/CJUAiiBSohkcIgIU8v7g
	 aFaM03jVGlmsunCfkkwJi0ucixGr/wlIWy7wxcxx4dSI8dQXjfBCmBquvpraFtLpNP
	 oE5h6Ekmpm1hTsmOiFnFkpcB7688JMULCwhTJx4Gg6AxGRA3wNmKeXqXrE8vCx0R8P
	 okte3mfpbiS/TZ1Y4fShxl3DhtDzQ6Au6oh281A/0rkH6ygWrgQMt48plvWEmAbp8u
	 WOAqotCxyEDm1RymYweToDRvRP+xzii3Gz3NZxLMown0zIWr1sIVUgXx4NO9sGr8zr
	 VLwX7RctVvVvw==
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
Subject: [PATCH v2 3/6] xtensa: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 22:30:56 +0100
Message-ID: <20261216213059.23508-4-deller@kernel.org>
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


