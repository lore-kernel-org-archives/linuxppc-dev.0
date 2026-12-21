Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9748C606A682
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5IxD1Ud
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtTSL6r3Dz3bgq;
	Tue, 22 Dec 2026 06:52:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1031"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797882754;
	cv=none; b=ndiBbCPAK5uQnzPO7DoT+ozWFghHJQMkC6JXtTk80zBrNiFlvNUUcLUF0TiLEqw/iKLZuHA3zmTLHKLF9z+GV+aj1wEHLqpTFHCmWquuIOkfoDf4d/crCW5dOBQFSZOLyUi2tQzaJJY88495ZmzKEzWSxXNE80mWYDzcUw/4xwWTZOb731IHvsoaDSDL2T95AgBdobMD6Z7xftSWnTftIi2lVk8AeSvXiKVUX+Ad6PPS+rSuAPTBoQ9BhwagA2tQWcCHk1zCIXLxSVCNbNVdbPV+QlMnKM6+RmZiRsAsMyLL+TztjuuQgACQAsElGorpCRxMxEsSSn1lPX9DyNrbrw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797882754; c=relaxed/relaxed;
	bh=6KNiYihZDIsRL/JrUakkP+gnSbKNRPBNU9fDn8CHuC8=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=MDgUY0DXMuYwMkijhyZtkcXgg8SsXGbP3VWqkhNeYqw/fEiUCRp5wBcuwfeiVP+A2ZMtdRo+Zo9U29cLw/QZNQ9mwkRvV5R7ZsMV9km5op05bzfmLV9PJMY6N9pF3GdS9oafe+H7La1tobJ3aEzi50sMxeiZ/pBf76AAnowkowzwhqSmDDSM4+87aCj+dKeBPTNdVGByerVaiX0kNJGVHJYuCiRRWieyTtZfpnI26SrOhSvE/y7GBm+/8TXX4NLJS+8upzf8SNyeH21U1DgLT6l9e04xhv+aMP85LseQvsI/GWDTH/qb4IoxcOrR9Pbjfts61Ij/howemVfTzmVrSQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5IxD1Ud; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1031; helo=mail-pj1-x1031.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5IxD1Ud;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1031; helo=mail-pj1-x1031.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1031.google.com (mail-pj1-x1031.google.com [IPv6:2607:f8b0:4864:20::1031])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtTSL0M06z3bbx
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:52:33 +1100 (AEDT)
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so6440a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 11:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882752; x=1798487552; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6KNiYihZDIsRL/JrUakkP+gnSbKNRPBNU9fDn8CHuC8=;
        b=Q5IxD1Udim8vRSIz134UZj+4gCdfwtMb9boPIvX1ZOKp9nwLASdQzaApNRlr41aoLM
         4z9TLrHG8dEj295/t/7tWxjkZr2R58nXLtWYR6H1MvrKuDQzoPXrzVmtKPAfpLBRDpUf
         nlws4IGZX6ibwhsz4bQ5jSf5tcl3AXF//wHwHXEm0LqNrlKI1Rd48RCWRX1Yy7SVadeh
         XNyqG81y3m4ZPjltrAgO2fwFMT1ws7KPbmDLyHwZezuBnVI65fe99F+RIPSUfLyJGnvK
         ES4vwxxRLfYGEG9DYBgWQRmpufYw6vEL797i04WhkuP8jAVkAAxdUiHmJ9CXCWlAspMe
         4rGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882752; x=1798487552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6KNiYihZDIsRL/JrUakkP+gnSbKNRPBNU9fDn8CHuC8=;
        b=EZkeUjImfWRfePmPCYBcnWFM0qnWuJq9LUNlYDXwgkun+rt2Xm8SNzz9+qmwUla1jL
         nxTCVsG6iWWf5iU/VXKuLqwuqgs/J4uuJFhv4Y0ABMObXauDVinbN8LDB6PfmIltg1uW
         iIcjTeeS3W/ZJOy9YtWSiKHVyYk2D8bQU/fI08MCL6d21pfVL2q0CjIRE3fk5zOHwhsp
         yww2IRTYar3AS+ADnCC9bFcaKzyfQU50HRA+i+2aAm0cxVDr730smKQVW80395mDNaJO
         bcOsxf1A7cWL6hBuRhKOGAdVL7obeqPZXTk7f9FLhn415wYQcLqXxhVOX36xfOHF1tlC
         svRA==
