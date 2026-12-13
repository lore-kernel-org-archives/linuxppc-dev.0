Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B5E606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 04:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IsTI8HXz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn8rj5tgsz30Vf;
	Sun, 13 Dec 2026 15:06:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797134805;
	cv=none; b=Eo8BFvIdNy9IrJdLBX8kyf7cmivUij/bC8f0fBXnXRSoVYv9Y8Te5HXa0xFkb8wmK4bwqqv/KK2fwOw7cHOkhBVy62aeX6nnUo7XVIQKhJf800Gleahi4m+4MqIhvaBaAAkBM/RCy5MLgcGJ98VaybwMhTd+JhMctbAittCLEQzRfOlYYgq3m/yxwxYu0gqkUvPySNNRMvsm37QtRE5hBud+y9te7B/RrujtEklL29JcFjCDQmzsHoXbiwFY6lmc2fIdqyZn4wOFBRAfu8vUR08aEb9/AxGBjDevOQe9vOtu08g6CfEICCBuyQMzHk0hk2Lp6yzN3sEmim15Jy+fkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797134805; c=relaxed/relaxed;
	bh=5HHNoAo735vJBUcUqmbBt0BxYWK2932UVshcDRN3Iv0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=gTYMuFAjbEHH+GRvRRb3R66910Y1+piBv+hc1up/OZEgIw9rAODID++BzdKcgJ7+CJfFp2hHGhRrSd2Z68QRJypBWnG4F83QbAkCxyYS0Usn1OzK/FwphoqSojjlbA2dRhhIodYkQi8DZv0zshCdla4vGaXRj+i5gKaLy8UCXyeZkrMdE70Frz4BvwEqCBToQcsIjlRuIeNxd/Nllzy4u7JvPq3PM3sfpwD93NS849OEey9odsp0+9HDlJ1OQlFwBg3RrKLzH7+9v0KefjuXeWEjANZHQWP9tA1hFAWLDjJTe/VSuj2jE1G/45Ews83VRK80CZeiHDt96dE/Jicdsw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IsTI8HXz; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IsTI8HXz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com [IPv6:2607:f8b0:4864:20::632])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn8rh4gyNz2y06
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 15:06:44 +1100 (AEDT)
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f05b465cd1so12905195ad.3
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 20:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134802; x=1797739602; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5HHNoAo735vJBUcUqmbBt0BxYWK2932UVshcDRN3Iv0=;
        b=IsTI8HXztV4Y5Zg0aKLqvjenhIiYG+RwDw8Zedkyc49bes4HOCZILfjYixhkgJU09e
         ewyfnKpVvbwsKYBvt+kPXH8R/TLykDzFvFBw2fIVbMFpMv1HqezHkfrVHXpZd1hMHpad
         4jjEWHJIBYcikEOOnsii+MPsDP9n6vMQVXG+oVFfQ7h30dhhHL0XfnRBXIOlMrJ1Ml7/
         q4dzThNUbs/Er6nKXprU4ne2ixOHPNRYZQFBrPMnWaCzaJ0vL/13oOoUziYlA6brvrCg
         wtm1fyBO2jyt1RJt1bKkvXXEEfpiO1OdAPI+ZdE9hB2lyV1uBPowERFQf5elFjhwPMvd
         fIbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134802; x=1797739602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5HHNoAo735vJBUcUqmbBt0BxYWK2932UVshcDRN3Iv0=;
        b=dKEXZQdmBb9PJjcvVgxMjnsFkfcU2yZBDL33GrYtfMqrUYdhvvuhtLBCXNOS0lf1jE
         Y+lfjmjIfYfdEw89aaDmDbK7oiT++cvUKNT7KzNxlb8iOa+wbIt4bAUQ4d2qLoAfAq4b
         0jNTdPIhE92UyN3x7spX12f6DWMx4ke5xmZU7Vveo5v7KkDgNG/hXMRAY94Skv0vMfys
         KR9fxAHeGxyB0h+/mxGFt3SVTHvtPMmdiDLPyhBZMvWjYUAvCoz7pxHRHTplVTbRTLPu
         glNTqWnU+JCaEAVFKufrxpvEo0ZusOTuhvK4oEwgTNB9LfTII++egheTCs3atajeQBmo
         f02g==
X-Forwarded-Encrypted: i=1; AL+hErGixZJ5ImFri0Mf4m8+1zia7FKmmU8EB+oRrpLo6OGK49U6Cmp7bqBLjsExvSaLGlu5r+5LGCcJyNfLHPo=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF4j+tIw6V78jDmVcFdHucu9xQT3JEIb8Txshs6iJ8s86dpjrhg
	7mbpDYDWsKsJir3z9Wdx5nFyE3TCmLDPCZMywPekWHBer4e+Rg1uEvaWRoU2zu6340Y=
X-Gm-Gg: AZFdTZcHo4iW7qsahaEMHQalhH3Zg+ke5LSDHdx3Zd0fjv/kFSM3u81X0D5gB716IAp
	SeKZDFiBlbvqjpt9ZYbEuf/TUi0Wj5ScoRCTuYMRIweFxFAYw6KsioOD3BhhPm88p/e3TM+/4SY
	uIZJ0FTqCT1Xq5fRC+Xq4aov78HVOGiiMfhp4RlVHrbXz4oSmr2GWWXS3UCOnPnnH4zibNTuAeA
	6eMdHIrJcAhD9XWj1TBoTTFWewOo8AP8ugE2RefHaWw6q/KWposuj56tG+rFZjSxkKIJGboyTM2
	MIybogZl7BzDHqEeBPqdxUjg6HP6q2LogZRjrHZ/GWZHKO35zJ3JyevAf47VZkFt2u/C0Yvq591
	DGdYjlQONTGqx7vd+LJhmnCBblzQI2F5zcqu1AU7E0a56LSXtpt6kEqDf+0FlDzlP/MgOMwL3PM
	sNlY8cfLwWm9JZGTyVVXADoFvvLXriKh1KQnQ50hNuMeuXm0NCUiMVWUwzujeRvSnYlkHdfMyiN
	Iu/wgzidzrGMo0ILslt2WL5S5Q+f12LEOX2oivSYybZJbQiDHDTwvkyMHonMuhwVsjj/7e4JsVG
	klUo6cJMyqxxhP+0XVe00oi4P9CWZChNHwsGR7Bdc1Bhmrca9BWdCb94DBFP8zLe0mys4v0c8Ei
	CLKpJj+M=
X-Received: by 2002:a17:903:2308:b0:2f3:9109:fbd9 with SMTP id d9443c01a7336-2f49f53cab8mr24023155ad.33.1797134801634;
        Sat, 12 Dec 2026 20:06:41 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:41 -0800 (PST)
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
Subject: [PATCH 1/3] mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
Date: Sun, 13 Dec 2026 12:05:56 +0800
Message-ID: <20261213040601.93822-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213040601.93822-1-songmuchun@bytedance.com>
References: <20261213040601.93822-1-songmuchun@bytedance.com>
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


