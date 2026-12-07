Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC08606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 06:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mpefUCBG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjXgF18P6z2yCR;
	Mon, 07 Dec 2026 17:46:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::30"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796625961;
	cv=none; b=K9gbk+Nowhiyncl/FM3C1GBKrnfnNm9YE6neByzoYvY6KW69TWd6nmg6tL/UEKMOGHpYRWy6ZCdkiTPfi7xP7NMyzsWgNxaJzWd6MieOHrcH2KzvmP8PxJ/KQHLfubEUdvqrZviTi/1EDtvovdURA0vG4JA7wx76eQDzPDFriPN4LWoPrxu2awEFY7ehY/S+mGd8jNfKdS2/Vo2urlhRh9jVaYQ+/pI8seOMV1TxI4aGMZdb6ejFQktvIDvJ00UtLUqXjEzG4f3KO6LSLCCfulWFKlOwKxe0ui2383WTbo8T0A7Zmykd4tQOxocc2JYKdMplQxoRIkmJh7K46qUFQA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796625961; c=relaxed/relaxed;
	bh=4DJsKSg+TVJJ7xpd3gA7R9cgZxWWUOXrNmmpaOS4JkI=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=dr1pG8GvA7Hiy/Gh7wW5aV/w4+gQKFdYJKj+Btq8a89fA8IW+2wwQKS9gQSgESLs0G0cGtmtRpX4YdvUtZBSXMR//v4lYNw3acVxG4vvFjW/nMU9Rnfl9t5AOLIjTQN6HOlBRwI9vdtcskvYrgYDRu9GVX4lZBP/ErRDm/HItpE5ZPt2rknIYcMKBvUcTH6rPCeDd6nvrjgNnfyVoEUUn3bl0hlMUIX4zjmgweIkApvbnvhvRHEaRufjqlCxB16jqpXs8ESZOIuLshlkELBwZAzaEKE+WaaIQI1+da5Dan3YdhDVNd2EET/itvoVNztWxpb/+LjHTTZNVcqQyxIHyQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mpefUCBG; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::30; helo=mta1.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mpefUCBG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::30; helo=mta1.migadu.com; envelope-from=qi.zheng@linux.dev; receiver=lists.ozlabs.org)
X-Greylist: delayed 323 seconds by postgrey-1.37 at boromir; Mon, 07 Dec 2026 17:45:57 AEDT
Received: from mta1.migadu.com (out-48.mta1.migadu.com [IPv6:2001:41d0:203:375::30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjXg92x5Mz2xlh
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 17:45:57 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=Y5kp/G42C2eGBzh2oOhXOnHNPr5Nzg6SMWmbaam7aIM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796625938; v=1; x=1797230738;
 b=mpefUCBG9aEE6l4IWD5DgwEbqhfKUWm27qX+Yqug0MRmvm9cyBY83Nt+FU6u9j3qf2wOzKJY
 Mzj01l8f21n7R2UglZYCL95K9FWRBZJf7gUELjnPz/Waw+zGreGjKJMqh+12gX85zbfIZKVqjnp
 3A7lIOjN4jx8RAvrx4XBuWmM=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 2916532415933734;
	Mon, 07 Dec 2026 06:38:49 +0000
X-Mizu-Trace-ID: 2916532415933734
X-Migadu-Flow: FLOW_OUT
Message-ID: <b80219b2-a4e1-4490-a834-3d3172a42777@linux.dev>
Date: Mon, 7 Dec 2026 14:38:38 +0800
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
Subject: Re: [PATCH v2 1/7] mm/sparse-vmemmap: use page-table constructors for
 runtime tables
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand
 <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang
 <lance.yang@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org,
 Chris Down <chris@chrisdown.name>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261205032627.4745-2-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261205032627.4745-2-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/26 11:26 AM, Muchun Song wrote:
> Runtime page-table pages are expected to pass through matching
> constructors and destructors. The generic sparse-vmemmap path instead
> allocates intermediate tables with vmemmap_alloc_block(), leaving even
> runtime tables constructor-free.
> 
> This mixed lifecycle has already required NR_PAGETABLE teardown fixes on
> x86-64, arm64, and RISC-V. Use the standard page-table allocators once
> slab is available, while retaining memblock allocation for early tables.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Use memblock_alloc_try_nid() to zero the page table and drop the
>    explicit memset() (suggested by Lance Yang)
> - Collect Reviewed-by from Lance Yang and Chris Down
> - Collect Tested-by from Chris Down
> ---
>   mm/sparse-vmemmap.c | 89 ++++++++++++++++++++++++++++++---------------
>   1 file changed, 59 insertions(+), 30 deletions(-)
> 

LGTM, so:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi



