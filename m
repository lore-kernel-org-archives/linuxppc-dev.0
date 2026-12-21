Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B0F606A33A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NH9rnr5X
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtJ1q6vtdz30hq;
	Mon, 21 Dec 2026 23:47:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25" arc.chain=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797849826;
	cv=pass; b=Q8R5UZZLkQsA4iTYHsvLHWuFHrS1I/dkS1yH0yAyK5fbZdWh3EX+AmkoUvVpjqAHC/5M/qHutXIgrI+fpWy8uk/HDK0bBjW5XxMrW3MIaKSdJ78/B9sbsFBBVwouL/O0F7jvVPnOWGisChY1nRNHSYZ1RiGDUzaORzPPIivNiZ8tLFC0P/qJ/LI6jHc+kDWCnBuU9oilbtPHeyf+70QFNUsHZE8C9NefDU/tmEgT3SkrUOKlPE9R4mihX1ErcX2H7dG134hqzPwwjY0Bhe7QJ6BMYOE1fJLUyaD79FiZyc3RrLVrsUGkz27FnDPPYpKV3ttmcTe2yN4skkguQW6zyw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797849826; c=relaxed/relaxed;
	bh=9gjLiUtOwTewDK72yRRM2VTfdts5fnWlskZ5dkFIxos=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=i/sGN2ofsryfpJPFkMMbHG3tvOcJL2ag21xCHU9iaa8GhBims5M5cjgOl/8HFg/E0bDflGh/7YWgrURbF2aAo0WmWLOqVPdA1sqta32oDMO4AyniEGDzzl0rJ6NWJK//0QO5slNUV9evesNtZ0y4QW5lrynot83Vlruadt6UpqzSx6KKqFOP8oULHEXMnQmI29+T4zieWoWYdtFTrYVaGVk5twMQXj9XH48z/ovl8VY45E3y0ohQtCZ/Z1imM1u1HJNjkGeho/EfldsL6E4u+DVzIXbGGNx0QLjokRS9mi0qILkMXyIQuz6KTkuqbu+zEO3R6iNl7QBd6/ZoyTYTrA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NH9rnr5X; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=devnull+pavee.zheng.gmail.com@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NH9rnr5X;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=devnull+pavee.zheng.gmail.com@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtFH43qM3z3bSw
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 21:43:44 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 40A3944E1C;
	Mon, 21 Dec 2026 10:43:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849822;
	b=foBNdb9DZUmbmUQEjH7ZEO/lC+4pGyMJ6hTaIhi74lkLP61XjEaBt0r7nzK+yIqGFzU+
	 sbhqO1xFztjlTg3W4VKJ4U2wwko7so7gqoeLjPb4N3TlqccDbWgAEFhXbmI4G7DxN2yro
	 fx47grEjigSIg2/x4PnVQ6aEuq8h9kld5PAyc5u8P6JBzLRh5FFWM8m+6jWCi+ZvHprRh
	 k3m5wdLG5o0kwYTDIHJfwwuqSE3MCLc/KyBF3k4/vCHVVHt+dJUcz/Y5Lr2p3az0iq+5d
	 nsEDuKqM4hwWyqzZTwe0wdMTl5SdB/lsK1sjJxAqhyg5rItp32+OZo7oHdZz7UXqXhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9gjLiUtOwTewDK72yRRM2VTfdts5fnWlskZ5dkFIxos=;
	b=FYi6Vn6VRH8B0VHMndPXVfW7kTdO5rd3zHd29FOzhW6Iz0uDgcgrJ1H8a1MwSA71xzKy
	 7r6t1MtUcw29QGBoimTpVmltZM+jhxa6FjQk0Cbs1L17P+pEptu52UjkH0LAZnfQ7AggQ
	 6iHk6A226b08uu2InA3k3bLXNnT6T1O39dfesKHXE6kuAxyNBle9NOudL9hQ5hmdVodjB
	 bANDPy0qR/FNlGkbGsQqdxBwforrcXUe1CSN8KIwUc8l6mK/tl0DLQW32I6sY0iE/Bqqa
	 1D/ChuRmj8M4KiqolP0P5/GwJUhkAgxCnzjI4wXTf3jGxSAhPqNebSqxMdr+sfRE2pA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B90B91F000DB;
	Mon, 21 Dec 2026 10:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849822;
	bh=9gjLiUtOwTewDK72yRRM2VTfdts5fnWlskZ5dkFIxos=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NH9rnr5XN00JT8PHPCYsyCBtUfYW6/R9ntBGpj6OqBlpUVPc9P2I80td7K/gD3fbX
	 Q30X1GVdjY1Z75xFoAT47O8ZevDL4k5yZqb3TorFxig6pSjf7JoKnvtPUWIBDjf+8Z
	 pXsCiyzCTBvY0Tjx4TX9p0AulEnT3RdB7R1AL9ljHNOKZfayummaSWSzAm+4dvH6Ji
	 iU3chT1UuXIxnV+VGlzhXlV3dm6Bd6U+SRJpaNxaSrvIVhaMCC7oO/YcmBbJvnba14
	 MZpnTj0WP+Q1cIcwGiqRIU8k2ZOC2qG6fvtAEglnYcBr+UY1CdpT/tzIHqYyidmI+0
	 6gHcfJc1EoSrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F487561AA;
	Mon, 21 Dec 2026 10:43:39 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:43:36 +0800
