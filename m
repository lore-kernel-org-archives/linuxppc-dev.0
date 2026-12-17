Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4204606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 06:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cnVYkRXM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqgWz2VqRz30VQ;
	Thu, 17 Dec 2026 17:15:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::f32"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797488159;
	cv=none; b=iz/YtP3lEjA11tAvf/aLg5aipLSNDdd30d4I/KxAhFZCFVO1qd3KcJomKNDpZxoVu5Ex7saRUwMUTpkNUrSuR5sTCKyxIfFQylVe1+pEuxFNChqgnDovTnhJaxIhDlLWGU/raZShNNscu4Sc7h2yt/5BVoSsvEPWJ97daNY6p/xC7ToLeRjKekoT07Ul/Ua58dR7NzIagAi73w8RkmfqHtjADPOUbdO5lXTwe91Wlm8HjO1BbfeKS9Vhiaui0iDsvTmN1cd1malH5P0C6uKUBHLKKbalfV+7XPg9io+V0sWOwKZWbvT75812q7/THju9Gky5qW3ES0Z5wAhJkj1C1g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797488159; c=relaxed/relaxed;
	bh=aSsf/TJgnVhF7JWcZUTbT/InUKaNiTQ5Lj2h2NZr0KM=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=DgV+V0ChqH1SEXSPdUBBuQEBuCb+WKRd7BvXntVpRqTS00dLM31Xrwo+qmlZzNA+advQaVucILwPCm6rUY2AOLT+PbNBey/zA/qL3D4Nw14gqzx+3kGCKyoNoTYwr/vhKt07FX+vgs/JEGQIxSqOKa+KiFggNs+UbjFL/EGAoXbR8lrjMsIInvl5+jewUHtQ3okHIvxBPEI8bRNqg4B6u/LngklyrFAI6pWLFp+y7dFRqhKB5+uANYl56hhBalEJktuDwIaT0/O13Slx6ljpQ7Svq63b4Q0jYTueGBaTqfWto00mXMqOBbM7/gPRhJt93eoCVZ3wZ8hINwpDksgseQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cnVYkRXM; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::f32; helo=mail-qv1-xf32.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=cnVYkRXM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::f32; helo=mail-qv1-xf32.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qv1-xf32.google.com (mail-qv1-xf32.google.com [IPv6:2607:f8b0:4864:20::f32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqgWw6BtGz30V4
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 17:15:56 +1100 (AEDT)
Received: by mail-qv1-xf32.google.com with SMTP id 6a1803df08f44-92446832f5cso2702696d6.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 22:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797488153; x=1798092953; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aSsf/TJgnVhF7JWcZUTbT/InUKaNiTQ5Lj2h2NZr0KM=;
        b=cnVYkRXMF6YHg+rH/9Y6IYt1Tsf2ygYf3m4t2uVtTK6TtoudYeNl4pZ2m+XTVzkDdx
         HdjCXP4/pXE7wD2r3PqmB747O4sbBVBlsa6iXhwQNrAfM7/zVXHn6foVWmELHjVxe5sk
         e9eH7BOtS/hntSFngtW3neuhHPRVGxdkgpFn41Q1KAkj+7gHLT0XXBnU3XZHbfHhbHs/
         xToB6QtlwUTvMHYY6VobK9eivh22WYX5un4AJt8Zg6+YEpB94E5eJAdsQQqrRBK+NRp7
         X85+wN2OBsJCAZ2caOtN8n0c/vzA/gwrXj2IA51Mhngdt6pG4jIvVT+wF+UlfPiF9+LF
         0Uuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488153; x=1798092953;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aSsf/TJgnVhF7JWcZUTbT/InUKaNiTQ5Lj2h2NZr0KM=;
        b=etGc8IboCot4E04aKnGr1Zy/8o3Csz1XOC32xQKlfteJh58PZc/od+DzsRtV2yAwSu
         zlLPjN5eVqhZcriK3WuUaKUVbg5IyoOHZN/MRcl4hPvOGBMZWnne/sj6mmNu3k2oP+Co
         2OBRvyFT1ouFp/fSZXzs7nFsPt/PUNgLxasi2OoSSJjSa99urMOYQHalVc4Z//2m/sRG
         spMa4mToUYuMMf15w/YOtxc91bBnyYpZP2b00iXFRNsOyxmgtRUJevAU3Hp78B6SHqhW
         IGBmkbO3f1cdIbG8jAkJzgt7NwqD6SkQCkE1yAc5i4tHFy9QyysQzwYTdTxEyvyfyTUP
         BHsw==
X-Forwarded-Encrypted: i=1; AL+hErEicwPkxcM3xNaGspExNgbpK7w71BgYBgAnRl3Nzyh+K/qaoG7o5/OofLHC2dLWP7mQrflOc4XfW8LPT5U=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGOad/55iWNpKYkoYx1K82OegB45RQfrj5yM2DyT1k0OTXjoUmT
	4aNYUEeee2mlm1o3dWPSe5bLD5NaphPIz4i0X6my95BqXVg1EGthWvc4+GJWmJ8TjT0=
X-Gm-Gg: AZFdTZezfS0GwTVklf0X1LngeLVJidsjQaZpEA+5osQ3J/JkpQb53BxPGDYJwa74p0g
	Bc9g31OuzSh8xqjMIw5/IDjQNc69kVOE/ZHcuD3S3UEvgOxkfw9pFkPxKzi2ccM7HloC3NOQffa
	GFXpO+hTrbukPELlckSSAs74JBnU84DcqwayUTYfsZr+BXY8lFCRbU27itRSlVkael1HZ8LQtvD
	cjqsco52JxxH0E1CsGNA6M4G2eeLvxLAitTEpAPEkVDxO/X14t59aIisL5ZnoVbpcypMFlVspov
	32zZ9dCbREBgwiTiojdFd0sIh7KjSjh52yNt393zNcfQMSiXALD3JfVid+gnt3NZqRZkFiDReia
	LMk8nVClvaOjG+1heuasN4oiiyJPUSupSW7U6A/ve7HK3vweMcMcLyMI2j8G/YNEuKh6pLaySv2
	9GExM1h8R5meSVxjweIgMJljK93I9m9rSOHi3CmUJG69puCxy7LxWYnTjaI7uG1Eb/UC0hgWfqP
	G4XoCT+AMbLKzfvyPa1YDcfE8q8bQBVxZL+t/BuweytC6JF7NG0BT5ZgF+ck6vhssGsb88yQPTi
	9rNzsKIRU3SCe5UN4jVIuqw//KOG3ELniJdt6hjbrjVTL9dgyVlINXpacM6e4lcwYHfTBFlewdv
	A86Qnzj/ESCeUQXABsEYJS2KEWa4=
X-Received: by 2002:ad4:576c:0:b0:921:7815:2632 with SMTP id 6a1803df08f44-924533bbf82mr15180136d6.57.1797488153333;
        Wed, 16 Dec 2026 22:15:53 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92455fd410csm1810426d6.24.2026.12.16.22.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:15:52 -0800 (PST)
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
Subject: Re: [PATCH 25/28] mm/pagewalk: only walk PTE tables we observed
 without a VMA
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
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-25-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 01:15:51 -0500
Message-Id: <179748815160.2329398.14679420506482638529.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Without a VMA, walk_pmd_range() reads the PMD multiple times to check
> whether it points to a page table, and walk_pte_range() then reads it
> again to walk that page table.
> 
> However, ptdump only excludes page table freeing, not vmalloc clearing a
> huge PMD and installing a new one. So the PMD can turn from none into a
> huge mapping in between, and we walk the huge mapping, such as an
> ioremap'ed PCI BAR, as a PTE table.
> 
> Let's fix it by reading the PMD only once when walking kernel page
> tables, and retrying if it does not point to a page table, like
> pte_offset_map() does.
> 
> This has low urgency, as it requires ptdump racing with vunmap and vmap
> of huge mappings. No need to CC stable.
> 
> Fixes: 488ae6a2b933 ("mm: pagewalk: allow walking without vma")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

one question below, though i don't think it makes a difference

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

> +		if (walk->mm == &init_mm || addr >= TASK_SIZE) {
> +			/* The PMD might change concurrently: read it once. */
> +			pmd_t pmdval = pmdp_get(pmd);
> +

I think there's a preference for pmdp_get_lockless() here isn't there?

silly things like x86 PAE will tear the read, but also I'd like to
forget about x86 PAE some day bleugh... some day.

-- 
Gregory Price (Meta) <gourry@gourry.net>

