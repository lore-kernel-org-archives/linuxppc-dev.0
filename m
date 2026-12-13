Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C6D606A327
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 08:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=TvEYRKKV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnHDj5NVcz30hp;
	Sun, 13 Dec 2026 19:54:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::531"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797152069;
	cv=none; b=e3Sg+Jahgr4Pn/l0WscbcMU8LzdhOAkG6nHVentkJ4ty6zgyUJXIXz34L15hiTYYwNf36A7Q8eHIN3TVfXoiuFaVJVGskc5dp3cMhSShxn2XaqSp2JFoGYYgpajrsNcvo/1lOjMB9o3ENlWIF1ViGFm0rUktdUxhlt49JPh0ENfamzt2NWMkhfUvT88isIGZtGrwEv90byK3pbfX5JLyzJwf9bN3Z2qokLCl3uJ5i7naJNGvs5NFoUdU8/KU1HAWVlV4R/QOFcOFBhAID6VeHuHQF0isAus368rYKCpchFOXyH6gSEIVEvyypBZkE53Ou5nmZ6e2UDcTPxU6VI+pnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797152069; c=relaxed/relaxed;
	bh=9Y0+CqGNccdYvZ5saJWBe6Keza853oLO1uwxJjP9EDM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=jyts2Xp/r9mkaL8Ig+SqWtmE1S/Avo/VNG771oh51iV/2bSb3GNVynReJCVLjUzBhqdaHzyP9jNCaG4JFewR2azPnwStb8yG4nBFl3BAhqOu15rHtzfM1Tr+V+b6OwaX73l4h2eDaIc87PXuTtXP1ONs9Vnlhewk6PVL0EUn8pE6TnTn0CwRYF1mIiN8iC/C97GpmC3WuSELfsJ+0Z+nGLs/h9jm47Mu+uC9p1+ZvlYiatTfgHu7HtNpdLwIoY72PkiI5+8EvTXMqgw7HeWIYQEzI0mcHy1sRrYdNA3iJE16P3fzJBVCQh2IvcSAhwDEZm71P37ov3J7oKq3Jc/tTw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=TvEYRKKV; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::531; helo=mail-pg1-x531.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=TvEYRKKV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::531; helo=mail-pg1-x531.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x531.google.com (mail-pg1-x531.google.com [IPv6:2607:f8b0:4864:20::531])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnHDj06yQz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 19:54:28 +1100 (AEDT)
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1541807a12.3
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 00:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152066; x=1797756866; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Y0+CqGNccdYvZ5saJWBe6Keza853oLO1uwxJjP9EDM=;
        b=TvEYRKKVM8K1TVfY3/jxVLbl+fHBhjgQCCWDFq461VNFyF9NIZArwes3L0rvOQqYnc
         WcK8RW+BYXUFHcnhimy1JoSWmNeZNw9guCtvjkgsSUOvWrtAIm3n6dhYVzlNo1lf/frI
         Tz1xCCx6+I5F0G8K17uQN9FjfBgHCzWMVZYA23m2iwM4/3/ARaXql2ZHrlhgb24pnMjy
         5fX6Gz/5gNBkpKWECqXBiu7Cb4oZgkl+dlYWwyBJekfuQsRqOpfmo9Vqsi2I931x3mrR
         29JUo7yfanSsS6bXD/Z+UnwblHGUCU7RWOlZ8HU0Km4+p5Ydi5/an3HakkzsP0AGYMtu
         bNZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152066; x=1797756866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Y0+CqGNccdYvZ5saJWBe6Keza853oLO1uwxJjP9EDM=;
        b=BFLu5ovo9bGavIYOw8X8eYzuOkhYJ85w+ycNmFIkkOsRh19fz7/ufteR3YyW1c6KTa
         uYNoJR4Tdv5yOfcCB5H7EU/5d8TXn+NZzS6DbGlawhVrfCG7RxxkJcu73Fr07YMNl0z+
         tuyg6XvGOgqB5H9KIeNvqRS6ha9R6/kK0NiG3zxx/nSk/dQa8PPysBrSeodUBXzuNFbU
         qRFr8kjg20Zc9DsddcF207GyRv5s17OxSPF4IDEJJCKEZxNKdj6AEqOlE21/0IEYNqIm
         mfFEPgo2H/8ohMGDEaED5j11h+tc1H3s3AcaZTpTP/aWwVUke0MEINUQuH7U02DxL3Lr
         ARcg==
