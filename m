Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63D7606A6A0
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ianO/MyC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ49627yz3fnF;
	Thu, 17 Dec 2026 07:09:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451769;
	cv=none; b=QSKt36OgxeoNSUhvjtZYvmRfw+G5tJgTRfoLFSpbaCMwaEdpfC22B4mUs/3NFhGuZfb/d4RcDhR73iJVUF26SfDPHQ6kZnNpWgJFtaXDor9frda2scaVsMW5U9GyTz3YLXIQKJaCszlm+NHqT3fOOPgFXSbmEZ6gj5tf66qe6eMcMlymuBHCXrHgcO1+MdmfhqxgrGrJfEfi2jXK+CTf3kow0U/yDdmOCDN0qypaG7HaxmZgFc8rC9gJgkIWVxUufWtvQWD84sr8ChRZy9p2HvIpsQ9Vp2kZ2V4kMuYwm63IsVjAaojRpp/h8gU14ehsEIvtQBtI64q/8T8DJI3MOA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451769; c=relaxed/relaxed;
	bh=6rUJd6bJOC3I5zSbdaLc1O24YKQLUXp/WJfCS9NTqLc=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=BnYYdaHRZIa6vbba5iVISbXoprt7AZIyy3WLUrKkGMC5rmTHrZVmrCpYCfrJGEZ+GvGZfpKbaRo9BvuP4kdKgBrqVC/UynxPVGATX/GEhunweHwOR3nS5fq0vghRpUpTfYlhVFAruVQMgD4v0X41b5sIRJUdRx9ByIMjW2ZLLLDnzx543Nqu19HUFd9U3zCea0Ck8Tun4DPYJnqpMEm4XtkEbp5lOeAtiZpZ7aYxwnhWb+6qdoPuEBZt7H1FHiW3f2AVGj8450sK/UadHmpikQ8BRTldzOioCVG8UtEdbKCs00GwrUp7dbTbkLtkCnhnurEL30jsHLL47UokmQIMzA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ianO/MyC; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ianO/MyC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ490LHKz3fnD
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:09:29 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0F5716111E;
	Wed, 16 Dec 2026 20:09:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58D381F00936;
	Wed, 16 Dec 2026 20:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451766;
	bh=6rUJd6bJOC3I5zSbdaLc1O24YKQLUXp/WJfCS9NTqLc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ianO/MyCaNQCB3mqnyLs6X9/i5VIayWPz4Fy1dkbpP3bI3EHkVSHTaJE48gC70rTk
	 PaCYS4HfUb8k61r15GYstP0/2b+f8pT+rFtuzHcNTxrN41ynKdnBIW+5yfHdfj7ZFR
	 eM1fOSLlj4k0cirNjjiM/hmiI7q3xUIIlF+HIQWfXHbaW9ETaVAkSRzolYXnd8wxYl
	 clIdQjByWh6XQS1/RsXF0YzJBT0bfA6b51zoCXnZ+geK+tu7ACsP+0o605NeunM6vz
	 L6vsUHEsMK+JcGocsFtOGoGBguI7MMRi9mF54T9ahUswJMtLYyYdkvCaiQNo4xhc81
	 k7cfSwKvp2AwQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:24 +0100
Subject: [PATCH 24/28] mm/memory: compute vmf.pmd after checking the PUD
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
Message-Id: <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1976; i=david@kernel.org;
 h=from:subject:message-id; bh=CuAF2MbMCLQo5dmBT+wXec18SpUsRdfCKzjx/aWGhd0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jXuYP5S+lJB3VHDwPxGhUD/hpA+a0NWpqndq/95h
 LS+4z3bUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwET+f2NkmHOzaK7GPp3tYopP
 Tn9SDOmPc5LrOFfxVuSqyO81vC3F5xj+R+X99lqw6+IRgTZpDvuJuw7+DZcMMO0oLHM10di+Xiy
 aBwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

In __handle_mm_fault(), pmd_alloc() computes vmf.pmd from the PUD entry,
and we only afterwards check through pud_trans_unstable() whether the PUD
entry actually points to a PMD table. Commit 625110b5e9da ("mm/memory.c:
fix a huge pud insertion race during faulting") added the check, but only
after computing vmf.pmd.

However, as page faults and some other operations (e.g., MADV_DONTNEED)
only hold the VMA or mmap lock in read mode, a PUD leaf (e.g.,
device-dax) observed by pmd_alloc() can get zapped and replaced by a PMD
table, for example, through a racing page fault, before we call
pud_trans_unstable(). Consequently, we would treat memory mapped by the
PUD leaf as a PMD table.

Let's fix it by computing vmf.pmd only after pud_trans_unstable()
observed a PMD table, which cannot go away while we hold the VMA or mmap
lock.

This has low urgency, as it is very hard to trigger and requires PUD
leaves. Still CC stable, as the fix is simple.

Fixes: a00cc7d9dd93 ("mm, x86: add support for PUD-sized transparent hugepages")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify code and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memory.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 94d9ef5135690..917dfcd041132 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6886,14 +6886,15 @@ static vm_fault_t __handle_mm_fault(struct vm_area_struct *vma,
 		}
 	}
 
-	vmf.pmd = pmd_alloc(mm, vmf.pud, address);
-	if (!vmf.pmd)
+	if (!pmd_alloc(mm, vmf.pud, address))
 		return VM_FAULT_OOM;
 
 	/* Huge pud page fault raced with pmd_alloc? */
 	if (pud_trans_unstable(vmf.pud))
 		goto retry_pud;
 
+	vmf.pmd = pmd_offset(vmf.pud, address);
+
 	if (pmd_none(*vmf.pmd) &&
 	    thp_vma_allowable_order(vma, vm_flags, TVA_PAGEFAULT, PMD_ORDER)) {
 		ret = create_huge_pmd(&vmf);

-- 
2.56.1


