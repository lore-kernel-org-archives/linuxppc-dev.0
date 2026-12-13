Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8783A606A327
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 08:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ji3Fvco2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnHDz21Dvz30P3;
	Sun, 13 Dec 2026 19:54:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::530"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797152083;
	cv=none; b=EulQ9idkR4m9niA63FSSgf/8pcCs/QK13p8eILNtKA//qphnUMXJ5xcGx4fPV+yANdSGbluq89c8nY+f++iX2gUPnwP0XuEo9BCMZbZpGzLit0PTt1RiUZujDC+jaW2dkP/wZO2J7NLCEvH8J12cv9cg0c0j/PNZku5coiQXCYgEehstLvODJ6ZhtFYPpqSZKxxVsLKMI+Yr1kRictW4ZR+oRD+6V9w1Dj32ksmGnBJFAJQyuT47AqcMN8lisKpGo3KO/fprtali46IlCGMTlyttv2cyHPjzljy6Lp4/T6tbshUm8P4U+DHDjIDBe0oTphfsXh6/KMkI0oN4n6JfbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797152083; c=relaxed/relaxed;
	bh=IXCof6ruPvbVfYp/pd51I/zEvSG/JMSS31Wpi6QfcXM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=SlLaGVrGoJTJph76C5j9RHPHwuPMc8kT5SCJjnguy7gOIGBo4KKnhA0Du/f9Ov7irjUrQ8LsMrpjz5yMHjDXjDq61bM5TetdXrHgUV7LZ0o5zOx+EzXBVz5GcMZCwlCSdqv1oIqGewLgBulqZjYPLQgMYc7iTmomOGhA0C8OxhBs4VlgFyEmnFhzgLLY5fmjH73D/Nxtts8Hd2tfQN3Pi2Nsp4QSIUwkCeCNtgG2CYDdt8qyS/6hXSg7OP1Vc92aXEpoRTjzprnth+2f0QtZXdZXhsM9pef81JT2APocJufR/ZVe+oAWORfCsZFZrHTWNTgg5i8T8aL93bsMFwT+QA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ji3Fvco2; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ji3Fvco2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x530.google.com (mail-pg1-x530.google.com [IPv6:2607:f8b0:4864:20::530])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnHDx4DKfz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 19:54:41 +1100 (AEDT)
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1082015a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 00:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152079; x=1797756879; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IXCof6ruPvbVfYp/pd51I/zEvSG/JMSS31Wpi6QfcXM=;
        b=ji3Fvco2dHalJalsED9dA2uIRRK3MW0glc6a7qH+8KMntq5P46z6FBTzL7Sk01/574
         CFEiup2Idl8Jpu2LXZmrTV61H4BD9mpYABkFlLVvvayk1IxRk2YELKQnN/yntLrC7M5p
         OUa3k3gL7xwQ9XVfEbVPz7/eq8GtDdBbWfbcRq726bwgoVw8A82gtlmVaqYm7bw/F6ZA
         uCjheGDi2lGv5V1e/sX5sJ/o8Ac5YxlV18VThPqnhQ45z1vHleMWEW6o/jE8g2ICPn8L
         6TJVFM1EhbPOT93bf8e4gvlHowofrCWXNz90MXN6d1zZYnAhKp8WDl7LPtc6hRkqQohx
         rzKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152079; x=1797756879;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IXCof6ruPvbVfYp/pd51I/zEvSG/JMSS31Wpi6QfcXM=;
        b=Ar8MwiiD3VkqU0FGf9Wt1Dl2yn4WS474oFY065sJzcp7CVuXVP6KoN/n+BEBzsV9kc
         onSVaOIoL0mCILqJ93+Qp457fTZLrxqVBB5TIuEc53q+8z7FRxX2m06VZWxfuXUrLGuf
         fMV4724XUCuW2n+ccdT2wEwaV4qsCbDf7N3eTHXPLZ6apLo51ndkqPCnRlsVQEoTZP5A
         ezOCCFvbcWuHglkwtG8TbBGC+SMQdlwYdxa4r1Ogh8dosRU47HA62a2ZjedVo8hICJko
         EAcYeQWg0garLkhN+qFIE/SqBPV4GBLCJMEuHec1HxmU+TTYvkhrli+0S6qjkFlUmH0m
         1Cqg==
X-Forwarded-Encrypted: i=1; AL+hErGpRLE37/WxoUsc9zKsQ1MPust+mSigyQmtmjFjfaLeQja18QBbffPNHgMSlqmjrdCCJ0HujR+id+9sJUs=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/L68+sGhWx6whx5qg0SOfEoCoRbnQzzHVoHZV1g0oZxWF/u+Mn
	axF34CmY4HY2vlkYsET/X3rN/x4f+hWKn6UCs2BvMbKuY3jO52+/CBEhbG7jn1fGeHQ3pUn8eBj
	4tdop
