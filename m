Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD023606A338
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0AuR98t
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr2ht0LRxz30FB;
	Fri, 18 Dec 2026 07:39:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797539998;
	cv=none; b=ZCsQ3Fa1FUg9tlkyGgd73py3fQtGdlmB4UyiHWSnr7jZAdQMJ0u99ySio3rIpFe9sHBD7WLdMtPMNeKEYcgVbaDmRww8NCMgZWG/+KKHS7QaMgJyLfADwfQDEGjxXwZEDIHcwiG/s6FBlLBFdfKJZbPv0h8mevAaFiDjOrVngPMLydwPK0m7r8UZLn3hdn92EZJmKo0Dtx5xdoxeACg0NjudBeU6zPjHHZCYMjCXQRF3LLKQYHTJ1L2EutuIrspolValvKbd1gEsr/tfXLnlcpW/XbnR+LsZdoTx7AoTAa9qtjRZ22lCxBf5FuPH0oF/9HvECJ3k4anDSNOiujM7iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797539998; c=relaxed/relaxed;
	bh=H6BSnDug7GW/VbGwLRP/ry/wYwXO+aUSQyA6swP9m+E=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=JXHdfWz/qri2tUgVOnnqy+/Z6CQ3YioIxeOkXKLlXO+t+WgkZAx70zF/gFr/I8v8qsfgAR0nu/7JOOaLEnO1QyqFSVVUyfiML1zq/03R+GW1eKwNRob6EH7SEfHiZdCPeJkLR99mSi+eIw4Nww7f61b9VsS2olRjHYzLy3wcOHAP1z9qF3ZKF/wa5qqU5C6hgIhpGuq0RH2kLk5X5l4ArAm3cXK55MGNfYBgHqbU/xfLncBMV00RqNbTF85976ia8JHJc9mk4N/rDwJBPVPLxivYxvbIBVWu3FJ0wwW2CheSfWb+dzGoGLBHCPWAiWa/osI6aVKgApxp9hNzk9q92w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0AuR98t; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0AuR98t;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr2hs1yYHz2yr7
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 07:39:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8F1F0627D9;
	Thu, 17 Dec 2026 20:39:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A59CE1F000D9;
	Thu, 17 Dec 2026 20:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539994;
	bh=H6BSnDug7GW/VbGwLRP/ry/wYwXO+aUSQyA6swP9m+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c0AuR98tzD9dX6nfFMULL55Fz9xmFigYPwAPENfDme1o/scMShS/ejGNdqGW/9dV9
	 rBg2mMkuv/Vf+RpetNUZUkA7hlbgRkXJy94p14ilJHjhoLeGsgBKoR2t4YLBn/aLCA
	 Zu8xGq/IPpopcmlsQV6tfbE7lRDu0xejTWx4VEzxul537MT86e5FSnF39FCBTjr1yj
	 B4GwzwyTmGIwhOqTpdBsgThHSdbTJV8vBaKa3A6PaP0b8SBxVi8qYetwgnz/i6PzAC
	 2Vq1H2HwgTb50vN6bIRVAl11Wi/a7T90ncfHSs+5KjQrLGaOr8nfN1CekK1IkZQeA2
	 21EVIQ+CYbj9A==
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
Subject: [PATCH v4 1/7] uapi: Fix struct msqid64_ds for big-endian architectures
Date: Thu, 17 Dec 2026 21:39:40 +0100
Message-ID: <20261217203946.4540-2-deller@kernel.org>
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

The comment for the msqid64_ds states that:
"On big-endian systems, the lower half [of the 64-bit time entries] is
in the wrong place."

This is wrong for some big-endian architectures which have an own copy of this
struct and store the 64-bit value at the correct place in high/low layout.

Drop this statement and add an implementation for 32-bit big-endian targets,
so that upcoming patches can drop the architecture-specific headers and switch
to this generic header instead.

Note that this patch does not affect 64-bit architectures since they continue
to use the 64-bit "long" entries.

Signed-off-by: Helge Deller <deller@gmx.de>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Andreas Schwab <schwab@linux-m68k.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: linux-mips@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: linux-parisc@vger.kernel.org
Cc: sparclinux@vger.kernel.org
Cc: Chris Zankel <chris@zankel.net>
Cc: Max Filippov <jcmvbkbc@gmail.com>
---
 include/uapi/asm-generic/msgbuf.h | 57 +++++++++++++++++++------------
 1 file changed, 35 insertions(+), 22 deletions(-)

diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
index 6504d7b741ce..fedbce3e6737 100644
--- a/include/uapi/asm-generic/msgbuf.h
+++ b/include/uapi/asm-generic/msgbuf.h
@@ -11,13 +11,17 @@
  * Note extra padding because this structure is passed back and forth
  * between kernel and user space.
  *
- * msqid64_ds was originally meant to be architecture specific, but
- * everyone just ended up making identical copies without specific
- * optimizations, so we may just as well all use the same one.
- *
  * 64 bit architectures use a 64-bit long time field here, while
  * 32 bit architectures have a pair of unsigned long values.
- * On big-endian systems, the lower half is in the wrong place.
+ *
+ * Note that
+ * - powerpc uses the high/low layout for both big-endian and little-endian
+ *   userland
+ * - MIPS n32 defines __mips64 and uses the 64-bit long types, even though
+ *   __BITS_PER_LONG == 32
+ * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
+ *   sh-be, and arc-be use the low/high layout
+ * - x32 uses the same binary layout as 64-bit x86_64
  *
  * Pad space is left for:
  * - 2 miscellaneous 32-bit values
@@ -25,25 +29,34 @@
 
 struct msqid64_ds {
 	struct ipc64_perm msg_perm;
-#if __BITS_PER_LONG == 64
-	long		 msg_stime;	/* last msgsnd time */
-	long		 msg_rtime;	/* last msgrcv time */
-	long		 msg_ctime;	/* last change time */
+#if (__BITS_PER_LONG == 64) || defined(__mips64) || defined(__x86_64__)
+	__kernel_long_t msg_stime;	/* last msgsnd time */
+	__kernel_long_t msg_rtime;	/* last msgrcv time */
+	__kernel_long_t msg_ctime;	/* last change time */
+#elif defined(__MIPSEB__)   || defined(__XTENSA_EB__)	|| \
+      defined(__PPC__)      || defined(__powerpc__)	|| \
+      defined(__sparc__)    || defined(__hppa__)
+	__kernel_ulong_t msg_stime_high; /* last msgsnd time */
+	__kernel_ulong_t msg_stime;
+	__kernel_ulong_t msg_rtime_high; /* last msgrcv time */
+	__kernel_ulong_t msg_rtime;
+	__kernel_ulong_t msg_ctime_high; /* last change time */
+	__kernel_ulong_t msg_ctime;
 #else
-	unsigned long	msg_stime;	/* last msgsnd time */
-	unsigned long	msg_stime_high;
-	unsigned long	msg_rtime;	/* last msgrcv time */
-	unsigned long	msg_rtime_high;
-	unsigned long	msg_ctime;	/* last change time */
-	unsigned long	msg_ctime_high;
+	__kernel_ulong_t msg_stime;	/* last msgsnd time */
+	__kernel_ulong_t msg_stime_high;
+	__kernel_ulong_t msg_rtime;	/* last msgrcv time */
+	__kernel_ulong_t msg_rtime_high;
+	__kernel_ulong_t msg_ctime;	/* last change time */
+	__kernel_ulong_t msg_ctime_high;
 #endif
-	unsigned long	msg_cbytes;	/* current number of bytes on queue */
-	unsigned long	msg_qnum;	/* number of messages in queue */
-	unsigned long	 msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t msg_lrpid;	/* last receive pid */
-	unsigned long	 __unused4;
-	unsigned long	 __unused5;
+	__kernel_ulong_t msg_cbytes;	/* current number of bytes on queue */
+	__kernel_ulong_t msg_qnum;	/* number of messages in queue */
+	__kernel_ulong_t msg_qbytes;	/* max number of bytes on queue */
+	__kernel_pid_t	 msg_lspid;	/* pid of last msgsnd */
+	__kernel_pid_t	 msg_lrpid;	/* last receive pid */
+	__kernel_ulong_t __unused4;
+	__kernel_ulong_t __unused5;
 };
 
 #endif /* __ASM_GENERIC_MSGBUF_H */
-- 
2.54.0


