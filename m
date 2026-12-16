Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AB3606A68F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkxDibMy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqPzn617lz3fNv;
	Thu, 17 Dec 2026 07:05:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451541;
	cv=none; b=AqYv2UiptFNFTRcOyjZ5LrvdzfnXsRxjmZVlQkgU6VfQRi+dH6lSBa8vOJvKZE0QNa/Rs/DZKD22hQnbpZ32cK3SgruZPsjwPFzQY7YrZRVOxhmP3nF6Fl4bLEGZn/ScGHFWItNlhsyaFSnrTbyn+dRzgo+wn9PEDA1JVrbVBOoiFokWdxZd1MKh9Fi/ebPGXCrl7I5OCJkvrnkj1a7JEgac5W+WkHyeFquAF9DWelTO0Xvm20MvTktJboQg2AWyyzDcVt0XdTXG7RvtO4oNeqd0+OiOIj2P5mUpYOPhPxzOixn+QLqUagyveLuXfRiuwRJPy35gY/W82wcpoORjqw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451541; c=relaxed/relaxed;
	bh=eT8MK9gdFvt8uqQPwKMk9UU/YCjEXf/LXzjTy7tyKLA=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=iLw+qNwyDq9KsgayzguQpARQ4K3dtgzLxJh1zcf+5fzqmqk+4sJjMEIhVCVzR58aiNTSGf3DdBfb7TNzGCq1WmaHpRqrWEih1z6eUYm4vKdDFmcDw2V6TpNVA3HaLXyyO46Dw6/CX6r+7IXDrOndpibMHYgmyFRkX6+Fr4lr3NKAj4unE66sCl7XguliMWVdLwa4NBbrsvGEHxVvgHXGPunloMVaIh5AUyB0jh4/G5KhzBSVUuZ7/WDLOxdKdSb4UD3CWoB5h62XFj9fkLZDuj5cGAz5qjp+f1rOW+ChLUK/f4cQ8JMYKge+HkswrQiscibmH8zcvn8UU2st06R6tw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkxDibMy; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkxDibMy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqPzn054Hz3fNg
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:05:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1C50362ED6;
	Wed, 16 Dec 2026 20:05:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19C601F01562;
	Wed, 16 Dec 2026 20:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451538;
	bh=eT8MK9gdFvt8uqQPwKMk9UU/YCjEXf/LXzjTy7tyKLA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IkxDibMyGZJSa/elVS+5x4VkqkrFouQtaopBEL/a7P6ijgRSQGGZCuwNZwEI2O97w
	 SvKeX91NcGxYbGosvIkHaXRgm204aAYJ7o0vU4GPe30FMleW7p9I7xB+icsMdMbfad
	 IBE/0bFsHhm5u42QathRk4/f1FX5UWzRMhYOJMSFHWZeHOPwIUH+KZvZ2xW3NGisyQ
	 QLoPuaUGcSkDh3w2sqxgU9mPzEfMD4BM0YbGNTjsq7qmY44iz1Qg9o1bJDwrH3bYoi
	 j7ofrQ9G2d0ZglL0Y2YcT3rXmcOMpFtGMn0l6BZuNYlSeIzoktQfrAtx0srENa9gpF
	 mDL2drPX24yVA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:09 +0100
Subject: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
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
Message-Id: <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2616; i=david@kernel.org;
 h=from:subject:message-id; bh=lw/UQteH2uZMKUPXh0E5Ncg2jNSo+va/Pob8fqVPaOA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tXble2/dGDBTqcqk/7Dhvfsrpgc+XXK1MCs/OzTb
 2tWqOQVdpSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRT0wM/wwu8DVYnYgTL5mc
 9C+0bs6Sqte/Bd48eDdzx9uq8ikiv0UZ/nCYHJ6zg9/kfPwEmb1GicqiCmEb2g63H4pILeI7znF
 zOSsA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With merge_across_nodes disabled, stable_tree_search() inserts the stable
node of a KSM folio that was migrated to another NUMA node into the
stable tree of the new node.

If it finds an identical KSM folio and the migrated folio is mapped at
most once, it returns that KSM folio, so the caller will try merging
the migrated folio into it.

However, that never worked as intended: try_to_merge_one_page() always
fails for a KSM folio, because it has no anon_vma. While that wouldn't
be the end of the world, cmp_and_merge_page() already removed the rmap_item
from our stable node.

Consequently, the folio stays mapped without the stable node tracking
it, so rmap walks no longer find the mapping; it can no longer get
reclaimed, migrated, ... Further, the KSM statistics will be imprecise.

Reproduce in a VM with two NUMA nodes: merge two identical folios on node
0 and two on node 1, zap one of the mappings on node 1 and migrate the
remaining folio (mapcount == 1) from node 1 to node 0. After ksmd scanned
it, pages_shared drops from 2 to 1 and migrating the folio back to node 1
fails.

Let's fix it by always adding the stable node of a migrated KSM folio to
the chain, like we already do if it is mapped more than once.

This has low urgency, but let's CC stable.

Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/ksm.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index 251aa801483d2..58490a1a0e5e3 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -1975,18 +1975,13 @@ static struct folio *stable_tree_search(struct page *page)
 			new = &parent->rb_right;
 		else {
 			if (page_node) {
-				VM_BUG_ON(page_node->head != &migrate_nodes);
+				VM_WARN_ON_ONCE(page_node->head != &migrate_nodes);
 				/*
-				 * If the mapcount of our migrated KSM folio is
-				 * at most 1, we can merge it with another
-				 * KSM folio where we know that we have space
-				 * for one more mapping without exceeding the
-				 * ksm_max_page_sharing limit: see
-				 * chain_prune(). This way, we can avoid adding
-				 * this stable node to the chain.
+				 * We cannot merge a migrated KSM folio into
+				 * another KSM folio, so add its stable node to
+				 * the chain.
 				 */
-				if (folio_mapcount(folio) > 1)
-					goto chain_append;
+				goto chain_append;
 			}
 
 			if (!is_page_sharing_candidate(stable_node_dup)) {

-- 
2.56.1


