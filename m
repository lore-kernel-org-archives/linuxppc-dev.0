Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6174B606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGy5YWE0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr2jD0sKFz3brr;
	Fri, 18 Dec 2026 07:40:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797540016;
	cv=none; b=PWB1wxl9oASoxaqABQcjT/puZoMLndSWk0iN2saKhFVfEN2YrFkt14HXou6Ic98/uDql8oYRMYFJ6nV477VPT3fJ4E23KjL10KphTOcgChSpiBhnE/OBQOsWShBrRsIcSkpPQbMBfc5mW/Wkmco76rThhVhuJHmf7yGp72Psy7/1PiP6Smr9lAKhGUZSi0SqKdT105zUhBAdvDHFVgsY+BQ6GEJ9APERg1vSAvWCoBy8GsKx0S2u5Pvr0WHeCvVanpZXcR09wTFSC81FQ1SPSl2N5w9YYrn03BqchBsV7nGQHUMv6KBGNnKR/Xa6CDUAAiEiKuDFIWCSZ4hESp/i3A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797540016; c=relaxed/relaxed;
	bh=+hu7yOxGbwgmBbxK2FO0V5a5PNqGOioy9v34cO94Wlw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=TzEITF/q4yTOzMQsNKJwlBU3SrKAEdDRvKZMVZIAOqy1q9JtiN3vTJTtAdh7cTIKgp4hlmHrlSqLacRKpzj4WvyUuIn0FFgSaszVcqduXxzPGQR9FRIv+uDZDSFJ7umDZOENXsi0JmMAFKhGKh4zzIldulqLLNLNTsHMMpqE2yThz2seRfLKlMp5HyMg1ISMD+8Lk8sVOSjXWJniTM3QsOiVh7BUj39SaxCatekmcUIyjzNlMdCV40RQ3h9fnETQF8Qz/wcLQrDJ4SPoSNlrFC8QjlBXWRcG7F/Ifj2tiVLVPrEfWjWZRwogL7kXziMbol3hFIKmh1G2mB0d6pPTUg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGy5YWE0; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGy5YWE0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr2jC3SfVz3080
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 07:40:14 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0433E62163;
	Thu, 17 Dec 2026 20:40:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B0591F000D9;
	Thu, 17 Dec 2026 20:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540012;
	bh=+hu7yOxGbwgmBbxK2FO0V5a5PNqGOioy9v34cO94Wlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OGy5YWE0xvHtjtQHQhactWgxR+aZGB8Df2OCtD9Pu9CtqiCrhrz22Ku/mqyTJeicD
	 ebBgvWPbFVYXKknuxaLI2kmm6n5YnNVsvEOrZSfkeN4Zc+pJTE3/evHH4fbSvDSHhF
	 sVV6heN3Dkxpg+WJK0LMV8jPzntfoY36Qk8BzpF6RHmllcgkWhF8rTkutfxaZI/OCu
	 SW6cl7SSy+KERGFxRw7KAWgLn+U08Upx0BGc3yd4omS+VXS7Q/2SLNzM3/08zlRZfT
	 Z29bam0zbC9cmvOgunb4NUni+NWF03RNfMEAzwixgAvMZ0WXE8h+9qvBG204JREszM
	 9EL5wgkpulluA==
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
Subject: [PATCH v4 7/7] x86: Use generic uapi/asm/msgbuf.h header file
Date: Thu, 17 Dec 2026 21:39:46 +0100
Message-ID: <20261217203946.4540-8-deller@kernel.org>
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

The generic header can handle x86-32, x86-64 and x32 targets now.

Signed-off-by: Helge Deller <deller@gmx.de>
---
 arch/x86/include/uapi/asm/msgbuf.h | 35 ------------------------------
 1 file changed, 35 deletions(-)
 delete mode 100644 arch/x86/include/uapi/asm/msgbuf.h

diff --git a/arch/x86/include/uapi/asm/msgbuf.h b/arch/x86/include/uapi/asm/msgbuf.h
deleted file mode 100644
index ac83e25bbf37..000000000000
--- a/arch/x86/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,35 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef __ASM_X64_MSGBUF_H
-#define __ASM_X64_MSGBUF_H
-
-#if !defined(__x86_64__) || !defined(__ILP32__)
-#include <asm-generic/msgbuf.h>
-#else
-
-#include <asm/ipcbuf.h>
-
-/*
- * The msqid64_ds structure for x86 architecture with x32 ABI.
- *
- * On x86-32 and x86-64 we can just use the generic definition, but
- * x32 uses the same binary layout as x86_64, which is different
- * from other 32-bit architectures.
- */
-
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-	__kernel_long_t msg_stime;	/* last msgsnd time */
-	__kernel_long_t msg_rtime;	/* last msgrcv time */
-	__kernel_long_t msg_ctime;	/* last change time */
-	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
-	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
-	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	__kernel_ulong_t __unused4;
-	__kernel_ulong_t __unused5;
-};
-
-#endif
-
-#endif /* __ASM_GENERIC_MSGBUF_H */
-- 
2.54.0


