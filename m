Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ECC606A6AB
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJ0FCdth
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ3H1mW2z3fln;
	Thu, 17 Dec 2026 07:08:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451723;
	cv=none; b=K5aUqdFUEAtVW8gfwXuWcZmULnI+eScVKaB1eG1n4wQD6iV6uOOj6M0ZgVjASGlP//1eQ1TDKpykKqLnQfvGBevZaZEllWea/SVwwD7RENiHSj87gcmIOYnPt40c7BJmcU5QEjapLi6ZEHytyq8UDBYI8zJVlJs1taYNoN8ovEk5t2/afjgFcFUMSMGSrka+IoQidwjNZmV4+KIZLaYlKNqI5soetg4hj5JyehQ4MhcxaRTBc3fwtv5JqOtSJmXxL1LlaUw7m6p0BD1+pXFLLOocSsfKJ27oCAmv85kTWclmOvti3CplKFBLOPRHomieRbC+GvRQvCh6mz5jeg+iYA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451723; c=relaxed/relaxed;
	bh=N2peigGQ2Gpkc2hQcSU9faXqH13PHh08KAAw2XRDf/I=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=nWl4Zwe15se3awwNzLdN+v+rORCr+nyVqGFsRgO3d/VMDZDs45yFc4AQyYYEPhG8vTUv5Hxl7Borbk0Vl3tfpVGkARpVu8MgAM0Kb7pwAZEl5XhZU5WF457FARGjBIpu/MHPc34ZbYnkJou+icO3gyx7fTLk3bRdQV7SFrL0ufdkKQ7ghJWqV2eVeHRQJKLGRtRYMa/hFqfjtK/BLq21lSX4pdBDPPECkXxEJWhNuc4Ih2Qg3WoAeCWbzlOUd4mI3pHKrIvOQn9Iy0X1cH3Jc/0n2l8FUuIpv3a9uKM+q7+XpFFWZb4Rop3XVV+7p54UYR/xcn3RWPX93ygK8CDq2A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJ0FCdth; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJ0FCdth;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ3G39L6z3flm
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:08:42 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C509F46070;
	Wed, 16 Dec 2026 20:08:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E61241F00936;
	Wed, 16 Dec 2026 20:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451720;
	bh=N2peigGQ2Gpkc2hQcSU9faXqH13PHh08KAAw2XRDf/I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LJ0FCdthoXuC1+Ovo050WQDfgyM3/6IO1+XeAxqQNC70nnV4hy0zmvA8llhvWm4LG
	 RZDee0GqhS2LDg4PrFXakjT9LKr/453JPTcN3VKaB1HYmSgeOTiFuCU3WZ2in5siO2
	 UVoT5D7KSN35miDPqWxY+Im/wNEFz2UTuc2ScJUVDGhK3OWy2kRrvgtyYF7mG+k62o
	 Xu0V0iEXVT7o9satzkccb2oNYRkUZvtKzLw29gxbwireThq2r72iHBXYqB5CZP4rIO
	 wu1vf3fREgZ8MwiS6svL1mRrdknfApeqTnTb1dmbP7m/1/pKSntB+CKM9fXI8QNGbY
	 AdzeHpsgL7vpA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:21 +0100
Subject: [PATCH 21/28] mm/memory: fix marker drops in unmap_mapping_folio()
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8824; i=david@kernel.org;
 h=from:subject:message-id; bh=2UhW+QFVrEk5BPkBBwGWFtNpiVEBwKzVrjs/yU24ar4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jWGy/UvEzRf12+a3d/JWlU0ZYc7g4rvo/tcH6ztH
 S+/kunvKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCIt8xj+x/1WeHTWu7i9kfvT
 fc4lAcVJIa0uBQmvTqeZZH49dLM/hOGfltkR5tMtWe1Pgx02MmrOmNi3+8ADi6e8DgZnBTpuczJ
 xAgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Guard markers belong to the VMA, so we must only drop them when unmapping
the VMA. In contrast, uffd-wp markers of file-backed memory must persist
until a page gets truncated.

However, unmap_mapping_folio() currently sets ZAP_FLAG_DROP_MARKER and
ends up dropping both, which is wrong. As it is used when truncating and
invalidating folios that are still mapped, we can silently remove guard
regions, and when invalidating, also uffd-wp protection.

Reproduced by mapping the first page of a loop device twice, faulting it
in through one mapping and installing a guard region in the other:
BLKDISCARD on the loop device removes the guard region.