Subject: [PATCH 1/5] mm/gup, hmm: honor pud_protnone() on huge PUDs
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
Message-Id: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-1-ad2d165c88a4@gmail.com>
References: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
In-Reply-To: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>, 
 Guillaume Morin <guillaume@morinfr.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, 
 Martin Schwidefsky <schwidefsky@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-s390@vger.kernel.org, linux-arch@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849817; l=8443;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=eId6aOrzazt9kBjSkRvkQ1EwMBy920JMa7lJ5tgykro=;
 b=CGUAUD9Sqp0ylHgD+ajHT+raE3X6eZFGvuUivUgevbotFT8bE+KjopbxJTlCstph5s4CdxW/2
 6I4L+AjPQ6QDFbi4auIgyMWR6Sh+X6NfN+l9b8DZVrGx9K46FkT+/LU
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pavee Zheng <pavee.zheng@gmail.com>

Huge PUD lookup paths in GUP and HMM lack the PROT_NONE checks that PTE
and PMD paths perform:

- gup_fast_pud_leaf() does not reject PROT_NONE PUDs before calling
  pud_access_permitted(). Architectures that inherit the generic
  pud_access_permitted() fallback (pud_present(pud) && (!write ||
  pud_write(pud))) therefore allow non-FOLL_FORCE read GUP-fast to
  return PROT_NONE huge PUD pages. On s390, 2 GiB (PUD_SIZE) HugeTLB
  PROT_NONE entries set _REGION3_ENTRY_PRESENT | _REGION3_ENTRY_LARGE
  with _REGION3_ENTRY_READ clear, so read GUP-fast already bypasses
  PROT_NONE; riscv is likewise exposed once its pud_present() treats
  PROT_NONE PUDs as present.
- follow_pud_mask() and follow_huge_pud() do not check pud_protnone()
  against gup_can_follow_protnone(), allowing slow GUP to bypass
  userfaultfd RWP protection on present PROT_NONE PUD leaves (such as
  1 GiB HugeTLB pages on arm64, and on x86/riscv once pud_present()
  treats PROT_NONE PUDs as present).
- pud_to_hmm_pfn_flags() does not exclude PROT_NONE entries; exclude
  them for defensive consistency with pte_to_hmm_pfn_flags() and
  pmd_to_hmm_pfn_flags() (HugeTLB VMAs walk via
  hmm_vma_walk_hugetlb_entry() and change_huge_pud() does not currently
  install PROT_NONE entries on accessible VMAs).

Define pud_protnone() for all architectures implementing
CONFIG_ARCH_HAS_PTE_PROTNONE (arm64, loongarch, powerpc, riscv, s390,
and x86) together with a generic fallback in include/linux/pgtable.h
that does not depend on CONFIG_TRANSPARENT_HUGEPAGE. Wire pud_protnone()
into follow_pud_mask(), follow_huge_pud() (before
can_follow_write_pud(), matching follow_page_pte()),
gup_fast_pud_leaf(), and pud_to_hmm_pfn_flags(). In follow_pud_mask(),
return NULL rather than no_page_table() so FOLL_DUMP does not skip
populated private 1 GiB HugeTLB pages under VM_UFFD_RWP, matching
follow_page_pte().