X-Forwarded-Encrypted: i=1; AL+hErEGLYqi6YPQMKKEKV8Oc5BZtWpGug+56PixpN/XC/3rYUD5suJNJYlJ7cDtCG2S5OeMtBnaiq0Ki6YBfgg=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8RrQrTa+oJEJ04a3Ql8WZ38sEoiuZ6nsNdV8uTUCtkWv5AuiuQ
	dWIqE9dzdK4Me/DscJ8kXfYohs03qxk201FRp575K6iL1md1CYVi9HyMO3VH48VUn+I=
X-Gm-Gg: AZFdTZfA2UDor8W8lfZmyNjAtwmBmefPEO0bZB9Ic+JTJ+smkJ04MHeb4MFcacC4Eeh
	a6b2iH8Q6dqlCZgotMXQREJxyetnmGo0oQ6yrj1GM0Z9JcfXtzpkRmdi6PQDKnxjDvLkmB872gD
	0EGwd+cfZmmn2ccA9ZrbkcaJiFowtsyjRToEcDp2QiJKZk1qtW0hmnsrNBvSjynoocJOC8nVwDe
	3mNtISHdXDyC0bHzL+WPGHPznQdbrXSZ27ISinthZ6WU9IXqYySpUep2oV98N48Ns8elPtq08oV
	mCoij/RjS/o8nP/RqxcpOkk3dm6APrwFnx8mBIF4InoNnRittEVLwuYSRVwhq7O7oXZxLzYvqn2
	PHE3XNSeSZQJqtbf0ik8G5XY4/3KyGbPeGUC3wnwvdhcfwaSNmpVPgOdj+WCxFZlEoXLT2RdWKP
	4NtgnMUxiH+i5V4wxV0mmT4PTXu4ka8xzJSmwrUDjmNNCvSISgO7+xPvGvoY3JQpGiB41FHTKVL
	HrQoMfSRBG5LXXfCWEPaBnxzQZK+41Ow9/ENRVTMxKQaNhdjd7nX6Nw/ExlJozaAmMxzjjcqn7G
	o43oqGS60fA9mRldUqWYZHMBhGkmX/czv5WsqXm7Hn8/VSbP9CHcg05oSJOm
X-Received: by 2002:a05:6a20:3d19:b0:423:8c6f:1ddf with SMTP id adf61e73a8af0-4238c6f212amr2022529637.21.1797152066160;
        Sun, 13 Dec 2026 00:54:26 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:25 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	David Hildenbrand <david@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 1/3] mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
Date: Sun, 13 Dec 2026 16:53:59 +0800
Message-ID: <20261213085404.18807-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213085404.18807-1-songmuchun@bytedance.com>
References: <20261213085404.18807-1-songmuchun@bytedance.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HVO no longer refers only to HugeTLB vmemmap optimization. The same
optimization is now used more broadly for large compound-page mappings,
so the old expansion is too narrow.

Redefine HVO as Hugepage Vmemmap Optimization and update the generic
documentation, Kconfig text, and comments accordingly.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
---
v2:
- Collect Reviewed-by from Qi Zheng
---
 Documentation/admin-guide/kernel-parameters.txt | 2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst    | 4 ++--
 Documentation/admin-guide/mm/memory-hotplug.rst | 2 +-
 Documentation/admin-guide/sysctl/vm.rst         | 3 ++-
 Documentation/mm/vmemmap_dedup.rst              | 3 ++-
 fs/Kconfig                                      | 9 +++++----
 mm/Kconfig                                      | 2 +-
 mm/hugetlb_vmemmap.c                            | 2 +-
 mm/hugetlb_vmemmap.h                            | 2 +-
 9 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..4a5450f01d40 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -2097,7 +2097,7 @@ Kernel parameters
 	hugetlb_free_vmemmap=
 			[KNL] Requires CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 			enabled.
-			Control if HugeTLB Vmemmap Optimization (HVO) is enabled.
+			Control if Hugepage Vmemmap Optimization (HVO) for HugeTLB is enabled.
 			Allows heavy hugetlb users to free up some more
 			memory (7 * PAGE_SIZE for each 2MB hugetlb page).
 			Format: { on | off (default) }
diff --git a/Documentation/admin-guide/mm/hugetlbpage.rst b/Documentation/admin-guide/mm/hugetlbpage.rst
index 282bc420d97b..146923502d04 100644
--- a/Documentation/admin-guide/mm/hugetlbpage.rst
+++ b/Documentation/admin-guide/mm/hugetlbpage.rst
@@ -175,8 +175,8 @@ default_hugepagesz
 	will all result in 256 2M huge pages being allocated.  Valid default
 	huge page size is architecture dependent.
 hugetlb_free_vmemmap
-	When CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP is set, this enables HugeTLB
-	Vmemmap Optimization (HVO).
+	When CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP is set, this enables Hugepage
+	Vmemmap Optimization (HVO) for HugeTLB.
 
 When multiple huge page sizes are supported, ``/proc/sys/vm/nr_hugepages``
 indicates the current number of pre-allocated huge pages of the default size.