Let's fix it by splitting ZAP_FLAG_DROP_MARKER into ZAP_FLAG_DROP_UFFD_WP
and ZAP_FLAG_DROP_GUARD, and only dropping uffd-wp markers when
truncating, using the new unmap_mapping_folio_for_truncate().

To reduce churn, keep ZAP_FLAG_DROP_MARKER for unmapping the VMA and in
hugetlb. For hugetlb this is fine, as it does not support guard regions.

This has low urgency, but as it can silently remove guard regions, do
CC stable.

Fixes: 999dad824c39 ("mm/shmem: persist uffd-wp bit across zapping for file-backed")
Fixes: f807123d578d ("mm: allow guard regions in file-backed and read-only mappings")
Reported-by: Chris Mason <mason@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/mm.h | 16 +++++++++-----
 mm/internal.h      |  2 ++
 mm/memory.c        | 64 +++++++++++++++++++++++++++++++++++++-----------------
 mm/truncate.c      |  2 +-
 4 files changed, 58 insertions(+), 26 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 3826e51b1bc59..6672e51b09fb1 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3407,14 +3407,20 @@ struct zap_details {
 };
 
 /*
- * Whether to drop the pte markers, for example, the uffd-wp information for
- * file-backed memory.  This should only be specified when we will completely
- * drop the page in the mm, either by truncation or unmapping of the vma.  By
- * default, the flag is not set.
+ * Whether to drop the uffd-wp information for file-backed memory. This should
+ * only be specified when we will completely drop the page in the mm, either by
+ * truncation or unmapping of the vma. By default, the flag is not set.
  */
-#define  ZAP_FLAG_DROP_MARKER        ((__force zap_flags_t) BIT(0))
+#define  ZAP_FLAG_DROP_UFFD_WP       ((__force zap_flags_t) BIT(0))
 /* Set in unmap_vmas() to indicate a final unmap call.  Only used by hugetlb */
 #define  ZAP_FLAG_UNMAP              ((__force zap_flags_t) BIT(1))
+/*
+ * Whether to drop guard markers. This should only be specified when unmapping
+ * the vma. By default, the flag is not set.
+ */
+#define  ZAP_FLAG_DROP_GUARD         ((__force zap_flags_t) BIT(2))
+/* Whether to drop all pte markers, for example, when unmapping the vma. */
+#define  ZAP_FLAG_DROP_MARKER        (ZAP_FLAG_DROP_UFFD_WP | ZAP_FLAG_DROP_GUARD)
 
 #ifdef CONFIG_MMU
 extern bool can_do_mlock(void);
diff --git a/mm/internal.h b/mm/internal.h
index de48d84ab65c2..e8714ec33fa58 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -944,6 +944,7 @@ struct anon_vma *folio_anon_vma(const struct folio *folio);
 
 #ifdef CONFIG_MMU
 void unmap_mapping_folio(struct folio *folio);
+void unmap_mapping_folio_for_truncate(struct folio *folio);
 extern long populate_vma_page_range(struct vm_area_struct *vma,
 		unsigned long start, unsigned long end, int *locked);
 extern long faultin_page_range(struct mm_struct *mm, unsigned long start,
@@ -1170,6 +1171,7 @@ static inline bool vma_supports_mlock(const struct vm_area_struct *vma)
 
 #else /* !CONFIG_MMU */
 static inline void unmap_mapping_folio(struct folio *folio) { }
+static inline void unmap_mapping_folio_for_truncate(struct folio *folio) { }
 static inline void mlock_new_folio(struct folio *folio) { }
 static inline bool need_mlock_drain(int cpu) { return false; }
 static inline void mlock_drain_local(void) { }
diff --git a/mm/memory.c b/mm/memory.c
index 9abcc4e3a06a3..94d9ef5135690 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1654,12 +1654,20 @@ static inline bool should_zap_folio(struct zap_details *details,
 	return !folio_test_anon(folio);
 }
 
-static inline bool zap_drop_markers(struct zap_details *details)
+static inline bool zap_drop_guard(struct zap_details *details)
 {
 	if (!details)
 		return false;
 
-	return details->zap_flags & ZAP_FLAG_DROP_MARKER;
+	return details->zap_flags & ZAP_FLAG_DROP_GUARD;
+}
+
+static inline bool zap_drop_uffd_wp(struct zap_details *details)
+{
+	if (!details)
+		return false;
+
+	return details->zap_flags & ZAP_FLAG_DROP_UFFD_WP;
 }
 
 /**
@@ -1741,7 +1749,7 @@ zap_install_uffd_wp_if_needed(struct vm_area_struct *vma,
 			      unsigned long addr, pte_t *pte, int nr,
 			      struct zap_details *details, pte_t pteval)
 {
-	if (zap_drop_markers(details))
+	if (zap_drop_uffd_wp(details))
 		return false;
 
 	return cond_install_uffd_wp_ptes(vma, addr, pte, pteval, nr);
@@ -1890,15 +1898,14 @@ static inline int zap_nonpresent_ptes(struct mmu_gather *tlb,
 		 * For anon: always drop the marker; for file: only
 		 * drop the marker if explicitly requested.
 		 */
-		if (!vma_is_anonymous(vma) && !zap_drop_markers(details))
+		if (!vma_is_anonymous(vma) && !zap_drop_uffd_wp(details))
 			return 1;
 	} else if (softleaf_is_guard_marker(entry)) {
 		/*
 		 * Ordinary zapping should not remove guard PTE
-		 * markers. Only do so if we should remove PTE markers
-		 * in general.
+		 * markers. Only do so if explicitly requested.
 		 */
-		if (!zap_drop_markers(details))
+		if (!zap_drop_guard(details))
 			return 1;
 	} else if (softleaf_is_hwpoison(entry) ||
 		   softleaf_is_poison_marker(entry)) {
@@ -4600,18 +4607,7 @@ static inline void unmap_mapping_range_tree(struct address_space *mapping,
 	}
 }
 
