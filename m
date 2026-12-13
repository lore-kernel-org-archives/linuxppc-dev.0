Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5A2606A336
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 08:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PD7ZvrIW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnHDr2jvyz2ySS;
	Sun, 13 Dec 2026 19:54:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797152076;
	cv=none; b=TsrDg5dyTdqKjf/cezCmQ5jEHN4CHZo4FnLe0S0nw9XHqfY7lZwJfk9G++JVTzTmOpak3vzndodJCQ79NdgvAeIip8LfAQuRX4qTK5RHg/i56bKiITMvjlRKNfXD5jA7+nHLDxOmuR4vMXnXUJPlXcdNYiydoSAGcLeTaWwu5guf5wwtxVGZ7OEbdBggqcfWoH7Wyy4XOoInUbd1vSIHFnt5IhR80NddoWEOcTam+lSfG2+KmrZof+utgnOwymHFKDnvJU50Nh3Mbr3z2geM5lG4dpD6QCVBGBzE8D+YDkp6W4PwP4ivnzqfp+/BOH7LrF7g4FoaW5fmNUFb6aETfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797152076; c=relaxed/relaxed;
	bh=O+gpeMHvWS+3H9WNQ/9atb6f8F0HFVk20SQnbUMxjFg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=mkJqtDYV5jOjFnlvM5MAHeYgoX1y4780hHAOKLH8dSRCu64vusKT/dphngOLbWoKqzNjRzgpvQUME3idyXLoTMDqjOC8aZPRUnnnepMb2JicNyi4PIRqY3FmdJxoLXgK+07y4Hs1WPyIkvcJR1mmGdLKXXgmZAgbGzLY0jdzAxlpqP5L46pZu9Lpz9vQmcpa5bx+ttJIbTIW+hc6sLYRT+REx/SzKEJv1rUGF/ndYzkW53u7rX+dA4rmqWduFYflVXYlEBUlyXb3o+tCfkY6VbIWnClJw2MegAFNZKuS84bVojaqCiq19RG8ISCPhNsAurA06EQ4pbyjoP9s0z1PHQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PD7ZvrIW; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52e; helo=mail-pg1-x52e.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=PD7ZvrIW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::52e; helo=mail-pg1-x52e.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52e.google.com (mail-pg1-x52e.google.com [IPv6:2607:f8b0:4864:20::52e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnHDq4dBFz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 19:54:35 +1100 (AEDT)
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-ce150734d53so1171712a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 00:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152073; x=1797756873; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+gpeMHvWS+3H9WNQ/9atb6f8F0HFVk20SQnbUMxjFg=;
        b=PD7ZvrIWPKRYRFA3eKTPYo2DE2vGDmDZvvgspMVShTJaJ+E22lSPjXbnxNxff8rGCk
         hO2w1/XIWMKaUquQ53M5wD+JVgd9Ofe7woeTvYstNQ1RkqmGL3awmW1yPd7C433D5IUa
         rUQDH3iAeLv6fAUC2mOz5+Xn3WW5wscN/g7V5SmfcUmiNM4/xyGQqAKnquC8Hm0JNsNe
         lEZKtA5jJqn+jr7v4KTQEHM6r6Uqle/GRFs0xiL38V9auTaU8t5aefihBsDcziuVzRy4
         ZT+uEwT/2kAAjJZLt8NO1TpIryzbObvd4NIJRnSqmtGrEaEa9qyfJ7KjUbxeiIvdngLF
         F2Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152073; x=1797756873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+gpeMHvWS+3H9WNQ/9atb6f8F0HFVk20SQnbUMxjFg=;
        b=DN5vBFu1yvyt9NXIQyhj/S9iWiHQSom9epKBfxo67j3Bbibd6g9EmBvHvpFbce5UOz
         L+6JkFkvNVsEDEehDPVt2RYTmsA5VaIrClItktmkIHpNKrPghf2lgTqUTbc5eoILhM9d
         +V4EUg72PrYUMQol2pFzzyxWWktXyJrMZ/FPt4IcibIdHppPuUEDGI/yqWlXLaqD15Or
         JXUTVgaO0wDp8Ui45MiTbWabV/Db/1KUBpcgJaojsarXOsW37TSXB4hQlNPCmElB/fa5
         le7pMgRqEHV5/uV1K11TSod2CW1JnE3upUiSs8G9X/vwwljrt242qZ0jQsSsj0UQgJO/
         YrZQ==
X-Forwarded-Encrypted: i=1; AL+hErEscBZMeHxSKQ3+Zo0t2IN6n67t6MhMaloiKpVb9pYzzEfdgeDyZcfyNU0dQXppcT5KtdCxq9ANh56w+yM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9R7wRxK3fPLyVlcvroqU2iu3MxtgM0uh3ASJ5GDe8oV2Tj9dP5
	r0NNfFvwZI+/SXQ5E7bTkyNA76wkkOz1HfMQjH+fWVH+a9+kEq1EKBXuKAC450BinfU=
X-Gm-Gg: AZFdTZd8TVhx00Rge5JuajNGWhuV6vbw9JJzR+DQNiDvBpkn5r29ApGDeUGi4RH5V5a
	J4a904GpCN+GQKlgiq0Cr7v7vxdEpjrImr1/jydQhfFyX2GzihHdoLxqwQxQzyBKS26j81EUTu3
	q/20A8e5KG90260wKyXvdu6DV33IuTrG2UpTLMt8C/0KQv2mgZi55QM+GCpTE9Vv9tJ60UlrO8c
	yI4rwTQFTVcDIsVgwTw5p5E8f4cif3u74PUJs79uPkesxwRTj3yr98yXAfwfUcLjvqRKL6PABME
	oBj8Qvwd8fjI97eAKMDYiaeb2zZuBFzIm+wtb1cUtusRlcXgEjggUcR34PvdGjjqVHgvMNJqd97
	73FOFD9pp+A8/l6NaLAATL51UPumiNhmZmH2EZv0q+YoRs6JG25J6g9ZvMtOPjXhaR12yg98+/k
	Tz+Q54G6EjCfqNhHm409jrznukeGPrwpt30SaRS68BGfNYKrvNcLIbBSP/jvVwLIWtCvBqrmCRf
	AQ5q7eea0urV3jnHg3Zc55BpkarxKdktwUjn0T6lqpgokOu6YkU1yCrtLRjbZXduwJqK++LVJDL
	d9w6GWtv8TQGPTG0rXxNuLBIs6J+TWc9TprJEHu9L85JDdk5AhaqS/skVLma
X-Received: by 2002:a05:6a21:328a:b0:424:ab04:7c64 with SMTP id adf61e73a8af0-424ab047d3bmr322559637.5.1797152073157;
        Sun, 13 Dec 2026 00:54:33 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:32 -0800 (PST)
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
Subject: [PATCH v2 2/3] Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
Date: Sun, 13 Dec 2026 16:54:00 +0800
Message-ID: <20261213085404.18807-3-songmuchun@bytedance.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC now uses the generic vmemmap optimization interface, so its
architecture-specific document is redundant. Remove it.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v2:
- Drop the stale powerpc/vmemmap_dedup entry from
  Documentation/.renames.txt (suggested by Sashiko)
---
 Documentation/.renames.txt                   |  1 -
 Documentation/arch/powerpc/index.rst         |  1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst | 47 --------------------
 Documentation/mm/vmemmap_dedup.rst           |  1 -
 4 files changed, 50 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst

diff --git a/Documentation/.renames.txt b/Documentation/.renames.txt
index aa7e5aa4a81b..d729cea34a70 100644
--- a/Documentation/.renames.txt
+++ b/Documentation/.renames.txt
@@ -901,7 +901,6 @@ powerpc/transactional_memory arch/powerpc/transactional_memory
 powerpc/ultravisor arch/powerpc/ultravisor
 powerpc/vas-api arch/powerpc/vas-api
 powerpc/vcpudispatch_stats arch/powerpc/vcpudispatch_stats
-powerpc/vmemmap_dedup arch/powerpc/vmemmap_dedup
 process/clang-format dev-tools/clang-format
 process/magic-number staging/magic-number
 process/unaligned-memory-access core-api/unaligned-memory-access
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


