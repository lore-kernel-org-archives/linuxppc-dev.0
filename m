Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D4F606A681
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 12:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjWjbda2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrR8T3qWqz3bqZ;
	Fri, 18 Dec 2026 23:01:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797595305;
	cv=none; b=IX2dAWV1voIyhtxiG8F+9pIJPlKEeyqItf7v6XaX9Xiy0iciPl7wkxlQBIV+4HWNQ/DmExlFxdNOosZS4XaJOlhSNWG+Zg/Ou0qhvb6eJbdCUaCwOdKRRZ4vIM3GbYFEx776klZUDri9bHIh27I8X4XzZ4xJ9snWiPJzHpBKybe2VyQn/8mD3Y9WSwzSnGKqDRh6/frNJxtvnBesYfas0pAFjt0QC/8EI6TBm+aCd6/57nTfahi1TUd24wZ/jX1Zv2z7aLZ3qDfJAWwHeFT3lh5dxbTguaiAmuhsGn1ep+IGUJzfuWZEMdPwFyL3zib3KszEdI5sfHNxMpUTBfZBqA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797595305; c=relaxed/relaxed;
	bh=mZysBODb691KI4Ek4QX0GBfjYiP1bdbF+DL2FvmSqfI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=MJZ3+zVyvGNEVHHPvjx72FueleRv+v4s6cXkybUSii1qBIVCATjazETybvucbz/4yM4n0F4HOElz69pC9tfFuWu93+aKhzR505xmEQmjVLrj26+52eLo5be8/devRsKGJQ9pxy9oMYRpTGs2BGVKVqKeaVM3lZwWpKT9dTG0QYO6CM6fLbJSbWzZp9OeSbP8hjLBL7YJkI5lKPy0UMzrCM9Y3NFeqr5+7XIY3nCX+MDFNWsKmPAbSTX6xkXT7tV2JjPnqO7Ryj0nMIPYUllswXupisU2qsM8eLeMt0mTKVhWr6LJ6y0fVsgA3Fsx1TEh2lpkOh/rYmlPjYAApu6nJg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjWjbda2; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjWjbda2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrR8S65yxz3bpW
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 23:01:44 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E234F447F5;
	Fri, 18 Dec 2026 12:01:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6F541F000DC;
	Fri, 18 Dec 2026 12:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595302;
	bh=mZysBODb691KI4Ek4QX0GBfjYiP1bdbF+DL2FvmSqfI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DjWjbda2+Jryhcogq+kIv+V3LJftavr8GCETChuDc4M3BttlVmc0nsXaHKIt1m0G8
	 Jq78/5efCGEh+f6rPfojSsQuhOCi6RNHnw7XJ0K8xIsAy50bR3dvWUlixGxu1iSybV
	 /gyprIo5hJsQRbDWbuTvaAaTo8AVnLBPvaQLvl3mOQf0Pgcu05klZ37gOCa/Pq20S0
	 GOZRu/Ky32KCtM/PrkS07bgk+ckPHYcvmoDlD1opauohmoR3IERcbnpI2GRmY9q3KK
	 uuJ6hDMYSGpzZpK69mVHrPc1Ixk/ENj7eqX1LAlfMnUQXKOpZN1WjuekBnXCyEj/ll
	 U2TjDrhcCTUaQ==
Date: Fri, 18 Dec 2026 12:01:30 +0000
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
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 04/28] mm/migrate_device: reject unaligned ranges in
 migrate_vma_setup()
Message-ID: <ayUgg1wN56rvloCj@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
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
In-Reply-To: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:04PM +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_setup() computes nr_pages from the unaligned start and end,
> but then rounds both down to page boundaries.
>
> If "start" is not page aligned, the rounded range can cover one page more
> than "nr_pages", and things will start to go south when filling in the
> array, as we would write past the end of the caller's src and dst arrays.
>
> All in-tree callers pass page-aligned ranges. Let's make sure nobody in
> the future stumbles into that by just rejecting unaligned ranges.
>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/migrate_device.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index 4f2f9f5576005..07bf84f6a8f38 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -723,6 +723,8 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
>   * Returns: negative errno on failures, 0 when 0 or more pages were migrated
>   * without an error.
>   *
> + * The start and end of the range in @args must be page aligned.
> + *
>   * Prepare to migrate a range of memory virtual address range by collecting all
>   * the pages backing each virtual address in the range, saving them inside the
>   * src array.  Then lock those pages and unmap them. Once the pages are locked
> @@ -785,8 +787,9 @@ int migrate_vma_setup(struct migrate_vma *args)
>  	const struct vm_area_struct *vma = args->vma;
>  	long nr_pages = (args->end - args->start) >> PAGE_SHIFT;
>
> -	args->start &= PAGE_MASK;
> -	args->end &= PAGE_MASK;
> +	if (WARN_ON_ONCE(!PAGE_ALIGNED(args->start) ||
> +			 !PAGE_ALIGNED(args->end)))
> +		return -EINVAL;
>  	if (!vma)
>  		return -EINVAL;
>  	/* The migrate_vma page walk has no hugetlb support. */
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

