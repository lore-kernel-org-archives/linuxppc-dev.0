Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF52606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glf1j/kE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr2j54WMjz304Q;
	Fri, 18 Dec 2026 07:40:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797540009;
	cv=none; b=ifdI8nh5qL1Y9F8fKCcsnJZUGcs2EZkTAvHAAtlX8m98zikFFfeRCGymbKfVMVDb/5GP+TDZknMnBjrdisMP6RvonKSI8bZzKoRj350fYWQzRIib4+FOP1bgRIlceHD4SxwQAE3kpKYR1zlE3z6+73LveoGw0YdPYlpmLSD3NPLGmHSY+SIf7eY69AIdxqadbIuh2kS1uogTL/14POv2aWTmw3Jn0FCI7O4KgZQbFEkf/jpt8mlHbrHkcZ+lLsmBm02azV7csWLOWzmlTveIEKEybbTJjJD24JYWMtxQm/UahZUOhImg4ZqjZ8Y7QcOEX+NH+c3Prr8qRzuzU8C4sg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797540009; c=relaxed/relaxed;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=E1L0hR1BN626fPOC/SxFbvD8b+9B+/IqNDfL/arzSPErXZpqLEmoHGysG8LH0nMfBpwDv7fW97aSvNpdHnsCWlZ7D55PlDg9RMAFf6mS5Ht5U1msVuiUYVK/XHM5TkIsilMTvg1j7wxevfupNIw4CLzyWND2oF0pqec3F8wd2dkJ/AFUQ5kafSUJZJO3aeApaOsEBigf3fWc562RYuhIFSfucLxteABfglkdzmudrLES2dQh13o/QCF/3i3ArexYbv05o9Pb8A4QUDdpn1p29UhDDjvJbx375RtqY0sWnX3p2cX2VRxUe/D3dpQ53ZN0QOLZsHkB2spNnYfK9uqyhg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glf1j/kE; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glf1j/kE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr2j50PHwz2yr7
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 07:40:09 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D7C9D62163;
	Thu, 17 Dec 2026 20:40:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECFDE1F000D9;
	Thu, 17 Dec 2026 20:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540006;
	bh=krqpnsaF3wGQZHT0aCekd+SRg0ychUa3bhdUrhrFjyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=glf1j/kEnDK6VxNrTilW+o2k+Ir7QLxKdj562FDWVFaZEPYqCHg1iPLucNBBDpGvz
	 AadwLiM3GomROWXsDJmIKYL6x2AINOZTQ+bv/XPIwU5HbtvPKoGXZP8hFvJYiMCdF+
	 TpkaaqwqHH4/Yn8c/XSzmjSC9APYN8b4KDjjlvmKqyJ+MY4j0eMaJ54p5oqdSB9jU2
	 N7wrDDFhCd1jh4I4QmZJfb1b8MxsjDSEk5EsJqEcguFTNxJkktSHxBPuam0w3O8eZm
	 WDfS5mOmyBZg+7A066biyR6EJB473s0GZtktehtM89jUNBeBw7n2SkGF3IFzERet36
	 VM1pjmkgaMs0Q==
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
Subject: [PATCH v4 5/7] powerpc: Use generic uapi/asm/msgbuf.h header file
Date: Thu, 17 Dec 2026 21:39:44 +0100
Message-ID: <20261217203946.4540-6-deller@kernel.org>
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


