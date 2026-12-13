Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC53606A338
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 15:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XwtNgIXb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnRM13sKZz30WF;
	Mon, 14 Dec 2026 02:00:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::33"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797174029;
	cv=none; b=GDCypg8AfCcVguuh+d5lfkkdgUeaFaa2Jm3FDwe5vumdd88q5Hpc3fFEXMBUxOhrhr7kc5P6TSYTWssTwRTL5jmyn9DWJ2F1wnNINK0WN+v3QFtSKwpmmNR17cNPRX5etXLlcz5t81RoZS0qFlmtKB7g+PsORsR2gvECrDaYZz6L+rWKXYNzkMALaWmZ3DbydONOVOd4NSzST6a/N+J+sg4xa99MI5zvgAeGp2viD2mHZkkmhYQA3DXgghmujm1NKIkaRqaPUYzvwazNSs8E6+KaLbC1I0ly+ESddHM36DScRsRrrAdSBqvN/7kAi0A5U0JEGcF05BdZ2ZvvK5SENg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797174029; c=relaxed/relaxed;
	bh=Qg41BVBhdNaXVapxJgQ9sf2Ml6pSjNl7rS5ndnIAtWw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=XTgHzkyWS79JneA/Zmpdepj0a/j95rHwxJx5cL7VWJmxlP8M0SeCZM0Gbl1QK/Lt/quRe+3mIUIJXqEhQ8yaJmlndDdLECvhf2TmFtTJ3OuRmVEPF39G7qegTeJG77SB3jYZZcOpd8nFe5AdEcf6UUnN6DA5zuXW2q4k7kCEPUZYjPWYAmjYBcOBchkZfWWbgUoZ/OjiFq/uf2OndKGdi3Y5EV8aey8BQkTbeGlU25MwS6ks5zX7UVHV58LRueZOHH2lRCjzdkl8aagDdbg6UgdTx36s7zeKNP4c3eFoECfhvb5cLAFvH5SvtglKKuWvtBfLU07GtYAxLGLUcWYmOA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XwtNgIXb; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::33; helo=mta0.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XwtNgIXb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::33; helo=mta0.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-51.mta0.migadu.com [IPv6:2001:41d0:1004:224b::33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnRM008C9z30hr
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 02:00:27 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=Ovr0oiozxl3l6IRLVitw/+/CzqhubImYL6J71paB1WE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797174009; v=1; x=1797778809;
 b=XwtNgIXbqG/yl+epYzG7CdUdSRL9Bqg0hasO2/2MTtB8dbarUeHD3caFmegqYdFcDhdhD2Q8
 3UEO//tfnWB20MvKylXFOVPDDnQuw9iwTy3zm9ZuoiymPGLccUeXp7kpjqfSKKqk56tSXd9pYz6
 9gxjnGpdrsZtXdhqF7nsTlmE=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 7c9e3788e316e98e;
	Sun, 13 Dec 2026 15:00:07 +0000
X-Mizu-Trace-ID: 7c9e3788e316e98e
X-Migadu-Flow: FLOW_OUT
Message-ID: <d99ebaef-2ff8-4e7d-b8b5-e0d2c1b9c8a4@linux.dev>
Date: Sun, 13 Dec 2026 23:00:00 +0800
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
Subject: Re: [PATCH v2 3/3] Documentation/mm: generalize vmemmap optimization
 documentation
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, David Hildenbrand <david@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261213085404.18807-1-songmuchun@bytedance.com>
 <20261213085404.18807-4-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261213085404.18807-4-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/26 4:54 PM, Muchun Song wrote:
> Hugepage Vmemmap Optimization (HVO) is no longer specific to HugeTLB. The
> same shared-vmemmap scheme is also used by device DAX for ZONE_DEVICE
> memory, and the implementation now provides two interfaces: section-based
> and folio-based. Documentation/mm/vmemmap_dedup.rst still describes the
> optimization from the HugeTLB point of view and does not cover this common
> framework.
> 
> Replace it with Documentation/mm/vmemmap-optimization.rst. The new
> document covers the shared vmemmap layout, the optimization threshold,
> the restore path, both interfaces and their locking and TLB-flush rules,
> and the architecture and hardware requirements for enabling HVO. The
> interfaces and helpers are also documented with kernel-doc comments
> included through a reference section.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
> v2:
> - Rewrite the locking and deferred TLB flush rules for pteify,
>    optimize, and restore separately (suggested by Sashiko)
> - Drop the stale vm/vmemmap_dedup entry from Documentation/.renames.txt
> - Introduce the vmemmap concept in the introduction, add a reference to
>    memory-model.rst, and state that the optimization only applies to the
>    sparse vmemmap
> - Add kernel-doc comments and a reference section for the vmemmap
>    optimization interfaces
> ---
>   Documentation/.renames.txt                |   1 -
>   Documentation/mm/index.rst                |   2 +-
>   Documentation/mm/vmemmap-optimization.rst | 268 ++++++++++++++++++++++
>   Documentation/mm/vmemmap_dedup.rst        | 207 -----------------
>   MAINTAINERS                               |   2 +-
>   include/linux/vmemmap-optimization.h      |  33 ++-
>   mm/hugetlb_vmemmap.c                      |   2 +-
>   mm/vmemmap-optimization.c                 |  22 +-
>   8 files changed, 322 insertions(+), 215 deletions(-)
>   create mode 100644 Documentation/mm/vmemmap-optimization.rst
>   delete mode 100644 Documentation/mm/vmemmap_dedup.rst
> 

LGTM.

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi



