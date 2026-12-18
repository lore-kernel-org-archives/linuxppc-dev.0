Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1200E606A68A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 11:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8vUHX9b
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrR494C4Sz3bpW;
	Fri, 18 Dec 2026 22:58:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797595081;
	cv=none; b=Zc92Ot4JdURA+/840qLSqil2Vfi6NHQdvYTi2Jo0l6b6+YPYKZoaR7stV0Dz9GYXFSmOqkZNXS7XVQg80zqggsQa5owa6bw+ySYAKSUMVpBsomVnRS4xkoKB3Cb1TaCQC8eXMExzNPmTsP+rkps2JYhL2iIAG6vvXp7WlNpdcH3vr8LtV6xnN3Nnrn5cYmO23J43jRbyETFF0o+lXPvX8870kZ1fGyiDwv8jLJ4Oii63JR7dV/fvdSFlc6XAY2FBB2slkMmERbl9I+XMohAulTHof7RZqSkp72Xi07yGnnitwEZlWhdss3/BRfPRQLT2T4lwXWZIQMffRj/quqvlDA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797595081; c=relaxed/relaxed;
	bh=NOl3RZ++aXAMBwU8zIoD5HRmkU9Ew1CjQ9AEbjSEWZY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=l8zs5EHBkXToSrajtHDYq9cvzC1OmE1ChBe+6L7OXfCz5johGQv77p/v4HPhitoRBhbQA5ZIopjBaFtfpvzOjXH2tgHck75hiIWm2CXc3UCn2U+ma/0YgJQKq9X64mhEr8AQiOHUZs13RiEdjLsHYyP/g8f7/P7Vy+YyxNIqUjOEXLUTzpuhUnpq5hTufJwQUG5+0ffBqg/h1ouVSiiy62noiAAmg78vPWSiJAYOrYpr++e4ApLAd302Olb5TbJ42li/hwMAaWVmZnDTUjT7iAA2FXMaBRWllGA0qU3nYb0HLPeZKeDkS32fAlUEjrEb1ijvbrjpx5L3VCHufs2VkQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8vUHX9b; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8vUHX9b;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrR4828Pdz3bpM
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 22:58:00 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A23F043EB0;
	Fri, 18 Dec 2026 11:57:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433D11F000D9;
	Fri, 18 Dec 2026 11:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595077;
	bh=NOl3RZ++aXAMBwU8zIoD5HRmkU9Ew1CjQ9AEbjSEWZY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A8vUHX9bcW48ugES+v5hJq8p4865iwgpTKX120aFcr/JvAXcUSN06FO3jLDJilMSY
	 p+5KOkcgfDL4M9WC/mHdXN894Nlc7pY4ZBv8zz6HD+CL1IqbgrjVU5s4db2fa2eD77
	 wnhYEjrXmI+ByI54fq7MUzj1SE2Az9xZWkf9+1VHw72zenmbwN+6Ar/Ymi4rROG28Q
	 vr+CnGz6dIziyHQFkOXk3Mn8goZ+1PfiuGsPsNWwPNyiIVOMEajL2VE4cs6BFXNRrU
	 A8kiUNlhckzURw8QCkutUEtGgqF81OUjZX6C8K3UYh1fcr7IY84D8wf/xt1oyLpZzH
	 xgGiprOTwmX5g==
Date: Fri, 18 Dec 2026 11:57:44 +0000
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
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH 02/28] mm/migrate_device: split PMD migration entries of
 all processes
Message-ID: <ayUfqsAP2ATaX9ur@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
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
In-Reply-To: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:02PM +0100, David Hildenbrand (Arm) wrote:
> Ordinary folio migration allocates the destination before unmapping
> the folio, which installs migration entries. If it fails allocating a THP,
> it splits the source folio while it is still mapped, and only afterwards
> unmaps the source folio.
>
> Device migration, however, installs the migration entries first, and
> the driver allocates the destination pages afterwards. If the driver
> falls back to small folios, migrate_vma_split_unmapped_folio() splits the
> folio and the single PMD, but leaves PMD migration entries in other
> mappings in place.
>
> If the THP is shared with other processes, for example, after fork(),
> remove_migration_ptes() then finds PMD migration entries with a folio
> that is not pmd-mappable, triggering the VM_BUG_ON_FOLIO() in
> remove_migration_pte(), and installing a PMD that maps a small folio.
>
> Let's fix it by splitting the PMD migration entries of all processes
> through an rmap walk.
>
> Reproduced with test_hmm by migrating a THP shared with a child process to
> device memory with HMM_DMIRROR_FLAG_FAIL_ALLOC set:
>
>   kernel BUG at mm/migrate.c:377!
>
> This has medium urgency, as it requires migrating a THP shared with a
> child to device memory and failing to allocate a destination THP.
>
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Looks sensible, so:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/migrate_device.c | 30 ++++++++++++++++++++++--------
>  1 file changed, 22 insertions(+), 8 deletions(-)
>
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index d59413d92b089..c7c7752657298 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -964,16 +964,33 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
>  	return 0;
>  }
>
> +static bool migrate_vma_split_pmd_one(struct folio *folio,
> +		struct vm_area_struct *vma, unsigned long addr, void *arg)
> +{
> +	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, addr,
> +			      PVMW_SYNC | PVMW_MIGRATION);
> +
> +	if (page_vma_mapped_walk(&pvmw)) {
> +		if (!pvmw.pte)
> +			split_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, false);
> +		page_vma_mapped_walk_done(&pvmw);
> +	}
> +	return true;
> +}
> +
>  static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
> -					    unsigned long idx, unsigned long addr,
> -					    struct folio *folio)
> +		unsigned long idx, struct folio *folio)
>  {
> +	struct rmap_walk_control rwc = {
> +		.rmap_one = migrate_vma_split_pmd_one,
> +	};
>  	unsigned long i;
>  	unsigned long pfn;
>  	unsigned long flags;
>  	int ret = 0;
>
> -	split_huge_pmd_address(migrate->vma, addr, false);
> +	/* Process all PMD migration entries installed by try_to_migrate(). */
> +	rmap_walk(folio, &rwc);
>  	ret = folio_split_unmapped(folio, 0);
>  	if (ret)
>  		return ret;
> @@ -995,8 +1012,7 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
>  }
>
>  static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
> -					    unsigned long idx, unsigned long addr,
> -					    struct folio *folio)
> +		unsigned long idx, struct folio *folio)
>  {
>  	return 0;
>  }
> @@ -1166,7 +1182,6 @@ static void __migrate_device_pages(unsigned long *src_pfns,
>  	struct mmu_notifier_range range;
>  	unsigned long i, j;
>  	bool notified = false;
> -	unsigned long addr;
>
>  	for (i = 0; i < npages; ) {
>  		struct page *newpage = migrate_pfn_to_page(dst_pfns[i]);
> @@ -1240,8 +1255,7 @@ static void __migrate_device_pages(unsigned long *src_pfns,
>  					goto next;
>  				}
>  				nr = 1 << folio_order(folio);
> -				addr = migrate->start + i * PAGE_SIZE;
> -				if (migrate_vma_split_unmapped_folio(migrate, i, addr, folio)) {
> +				if (migrate_vma_split_unmapped_folio(migrate, i, folio)) {
>  					src_pfns[i] &= ~(MIGRATE_PFN_MIGRATE |
>  							 MIGRATE_PFN_COMPOUND);
>  					goto next;
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

