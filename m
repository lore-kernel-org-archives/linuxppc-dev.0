Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46BE606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 09:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wlo5/fuW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg8T91pd4z2y2K;
	Thu, 03 Dec 2026 20:29:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::b8"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796290141;
	cv=none; b=XJeHUuT+OVkA/nYtmJJp1+Fh6Wkn6uPFkSWWp6DNyTlVGws504Mcry1evsINzG8t6HUufROs5CwHuifcduwY/uCln2sS78/EWmZvL3cfTbfDWecFKpTp7dl76CAarobg0+6bZD2++j1M+ve4XqAFExPdUpLVur+FLkeVgL9ioDhy2MR9+hPTzXMWRBtY0O2cuQ33YwzyQX3Xu9ZUc81pF1PumfOKoBC2fqCUxatbT3pbZ+oMMHcTtDHTgrPd4dki3FSNIW16JJd+6oME/pqZ2ewe+dMZnnWUQL+5jFil3krGKeRidiV6nX+gqKT63wuiRLq+87AX90twHRlWmFWBZA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796290141; c=relaxed/relaxed;
	bh=TUGebG2xUhsS6PTN+i5ma7fqv2JCkl6F12fJtYQotVs=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=h4lX1/IQpPOQTl0CcQpr5sbNp3TuuuwvReKrzhlpp9wIMn5d2FuyWDMbgAjL/dpCQLQSSQ7BObvPTBcGB93Wtr6Ntg9hmVWZUnyHDySNZTA62PMZwSft+I7C2t4vt9NesZXqrb2Y6BSmq08k442uT4iT9tfJ8CpYka9izidPE5KZMaY3+TKva0iiPpDU02REAlAwAgpyJi4aVoFhWXhQBafRqbzExW1gYx+ZTEiPmQ6MpmhPWxEbB7g4YL3JBIeScGWnZLas+PFp2pHuGokVH1TCCY3A/TMWugA2BLVas/17c7qsdjbO7zAIylmzjkdeNuaoO6sRdKvfYUMtCBLeVw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wlo5/fuW; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::b8; helo=mta0.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wlo5/fuW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::b8; helo=mta0.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-184.mta0.migadu.com [IPv6:2001:41d0:1004:224b::b8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg8T73tQSz2xwP
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 20:28:59 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=fQ+bHlTk5wGdbJNpqPjyCZNPBnVY/1hozgBmEt1zZtk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290120; v=1; x=1796894920;
 b=wlo5/fuW8+slfE4tG2iMv2iQ81FC6FMNwdDJo9I5fnjH3kzjGuogUx38+hCtG0oI4p55VjB5
 BAgD9TSGqzCKggccZBsGm6hmFiCmAPkp4K9yZdBsLq4X0MLMZ3DuqkqQ6NbvIk7Z9EN4u6jJsSK
 wdc4WFYx4RRe137cKrTONmcw=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 27e72087f47e41ab;
	Thu, 03 Dec 2026 09:28:40 +0000
X-Mizu-Trace-ID: 27e72087f47e41ab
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
Subject: [PATCH v6 07/10] mm/vmalloc: undo what a failed vmap_page_range() installed
Date: Thu,  3 Dec 2026 17:27:25 +0800
Message-Id: <20261203092728.157806-8-hao.ge@linux.dev>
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

vmap_page_range() maps a physical range for ioremap and arch setup
code. The walk may fail halfway, or the KMSAN metadata may fail
after the walk, and the PTEs installed so far stay behind. The
callers do not agree on who cleans it up. The ioremap
implementations free the vm_area, which unmaps the whole range,
and powerpc calls vunmap_range() itself. The arch setup code that
maps a fixed PCI_IOBASE range either ignores the return value or
has no vm_area to free, and leaves the PTEs in place.

vmap_range_noflush() now takes a mapped_end argument that tracks
how far the walk got, and the error path undoes [addr, mapped_end),
never past the failure point. The PTEs above it were not installed
by this call and may be in use by somebody else, clearing them is
not up to the undo. If the walk completed and only the KMSAN
metadata failed, the whole range was installed by this call, and
all of it is undone.

The flush_cache_vmap() also moves after the error check. Flushing
a half-installed mapping is pointless, and on UML it is worse,
flush_cache_vmap() there is flush_tlb_kernel_range(), which syncs
the PTEs into the host OS and would leave host mappings behind
for a range that was just freed again.

The undo paths use the new vunmap_range_nokmsan() helper, which
flushes the cache, clears the PTEs and flushes the TLB, and leaves
the KMSAN metadata to the caller.

All callers are sleepable, the teardown passes can_resched = true.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 mm/vmalloc.c | 72 ++++++++++++++++++++++++++++++++++++++++++++--------
 mm/vmalloc.h |  3 +++
 2 files changed, 64 insertions(+), 11 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index dcf3ddc0c6c0..0f2b50ad1a7d 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -188,7 +188,8 @@ static int vmap_try_huge_pmd(pmd_t *pmd, unsigned long addr, unsigned long end,
 
 static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
 			phys_addr_t phys_addr, pgprot_t prot,
-			unsigned int max_page_shift, pgtbl_mod_mask *mask)
+			unsigned int max_page_shift, pgtbl_mod_mask *mask,
+			unsigned long *mapped_end)
 {
 	pmd_t *pmd;
 	unsigned long next;
@@ -203,12 +204,15 @@ static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
 		if (vmap_try_huge_pmd(pmd, addr, next, phys_addr, prot,
 					max_page_shift)) {
 			*mask |= PGTBL_PMD_MODIFIED;
+			*mapped_end = next;
 			continue;
 		}
 
-		err = vmap_pte_range(pmd, addr, next, phys_addr, prot, max_page_shift, mask);
+		err = vmap_pte_range(pmd, addr, next, phys_addr, prot,
+				     max_page_shift, mask);
 		if (err)
 			break;
+		*mapped_end = next;
 	} while (pmd++, phys_addr += (next - addr), addr = next, addr != end);
 	return err;
 }
