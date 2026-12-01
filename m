Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E84606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QxL20wDS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdzst0Y5Sz3cZc;
	Tue, 01 Dec 2026 22:57:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::52a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796126274;
	cv=none; b=YpTwcsTSOzPooocI6jPYculzh3rt7gKSClqevRLo7ZuP/JEfX1HDJFtHx+N+2+I/JYrYR2uJNXCEdruZ7GBatpN25V6CHh4mBrXAVZp3EUZEyRupVmfUPytg14+iDpyE2zAzCNTn97OBB2WnjYsD1H9p72Tg9BkzkBc4+2C9h3DvPKwF1AmudZMjHLpcbXFRRSgsCkWxhNco8R1P3ZG/wcHsbWrbngCnqm0kcrKPe3Lj168mnUg0fAb/GJF6d4uMrbiePuciwODR7E6bgEzjCD3ejw8aR4x02JDwIma9ukZ/0VQvmp5dBsFvKnq2eBUKcPYETzsgXZDb5KTxv0SPXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796126274; c=relaxed/relaxed;
	bh=LvjNig2B+vCnjy3eer2Jo7NC4ikqOFlCRxR+Pi/aims=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=lfRIBGC7TcQMpcZd7SoofHDVPTIz0OxX5QGGsi73I7kEnvNoLMC6fdWv9Hgl+yGte7d5/1riIaqyF5DswYzQ51K7KjJX9BPW57TCnPDW5VWy9NM4CWBL0m3fTA8otrKTm1tLL5dnPJMuhUSGV59di9YatLv4zC/GOAO52Sb9sL22UbxhrfB44Gl+/vvxYp7FKgZiOk3DlmM0F8Wj2d7oCuxMZR0sZG8qmwaUEPA7dr9YiN9CQPik0DAed0Mncmy+OLj2jLJZ0dg75C3+oNDvwnrGA2qrlH3opwkzV7qLVXjpLKxyT++tYjxJ0mja5Qu8n3+qQoS1Mrb1Et1bQK4Ndw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com; dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QxL20wDS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::52a; helo=mail-pg1-x52a.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org) smtp.mailfrom=bytedance.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=QxL20wDS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bytedance.com (client-ip=2607:f8b0:4864:20::52a; helo=mail-pg1-x52a.google.com; envelope-from=songmuchun@bytedance.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x52a.google.com (mail-pg1-x52a.google.com [IPv6:2607:f8b0:4864:20::52a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdzss36Xyz3cHS
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 22:57:53 +1100 (AEDT)
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-cddc597d062so7002284a12.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 03:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126271; x=1796731071; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LvjNig2B+vCnjy3eer2Jo7NC4ikqOFlCRxR+Pi/aims=;
        b=QxL20wDSexBBSJmeEcxzTjTuq+bSwPS1hWZb9LsnLYQsBwj0dzV68RZHmr5saVAbgO
         t26F3/d2sZZpDYCUyEE5OI4R6bfiZ6suKTTW5QsS8lCLk3PJ4nq1mF67ovK5ntT8DYcV
         VeyvVXfcgtep37YrAP+25Fi2f+S/CuZTqqC8MQyK0HIc9flutJBhKHMp98ExNdS8UG9f
         6EXSpS27pV0SaA24a02RbaCy0P21rQIQUrdjycEsQRXFyhwT+f9rJUyeml+7dXlPkS9R
         JTtf8l765NhvMHbYBN9bJMBOQ2UDawR7qC7Tjpy/UepKnFig+w8baIc+64zDfCrO8w0Y
         dnyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126271; x=1796731071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LvjNig2B+vCnjy3eer2Jo7NC4ikqOFlCRxR+Pi/aims=;
        b=y2cCf7OjGNgybWWOTDoGOEmodsJGtlYl/8RRGQj0Ts1GtZgsOmtLU1VM7eZO4+ZvNT
         axz6MJ+rTOquUlfZs+XI8Z7m3udUTdlJ2Fh7kx24bHi660AaFxcUU0KPC6ONvKEJ3D5K
         FjR9weyx5ytAP54HUVoShpPymc9OSkXU4wOpgpDH31YMgjakx/aZQXCXwgwW2+HO8tJt
         YQZ7+gnnQ9HztPo/fVRIrqBr6r7LluGQMvU0b9k9GAmaXo0jnH8RB1nPkNqAenf80WlI
         mGbrGiNRI34zA4W9S0zHp4+AP3WQo1p8KTEwV7hGzPMJLtk80DKe4R1eskwOZdIWq6Hz
         O4ZQ==
X-Forwarded-Encrypted: i=1; AL+hErGe89ZiXApKI1k7hHiJAU/ZEi4A6AEPfPdc5Fo7zPMx/874JrULjv5bfYqAoctQPZodc2oBiY20xAF6yxE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9YIWB+9tCKYlJv9F02XsN3XvNDNLnKAxli5m9DickKSGN3IE/N
	M0E60zBy8DhXbzY8Ui80v5nfV+TLJHZZurfW7Y+lv8Mgi/iHOeGPXEkxBv5V6iScGD8=
X-Gm-Gg: AZFdTZe7fqooP9u/dhGvsI2UnvZ3+PQpAmbgyG0PY9JQyO/u1yUcEVwM6L2FN63d0j/
	W04/IZ+ULZD9M9NzNvuudT+vr9gL4Y5lBEylFmY1n5MaNc0kw/VlQaWodl57MHqQSzSsf0ZABeg
	krRtjYYE5AkCBVumpS0X2J7ENeQat1qYfTx7iKl/E2aZvt2dpFHRR+a4A66LQRIClfn7JaEWzXE
	x6aBWubXhSITJv3W03T8vId+u4iJyVGHBEScaCJGQqLOOs/v6tH/sPC/XfiOFgr6shOE8vnvS/V
	Xd+ZIJ5O8coaU9OBEz7yM3p6BCQZRkN62etNJA6OXLmY/3rXaTyo+FqYXoYlH+lvEZWpoEEALUe
	6mGIv7ajBbXYFaZWLHODpSSAcaR72+rlYMRZtM6f9FgEdN4LjEERsqO7mbn0fu8AYkttopcD2MO
	hOV/jLk5tRUy7++TWwav7JlVlANSCXDB7vqsr/EmrS478WvVuDdPEvrwVqGvIVwoc0r11k4lTo4
	5rtAWBK6L6xRLtcTmrTghd8oHofrr0BJrhQGJBDA217j+JEU86WvXCp7f1193rav8+Wsn4pKS7m
	ZR57dLE9doRrms5O7Vc0OVK418YFpAicPbZhDFfPJe+rMGM44pU=
X-Received: by 2002:a17:903:3783:b0:2ed:379:1596 with SMTP id d9443c01a7336-2f03f1cf700mr428892625ad.19.1796126271030;
        Tue, 01 Dec 2026 03:57:51 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:57:50 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 1/7] mm/sparse-vmemmap: use page-table constructors for runtime tables
Date: Tue,  1 Dec 2026 19:56:45 +0800
Message-ID: <20261201115651.3400202-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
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

Runtime page-table pages are expected to pass through matching
constructors and destructors. The generic sparse-vmemmap path instead
allocates intermediate tables with vmemmap_alloc_block(), leaving even
runtime tables constructor-free.

This mixed lifecycle has already required NR_PAGETABLE teardown fixes on
x86-64, arm64, and RISC-V. Use the standard page-table allocators once
slab is available, while retaining memblock allocation for early tables.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/sparse-vmemmap.c | 90 ++++++++++++++++++++++++++++++---------------
 1 file changed, 60 insertions(+), 30 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 51fa77982ca5..5224eb4d8cf0 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -150,17 +150,6 @@ int __meminit section_nr_vmemmap_pages(unsigned long pfn, unsigned long nr_pages
 	return 0;
 }
 
-static void * __meminit vmemmap_alloc_block_zero(unsigned long size, int node)
-{
-	void *p = vmemmap_alloc_block(size, node);
-
-	if (!p)
-		return NULL;
-	memset(p, 0, size);
-
-	return p;
-}
-
 #ifdef CONFIG_VMEMMAP_OPTIMIZATION
 #define VMEMMAP_OPTIMIZATION_NR_ORDERS	(MAX_FOLIO_ORDER - VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
 
@@ -317,15 +306,32 @@ static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, in
 	return pte;
 }
 
+static __ref void *vmemmap_pgtable_alloc(int node)
+{
+	void *pgtable = memblock_alloc_try_nid_raw(PAGE_SIZE, PAGE_SIZE,
+						   __pa(MAX_DMA_ADDRESS),
+						   MEMBLOCK_ALLOC_NOLEAKTRACE,
+						   node);
+	if (!pgtable)
+		panic("Failed to allocate page table for vmemmap\n");
+	memset(pgtable, 0, PAGE_SIZE);
+
+	return pgtable;
+}
+
 static pmd_t * __meminit vmemmap_pmd_populate(pud_t *pud, unsigned long addr, int node)
 {
 	pmd_t *pmd = pmd_offset(pud, addr);
 	if (pmd_none(*pmd)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		kernel_pte_init(p);
-		pmd_populate_kernel(&init_mm, pmd, p);
+		if (slab_is_available()) {
+			if (!pte_alloc_kernel(pmd, addr))
+				return NULL;
+		} else {
+			pte_t *pte = vmemmap_pgtable_alloc(node);
+
+			kernel_pte_init(pte);
+			pmd_populate_kernel(&init_mm, pmd, pte);
+		}
 	}
 	return pmd;
 }
@@ -334,11 +340,19 @@ static pud_t * __meminit vmemmap_pud_populate(p4d_t *p4d, unsigned long addr, in
 {
 	pud_t *pud = pud_offset(p4d, addr);
 	if (pud_none(*pud)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		pmd_init(p);
-		pud_populate(&init_mm, pud, p);
+		pmd_t *pmd;
+
+		if (slab_is_available()) {
+			pmd = pmd_alloc_one(&init_mm, addr);
+			if (!pmd)
+				return NULL;
+		} else {
+			pmd = vmemmap_pgtable_alloc(node);
+			pmd_init(pmd);
+		}
+
+		smp_wmb(); /* See comment in pmd_install(). */
+		pud_populate(&init_mm, pud, pmd);
 	}
 	return pud;
 }
@@ -347,11 +361,19 @@ static p4d_t * __meminit vmemmap_p4d_populate(pgd_t *pgd, unsigned long addr, in
 {
 	p4d_t *p4d = p4d_offset(pgd, addr);
 	if (p4d_none(*p4d)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		pud_init(p);
-		p4d_populate_kernel(addr, p4d, p);
+		pud_t *pud;
+
+		if (slab_is_available()) {
+			pud = pud_alloc_one(&init_mm, addr);
+			if (!pud)
+				return NULL;
+		} else {
+			pud = vmemmap_pgtable_alloc(node);
+			pud_init(pud);
+		}
+
+		smp_wmb(); /* See comment in pmd_install(). */
+		p4d_populate_kernel(addr, p4d, pud);
 	}
 	return p4d;
 }
@@ -360,10 +382,18 @@ static pgd_t * __meminit vmemmap_pgd_populate(unsigned long addr, int node)
 {
 	pgd_t *pgd = pgd_offset_k(addr);
 	if (pgd_none(*pgd)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		pgd_populate_kernel(addr, pgd, p);
+		p4d_t *p4d;
+
+		if (slab_is_available()) {
+			p4d = p4d_alloc_one(&init_mm, addr);
+			if (!p4d)
+				return NULL;
+		} else {
+			p4d = vmemmap_pgtable_alloc(node);
+		}
+
+		smp_wmb(); /* See comment in pmd_install(). */
+		pgd_populate_kernel(addr, pgd, p4d);
 	}
 	return pgd;
 }
-- 
2.54.0


