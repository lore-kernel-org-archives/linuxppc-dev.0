Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A98606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Lm21JTAk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlPLp2S9Pz2xqL;
	Thu, 10 Dec 2026 18:23:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::55"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796887394;
	cv=none; b=hahNij3fmqQ4ixQt7LG/HY+Y0MuhVfhZ35DCLvhpjmjkrlCtyUM10ZKPr8ertfSQ9maXpkjCNpOGrtSVh92vSqRTD+1PsjYNyh+xRUfsmerCAwdrV++c75Uhp77M8DkUPWbsyRF+j59FcAX8AAndTEdUHpMq/1VFkg4D6V4uoZqaF+77vr0xZUFs/2+M7ZkUl0vP/9X67Gak7fjbY+gRKF+5cul27JWpAkC0Xt1dOXF4t8ZfOQvasfsWhEJv+mKY5OwUStaJA8MKIvnWTvALpfMeMoRsnYelwuLVugZc018fvR8pTxjLpycoZ6hYv50GxJ/KEIaVTYnUXWn8OiXVMA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796887394; c=relaxed/relaxed;
	bh=EGYN6Q5vXhzvCHAviy2zLpYlBeuXyTQOGxTp8VPa0Xw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=ICyxy7PyfXZVPplw0FFlKSyUJZufa672UvI7AsQA5Ny+Vbz8SlTzfhq04aWQKOKmw38yXJ/lECHElvHw73SEkSGASpN90LATyH3zt4wsAsv0fJks/+CM/H2HJs8n3gqaU5N93juDRY3A8toDjjO3dzk6bdBmnrhb6DdGZ4WBBLfR0NBODIpr7oMCYys6xMbPRDWaudWHiTPFYuGLbxyVnyRow7SSpIxQgS8m/UtO3eMRHo8LPxTW4YQe7oH1MetFUClIsNNJ5lyb5AiQS3YZ07jtHRymHajhl0k7XxrCIQ11ygl68R0TQG2e5V1oPIoRs9BRFREaflmrmEGpNClQ6Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Lm21JTAk; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::55; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Lm21JTAk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::55; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-85.mta1.migadu.com [IPv6:2001:41d0:203:375::55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlPLn2Cncz2xnW
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 18:23:12 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=/Og1Ivulqr717/ne38xJZPHAv5YMGC9G5/qxAoT2ggI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887374; v=1; x=1797492174;
 b=Lm21JTAkHUyX2V6MAxCp23wxomijIhB7ZnNeLvGCP3jPT4jtiUHPcpHxUPAMGcc0TOwYtK6D
 6hgS50bquR0S0snfRYWm4YD9K79zNsLbMWkuvvLG9lLOdQNVRqE/H7dTuKVE5EJNvz7NxSFtsul
 VEShIrfpaaj6uSjVET3M8Om8=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 5bf460582d0f4e69;
	Thu, 10 Dec 2026 07:22:54 +0000
X-Mizu-Trace-ID: 5bf460582d0f4e69
X-Migadu-Flow: FLOW_OUT
Message-ID: <96924240-da8f-4c18-a39f-76d672ff16e2@linux.dev>
Date: Thu, 10 Dec 2026 15:22:46 +0800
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
Subject: Re: [PATCH v6 03/10] mm/vmalloc: fix a typo in the
 __vunmap_range_noflush() comment
To: Uladzislau Rezki <urezki@gmail.com>
Cc: Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-4-hao.ge@linux.dev> <axkrUIjwIelxPTPa@milan>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <axkrUIjwIelxPTPa@milan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulad

On 2026/12/9 18:20, Uladzislau Rezki wrote:
> On Thu, Dec 03, 2026 at 05:27:21PM +0800, Hao Ge wrote:
>> The comment asks the caller to call flush_cache_vmap() before calling
>> this function. flush_cache_vunmap() is meant here, the old comment that
>> commit 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range") replaced
>> said flush_cache_vunmap(), and Documentation/core-api/cachetlb.rst and
>> vunmap_range() both use flush_cache_vunmap() before the page tables are
>> torn down.
>>
>> Fixes: 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
>> ---
>>  mm/vmalloc.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
>> index 1fe81a7e617b..1580b2c72727 100644
>> --- a/mm/vmalloc.c
>> +++ b/mm/vmalloc.c
>> @@ -506,7 +506,7 @@ static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>   * vunmap_range_noflush is similar to vunmap_range, but does not
>>   * flush caches or TLBs.
>>   *
>> - * The caller is responsible for calling flush_cache_vmap() before calling
>> + * The caller is responsible for calling flush_cache_vunmap() before calling
>>   * this function, and flush_tlb_kernel_range after it has returned
>>   * successfully (and before the addresses are expected to cause a page fault
>>   * or be re-mapped for something else, if TLB flushes are being delayed or
>> -- 
>> 2.25.1
>>
> LGTM:
> 
> Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

Thanks.

> 
> But Fixes tag looks odd.

Ack. I will drop both the Fixes: and the Cc: stable tags in
the next version.

Thanks
Best Regards
Hao

> 
> --
> Uladzislau Rezki