X-Gm-Gg: AZFdTZcgPbFpMPndR2P6AVXh1XLr3fW3qHFXfhp8R8SoOQUpczsyYNgiP/HhNqi//ox
	0x+EgjuZ3YQKQwTY3pwPhTjD7MpYTN3bHNDAIv6uWnW/vuRb7j1t5xrjRC5Em+e23INq5PUJ3Mi
	nWZ4GxGsGlFwQLBLsTExOWbVuwpA6t9uZulo882XeeD8j8btGa3EABHSMFrrQrY9ZCOZKZku5tB
	7oH1oMl5ojVhk7tmxPpmzsNrcNYMVaxdtPCZSuG1nUZBo6ADJzGAuG/BXM7oxT2FPnr+jjNo5wO
	Bi+ba8jyX7PoSoMoBosZ3oZJDZOusG9hO1fmDcjm4c5BHzhidrT78eW2vVcG+NHDVi14tQN9QMV
	FaHLzy9WTkR00+wEuG86n9cadt5Q/QTVVXkyZkdTwoRHoUvbIcQsLw1b4lowB/9Hqq4IXUwt3/O
	dv21y5Xbbvo1PQssB+vUO8MWrX8sKWGe3lln81TLmR4W3Je7pLdfZ+8yvomJEQhbYXVvQc/ZqNn
	2QU+zLljOyEbCQwCzUQgo8S2OIXTYg/Tuj0awJCijb/qre0QVgsjC1rru9wLVxlJ9/up6AoX/8X
	5uhVrHJU5Rv5C0qw9LtzNMDgzzCmlZvjmggLOraP+QAEgtzMJQK996LTl77V
X-Received: by 2002:a05:6a21:9198:b0:41e:a0c0:1235 with SMTP id adf61e73a8af0-42341a26191mr2332136637.49.1797152078991;
        Sun, 13 Dec 2026 00:54:38 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:38 -0800 (PST)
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
Subject: [PATCH v2 3/3] Documentation/mm: generalize vmemmap optimization documentation
Date: Sun, 13 Dec 2026 16:54:01 +0800
Message-ID: <20261213085404.18807-4-songmuchun@bytedance.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hugepage Vmemmap Optimization (HVO) is no longer specific to HugeTLB. The
same shared-vmemmap scheme is also used by device DAX for ZONE_DEVICE
memory, and the implementation now provides two interfaces: section-based
and folio-based. Documentation/mm/vmemmap_dedup.rst still describes the
optimization from the HugeTLB point of view and does not cover this common
framework.

Replace it with Documentation/mm/vmemmap-optimization.rst. The new
document covers the shared vmemmap layout, the optimization threshold,
the restore path, both interfaces and their locking and TLB-flush rules,
and the architecture and hardware requirements for enabling HVO. The
interfaces and helpers are also documented with kernel-doc comments
included through a reference section.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v2:
- Rewrite the locking and deferred TLB flush rules for pteify,
  optimize, and restore separately (suggested by Sashiko)
- Drop the stale vm/vmemmap_dedup entry from Documentation/.renames.txt
- Introduce the vmemmap concept in the introduction, add a reference to
  memory-model.rst, and state that the optimization only applies to the
  sparse vmemmap
- Add kernel-doc comments and a reference section for the vmemmap
  optimization interfaces
---
 Documentation/.renames.txt                |   1 -
 Documentation/mm/index.rst                |   2 +-
 Documentation/mm/vmemmap-optimization.rst | 268 ++++++++++++++++++++++
 Documentation/mm/vmemmap_dedup.rst        | 207 -----------------
 MAINTAINERS                               |   2 +-
 include/linux/vmemmap-optimization.h      |  33 ++-
 mm/hugetlb_vmemmap.c                      |   2 +-
 mm/vmemmap-optimization.c                 |  22 +-
 8 files changed, 322 insertions(+), 215 deletions(-)
 create mode 100644 Documentation/mm/vmemmap-optimization.rst
 delete mode 100644 Documentation/mm/vmemmap_dedup.rst

diff --git a/Documentation/.renames.txt b/Documentation/.renames.txt
index d729cea34a70..b01800f61a1a 100644
--- a/Documentation/.renames.txt
+++ b/Documentation/.renames.txt
@@ -1126,7 +1126,6 @@ vm/unevictable-lru mm/unevictable-lru
 vm/userfaultfd admin-guide/mm/userfaultfd
 vm/vmalloc mm/vmalloc
 vm/vmalloced-kernel-stacks mm/vmalloced-kernel-stacks
