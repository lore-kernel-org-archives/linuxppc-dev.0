Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95350606A321
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 05:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lRPhSf5v
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqdtc1BzDz30W5;
	Thu, 17 Dec 2026 16:02:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::834"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797483720;
	cv=none; b=P4WIqkYZ449Pys/DKNyk691fYwUpCCcVzJb4TSEFF+aapDqyfMbN3q3reG1UeHBusApvvHVgirUatW8tYnXPA30wgKgVoDqsuAX/gTQNUABVsDGXMqj1YglEvaVQtrSo5SHA7EpsUFjFHpb44OoZcwCjJfU2HPZ0cZ4z0k6HBhOnwQeaocx9a+xlcox6fWBiuM4ZmxwcyTap3I/Tnt3HAdnU9nIhwTwEEK3S4us93OJfKsFzBLYarrrA5oE3B1VyYN6Xj/cUtKvF1moA6Ib+K9LUScWfiU2HJn7DwASw8YNM8VLKrtEFVO9RTWJJfxPg/zsFzI5R3jIDdLzo9SwXzA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797483720; c=relaxed/relaxed;
	bh=gpYTgew4SJeNwRkWfm8ENvFhT3nQ9btRpThQUV3aaOs=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=V6Fy0G1D75fDg5kamOf9ivAHw9TZ5fx3Bc2vgwZf2lf6gbRjBdtd0jVsSQ72QryFVCD8jdk4wfmojmmCebV7Qc6RUkvxXUQifuv5DEAymG2ZjM6nptMyyrtlj76fhmdrol2Eo67whnHXjYKyniIaJWlgq+YncJxhIWWAlOoKgLfBVipf9fwxII+y5awUVyRtaAZKtdjMm2wKHy33RJgRXZGTCG1QTrCbw8oSKPI21ojoQTKlmqOFi3mQnHkB/FxC5/3yu5RZ4Wj72zV6+T6dSo+4xzQXa6lD2sYZL3+Q+RLto9B4WCvqOw3HkS80qOTucCG/CALlaO34wxMbqH2idQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lRPhSf5v; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::834; helo=mail-qt1-x834.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lRPhSf5v;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::834; helo=mail-qt1-x834.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qt1-x834.google.com (mail-qt1-x834.google.com [IPv6:2607:f8b0:4864:20::834])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqdtb1W4hz2yf0
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 16:01:59 +1100 (AEDT)
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-5364d86f7f0so5464101cf.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483716; x=1798088516; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gpYTgew4SJeNwRkWfm8ENvFhT3nQ9btRpThQUV3aaOs=;
        b=lRPhSf5vYYRixIKtADv3paA5q09RQc10r6/stvRff1yVwozeJ1gsoMf+C27pX+Bk+q
         AZh96Nc/vmt0SvrCz1OChjWh4lj506UhjHqHPxeztcAzSL5N/q8t9gWktiVKCCzMfGrc
         FRrA6KLn201j5Q6MXf+EQV9U1mX1T+unT54MYeeO8hcVDeQGwOJ1F/jR/lJkeQJRAjOg
         jisJhqAdsCPsaM3J8CO2i4WLkrx0svITW2ifBghQpVjG5cilT1eKg5DjH9N6v0lMA8O2
         3CtOXXKNmXeoo9KWJjundzS2pC4vRAW/uTEKNF9tp7cPJETauUXs7ShhZYXcGYQ7dawf
         N8Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483716; x=1798088516;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gpYTgew4SJeNwRkWfm8ENvFhT3nQ9btRpThQUV3aaOs=;
        b=x2FUoNv1wq+bWDrjJx8AaNAy49J/Avb/rUyxqJUiW+IuPtz+IhzdKvTAtiDttIyskZ
         awVXiE0Tz0eLkNhI1Vqlmd1lpb9k7fUtbOZA6L/vHECRwsixKYflNZah0rEO8zuewDTP
         YZ/566dsq2Br09vjaIvJfFUKjJjh8CjSCO5x9HQcspw8b7jCuo+JSgLYi8itIxdIH6G2
         gIwjoiQGIds5PG/tSRUQMuYXhJq6q6hfAe4FDp3SvNhW/Mv8956n7yZ37vDFNndzimK9
         +cB9tCLYqTTkgvH5Q6atJoKuirRxVuXrjycaiBqPZIYdGK6vZurhgB3o6NN1tvaHlRiI
         2Hqw==
X-Forwarded-Encrypted: i=1; AL+hErHmtSfRrIL6plurbmzy4w8NyEdMPF4VtO8KrR1dHqAv+ggwlwQp63Nym+lcuEkRE5v2wGrz9noMPBJEJXU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFAtr3mVyZl6kfrzTOaDPUq+UDDRZkcLkUCYgq/RWPRGpmvDGqH
	XqqfcGkkE55qTpeS6RaToN2jBrQW9TwOP1CHEsISZUssFcYfVrh2REExMCamAy2HY8U=
X-Gm-Gg: AZFdTZeCN9D51zIOs35/Nvvh23mZpxxfC6FtSQ7u1tBjG1aS4UKFYiBsycpbhAfWKiI
	+My45ePzyU2iFf6dMxPMOHaq3oSlIhB0QV0mujQa3VeMANgmTC5q/cQtFVtvm2BZgeus2gWUZL9
	q5tPVJZS1lg5Sj7tuONVDmAz3dmx/Ui70r+l/yyJm96CWxLU6Y04Wcy+Fupp788OO+zyFgRMUhi
	MoEaStEsER6/EeVDIm9RDCe6SfcHvWUJTBYfiQXKLlgiKJbJ4U+/t2VK6opG/0wU6tlbo/i8sj9
	hNBPDRmjzWFB9Ep3yVAtFOwrcOYKUzlJggBDOjrB6LJNF5qh0S9Wxw4SVpHF3vmxacZ47EI3w79
	4T0SppGr61AyBhE/7K+xrlVYWIDytN/+ic5BAJPttb52aP6f+Dg5JYNI28J83VMcoyiDBWQ/a7P
	+tjoVRcLHuabqdhOP3RQpQnh6zqZzrNvzU7l6hzwl0/cd1SaZothnVZdRtgtZJubBE7su3QsII7
	d+mZMD6A27KVZxgEjVhgUxpRVYuBgBcp+td4vLXZFQBGioBGn4ugzeRQneI0N4k463KPdUD41QK
	olYwYsbxzFjBKn1pfm71aIA59OovRAnH4tuVP9JCsb4xKSPERlsCC6ZtoKJhDrUfR8r33pyFKpS
	H8aXS1lLzj2WwFKwCgGP4PDLwsG4=
X-Received: by 2002:ac8:650d:0:b0:536:691f:b7a7 with SMTP id d75a77b69052e-56050a346aemr7310651cf.29.1797483716171;
        Wed, 16 Dec 2026 21:01:56 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b01f9sm36876321cf.16.2026.12.16.21.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:01:55 -0800 (PST)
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
Subject: Re: [PATCH 06/28] mm/zone_device: clear stale page flags on reuse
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
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-6-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:01:54 -0500
Message-Id: <179748371445.2329398.18221404190271996307.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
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

Reproduced and validated the fix with test_hmm and kpageflags.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

