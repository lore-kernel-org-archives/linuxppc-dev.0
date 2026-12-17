Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCBB606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 07:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbSbWNTM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqjfw1RvTz3bZs;
	Thu, 17 Dec 2026 18:52:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797493928;
	cv=none; b=iMj3xlUbhAV34UnSAdEGkvPcxslx2OWn56TPdojOLP1Li7IP3pXZ7fZUsD4Q9dCTA3P3JGyzpDY3i5EATM0ZqWOUSb++2d7wiWzJhIweR22+gR7Jrel1ifv/VjwaS6wuWJhYiVfcgA4hbQBvRgoZxSPTkf9g8m0QwuQkOZuwrVzeMpEafG885UJdL9Twld10SkLEge1ELw71Q+parDTk7bO9gdO4T2oMyGV/1wUs3cc9jr1+1DgU2D+bFgbvteCK7D36EbLS7o1PSYfsUKipZXDqntdGK/UpVUQ5q7ijYAjwpkOFeXn1RonGE6t0eKefLvY1y9X4uhch6uJxWYZ8Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797493928; c=relaxed/relaxed;
	bh=zKWMgitjhVzl7etz0Zmeo1OPKHWyZtn0UC8ALo+J0Ew=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=Zd+ph1elwMgsSIBczcyua2BQxXyaZPMJNOoUKzPh2gMIvYLsdIGvAIWSzq4yxlk8wch2yPgadj8ZDU2Q0+Je/Xr79TVUITlxMBwqaP3Ve5fCQkxUF5R+hrt5rjIFhfuawvShvPobPc1rbLtNc0/d9xiqJijDi0PTdZLU6NFc4qeHAG3OZeKvPHhswe7AjGMtc0RBNXw4m4nTUA6XTQU6ObmwFbvllrnDGr9Hv9jhOVQqI0TrwsWHF1Wk+mRRIIuSgPaPn1kgt+YpK1XfeTGSqhU14vkUAglccswnNSVmUjVZk3cto/w50eorPVIyKU7qfukCHUKuTOjmZZ6acYDzBg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbSbWNTM; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbSbWNTM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqjfv1n46z3bZR
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 18:52:07 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9466460E5E;
	Thu, 17 Dec 2026 07:52:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427361F01564;
	Thu, 17 Dec 2026 07:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493924;
	bh=zKWMgitjhVzl7etz0Zmeo1OPKHWyZtn0UC8ALo+J0Ew=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RbSbWNTMmKJz6EdI5HytzPEmRB6tZBFRyamnJpHO2TyAEBbx+/QltiX1zik9lT9pL
	 GIXdngOpIsiX83crUsyvPOhmxnwgJsC6M1qKmR7VaQhY6MrzXgQek0Hty3PcifyrCy
	 Nz0lYhVLp5LWLOlOjfho37lqOSV28LRB+PA0u27WjzLZJPG8hcJXrox9UeNFndPhzD
	 bKCbIv2kjCy3yWcdsqSOw72wldU17g7VcOSK0nOFEH7Zt0HDKk88M6jD04mTDzYYBN
	 RQjq8pBOjmQmwn1K37aKoov0mw9behU6StB09qHKmHT8a4eGEP3MAKYBkohYTejHqi
	 Slfp+uqXD6K1A==
Message-ID: <a9d48838-9f3d-4005-8e56-0b99190f1131@kernel.org>
Date: Thu, 17 Dec 2026 08:51:41 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
 <179748524767.2329398.3161392343075495502.b4-reply@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179748524767.2329398.3161392343075495502.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 06:27, Gregory Price (Meta) wrote:
> On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
>> With merge_across_nodes disabled, stable_tree_search() inserts the stable
>> node of a KSM folio that was migrated to another NUMA node into the
>> stable tree of the new node.
>>
>> If it finds an identical KSM folio and the migrated folio is mapped at
>> most once, it returns that KSM folio, so the caller will try merging
>> the migrated folio into it.
>>
>> However, that never worked as intended: try_to_merge_one_page() always
>> fails for a KSM folio, because it has no anon_vma. While that wouldn't
>> be the end of the world, cmp_and_merge_page() already removed the rmap_item
>> from our stable node.
>>
>> Consequently, the folio stays mapped without the stable node tracking
>> it, so rmap walks no longer find the mapping; it can no longer get
>> reclaimed, migrated, ... Further, the KSM statistics will be imprecise.
>>
>> Reproduce in a VM with two NUMA nodes: merge two identical folios on node
>> 0 and two on node 1, zap one of the mappings on node 1 and migrate the
>> remaining folio (mapcount == 1) from node 1 to node 0. After ksmd scanned
>> it, pages_shared drops from 2 to 1 and migrating the folio back to node 1
>> fails.
>>
>> Let's fix it by always adding the stable node of a migrated KSM folio to
>> the chain, like we already do if it is mapped more than once.
>>
>> This has low urgency, but let's CC stable.
>>
>> Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>> Cc: stable@vger.kernel.org
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> 
> bit of cleanup below, but 
> 
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> 
>>  		else {
>>  			if (page_node) {
> ... snip ...
>> -				if (folio_mapcount(folio) > 1)
>> -					goto chain_append;
>> +				goto chain_append;
>>  			}
> 
> since `goto chain_append` is unconditional now, this kills two
> checks in the later `replace:` label.
> 
> basically if you make it to replace: now, page_node is always
> NULL.  It's a bit non-obviously because of the out: guarding the exit
> 
> tl;dr: i think you can delete more code here
> 
> diff --git a/mm/ksm.c b/mm/ksm.c
> index d24b129932bf..3b211e58bba5 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -2004,36 +2004,12 @@ static struct folio *stable_tree_search(struct page *page)
>                 VM_BUG_ON(is_stable_node_chain(stable_node_dup));
>                 VM_BUG_ON(is_stable_node_dup(stable_node_dup));
>                 /* there is no chain */
> -               if (page_node) {
> -                       VM_BUG_ON(page_node->head != &migrate_nodes);
> -                       list_del(&page_node->list);
> -                       DO_NUMA(page_node->nid = nid);
> -                       rb_replace_node(&stable_node_dup->node,
> -                                       &page_node->node,
> -                                       root);
> -                       if (is_page_sharing_candidate(page_node))
> -                               folio_get(folio);
> -                       else
> -                               folio = NULL;
> -               } else {
> -                       rb_erase(&stable_node_dup->node, root);
> -                       folio = NULL;
> -               }
> +               rb_erase(&stable_node_dup->node, root);
> +               folio = NULL;
>         } else {
>                 VM_BUG_ON(!is_stable_node_chain(stable_node));
>                 __stable_node_dup_del(stable_node_dup);
> -               if (page_node) {
> -                       VM_BUG_ON(page_node->head != &migrate_nodes);
> -                       list_del(&page_node->list);
> -                       DO_NUMA(page_node->nid = nid);
> -                       stable_node_chain_add_dup(page_node, stable_node);
> -                       if (is_page_sharing_candidate(page_node))
> -                               folio_get(folio);
> -                       else
> -                               folio = NULL;
> -               } else {
> -                       folio = NULL;
> -               }
> +               folio = NULL;
>         }
>         stable_node_dup->head = &migrate_nodes;
>         list_add(&stable_node_dup->list, stable_node_dup->head);
> 


Oh nice, thanks!

-- 
Cheers,

David

