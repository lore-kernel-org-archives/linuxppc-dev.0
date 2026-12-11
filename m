Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF08606A687
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uJawSWRf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm0470t5Dz2yYs;
	Fri, 11 Dec 2026 17:27:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::90"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796970455;
	cv=none; b=XkluCjOnRkkrqbful3AIEGEC9snV1k8J8BEszKtzTjboXu9WN3YXjwreqlrBepAcEn9So5z8NIr6Ed8Z6ZKJkHEwEc7S/a3sCqnfOKbAF8k3f4gM24kucl2AJw8eCTbFl4uxcvDVF/fJ4vxua0Qp0UYXUb+tCuiGZpmicYY1bkkU1/27rIBYrmlHrzCdmQCiWxa3qwvN3Dsn4vayustczTVxTliNpvTC5kPryVPzplwuU4eLUYT4BSS9VyNYnCNJJTg5rFp49g2HPHivmpcLrp9na/uVHeETtftnP6QwnZVi4K0KfroypUsqSnRfUiAPFkRbr4R9g0pGXDW/jal9Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796970455; c=relaxed/relaxed;
	bh=7sIAjqHsqIXG1st4xevBDaJOnHBBg2xSEGPeJLegICc=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=PRG5YGkTgjRXCSYILy/sbgbW84cUxP4vuuMKZpCmsbX6N5ypwq++g7lA6zt/sjSbBsHQagasuXk+vMeaL+WKtgY7MWdFKoquwcxaulCZmIywPg6pTiAvAWtPke0lcslF6jDb/V3LaU/Mzolc/alvGBpYTkw2xDEHFzR7Mr8M9IQ4KYHHiCt6RhPVIS48g79rxnHtbEGW8v9vyqupIwFpfOd6ibbNDpjLyXL0/b/+EOj9TFl+VO8WapfgPlEghsm+TYEl+Cusc0rP31G+b7aNbHWPJYTwJsir6Y6VjEVCWM7rM2OabFUMnTQj7KqoKOLoD1D+Cur3LE4Q2dOGTJEL7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uJawSWRf; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::90; helo=mta0.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uJawSWRf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::90; helo=mta0.migadu.com; envelope-from=hao.ge@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-144.mta0.migadu.com [IPv6:2001:41d0:1004:224b::90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm0413PGBz2y2f
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:27:26 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=42/DsMOGA8M8wy/zHshi60UrAE72A46g28wVJnf8liE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796970426; v=1; x=1797575226;
 b=uJawSWRfV3rqAxTHwziOnl7sIYwPh6PaADtVuyKBOacLI2I8dcLkIgr6V5vYF6e9dCYl7q7o
 UP2rcjIk9vBWP3aN3fqSCx76L8tpatBjwo8QGWnMxit3/LxcZj5q510UtvqPxrGjFJqF0gCF0TJ
 WkWiedb1ADhQhx7/pwEKwbOw=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 742bd4feabc48bf9;
	Fri, 11 Dec 2026 06:27:06 +0000
X-Mizu-Trace-ID: 742bd4feabc48bf9
X-Migadu-Flow: FLOW_OUT
Message-ID: <8682ec45-d1c1-4c4c-b77f-b3794a5bb5f3@linux.dev>
Date: Fri, 11 Dec 2026 14:26:50 +0800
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
 <axrc9EENNEUQMr7m@milan>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <axrc9EENNEUQMr7m@milan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulad

On 2026/12/11 01:10, Uladzislau Rezki wrote:
> Hello, Hao.
>>
>>>>>  int vmap_page_range(unsigned long addr, unsigned long end,
>>>>>  		    phys_addr_t phys_addr, pgprot_t prot)
>>>>>  {
>>>>> +	unsigned long mapped_end = addr;
>>>>>  	int err;
>>>>>  
>>>>>  	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
>>>>> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
>>>>>  		return -EINVAL;
>>>>>  
>>>>>  	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
>>>>> -				 ioremap_max_page_shift);
>>>>> -	flush_cache_vmap(addr, end);
>>>>> -	if (!err)
>>>>> +				 ioremap_max_page_shift, &mapped_end);
>>>>> +	if (err) {
>>>>> +		/* Undo the part the walk installed before it failed. */
>>>>> +		if (mapped_end > addr)
>>>>> +			vunmap_range_nokmsan(addr, mapped_end, true);
>>>>>
>>>> Why do we use vunmap_range_nokmsan() here? Shall we just remove PTEs
>>>> without flushing? Since the mapping failed and should not have been
>>>> used.
>>>>
>>>> Just __vunmap_range_noflush()? Why do we need to flush the caches and TLB?
>>>
>>> Yes, the mapping failed and should not have been used. But we
>>> cannot guarantee that nobody maps the same address with different
>>> pages later and then accesses it. We do not flush the TLB when
>>> mapping, so the stale entries stay wrong until somebody flushes
>>> them.
>>>
>>> This is based on my limited understanding; I may well be wrong.
>>>
>> No problem, i also may be wrong.
>>
>> We have a reserved vmap address space, i.e. via allocator. If we
>> fail to setup PTEs. Do you have a real example how, when and whom
>> it can be reused?

Yes, back when I dug deep into vmalloc, I was already impressed
by how well designed this whole vmap logic is. For the users
that go through the allocator you are right, the lazy purge
covers the reuse. But there is another kind of user: it takes
its VA once and then manages it itself. alloc_tag is the
example, let me show how it works.

At boot:
	vm_module_tags = execmem_vmap(MODULE_ALLOC_TAG_VMAP_SIZE);
	module_tags.start_addr = (unsigned long)vm_module_tags->addr;

execmem_vmap() is a __get_vm_area_node() over the EXECMEM_MODULE_DATA window.

So the whole tag region is one vm_area, allocated once. It is never returned:
there is no vfree() in its life at all, the area sits in the busy tree until reboot.

It grows on demand as modules load: module_tags.size tracks how far the reservations reached,
vm_module_tags->nr_pages how far the mapping got.

For brevity, I'm not going into the code, just describing the concept.
When a reservation extends past the mapped region, vm_module_tags_populate() needs to set up
mappings for it.

vm_module_tags_populate
    alloc_pages...
        vmap_pages_range...
            fail halfway

Even though alloc_tag disables further population when vmap_pages_range() fails, it will not
attempt to call vmap_pages_range() again later. But some other module might adopt the same approach
to manage its own memory region someday. If that module does not disable the feature after a
vmap_pages_range() failure, a subsequent vmap_pages_range() call could trigger the issue I described.

So to sum up: callers may grow and shrink their privately reserved address range via vmap/vunmap,
and we should do our best to support them.

>>
> OK.
> 
> <snip>
> 5.10.2.3 Details of TLB Use
> ===========================
> ...
> Subject to the limitations given in the previous paragraph, the processor may cache a translation for any linear
> address, even if that address is not used to access memory. For example, the processor may cache translations
> required for prefetches and for accesses that result from speculative execution that would never actually occur in
> the executed code path.
> ...
> <snip>
> 
> So, TLB has to be flushed.

Right. make sense.

Let's think about how to fix the issue reported by Sashiko.

Thanks
Best Regards
Hao

> 
> --
> Uladzislau Rezki