diff --git a/Documentation/admin-guide/mm/memory-hotplug.rst b/Documentation/admin-guide/mm/memory-hotplug.rst
index 0207f8725142..d5e350607baa 100644
--- a/Documentation/admin-guide/mm/memory-hotplug.rst
+++ b/Documentation/admin-guide/mm/memory-hotplug.rst
@@ -682,7 +682,7 @@ block might fail:
   ZONE_MOVABLE for increasing the reliability of gigantic page allocation
   against the potential loss of hot-unplug reliability.
 
-- Out of memory when dissolving huge pages, especially when HugeTLB Vmemmap
+- Out of memory when dissolving huge pages, especially when Hugepage Vmemmap
   Optimization (HVO) is enabled.
 
   Offlining code may be able to migrate huge page contents, but may not be able
diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 3cb0138e850c..321b574a3a03 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -670,7 +670,8 @@ This knob is not available when the size of 'struct page' (a structure defined
 in include/linux/mm_types.h) is not power of two (an unusual system config could
 result in this).
 
-Enable (set to 1) or disable (set to 0) HugeTLB Vmemmap Optimization (HVO).
+Enable (set to 1) or disable (set to 0) Hugepage Vmemmap Optimization (HVO) for
+HugeTLB.
 
 Once enabled, the vmemmap pages of subsequent allocation of HugeTLB pages from
 buddy allocator will be optimized (7 pages per 2MB HugeTLB page and 4095 pages
diff --git a/Documentation/mm/vmemmap_dedup.rst b/Documentation/mm/vmemmap_dedup.rst
index 9a7b4b9ac6d9..2e0e12b2f442 100644
--- a/Documentation/mm/vmemmap_dedup.rst
+++ b/Documentation/mm/vmemmap_dedup.rst
@@ -7,7 +7,8 @@ A vmemmap diet for HugeTLB and Device DAX
 HugeTLB
 =======
 
-This section is to explain how HugeTLB Vmemmap Optimization (HVO) works.
+This section is to explain how Hugepage Vmemmap Optimization (HVO) for HugeTLB
+works.
 
 The ``struct page`` structures are used to describe a physical page frame. By
 default, there is a one-to-one mapping from a page frame to its corresponding
diff --git a/fs/Kconfig b/fs/Kconfig
index 70a1d0760d28..a3c87ca7d830 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -261,13 +261,14 @@ menuconfig HUGETLBFS
 
 if HUGETLBFS
 config HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON
-	bool "HugeTLB Vmemmap Optimization (HVO) defaults to on"
+	bool "Hugepage Vmemmap Optimization (HVO) for HugeTLB defaults to on"
 	default n
 	depends on HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 	help
-	  The HugeTLB Vmemmap Optimization (HVO) defaults to off. Say Y here to
-	  enable HVO by default. It can be disabled via hugetlb_free_vmemmap=off
-	  (boot command line) or hugetlb_optimize_vmemmap (sysctl).
+	  The Hugepage Vmemmap Optimization (HVO) for HugeTLB defaults to off.
+	  Say Y here to enable HVO by default. It can be disabled via
+	  hugetlb_free_vmemmap=off (boot command line) or
+	  hugetlb_optimize_vmemmap (sysctl).
 endif # HUGETLBFS
 
 config HUGETLB_PAGE
diff --git a/mm/Kconfig b/mm/Kconfig
index 18925ccb4adc..b0b8bbf8d9b6 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -458,7 +458,7 @@ config VMEMMAP_OPTIMIZATION
 
 #
 # Select this config option from the architecture Kconfig, if it is preferred
-# to enable the feature of HugeTLB/dev_dax vmemmap optimization.
+# to enable the feature of HVO.
 #
 config ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
 	bool
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 92dd407a60a7..5cf9c1ed970e 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * HugeTLB Vmemmap Optimization (HVO)
+ * Hugepage Vmemmap Optimization (HVO) for HugeTLB
  *
  * Copyright (c) 2020, ByteDance. All rights reserved.
  *
diff --git a/mm/hugetlb_vmemmap.h b/mm/hugetlb_vmemmap.h
index 376790a1564c..9a794cdb0433 100644
--- a/mm/hugetlb_vmemmap.h
+++ b/mm/hugetlb_vmemmap.h
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * HugeTLB Vmemmap Optimization (HVO)
+ * Hugepage Vmemmap Optimization (HVO) for HugeTLB
  *
  * Copyright (c) 2020, ByteDance. All rights reserved.
  *
-- 
2.54.0


