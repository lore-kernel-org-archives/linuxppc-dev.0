Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98592606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 04:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=B3d6x/+K
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqddz1X3Qz3bf2;
	Thu, 17 Dec 2026 15:51:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::f2f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797483063;
	cv=none; b=DeDDGG+kqrB8dfn2Ufbc0WpRyX3crdlRoXW8t4DpVj8EJfK30i+ll+YFKhriYQaaFgpxiBTpo0VySEttslLU4fDitXBq1HU5gXoM08rP8T46CyRqaMYm51+LiYOslDjShsgiAGiBcGG2HCAXhFNUTHKdHg0i8VCbdTDX5PnKYgAKQYLa+fbZuh9Bv2abJ8YNzLYvCWZYIG/Bz3EQfGpGz9iRhCBIurObZrqtAn9kzy9yIoC0TMh6GBSOX/bf22WSS+8PhW1eD6uJR7iWIg67zogApC+WUOXp/WHyZ45X2b0zOrba/cSeemMhSSHiAuwYRN54TCIN97+avRxBLuTWiw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797483063; c=relaxed/relaxed;
	bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=QuhHhqEksDag/V1UhssK2ZmIm3LBcQhLhOB3jCtJOWLRjkxALA4LTji9z9xixo4CCYB2Y3FLLDOYQcPljYQPc9n4npZmMpt2AgVJt3VPDO6Ubx7G0df38CKeXTbr1ymvZbZDodqaOO0os8xUhg3VS8dvWowGKwUm5OYfiY+S/f0+DiTmBkl/ShhNrf1i6VQKTVssyQJlZZGGHYapOq33OniuCOQkaEbgIcb1ICCJTciM0Zu2lC/+0gcYBtePa4eCiBM40nlqMRlbwaLY5ubdRVp9MIhsSvRVaWfF1D0hmoGDI+EZQ0UynklpBcLLKMghqo6MdrN8PHXhgOJhK7OkGg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=B3d6x/+K; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::f2f; helo=mail-qv1-xf2f.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=B3d6x/+K;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::f2f; helo=mail-qv1-xf2f.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qv1-xf2f.google.com (mail-qv1-xf2f.google.com [IPv6:2607:f8b0:4864:20::f2f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqddx5s9Tz30Vm
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 15:51:01 +1100 (AEDT)
Received: by mail-qv1-xf2f.google.com with SMTP id 6a1803df08f44-9213922de73so3485386d6.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 20:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483058; x=1798087858; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
        b=B3d6x/+Km+F4/p9xpEPqC5+O5Y4ZL9DjS/UCxmtAHoL41OXejw8NsmC6w0vpsncHcp
         T8T/ZUhvTdjvmQnR2ki+LjbNylawTq6suyeblunS+uB8F6UHH9ScIh7FyaV2Ggkab/mQ
         kuRjcv6fyS5+zSlgwWFBrpJLULHhKx7VRrJSndVXmKfbPP480xkJP5zNZP7H0rA8EQO8
         Nm3O/FmE0bzOb9ECciKNtwZqSJsY9iajTSq53NP+EXxLa3m0u4fql8XhNujJShsDP5OM
         /kF3p43UoE7aDpCpjdA0lz5I/yD4sdu3uSAEOaznS0xxXlEp4V0cvtBiWvPGBIfxpTSp
         O9Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483058; x=1798087858;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
        b=kdmW3YIb0kQKEQZ9Sd2vKWPuh7Uw2BXmA3S3A7qW0bHXug99n1TV3ymhog4S8BVCIW
         quyqHNrr5ruWRSAxkhkfwkecTJ0DF5c73gk0vUhH2QZpig9YtLifRpq6gWOpAIXh8l4w
         TGFbSDrX11A9jp9k9YAdtKiVFelAkyo9DfIoPWpH02a4Jxd4krOJ7ejscpPNTMcpn7tN
         TdRMXL2VAj2aIfkvypgyCUHq+n6JDg6qCbaadbdoV+pJfwA/5JAjYo7KABshfu1lUy91
         f5EiPQTCA7Rv1aPhfPOXIyR8M61ZkKJG6JKNoS5cOYpY0PRbqGvT958WjWIhNTui9Xw1
         iYgw==
X-Forwarded-Encrypted: i=1; AL+hErHfxMEFck3lySfCWmm2uTyPDl1bgSw6Ro5Sl4ORnIBSGcZvWL58JrVNAQ4ToKmft9m/YFX5kipNsN4Z+o4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH3+Eo7NBkn7sLRYmE33HBDUvluQ5UC4n5OoJzGNbwhKMDzawZl
	51uKo2WOQ1IWdWHW5pZwozfwzFAqoRdN/O7d495SJaXZ80mGk8u0g/ruiuw3mkXGUgA=
X-Gm-Gg: AZFdTZcQn07THAFft5xsHZhxPBp3PtxLKuko6Jk+KcY1KN2TtkZnvqHuqDTXNj3L0Cu
	ZoxhtmpZJ9RD6tHTFBWRfrWxREgXvvhXDuan27NUJVJhokfx+Sv7yZw4FaiGi58uvBL6kWZ0szV
	HJija8TlxAxRp6QrhBKnuJA0Vp1OORibeeLZ1PPcGtdlW5aw4+YOyRjLrByF2jN4h5WlqXjANE0
	oJDX4cubPPatLG7BsJIank0je18BmF9I227cKPjM+93Tyzj7uC1Z7YK8iV8iwGDu2vYz3Z8q7oq
	iWGl1P1EwcS91ppz8Nvq5ifoI3Dd4yffDIkhhZ3jaAevO+MGbmfEV/5wEle5UHBGerECPessuBF
	c332CY455/7yZfbiOnTic+XBSmQ+4nzQ5cFlrJZSBomT3wNPpiq5gAgNa+TtZffN3BV4Ss/ccnf
	YTfF2SyzZzc06v8QsH1/KCULTmPkZp/FvGRqXsaAIXPoQRF18tdScVJicEKtjRcjq8ZRuUf4N/i
	Gh5dmY1tAz7NDisctKRsQvK22PKE6zz//MZdVFDseujVAXUc2b8MsBhe1E/hp1nh5h4/eHEm2xy
	94otNGHXiNIkQlOlWJfnW4kUYKopAAXssKmd0Vvw44eXKXXeTZc8ngwEh/J/bIes+8xXLZxiDOx
	mml4N/z2hDzlCTL/rvn/l8SqUmtw=
X-Received: by 2002:a05:6214:3017:b0:924:421b:f806 with SMTP id 6a1803df08f44-924533a8bffmr11938156d6.23.1797483058508;
        Wed, 16 Dec 2026 20:50:58 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243584536esm35026316d6.38.2026.12.16.20.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:50:58 -0800 (PST)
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
Subject: Re: [PATCH 01/28] mm/migrate_device: don't block on folio locks
 when splitting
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
Date: Wed, 16 Dec 2026 23:50:56 -0500
Message-Id: <179748305674.2329398.12665948015953312670.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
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
...
> 
> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

lgtm, did not both reproducing, but from prior tests with
test_hmm this seems very straight forward.

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

