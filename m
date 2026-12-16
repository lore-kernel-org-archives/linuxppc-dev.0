Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D75606A692
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDCCfgLZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqQ1D29qyz3fSV;
	Thu, 17 Dec 2026 07:06:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451616;
	cv=none; b=Dme0bLzU4K6kZj+569exV5z8syw2N5QkSWh5zVhS9gRbQHCM3zmnCSkHU9ii7pO1nkz0Z15UXmlWcXLrXvhhxkjQv8HRwbO6Y8fcFemMkkiDdWgNOL2cAgP+uHmirqkJExWH585J0wHuRB8fLNSdUw6MwDlks7mIuZkfEkUF3NVJtF7kHjzF2sWFTL56b2lE0kOMB4sPk4+cN7xMGTjZ+Xhtd50CHwZ76AqmfJPZWEpk9ePUO/bVUTTOTwHXsWWVrUol3D0iI7YzYaOyvsEZVAOXlTuRd17sfQLivH0tREWFp/vYQ6E6E97j/kBjIo0b4zLQpe6mvyAQGIoZPQ9r7g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451616; c=relaxed/relaxed;
	bh=7N2xJLXzoqmSvjvZ0Bc3VSVnQi6dvF78VzUf+W7rkcM=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=XlpT0nbCIiim0yvJl+XQLucXjOOLpcIIxa4bUcxKCza/zF+LpIdZjxT3Jk9g5aHQgFAd6N/QCSaZ6XF/m59/e/GZx6/yZdATC5pLjn2oc5iiSL07jzRe0gqSI+ZZvhC2YnsmEmo2PqFP61Raku9YdP2d1XQfVY7E7IQP1iOrzm2Ahf9Cp2kn+pN/mOG/i8iFygFldF4yFTS4hs7+GJ7qvlK1RT9z+Cgz2kvfP95jhTod2eM327RVYQYkqk1/ichu/6z/UYDZRwZ3IZpvsdKQgez16qVLitPNJiF3uPpvdbfYBpwgiHLpNKqbdaHK4WavANi5w/PLVE864BtRLlpk5A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDCCfgLZ; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDCCfgLZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqQ1C4FQSz3fSS
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:06:55 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 18CEB43315;
	Wed, 16 Dec 2026 20:06:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEB1B1F0156B;
	Wed, 16 Dec 2026 20:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451614;
	bh=7N2xJLXzoqmSvjvZ0Bc3VSVnQi6dvF78VzUf+W7rkcM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FDCCfgLZVhfAKVUaXxJfYqvXlbdCOpAlpxw+GS/64W1GBqsIl6oypWl+AqY2b6XqT
	 AcezhnkTbtcc2NN7uQB8Y/1vwqRGRsJx5YqTXHE8axkyqB/0F0mT19bVpXaR0RFaaW
	 h7FzX04S1jFMSI9XoYU+p7nP/3nCTx514eyQPNC7GhU+dvH/04gCzOaomrW4FEBNF5
	 o7YszJVzPoS3LPuptM1xZp/G/X72aSd/aMOlLLhfd+6wsP3dB01vGh2pL31I6qEEhy
	 qfZL+CiJ09ZWwCmDkz30hvYYW760gs3S8+vwu4+Kr5RRVicW6bHq9qa0RxHVRQCe5i
	 ij09w9UaQqzqA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:14 +0100
Subject: [PATCH 14/28] mm/khugepaged: don't collapse anonymous memory in a
 reaped mm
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
Message-Id: <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653; i=david@kernel.org;
 h=from:subject:message-id; bh=gA1Rt/0maGgSDGz7C39t0WyRACv6Ca3u39pSulNV8eM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jX432Tnl94550Dqu5SnaxWZSowv7ZpzhVHd84bmh
 aV2fxbodZSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCR1t0MfwUuW77PSozKN/e+
 +kDwwXwWro8GU/ujrI68t5aZv9Rsdhkjw9xFkvOPN31On8By/egfx7czeFb12iY6nGJnWnRnJkf
 bKR4A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We recently taught various places to check for unstable address spaces
before populating empty page table entries in CoW mappings.

However, collapse_huge_page() doesn't check MMF_UNSTABLE yet.
MADV_COLLAPSE can currently collapse in a completely empty PTE table,
effectively placing a zeroed THP. Consequently, anybody still accessing the
MM reads zeroes instead of failing.

Let's fix it by checking vma_may_populate_pgtable() in
hugepage_vma_revalidate().

Note that checking under the mmap lock in write mode is sufficient.
Collapsing file mappings already checks under the PMD table lock in
do_set_pmd().

This has low urgency, as the target MM is about to go away anyway. No
need to CC stable.

Fixes: 62b98015d988 ("mm: enable khugepaged anonymous collapse on non-writable regions")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 1c9fb79abd627..3a43063077ad5 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -26,6 +26,7 @@
 #include <linux/pgalloc.h>
 #include <linux/backing-dev.h>
 #include <linux/cleanup.h>
+#include <linux/oom.h>
 
 #include <asm/tlb.h>
 #include "collapse.h"
@@ -1053,6 +1054,8 @@ static enum scan_result hugepage_vma_revalidate(struct mm_struct *mm, unsigned l
 	*vmap = vma = find_vma(mm, address);
 	if (!vma)
 		return SCAN_VMA_NULL;
+	if (!vma_may_populate_pgtable(vma))
+		return SCAN_ANY_PROCESS;
 
 	/*
 	 * We cannot collapse VMA regions that do not span the full PMD. This is

-- 
2.56.1