Backports prior to commit c6f11553c067 ("mm: decouple protnone helpers
from CONFIG_NUMA_BALANCING") must define pud_protnone() unconditionally
(not gated on CONFIG_NUMA_BALANCING) on architectures that inherit the
generic pud_access_permitted() fallback (in particular s390 and riscv,
where riscv defconfig disables CONFIG_NUMA_BALANCING), so that
gup_fast_pud_leaf() cannot bypass PROT_NONE when CONFIG_NUMA_BALANCING
is disabled.

Fixes: 1a42010cdc26 ("s390/mm: convert to the generic get_user_pages_fast code")
Fixes: 7974c238531b ("mm: handle VM_UFFD_RWP in khugepaged, rmap, and GUP")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 arch/arm64/include/asm/pgtable.h             |  5 +++++
 arch/loongarch/include/asm/pgtable.h         |  5 +++++
 arch/powerpc/include/asm/book3s/64/pgtable.h |  5 +++++
 arch/riscv/include/asm/pgtable.h             |  5 +++++
 arch/s390/include/asm/pgtable.h              |  6 ++++++
 arch/x86/include/asm/pgtable.h               |  6 ++++++
 include/linux/pgtable.h                      |  5 +++++
 mm/gup.c                                     | 10 ++++++++++
 mm/hmm.c                                     |  2 +-
 9 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 4ed6c2cd91b3..635199b5180a 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -534,6 +534,11 @@ static inline int pmd_protnone(pmd_t pmd)
 {
 	return pte_protnone(pmd_pte(pmd));
 }
+
+static inline int pud_protnone(pud_t pud)
+{
+	return pte_protnone(pud_pte(pud));
+}
 #endif /* CONFIG_ARCH_HAS_PTE_PROTNONE */
 
 #define pmd_present(pmd)	pte_present(pmd_pte(pmd))
diff --git a/arch/loongarch/include/asm/pgtable.h b/arch/loongarch/include/asm/pgtable.h
index 9a62b87c246d..5edf8683a94e 100644
--- a/arch/loongarch/include/asm/pgtable.h
+++ b/arch/loongarch/include/asm/pgtable.h
@@ -628,6 +628,11 @@ static inline long pmd_protnone(pmd_t pmd)
 {
 	return (pmd_val(pmd) & _PAGE_PROTNONE);
 }
+
+static inline long pud_protnone(pud_t pud)
+{
+	return (pud_val(pud) & _PAGE_PROTNONE);
+}
 #endif /* CONFIG_ARCH_HAS_PTE_PROTNONE */
 
 #define pmd_leaf(pmd)		((pmd_val(pmd) & _PAGE_HUGE) != 0)
diff --git a/arch/powerpc/include/asm/book3s/64/pgtable.h b/arch/powerpc/include/asm/book3s/64/pgtable.h
index dff8790a047d..2a427d8d0b47 100644
--- a/arch/powerpc/include/asm/book3s/64/pgtable.h
+++ b/arch/powerpc/include/asm/book3s/64/pgtable.h
@@ -1065,6 +1065,11 @@ static inline int pmd_protnone(pmd_t pmd)
 {
 	return pte_protnone(pmd_pte(pmd));
 }
+
+static inline int pud_protnone(pud_t pud)
+{
+	return pte_protnone(pud_pte(pud));
+}
 #endif /* CONFIG_ARCH_HAS_PTE_PROTNONE */
 
 #define pmd_write(pmd)		pte_write(pmd_pte(pmd))
diff --git a/arch/riscv/include/asm/pgtable.h b/arch/riscv/include/asm/pgtable.h
index 07ccacd51ab5..8c5baf3e695c 100644
--- a/arch/riscv/include/asm/pgtable.h
+++ b/arch/riscv/include/asm/pgtable.h
@@ -545,6 +545,11 @@ static inline int pmd_protnone(pmd_t pmd)
 {
 	return pte_protnone(pmd_pte(pmd));
 }
+
+static inline int pud_protnone(pud_t pud)
+{
+	return pte_protnone(pud_pte(pud));
+}
 #endif /* CONFIG_ARCH_HAS_PTE_PROTNONE */
 
 /* Modify page protection bits */
diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index 2d5c2ab06de9..175549b37f57 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -842,6 +842,12 @@ static inline int pmd_protnone(pmd_t pmd)
 	/* pmd_leaf(pmd) implies pmd_present(pmd) */
 	return pmd_leaf(pmd) && !(pmd_val(pmd) & _SEGMENT_ENTRY_READ);
 }
