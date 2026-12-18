Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A305606A32E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 12:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0suvVT2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrRGG4LM7z3brH;
	Fri, 18 Dec 2026 23:06:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797595606;
	cv=none; b=hbQ6nIqcTTK8s7zjgY/oyYTv92L0VZvE0WAh9vzp45+ibq+kpzwGZAGbfKfh4GWXxgGdtk8oNqog52na9FvZ6oJDfSbGa/PLYwvUHgRMjGzMujsgM/iORo4sd8eOUqPKy6sr4p0uRHi9oe1g9AL52rGsBT1wFDB3KHJqkuUw3C9+N/TEzIw9ilpE+yMe3l0RPPCF8FFejZaG7Dws5tG52PxilDcPNvYM5RwFwLkcePm7u8nmO2EolhQy7OmD72CltI1SWqEkFE+uNU8BVwdCwoWbucxD9aj3185bd/caOmTnfScxRHsInJIePQXMabaDt9qHtbNs+bttwRPoMOW8qg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797595606; c=relaxed/relaxed;
	bh=/7wxswsyIdLkliCR6GHUuo2pC0+dvr0C8jvDwamrU48=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=RGFH1hfsrPb5NL4IMqLTA3Xz2b7AyzRGT4pK6BZKGM3mB1g2wJeDTNbGamH5H/U1UKh9s23G6PU/n0lflNE0ma6ZccuC784Cy3pyTWqcAWimXW4fG7gJVopYhk17J32/UTH8cg9RwPkReM1tFUm892yQjNxW8MG1YrHVFHtFZp6/GJZ3UzA9inaLvJW43ic5CpWFebWlPfBYGsgYR9kbFANWiafNAtOsry2SJasCLw0a73Pj1uWZP7nxWHy4dqj0bOmbDYFq2XGfac3f4h49aAEbuv9ooKui52FYATRsKR8kqN2c9uWQJy26Z0tZylDOgnIfpSeN5Qnlbi+/sJ9AqQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0suvVT2; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0suvVT2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrRGF6RG5z3bcf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 23:06:45 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D507041878;
	Fri, 18 Dec 2026 12:06:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791381F000D9;
	Fri, 18 Dec 2026 12:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595603;
	bh=/7wxswsyIdLkliCR6GHUuo2pC0+dvr0C8jvDwamrU48=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K0suvVT2xkNMiv2mPpbKpHGac4uXFrMaPE9tDMif8yhaJlPkGyF77xjopCykaCF1R
	 N4bWVS1sbSsGQ8tT7TlU106y1NsVF1b9JD3OlbzvMtJ69AEvYMWj7ZZcEM8n3U3vSq
	 isnJLRbdonifW7BL9XKuKAY0SMIkO8x2ug7KYEKe0X0UZGnk14ZEQGLPlwZ36uc+cO
	 93T/h7tPaVUQzyYYO8dSKF86WmNdA3/bOaEC6gABaWDgf4vJSn9lT6NHASGI3jkYCQ
	 2fObJktS3qnjmeI154FzJRUkzLkWOcQ7rf0aFt+VBK9aaTcL+CjdMpz/Dx5P9LZLPp
	 8iWTQOBKoTYXQ==
Date: Fri, 18 Dec 2026 12:06:26 +0000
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
Subject: Re: [PATCH 05/28] mm/migrate_device: account KSM zero pages that get
 replaced
Message-ID: <ayUhuVK4JlQ31cbJ@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:05PM +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_insert_page() can replace a PTE that maps the shared
> zeropage. If KSM placed that zeropage, we don't decrement the KSM zero
> page counters.
>
> Let's fix it by calling ksm_might_unmap_zero_page(), like other code
> unmapping / replacing such PTEs does.
>
> It's a shame that migrate_device code duplicates core-mm code in broken
> ways ...
>
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
>
> Fixes: e2942062e01d ("ksm: count all zero pages placed by KSM")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/migrate_device.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index 07bf84f6a8f38..e5841f5a3c39c 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -5,6 +5,7 @@
>   * Originally written by Jérôme Glisse.
>   */
>  #include <linux/export.h>
> +#include <linux/ksm.h>
>  #include <linux/memremap.h>
>  #include <linux/migrate.h>
>  #include <linux/mm.h>
> @@ -1180,6 +1181,7 @@ static void migrate_vma_insert_page(struct migrate_vma *migrate,
>  	if (flush) {
>  		flush_cache_page(vma, addr, pte_pfn(orig_pte));
>  		ptep_clear_flush(vma, addr, ptep);
> +		ksm_might_unmap_zero_page(mm, orig_pte);
>  	}
>  	set_pte_at(mm, addr, ptep, entry);
>  	update_mmu_cache(vma, addr, ptep);
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