@@ -245,7 +249,8 @@ static int vmap_try_huge_pud(pud_t *pud, unsigned long addr, unsigned long end,
 
 static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
 			phys_addr_t phys_addr, pgprot_t prot,
-			unsigned int max_page_shift, pgtbl_mod_mask *mask)
+			unsigned int max_page_shift, pgtbl_mod_mask *mask,
+			unsigned long *mapped_end)
 {
 	pud_t *pud;
 	unsigned long next;
@@ -260,10 +265,12 @@ static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
 		if (vmap_try_huge_pud(pud, addr, next, phys_addr, prot,
 					max_page_shift)) {
 			*mask |= PGTBL_PUD_MODIFIED;
+			*mapped_end = next;
 			continue;
 		}
 
-		err = vmap_pmd_range(pud, addr, next, phys_addr, prot, max_page_shift, mask);
+		err = vmap_pmd_range(pud, addr, next, phys_addr, prot,
+				     max_page_shift, mask, mapped_end);
 		if (err)
 			break;
 	} while (pud++, phys_addr += (next - addr), addr = next, addr != end);
@@ -302,7 +309,8 @@ static int vmap_try_huge_p4d(p4d_t *p4d, unsigned long addr, unsigned long end,
 
 static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
 			phys_addr_t phys_addr, pgprot_t prot,
-			unsigned int max_page_shift, pgtbl_mod_mask *mask)
+			unsigned int max_page_shift, pgtbl_mod_mask *mask,
+			unsigned long *mapped_end)
 {
 	p4d_t *p4d;
 	unsigned long next;
@@ -317,10 +325,12 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
 		if (vmap_try_huge_p4d(p4d, addr, next, phys_addr, prot,
 					max_page_shift)) {
 			*mask |= PGTBL_P4D_MODIFIED;
+			*mapped_end = next;
 			continue;
 		}
 
-		err = vmap_pud_range(p4d, addr, next, phys_addr, prot, max_page_shift, mask);
+		err = vmap_pud_range(p4d, addr, next, phys_addr, prot,
+				     max_page_shift, mask, mapped_end);
 		if (err)
 			break;
 	} while (p4d++, phys_addr += (next - addr), addr = next, addr != end);
