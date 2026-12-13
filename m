Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4713606A327
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 04:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jX6wcs5i
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn8rn6d4Jz3bY7;
	Sun, 13 Dec 2026 15:06:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1030"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797134809;
	cv=none; b=HDehHu/AFy5QUXy4Fr5GNc4/ar9/ZxclRmxHi2N4uTbjHPE1/sXADynnDpiHD1tfH5RqL8M/7n4bmrzyTc6ZEzcBdCTA8emsbVXSompTaJDaOShv299grT/oPZstmHavIIJL/t5j7lvGbWVHy8BknU8OaV1r/xJ7Vhg4QRPwcPvGQ0vGpgCgPBjQdSxmhhqyEgpAc9MiqKncMMHbNaO3qIOn9RCAh0vo4xKyxNwc9DTPNyDN5hVd9IYkReaFe29JbGw4E2XXF7is2svU9GmnXjJhtTihiX4+Teu31vcORj1RwDOT3T5uibGdeG/suyjnY8OyGpnrDcs77VEjy+k2JA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797134809; c=relaxed/relaxed;
	bh=bKh9/Q1fIUNq6hudfLSJ+Be7m3UStKnPs+CYMxrTxf8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=lRsZOGykbPwLNxzkUqbTeG+Z7taM/Tj8kie79+KrkTZHYI7Q9G3alE1ML2gJCJK5SEwY5D3hzDf1363AI1ks/ZRVU/sV6P/5FVOCvZVJd72XJSfVnm8sd0W+UdQVAtHb66xkWwNQIyAaA0SF+TFejW13iM6zP8bqniJhJyCO0R3/FfjG2lwT1CuTn08O2jfefjDp6YiE8FRjkyMA74WLDq2ePh+pOynwgWd89uO46LSDwnPbZ3XWeUAGemz3rQF2PmJUyEyx7k8odXP/wz6FeU7QhTtooUKqjS9PltP0LvuUSHLduLpMEuQjiRJmC56pQZvPyhNxDwpnu+vIQaTQ9Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jX6wcs5i; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jX6wcs5i;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com [IPv6:2607:f8b0:4864:20::1030])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn8rn20Bxz2y06
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 15:06:49 +1100 (AEDT)
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so1008524a91.2
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 20:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134807; x=1797739607; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKh9/Q1fIUNq6hudfLSJ+Be7m3UStKnPs+CYMxrTxf8=;
        b=jX6wcs5i4QkBld0VT3da+mXnfXAU8/2dvuXkLpej5QY+r0jnbe1HtdrCCTYN2zS8wq
         0eaS0hEKmaExsQdtTzOFsPYDHYhqTEXxBPoqOxGDBClTyMWKeFRDa+Hr3Dw2K2XOXklu
         kGwc+foGcrssKak5C8i4E2WTsJPJ1V5J4kf6lUxRldIMFivdplbjwnbXHwFdM6Xv0+BX
         a/0PIpnLFr/f5Cgox6RVET2A1fNBFaH8cqHaM9IQifVu9HjDQkvP9HbETBV1okeDVoux
         j+leTVXvBbeWBANa7uvUkY+yxgxB1YcpGEJsNLtwFYQkFcEu095k4CXdwZFbiy69HS7B
         GU2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134807; x=1797739607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKh9/Q1fIUNq6hudfLSJ+Be7m3UStKnPs+CYMxrTxf8=;
        b=syRXy4TPeY7ij9qOS9SpINNU9fh0DcCUdCVKLTZ5zd05IBWaV36ko9JToBZr1TBpCF
         TRFu0kxwm93vNOox3jSyMnAsY67VbBXtdcqcsKseJOCjoN44vLA+2CQp/DNEUvPqec7f
         8sX4KCqAZXwDarnzZLJ38eCUzy91BfZHr4ba+/5FDWJxisLbMyclzaUlr7ZyXDr66cuU
         bK33EO5oCv+/G2Ev4MvAZaO9L1ph8zf69YDZsqj8+JVxKMrm306VfMwbH6495QsWm0zP
         ZFYOJ4Z0FnJKcH7Yl4pu3UylyT5oVIxhsAgsZrRyJ2ycbT8N5QE7HTaunyI3sLXInuZX
         UiKw==
X-Forwarded-Encrypted: i=1; AL+hErFE63yvoblGivVgdvVUbQHmpThdbDa18+t+41rayE2GciJwVX92v3RRGz7p7zbLQ+Oi1JIZNpLjKYYvtuQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE6eg8CraMz2NGNb8z5yK8XmrXXab6E1Y/6WL/9xpzOYodkurP3
	4nBlots733AVCfi8huUsw6k08gkY3fraOoaLSEnUAKQ8Bqt/YdT1XqdGXo0kxeSINF0=
