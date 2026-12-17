Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD350606A320
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=sFM3Eroy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqfS43z7Gz3bkd;
	Thu, 17 Dec 2026 16:27:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::72e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797485252;
	cv=none; b=WkUzpWsJvVmb+4i+pQAUzcu/PAkQpHV4O4F6eHfDzyuvGp8hZPBfqIhkSISByZn6LK1qRuK7L5ExTvF3yscM6dfOTfb7LMi7oZPHXhuJxgO4KSYrA7e2k0yCiv3VzSKAcZf6I26ZCzmCCtgxOTLVc7sysd8bIbBO9+hirKEBiUx5E+BIwZyFMCctPAAdHuUDmbyiqz8h0kPfOX4TJePiUX844MkJm26cc0bFXC1rEXXmnARML/TiJRimxbSW0HHyo3d9JUtBNKG9+R822rA0FU8k437+rD0fSLp8/p7E90r1G2NyMagsGf/Uy75A2tvez+iVFRysUQOIHghwvg/mDw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797485252; c=relaxed/relaxed;
	bh=6N3eHfZtoAYOMzvwwLi1H6Bk7Wp6Lrer1Pdk0ZFgePc=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=CKofJ+qOTiJL7TOX2urc1QZfBZ1ffNtEFIPWjDeOVImPQLZeHhZB0HScKhaol0K6cfLOWYcIl+E/R8vv1BD1vrEavUeeQp/h+OtYcg/negjd9/nIAXOZw3pTslyYye33aevooNtNXli65gIFRU+Ed2bEYieP0d9AORjtzwRB3/iOtRlbjxovAGtYxhW+Cv5uoFYHjBDFimRP3iRBimq0fAzXsNehKoo89sFtve9PaJ8DcCLNTrY4LTY9ixjDhN1QENLfXIA3CDMleijFX80HkPoNWJKRLVQSG0oaBa3QbohwzKWw3mjd47WBfyf3PPezr6vn7AEh/sZ4FrXDUU5ysA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=sFM3Eroy; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::72e; helo=mail-qk1-x72e.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=sFM3Eroy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::72e; helo=mail-qk1-x72e.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qk1-x72e.google.com (mail-qk1-x72e.google.com [IPv6:2607:f8b0:4864:20::72e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqfS359Cfz3bkb
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:27:31 +1100 (AEDT)
Received: by mail-qk1-x72e.google.com with SMTP id af79cd13be357-94c95320a9fso50167285a.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797485249; x=1798090049; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6N3eHfZtoAYOMzvwwLi1H6Bk7Wp6Lrer1Pdk0ZFgePc=;
        b=sFM3Eroyyaitbk1gf2Y48HZtfOhNI8jzDejY7CbQ47ENuHwAXCzIGUbMai+X24rJw3
         cz9VURLcajKdub00WxhINzC0vNIWNSaMsYqjb62F/EdE8HsyfkXNcdVtCw2Voe8czxEO
         KQJfIN20zRTzzkfK+yGE0r2VPqWRPawxshp2UL88z9UXb208/FjkRyGt5keMg5qhB0vB
         Z38KqBhuCeo+ynTTm6eb3ttyNgunMn9ycxHhKnjcNB+4vofGNjE3FcKP27MX5Fb7E30+
         U/RTKMJICpo3h02+QcxW0arhuIcQPNIi62rdzEc7Nbds8MFf6pV/F68orlGnG6fJ+9Ll
         LHXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485249; x=1798090049;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6N3eHfZtoAYOMzvwwLi1H6Bk7Wp6Lrer1Pdk0ZFgePc=;
        b=TJvgOxckfEHB0sy8f7IyBwEDbfdu5lCC+fG5Zc9iuKaBAGZd4OBoyA0MAMaz3hSG2v
         TmyJTk4FIkwW5Uo/b0E4ZlzDhPTY2ITS4DmDE/oG0xxXCBTaLDhBE7fgK8Nk+aW9DFpR
         e6S11wv+1jnjjXhajEyGMZMUHqnjqpbLAvf5wobgEo8OL5DD+ROIbhhLSh5uawovL46U
         jc/+TpIbA29KWxB3vrbbHRw5JjShPlQlXQnLi+M9KvFsbFBBIm90ttFhf77fnAA9o48V
         hnUxDMWFecLZ6WAK0eL4H5wU1GLbxAqVTKZEU6IjPm3rNaZ3pmAb52R5k+GgSbMTeOxH
         YYEg==
X-Forwarded-Encrypted: i=1; AL+hErGxD6Pln554FzH2yxuN5OvVNjVEbeeZxAGWnDeDjbzt7H8HhyIIoi5mp5TyD4rJ3Hx/uDdNe812DZy+JPs=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFnezH6W+Xp7cxzjG63cC30Ni7MEfIVY8sJ9rg5s/h8Qy5CsUYt
	+fMqT++SaC6/p92jFUtLNdoXZZdMa+aQ7cjARjRDqVVvL8p8YxouE7Mdw0drhL3P1C4=
X-Gm-Gg: AZFdTZcOem/snCkwk6nCKDd4JDyoff1ofcam2GhEbRMLXpuvlo2xtkoo2ILZud2LpHC
	02Q1x8al+ZNu2F2mihmwStgzb6XUaHtHEwGtS0+rgSXvcfgpDyeLGDUMG2jpz+eGllwZ3WYlZA5
	KhRB3k8nyI4jjb9GG9C+e9tghAsW+dOhmMFgSI8EPJ5oz5qgdFAljS1KR0lyHKNNM6W/rb/WYfR
	58eUaTRwxzeg+ZeGdh1CE4d8eedgKjXGYaUxJ6y8ZM10n2uoW4a77823U8qf0KpAdsYyFRWvchF
	uX0kKKV0kvJEKSB2Q0Vdv0Fn+JJ0wIYW2ec3Q70MzIAmI0g2i1PjsTLHP5VkGIs6SpkwQWG5A8l
	QidSN7ajT+SxAQjxurMn0lpQviYeGuO1+QSC1T7S5uso7d/rxcgbJlS1mXEbgB/f62kFFVfBOL0
	1sXK5Ea8ogQl9d6iCpnCJtrTcWssUepXLYzJmUVFvvDWucVjyCRq3JQHdwAR+theucEWm4SR72n
	vuyeZYFPWfGRwCqyPSRVtzKgpsk5SojfSwC6p1OHSxqhR3QvDhszJLtIOg/wVCr08PNdBwsezgj
	xf7K4gwcKSEp+xQ9PKAwRWVkL3fLTfvDujV7RZd4sflVp+eNTqsmAGhBhUAs2myeFwWhgIeA18b
	7R2pthU5OrQfeviyOh5Fq/VhR/MT1vJPpNhNviAe98MktORJi
X-Received: by 2002:a05:620a:2888:b0:93e:9292:1b96 with SMTP id af79cd13be357-94f0f3281d3mr134864085a.3.1797485249286;
        Wed, 16 Dec 2026 21:27:29 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd3c9sm35661856d6.22.2026.12.16.21.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:27:28 -0800 (PST)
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
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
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
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:27:27 -0500
Message-Id: <179748524767.2329398.3161392343075495502.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> With merge_across_nodes disabled, stable_tree_search() inserts the stable
> node of a KSM folio that was migrated to another NUMA node into the
> stable tree of the new node.
> 
> If it finds an identical KSM folio and the migrated folio is mapped at
> most once, it returns that KSM folio, so the caller will try merging
> the migrated folio into it.
> 
> However, that never worked as intended: try_to_merge_one_page() always
> fails for a KSM folio, because it has no anon_vma. While that wouldn't
> be the end of the world, cmp_and_merge_page() already removed the rmap_item
> from our stable node.
> 
> Consequently, the folio stays mapped without the stable node tracking
> it, so rmap walks no longer find the mapping; it can no longer get
> reclaimed, migrated, ... Further, the KSM statistics will be imprecise.
> 
> Reproduce in a VM with two NUMA nodes: merge two identical folios on node
> 0 and two on node 1, zap one of the mappings on node 1 and migrate the
> remaining folio (mapcount == 1) from node 1 to node 0. After ksmd scanned
> it, pages_shared drops from 2 to 1 and migrating the folio back to node 1
> fails.
> 
> Let's fix it by always adding the stable node of a migrated KSM folio to
> the chain, like we already do if it is mapped more than once.
> 
> This has low urgency, but let's CC stable.
> 
> Fixes: 4146d2d673e8 ("ksm: make !merge_across_nodes migration safe")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>


bit of cleanup below, but 

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

>  		else {
>  			if (page_node) {
... snip ...
> -				if (folio_mapcount(folio) > 1)
> -					goto chain_append;
> +				goto chain_append;
>  			}

since `goto chain_append` is unconditional now, this kills two
checks in the later `replace:` label.

basically if you make it to replace: now, page_node is always
NULL.  It's a bit non-obviously because of the out: guarding the exit

tl;dr: i think you can delete more code here

diff --git a/mm/ksm.c b/mm/ksm.c
index d24b129932bf..3b211e58bba5 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2004,36 +2004,12 @@ static struct folio *stable_tree_search(struct page *page)
                VM_BUG_ON(is_stable_node_chain(stable_node_dup));
                VM_BUG_ON(is_stable_node_dup(stable_node_dup));
                /* there is no chain */
-               if (page_node) {
-                       VM_BUG_ON(page_node->head != &migrate_nodes);
-                       list_del(&page_node->list);
-                       DO_NUMA(page_node->nid = nid);
-                       rb_replace_node(&stable_node_dup->node,
-                                       &page_node->node,
-                                       root);
-                       if (is_page_sharing_candidate(page_node))
-                               folio_get(folio);
-                       else
-                               folio = NULL;
-               } else {
-                       rb_erase(&stable_node_dup->node, root);
-                       folio = NULL;
-               }
+               rb_erase(&stable_node_dup->node, root);
+               folio = NULL;
        } else {
                VM_BUG_ON(!is_stable_node_chain(stable_node));
                __stable_node_dup_del(stable_node_dup);
-               if (page_node) {
-                       VM_BUG_ON(page_node->head != &migrate_nodes);
-                       list_del(&page_node->list);
-                       DO_NUMA(page_node->nid = nid);
-                       stable_node_chain_add_dup(page_node, stable_node);
-                       if (is_page_sharing_candidate(page_node))
-                               folio_get(folio);
-                       else
-                               folio = NULL;
-               } else {
-                       folio = NULL;
-               }
+               folio = NULL;
        }
        stable_node_dup->head = &migrate_nodes;
        list_add(&stable_node_dup->list, stable_node_dup->head);

-- 
Gregory Price (Meta) <gourry@gourry.net>