@@ -329,7 +339,7 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
 
 static int vmap_range_noflush(unsigned long addr, unsigned long end,
 			phys_addr_t phys_addr, pgprot_t prot,
-			unsigned int max_page_shift)
+			unsigned int max_page_shift, unsigned long *mapped_end)
 {
 	pgd_t *pgd;
 	unsigned long start;
@@ -346,11 +356,12 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
 	BUG_ON(addr >= end);
 
 	start = addr;
+	*mapped_end = addr;
 	pgd = pgd_offset_k(addr);
 	do {
 		next = pgd_addr_end(addr, end);
 		err = vmap_p4d_range(pgd, addr, next, phys_addr, prot,
-					max_page_shift, &mask);
+					max_page_shift, &mask, mapped_end);
 		if (err)
 			break;
 	} while (pgd++, phys_addr += (next - addr), addr = next, addr != end);
@@ -364,6 +375,7 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
 int vmap_page_range(unsigned long addr, unsigned long end,
 		    phys_addr_t phys_addr, pgprot_t prot)
 {
+	unsigned long mapped_end = addr;
 	int err;
 
 	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
@@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
 		return -EINVAL;
 
 	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
-				 ioremap_max_page_shift);
-	flush_cache_vmap(addr, end);
-	if (!err)
+				 ioremap_max_page_shift, &mapped_end);
+	if (err) {
+		/* Undo the part the walk installed before it failed. */
+		if (mapped_end > addr)
+			vunmap_range_nokmsan(addr, mapped_end, true);
+	} else {
 		err = kmsan_ioremap_page_range(addr, end, phys_addr, prot,
 					       ioremap_max_page_shift);
+		if (err) {
+			/*
+			 * Only the KMSAN metadata failed, the walk mapped
+			 * the whole range. Undo it all. The callers are
+			 * ioremap and arch setup code, always sleepable.
+			 */
+			vunmap_range_nokmsan(addr, end, true);
+		} else {
+			flush_cache_vmap(addr, end);
+		}
+	}
+
 	return err;
 }
 
@@ -552,6 +579,29 @@ void vunmap_range_noflush(unsigned long start, unsigned long end)
 	__vunmap_range_noflush(start, end, true);
 }
 
+/**
+ * vunmap_range_nokmsan - unmap kernel virtual addresses without the
+ * KMSAN part
+ * @addr: start of the VM area to unmap
+ * @end: end of the VM area to unmap (non-inclusive)
+ * @can_resched: whether the unmap walk may call cond_resched(); pass
+ * false from atomic context.
+ *
+ * Clears any present PTEs in the virtual address range, flushes TLBs and
+ * caches, but leaves the KMSAN metadata to the caller. The undo paths
+ * use this for a range that is not going back to vmalloc, which would
+ * flush the TLB lazily, so nobody else flushes it.
+ *
+ * This is an internal function only. Do not use outside mm/.
+ */
+void vunmap_range_nokmsan(unsigned long addr, unsigned long end,
+			  bool can_resched)
+{
+	flush_cache_vunmap(addr, end);
+	__vunmap_range_noflush(addr, end, can_resched);
+	flush_tlb_kernel_range(addr, end);
+}
+
 /**
  * vunmap_range - unmap kernel virtual addresses
  * @addr: start of the VM area to unmap
diff --git a/mm/vmalloc.h b/mm/vmalloc.h
index 4ec114a75f04..4406a1c5b1e9 100644
--- a/mm/vmalloc.h
+++ b/mm/vmalloc.h
@@ -47,4 +47,7 @@ void vunmap_range_noflush(unsigned long start, unsigned long end);
 void __vunmap_range_noflush(unsigned long start, unsigned long end,
 			    bool can_resched);
 
+void vunmap_range_nokmsan(unsigned long start, unsigned long end,
+			  bool can_resched);
+
 #endif /* __MM_VMALLOC_H */
-- 
2.25.1


