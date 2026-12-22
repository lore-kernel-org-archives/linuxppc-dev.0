Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD2F606A681
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdv/jZVS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtrpw4bYHz2yl0;
	Tue, 22 Dec 2026 21:24:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797935096;
	cv=none; b=b0hxIzWv8v26DVG2Lnlv+NKmrcfrNJeui54n1Z0qiNqPohjbJAmpVNhc9kBw4KwOsObnAXXLtYhCOjqKZIGIlsVxvXWwm6nPTuUFxEqv4P51tBU89ad4eCDWttBYmxQiCVjLcfk5ZTyXKRYBqfBUCrhcF4GMbtDj/TBe+svGViiV12/zR/jrmL98f5eZWlmfadS7lAKd9PzpTQ2udQxlS7iUK4sG8Td9hh9FDQqdNgKsecmlClkzAg9yGTUv2pi0seuexBbuFA549U2JWRtdoXAr6tmILuL6I/uMDHNgj0dztGqMkTeI3VY9grPhLm7P0CjXLHI4yLIPIlR9D5H3jg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797935096; c=relaxed/relaxed;
	bh=6KNiYihZDIsRL/JrUakkP+gnSbKNRPBNU9fDn8CHuC8=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=bc0nKVPfE0p5+08z479IwMec+VCF/kYojFazyjqKMkxWS8Vj/Z0hSC9BBunuSEuzqn1qSQ3e+6SugfiYdFYozBBFLZaSQlpolsSJhcsCYPALaYleJk3aiiNNOdNvIgGWz8t8HclpINQ7mKTaF4ad3/ujLkLrpWqcGFcRMkqF5XwshO7au4C7CJgN9GYU+yRMuOrrj3P8WtUWNLrwI8oCuL7CEIaZ/ut4QIXAmcvF/iNkLmMZJY1Tr1T08kYVLnJg5QqvPg7ZC0D2eBumQ4bY2HUxfCY4xz+xtT9QNIHnK0gdzmjAszCCeQrr3qlA4w7r1a3lo4FeryvMfVvMh9/b0Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdv/jZVS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52c; helo=mail-pg1-x52c.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdv/jZVS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::52c; helo=mail-pg1-x52c.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52c.google.com (mail-pg1-x52c.google.com [IPv6:2607:f8b0:4864:20::52c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtrpw0DqDz2yk0
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 21:24:55 +1100 (AEDT)
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-ce1ded16011so382065a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 02:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935094; x=1798539894; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6KNiYihZDIsRL/JrUakkP+gnSbKNRPBNU9fDn8CHuC8=;
        b=Pdv/jZVS5281/QRJZ8gN7DHqYZrwwP2tRDaPsG6/RoZGgHM/AVic81o8dUv5ScWwEF
         Vd/VSdC6vZ00u0fEfxwPGWIgsRGPaYwe8nk5XmoAXslfE33nj30xgstMQXvIwqOoGoAk
         kM2geXmilrfHZOcMm6ILJ4NhIBMMucuO9qX4yLB4U8kp2Ga2gIyM/i8j8uAevCRkKrsU
         1C4QqUzSHMqq1WAma1XcB8vtPpShkB2fWaUQjtw9Xo7S/dKIY1ZPGmVwN7QTB8BFKHhu
         7nSMXcI1bAPN3NxyL4gDHRwH9BhBAkTonk11JqqrFg23l0Blhw7WD4YJnVtAMmSHP0rT
         cNGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935094; x=1798539894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6KNiYihZDIsRL/JrUakkP+gnSbKNRPBNU9fDn8CHuC8=;
        b=AWYMTr6RBXJGHGf2fkBiU1bn86wCUL70EZv7kZoXsZ0eNpfUKRF0jG9lS168DBSaQ/
         +ofB8j7JREiXIVo0tDHp1LqSW/dqLvAX4oUFKy60COgt8yBbLzg2/thcidZLtrkEsAGb
         tIDHokxUbs6mGccSaz0yIR72Wb8YzPrQsf/qudVUEXsFij4TBUmAFtQOD47O1OrAtfhZ
         iHOHI63aRtEBMUsZHBrQ1PFaE6sjn9duAtgu0SyKmLz5zxyVD1BaHiBWlOBtp1cpBxh2
         Jihy/fQKt6LQkhb4b3f6UdY+186iTdPliRiomxp+TjCeuuhOUWxXxR9OqumwrKdvKbMA
         B7Lg==
X-Gm-Message-State: AB4q+uFSCWjfOxEQIMjO4HDhsIfVeuDtw0gfjBDAvINdC0q4qJGEnMlh
	WR90j8Nw4Pz7SgM5cXYAtlVk8VtOc4LsLymJm/36B7izSfAgzuAAnRI3Ngh84Q==
X-Gm-Gg: AZFdTZe7Tj3DHbIqWoyNpXWeA5gq5Dieu93fDSydc3M57keY4xVPpIZFWw8JDh6pWOx
	JLKmI7afpw+AQSfSAPBRw4D4sBkZF4mlE6Qkmyic2F4LJh95bB7TopZM4iR8lXs+x5hWQpFatIW
	tKwV+qnQ5urRAosx2xa5K7ZCwoW65Mbt/HITSBgE/kEqZ4JMTYws6gwmrmNLF+5AbwpTKtNt3DF
	ALoiKHBlBAQVUKAZ5vBvxntPyei+icSwivhiI6Rlrw9E1UVk4aTCRfvyOquOZJm+Snph57A4kkA
	y3DZVWt/3uVZ1BvJDdviY/u+unttyx2Cy1pNzCez1IFsRMBEDelcXqMtaSKP5DjNoLEiMV7r4v0
	xhAgDH6xKxRLMfFc/TN4QLofE5tlWn9I9880MaE094HElUM5xxLXUzj2LxVdv21OYwO2XzSxXH5
	hTFJnV7/Qt+15+KUsOAn34/L/LxnX3bWbFWerZwrSY3RE7mVct9Xshpsxs0OziqIuKJc7sI9gVJ
	LapfIMd/14pP9jJx8YPRy+iWBkC8E1FtPDgXVr9aCYDS//zMDv7j7AfGcub+2PInsDbsMDEVwb5
	gWqbN91hiyYH+UxUEh5zR8SvpUO/ef0bTZ4MjwVhmPoDcKes049gRbs=
X-Received: by 2002:a17:90b:384c:b0:3bb:c4b9:3ae9 with SMTP id 98e67ed59e1d1-3bbc4b94901mr970964a91.26.1797935093634;
        Tue, 22 Dec 2026 02:24:53 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:24:53 -0800 (PST)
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
Subject: [RFC v2 03/15] powernv/memtrace: Don't free the trace memory while it is in use
Date: Tue, 22 Dec 2026 15:53:50 +0530
Message-Id: <5d8d857453604007d3f3c7e47ecaf4260be5ecb5.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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


