Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AA9606A68C
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 13:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fc33TD1j
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrSTG2pJdz3brm;
	Sat, 19 Dec 2026 00:01:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797598882;
	cv=none; b=lsuCepflhzrTUu+tCGKtzBZD1I9u5N36QoAN3yCk9hcY/yOmCYnNPQsBkesSqu7k3Xb2mphoqjAV6s7/SZf+V3nOvlsxkE2A1q+LKlMOsZNiWc+r/fQmBN89q8LSTPNwOQ6QjCxIdaEP70jDR4IIN+5Gg++A3ew0N0xOfKa5FOLwkDdXTH3kzwUX0QMS2cxZ7WC+ybSbleGlB25gyQro2RoGEyvBDWqKI3/SaZLshcCPwVDqCleRQzeU8D5ImHNwI1UQjoXxt+JEMxfAyf6YsO6mFv5E8qTgBBl+IVVf//U3gP6bqXW82bkRJZeS/Bm+lPZsZGbJR/evLNYluUL3SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797598882; c=relaxed/relaxed;
	bh=+hu7yOxGbwgmBbxK2FO0V5a5PNqGOioy9v34cO94Wlw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=RiCVzqByEDEdwECy+/3e6Or1Wt8duBho+4sW54AQwYYK9RPC/dDJtT5qN9KJGwPzbD5J+Xk9LVE9cqwrgov1+CwMkJi1Z958aEDwEHuFyVI5yclJf59Ouug1zpfz1a5tSb88ZBzNVv0zjpMk8GwP6Ha1l58QGzfJ7eKp9/WjhUHE2RqSVrQ3Xi8VmNQ8OsP4Ojb+MmGLyZKbFlLe3GtObfS+tCNe4l7BuaELX7YpzsfHUi5uD6Q422lVnGtG28JJ05Q3TgtOv3JfL8H3t3EGV35FeqUTR7HHFa12Xcb+AR5a5zlLpqmKWHg/tXxt0WkO9QLXZ2ANFeINtu1FqP//GA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fc33TD1j; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fc33TD1j;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=deller@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrSTF5nv3z3bW7
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 00:01:21 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 28CBC407D0;
	Fri, 18 Dec 2026 13:01:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A5D81F000DC;
	Fri, 18 Dec 2026 13:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598880;
	bh=+hu7yOxGbwgmBbxK2FO0V5a5PNqGOioy9v34cO94Wlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fc33TD1jYjQ+4dNVtQ4/z/TOMm4hukm9JO9yS/3SZvU3enUv5djnKhj9Ecs044HQ8
	 tQvMPr0f5jTpBU0GtkA8wgDhJZqMqydXi1qAblTKC7jWy8RAf123eaxn27d+6VnfQf
	 539EkiZSol6gL6KAHdM6VsQgikganpKL3lffT8yemvRZ33smEFCGDgDM51z/zg4lkk
	 H9cT13rW+4Vhdpap4BOCymCJTZuJOT+5Ijx+By/deel14vhlqALArO3qUUlNoyfatR
	 ytsrknGWM/HvdA47PpSfS75vvx1Hjb6ForWtiu8vzoKUCGY4e0uqU6izEnMl1SYHmO
	 zoq40fol66P0A==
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
Subject: [PATCH v5 7/7] x86: Use generic uapi/asm/msgbuf.h header file
Date: Fri, 18 Dec 2026 14:00:54 +0100
Message-ID: <20261218130054.3105-8-deller@kernel.org>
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


