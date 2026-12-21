Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021B6606A333
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8Bdi3L0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtTSQ2fTBz3bjc;
	Tue, 22 Dec 2026 06:52:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797882758;
	cv=none; b=TVcn0/kem6cOmkDSOicwryYkUJjLxOxmie5JxGyW0evqtbcA0qSPTfcFZDHrUe1+TA2PhwIzdwwuUAzKS3cQLh5KQnBiXN5vem+3WVuN8AXPT6HrMKRKh1X5vtrh55GFX9F8gyB/rtbUu/A/updXqTBTnAX020xCU7B/zQdDC8ITErtDwlnPd5/+dzyx6OIiF6OYG9ux96LlZnznyc48cwi6h85MSKkVppxzmw1c5rLC1Gv/mS1nuJ1C+o33XAg1VIkm956Od8NxmI/pyFRUDbnylry0Wd0szV1Q2BL07p+uE9uPuIZ2LST7VA5Fdotr7gRMJl6Ii19KLvRaPs2wNw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797882758; c=relaxed/relaxed;
	bh=6/5nkKa7zJUziNBYFhh41oT+JhfVKej23YefoSPKBRA=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=WYS3063Xe2HOTLyPrbMj7UFPwWgqwoG2yZ8yi9fF2Wbose5msHj9LAPbzU+Lq+ekqk7qe1WNT7NOLGmJCJ7sRY9tgElw3aO1mHG0oeMcLZNXaORryfb8gZkEvpLRi5CCDW7gAuU6W+hXtJtWJPdqhgxoFgtw0WfMhdMRRzuDjqmjd2yr+0Ga5nO/Rp70dcyaejxmewum65lnqizmQijvbYSTTxxXctKZlpGKOv4Txo5N3JyDAKCkUsQ1w7T/v4UZ9JbELdm5VY/ae0iMwrFbmivakw6IF6RRbWaaCKwPCKFkQiJSTLNJnY1M5vzOCMTW5lDRI7xmULXsZKDlduN3IQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8Bdi3L0; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8Bdi3L0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102d.google.com (mail-pj1-x102d.google.com [IPv6:2607:f8b0:4864:20::102d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtTSP4jFqz3bbx
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:52:37 +1100 (AEDT)
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso15820a91.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 11:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882755; x=1798487555; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6/5nkKa7zJUziNBYFhh41oT+JhfVKej23YefoSPKBRA=;
        b=Y8Bdi3L0MTIrdRLP8HG0yrwQK6/RXKhoR8Vfw9xGh8kUBKnWvvmNbuNkwPifUQK+Ag
         PuWFxFmS5MD1mTMAJ1Kzm2jTqKDMSDwWJUI3ExIwt4mXkjP0Is9LKLEefLAqxGyn1KNs
         OjNAzESr2PzH0dk9JZzNgYqK3wpzgTuh2QsXVy/eQ78zwsGBekd3rd0Nnl+evVTaILZT
         rKw39xAvPETcH8Eu7/5i/HYp/oxZXizUDZIDqls0/Xg0+schZqilsUWpi1N+kQ5i/jtP
         ayGJIq+orXYb1iUrx/f6rJNeLqiMYRxWR2B7pWXdXMPLnjg4BT95qHauHxOe92GrxZak
         98LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882755; x=1798487555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6/5nkKa7zJUziNBYFhh41oT+JhfVKej23YefoSPKBRA=;
        b=utvQLL87thhcAIpvhLmM1wH2A6t9H2BmIk33zNco1o6uS2S3tbtvHHiLjTy0HOga82
         lWBYSKhltcBC39oMFVyRgK6/KPj1twHMQtoLQrnPKKZ7byvAm7IGMzJq/242A5XoOYSA
         UIQQyIlwNDW5EIqFpaDuwP9qXfRQHWTTFQbzMdVWZlPRIAAd+MOgDuA4/+MKrGA8tZTO
         dOQvipJBZA4o6h6DY+KFItOP5CZ8cRy5vUHIXYoRANXf75LcaoqDF3nZPejx3OMZeRIP
         mWEsujx3+1yrN4JgYrW9VWKwMh/CqkTFxnuVL3Wlc+aVD3zhW+n7JzvLPMlbvqsJdQmc
         Gqaw==
X-Gm-Message-State: AB4q+uHAXEN7eGM9QNS0BztSq04yNj9lHN8/jOfyid99kTxriUEKdb8t
	P4jzf8eG/L5LxkAnGMnAY/V7EatJZANkDXpUT8D/wsdrFBnPyfn82dkpB7f3HQ==
X-Gm-Gg: AZFdTZdAGfwYw1vBGUe7PG4KTVuXuHlYegx3EKvGeu2V1MsvR4hQkRfHrl2y8He2HH+
	hexQVyvHnGccD0CgeIe6Itetc7JIaA0Hy4nQBaDt/D5JUYpMaE03Sto57SqrqOpqBAWgA8aYsiV
	gyDfaM/3i/qY4eGd4vJFOwVs3OA9GO2b6afaJEXSBGXZJsvpD0tVHYP/qL0WsH3hKM9FJDEnCql
	jFGYMeSN/rnOTnfZlHSsw8q+laV96Jg6sK/FJO++31QpMUpbOi0Sa/HX6NDTMNPpZcmq+Xce5wC
	BVYY/YQ5mOxVV1wbMTq57xm8QzK3h+BnfyJegwV6ITNKC+aQNMVCTWMGucdwdc50FXtWJBBojpg
	qTFRrUQXPk61eTygjbTX5tB4tt8mdgH2xnHIKV2Tn1jdaECk4icxcNNZ4wqMzJfpSCUEWqHU6k7
	5XZA2oFobhIrP/acOrZEc+vowDOYkTEttH3DXR4GrP4UB5z/Kg53Sy4XR/zq9NDXvh36ZrtPDvE
	lAYXhOO4AaKWiWzAJLiSyENjCGhyKPvOSo8qMB6MWABVNIyybiv+BMCS1bxF0RkTQgEOrv6FOAR
	mCTynBvn7GFhl5RGfL3kvChwXy2gnd196aX/JLE0AyGtkJEcr9RntG4=
X-Received: by 2002:a17:90a:c56:b0:3bb:7487:6387 with SMTP id 98e67ed59e1d1-3bb748763bdmr3139791a91.4.1797882755146;
        Mon, 21 Dec 2026 11:52:35 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:34 -0800 (PST)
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
Subject: [RFC 04/10] powernv/memtrace: Annotate memtrace_mutex for Clang context analysis
Date: Tue, 22 Dec 2026 01:21:14 +0530
Message-Id: <d125ea8609e6f56d343c8b2b6a7bc6ead4eae5d0.1797881986.git.ritesh.list@gmail.com>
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

Add Clang context analysis annotations for memtrace_mutex. It protects
memtrace_size, memtrace_array and memtrace_array_nr. Mark them with
__guarded_by() and the helpers which need the mutex held with
__must_hold().

memtrace_enable_get() reads memtrace_size without the mutex. That is
fine as the value is only reported to the user. Mark that read with
data_race(READ_ONCE()).

No functional change.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/powernv/memtrace.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/memtrace.c b/arch/powerpc/platforms/powernv/memtrace.c
index c77ff3c6369c..db2e433bbabe 100644
--- a/arch/powerpc/platforms/powernv/memtrace.c
+++ b/arch/powerpc/platforms/powernv/memtrace.c
@@ -12,6 +12,7 @@
 #include <linux/memblock.h>
 #include <linux/init.h>
 #include <linux/moduleparam.h>
+#include <linux/mutex.h>
 #include <linux/fs.h>
 #include <linux/debugfs.h>
 #include <linux/slab.h>
@@ -31,11 +32,11 @@ struct memtrace_entry {
 	char name[16];
 };
 
+/* Serialises writes to "enable" and protects the state below */
 static DEFINE_MUTEX(memtrace_mutex);
-static u64 memtrace_size;
-
-static struct memtrace_entry *memtrace_array;
-static unsigned int memtrace_array_nr;
+static u64 memtrace_size __guarded_by(&memtrace_mutex);
+static struct memtrace_entry *memtrace_array __guarded_by(&memtrace_mutex);
+static unsigned int memtrace_array_nr __guarded_by(&memtrace_mutex);
 
 /* Open trace files (> 0), or -1 while "enable" is reconfiguring */
 static atomic_t memtrace_users;
@@ -147,6 +148,7 @@ static u64 memtrace_alloc_node(u32 nid, u64 size)
 }
 
 static int memtrace_init_regions_runtime(u64 size)
+	__must_hold(&memtrace_mutex)
 {
 	u32 nid;
 	u64 m;
@@ -189,6 +191,7 @@ static int memtrace_init_regions_runtime(u64 size)
 static struct dentry *memtrace_debugfs_dir;
 
 static int memtrace_init_debugfs(void)
+	__must_hold(&memtrace_mutex)
 {
 	int ret = 0;
 	int i;
@@ -242,6 +245,7 @@ static int memtrace_free(int nid, u64 start, u64 size)
  * them back to the kernel.
  */
 static int memtrace_free_regions(void)
+	__must_hold(&memtrace_mutex)
 {
 	int i, ret = 0;
 	struct memtrace_entry *ent;
@@ -335,7 +339,8 @@ static int memtrace_enable_set(void *data, u64 val)
 
 static int memtrace_enable_get(void *data, u64 *val)
 {
-	*val = memtrace_size;
+	/* Lockless on purpose, the value is only reported to the user */
+	*val = data_race(READ_ONCE(memtrace_size));
 	return 0;
 }
 
-- 
2.39.5


