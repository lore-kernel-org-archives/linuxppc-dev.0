Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3174F606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 09:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ia5SqHKP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg8TK47gyz2yCP;
	Thu, 03 Dec 2026 20:29:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::c1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796290149;
	cv=none; b=De6T/oYimzz/hcz+nudz4Jnpd/5stflu02DVzpXcPO8YDkOuo2HKTVaT0+a/qFOFJ41VKXgzEnJOR3S4TXtnY8QX5Pcyn7LUVYcusl5ciIHO4dGRyI6qj+52yu9+X9MgNODn5RajvurT7gPOpZ6e8PIHE77WDOAEwIXagIGai3A/3reDp9bFfCGSTvYVyveqYVQ3/z32C8Msj6/xHg98iv3CBzYQ/u3/YowFOLnGkPlsrReIf5QTCPcO9OikkZ2uqo8RWPnOvlejIm303F55xqKLqqRK2FMMnI6bLeAKa7N8ym2eN+VacBql9MotNXlOhShTmPXi7g3XrodELSA4Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796290149; c=relaxed/relaxed;
	bh=mTW/HacUG/ALB8ZT4VWhSPYgMzPH7AeDgTKYM0DW15Q=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=lqdAVSMfCkvYfllkWjH0/FWYP9qylCe4vZWa6CrkOZ9OhFUBENox8OmlFABHnjJJKlpto0xv7RpGsdIjt86mwVLCU0MxR/e+HorSGc94kjGu2gyys09B7/SZ5PlEQA1UI9RVGKjJLlgCsmrudpaV8qLZ0hiF5sLXRK5icDibUReReNhtTH87t1KxMa/p8Ab+XOtxM0xqOmTiFqfXWD5lyMlHbO/svKvEL5SoDpOS2boTQBs05STl4gJt3BYGMMx96pflUErcPZwcV2m6QQkcQctrGAlVp9DiJGPOvhzuxRS98plErS7YxLlvPYmD7COmovpW9wo+NImgYkcBNNrNpg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ia5SqHKP; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::c1; helo=mta0.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ia5SqHKP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::c1; helo=mta0.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-193.mta0.migadu.com [IPv6:2001:41d0:1004:224b::c1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg8TJ2QGFz2xwP
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 20:29:08 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=AmgCxe8QUlM6Ibu6ZBb/pjUmsSGJRjxvkaNVlGN3oGk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290130; v=1; x=1796894930;
 b=ia5SqHKP7DP5YWl0ah6mNpgZlvhbtstdZgof2K0hpZizR5yUpm8X5Ynp8eCHUQOrC2xBA5mG
 8BWm/++g1PZIflhAc8/h/w1vbxE9ITIRFN56SLwfdICGcMvcUOyk2Cb+dPi2TKB+CSZIoEyZ7tt
 LNdE9U5CJGmYK/xgdytI4G/M=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 1d12c3498238fd93;
	Thu, 03 Dec 2026 09:28:49 +0000
X-Mizu-Trace-ID: 1d12c3498238fd93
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
	Hao Ge <hao.ge@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v6 08/10] mm/vmalloc: undo what a failed __vmap_pages_range_noflush() installed
Date: Thu,  3 Dec 2026 17:27:26 +0800
Message-Id: <20261203092728.157806-9-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203092728.157806-1-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A page array is mapped into a contiguous virtual range by
__vmap_pages_range_noflush(), which serves vmap_pages_range() and
the vmalloc paths, and by vmap_pages_range_batched(), which serves
vmap(). The walk may fail halfway, and the PTEs installed so far
stay behind.

The callers do not agree on who cleans it up. pcpu_map_pages() and
kmsan_ioremap_page_range() roll back what they mapped, while
vm_module_tags_populate() and the __GFP_NOFAIL retry loop in
__vmalloc_area_node() expect a clean range from the mapping function.
For them the leftovers stay mapped, and the next attempt to map the
same range trips the WARN_ON(!pte_none()) in vmap_pages_pte_range().

Both __vmap_pages_range_noflush() and vmap_pages_range_batched()
now undo what they installed, up to the point where the walk
failed. vmap_pages_range_noflush_walk() reports how many pages it
mapped through its index into the pages array, and the batched path
uses the end of the last installed batch.

