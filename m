Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB853606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=k+WWSMZt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqyxx0gtLz30M6;
	Fri, 18 Dec 2026 04:51:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797528023;
	cv=none; b=ZOVixP+0rKBGDacJYfdYYgU62+ZmXnQK11epORs4/S6o4jDFSgR1ZjeeXcx5Jcg4i/d0HyWcNy1jexjkS3dH1Z9iBQ3NWoIHotTSsGh72hNAqrLL4uh7GTKb2Ox7R0Lk1FhPia7VVB5mGZ7ONYOQBrmvyVlckwfmLlF8hiVl3iuIdYIhwcjwU1Uzyy9aifUY7UZvlfPybp1H/fYaKnxdntJY3YaQtzzcqRbvHjoPWKFliUXKIVc0riKDe9nBn4rg8jzVzgaG/T/drHkqG1hqMekX+4Ryu8ZQqlirNxsz2FdAqAciCxQI4uIv+aPo6nLmsXBO2QgIvIDFxFa3s455+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797528023; c=relaxed/relaxed;
	bh=s1l/VJuQWdNo7ld2aF/MKPnlZ8YxhGIQ6UKfewgeAVQ=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=f2urNlxNOKRdYEaiFJof2ASE+3Tz4V4Tm1Vw1m407Rw3LtOTQjM2zbOi5ZFWNudtVO3L9/RsZ/q2+YOaphBlNdtnoF9tlHYdvGHYMhHKULF6FnxljeFOZ97bN4aSdl/IKqGjJlYyZbOJJjLbBbg+P+qI/DQCZDnUSh8SseDP3LEGW6V87PMMVBJeYIfSfpt911Pz5cCa6LlTDoYoWeTkOkpeRDf1kuIQr0+EAX4Ykcjl8g15Z1Wrj+ej7qDClgFaUlHMsfTWN3FkGUiQZz/E5Y+Vu5gEW8T7QV28kR5AVrB+05b1AaTQYZuVtp65L9XX94Wnisqqu0/yE6mFfqzgCA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com; dkim=pass (1024-bit key; unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=k+WWSMZt; dkim-atps=neutral; spf=pass (client-ip=13.77.154.182; helo=linux.microsoft.com; envelope-from=namjain@linux.microsoft.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.microsoft.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=k+WWSMZt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.microsoft.com (client-ip=13.77.154.182; helo=linux.microsoft.com; envelope-from=namjain@linux.microsoft.com; receiver=lists.ozlabs.org)
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqyGZ2mwQz3bRp
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 04:20:22 +1100 (AEDT)
Received: from [192.168.1.70] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id 7120320B716C;
	Thu, 17 Dec 2026 09:19:32 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7120320B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797527989;
	bh=s1l/VJuQWdNo7ld2aF/MKPnlZ8YxhGIQ6UKfewgeAVQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=k+WWSMZtVOWRrBNcyl9Jsc/72dXu/3cFMt1/Uc1AdMHlmzt21Drtwf4kppcbCAZgH
	 0E+NsBmeOkMAqKjIGgidOG4+22usxizxyrhqqirLe3CA0QXjQuCOUk2ErUUAFftBwQ
	 txeutTokWR3YsMoUrpEAgfWJka80A8QJNVlBoM4w=
Message-ID: <898a81ae-ef7e-4111-977a-557c8aa459fd@linux.microsoft.com>
Date: Thu, 17 Dec 2026 22:49:29 +0530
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
Subject: Re: [PATCH 10/28] mm/gup: don't follow special PMDs and PUDs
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
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/2026 1:33 AM, David Hildenbrand (Arm) wrote:
> follow_huge_pmd() and follow_huge_pud() are so far not aware of special
> mappings that don't map a normal folio; they only handle the huge zero
> folio correctly. vmf_insert_pfn_pmd() and vmf_insert_pfn_pud() can
> install such special mappings.
> 
> GUP-fast rejects such entries (special PTE/PMD/PUD bit set), but ordinary
> GUP only rejects VM_PFNMAP, not VM_MIXEDMAP.
> 
> With VM_MIXEDMAP, as used by /dev/mshv_vtl_low with large PMD/PUD,
> GUP can end up grabbing a reference on whatever pfn_to_page() returns.
> If the PFN has no memmap, we can crash. Otherwise, we might grab
> references on free or frozen folios. If the PMD/PUD spans multiple
> folios, we take all references on the first folio, but unpinning drops
> references of the other folios: we leak references on the first folio
> and underflow the refcounts of the others.
> 
> Let's fix it by using vm_normal_page_pmd() and vm_normal_page_pud(), and
> handling special entries just like follow_page_pte(): fail with -EFAULT
> for FOLL_DUMP, keep allowing the huge zero folio, and return -EEXIST
> otherwise.
> 
> This has medium urgency, as it can corrupt folio refcounts, but only
> privileged user space on OpenHCL can trigger it through
> /dev/mshv_vtl_low.
> 
> Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>   mm/gup.c | 22 +++++++++++++++-------
>   1 file changed, 15 insertions(+), 7 deletions(-)
> 

LGTM.

Reviewed-by: Naman Jain <namjain@linux.microsoft.com>

Regards,
Naman

