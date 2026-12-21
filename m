Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3580606A337
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs6p8RvY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtTSD0r7zz3c9M;
	Tue, 22 Dec 2026 06:52:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1034"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797882748;
	cv=none; b=cXzPZWttfw++FzsFBAF4OIou7ijD+8M5cINzgPHGR8yesS5m3o5Ja8h0qy3zwRR42ahLTBhIjUr0nRNHwDFJvHvj2wHy00bkHmEXmbtAr4iiVKsha2oHBQAmFhKAoAey/9NT3TJWxTTyCWknY4aLIvX40pVfeJGn0rMAAMFWN1pS4+oEn0SXx+iAul4bsNGTbkQ77kTjskA4fZQY5gy+B9XN6dINvKHWrY9YKJPp5J4TPrOI9WSJq66KuJF5137yF8nIaFwVFTMaX05RVWsmPIXFSJfyxiHCsANvXpUJ3+S22HDmqT02d0t2aLZSI98JCWqXP71qkznGaWTnZ7/1Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797882748; c=relaxed/relaxed;
	bh=XDPaazNj7GWWtrw7K9c2IIQwcM478uXkUGKmYw1kZBQ=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=WTb2AqMIJ1jvY+C1LcRpib1msqMAGFV421fuvPB681avvo5JdtVzWY1qECVj51i7AHxdSBYZdiPY1XlSKoQnrsHsmk/dm0500An83Tujx5ABfSNeQmjFAw8Qw1WMwm6HIsDI52ndZaWHsAE6kzts8a7Q7QHA0ukzfEm03Y+l5wt2zQWstUZwHd4QY+9Gyh2reomBdQA/FMdyMJp9bWTPb2nNJLGkf+DBpvOEgA7bBoklNdlF92N/zmbJuagC7/TIP1Xhmn1957G1Yu09w/C8gFl5OvfK77SGBJ9wMP41ZcwrA4MJXm3Ohxtb6+TBQKR5lWuahis+6fPFSUqAqdehZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs6p8RvY; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1034; helo=mail-pj1-x1034.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs6p8RvY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1034; helo=mail-pj1-x1034.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1034.google.com (mail-pj1-x1034.google.com [IPv6:2607:f8b0:4864:20::1034])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtTSC25zcz3bbx
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 06:52:26 +1100 (AEDT)
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso7641a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 11:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882745; x=1798487545; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XDPaazNj7GWWtrw7K9c2IIQwcM478uXkUGKmYw1kZBQ=;
        b=bs6p8RvYnT+lFMuf6QeMDkBNSVno/pglS/iPpiF/EsFPQ8g2JP26/tlRFEeDlUtBsm
         oodvaLcGupGo1Iqv+vjNhJXwWNb/foGG4z0/tVOtkscUNNHtuPYMD4reUDpE5UwccNCU
         +55ZDYTfdo8rj/mhIqMY7jTfex/PyFE5NiFPv5I94DkCmABUbrGUR5fAD3Jf8cxmN/Wp
         9d7/nrX08DnnvqNLHYgQIR4QO027H3B5O05L9/YTkDk0N5hJPphUHiKaqxt1CiUQ1epM
         JmVLGfVDBX4Z0l1sN1lcylPlZM1qhMxYYLlegemAc8tv92C9xsuxEu8vDkaLHB+I6poy
         SIUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882745; x=1798487545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XDPaazNj7GWWtrw7K9c2IIQwcM478uXkUGKmYw1kZBQ=;
        b=l3XSWzFtaxFTNdK++n8KF5yKFiRYjfia60h0pPSHyhlm9JuHFKzyFy6cG/yrhZ/pBr
         vQtFASetZ+cC9RuhycXSYiINPSEZBCpv2hOquPZEQ95v5AtUNfMpV+N1DOOJ2tDHf9BL
         W4kiH1JIVjixBTYa6qSg/wRfb09tL0pHNEt8jXsJ6nZnzMY2tNwz/QPVupppqj5cc0Py
         w435t4cZXSiaL1y7+v7YSw9ySD+13h5BDrnKz8uM9KErqJjjozlrh4bXpV/nm0szq58o
         WBGJee+sWyTM4zs3CmaL9oU4G+bhy1Xd1LDjc3twzwk/RRxDC20tcF+ZYHpDtM5e9tDe
         encg==
X-Gm-Message-State: AB4q+uGRh/a5NuC4GL2YMh19GyTAj8jiRhrgLp2quiw+ovRDdthHZsOu
	S8qxKonXOj/LvvCFaHAvqJ0zPnFrqMwspmdG/1JQkC1ljjbE7+z7FLFkbzabkg==
