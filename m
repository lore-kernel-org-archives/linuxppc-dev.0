Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044A0606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 14:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAaQvN0f
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqt6L3k1Yz3bmR;
	Fri, 18 Dec 2026 01:12:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797516778;
	cv=none; b=Zu1OrDaZaM6YXLOFlmSn3/M7qKYOULicY/yKD5yghqnHwLiCeZs5bINO8ROOQkHCsZIRxLm192DEnJMHVAQQO+lM2mCt0Jb0jspKJaHpeg8WJF5bMtSHPAN8Zwe/zmgddKS0vToNGq7KXOWdB27m2NL3aDnawQR8zZvtg2N+PcPi205LCCpiFJpRxoo5t2fmyoXxIwDmhLPdvySvcyz5GQINqDcCJOoYm1AjDMQ76eZbNh+YfDog5pPYgThocsHQoiPcer+wBF4ZvzkYljXisKFdnJrO4q+JY328bjuzhmHc6wZBQu5dtTqbNcSS292ef1eGE3Dcjn/DwuMxfvo5SA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797516778; c=relaxed/relaxed;
	bh=4Lm7juT0z6ocDJzdcikOQe00X9lXnusaUcYvdC7HtoI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=TPCYfvvef+hRmlLPxbtM3ZLirn0H31o1SfOAggneiZD6dlbozo6SOwe/1eQRkbM3wr4ODM+0pt6OaOXhVmdmvLQflk3lDzQst4jHp8CBWhVyaIKQlBLV4X104gVuxAFsg5E2RwWhcziK9mcTw4jxSi0NVuNLccNj2L/CAC+UiuX21q7J5fkMrmGh7v772IkO9R8N7bKi/ZwP4wTV/JZ58Zz50/C5XZ2geC5DbGoVa0oEW1SfIHjfKnh0MaG+sdgeMLg5cN5L69de5o+5/2FE1X+8iJOrK7Crc8JXq5lSIrIYR9JWiVF6w57F5fwBEV8BmTuW1K/JhzIEduEYz0RZnQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAaQvN0f; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAaQvN0f;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqt6K57Vcz3bmH
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 01:12:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7875D618A6;
	Thu, 17 Dec 2026 14:12:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCDF61F00936;
	Thu, 17 Dec 2026 14:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516775;
	bh=4Lm7juT0z6ocDJzdcikOQe00X9lXnusaUcYvdC7HtoI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AAaQvN0fQ0nub3Lz7+EhLZNYzQc8wwkfUQGbsFDRFxsf3UTegI6ZSwfkFCp8G2DcF
	 eBPNK5EO8jFk6SqDCk0cbUcZiWw45JmmAXC2tvN/OWe5ZTg0KHmSCtQ1bR2RXtdoZo
	 /t5vhvZK49KIMLAuQp6c5K2lrmY/B0oLHnoL57MUMQVXe0ZgP07t/BCngSMiReA0f3
	 ujdQNIfHgu3MZbNtKppDCFqi7AZ3RIiZ2hMVvs/7+Q9en2YmWRXpv0uwmcqYqSar3o
	 4Je1mb9Z7DbI0DPto5IBhQ/OQ3sJkX/fO/DJpFXeWY2bLKrwGwFxlBADJtPbKusM0N
	 /QDlEnRZ5d36Q==
Date: Thu, 17 Dec 2026 14:12:43 +0000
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
Subject: Re: [PATCH 01/28] mm/migrate_device: don't block on folio locks when
 splitting
Message-ID: <ayPt1KCwifBKhFBC@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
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
In-Reply-To: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:01PM +0100, David Hildenbrand (Arm) wrote:
> In migrate_vma_collect_pmd(), the fault handler still has the fault folio
> locked, while the function collects and locks more folios.
>
> To avoid deadlocks, it only trylocks folios it collects, similar to
> other migration code that works in batches.
>
> However, migrate_vma_split_folio() uses folio_lock() on any large
> folio other than the fault folio. Therefore, a device-private page-fault
> can deadlock with a migration that already collected a THP as a whole and
> now wants to split the fault folio:
>
>   CPU0                              CPU1
>   do_swap_page()
>     folio_trylock(folio_B)
>                                     migrate_vma_collect_huge_pmd()
>                                       folio_trylock(folio_A)
>                                     migrate_vma_split_folio()
>                                       folio_lock(folio_B)
>     migrate_vma_split_folio()
>       folio_lock(folio_A)
>
> No in-tree driver can trigger this as is. But two page faults can deadlock
> the same way if a third thread zaps folio_A using MADV_DONTNEED at the
> right time.
>
> Consequently, both tasks hang while holding the mmap lock in read mode.
>
> Reproduced with a modified test_hmm that migrates larger ranges at once
> and sleeps in the fault handler: after fork(), the child faults on a THP
> while the parent migrates that THP and the one before it back to system
> memory.
>
> Let's fix it by only trylocking the folio, and failing the split if
> trylocking fails. The callers then skip the remaining range, which is
> fine as migration is only best effort.
>
> This has low-medium urgency as we can trigger a deadlock, but the race is
> hard to trigger.
>
> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Seems reasonable:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/migrate_device.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index 3e5bd8a2ee136..d59413d92b089 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -96,7 +96,10 @@ static int migrate_vma_split_folio(struct folio *folio,
>  	if (folio == fault_folio)
>  		return split_huge_page(fault_page);
>
> -	folio_lock(folio);
> +	if (!folio_trylock(folio)) {
> +		folio_put(folio);
> +		return -EAGAIN;
> +	}
>  	ret = split_folio(folio);
>  	folio_unlock(folio);
>  	folio_put(folio);
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