X-Gm-Gg: AZFdTZd4k4uiVFxg+XzVJSZ7Ik8qRj5nvmOaqtdAezw/ccuFm5Q4qBaxPoOfbhrWpvU
	Jfj+28FrHkR4B5kj8HCUh0GUv1+ZqRnDAoFKe2NrMnvesL/VNxn9hpYDvAhzFCb/rH+mV3PTl/T
	Upppvaf+xDZjiuXXWflAxPzLs2YKtxKQtISxN/JoY3cUs21o51tr4iJnvL99qnnhoHohbq3PujP
	zp50zxHQ+UYsWez3idEV6pljVH2isQlgDpD+yW27B6BbXLnJcx8EHwLPG3QYyedV2YzYav0zsmD
	GBX6d6J1tgnyZZP2LP7aXeGUZqonZjfMl5CrONJ3JsbA/b5s5D12EDW0dBtCQyFSJ2cbi7fJLeJ
	eZ2UwXTSZYUGDLVr30YJ49eUGvRqBAeeGPd7JwLsBfp6QBvS/+iPdLwt1PI4pJEI6RvwkTNamEM
	Wh30YPdcjoxX+U1p2pqN8aA13gphs1kqYsjbiElxXNNLc+uDnTSTZRL8YB3fRKXynsIdaO1A8hh
	i4JOFbeevo+pPrQDEYbRA3FJC8+yMO7sLv7SFfjVQRklw1s539QAZUz//Jd6tai7yHDYdR4IlBo
	CdQ4ZWODyjpknuBi5asJYXTufqzLgO4tynhgSzIakjzMXmYBq0qBz7uFXvn1
X-Received: by 2002:a17:90b:4f81:b0:3b8:4e7c:ad7c with SMTP id 98e67ed59e1d1-3b8e9fd50c7mr1503833a91.33.1797134806789;
        Sat, 12 Dec 2026 20:06:46 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:46 -0800 (PST)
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
Subject: [PATCH 2/3] Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
Date: Sun, 13 Dec 2026 12:05:57 +0800
Message-ID: <20261213040601.93822-3-songmuchun@bytedance.com>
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

PowerPC now uses the generic vmemmap optimization interface, so its
architecture-specific document is redundant. Remove it.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 Documentation/arch/powerpc/index.rst         |  1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst | 47 --------------------
 Documentation/mm/vmemmap_dedup.rst           |  1 -
 3 files changed, 49 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst

diff --git a/Documentation/arch/powerpc/index.rst b/Documentation/arch/powerpc/index.rst
index 40419bea8e10..4dcf6b0f218c 100644
--- a/Documentation/arch/powerpc/index.rst
+++ b/Documentation/arch/powerpc/index.rst
@@ -36,7 +36,6 @@ powerpc
     ultravisor
     vas-api
     vcpudispatch_stats
-    vmemmap_dedup
     vpa-dtl
 
     features
diff --git a/Documentation/arch/powerpc/vmemmap_dedup.rst b/Documentation/arch/powerpc/vmemmap_dedup.rst
deleted file mode 100644
index 8286acbca9bc..000000000000
--- a/Documentation/arch/powerpc/vmemmap_dedup.rst
+++ /dev/null
@@ -1,47 +0,0 @@
-.. SPDX-License-Identifier: GPL-2.0
-
-==========
-Device DAX
-==========
-
-The device-dax interface uses the tail deduplication technique explained in
-Documentation/mm/vmemmap_dedup.rst
-
-On powerpc, vmemmap deduplication is only used with radix MMU translation. Also
-with a 64K page size, only the devdax namespace with 1G alignment uses vmemmap
-deduplication.
-
-With 2M PMD level mapping, we require 32 struct pages and a single 64K vmemmap
-page can contain 1024 struct pages (64K/sizeof(struct page)). Hence there is no
-vmemmap deduplication possible.
-
-With 1G PUD level mapping, we require 16384 struct pages and a single 64K
-vmemmap page can contain 1024 struct pages (64K/sizeof(struct page)). Hence we
-require 16 64K pages in vmemmap to map the struct page for 1G PUD level mapping.
-
-With 4K page size, 2M PMD level mapping requires 512 struct pages and a single
-4K vmemmap page contains 64 struct pages(4K/sizeof(struct page)). Hence we
-require 8 4K pages in vmemmap to map the struct page for 2M pmd level mapping.
-
-Here's how things look on device-dax after vmemmap-optimized sections are
-populated. ``N`` is the number of vmemmap pages required by the DAX mapping
-above::
-
-  Device DAX                  vmemmap pages (N pages)         backing page frames
- +-----------+ ---virt_to_page---> +-----------+   mapping to   +-------------+
- |           |                     |     0     | -------------> |      0      |
- |           |                     +-----------+                +-------------+
- |           |                     |     1     | ------+
- |           |                     +-----------+       |
- |           |                     |     2     | ------+
- |           |                     +-----------+       |
- |           |                     |     .     | ------+        +-------------+
- |  PMD/PUD  |                     +-----------+       |        | A single,   |
- |   level   |                     |     .     | ------+------> | per-zone    |
- |  mapping  |                     +-----------+       |        | shared tail |
- |           |                     |   N - 1   | ------+        | page        |
- |           |                     +-----------+                +-------------+
- |           |
- |           |
- |           |
- +-----------+
diff --git a/Documentation/mm/vmemmap_dedup.rst b/Documentation/mm/vmemmap_dedup.rst
index 2e0e12b2f442..55af722b3607 100644
--- a/Documentation/mm/vmemmap_dedup.rst
+++ b/Documentation/mm/vmemmap_dedup.rst
@@ -194,7 +194,6 @@ the device (altmap).
 
 The following page sizes are supported in DAX: PAGE_SIZE (4K on x86_64),
 PMD_SIZE (2M on x86_64) and PUD_SIZE (1G on x86_64).
-For powerpc equivalent details see Documentation/arch/powerpc/vmemmap_dedup.rst
 
 The differences with HugeTLB are relatively minor.
 
-- 
2.54.0


