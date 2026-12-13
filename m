Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DF2606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 04:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cie0UnM3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn9Y11bKNz2ykn;
	Sun, 13 Dec 2026 15:38:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::85"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797136693;
	cv=none; b=bQDgYHs7qqQuErgfvX8MX50WSKrR0w4y459ai1QGxd9eKUteJtP3je7RnHeJ5oL/5PayB95tOJb0qa/9qgXynPzOg15GYXjdb6H+I/zUEHU6NEsXKY5P7Nv0ULBbTA/cXRtXzljRG5oPVLX+0qqiNTlwtcrwsYr8+F10Cv7KKEBUPYTnoKyd7IIFky7yUJbSLvhFa9drLeR3drqLJNy4cfWszCYKcz8B2GtgN4fnmlIpL64IdDqcuV9jkMALV5DPrFlGsxS4J5wowlICPxmpkSQ+hYCpMVex67S54jL1pYCe2EbXitjdhtPeXP+92ReyaVZNapDV4QzlqzoL+dyVUg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797136693; c=relaxed/relaxed;
	bh=GlYX068GjVaemJylXe2VXvc564YzZ5G/BSoenEsxitE=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=OCpG7QpImIMh3uMmBFJfRQutkVRXPeUhrUlpG6jkW0aWrgUte7WdwLJb4gYgbp+UpMVj4HjKm1O/f1IxP461cP1uapowmYUz0L699RZbrFL2GOMVSVpt4WevEzNMC6wFFsATaLhgJ3KWiBHk3f/a+aPvrzeFrfVs1sNxVnXzTEdN+PRVLY0KSh9qDgvSF1ODZ7YsI/soZ6yjgnolLeZXPtIu5T1f/Ammu51IT5jj1mB4eZkHarydJ5gSb8QTOK6PSwKpJxKem5Wt0cQqmHf74C5xvIarfLmnWMX6rOCPvNWMuvIJ6ClQwE98pUCQ2U/rZPkuks0CMLWsslmDhmjRhg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cie0UnM3; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::85; helo=mta0.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cie0UnM3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::85; helo=mta0.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-133.mta0.migadu.com [IPv6:2001:41d0:1004:224b::85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn9Xv3CtPz2yCr
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 15:38:05 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=4o08eqbS1sZX05MH17k3QR7jDOTovU6YmCIx3VPhtXM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797136662; v=1; x=1797741462;
 b=Cie0UnM3gbl6PfsIRJrzmHmv0RlWW6xyxA4CuCIVaDCWWljL3rU/0E2lbXm10VCfnERMiEu9
 6tSJbAKt2vx+YO9xtVj48H7UQBohzhNLn18j4ctyATjkIXgqy6X0ucAnJU/a5c/Y6oqX0Ino7jp
 7Zj5FdLGLS/t8Pq3vL1fyrMw=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id aff88e750046480b;
	Sun, 13 Dec 2026 04:37:42 +0000
X-Mizu-Trace-ID: aff88e750046480b
X-Migadu-Flow: FLOW_OUT
Message-ID: <6f712cc7-2bd3-4f7b-9929-d456f03c0022@linux.dev>
Date: Sun, 13 Dec 2026 12:37:32 +0800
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
Subject: Re: [PATCH 1/3] mm/vmemmap-optimization: redefine HVO as Hugepage
 Vmemmap Optimization
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, David Hildenbrand <david@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261213040601.93822-1-songmuchun@bytedance.com>
 <20261213040601.93822-2-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261213040601.93822-2-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/26 12:05 PM, Muchun Song wrote:
> HVO no longer refers only to HugeTLB vmemmap optimization. The same
> optimization is now used more broadly for large compound-page mappings,
> so the old expansion is too narrow.
> 
> Redefine HVO as Hugepage Vmemmap Optimization and update the generic
> documentation, Kconfig text, and comments accordingly.

Make sense!

> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>   Documentation/admin-guide/kernel-parameters.txt | 2 +-
>   Documentation/admin-guide/mm/hugetlbpage.rst    | 4 ++--
>   Documentation/admin-guide/mm/memory-hotplug.rst | 2 +-
>   Documentation/admin-guide/sysctl/vm.rst         | 3 ++-
>   Documentation/mm/vmemmap_dedup.rst              | 3 ++-
>   fs/Kconfig                                      | 9 +++++----
>   mm/Kconfig                                      | 2 +-
>   mm/hugetlb_vmemmap.c                            | 2 +-
>   mm/hugetlb_vmemmap.h                            | 2 +-
>   9 files changed, 16 insertions(+), 13 deletions(-)
> 

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