X-Gm-Message-State: AB4q+uHQZ1nrP8TUiajnCWbGFrDRhNfiejC7zbiQXcngBUL1Mc1gxsER
	uGQLjJqG9TyuTa0IWy4YHwdGYMSMlXbFKbgdxk9mmC8/UrwF8PqBXTYcZZ/9UQ==
X-Gm-Gg: AZFdTZdKFtKKpBvkGXXi1cedXoZmRefUr71bwe1LPFgFxsIhEGhssFukO7uOOkHV5Me
	0Sw/Wg5BB/N0Bh0qyGhZPvV8R0pzlv7zct4tvxvn/RUarlqAcX2mKXq6ZTTKbMWRZXjPk8Ge8Ka
	wz1/ukax3SdTLJPRkdwA8QZ6ZgrByWRgnMA4I5bQJA+UfMfojEFFCX5SFGUL+Efxb5Jgvtv1fPq
	QNPBxLowvrZBXTWhldHWgn8BJAe2aoonzDyGVKa7/fcKN85/86N/H3g7b/3js8yTuvBgA9mKMdY
	Nt2kydutV518c0S9j8lL5DZ0wf0gsk4yWhx+5hOo8N9PFNqxyc0ujcDgz82hP7YRudZTMKeW/+Y
	NtzjByIklxTt6VZuD15CdCZtq+uSzXujSdzaZ9ZoLZSFhOK4FA+OIr2ZOoux+7Iox8xQpf0dGKs
	yjmt0QqB9C6dJVeIxtZuCDHUDXGQOAT23sM0WS9K/Hb+O5T+4At0yFfSgVV/SMws0jM7Ro9F3JX
	6AiGWovQgK71z0MWdOeJ4ZI2amdkxTvciGvu43rGEMTQV7FyWphJUF6aV27iDNtZdWKOXgO+s57
	6yKQxMVpXsrzpppv4f3tU2QbUSN8c549fV8mAXcChIsnH+ApbDHiows=
X-Received: by 2002:a17:90b:2d4b:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b9b6a727e6mr5841047a91.58.1797882751620;
        Mon, 21 Dec 2026 11:52:31 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:31 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC 03/10] powernv/memtrace: Don't free the trace memory while it is in use
Date: Tue, 22 Dec 2026 01:21:13 +0530
Message-Id: <6c27b850b80418ae48c5f8fef3a82de3d8418787.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The trace memory should stay around for as long as a "trace" file is
open or mapped. A write to the "enable" file which frees or resizes
that memory should therefore not go ahead while the file is in use.

Nothing ensures that today. The write to "enable" can free everything
while a reader is still using it:

	read() of trace				write to enable
	---------------				---------------
	memtrace_read()				memtrace_enable_set()
	  ent = filp->private_data		  memtrace_free_regions()
						    iounmap(ent->mem)
						    free_contig_range()
						    kfree(memtrace_array)
	  simple_read_from_buffer(ent->mem)

The same problem exists for a process which has mmap()ed the trace
file. Its mapping keeps pointing to the pages after they have gone
back to the page allocator, so the process can read and write
whatever those pages are used for next.

Fix this by counting the users of the trace files and failing the
write to "enable" with -EBUSY while there are any.

Fixes: 08a022ad3dfa ("powerpc/powernv/memtrace: Allow mmaping trace buffers")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 Documentation/ABI/testing/ppc-memtrace    | 10 +++++++
 arch/powerpc/platforms/powernv/memtrace.c | 35 ++++++++++++++++++++---
 2 files changed, 41 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/ppc-memtrace b/Documentation/ABI/testing/ppc-memtrace