-vm/vmemmap_dedup mm/vmemmap_dedup
 vm/zsmalloc mm/zsmalloc
 vm/zswap admin-guide/mm/zswap
 watch_queue core-api/watch_queue
diff --git a/Documentation/mm/index.rst b/Documentation/mm/index.rst
index e9ae5cd82163..211fcdcbef6e 100644
--- a/Documentation/mm/index.rst
+++ b/Documentation/mm/index.rst
@@ -76,5 +76,5 @@ documentation, or deleted if it has served its purpose.
    transhuge
    unevictable-lru
    vmalloced-kernel-stacks
-   vmemmap_dedup
+   vmemmap-optimization
    zsmalloc
diff --git a/Documentation/mm/vmemmap-optimization.rst b/Documentation/mm/vmemmap-optimization.rst
new file mode 100644
index 000000000000..9c84412804b7
--- /dev/null
+++ b/Documentation/mm/vmemmap-optimization.rst
@@ -0,0 +1,268 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================
+Vmemmap optimization
+====================
+
+The ``struct page`` structures are used to describe physical base page frames.
+By default, there is a one-to-one mapping from a page frame to its corresponding
+``struct page``. See Documentation/mm/memory-model.rst for how the memory
+models define this mapping.
+
+When the sparse vmemmap (``CONFIG_SPARSEMEM_VMEMMAP``) is used, the ``struct
+page`` structures are arranged in a virtually contiguous array indexed by the
+page frame number; this array is the vmemmap. Vmemmap optimization reduces the
+memory used by this array: when several ``struct page`` structures describe
+pages whose metadata is identical, the corresponding vmemmap entries can share
+a single backing page instead of keeping a private copy for each of them. It
+only applies to the sparse vmemmap, because it works by remapping the physical
+pages backing the virtual array.
+
+This document describes the common vmemmap optimization framework. It currently
+covers hugepage vmemmap optimization (HVO), the only implemented optimization
+family.
+
+Hugepage Vmemmap Optimization (HVO)
+===================================
+
+When huge pages, or large compound pages, are used, they consist of multiple
+base-page-sized pages. For each base page, there is a corresponding
+``struct page``. However, only a few ``struct page`` structures contain unique
+information about the huge page.
+
+For the remaining tail ``struct page`` structures, the information that must be
+preserved is limited to fields such as ``->compound_info`` and ``->flags``. The
+former identifies the head page, while the latter carries information such as
+the zone/node. For huge pages of the same order in the same zone, these tail
+``struct page`` structures can be initialized identically.
+
+To save memory, HVO remaps redundant tail vmemmap entries for huge pages to a
+shared backing page. This optimization is referred to as Hugepage Vmemmap
+Optimization (HVO).
+
+HVO does not change the layout or contents of the huge page itself. It only
+changes the physical pages backing the vmemmap area that describes the huge
+page. The virtual addresses of the tail ``struct page`` objects still exist,
+but they are backed by a shared page.
+
+The optimization is only applied when the size of ``struct page`` is a power of
+two. In this case, ``compound_head()`` can derive the head page from a tail page
+using ``->compound_info`` and the tail page address. This allows us to remap the
+tail pages of the vmemmap to a shared page.
+
+The first vmemmap page of an optimized huge page stays private and writable.
+It contains the ``struct page`` structures that hold the unique information
+about the huge page. The remaining vmemmap pages describe tail pages only and
+can be replaced by the shared page.
+
+The shared page is mapped writable by the runtime remapping path. A lockless
+get of a page reference can read a non-zero refcount before the remap and
+attempt its atomic update after it. The refcount of a tail page is zero, so the
+update fails without changing the page. Nothing else may write to the shared
+page: it is shared by all huge pages of the same size in the zone, and a stray
+write would corrupt all of them.
+
+Mappings created by the section-based interface are read-only, to catch
+illegal writes. For pages optimized at boot, nothing can do a lockless get on
+them before they are handed to the huge page allocator.
+
+Before optimization
+-------------------
+
+Let's take a system with a 2 MB huge page, a base page size of 4 KB, and a
+64-byte ``struct page`` as an example. The 512 ``struct page`` structures for
+the huge page occupy eight base pages of vmemmap. In the diagrams below, pages
+0 to 7 in the vmemmap column are the base pages backing the vmemmap area, not
+the base pages that form the huge page. Here is how things look before
+optimization::
+
+ 2 MB huge page                 vmemmap pages (8 pages)      backing pages (8 pages)
+ +-----------+ ---virt_to_page---> +-----------+   mapping to   +-----------+
+ |           |                     |     0     | -------------> |     0     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     1     | -------------> |     1     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     2     | -------------> |     2     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     3     | -------------> |     3     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     4     | -------------> |     4     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     5     | -------------> |     5     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     6     | -------------> |     6     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     7     | -------------> |     7     |
+ |           |                     +-----------+                +-----------+
+ |           |
+ |           |
+ |           |
+ +-----------+
+
+After optimization
+------------------
+
+We remap the tail pages (page 1 to page 7) of the vmemmap to a shared page for
+that zone and huge page order.
+
+Here is how things look after remapping::
+
+ 2 MB huge page                 vmemmap pages (8 pages)      private backing page
+ +-----------+ ---virt_to_page---> +-----------+   mapping to   +-----------+
+ |           |                     |     0     | -------------> |     0     |
+ |           |                     +-----------+       RW       +-----------+
+ |           |                     |     1     | ------┐
+ |           |                     +-----------+       |
+ |           |                     |     2     | ------┼
+ |           |                     +-----------+       |
+ |           |                     |     3     | ------┼        +----------------------+
+ |           |                     +-----------+       |  RO    | A single page shared |
+ |           |                     |     4     | ------┼------> | by same-zone huge    |
+ |           |                     +-----------+       |        | pages of the same    |
+ |           |                     |     5     | ------┼        | order.               |
+ |           |                     +-----------+       |        +----------------------+
+ |           |                     |     6     | ------┼
+ |           |                     +-----------+       |
+ |           |                     |     7     | ------┘
+ |           |                     +-----------+
+ |           |
+ |           |
+ |           |
+ +-----------+
+
+The diagram shows a section-based mapping, where the shared page is read-only.
+The runtime remapping path maps the shared page writable instead, as described
+above.
+
+Optimization threshold
+----------------------
+
+HVO must keep one vmemmap page private and writable for each optimized huge
+page. A huge page is therefore potentially optimizable only when its ``struct
+page`` array occupies at least two base pages of vmemmap space. If the whole
+array fits in one vmemmap page, there is no extra vmemmap page that HVO can
+remap. The kernel expresses this threshold as
+``VMEMMAP_OPTIMIZATION_MIN_ORDER``.
+
+The threshold depends on the base page size and ``struct page`` size. In the
+4 KB base-page and 64-byte ``struct page`` example above, one vmemmap page
+contains 64 ``struct page`` structures and describes 64 base pages, or 256 KB
+of memory. The first size at which HVO can remap any vmemmap backing page is
+therefore 128 base pages, or 512 KB, because the corresponding ``struct page``
+array occupies two 4 KB vmemmap pages.
+
+For huge pages above this threshold, the memory saved is roughly the number of
+vmemmap pages used by the ``struct page`` array minus the one private page. In
+the 2 MB example above, the 512 ``struct page`` structures occupy eight 4 KB
+vmemmap pages, so HVO can remap seven vmemmap backing pages to the shared page.
+
+Whether such a huge page is actually optimized also depends on kernel
+configuration, architecture support, runtime enablement, and whether the
+vmemmap backing pages can be safely remapped.
+
+Restoring vmemmap
+-----------------
+
+When an HVO-optimized huge page is returned to the buddy allocator, the full
+vmemmap coverage has to be restored because the individual base pages may later
+be used independently. This restoration requires allocating vmemmap backing
+pages again, so HVO trades memory savings for additional work on some huge page
+allocation and free paths.
+
+HVO interfaces
+--------------
+
+HVO has two interfaces. They differ in when the vmemmap is remapped: while the
+vmemmap is being populated, or at runtime on an existing folio. Both interfaces
+establish the state reported by ``folio_test_vmemmap_optimized()``.
+
+Section-based vmemmap optimization
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Section-based optimization decides whether a memory section is optimizable
+before its vmemmap is populated. The compound page order is recorded in
+``struct mem_section`` (``compound_page_order``) and set with
+``section_set_compound_order_range()``.
+
+Subsequent vmemmap population then maps the optimizable tail entries to the
+per-zone shared page, so no private metadata is allocated for them.
+
+Folio-based vmemmap optimization
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Folio-based optimization remaps the vmemmap of an existing folio at runtime.
+
+* ``vmemmap_optimize_folio()`` remaps the tail vmemmap entries of a folio to
+  the shared page and returns the displaced backing pages to the caller for
+  freeing.
+* ``vmemmap_free_page_list()`` frees the vmemmap backing pages returned by
+  ``vmemmap_optimize_folio()``.
+* ``vmemmap_restore_folio()`` allocates private backing pages and remaps the
+  shared tail entries back.
+* ``vmemmap_pteify_folio()`` converts PMD mappings covering the folio's vmemmap
+  into PTE mappings before a remap.
+
+Remap operations are serialized with ``vmemmap_remap_rwsem``. The locking
+and deferred TLB flush rules differ between the interfaces:
+
+* ``vmemmap_pteify_folio()`` requires the write lock. With
+  ``VMEMMAP_DEFER_TLB_FLUSH``, the caller must flush the TLB after all
+  pteify operations are complete and before any remapping starts, while
+  still holding the write lock.
+
+* ``vmemmap_optimize_folio()`` requires the lock to be held, either for
+  read or write. With ``VMEMMAP_DEFER_TLB_FLUSH``, the lock must remain
+  held until the TLB is flushed after the last optimize operation.
+
+* ``vmemmap_restore_folio()`` takes the lock internally for read. With
+  ``VMEMMAP_DEFER_TLB_FLUSH``, the caller must flush the TLB after all
+  restore operations are complete, without holding the lock.
+
+Code outside the vmemmap optimization code that modifies the ``struct page``
+contents of a frozen folio with a zero refcount must serialize with these remaps
+as well. It must hold ``vmemmap_remap_rwsem`` for write, for example with
+``guard(vmemmap_remap)()``. ``vmemmap_optimize_folio()`` copies the vmemmap
+page containing the head ``struct page`` of a folio whose refcount is zero, so
+an unsynchronized write could be lost.
+
+Architecture support
+--------------------
+
+An architecture enables HVO by:
+
+* Using the ``SPARSEMEM_VMEMMAP`` memory model. HVO requires the virtually
+  mapped memmap because it remaps vmemmap pages.
+* Selecting ``ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP`` to enable HVO for HugeTLB,
+  and/or ``ARCH_WANT_OPTIMIZE_DAX_VMEMMAP`` to enable it for ZONE_DEVICE
+  memory. These opt-ins enable ``CONFIG_VMEMMAP_OPTIMIZATION``, which provides
+  the generic vmemmap remapping code.
+* Implementing ``vmemmap_populate()`` on top of the generic
+  ``vmemmap_populate_basepages()`` and ``vmemmap_populate_hugepages()``
+  helpers.
+* Calling ``section_vmemmap_optimization_disable()`` from a custom
+  ``vmemmap_populate()`` path that cannot populate optimizable sections.
+* Placing the vmemmap base so that ``pfn_to_page(0)`` is aligned to
+  ``MAX_FOLIO_VMEMMAP_ALIGN``. Architectures that choose the vmemmap virtual
+  address themselves can use ``MAX_FOLIO_VMEMMAP_ALIGN`` to align it.
+
+Section-based optimization has no special hardware requirement. It installs
+the vmemmap PTEs while the vmemmap is being populated, before the section is
+exposed to concurrent access.
+
+Folio-based optimization replaces a valid vmemmap page-table entry with another
+valid entry at runtime, while the vmemmap may be accessed concurrently. The
+hardware must allow such a direct replacement, including a changed output
+address, without a break-before-make sequence. Architectures that require a
+break-before-make sequence for such changes cannot use the folio-based interface,
+because the vmemmap cannot be made temporarily invalid while it is in use.
+
+Consequently, ``ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP`` requires the direct
+replacement capability, because HugeTLB uses the folio-based interface at
+runtime. ``ARCH_WANT_OPTIMIZE_DAX_VMEMMAP`` only uses the section-based
+interface and does not require it.
+
+Reference
+---------
+
+.. kernel-doc:: mm/vmemmap-optimization.c
+.. kernel-doc:: include/linux/vmemmap-optimization.h
diff --git a/Documentation/mm/vmemmap_dedup.rst b/Documentation/mm/vmemmap_dedup.rst
deleted file mode 100644
index 55af722b3607..000000000000
--- a/Documentation/mm/vmemmap_dedup.rst
+++ /dev/null
@@ -1,207 +0,0 @@
-.. SPDX-License-Identifier: GPL-2.0
-
-=========================================
-A vmemmap diet for HugeTLB and Device DAX
-=========================================
-
-HugeTLB
-=======
-
-This section is to explain how Hugepage Vmemmap Optimization (HVO) for HugeTLB
-works.
-
-The ``struct page`` structures are used to describe a physical page frame. By
-default, there is a one-to-one mapping from a page frame to its corresponding
-``struct page``.
-
-HugeTLB pages consist of multiple base page size pages and is supported by many
-architectures. See Documentation/admin-guide/mm/hugetlbpage.rst for more
-details. On the x86-64 architecture, HugeTLB pages of size 2MB and 1GB are
-currently supported. Since the base page size on x86 is 4KB, a 2MB HugeTLB page
-consists of 512 base pages and a 1GB HugeTLB page consists of 262144 base pages.
-For each base page, there is a corresponding ``struct page``.
-
-Within the HugeTLB subsystem, only the first 4 ``struct page`` are used to
-contain unique information about a HugeTLB page. ``__NR_USED_SUBPAGE`` provides
-this upper limit. The only 'useful' information in the remaining ``struct page``
-is the compound_info field, and this field is the same for all tail pages.
-
-By removing redundant ``struct page`` for HugeTLB pages, memory can be returned
-to the buddy allocator for other uses.
-
-Different architectures support different HugeTLB pages. For example, the
-following table is the HugeTLB page size supported by x86 and arm64
-architectures. Because arm64 supports 4k, 16k, and 64k base pages and
-supports contiguous entries, so it supports many kinds of sizes of HugeTLB
-page.
-
-+--------------+-----------+-----------------------------------------------+
-| Architecture | Page Size |                HugeTLB Page Size              |
-+--------------+-----------+-----------+-----------+-----------+-----------+
-|    x86-64    |    4KB    |    2MB    |    1GB    |           |           |
-+--------------+-----------+-----------+-----------+-----------+-----------+
-|              |    4KB    |   64KB    |    2MB    |    32MB   |    1GB    |
-|              +-----------+-----------+-----------+-----------+-----------+
-|    arm64     |   16KB    |    2MB    |   32MB    |     1GB   |           |
-|              +-----------+-----------+-----------+-----------+-----------+
-|              |   64KB    |    2MB    |  512MB    |    16GB   |           |
-+--------------+-----------+-----------+-----------+-----------+-----------+
-
-When the system boot up, every HugeTLB page has more than one ``struct page``
-structs which size is (unit: pages)::
-
-   struct_size = HugeTLB_Size / PAGE_SIZE * sizeof(struct page) / PAGE_SIZE
-
-Where HugeTLB_Size is the size of the HugeTLB page. We know that the size
-of the HugeTLB page is always n times PAGE_SIZE. So we can get the following
-relationship::
-
-   HugeTLB_Size = n * PAGE_SIZE
-
-Then::
-
-   struct_size = n * PAGE_SIZE / PAGE_SIZE * sizeof(struct page) / PAGE_SIZE
-               = n * sizeof(struct page) / PAGE_SIZE
-
-We can use huge mapping at the pud/pmd level for the HugeTLB page.
-
-For the HugeTLB page of the pmd level mapping, then::
-
-   struct_size = n * sizeof(struct page) / PAGE_SIZE
-               = PAGE_SIZE / sizeof(pte_t) * sizeof(struct page) / PAGE_SIZE
-               = sizeof(struct page) / sizeof(pte_t)
-               = 64 / 8
-               = 8 (pages)
-
-Where n is how many pte entries which one page can contains. So the value of
-n is (PAGE_SIZE / sizeof(pte_t)).
-
-This optimization only supports 64-bit system, so the value of sizeof(pte_t)
-is 8. And this optimization also applicable only when the size of ``struct page``
-is a power of two. In most cases, the size of ``struct page`` is 64 bytes (e.g.
-x86-64 and arm64). So if we use pmd level mapping for a HugeTLB page, the
-size of ``struct page`` structs of it is 8 page frames which size depends on the
-size of the base page.
-
-For the HugeTLB page of the pud level mapping, then::
-
-   struct_size = PAGE_SIZE / sizeof(pmd_t) * struct_size(pmd)
-               = PAGE_SIZE / 8 * 8 (pages)
-               = PAGE_SIZE (pages)
-
-Where the struct_size(pmd) is the size of the ``struct page`` structs of a
-HugeTLB page of the pmd level mapping.
-
-E.g.: A 2MB HugeTLB page on x86_64 consists in 8 page frames while 1GB
-HugeTLB page consists in 4096.
-
-Next, we take the pmd level mapping of the HugeTLB page as an example to
-show the internal implementation of this optimization. There are 8 pages
-``struct page`` structs associated with a HugeTLB page which is pmd mapped.
-
-Here is how things look before optimization::
-
-    HugeTLB                  struct pages(8 pages)         page frame(8 pages)
- +-----------+ ---virt_to_page---> +-----------+   mapping to   +-----------+
- |           |                     |     0     | -------------> |     0     |
- |           |                     +-----------+                +-----------+
- |           |                     |     1     | -------------> |     1     |
- |           |                     +-----------+                +-----------+
- |           |                     |     2     | -------------> |     2     |
- |           |                     +-----------+                +-----------+
- |           |                     |     3     | -------------> |     3     |
- |           |                     +-----------+                +-----------+
- |           |                     |     4     | -------------> |     4     |
- |    PMD    |                     +-----------+                +-----------+
- |   level   |                     |     5     | -------------> |     5     |
- |  mapping  |                     +-----------+                +-----------+
- |           |                     |     6     | -------------> |     6     |
- |           |                     +-----------+                +-----------+
- |           |                     |     7     | -------------> |     7     |
- |           |                     +-----------+                +-----------+
- |           |
- |           |
- |           |
- +-----------+
-
-The first page of ``struct page`` (page 0) associated with the HugeTLB page
-contains the 4 ``struct page`` necessary to describe the HugeTLB. The remaining
-pages of ``struct page`` (page 1 to page 7) are tail pages.
-
-The optimization is only applied when the size of the struct page is a power
-of 2. In this case, all tail pages of the same order are identical. See
-compound_head(). This allows us to remap the tail pages of the vmemmap to a
-shared page. The head page is also remapped to a new page. This allows the
-original vmemmap pages to be freed.
-
-The shared page is mapped writable. A lockless get of a page reference can
-read a non-zero refcount before the remap and attempt its atomic update
-after it. The refcount of a tail page is zero, so the update fails without
-changing the page. Nothing else may write to the shared page: it is shared
-by all HugeTLB pages of the same size in the zone, and a stray write would
-corrupt all of them.
-
-HugeTLB pages whose vmemmap is optimized when the memmap is first set up at
-boot keep a read-only mapping of the shared page. Nothing can do a lockless
-get on them before they are handed to HugeTLB.
-
-Here is how things look after remapping::
-
-    HugeTLB                  struct pages(8 pages)                 page frame (new)
- +-----------+ ---virt_to_page---> +-----------+   mapping to   +----------------+
- |           |                     |     0     | -------------> |       0        |
- |           |                     +-----------+                +----------------+
- |           |                     |     1     | ------┐
- |           |                     +-----------+       |
- |           |                     |     2     | ------┼        +----------------------------+
- |           |                     +-----------+       |        | A single, per-zone page    |
- |           |                     |     3     | ------┼------> | frame shared among all     |
- |           |                     +-----------+       |        | hugepages of the same size |
- |           |                     |     4     | ------┼        +----------------------------+
- |           |                     +-----------+       |
- |           |                     |     5     | ------┼
- |    PMD    |                     +-----------+       |
- |   level   |                     |     6     | ------┼
- |  mapping  |                     +-----------+       |
- |           |                     |     7     | ------┘
- |           |                     +-----------+
- |           |
- |           |
- |           |
- +-----------+
-
-When a HugeTLB is freed to the buddy system, we should allocate 7 pages for
-vmemmap pages and restore the previous mapping relationship.
-
-For the HugeTLB page of the pud level mapping. It is similar to the former.
-We also can use this approach to free (PAGE_SIZE - 1) vmemmap pages.
-
-Apart from the HugeTLB page of the pmd/pud level mapping, some architectures
-(e.g. aarch64) provides a contiguous bit in the translation table entries
-that hints to the MMU to indicate that it is one of a contiguous set of
-entries that can be cached in a single TLB entry.
-
-The contiguous bit is used to increase the mapping size at the pmd and pte
-(last) level. So this type of HugeTLB page can be optimized only when its
-size of the ``struct page`` structs is greater than **1** page.
-
-Device DAX
-==========
-
-The device-dax interface uses the same tail deduplication technique explained
-in the previous chapter, except when used with the vmemmap in
-the device (altmap).
-
-The following page sizes are supported in DAX: PAGE_SIZE (4K on x86_64),
-PMD_SIZE (2M on x86_64) and PUD_SIZE (1G on x86_64).
-
-The differences with HugeTLB are relatively minor.
-
-It only use 3 ``struct page`` for storing all information as opposed
-to 4 on HugeTLB pages.
-
-There's no remapping of vmemmap given that device-dax memory is not part of
-System RAM ranges initialized at boot. Thus the tail page deduplication
-happens at a later stage when we populate the sections.
-
-The mapping layout is the same as HugeTLB.
diff --git a/MAINTAINERS b/MAINTAINERS
index ff2c2118be79..b40ae4f070d0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17622,7 +17622,7 @@ L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
 F:	Documentation/mm/memory-model.rst
