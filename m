Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E6D606A32D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 09:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dve3PF6z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqmFR2Yzcz3bkb;
	Thu, 17 Dec 2026 20:48:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797500923;
	cv=none; b=HOpvQ9DaXkOqzyWVzgFHUNzB5QEag7SJ+H1nu/w0eqNmVnF2BbNebpkzrt2utTUnt3EixaJwH6fDNrPUY1d96sTRolRDF1zg+tTSF/iajsBLggPfTm5JguZ6WZGT1bJZVLu16UInHjQ0lCKF2PWYM6y+pZpdG658shGwvbHEshsXfkEjwOj9mPSmNbJ+4twRfFFKLkfbDIYAxXcZY9LkGKIzcXIWdnruBHO2xP8ydf7pBwFXSblv81/P2G+s4SFoXniCyP+YAjmb83bh5IBxQ2BrbjHR9kh4BLTqZtqTP5gBJYgtY6M/eQPXnyfYmOYARF4WtQ/uliHRhIWPP+3PuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797500923; c=relaxed/relaxed;
	bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=DjBUb4fTTgE0gU7weaAdxDAtx8kEyimIXzuAQ/BjoMg0TKGmr25rpVAqcm4d8vBWWzd2CUN9XteBZQ8x7HbzI06EDF+4V9wJPjUQEEA4xNzTGxgmLzbSrNrGbqxfxyAbgMg97gzpNksFi2jpxI6Mlj8U5w2RGm4hQHiXZl4htmGs8OvEzjpIpcFBk1xLZndveq5+zHxAueeQEwyzh32HeVDSZtgFroBdGoTFhHLpfxE4cke5wvKzpc+xJ1yr/xePfGGo8nmMyXI144a2z3RMTMtYgXzwTInL5tFjKMCMsQzZG6QcBj663hBPEULNgolh7skA5/iBX7Z4zt8V+aoM8A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dve3PF6z; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com; envelope-from=azpijr@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dve3PF6z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com; envelope-from=azpijr@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com [IPv6:2a00:1450:4864:20::42b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqmFQ2k6Zz3bfF
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 20:48:42 +1100 (AEDT)
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ec860521d9so189521f8f.3
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 01:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500919; x=1798105719; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
        b=Dve3PF6zosnYnE9OQJ6n5OKagNBpkbGYF2CaS5k7kue4bmE1daBmi1ZETMgvuS1sh2
         QtvI5Ww4X2AVzPp2uTf3+9YxXbYZpclaEwhMZfTpKSBph4wcOInouaTTvRvvgfsGFOnJ
         TwuipMw1y5YuHZvcMUq4CNZ0cLqPVbESRzmzIbmERq6f0TE3TPkTtr0nkAbxDR63WZHY
         OwSByRMwR/axeTbqVzRF7rCoZgcFy+k53I7eY5f3Eqhzf9HEt+BozWvaHzigARSnupDW
         UI57S/shFeaoLq04YrTpCkGBGYr+vKeciH070OTVogcl8T6kDxBcaxESEl57iMRImTiu
         uLtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500919; x=1798105719;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
        b=tNi6dPAV+snrI0SUT4Vobjj8EJMKWfF/5vioPG5lktGpqE/A4U4psQjNBl9ExY2K7J
         GnrYdtOpPINoJkPllRUSkbwZcnWkAWXBGau2O1UHI2jEu3DZ3TO80wUtLaK4VmrnQeyX
         1F1J6A6dpsPClHZwPsg2bJ9dqp98nBVFWtAoB+qyv6j++g62jUlKVVcbzJeKwHmyslDB
         aHyjkDyCsVoThlLXQzVbkMChjYzqGNxlJXe3oRpN0GfbAaZc1oIHxdDnbt3tpYF8ba2x
         n0oyi2lIPbmMxaIiDtotTsU8Nr1mCv6knh03KmHSriREEjmBhbSlBhEYDGpr7/hC4x3E
         l45g==
X-Forwarded-Encrypted: i=1; AL+hErE4SyLCBhA4SUNp2lcGP8pQDyoJ2Rcweps+n+kkq/ckW+HRSJGs/NzdBeZ5lOzo1X/tDLaUZF7BkNLPlOs=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGMaz0IvplJ6PHfv6VFtfCqu3JDqQFG1KlA1L3/o3s70jYjQy8+
	Su0flV+OyA8bqiXdGGL/+RmUZexvPRzQZYMY5uiaykyGk2oUWWxaCLJ6
X-Gm-Gg: AZFdTZdbXoK2z8Dhv9vSgBZZ4mO9k+S56s/0rSgwLNYhoim8KtKc7p9jkO+XQbXMUBl
	YlLAlvV2tec2SosQ6eOtAgB3gMwwuJ1lGFYCYk/IpmmVCG5Uosx/CcSrWwkqZbmKaNF46jRW2HZ
	Jsn9t+s5W9p6wc4vvehsfO+XBVNRHvfTUYpMwZ1zL51c+70jyrelX1oAevycEUiBzkTVCW0ty6C
	z8nlW0twyzfRpYpP5iqLnYBBPGsDe8Zar3jTs/9w8MYWzP0aDecFW4VH3d6dHy/udTCnjYWB/aU
	t5gVyW2oHm7r3EugRcxB4mA0iK5ZgvzHbeE0sxFgDSoZRLF7XJbvlFTw7xrVT5N1xhcZ1KV3FY0
	AmMvsru6G+l35d5PBiBTWhtH040+dbfNFbSj4OOqonyu+Crge4pJ+TUlRibVIr59Yoh7nkYgETp
	WZ5UabKhncQxp2magyTBcFsXgRWoTvkL7UfPIDMcaYHj7BhyxFLwwAASnbaDmJvIiVroyEfo4NZ
	G0TPJePlrppwuLhhp48wzl3mp86StBeF2RhOcRQ4DbSVU+a/An9U22YRdVYWy5L2kU5rRosnJqT
	8Vv9pKnYHMtbwpml063Lt5KPRRIYlpZxbMQctvoyH679M+3ch+ABTyxkErAPDUbiUlHJHdxuC38
	wTOuiu2H8VXpTJMq0HCDME4g=
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr1395327f8f.9.1797500919119;
        Thu, 17 Dec 2026 01:48:39 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12067465f8f.51.2026.12.17.01.48.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:38 -0800 (PST)
Message-ID: <89129ba9-3032-44d8-8d96-25c611199b8c@gmail.com>
Date: Thu, 17 Dec 2026 10:48:35 +0100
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
Subject: Re: [PATCH 21/28] mm/memory: fix marker drops in
 unmap_mapping_folio()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> Guard markers belong to the VMA, so we must only drop them when unmapping
> the VMA. In contrast, uffd-wp markers of file-backed memory must persist
> until a page gets truncated.
> 
> However, unmap_mapping_folio() currently sets ZAP_FLAG_DROP_MARKER and
> ends up dropping both, which is wrong. As it is used when truncating and
> invalidating folios that are still mapped, we can silently remove guard
> regions, and when invalidating, also uffd-wp protection.
> 
> Reproduced by mapping the first page of a loop device twice, faulting it
> in through one mapping and installing a guard region in the other:
> BLKDISCARD on the loop device removes the guard region.
> 
> Let's fix it by splitting ZAP_FLAG_DROP_MARKER into ZAP_FLAG_DROP_UFFD_WP
> and ZAP_FLAG_DROP_GUARD, and only dropping uffd-wp markers when
> truncating, using the new unmap_mapping_folio_for_truncate().
> 
> To reduce churn, keep ZAP_FLAG_DROP_MARKER for unmapping the VMA and in
> hugetlb. For hugetlb this is fine, as it does not support guard regions.
> 
> This has low urgency, but as it can silently remove guard regions, do
> CC stable.
> 
> Fixes: 999dad824c39 ("mm/shmem: persist uffd-wp bit across zapping for file-backed")
> Fixes: f807123d578d ("mm: allow guard regions in file-backed and read-only mappings")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

