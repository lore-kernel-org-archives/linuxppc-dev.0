Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EDB606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=I08PE3ch
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqfY82wZpz3bkd;
	Thu, 17 Dec 2026 16:31:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797485516;
	cv=none; b=lV97R1PylKEgNXdfiiao/c3I2matiaXXQf3uUy5hsOVxVbiSTl8DhBlSEVSeoNj1OYhc1XKleFQt3l7YbxFF91NIe+LOfcWJGjqYnQk3dptdXnNEZFDYTsqA3tU9/p0ayfy+T16MlwG+7Agz7aIPm6ykVGrKkHI+aQGX6Ktoth3ZSW1RHRYE+AJ1EnZ3yMAUuhYxV15blauYf4rsqSlZJPAO3dXTocrmq5EtUWCjyKJ/vCUiEe1qi/CiDGuDfjtI52KXK62rv7XhiT2AaSSjGPdVQT3uJ+b4dymq3MtYvgRg+wrBlNYVyOMYFs4nGy5bDnYhUnGATOwJo4HlhowcMw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797485516; c=relaxed/relaxed;
	bh=FEDR6k+ae8rGiwfLuXTDXlgsoYnXbni2/7rZeTAUw5Y=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=MIzf7oZ58FM2HK6SmaN5cApyJqGrtdlJriKgr7UZ5mHN+ZgWO8/57oT+Z74UQE1Kaax2f6a1mchgtMv7qdAV/zcGBAQIc7CA5iyV9weK8xuzVaMbPkrEFuFdiFB8WntpGO2T+iUVH2MNKZXLv3O93OaiRuMaMKBQKNc9bw6Nlt69gQzZh9n1DVvLAl1l4lZxEDwd6dZsY5MKEUJ6KaiUSNBGugatk/bgulvOt4j9kVn/YN8M2Nx3ncBdQjnGTJsGCaRdgT2t1omry1W5JJcZ3/am47uaKRDTalbM92HmxSNm7C+jZQKgCTIiOgzTxvp4KIOc+UvCPdmBg9pXw9Cdvw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=I08PE3ch; dkim-atps=neutral; spf=pass (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=dev.jain@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=I08PE3ch;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=217.140.110.172; helo=foss.arm.com; envelope-from=dev.jain@arm.com; receiver=lists.ozlabs.org)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqfY60pSBz3bfY
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:31:52 +1100 (AEDT)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6E4021476;
	Wed, 16 Dec 2026 21:31:17 -0800 (PST)
Received: from [10.164.148.74] (MacBook-Pro-3.blr.arm.com [10.164.148.74])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C174E3F86F;
	Wed, 16 Dec 2026 21:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797485480; bh=fa6WhJQnxuDvPxyKLytCbQqUqYC4Bm6OiYPsIbqBbZo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=I08PE3chgmSht5oMMmSNkQOslK8h2+dL+5me6LWXPmwahGDF6gazlyysl87+Sno4d
	 Y68fc0WhKJHTbx4Jnv0I+CXLDDnbrIOAJ6gPgQjPYVa/cop1Iau4hQTk+o41l4tkKv
	 ZM6qXjBtvVs3uTfs0eBh3suX7K5+NrKeLUVejBPY=
Message-ID: <b6e66229-d6f5-42cc-a00c-edcde66a4248@arm.com>
Date: Thu, 17 Dec 2026 11:01:00 +0530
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
Subject: Re: [PATCH 14/28] mm/khugepaged: don't collapse anonymous memory in a
 reaped mm
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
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
 Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>,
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
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 17/12/26 1:33 am, David Hildenbrand (Arm) wrote:
> We recently taught various places to check for unstable address spaces
> before populating empty page table entries in CoW mappings.
> 
> However, collapse_huge_page() doesn't check MMF_UNSTABLE yet.
> MADV_COLLAPSE can currently collapse in a completely empty PTE table,
> effectively placing a zeroed THP. Consequently, anybody still accessing the
> MM reads zeroes instead of failing.
> 
> Let's fix it by checking vma_may_populate_pgtable() in
> hugepage_vma_revalidate().
> 
> Note that checking under the mmap lock in write mode is sufficient.
> Collapsing file mappings already checks under the PMD table lock in
> do_set_pmd().
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: 62b98015d988 ("mm: enable khugepaged anonymous collapse on non-writable regions")

So before this, an empty pgtable got writable = false and the region
got skipped. After this, you could collapse an empty pgtable, which
became empty due to reaper zap, and read in zeroes.

Reviewed-by: Dev Jain <dev.jain@arm.com>


> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/khugepaged.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 1c9fb79abd627..3a43063077ad5 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c
> @@ -26,6 +26,7 @@
>  #include <linux/pgalloc.h>
>  #include <linux/backing-dev.h>
>  #include <linux/cleanup.h>
> +#include <linux/oom.h>
>  
>  #include <asm/tlb.h>
>  #include "collapse.h"
> @@ -1053,6 +1054,8 @@ static enum scan_result hugepage_vma_revalidate(struct mm_struct *mm, unsigned l
>  	*vmap = vma = find_vma(mm, address);
>  	if (!vma)
>  		return SCAN_VMA_NULL;
> +	if (!vma_may_populate_pgtable(vma))
> +		return SCAN_ANY_PROCESS;
>  
>  	/*
>  	 * We cannot collapse VMA regions that do not span the full PMD. This is
> 