Going further would clear PTEs that are not ours.
vmap_pages_pte_range() fails with -EBUSY instead of installing over
a PTE that is already set, so a PTE below the failure point can
only be ours, and a PTE above it belongs to somebody else, for
example when the caller's range overlaps an existing mapping.

The flush_cache_vmap() now only runs when the mapping succeeded,
as flushing a half-installed mapping is pointless. The undo flushes
the cache and the TLB itself with vunmap_range_nokmsan(), which
leaves the KMSAN metadata alone.

The KMSAN metadata is set up for the whole range before the mapping
starts, so the undo tears it down as a whole and flushes its TLB
right away, since the undo paths do not go through the lazy purge
and vmap() may retry the range right after. The undo may run with
a non-blocking gfp mask, so it passes gfpflags_allow_blocking() as
can_resched.

The undo calls a new kmsan_vunmap_range(), which tears the
metadata down and flushes its TLB in one go.

Suggested-by: Suren Baghdasaryan <surenb@google.com>
Suggested-by: Uladzislau Rezki <urezki@gmail.com>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-a99dfd25-ba6c-40a4-94db-2046a2d97d70
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 include/linux/kmsan.h | 19 ++++++++++++++
 mm/kmsan/hooks.c      | 12 +++++++--
 mm/kmsan/shadow.c     |  4 +--
 mm/vmalloc.c          | 61 +++++++++++++++++++++++++++++++++++--------
 mm/vmalloc.h          |  3 ++-
 5 files changed, 83 insertions(+), 16 deletions(-)

diff --git a/include/linux/kmsan.h b/include/linux/kmsan.h
index e071c33abded..02b46e44385a 100644
--- a/include/linux/kmsan.h
+++ b/include/linux/kmsan.h
@@ -161,6 +161,19 @@ int __must_check kmsan_vmap_pages_range_noflush(unsigned long start,
 void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
 				bool can_resched);
 