+
+static inline int pud_protnone(pud_t pud)
+{
+	/* pud_leaf(pud) implies pud_present(pud) */
+	return pud_leaf(pud) && !(pud_val(pud) & _REGION3_ENTRY_READ);
+}
 #endif /* CONFIG_ARCH_HAS_PTE_PROTNONE */
 
 static inline bool pte_swp_exclusive(pte_t pte)
diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtable.h
index a27708212187..e239ef3e5b79 100644
--- a/arch/x86/include/asm/pgtable.h
+++ b/arch/x86/include/asm/pgtable.h
@@ -1001,6 +1001,12 @@ static inline int pmd_protnone(pmd_t pmd)
 	return (pmd_flags(pmd) & (_PAGE_PROTNONE | _PAGE_PRESENT))
 		== _PAGE_PROTNONE;
 }
+
+static inline int pud_protnone(pud_t pud)
+{
+	return (pud_flags(pud) & (_PAGE_PROTNONE | _PAGE_PRESENT))
+		== _PAGE_PROTNONE;
+}
 #endif /* CONFIG_ARCH_HAS_PTE_PROTNONE */
 
 static inline int pmd_none(pmd_t pmd)
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index b920984c4c4b..c4aa33f55326 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -2181,6 +2181,11 @@ static inline int pmd_protnone(pmd_t pmd)
 	return 0;
 }
 
+static inline int pud_protnone(pud_t pud)
+{
+	return 0;
+}
+
 #ifndef PAGE_NONE
 #define PAGE_NONE ({ BUILD_BUG(); (pgprot_t){0}; })
 #endif
diff --git a/mm/gup.c b/mm/gup.c
index 00e61a5aebcf..8d081a47f102 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -746,6 +746,9 @@ static struct page *follow_huge_pud(struct vm_area_struct *vma,
 
 	assert_spin_locked(pud_lockptr(mm, pudp));
 
+	if (pud_protnone(pud) && !gup_can_follow_protnone(vma, flags))
+		return NULL;
+
 	if ((flags & FOLL_WRITE) &&
 	    !can_follow_write_pud(pud, pfn_to_page(pfn), vma, flags))
 		return NULL;
@@ -1047,6 +1050,9 @@ static struct page *follow_pud_mask(struct vm_area_struct *vma,
 	if (!pud_leaf(pud))
 		return follow_pmd_mask(vma, address, pudp, pud, flags, page_mask);
 
+	if (pud_protnone(pud) && !gup_can_follow_protnone(vma, flags))
+		return NULL;
+
 	ptl = pud_lock(mm, pudp);
 	pud = *pudp;
 	if (unlikely(!pud_present(pud))) {
@@ -3128,6 +3134,10 @@ static unsigned long gup_fast_pud_leaf(pud_t orig, pud_t *pudp,
 	struct folio *folio;
 	unsigned long nr_pages, i;
 
+	/* See gup_fast_pte_range() */
+	if (pud_protnone(orig))
+		return 0;
+
 	if (!pud_access_permitted(orig, flags & FOLL_WRITE))
 		return 0;
 
diff --git a/mm/hmm.c b/mm/hmm.c
index 9871d3c3cd07..2f09a54151cc 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -481,7 +481,7 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 static inline unsigned long pud_to_hmm_pfn_flags(struct hmm_range *range,
 						 pud_t pud)
 {
-	if (!pud_present(pud))
+	if (!pud_present(pud) || pud_protnone(pud))
 		return 0;
 	return (pud_write(pud) ? (HMM_PFN_VALID | HMM_PFN_WRITE) :
 				 HMM_PFN_VALID) |

-- 
Git-157)



