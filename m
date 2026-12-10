Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED15606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 05:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EYaMzpf4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlM0v6Jt0z2xnW;
	Thu, 10 Dec 2026 16:37:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::d1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796881055;
	cv=none; b=T1p8mnyCDVAU6BifHE3gf/rlXk4afeME8Apkhu94nXIBKoSPMSlLzLsxnDOiM2yo20vmXmhp8ffdYVeknIDREhq0D/ToV92iCaUKw8rp0wX1dEZY7HQW9weOsC9TTMAfyDe3NhZ4ClNzfseLwuZJcLiVIuUYjDw1ZPMY8f/IOuFFb2BQ9jDdCYoksBmBr0eoBjTJtUkMyHcmid6kbZmcVOI4Gte43UFuulHk7jTFfUnnqS541OY7xeoT//eBKY60Kc0OcNH30CTcU7JWqqP9QBag2jBI61AGTmnFfKaKWf+evXT8yWbNBPzNEJ0EnomKRWPaTK5fkefaRnQTbF0+dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796881055; c=relaxed/relaxed;
	bh=ubMt5skqBTEsiTlQS/2esgEsVGeIyWnpJpsWtuGYfoY=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=gzXtgd89IKENw1PyRxXze0Xo5Fs+VrzSkxEvdzU0CUhu0907ffLZgAFV1uLaXEnLUZ3dqec9sCV0qT/H/DZ4K5srGTmNLgakYb5fZPfgygXdLUQ8TtPBGbLOY/bqeilPhHOhHHTCc/sQvd2iuUZN9MZ4XgaTv6bqPZIkjMimS55uH3FgOa0eh7d5j5yumRqj4MJmWg0SN7mn+e/5uDZFHr32h1vj0Ye7cH7cOWOz4h8HttCsoLZY55HWRkFsjHmNDy//fM6s4rF/i2posO14P07HgcpRH52Z4HtQDBPgBXmsJKBe4rI4Km4iXhySFn38QplkWeT7HiRAw3T3+EKMqQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EYaMzpf4; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::d1; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EYaMzpf4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::d1; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-209.mta1.migadu.com [IPv6:2001:41d0:203:375::d1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlM0r04y9z2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 16:37:30 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=kKeLvKbwG4S4xbpa/VZiE3T3OYVYNb9hZaXH4NXX8Pk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796881030; v=1; x=1797485830;
 b=EYaMzpf45RLFaSfqJQdl9vKmutHTyADlN7E+gSrk4eofev0tXjfk/v++h88zwR/7IIONnGOl
 IagP9crKMYlUv85BShS/uf6gKVxayg6rHk+9NEE4vnlFnK5tmeQRORKa7t7+FusVQlLO/E5QHTx
 3qjCJXeQ8wEDWcv3xbkJqFCY=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 674fcf154d1f6109;
	Thu, 10 Dec 2026 05:37:10 +0000
X-Mizu-Trace-ID: 674fcf154d1f6109
X-Migadu-Flow: FLOW_OUT
Message-ID: <f88f31fe-e405-4b58-9acf-b6b3e701c837@linux.dev>
Date: Thu, 10 Dec 2026 13:36:56 +0800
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
Subject: Re: [PATCH v6 01/10] mm/vmalloc: allow the vmap unmap paths to run in
 atomic context
To: Alexander Potapenko <glider@google.com>
Cc: Suren Baghdasaryan <surenb@google.com>,
 Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-2-hao.ge@linux.dev>
 <CAG_fn=VE4OEzL=qVa4xBzrDmOVxWcGSV8SUep0cobND1eBtmTA@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAG_fn=VE4OEzL=qVa4xBzrDmOVxWcGSV8SUep0cobND1eBtmTA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexander

Thanks for your review.

On 2026/12/9 21:58, Alexander Potapenko wrote:
> On Thu, Dec 3, 2026 at 10:27 AM Hao Ge <hao.ge@linux.dev> wrote:
>>
>> The vmap failure paths can be reached with GFP_ATOMIC or GFP_NOWAIT
>> since commit b186a94227b7 ("kmsan: remove hard-coded GFP_KERNEL
>> flags") and commit 8da89ba18ed4 ("mm/vmalloc: handle non-blocking
>> GFP in __vmalloc_area_node()"). An undo of a partially installed
>> mapping has to run in atomic context there, and the cond_resched()
>> in vunmap_pmd_range() cannot schedule.
>>
>> Give __vunmap_range_noflush() and kmsan_vunmap_range_noflush() a
>> can_resched argument and skip the cond_resched() when it is false.
>> The existing callers are on sleepable paths and pass true, so nothing
>> changes for them.
>>
>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>> Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> 
> I agree with Sashiko, we need to CC/not CC stable consistently here
> and in patch 02.
>

Sounds fair. I will remove the Cc: stable@vger.kernel.org tag from patch 02.


> For the KMSAN parts (but see two nits below)
> 
> Acked-by: Alexander Potapenko <glider@google.com>
> 
>> @@ -152,11 +152,14 @@ int __must_check kmsan_vmap_pages_range_noflush(unsigned long start,
>>   * kmsan_vunmap_kernel_range_noflush() - Notify KMSAN about a vunmap.
> 
> While you're at it, can you please correct the stale function names in
> the kernel-doc?
> (kmsan_vunmap_kernel_range_noflush -> kmsan_vunmap_range_noflush,
> kmsan_map_kernel_range_noflush -> kmsan_vmap_pages_range_noflush)
>

Ack.

>>   * @start: start of vunmapped range.
>>   * @end:   end of vunmapped range.
>> + * @can_resched: whether the unmap walk may call cond_resched(); pass
>> + * false from atomic context.
> 
> Optional: please indent "false" below "whether".

Ack.

Thanks
Best Regards
Hao