-/**
- * unmap_mapping_folio() - Unmap single folio from processes.
- * @folio: The locked folio to be unmapped.
- *
- * Unmap this folio from any userspace process which still has it mmaped.
- * Typically, for efficiency, the range of nearby pages has already been
- * unmapped by unmap_mapping_pages() or unmap_mapping_range().  But once
- * truncation or invalidation holds the lock on a folio, it may find that
- * the page has been remapped again: and then uses unmap_mapping_folio()
- * to unmap it finally.
- */
-void unmap_mapping_folio(struct folio *folio)
+static void __unmap_mapping_folio(struct folio *folio, zap_flags_t zap_flags)
 {
 	struct address_space *mapping = folio->mapping;
 	struct zap_details details = { };
@@ -4625,7 +4621,7 @@ void unmap_mapping_folio(struct folio *folio)
 
 	details.skip_cows = true;
 	details.single_folio = folio;
-	details.zap_flags = ZAP_FLAG_DROP_MARKER;
+	details.zap_flags = zap_flags;
 
 	i_mmap_lock_read(mapping);
 	if (unlikely(mapping_mapped(mapping)))
@@ -4634,6 +4630,34 @@ void unmap_mapping_folio(struct folio *folio)
 	i_mmap_unlock_read(mapping);
 }
 
+/**
+ * unmap_mapping_folio() - Unmap single folio from processes.
+ * @folio: The locked folio to be unmapped.
+ *
+ * Unmap this folio from any userspace process which still has it mmaped.
+ * Typically, for efficiency, the range of nearby pages has already been
+ * unmapped by unmap_mapping_pages() or unmap_mapping_range(). But once
+ * invalidation holds the lock on a folio, it may find that the page has been
+ * remapped again: and then uses unmap_mapping_folio() to unmap it finally.
+ * Truncation uses unmap_mapping_folio_for_truncate() instead.
+ */
+void unmap_mapping_folio(struct folio *folio)
+{
+	__unmap_mapping_folio(folio, 0);
+}
+
+/**
+ * unmap_mapping_folio_for_truncate() - Unmap single folio for truncation.
+ * @folio: The locked folio to be unmapped.
+ *
+ * Like unmap_mapping_folio(), but also drops the uffd-wp information for the
+ * range of the folio, as truncation removes the folio from the file.
+ */
+void unmap_mapping_folio_for_truncate(struct folio *folio)
+{
+	__unmap_mapping_folio(folio, ZAP_FLAG_DROP_UFFD_WP);
+}
+
 /**
  * unmap_mapping_pages() - Unmap pages from processes.
  * @mapping: The address space containing pages to be unmapped.
diff --git a/mm/truncate.c b/mm/truncate.c
index bd571a7f46a19..47c8bfeefaaf3 100644
--- a/mm/truncate.c
+++ b/mm/truncate.c
@@ -154,7 +154,7 @@ EXPORT_SYMBOL_GPL(folio_invalidate);
 void truncate_cleanup_folio(struct folio *folio)
 {
 	if (folio_mapped(folio))
-		unmap_mapping_folio(folio);
+		unmap_mapping_folio_for_truncate(folio);
 
 	if (folio_needs_release(folio))
 		folio_invalidate(folio, 0, folio_size(folio));

-- 
2.56.1


