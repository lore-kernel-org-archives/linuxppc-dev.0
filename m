Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CCE606A32F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 12:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2Z5066C
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrRLS43ctz3brr;
	Fri, 18 Dec 2026 23:10:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797595824;
	cv=none; b=jyuEBf2WWA1hoO7n5YtFOcPaOMiY972YlGQHdtup4c3a0l2mZIx33XhL6fcQi0wj/eP1yecUl2imoU68pAFkUlQor7zxajlCpXPlkP4cO84z9P6f9rmBBaq8pZ7aL93QA23oucrWO9KKGR1DB+fcauZtuETEakGkhxeI3U9thEhw+Vyc/1Jepe9l93sXFszIHBM5ZtrMErZigqWnBMuAwBeiWkqaqkeQ+se/A+qDk1jYBgL72/7liXqKDIHmKrP1FeiXlOKvGxmXyt6U398hdcZLzIMXrSAS/x2QfgUdDSw9+gEpL1D+OeKXio4R9DqOcLh7nDzdSMuxu9GWyvWF2g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797595824; c=relaxed/relaxed;
	bh=arktn8jpL65H57e2+RIiFcEEA36dHvdquqyWReFx32U=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=QxQbQ9E5KOXZoXGuzq8Fv3egHB/dyvo4qAcytmYecZbhV7su7SlwfpTkBKR5gC+mKbBOGYP5yyYtgtXkgnA2pmrYWgIZ0nOvirVJclMu4fc/YIRj1IWasghPWb/0sPdmO4AJgKFlfYXnnEKQmRgvhNGJuNfaRzsEJik4x33V8rfHjO5q4r7d9L9w9Ys6HENJHjeylVoMPSIb8WVMT/cVKImuww9WBVqGkxv506EZZqfmVJHRF5gHRMGzI4j7EU90jxje4EWE/2wde2IWUxNQ/Cu1UfawSvsNGPhmP2z6FSlXtXHiefJlIxSNdtTGDeouoecSM8q/nLKZd0CrspQfxA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2Z5066C; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2Z5066C;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrRLR05Pgz3bqZ
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 23:10:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4AC8A42E8E;
	Fri, 18 Dec 2026 12:10:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5D0F1F000D9;
	Fri, 18 Dec 2026 12:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595821;
	bh=arktn8jpL65H57e2+RIiFcEEA36dHvdquqyWReFx32U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D2Z5066Ciyfgo0m+aEKNhzI1ChkbOf3f8ql79vFP6nutSm53yPw+exSJcglVKlZ+l
	 gifYxATk25mbdw5MeEZdpTO/SRWibKxorgdELlwQQ3vhB8+TtnxroIogoF1fgdYWCT
	 YEv+Vd9tCZe2c+KqsmxdIbpMcp30xFf7NwggkuPWkVr9snl29nYBIlQPtwGV2x9nm7
	 bZEvjuddUQ2BM4YZvBCNqXStTq+qAgpz8gAIJ+WntA4f6lmGGVvwW7GDi/B2l7xrq4
	 qQJyx/N/71EvjXHKqZS+q6jizymdWSuOtLu/cJqnPfjRBvfRSJtBJKbwsX3DZMVoKu
	 KZhMI7nn5f7AA==
Date: Fri, 18 Dec 2026 12:10:04 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	John Hubbard <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, 
	Michael Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>, 
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, 
	Dave Jiang <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, 
	Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Wei Yang <richard.weiyang@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 06/28] mm/zone_device: clear stale page flags on reuse
Message-ID: <ayUidccXbUxWFLHs@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:06PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
>
> The page allocator clears the page flags when freeing a page.
> For ZONE_DEVICE folios, however, zone_device_page_init() only clears the
> lowest flag bits when a driver reuses a page.
>
> Consequently, some flags can survive. Even though ZONE_DEVICE folios
> don't participate in LRU, we can still inherit some flags, for example,
> during migration.
>
> For example, migration only ever sets PG_swapbacked on the destination
> folio. So if a device folio that was previously an ordinary anonymous folio
> (PG_swapbacked) is reused for a MAP_DROPPABLE folio, the folio becomes
> swapbacked when migrating it back, and reclaim swaps it out instead
> of dropping it.
>
> While setting some of these flags on ZONE_DEVICE folios is nonsensical
> and should be cleaned up, let's fix it by just clearing the same flags as
> the page allocator when reusing a page. Note that we have to keep
> PG_reserved set.
>
> Reproduced with test_hmm by migrating an anonymous page to device
> memory and unmapping it, followed by migrating a MAP_DROPPABLE page to
> device memory and back: according to /proc/kpageflags, the MAP_DROPPABLE
> page is swapbacked afterwards.
>
> This has low urgency, as it only affects device memory. No need to CC
> stable.
>
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/memremap.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
>
> diff --git a/mm/memremap.c b/mm/memremap.c
> index a1e99a4c55c56..96e61b93469fb 100644
> --- a/mm/memremap.c
> +++ b/mm/memremap.c
> @@ -491,6 +491,9 @@ void free_zone_device_folio(struct folio *folio)
>  	}
>  }
>
> +#define ZONE_DEVICE_FLAGS_CLEAR_AT_INIT \
> +	(PAGE_FLAGS_CHECK_AT_PREP & ~BIT(PG_reserved))
> +
>  void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
>  			   unsigned int order)
>  {
> @@ -503,12 +506,12 @@ void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
>  		struct folio *new_folio = (struct folio *)new_page;
>
>  		/*
> -		 * new_page could have been part of previous higher order folio
> -		 * which encodes the order, in page + 1, in the flags bits. We
> -		 * blindly clear bits which could have set my order field here,
> -		 * including page head.
> +		 * free_zone_device_folio() leaves most flags of the last use
> +		 * set, so clear what the page allocator clears. new_page could
> +		 * also have been part of previous higher order folio which
> +		 * encodes the order, in page + 1, in the flags bits.
>  		 */
> -		new_page->flags.f &= ~0xffUL;	/* Clear possible order, page head */
> +		new_page->flags.f &= ~ZONE_DEVICE_FLAGS_CLEAR_AT_INIT;
>
>  #ifdef NR_PAGES_IN_LARGE_FOLIO
>  		/*
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

