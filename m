Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D72606A688
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6H1zPQF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqPzD28KNz3fM9;
	Thu, 17 Dec 2026 07:05:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451512;
	cv=none; b=UH8T8WfmQaCJF5AH0o8r65cQgcWWIRmC97XnBpvqvZP4Kfz73wscxcZlXG8TECkPbREA/MBDe/3y36PlNj+7ETWKzMxQ73+nJpfJjT8yjA2yR8kOMve5ZO0nFpnffg9x/cuH+Ps1GG3SYQNbLY1dCRKCG95UsaQ29SCJbM+Ps6NEKV4kFO7mckmgBXwskscrtD82wjopEoZjbOJ1QmsjyvOFdj9QPGiF3dzkcxVGhaqSrjKZQfeBisidgHb2/gunBU68P5roOAQbOR5bP7bSTx2uylMAu6cWG0dHHDGFpQkOrwgN18d4CpBuCj2WIKUYB7LBJBvMCAbCYEsQaXCA6w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451512; c=relaxed/relaxed;
	bh=38JzkfmN9GVtfv4j8RyvH67a2If2lhYkEK5KlSS81F0=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=Wn6yU7UrHq/WS09HrcY32+FCZjX1YZU3X2YegckFnWD71NOiztPfwNMtB5ndaDwPyuVttJuRIMExcn8Y7XqU4CIl+J1W1SVk9R5DSoGepZE1s/j3Ga08cBq2j2vzzgaVQf0YF4GUSnnB/xNJ7Kfetk/9WqBRNYccybwWfq7f6dibxEfrgSxaCqI3O2ZbZOu/J1Rq9WvKgvwuJpq4i/5ZxK938LXas8/cSUTxss6kkq1Yxv9slhAUiGpqj0YfqzWHHki65HUwgbUxTVkN0C5NDaYi6PJJR3kofp2DDDqadR0IYTLX4xJwVlVvjQMso2Wf22gyUiw03PFWoq5Vq+jTFw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6H1zPQF; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6H1zPQF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqPzC40wkz3fLW
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:05:11 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECB2843F2B;
	Wed, 16 Dec 2026 20:05:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAEB31F01562;
	Wed, 16 Dec 2026 20:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451509;
	bh=38JzkfmN9GVtfv4j8RyvH67a2If2lhYkEK5KlSS81F0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=f6H1zPQFCEliYsglj+ThwYq/IezEJsXg1/lZzZKyhmEyB81dpn8k2c3fTbdafgoFj
	 MrXQMJO87muTMccor5h1TYcJFphNbGI36oBErlylXynTLU4/QZPU7eOwcXyhdbBvbS
	 Fc+dgshi2xi7FU4OCUe52cwPU/cSHVXWio9iQH4II5I7uvsNFMGJ6pTXQsvS6EziYE
	 rk1xC3Rq3k8fEElqtKZhZhQA0cGBHaNnnaaXFWO6R1de0mOFjE8CsJHWrJu95obAT7
	 SoOYp4AeSKVwlj1h+tMYQaaMhPPec3hnSe0DB3RAmsLoM3DLFBWJs74mQSgC0PdhKz
	 FcT4iI+90gBUA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:07 +0100
Subject: [PATCH 07/28] mm/memremap: remove the KASAN shadow under the
 hotplug lock on errors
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
Message-Id: <20261216-fixes_core_4-v1-7-294d43c772ab@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2076; i=david@kernel.org;
 h=from:subject:message-id; bh=jtL928N+Y3qTirtCiWCsu/tcA0ggF8WAqF0nsTxPwjI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tXfe8XSq9x1+WWxSsoyjrN1ArO/vL0lMTFq4baDi
 y6FROz+1FHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBErNcwMiySijq9oSphV0pt
 juWbpoqLXeHPP6fe1bwrbDRv4qOe6fsZ/gq4rHzKdOuFpf/p6IVvvaPlTOdVdk/O/Xi7xtf9xD2
 ROTwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pagemap_range() adds the KASAN zero shadow for the range under the
memory hotplug lock, and pageunmap_range() removes it under that lock.

However, if arch_add_memory() fails, pagemap_range() drops the hotplug
lock before removing the shadow in the error path.

Consequently, kasan_remove_zero_shadow() can free page tables while ptdump
walks them, or modify them concurrently with other users of the hotplug
lock.

Let's fix it by removing the shadow right after arch_add_memory()
failed, before dropping the hotplug lock.

This has extremely low urgency and was not reproduced as the setup is
pretty special. No need to CC stable.

Fixes: 0207df4fa1a8 ("kernel/memremap, kasan: make ZONE_DEVICE with work with KASAN")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memremap.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/mm/memremap.c b/mm/memremap.c
index 96e61b93469fb..d5510b133a394 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -220,6 +220,12 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
 
 		error = arch_add_memory(nid, range->start, range_len(range),
 					params);
+		if (error) {
+			kasan_remove_zero_shadow(__va(range->start),
+						 range_len(range));
+			mem_hotplug_done();
+			goto err_kasan;
+		}
 	}
 
 	if (!error) {
@@ -233,7 +239,7 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
 
 	mem_hotplug_done();
 	if (error)
-		goto err_add_memory;
+		goto err_kasan;
 
 	/*
 	 * Initialization of the pages has been deferred until now in order
@@ -247,9 +253,6 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
 		percpu_ref_get_many(&pgmap->ref, pfn_len(pgmap, range_id));
 	return 0;
 
-err_add_memory:
-	if (!is_private)
-		kasan_remove_zero_shadow(__va(range->start), range_len(range));
 err_kasan:
 	pfnmap_untrack(PHYS_PFN(range->start), range_len(range));
 err_pfn_remap:

-- 
2.56.1