-F:	Documentation/mm/vmemmap_dedup.rst
+F:	Documentation/mm/vmemmap-optimization.rst
 F:	arch/*/include/asm/sparsemem.h
 F:	include/asm-generic/memory_model.h
 F:	include/linux/vmemmap-optimization.h
diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index 4cbf8eba8a0c..30233e2fb776 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -30,9 +30,19 @@ static inline bool vmemmap_optimizable_order(unsigned int order)
 }
 
 #ifdef CONFIG_VMEMMAP_OPTIMIZATION
-/* Defer safely batchable TLB flushes to the caller. */
+/**
+ * define VMEMMAP_DEFER_TLB_FLUSH - defer TLB flushes to the caller
+ *
+ * Defer safely batchable TLB flushes to the caller.
+ */
 #define VMEMMAP_DEFER_TLB_FLUSH			BIT(0)
 
+/**
+ * var vmemmap_remap_rwsem - serializes vmemmap remapping
+ *
+ * Protects vmemmap remapping and modifications to the &struct page
+ * contents of a frozen folio.
+ */
 extern struct rw_semaphore vmemmap_remap_rwsem;
 
 static inline unsigned int section_compound_order(const struct mem_section *section)
@@ -51,6 +61,16 @@ static inline void section_set_compound_order(struct mem_section *section,
 	section->compound_page_order = order;
 }
 