+/**
+ * kmsan_vunmap_range() - Notify KMSAN about a vunmap.
+ * @start: start of vunmapped range.
+ * @end:   end of vunmapped range.
+ * @can_resched: whether the unmap walk may call cond_resched(); pass
+ * false from atomic context.
+ *
+ * KMSAN clears any present PTEs of the shadow and the origin of the range,
+ * flushes TLBs and caches.
+ */
+void kmsan_vunmap_range(unsigned long start, unsigned long end,
+			bool can_resched);
+
 /**
  * kmsan_ioremap_page_range() - Notify KMSAN about a ioremap_page_range() call.
  * @addr:	range start.
@@ -365,6 +378,12 @@ static inline void kmsan_vunmap_range_noflush(unsigned long start,
 {
 }
 
+static inline void kmsan_vunmap_range(unsigned long start,
+				      unsigned long end,
+				      bool can_resched)
+{
+}
+
 static inline int __must_check kmsan_ioremap_page_range(unsigned long start,
 							unsigned long end,
 							phys_addr_t phys_addr,
diff --git a/mm/kmsan/hooks.c b/mm/kmsan/hooks.c
index f2d6a598ad3c..674a89196d49 100644
--- a/mm/kmsan/hooks.c
+++ b/mm/kmsan/hooks.c
@@ -147,6 +147,14 @@ void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
 			       can_resched);
 }
 
+void kmsan_vunmap_range(unsigned long start, unsigned long end,
+			bool can_resched)
+{
+	kmsan_vunmap_range_noflush(start, end, can_resched);
+	flush_tlb_kernel_range(vmalloc_shadow(start), vmalloc_shadow(end));
+	flush_tlb_kernel_range(vmalloc_origin(start), vmalloc_origin(end));
+}
+
 #define KMSAN_IOREMAP_META_ORDER 1
 
 static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
@@ -213,7 +221,7 @@ int kmsan_ioremap_page_range(unsigned long start, unsigned long end,
 		mapped = __vmap_pages_range_noflush(
 			vmalloc_shadow(start + off),
 			vmalloc_shadow(start + off + PAGE_SIZE), prot, &shadow,
-			PAGE_SHIFT);
+			PAGE_SHIFT, gfp_mask);
 		if (mapped) {
 			err = mapped;
 			goto ret;
@@ -223,7 +231,7 @@ int kmsan_ioremap_page_range(unsigned long start, unsigned long end,
 		mapped = __vmap_pages_range_noflush(
 			vmalloc_origin(start + off),
 			vmalloc_origin(start + off + PAGE_SIZE), prot, &origin,
-			PAGE_SHIFT);
+			PAGE_SHIFT, gfp_mask);
 		if (mapped) {
 			err = mapped;
 			goto ret;
diff --git a/mm/kmsan/shadow.c b/mm/kmsan/shadow.c
index 1af03f83d2ea..fb65178426be 100644
--- a/mm/kmsan/shadow.c
+++ b/mm/kmsan/shadow.c
@@ -332,7 +332,7 @@ int kmsan_vmap_pages_range_noflush(unsigned long start, unsigned long end,
 	origin_end = vmalloc_meta((void *)end, KMSAN_META_ORIGIN);
 	kmsan_enter_runtime();
 	mapped = __vmap_pages_range_noflush(shadow_start, shadow_end, prot,
-					    s_pages, page_shift);
+					    s_pages, page_shift, gfp_mask);
 	kmsan_leave_runtime();
 	if (mapped) {
 		err = mapped;
@@ -340,7 +340,7 @@ int kmsan_vmap_pages_range_noflush(unsigned long start, unsigned long end,
 	}
 	kmsan_enter_runtime();
 	mapped = __vmap_pages_range_noflush(origin_start, origin_end, prot,
-					    o_pages, page_shift);
+					    o_pages, page_shift, gfp_mask);
 	kmsan_leave_runtime();
 	if (mapped) {
 		/* Undo the shadow mapping set up above. */
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 0f2b50ad1a7d..1ba543b039af 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -752,7 +752,8 @@ static int vmap_pages_p4d_range(pgd_t *pgd, unsigned long addr,
  * may have contiguous chunks, as hinted by @shift.
  */
 static int vmap_pages_range_noflush_walk(unsigned long addr, unsigned long end,
-		pgprot_t prot, struct page **pages, unsigned int shift)
+		pgprot_t prot, struct page **pages, unsigned int shift,
+		unsigned long *mapped_pages)
 {
 	unsigned long start = addr;
 	pgd_t *pgd;
@@ -775,6 +776,7 @@ static int vmap_pages_range_noflush_walk(unsigned long addr, unsigned long end,
 	if (mask & ARCH_PAGE_TABLE_SYNC_MASK)
 		arch_sync_kernel_mappings(start, end);
 
+	*mapped_pages = nr;
 	return err;
 }
 
@@ -785,18 +787,35 @@ static int vmap_pages_range_noflush_walk(unsigned long addr, unsigned long end,
  * The caller is responsible for calling flush_cache_vmap() after this
  * function returns successfully and before the addresses are accessed.
  *
+ * On failure the PTEs installed by this call are torn down before
+ * returning, so a retry sees a clean range; PTEs that were already
+ * there when the walk failed are left alone. When @gfp_mask cannot
+ * block, the teardown skips cond_resched(), it may run in atomic
+ * context.
+ *
  * This is an internal function only. Do not use outside mm/.
  */
 int __vmap_pages_range_noflush(unsigned long addr, unsigned long end,
-		pgprot_t prot, struct page **pages, unsigned int page_shift)
+		pgprot_t prot, struct page **pages, unsigned int page_shift,
+		gfp_t gfp_mask)
 {
+	int err;
+	unsigned long mapped_pages = 0;
+
 	if (WARN_ON_ONCE(page_shift < PAGE_SHIFT))
 		return -EINVAL;
 
 	if (!IS_ENABLED(CONFIG_HAVE_ARCH_HUGE_VMALLOC))
 		page_shift = PAGE_SHIFT;
 
-	return vmap_pages_range_noflush_walk(addr, end, prot, pages, page_shift);
+	err = vmap_pages_range_noflush_walk(addr, end, prot, pages, page_shift,
+					    &mapped_pages);
+
+	if (err && mapped_pages)
+		vunmap_range_nokmsan(addr, addr + (mapped_pages * PAGE_SIZE),
+				     gfpflags_allow_blocking(gfp_mask));
+
+	return err;
 }
 
 int vmap_pages_range_noflush(unsigned long addr, unsigned long end,
@@ -808,7 +827,13 @@ int vmap_pages_range_noflush(unsigned long addr, unsigned long end,
 
 	if (ret)
 		return ret;
-	return __vmap_pages_range_noflush(addr, end, prot, pages, page_shift);
+
+	ret = __vmap_pages_range_noflush(addr, end, prot, pages, page_shift,
+					 gfp_mask);
+	if (ret)
+		kmsan_vunmap_range(addr, end, gfpflags_allow_blocking(gfp_mask));
+
+	return ret;
 }
 
 static int __vmap_pages_range(unsigned long addr, unsigned long end,
@@ -818,7 +843,9 @@ static int __vmap_pages_range(unsigned long addr, unsigned long end,
 	int err;
 
 	err = vmap_pages_range_noflush(addr, end, prot, pages, page_shift, gfp_mask);
-	flush_cache_vmap(addr, end);
+	if (!err)
+		flush_cache_vmap(addr, end);
+
 	return err;
 }
 
@@ -3742,13 +3769,15 @@ static int vmap_pages_range_batched(unsigned long addr, unsigned long end,
 	const unsigned int nr_pages = (end - addr) >> PAGE_SHIFT;
 	unsigned int prev_shift = 0, batch_idx = 0;
 	unsigned long batch_start = addr, batch_end = addr;
+	unsigned long nr_mapped;
+	unsigned long mapped_end = addr;
 	int err;
 
 	err = kmsan_vmap_pages_range_noflush(addr, end, prot, pages,
 					     PAGE_SHIFT, GFP_KERNEL);
 
 	if (err)
-		goto out;
+		return err;
 
 	for (unsigned int i = 0; i < nr_pages; ) {
 		unsigned int shift = PAGE_SHIFT +
@@ -3758,8 +3787,10 @@ static int vmap_pages_range_batched(unsigned long addr, unsigned long end,
 			prev_shift = shift;
 
 		if (shift != prev_shift) {
-			err = vmap_pages_range_noflush_walk(batch_start, batch_end,
-					prot, pages + batch_idx, prev_shift);
+			err = vmap_pages_range_noflush_walk(batch_start,
+					batch_end, prot, pages + batch_idx,
+					prev_shift, &nr_mapped);
+			mapped_end = batch_start + (nr_mapped * PAGE_SIZE);
 			if (err)
 				goto out;
 			prev_shift = shift;
@@ -3779,12 +3810,20 @@ static int vmap_pages_range_batched(unsigned long addr, unsigned long end,
 	}
 
 	/* Remaining */
-	if (batch_start < end)
+	if (batch_start < end) {
 		err = vmap_pages_range_noflush_walk(batch_start, end, prot,
-				pages + batch_idx, prev_shift);
+				pages + batch_idx, prev_shift, &nr_mapped);
+		mapped_end = batch_start + (nr_mapped * PAGE_SIZE);
+	}
 
 out:
-	flush_cache_vmap(addr, end);
+	if (err) {
+		if (mapped_end > addr)
+			vunmap_range_nokmsan(addr, mapped_end, true);
+		kmsan_vunmap_range(addr, end, true);
+	} else {
+		flush_cache_vmap(addr, end);
+	}
 	return err;
 }
 
diff --git a/mm/vmalloc.h b/mm/vmalloc.h
index 4406a1c5b1e9..fe6314ce55e6 100644
--- a/mm/vmalloc.h
+++ b/mm/vmalloc.h
@@ -40,7 +40,8 @@ void clear_vm_uninitialized_flag(struct vm_struct *vm);
 
 int __must_check __vmap_pages_range_noflush(unsigned long addr,
 		unsigned long end, pgprot_t prot,
-		struct page **pages, unsigned int page_shift);
+		struct page **pages, unsigned int page_shift,
+		gfp_t gfp_mask);
 
 void vunmap_range_noflush(unsigned long start, unsigned long end);
 
-- 
2.25.1


