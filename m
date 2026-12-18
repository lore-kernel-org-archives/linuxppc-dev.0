Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FC3606A69D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjGjRi44
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrSSy0zGzz3bxC;
	Sat, 19 Dec 2026 00:01:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797598866;
	cv=none; b=GSEszJPTQLXcNAkTWtea9q5CCIrhYfcGE1YbD2Hoas824GlVqKxFpXe83/l4nuFSrjqOqjW3NxCUoa3IcN+gz2Z9OEGwbUuvOaC/poE9jj2gyhlm2RocjG9U40JL7KgJHvpTZow47Cw0gfq0RgXRi2WOjypPSN/H62kKBm5RQSdzZ4N7BR22tU5OgN6I+rY5oN1w12GZiZ6bzgByXj0tGSrG8GHJlfTX2n4UC98DmylsFjgzoilelAvvnHITOIwiRT9pQebGIz7hLTZ5hZqWJHVdG5qeUpQ8hbOGEKJKf0ctdXbfOowUXNW8Na7Q4t4Hjm0Sv02STWu+pTyRwKyvqg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797598866; c=relaxed/relaxed;
	bh=DHuSQnWdrEPLJjnmCXQCuOElxYY+/UR6MLiGUg5p3J8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FGJ/mUhZyFG0gBkrA+T/OU7vplyRbTf6Zx6gqkKaxwU98F/E1325jn/3TlJZRD5+ShfwR2B1UUCkUcjvllyImkhDHVVcCAzEmYxHM8BLzdqz3PGpzM5JUX5gaQ6tWuHBr+otkrBOInyCGGA+kPc1e9EX9YLag67Cupq1KmGp8D65OKh77R4V/2Tn8lACAJS4J9YsgAl9lcIlb1ebdUX4zLXA4hdiJNwf47uGnnVrcD0oBMdXGr/ziIRM78HkmHqb1PAF9nYd02D1geDCg+GpgBRyEcoDMhYMA7w2hLPM0/jt5uQlpFlssRqoykPhamz2YOsBbbEMJbKGrPiN0JZ8wg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjGjRi44; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjGjRi44;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrSSx2L98z3bW7
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 00:01:05 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56A18611FC;
	Fri, 18 Dec 2026 13:01:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E36B1F000DD;
	Fri, 18 Dec 2026 13:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598862;
	bh=DHuSQnWdrEPLJjnmCXQCuOElxYY+/UR6MLiGUg5p3J8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UjGjRi44w9XHqbIsYLblkjPx7fnejIEcxh5iAVk4vV/BCh60u8+M6uOunkKQiqW2P
	 5vAQEVLtmcD5uM1u5dRd+N+hDZZQb12mWB4BofkOJAEmvzZxJqCReCLIK3E1wGPn5G
	 lHogbwdomjrImJDGYKCrgVMlu67B63EDYMgKc0zpo3/vaQ9FxVBmUokMgdHqY2gPaT
	 epL+qvQKo3MMg9w2frMowgli2l9y4IeVPtJeyTJV1orr71VRj0LAqTxdXYkpq4zj5U
	 ZMsk4FWa0dcBVZSHEQm3gVRYTIOmYrUR4QWWvN/YGhRVONGCDNLmjeTQYWipClU/PL
	 nz1izmAIGe59w==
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
Subject: [PATCH v5 1/7] uapi: Fix struct msqid64_ds for big-endian architectures
Date: Fri, 18 Dec 2026 14:00:48 +0100
Message-ID: <20261218130054.3105-2-deller@kernel.org>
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
 include/uapi/asm-generic/msgbuf.h | 55 ++++++++++++++++++-------------
 1 file changed, 33 insertions(+), 22 deletions(-)

diff --git a/include/uapi/asm-generic/msgbuf.h b/include/uapi/asm-generic/msgbuf.h
index 6504d7b741ce..6f8f711453e2 100644
--- a/include/uapi/asm-generic/msgbuf.h
+++ b/include/uapi/asm-generic/msgbuf.h
@@ -11,13 +11,15 @@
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
+ * - the big-endian 32-bit targets m68k, openrisc, armeb, microblaze-be,
+ *   sh-be, and arc-be use the low/high layout
+ * - x32 uses the same binary layout as 64-bit x86_64
  *
  * Pad space is left for:
  * - 2 miscellaneous 32-bit values
@@ -25,25 +27,34 @@
 
 struct msqid64_ds {
 	struct ipc64_perm msg_perm;
-#if __BITS_PER_LONG == 64
-	long		 msg_stime;	/* last msgsnd time */
-	long		 msg_rtime;	/* last msgrcv time */
-	long		 msg_ctime;	/* last change time */
+#if (__BITS_PER_LONG == 64) || defined(__x86_64__)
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