+/**
+ * section_set_compound_order_range - record compound order for sections
+ * @pfn:	start PFN of the range.
+ * @nr_pages:	number of pages in the range.
+ * @order:	compound page order to record, or %0 to clear it.
+ *
+ * Record @order in the section metadata for every section fully covered by
+ * [@pfn, @pfn + @nr_pages). The range must be aligned to section boundaries;
+ * partial sections are ignored.
+ */
 static inline void section_set_compound_order_range(unsigned long pfn,
 		unsigned long nr_pages, unsigned int order)
 {
@@ -124,9 +144,12 @@ static inline void vmemmap_remap_write_lock(void)
 static inline void vmemmap_remap_write_unlock(void)
 {
 }
-
 #endif /* CONFIG_VMEMMAP_OPTIMIZATION */
 
+/*
+ * Guard that holds vmemmap_remap_rwsem for write. Use guard(vmemmap_remap)()
+ * to serialize with vmemmap remapping.
+ */
 DEFINE_LOCK_GUARD_0(vmemmap_remap,
 		    vmemmap_remap_write_lock(), vmemmap_remap_write_unlock())
 
@@ -140,6 +163,12 @@ static inline bool vmemmap_optimizable_pfn(unsigned long pfn, unsigned int order
 	return (pfn & (nr_pages - 1)) >= VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES;
 }
 
+/**
+ * folio_test_vmemmap_optimized - test whether a folio's vmemmap is optimized
+ * @folio:	folio to test.
+ *
+ * Return: true if the vmemmap of @folio has been optimized, false otherwise.
+ */
 static inline bool folio_test_vmemmap_optimized(const struct folio *folio)
 {
 	const struct page *page = folio_page(folio, VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES);
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 5cf9c1ed970e..c5cbb9c3c0f7 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -6,7 +6,7 @@
  *
  *     Author: Muchun Song <songmuchun@bytedance.com>
  *
- * See Documentation/mm/vmemmap_dedup.rst
+ * See Documentation/mm/vmemmap-optimization.rst
  */
 #define pr_fmt(fmt)	"HugeTLB: " fmt
 
diff --git a/mm/vmemmap-optimization.c b/mm/vmemmap-optimization.c
index 7e9fae7707fc..5b9b3a3c58d3 100644
--- a/mm/vmemmap-optimization.c
+++ b/mm/vmemmap-optimization.c
@@ -4,7 +4,7 @@
  *
  * Author: Muchun Song <songmuchun@bytedance.com>
  *
- * See Documentation/mm/vmemmap_dedup.rst
+ * See Documentation/mm/vmemmap-optimization.rst
  */
 #include <linux/memblock.h>
 #include <linux/mmdebug.h>
@@ -22,7 +22,7 @@
 #include "mm_init.h"
 #include "sparse.h"
 
-/**
+/*
  * struct vmemmap_remap_walk - walk vmemmap page table
  *
  * @remap_pte:		called for each lowest-level entry (PTE).
@@ -114,6 +114,18 @@ static __ref struct page *vmemmap_shared_tail_page(unsigned int order, struct zo
 	return page;
 }
 
+/**
+ * section_vmemmap_optimization_disable - disable optimization for a section
+ * @start:	start address of the vmemmap range.
+ * @end:	end address of the vmemmap range.
+ *
+ * Clear the compound page order recorded for the section covering the range,
+ * so its vmemmap is populated normally instead of being remapped to the shared
+ * tail page.
+ *
+ * This is used by vmemmap population paths, that cannot support optimized
+ * sections. The range must cover exactly one section.
+ */
 void __meminit section_vmemmap_optimization_disable(unsigned long start,
 		unsigned long end)
 {
@@ -311,6 +323,12 @@ static int vmemmap_remap_range(unsigned long start, unsigned long end,
 	return 0;
 }
 
+/**
+ * vmemmap_free_page_list - free the vmemmap backing pages on a list
+ * @list:	list of pages to free.
+ *
+ * Free the vmemmap backing pages left on @list by vmemmap_optimize_folio().
+ */
 void vmemmap_free_page_list(struct list_head *list)
 {
 	struct page *page, *next;
-- 
2.54.0


