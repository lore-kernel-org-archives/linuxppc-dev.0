Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE0C606A320
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 06:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hSUDFR8p
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqgXF5z2Kz30Vb;
	Thu, 17 Dec 2026 17:16:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::ef"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797488173;
	cv=none; b=MxaSk9knk6mGlJFrs+GKefwBaetFp/x3E8eXbi9b4hh+orD9HU4G0zYKEkX6frNc6OYcVh0yXU/caN14Drjh5wYcPS8tdh8cKyS1U+zSPTnF6VnfDBBrv21GBPyYk9+0qTqdaRNCnCJhd/h1eir8AeX9n5/rTBTCPu3fR13rcePMoA+K40SQ/4IZ2g6yLQJu0n4tKzVcOok+bQvQ4so3YLOW5MPBBjJbMXv5kIBdRTjdgNbNgJi0+7bRGzvxeIRG0/ohR8oxp9Ec9tkeqEfROmofqNJEXBa1JsHKna+ZTzBBzCXXTwynWjpW0Xh2dUVVlKsyiwCJBpGeId75SDfHKw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797488173; c=relaxed/relaxed;
	bh=Z8j2koAsjR5VLkUQH7e3MSyN15HjnnIDnZAk4kIfyqU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=BO17km6soOK0Tq/gwx0Py9X42L+ky9PZ5cMxPfs0gqNOu488tzz719YbQFHRl47Mxhqrfi43+vktwXzy0JCEBlOITsbDbxSsNYQFQI/KycBRH2zN4t3OWMB8bk5aIAmrvAEOGQ+AW2T5ADwoMRRDuvjFVZsv8r0g35LYoVx71kfoYn3KBNtLLsHE/t7HFgvZA6L/726z8FREwGjMNGeZ/XBTYs5fDFvb2SoUZQL2+Tf1Z9mlxmCVJNkZp42VfTEGV5gJjTRmA2yYi39Ja8QlLDuDWCjuUmnpvfFMJSJEVZxQ7LqvYmT7t8sM1xEAlqnyIYJmAax32E9j1+aFnIQjQw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hSUDFR8p; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::ef; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hSUDFR8p;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::ef; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-239.mta0.migadu.com [IPv6:2001:41d0:1004:224b::ef])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqgXB64tzz30VV
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 17:16:09 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=eVDPwLHbQMSqAYPO4CGxdSahotC8xY+HIMB9AQOWPDw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797488146; v=1; x=1798092946;
 b=hSUDFR8pVxihgERAwhKmN5TDwTNu20e4cRmGOU6U+LEeW2eU801xAGLf2l3WbgD4k4GcMQHo
 EAGdYvdV5JjBnqDBBJan9y/rZhk4VRHUCbJhc4Rp7btobI7riJ9RzjZprw4XCftdZe7FiEjBD/E
 cSzRHSLxFUBhN3hUwOfnoPs8=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 1613460a3e6866a4;
	Thu, 17 Dec 2026 06:15:45 +0000
X-Mizu-Trace-ID: 1613460a3e6866a4
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	akpm@linux-foundation.org,
	balbirs@nvidia.com,
	yang.yang29@zte.com.cn,
	xu.xin@linux.dev,
	ran.xiaokai@zte.com.cn,
	osalvador@suse.de,
	djbw@kernel.org,
	ryabinin.a.a@gmail.com,
	rppt@kernel.org,
	peterx@redhat.com,
	surenb@google.com,
	chengming.zhou@linux.dev,
	hughd@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	ssengar@linux.microsoft.com,
	wei.liu@kernel.org,
	namjain@linux.microsoft.com,
	mhklinux@outlook.com,
	romank@linux.microsoft.com,
	airlied@redhat.com,
	kraxel@redhat.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	anshuman.khandual@arm.com,
	vbabka@kernel.org,
	mhocko@suse.com,
	axboe@kernel.dk,
	dhowells@redhat.com,
	willy@infradead.org,
	jack@suse.cz,
	muchun.song@linux.dev,
	dave.jiang@intel.com,
	steven.price@arm.com,
	rakie.kim@sk.com,
	mgorman@suse.de,
	rientjes@google.com,
	aneesh.kumar@kernel.org,
	shikemeng@huaweicloud.com,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	vivek.kasireddy@intel.com,
	ljs@kernel.org,
	richard.weiyang@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into another KSM folio
Date: Thu, 17 Dec 2026 14:15:38 +0800
Message-ID: <20261217061538.60478-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 16, 2026 at 09:03:09PM +0100, David Hildenbrand (Arm) wrote:
>With merge_across_nodes disabled, stable_tree_search() inserts the stable
>node of a KSM folio that was migrated to another NUMA node into the
>stable tree of the new node.
>
>If it finds an identical KSM folio and the migrated folio is mapped at
>most once, it returns that KSM folio, so the caller will try merging
>the migrated folio into it.
>
>However, that never worked as intended: try_to_merge_one_page() always
>fails for a KSM folio, because it has no anon_vma. While that wouldn't
>be the end of the world, cmp_and_merge_page() already removed the rmap_item
>from our stable node.
>
>Consequently, the folio stays mapped without the stable node tracking
>it, so rmap walks no longer find the mapping; it can no longer get
>reclaimed, migrated, ... Further, the KSM statistics will be imprecise.
>
>Reproduce in a VM with two NUMA nodes: merge two identical folios on node
>0 and two on node 1, zap one of the mappings on node 1 and migrate the
>remaining folio (mapcount == 1) from node 1 to node 0. After ksmd scanned
>it, pages_shared drops from 2 to 1 and migrating the folio back to node 1
>fails.
>
>Let's fix it by always adding the stable node of a migrated KSM folio to
>the chain, like we already do if it is mapped more than once.
>
>This has low urgency, but let's CC stable.
>
>Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Cc: stable@vger.kernel.org
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---
> mm/ksm.c | 15 +++++----------
> 1 file changed, 5 insertions(+), 10 deletions(-)
>
>diff --git a/mm/ksm.c b/mm/ksm.c
>index 251aa801483d2..58490a1a0e5e3 100644
>--- a/mm/ksm.c
>+++ b/mm/ksm.c
>@@ -1975,18 +1975,13 @@ static struct folio *stable_tree_search(struct page *page)
> 			new = &parent->rb_right;
> 		else {
> 			if (page_node) {
>-				VM_BUG_ON(page_node->head != &migrate_nodes);
>+				VM_WARN_ON_ONCE(page_node->head != &migrate_nodes);
> 				/*
>-				 * If the mapcount of our migrated KSM folio is
>-				 * at most 1, we can merge it with another
>-				 * KSM folio where we know that we have space
>-				 * for one more mapping without exceeding the
>-				 * ksm_max_page_sharing limit: see
>-				 * chain_prune(). This way, we can avoid adding
>-				 * this stable node to the chain.
>+				 * We cannot merge a migrated KSM folio into
>+				 * another KSM folio, so add its stable node to
>+				 * the chain.
> 				 */
>-				if (folio_mapcount(folio) > 1)
>-					goto chain_append;
>+				goto chain_append;

Hm, what if alloc_stable_node_chain() fails?

We'd still end up removing the rmap_item from the stable node in
cmp_and_merge_page(), leaving us with a mapped KSM folio that
rmap_walk_ksm() can no longer find any mappings for ...

Can't we simply leave the stable node on the migrate_nodes list with its
rmap_items intact and retry on the next scan?

Cheers, Lance

> 			}
> 
> 			if (!is_page_sharing_candidate(stable_node_dup)) {
>
>-- 
>2.56.1
>
>