X-Gm-Gg: AZFdTZcKGuqR5D6gYTlSQNZhqvTq4+WQupG9BRePhHzPLGFg9m7XbFnnXmchsw03hpi
	wzBjV8zdMCinMbEWEWOFPgADj0oB2aex29EuVGkHxsB8KHDhZc4I5BUTezTGZsiyowx0XnYE7qW
	Tgc+YokUxTlg5a2hrqQx1sawlQf5qPCoc2lq48ma6UGXfFulmZ4YwFtKQtjCNnZpqjTnsUAF94l
	Btw8NHet8UC/FcMu3XBmba/H5kCO0nS33K3QQzZwu0esYDoVwII7PdLjlKSy1hT8qqh92Iz89mv
	icLyZfLGiPPoJHC7NnsEQufslIAskIIepH1atbVS+mTbUIOr7aVQNyPjhC8U9nhVHMGw/1MIQRA
	fCtcOMY1S/tHnmGbHSCY2lOPajDPjvOPXAvUqXpM96biPXpAQwz2aJbv+6nT0obdaSD2wVkn3Jm
	Wjh3g7KmzosrCBJhRFkZ7TY/EfIY7Aip/6vOwGDLFwBdaCxjpX7Qoh7lzoXT5MlLbNZG03K9cM6
	ytX8ibPVvkxMohlstVYnXm49Z6x6FiEKNQDzO6j2/t7bWdo4tg208yodUW2UbsTDqKiYoXVUV0r
	Trm4DgyZT+U3NCc+M2eJeUuV6hY8C8V9FsBC+/jwDu+4C/O+fwWwpO2mZGs8ZI32oK4ra5Q86Hy
	P
X-Received: by 2002:a17:90b:48c6:b0:3b9:a4d7:aad8 with SMTP id 98e67ed59e1d1-3b9b6a8ce5cmr6179695a91.64.1797882744569;
        Mon, 21 Dec 2026 11:52:24 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:24 -0800 (PST)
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
Subject: [RFC 01/10] powernv/memtrace: Fix error handling in memtrace_enable_set()
Date: Tue, 22 Dec 2026 01:21:11 +0530
Message-Id: <fef5b8e0cda2609a573822768729ccc41b415349.1797881986.git.ritesh.list@gmail.com>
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

A write to the "enable" file should either set up the trace memory or
leave nothing behind. If it fails midway, the memory which was already
taken from the kernel should be given back, so that the next write
starts from a clean state.

memtrace_enable_set() does not do that today. The memory stays
allocated after a failure. The next write then leaks it and can also
write past the end of the newly allocated memtrace_array, because the
entry count from the failed attempt is never reset.

Fix this by giving the memory back when enabling fails midway.

While at it:
- Size the array by nr_node_ids, as a node can come online meanwhile.
- Fail if no node could provide the memory.
- Return -ENOMEM if the array allocation fails.

Fixes: d3da701d3308 ("powerpc/powernv: Allow memory that has been hot-removed to be hot-added")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/powernv/memtrace.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/memtrace.c b/arch/powerpc/platforms/powernv/memtrace.c
index 6aa578e6348d..18fd3f03114e 100644
--- a/arch/powerpc/platforms/powernv/memtrace.c
+++ b/arch/powerpc/platforms/powernv/memtrace.c
@@ -133,10 +133,10 @@ static int memtrace_init_regions_runtime(u64 size)
 	u32 nid;
 	u64 m;
 
-	memtrace_array = kzalloc_objs(struct memtrace_entry, num_online_nodes());
+	memtrace_array = kzalloc_objs(struct memtrace_entry, nr_node_ids);
 	if (!memtrace_array) {
 		pr_err("Failed to allocate memtrace_array\n");
-		return -EINVAL;
+		return -ENOMEM;
 	}
 
 	for_each_online_node(nid) {
@@ -159,6 +159,12 @@ static int memtrace_init_regions_runtime(u64 size)
 		memtrace_array_nr++;
 	}
 
+	if (!memtrace_array_nr) {
+		kfree(memtrace_array);
+		memtrace_array = NULL;
+		return -ENOMEM;
+	}
+
 	return 0;
 }
 
@@ -279,7 +285,7 @@ static int memtrace_enable_set(void *data, u64 val)
 	mutex_lock(&memtrace_mutex);
 
 	/* Free all previously allocated memory. */
-	if (memtrace_size && memtrace_free_regions())
+	if (memtrace_array && memtrace_free_regions())
 		goto out_unlock;
 
 	if (!val) {
@@ -287,12 +293,11 @@ static int memtrace_enable_set(void *data, u64 val)
 		goto out_unlock;
 	}
 
-	/* Allocate memory. */
-	if (memtrace_init_regions_runtime(val))
-		goto out_unlock;
-
-	if (memtrace_init_debugfs())
+	/* Allocate memory and give it back if that fails midway. */
+	if (memtrace_init_regions_runtime(val) || memtrace_init_debugfs()) {
+		memtrace_free_regions();
 		goto out_unlock;
+	}
 
 	memtrace_size = val;
 	rc = 0;
-- 
2.39.5


