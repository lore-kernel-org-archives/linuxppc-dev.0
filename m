Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE363606A332
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 12:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/0tw8h9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrRgF51Qfz3brH;
	Fri, 18 Dec 2026 23:24:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797596697;
	cv=none; b=esc9SZG88nHm4H0lWt7GqATgBHe+vODe2gB3eaKvr32M6AAshRjEaF/a4hRb6r9JcrGVZOEGiS5TqtO0FfpNWC+2K36NMBFJsTHNR7Yk09FiePJl/K5VtuTCHXyaZuMg6QX8iMWpdZ67R7zmcQAzHcUU+AyawU2A4ouVXCXCDzbgx5XFK59EQjIWUIaFpPo3JgoHIa2jzaoDiWkQEIvDuuE6muCVyBJddj2T1GUaF5X5izdr0JpfNVClXJf9WGwGE2IC2xKaWu22ursUTStfNZ/ujQo4a1yQdEbffMAYwF3ljd79X/HU+rrrUaZm8ehpW0zCY0YSA9ZEuWD10rAzFg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797596697; c=relaxed/relaxed;
	bh=f0N6Db/jsaFSY5coI2jV62Hv7fa/dD+teD8+81MTdSs=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=GkT8zbFzOrVs2zteT722FNzmzoGkjk6wMXZf2I6di10YB6iu8GWRmoWgkqCZU1No3JKhwgizhlju0+//5j+vcYE+zmH5XJbb56VvyFTBWhBVhc95deM4zf2VePBJCe9+4f8CJTqfsR4JZEMsWuRXCZ/R0phr3JU+1P9Z3EpD1RFBF+DqVTr2RZocTrtOfmzP3Z96hAFP+RPHgv8cpFVSkELpgTt/I3BFCQj/Nh1DzZCprI3hYQjaWJFk6Ynl/UWxdh6MKwxNuSsJumF5SYIFyXK1Mm22ZgMVrXZj17yoUW5VYEoPiOJKnFVymkWWbnHUWFCOR0N0mbx0tDUh/rcvdA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/0tw8h9; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/0tw8h9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrRgD6byvz3bqZ
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 23:24:56 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 50D96447BB;
	Fri, 18 Dec 2026 12:24:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E693E1F000D9;
	Fri, 18 Dec 2026 12:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596695;
	bh=f0N6Db/jsaFSY5coI2jV62Hv7fa/dD+teD8+81MTdSs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A/0tw8h9M7Ea1mDYT1xccJw7Trc7MNZ+O7EOM15Fqn6dLZyGhDKBgRu4ef3SrVh0x
	 qR0tLqk6I++anrcYd2apWa/s1nfV1X7C1p4j8NoB+HYvXB1d0fF8CmFFm77QofHMBz
	 pxszU5+SHd4thikcRg6+b4mHgfJ4FGrIzWcQqGJuwrH8/AeAhuaE6PEHRfkg70lAyo
	 yAN4d4H5jIvdjxa+zoxNgCwE31p5r8z6FqOBKRIIcxf9H/PDRP+98dmOsBdyGfNW4r
	 hbbd/PHy3cYVWaOHYEMf4BloWzMC6NBIazRXvL/I3H/RVh+2XVw8K/5EoZ+GF0q17B
	 LNgcubYfWicqA==
Date: Fri, 18 Dec 2026 12:24:38 +0000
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
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 07/28] mm/memremap: remove the KASAN shadow under the
 hotplug lock on errors
Message-ID: <ayUi_fln7u_-TIqd@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-7-294d43c772ab@kernel.org>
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
In-Reply-To: <20261216-fixes_core_4-v1-7-294d43c772ab@kernel.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:07PM +0100, David Hildenbrand (Arm) wrote:
> pagemap_range() adds the KASAN zero shadow for the range under the
> memory hotplug lock, and pageunmap_range() removes it under that lock.
>
> However, if arch_add_memory() fails, pagemap_range() drops the hotplug
> lock before removing the shadow in the error path.
>
> Consequently, kasan_remove_zero_shadow() can free page tables while ptdump
> walks them, or modify them concurrently with other users of the hotplug
> lock.

Ahh, good old ptdump!

>
> Let's fix it by removing the shadow right after arch_add_memory()
> failed, before dropping the hotplug lock.
>
> This has extremely low urgency and was not reproduced as the setup is
> pretty special. No need to CC stable.

:)

>
> Fixes: 0207df4fa1a8 ("kernel/memremap, kasan: make ZONE_DEVICE with work with KASAN")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/memremap.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
>
> diff --git a/mm/memremap.c b/mm/memremap.c
> index 96e61b93469fb..d5510b133a394 100644
> --- a/mm/memremap.c
> +++ b/mm/memremap.c
> @@ -220,6 +220,12 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
>
>  		error = arch_add_memory(nid, range->start, range_len(range),
>  					params);
> +		if (error) {
> +			kasan_remove_zero_shadow(__va(range->start),
> +						 range_len(range));
> +			mem_hotplug_done();
> +			goto err_kasan;
> +		}
>  	}
>
>  	if (!error) {
> @@ -233,7 +239,7 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
>
>  	mem_hotplug_done();
>  	if (error)
> -		goto err_add_memory;
> +		goto err_kasan;
>
>  	/*
>  	 * Initialization of the pages has been deferred until now in order
> @@ -247,9 +253,6 @@ static int pagemap_range(struct dev_pagemap *pgmap, struct mhp_params *params,
>  		percpu_ref_get_many(&pgmap->ref, pfn_len(pgmap, range_id));
>  	return 0;
>
> -err_add_memory:
> -	if (!is_private)
> -		kasan_remove_zero_shadow(__va(range->start), range_len(range));
>  err_kasan:
>  	pfnmap_untrack(PHYS_PFN(range->start), range_len(range));
>  err_pfn_remap:
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

