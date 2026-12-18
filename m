Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB0F606A686
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 12:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgcaK7PE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrRl41VxQz3brr;
	Fri, 18 Dec 2026 23:28:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797596896;
	cv=none; b=SPi3rqRS6kMqOfC4a04OIJdGzAurEJ4J7Upyh8lJjaudPxjgARbH6movmS/Bw8Z5gsLzlAwLZu9xcAAiLOnHEJQVxerts/TTC/u+KG5sk9YByz4YyQ/ZJ/xWiyq9rTt8GlRH8wEe8ofH7xLvhVBIXOticH8WcRwcIjkW54Cn6nnoEe3zfS02CaBOcvBmy6I7xgf5fq5kL42RhDNUh6gUeZ7Pv+ouDGHhUMqg2JTqmtGNF3F/ioGgRxaZnJP/7RabgCOoUSiG2/YlJbpGVLl6ZxsTVWorekVoeMI+eJjGt91wEUpFtXWQaAlDpJ5naLVbqT4R01dBFGnyDLQdBiybLA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797596896; c=relaxed/relaxed;
	bh=dan0A+hNuQVSKaZ46+SN96qehRQ7q+4G4hZ/9Kx47/o=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=C7baB3v27t1f+TlPi3yRhhx23aMQ2CvhUemklWxPGUKWTrlTNr/IfQHwvWv9RXShvE9KlGvlmdzMfGGSKOOI5MIxOP59Aq8oLaJOT5hF/aA4LNJ8XfoN0F9GT+qS/9vFVDFlxtLBE5lO6+Eu3pygUox2XJqRpuIs0FgzqFjJPYJ8r9LUSVMtz4JJ4ELedBhRN1C2JGFkhMrOGuiIfn36Wady7gFvpSxB8mYFhr8QFE8pO5abSlszobFUw5Obd1U2+ZYKAqi6Nt025rqDq0Yh4XlAZattn5GRAR7gnlRK4Mcx+ZONiZQH5g/pi5+7dp9LBKhA0yXkSpVQ50fqyDSKYQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgcaK7PE; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgcaK7PE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrRl32HMNz3brm
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 23:28:15 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A428F411B7;
	Fri, 18 Dec 2026 12:28:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36FB1F000E8;
	Fri, 18 Dec 2026 12:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596893;
	bh=dan0A+hNuQVSKaZ46+SN96qehRQ7q+4G4hZ/9Kx47/o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QgcaK7PEdGeT0aGZlyjUBYCK8GI/vc8p4pBRzS51e6DBKvYJgYf5mpq9Z7hT537Sd
	 5Bh4xlpa5IvFKCkiwmcin8s53dEZFm51jvTxEzO3eI3XMxBV9kRPTn9B0BIYntpAMi
	 i01sOXJ86VETfAR2LU8L1MdrjBxWa0M6tp4J/8jiGtRtepTxgDy0dU9oAn2VdrK64G
	 VW3n/f8/d1Y1KyGAawifWIYtRrycC0WrrfgeGojtdrn0/zXcpUmTe02TJ8W4sesT3F
	 4kKVXIy8pu0ggMftMepx2f5L9E0ADY8f4r/ruU8CWCIly0E98hITPzgiqjG6aoFgSm
	 +JtatY7IKrhYg==
Date: Fri, 18 Dec 2026 12:27:55 +0000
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
Subject: Re: [PATCH 08/28] mm/userfaultfd: don't move KSM zero pages with
 UFFDIO_MOVE
Message-ID: <ayUmvUG6F3EocKfi@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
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
In-Reply-To: <20261216-fixes_core_4-v1-8-294d43c772ab@kernel.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:08PM +0100, David Hildenbrand (Arm) wrote:
> move_zeropage_pte() installs a new zero page PTE at the destination. If
> KSM placed that zero page, we lose the KSM marker (dirty bit), so the KSM
> zero page counters never get decremented.
>
> UFFDIO_MOVE refuses to move KSM folios. Let's fix it by refusing to
> move KSM-placed zero pages as well.
>
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
>
> Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/userfaultfd.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index 4bcf18a2188b5..8f95f866311b1 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c
> @@ -19,6 +19,7 @@
>  #include <linux/userfaultfd_k.h>
>  #include <linux/mmu_notifier.h>
>  #include <linux/hugetlb.h>
> +#include <linux/ksm.h>
>  #include <linux/list.h>
>  #include <linux/sched/mm.h>
>  #include <linux/mm_inline.h>
> @@ -1455,6 +1456,10 @@ static int move_zeropage_pte(struct mm_struct *mm,
>  		double_pt_unlock(dst_ptl, src_ptl);
>  		return -EFAULT;
>  	}
> +	if (is_ksm_zero_pte(orig_src_pte)) {
> +		double_pt_unlock(dst_ptl, src_ptl);
> +		return -EBUSY;
> +	}
>
>  	zero_pte = pte_mkspecial(pfn_pte(zero_pfn(dst_addr),
>  					 dst_vma->vm_page_prot));
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