index 2de9fd18715e..8fca8ab0ed53 100644
--- a/Documentation/ABI/testing/ppc-memtrace
+++ b/Documentation/ABI/testing/ppc-memtrace
@@ -19,6 +19,13 @@ Description:	Write an integer containing the size in bytes of the memory
 		re-add memory to the kernel, echo 0 into this file (it will be
 		automatically onlined).
 
+		Writing to this file fails with EBUSY while any of the trace
+		files below is open or mmapped.
+
+		The kernel does not know whether the hardware trace macro is
+		running. Stop it before giving the memory back to the kernel,
+		otherwise it keeps writing into memory that is in use again.
+
 What:		/sys/kernel/debug/powerpc/memtrace/<node-id>
 Date:		Aug 2017
 KernelVersion:	4.14
@@ -44,3 +51,6 @@ KernelVersion:	4.14
 Contact:	linuxppc-dev@lists.ozlabs.org
 Description:	This is where the hardware trace macro will output the trace
 		it generates.
+
+		Opening this file fails with EBUSY while a write to the
+		enable file is setting up or tearing down the trace memory.
diff --git a/arch/powerpc/platforms/powernv/memtrace.c b/arch/powerpc/platforms/powernv/memtrace.c
index 49413d1d7801..c77ff3c6369c 100644
--- a/arch/powerpc/platforms/powernv/memtrace.c
+++ b/arch/powerpc/platforms/powernv/memtrace.c
@@ -6,6 +6,7 @@
 
 #define pr_fmt(fmt) "memtrace: " fmt
 
+#include <linux/atomic.h>
 #include <linux/bitops.h>
 #include <linux/string.h>
 #include <linux/memblock.h>
@@ -36,6 +37,22 @@ static u64 memtrace_size;
 static struct memtrace_entry *memtrace_array;
 static unsigned int memtrace_array_nr;
 
+/* Open trace files (> 0), or -1 while "enable" is reconfiguring */
+static atomic_t memtrace_users;
+
+static int memtrace_open(struct inode *inode, struct file *filp)
+{
+	if (!atomic_inc_unless_negative(&memtrace_users))
+		return -EBUSY;
+
+	return simple_open(inode, filp);
+}
+
+static int memtrace_release(struct inode *inode, struct file *filp)
+{
+	atomic_dec(&memtrace_users);
+	return 0;
+}
 
 static ssize_t memtrace_read(struct file *filp, char __user *ubuf,
 			     size_t count, loff_t *ppos)
@@ -67,7 +84,8 @@ static int memtrace_mmap(struct file *filp, struct vm_area_struct *vma)
 static const struct file_operations memtrace_fops = {
 	.llseek = default_llseek,
 	.read	= memtrace_read,
-	.open	= simple_open,
+	.open	= memtrace_open,
+	.release = memtrace_release,
 	.mmap   = memtrace_mmap,
 };
 
@@ -270,6 +288,7 @@ static int memtrace_free_regions(void)
 static int memtrace_enable_set(void *data, u64 val)
 {
 	int rc = -EAGAIN;
+	int no_users = 0;
 	u64 bytes;
 
 	/*
@@ -284,23 +303,31 @@ static int memtrace_enable_set(void *data, u64 val)
 
 	mutex_lock(&memtrace_mutex);
 
+	/* The trace memory can't go away while a trace file is in use. */
+	if (!atomic_try_cmpxchg(&memtrace_users, &no_users, -1)) {
+		rc = -EBUSY;
+		goto out_unlock;
+	}
+
 	/* Free all previously allocated memory. */
 	if (memtrace_array && memtrace_free_regions())
-		goto out_unlock;
+		goto out_users;
 
 	if (!val) {
 		rc = 0;
-		goto out_unlock;
+		goto out_users;
 	}
 
 	/* Allocate memory and give it back if that fails midway. */
 	if (memtrace_init_regions_runtime(val) || memtrace_init_debugfs()) {
 		memtrace_free_regions();
-		goto out_unlock;
+		goto out_users;
 	}
 
 	memtrace_size = val;
 	rc = 0;
+out_users:
+	atomic_set(&memtrace_users, 0);
 out_unlock:
 	mutex_unlock(&memtrace_mutex);
 	return rc;
-- 
2.39.5


