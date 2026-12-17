Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F80606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 09:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MUhMHYvN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqmFb5KzPz3bn4;
	Thu, 17 Dec 2026 20:48:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797500931;
	cv=none; b=TFq6dTIiSmfqZqCNPaR51odpBbI157e+tQFvXDOOqadAN5IGeVmdQSuTPeGVnGmV8kleHIQpfqKWDaBP7XSeadxGr2Kmm1kTOiKFQA3sbJg7QH82arz73hbesJrTUes0mKVAKxVWJzlnuc0jRhBEWtPyylrhe5+dxNfNyQMSAERzh7IMAcMno4UbAhavnrQKEKurSD/IwKoySs/9yUNWtyy9NdDHj0uegysUc8mmjgZ+pymt+w2cjHMZJUcgCiKSeDhIi2drm6qckDAEPCAUMUKyrcUHli0g7Wzy97AifPYwRxx/XWOKQbSAoXJgZlnvmieCCXs9pGQpSQDzJu5MBg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797500931; c=relaxed/relaxed;
	bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=Y6ZQ5cFnCT3Qe5YKS8oS3eYcAHDmqx7ctAvOBhZKG545E46U/PkL/PJOaMzIh8rbkqzuigYiKRCY0P0QmdV+gOMrwqIoILUuTUCsS6+hLRKGltYeiKXaXWZ6jFgcjjn2nqPm8rcZVqjRSlbqAjB9N2GiDFHqtAarrUItGvlkEf0+ebCH7hXI6F71B4puFvzcTg8tkUYIyDm0+Tcevxq6NJKmd/zobH4fWQLYanR+1TZgip1XoGU9j3O4vFkIdLkh8ilwBWWPqvQ0QPX2a1L9v30s3qJruOSst8A/wurYoCMFIYgInMrwZcO/tpevGdD32PUwNmPEw6z+ZPIw02ydrg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MUhMHYvN; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=azpijr@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MUhMHYvN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=azpijr@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com [IPv6:2a00:1450:4864:20::42f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqmFZ5lSwz3bmN
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 20:48:50 +1100 (AEDT)
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-498f5fa5103so274163f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 01:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500927; x=1798105727; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
        b=MUhMHYvNd0yaQmcmiCe3VdDqQiwXADBTDhOZEWjwvJG09lwRzcRc9SdzXSUrp1leMQ
         4kVXB0Qo4TyXI2u8Gp5+3cYBKOVqqvYnUdYoFNnCxIe23FrlAllwLwgyypw655SfBukI
         1yzmRUct8WaOWiZ0wmgIALNIEgwCirLmrc9HkIoMYmxbGgN5zKDkeZYymV07JI1J/6Fd
         BJlozjyxfyyeOvzgHyinLX+0+6NECwHKVsgT7cnYCzfOuubZe99b2Q1B00ANm11X8BVX
         Mr34USmNxI0H5SMZY7VB7OTEhAzVgYHXmdHD4pzVLxlE+M++rmZJMeKoTc7UZpMv0MsM
         5LvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500927; x=1798105727;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
        b=ahhk4wi14m55cKpeF3MZvNntI6t6DNugJX7R97aCG/xZc9SIGmv+mYbJicBIrp6S7Y
         /YBe/t7NVWB4bkvoMdx7cWYaXiA8wUmv2p+Enp8YcUL7rB3zdsUN6T4yqozm1pJowsXc
         iDLumUstpd2rrfYuEBdYPTMK7xo1MC4fm9IHp9iee7TtFCNTLa4B1xaU2rKVd/uejq82
         N8f5cgdMewo85LWnmCl6jvEZOVHHkKE3JgxxUAO4WdsVA0jamJC2zGSXB1N1z/2Fjk5S
         DELdMB5fLIakdaObe8RNQ7nyeG8z+OCC9VuyvYJP0LlfkzYsZy+aAniUJUZXqE0HZE3Y
         uZxg==
X-Forwarded-Encrypted: i=1; AL+hErGEUI6Wlc4dKw/JmmdECjrRvxmJC5vp0cJ3odaoNBzElsuTI9d/wjJeOg6rX3o5fEXYAXa2jBGw7OPSDJM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFM5/hkUAl6LrDrPoG51YmVdbBtcbeHDQqyaApBiNeTY3Dt5zYE
	wooDVL/xU5NI5Uf8nXPe+tYvzWRMoOYD2KXy2vR/FthqgBdcdMvqqapF
X-Gm-Gg: AZFdTZfoHz9gt6WAlAqHfsZJB1lzN28a23uIYX6VSo13IMGzxpPl9Dy61qnBEbHKKVV
	3g340ZN3F3OVvxKLjDg66BV0i3CIyN0lXmUd0qQebRCFJfRJqfm6j3aX8H7OBjvNmyrrh563IWU
	4jrsaQ5x97mSN9aqakZvaUg5OjJjEKk8aZGVoaNzjX3mRS27lxloaqmdwQhqe9Cywzz6nmmeKBf
	+ypoexBGdFSy2klYhE0snHwP4S62iRiceOG8lm3TtGRbhrEfE/n04EZs7EWtQfihd74+yu7twIk
	QeK3lETfkEc205pCaGWqfJbSb5q6Na6kToaemqEuWCNfaUtGZUxZTQiuDtUtNwLkdc9KsOLWbWc
	1RAkGy6s8JevrDN/nuooOxelYj29t/oM9D1ND2J4tYoD+tgNpEqTW4z9oGlUDbC2dJWj9KtYl6l
	nX+fShwwkP7iGtIfbVRB2p7azG8vADb7H6f5ClXVRgOM8scscnz/fWzl70BmH8LYloWHjK+Rjax
	Obx495iG2sJ0k7JsqcOoPojFgiWlsvQZL8fzDAcXzU8gF68eaeR6OPJK+CLXSP6kX9GvOOwy76B
	hF3+GPWgsv94Plgy4BUfbZgiSVBY2CWD9zFUy+uOGJ5Cv8rJ3H2lNB4+PNAYw+2H2TemJEo9N5K
	c9Q==
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr39715f8f.23.1797500927451;
        Thu, 17 Dec 2026 01:48:47 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12067465f8f.51.2026.12.17.01.48.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:47 -0800 (PST)
Message-ID: <e1bcb601-112e-4fe1-aaab-1bf6dc346035@gmail.com>
Date: Thu, 17 Dec 2026 10:48:44 +0100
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
Subject: Re: [PATCH 24/28] mm/memory: compute vmf.pmd after checking the PUD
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
 <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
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
> From: Chris Mason <mason@kernel.org>
> 
> In __handle_mm_fault(), pmd_alloc() computes vmf.pmd from the PUD entry,
> and we only afterwards check through pud_trans_unstable() whether the PUD
> entry actually points to a PMD table. Commit 625110b5e9da ("mm/memory.c:
> fix a huge pud insertion race during faulting") added the check, but only
> after computing vmf.pmd.
> 
> However, as page faults and some other operations (e.g., MADV_DONTNEED)
> only hold the VMA or mmap lock in read mode, a PUD leaf (e.g.,
> device-dax) observed by pmd_alloc() can get zapped and replaced by a PMD
> table, for example, through a racing page fault, before we call
> pud_trans_unstable(). Consequently, we would treat memory mapped by the
> PUD leaf as a PMD table.
> 
> Let's fix it by computing vmf.pmd only after pud_trans_unstable()
> observed a PMD table, which cannot go away while we hold the VMA or mmap
> lock.
> 
> This has low urgency, as it is very hard to trigger and requires PUD
> leaves. Still CC stable, as the fix is simple.
> 
> Fixes: a00cc7d9dd93 ("mm, x86: add support for PUD-sized transparent hugepages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify code and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

