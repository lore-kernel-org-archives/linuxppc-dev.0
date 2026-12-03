Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE9C606A339
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 09:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=B7vbKzHF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg8SD5v6Xz2xGr;
	Thu, 03 Dec 2026 20:28:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::62"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796290092;
	cv=none; b=VevJcOVz0YYg3zoXNLN5TeRG/OiI24hycahG8b0vnh62+uk36RXzqXUVCUYoppvEQj01q57AbwzqWU4PzHTo8QXrUG3JyBxrgBFRPL0HD8FdtNCEUKlaHenGDULNca8ERGhnxatwLJ9ZX3mkxYGiS6GB9ZXuuvIUiVVmoN7uCXJVKCUhppLH2S840oHXvn4Zw+TTA0DPBhXaqyUI6MJcOZN1jpOYh75KI63sP/TRXBmk3aQwU1gavoTS7VNEVPnN1nT47e7EZt+wC3R/E1PJWoEeR+Mt1QZUUvCXaFB+MICRO4s48m0LAhHU3yOH07ly6IWFOeOyfQ3PZoQ2h7mIJw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796290092; c=relaxed/relaxed;
	bh=b13dCzCbPm/anFps8U8JDMYDEqnWS1mRjR5iaXIwo2U=;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version; b=DOkZQYRZM+WY13yB16dd5K62bXUbZxjPRQqpKK2hqM0ipN2znpvldGp4oF9KDJnNf3dkhRYYnQq2e7c6KCHSppyvbnn0FOfjLzXwce16UmDvl7obsL1iorQwS5tm56TRPJNasTvbXso26k2PCvcWMhRl1BjkZHxg582oEvjZytcLrU4Dpvu8JiIlCZFLaA5zAlJPDzeSKTI+dDx1hvhcdAOhjkGHNCEznBgnKoDBVunHiul5DBqxkhPyvC22MKca0FBuooAgWEZpNqjei+mYyF7M5cfTAqX+q1l7UkZK3gfk1tDll9/K/8t0P5RR/w/ZXkHyYfI5MFygY/oAU0OOjg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=B7vbKzHF; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::62; helo=mta0.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=B7vbKzHF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::62; helo=mta0.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-98.mta0.migadu.com [IPv6:2001:41d0:1004:224b::62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg8S45Lsdz2xNT
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 20:28:01 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=OP3j1J4HItw8PASxZJNgQjIr8O3c+2wsOHp9IncgX1k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290057; v=1; x=1796894857;
 b=B7vbKzHF2uUD8yrLoM15rLV6b/CudGtCeHLLjbjx00XUpJBgeXL1Gex0Y4DrrVGjahcou9mI
 JiQwy8Dx9o8DjARTz7gtaWfqaGUAgfZHl6OzAQIYGRzg5qOLfPy5SJXEHbcdkdp4g6JRXdIJ0iu
 CZSKqO3ORcxP/vwYCrJga8+4=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id d737a4b5a0808090;
	Thu, 03 Dec 2026 09:27:36 +0000
X-Mizu-Trace-ID: d737a4b5a0808090
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	Hao Ge <hao.ge@linux.dev>
Subject: [PATCH v6 00/10] mm/vmalloc: fix up vmap error handling
Date: Thu,  3 Dec 2026 17:27:18 +0800
Message-Id: <20261203092728.157806-1-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__vmap_pages_range_noflush() and friends can install some PTEs before
failing and leave them mapped, and the kernel callers do not agree on
who cleans them up. pcpu_map_pages() and kmsan_ioremap_page_range()
roll back what they mapped before the failure, while
vm_module_tags_populate() and the __GFP_NOFAIL retry loop in
__vmalloc_area_node() rely on the mapping functions cleaning up and
do not call anything like vunmap_range() themselves. When the same
range is mapped again, the attempt hits the leftovers and fails with
a warning in vmap_pages_pte_range(). A leftover huge pmd is worse.
During the retry, vmap_try_huge_pmd() calls pmd_free_pte_page() on
it, and the x86 implementation cannot tell a leaf entry from a page
table and frees the mapped page.

After discussing with Suren and Ulad [1], we move the rollback into
the mapping functions. A failed vmap leaves nothing mapped, and the
callers no longer clean up after it.

Patch 1 gives __vunmap_range_noflush() a can_resched argument, the
failure paths can be reached with a non-blocking gfp mask and the
undo must not schedule there. Patch 2 is the KMSAN part, the shadow
and the origin of a range are mapped by two separate calls, so the
rollback there has to cover both. Patch 3 fixes a stale name in a
comment, patch 4 the order of the cache flushes around the KMSAN
metadata. Patches 5 and 6 reject an unaligned range at the entries of
vmap_page_range() and __vunmap_range_noflush(). Patch 7 adds the
rollback to vmap_page_range(), patch 8 to __vmap_pages_range_noflush(),
the KMSAN metadata and the batched vmap() path. Patches 9 and 10 drop
the powerpc and percpu cleanups that are not needed anymore.

Changes since v5:
- new patch 3, the comment of __vunmap_range_noflush() asks the
  caller for flush_cache_vmap(), it should be flush_cache_vunmap()
- new patch 4, the KMSAN metadata teardown flushed the cache after
  the page tables were cleared, the order is the other way round, and
  the ioremap metadata pages are now flushed before they are freed
- v5 patch 1 is renamed and its Fixes: tag is dropped, so it does not
  travel to stable together with patch 2 anymore
- v5 patch 2 flushes the cache and the TLB of the shadow range now,
  as Documentation/core-api/cachetlb.rst requires
- v5 patch 5 is folded into patch 7, the cache is only flushed after
  the vmap succeeded
- v5 patches 8 and 9 are folded into patch 8, together with the
  rollback of the KMSAN metadata and of the batched vmap() path
- the rollback uses the new vunmap_range_nokmsan(), it flushes the
  cache and the TLB of the range it undoes
- the rollback of the KMSAN metadata uses the new kmsan_vunmap_range(),
  it flushes the TLB of the metadata windows
- mapped_pages is an unsigned long now, the byte count of the undone
  range overflowed an unsigned int on large mappings
- the range that the walk mapped is tracked per PMD now, v5 tracked it
  per PTE chunk

[1] https://lore.kernel.org/all/20260915070001.113559-3-hao.ge@linux.dev/

v5 link: https://lore.kernel.org/all/20261116071325.263682-1-hao.ge@linux.dev/
v4 link: https://lore.kernel.org/all/20261110112546.261415-1-hao.ge@linux.dev/
v3 link: https://lore.kernel.org/all/20261026080329.140244-1-hao.ge@linux.dev/
v2 link: https://lore.kernel.org/all/20261019054531.87652-1-hao.ge@linux.dev/
v1 link: https://lore.kernel.org/all/20261009063619.112313-1-hao.ge@linux.dev/

Hao Ge (10):
  mm/vmalloc: allow the vmap unmap paths to run in atomic context
  mm/kmsan: undo the shadow mapping when the origin mapping fails
  mm/vmalloc: fix a typo in the __vunmap_range_noflush() comment
  mm/kmsan: fix the metadata cache flush ordering
  mm/vmalloc: reject an unaligned range in vmap_page_range()
  mm/vmalloc: reject an unaligned range in __vunmap_range_noflush()
  mm/vmalloc: undo what a failed vmap_page_range() installed
  mm/vmalloc: undo what a failed __vmap_pages_range_noflush() installed
  powerpc: drop redundant unmaps of failed vmap mappings
  mm/percpu: stop unmapping the CPU that failed to map

 arch/powerpc/kernel/isa-bridge.c |   5 +-
 arch/powerpc/kernel/pci_64.c     |   4 +-
 include/linux/kmsan.h            |  27 ++++-
 mm/kmsan/hooks.c                 |  42 +++++---
 mm/kmsan/shadow.c                |  11 +-
 mm/percpu-vm.c                   |   5 +-
 mm/vmalloc.c                     | 175 ++++++++++++++++++++++++-------
 mm/vmalloc.h                     |   9 +-
 8 files changed, 214 insertions(+), 64 deletions(-)

-- 
2.25.1


