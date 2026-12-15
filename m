Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F51606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=odkeEwNc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpTp92g1yz2xyj;
	Tue, 15 Dec 2026 18:54:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:203:375::d3"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797321249;
	cv=none; b=fiG7WGptB/l+LJsE5HxCTxsauUtufA/CdVpJMjxjX0Va1h8adf3/R4uK27xgFcyZH4efcrZPQdiXPmyk1hQOo3WMrmDaRLPqoUIxd9AdwK4P0Xsls/pWmb3Sdi5FPBsgnkXTnerFbTsMcASqFJRwI3OmfDWWz2NEj3bih2Ba8dkVJ6vVWLjmU3/QGJ+/WIUvPbeCa8IhIC/ff7Kpa3mDu3A6P2Z9nJxlKetKATRktL2DUbVnCEpwbrvTVNOcZ3mAsPsYJYMTQhUSwvn4jkc3KCKmafoU8KeAJ5QzA45WdZEvrU9ga4J/Z+ioZUsEfZy56Ek1wqpNhqGCuZ9AIcJo6w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797321249; c=relaxed/relaxed;
	bh=0gWDMJTxYRQkHfqb71K9Hovd0Y2PAIaUPPtwhwpsBlc=;
	h=Message-ID:Date:MIME-Version:Subject:From:To:Cc:References:
	 In-Reply-To:Content-Type; b=CG6hUAiQHsHjpDHdXwTnrfBvO5cMFrFf3lFpof4Ccg0w3JBCzzWG2JpKt4UB+QXWTc1fJT39ylz5sW9LD7W3e7ChV3vuc0P1n4QxiDwP/3pknmC4ew/kaumHaOpiRQWUC7pWvB4ob2Mu2myKB/GqrSUAm6fVf8cerJhFH2slee9QWNb8NcToYwR2lYhWA14VnXvLD2j+MsbOH1ImFRZVD3X7DkelB18bhEBJGyr3pUOVXgT/zw1+FvYRamzNUQCdW8podximIKcVRwNpabd9GkoZ/o+BScRNmRizIslCAyRzG26fUkUb/75TlFJelVacRYx6Z+CLpD+5JXk04vmFoA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=odkeEwNc; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:203:375::d3; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=odkeEwNc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:203:375::d3; helo=mta1.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta1.migadu.com (out-211.mta1.migadu.com [IPv6:2001:41d0:203:375::d3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpTp45fVRz2xmk
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 18:54:01 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=ob3MqchvpTnVtBCUE4qlu6tlHBPxzOATvUpK4cUcxtY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797321222; v=1; x=1797926022;
 b=odkeEwNcLl4N7w3UK9QVnwstYnUitWsJ9JT0UqVe2yvSpWQzmdgdCGUN30p/pRCuQK2jJtEI
 Ggx40Y+VyXpCIm4uEWUkUrGIgxv/qx8CsXY0Z1BCnISzwZQNJBkMLC9TvmEYOmlZ5LV00ADtJ3r
 MIqOdd7jrkU/ZyqyeeCNBDbk=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 1922fe11e020b72f;
	Tue, 15 Dec 2026 07:53:42 +0000
X-Mizu-Trace-ID: 1922fe11e020b72f
X-Migadu-Flow: FLOW_OUT
Message-ID: <96a72139-cbe6-4a00-90ca-d4fd07eb7bc9@linux.dev>
Date: Tue, 15 Dec 2026 15:53:26 +0800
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
Subject: Re: [PATCH v6 07/10] mm/vmalloc: undo what a failed vmap_page_range()
 installed
From: Hao Ge <hao.ge@linux.dev>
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
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-8-hao.ge@linux.dev> <axmSYSASzxsGQLou@milan>
 <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev> <axp9dfB6gVAGu0UH@milan>
 <axrc9EENNEUQMr7m@milan> <8682ec45-d1c1-4c4c-b77f-b3794a5bb5f3@linux.dev>
Content-Language: en-US
In-Reply-To: <8682ec45-d1c1-4c4c-b77f-b3794a5bb5f3@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulad

On 2026/12/11 14:26, Hao Ge wrote:
> Hi Ulad
> 
> On 2026/12/11 01:10, Uladzislau Rezki wrote:
>> Hello, Hao.
>>>
>>>>>>  int vmap_page_range(unsigned long addr, unsigned long end,
>>>>>>  		    phys_addr_t phys_addr, pgprot_t prot)
>>>>>>  {
>>>>>> +	unsigned long mapped_end = addr;
>>>>>>  	int err;
>>>>>>  
>>>>>>  	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
>>>>>> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
>>>>>>  		return -EINVAL;
>>>>>>  
>>>>>>  	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
>>>>>> -				 ioremap_max_page_shift);
>>>>>> -	flush_cache_vmap(addr, end);
>>>>>> -	if (!err)
>>>>>> +				 ioremap_max_page_shift, &mapped_end);
>>>>>> +	if (err) {
>>>>>> +		/* Undo the part the walk installed before it failed. */
>>>>>> +		if (mapped_end > addr)
>>>>>> +			vunmap_range_nokmsan(addr, mapped_end, true);
>>>>>>
>>>>> Why do we use vunmap_range_nokmsan() here? Shall we just remove PTEs
>>>>> without flushing? Since the mapping failed and should not have been
>>>>> used.
>>>>>
>>>>> Just __vunmap_range_noflush()? Why do we need to flush the caches and TLB?
>>>>
>>>> Yes, the mapping failed and should not have been used. But we
>>>> cannot guarantee that nobody maps the same address with different
>>>> pages later and then accesses it. We do not flush the TLB when
>>>> mapping, so the stale entries stay wrong until somebody flushes
>>>> them.
>>>>
>>>> This is based on my limited understanding; I may well be wrong.
>>>>
>>> No problem, i also may be wrong.
>>>
>>> We have a reserved vmap address space, i.e. via allocator. If we
>>> fail to setup PTEs. Do you have a real example how, when and whom
>>> it can be reused?
> 
> Yes, back when I dug deep into vmalloc, I was already impressed
> by how well designed this whole vmap logic is. For the users
> that go through the allocator you are right, the lazy purge
> covers the reuse. But there is another kind of user: it takes
> its VA once and then manages it itself. alloc_tag is the
> example, let me show how it works.
> 
> At boot:
> 	vm_module_tags = execmem_vmap(MODULE_ALLOC_TAG_VMAP_SIZE);
> 	module_tags.start_addr = (unsigned long)vm_module_tags->addr;
> 
> execmem_vmap() is a __get_vm_area_node() over the EXECMEM_MODULE_DATA window.
> 
> So the whole tag region is one vm_area, allocated once. It is never returned:
> there is no vfree() in its life at all, the area sits in the busy tree until reboot.
> 
> It grows on demand as modules load: module_tags.size tracks how far the reservations reached,
> vm_module_tags->nr_pages how far the mapping got.
> 
> For brevity, I'm not going into the code, just describing the concept.
> When a reservation extends past the mapped region, vm_module_tags_populate() needs to set up
> mappings for it.
> 
> vm_module_tags_populate
>     alloc_pages...
>         vmap_pages_range...
>             fail halfway
> 
> Even though alloc_tag disables further population when vmap_pages_range() fails, it will not
> attempt to call vmap_pages_range() again later. But some other module might adopt the same approach
> to manage its own memory region someday. If that module does not disable the feature after a
> vmap_pages_range() failure, a subsequent vmap_pages_range() call could trigger the issue I described.
> 
> So to sum up: callers may grow and shrink their privately reserved address range via vmap/vunmap,
> and we should do our best to support them.
> 
>>>
>> OK.
>>
>> <snip>
>> 5.10.2.3 Details of TLB Use
>> ===========================
>> ...
>> Subject to the limitations given in the previous paragraph, the processor may cache a translation for any linear
>> address, even if that address is not used to access memory. For example, the processor may cache translations
>> required for prefetches and for accesses that result from speculative execution that would never actually occur in
>> the executed code path.
>> ...
>> <snip>
>>
>> So, TLB has to be flushed.
> 
> Right. make sense.
> 
> Let's think about how to fix the issue reported by Sashiko.

Sorry to keep coming back to this one.

I've thought about it some more and wanted to run one idea by you,
though I'm not fully sure it's the right one:

+void vunmap_range_nokmsan(unsigned long addr, unsigned long end,
+                         bool can_resched)
+{
+
+       WARN_ON_ONCE(irqs_disabled());
+
+       flush_cache_vunmap(addr, end);
+       __vunmap_range_noflush(addr, end, can_resched);
+       flush_tlb_kernel_range(addr, end);
+}

My thinking is that the case the report describes isn't reachable anymore.
kvmalloc() bails out when irqs_disabled() since 693c2e04e3f1, and I couldn't
find another in-tree caller doing a gets here with IRQs off.

I'd appreciate your valuable feedback.

Thanks
Best Regards
Hao

> 
> Thanks
> Best Regards
> Hao
> 
>>
>> --
>> Uladzislau Rezki

