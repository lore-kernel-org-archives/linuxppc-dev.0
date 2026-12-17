Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D07A606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 09:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xonzc4RW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqmDx4WfNz3bfF;
	Thu, 17 Dec 2026 20:48:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797500897;
	cv=none; b=A4zlj5U08At0n4TJAvSTTXELPJmfiTtQG+1nYnwC9QRqzAAd3etvatFWc5imCjxHbPPu6DcZa/Y/WIMNEGHaO5PeVD+fVwsd0xSnvHoSB8wFUy3TRDNMyXK0tfuT9zMm0vV+NCyB+WY3T0IncHBe5dmTG52S3Mwsui+kqD6If5sAee2NXEDA2/9eu0fCxiQKEQJVJWg8QL4CtnGpSbqPNyopNyOTFSkTgS54NjaxHoxMfk8nNFTGqnxp3+ZcHcu3CeRphWknthQl3whPWqS413eNzp2zArAA8ik1/vNheC8ZDY6tHmApUPWc8uFovp5IYyKR4/pzVfswyp/mHyqLtw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797500897; c=relaxed/relaxed;
	bh=9UxuA7SyIdrprXbbWT5PJZjTz9OuknmQrwDkL4xo8EY=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=A4gEMxkd8Ory5ZBpm08kMTtUF6YbJ4ZnRasleQ9Rda4f1NM/XLzrBdIih2ByNJtOGASm1otFrYNZr2RqkvClLQcHJsSK2TbjWKWjjjh9+qApwBapvAzZAoy0zci312XtVx+UNAV1aPfNk2DKJX20eJCI3Rk6ZqyFVPPpLUdezlMdMs8T+80+pzrCaNyvpi4TJHm93tqmOF6tOdxWpyPM5TjwvZ+o0/erb1Nhw8tOHwJsJjrB6071dCgw48d+ovz7qS5iXWnBgroHt6kO3b78Cw9Ui8/B073UDaEf0Mdz2aCV8L8KQvlrSF3MMDmhq7OSqcoiElgDGWNC50oKfecIQw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xonzc4RW; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com; envelope-from=azpijr@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xonzc4RW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com; envelope-from=azpijr@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com [IPv6:2a00:1450:4864:20::42b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqmDw1Qbbz3bdq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 20:48:15 +1100 (AEDT)
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so279028f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 01:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500892; x=1798105692; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UxuA7SyIdrprXbbWT5PJZjTz9OuknmQrwDkL4xo8EY=;
        b=Xonzc4RWwauvK7E0kZG0EFodtKeF9S+s6vbStAyZEO3PS0EecaFUFqykhgidmKp/Dr
         /qhipifsenjtbuHMtOTJ7/X/+ze5H/ENbFhWGVw9ONfdoubPUlokb5Msrx+GiBLERIS+
         tu4SRqi7H1RnF6NyCaGJonxGbIkKSxsZo5RERdGn/glaqPExasyvJxCQ24LqRgD8hJZa
         eHn3Hd5THyLY3izn45NIPOk3v9A8me+FICwaHB8vWlKPpYAoyOiTcl4yRQ8TZSflTBFm
         OrSecGHfh8ublImL2rIfp6xyi0QiDxbmeHQ/o/IK7LpsCT++swsUY15aF0cXyioGybB+
         bC3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500892; x=1798105692;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UxuA7SyIdrprXbbWT5PJZjTz9OuknmQrwDkL4xo8EY=;
        b=ibBMjqEKEpeQb/m6+/vmaaD/fwwHFw2mIjvhsFAZtTanbKbx+fsais2L6jpO9zI/Fi
         lppbIuWHKPr94qMyDb3rp9JJeOBmoX3/7T+4xC3A6NYJG0RashmLz7e2uOIglo4rcRc4
         ZFY+MS7YSjWLrvg70FA67yLMLnQeVbMuPRIBZZ5hU2w3S3qroLnrxAmjWItZ4AzMiRtN
         AusuQH8Oh0J2rTYQC+hvibTZcW7pKXilubwrn5yi1W2zQK0ZhorzvTUViTg7ZOvZVFHC
         ElqKQnJC4J8z8L98w0UMkgwnZp2pYtZPEjW7gssFCnLHFXOfRNykailML6nJAhTrYwrO
         yT2A==
X-Forwarded-Encrypted: i=1; AL+hErGO9NoJ9kDFZuA7xMlrCC7oykqGI7ODuK4QBTWfzj+CUNeQQDvOx8EySqEzdZeZ8hQXKK9Kn9UiIogG3u0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uED++nZT2sQ3rLt3GOq21D4QgfwolbdrEP9Ob1FNE7rp7uio4aj
	giOaZd27UN1zIGN9Ig35OVxyxBv/zR8ykGsWuS19hUdYeCbEWmolKL7J
X-Gm-Gg: AZFdTZfHu7rMu1qOTgpKG4ofYizKS5nuoW6L9TGmtAcG5SMqE/sRLqj5lZW5zq2r2cB
	VFIABkKVaHTNj9td8FASsv/phxANI1a5BghZ6ozL5amFHKaQlDaT3KQX2Yll5BHFhbpqo2CqjLA
	npcwKeGgXl3SRjSeaWxuUNkKwoej9uVovMV92PM4S8wgpVMqfMMc5wS0CevQWk9uHxsgJod9FBY
	ZAjYxp1xrqovMjE3VerUHSKj3+Jp7dvK7xa4vQX9ZMSEIJJC1vcoAYg6DQehyZNnkNZv8tLvoj8
	3FhlgPnlVyV+sCTXjaT0atTm7XQwBhXyt1SWS9/2mh9KIYCp/dnohuxJjF0WoBvpPxix46fR3YI
	5XwoDRkT4uxPOKWvpuJWe02vKK/ncRBPZnDX3nfXwmMauGyeS6mhvann0J3WqOoM8SzPsxdy3vV
	Mc2kIiU8gbfgN7jGEwhK22Q5r3AGzi7J6buNdiBM13ThyJm2nGMRZg0kSlXvcaTxMQ3oHevQsnF
	6QATH7yVWqf0RW6YyBqrOekbeBeGMymUVbF3IIo2vD5AHNwVh9pLEjwaFBDQsouDYjWyuHnz6DE
	SexaYbWAyryy17dCAlHYlKkuyfivn22vgUPJHeftG9ak0E7jZnbGCtYcSj5hRF0=
X-Received: by 2002:a5d:5f46:0:b0:4e9:36a7:f96a with SMTP id ffacd0b85a97d-4ec1a883b98mr2652744f8f.4.1797500891647;
        Thu, 17 Dec 2026 01:48:11 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm11602596f8f.33.2026.12.17.01.48.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:11 -0800 (PST)
Message-ID: <766c8e00-d913-4d2e-b702-7105e75859d5@gmail.com>
Date: Thu, 17 Dec 2026 10:48:07 +0100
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
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-14-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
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
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

