Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B047606A322
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 09:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8WBeESB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfXgx6NHRz2xPb;
	Wed, 02 Dec 2026 20:36:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796204173;
	cv=none; b=l9XF0A09tYZcHiPP9vEv2xYN+oSOx+kzak+VrmX25lEzNJPJjfVzvqHkXhXx54HQZgxS6PgXh0eKD6vZH4wzuKe23b78Fh9dF1DUJJ4kfFlOdH5mvlQN/ZOTOBkHsq6ERBFHGZGMqDwyBJIe9fMCw0Ca+Xr/gToCySZiLUMQxU1QCKFpisTzxXZ0j4zm83yLQMD8+CgaW+nNI2GZZCmJcX33Wh2ybw26+ATH4mRrBpgIeUZA5E5fTfmHci75BfEQJGoJT8z2uD4OVimdTq88Y/pOJo8Y6L+XOxED6+SEdsffDqvzVTB87CFHplBZ/3VpRCtygnZQypWFr9W1zBcavg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796204173; c=relaxed/relaxed;
	bh=uUfd5p1uASl4SmY4ygrlgNkvAU5ChEmQF4Dc3NN9jsc=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=fKxKfWxd663EDuqNGWrgWHvb/xYHKV+b/pSRd+SVUcYtZU4CkjFgS4lnRaz5j4bxj9yE2pn1Fcih2u6xYF9G4YDYRU4Obk0vM6dvucvE/9aU8zHxmJMZRis0W4Mc+2zmbK1ngoVmU1OP0YkAsMCI/v0YG1q0OVbGvFbqDdsztm2GMZlYvX9wS5pbtVQ/WjkvE6TQnaxCRjCWNlOwNQBMvdRQrgEJEvv8m+wC5QRXXUngBenMfXyY5MJvHRWvpQ4MkYxynSn3IeJeQujfmomgfuvOTbB8d9Pn6iLYAefAHfc3uYrli9jeHvT7oOwLFuNPAyw6f/B3mmS+TMprB8o+Yg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8WBeESB; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8WBeESB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=david@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfXgw5qPdz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 20:36:12 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C299E626D7;
	Wed,  2 Dec 2026 09:36:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65BD61F00897;
	Wed,  2 Dec 2026 09:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204168;
	bh=uUfd5p1uASl4SmY4ygrlgNkvAU5ChEmQF4Dc3NN9jsc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=g8WBeESBkv8+1cTUMjRTA4BYRAfWiomI+6Yxptd6DikOiE8/gor1nUfjt/daRkUBQ
	 GpWpMAHk9SatOmsYeHrkorquzzUlQInf1VOJm70oF+1R7Q1/1QzkWvhWUlMBdGRhjj
	 65jRcXJ11gfo4PYsH3xFflZZVeY9VTG90LYdPE8CC1cthYMEAC4UqO2uWDcndxFlYC
	 lj0Z8c6dXbtdlDSRbGX39G++OqyUIBrmbhlo3zsDLyiYFTGlF/WvBzsELsdUIesO/5
	 Fga57aO4jWL4LTDIseUEl89/oMBt3NOt5HTorbBK7Eqljm94NTLQYZyi9iV2/9kbaB
	 mr9TuZONhqujw==
Message-ID: <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
Date: Wed, 2 Dec 2026 10:36:00 +0100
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
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: Wen Jiang <jiangwenxiaomi@gmail.com>
Cc: akpm@linux-foundation.org, catalin.marinas@arm.com, will@kernel.org,
 urezki@gmail.com, linux-mm@kvack.org, baohua@kernel.org, dev.jain@arm.com,
 ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org,
 leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org,
 maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 ajd@linux.ibm.com, jiangwen6@xiaomi.com,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com>
 <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
 <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:32, Wen Jiang wrote:
> On Wed, 2 Dec 2026 at 17:13, David Hildenbrand (Arm) <david@kernel.org> wrote:
>>
>> On 11/7/26 14:49, Wen Jiang wrote:
>>> From: "Barry Song (Xiaomi)" <baohua@kernel.org>
>>>
>>> In many cases, the pages passed to vmap() may include high-order
>>> pages. For example, the systemheap often allocates pages in descending
>>> order: order 8, then 4, then 0. Currently, vmap() iterates over every
>>> page individually—even pages inside a high-order block are handled
>>> one by one.
>>>
>>> This patch detects physically contiguous pages (regardless of whether
>>> they are compound or non-compound) by scanning with
>>> num_pages_contiguous(), and maps them as a single contiguous block
>>> whenever possible. The mapping order is determined by taking the
>>> minimum of the contiguous page count and the pfn alignment, allowing
>>> graceful degradation when pfn alignment is less than the contiguous
>>> range.
>>>
>>> Pages with the same page_shift are coalesced and mapped via
>>> vmap_pages_range_noflush_walk() to avoid page table rewalk.
>>>
>>> As users typically allocate memory in descending orders (e.g.
>>> 8 → 4 → 0), once an order-0 page is encountered, we stop scanning
>>> for contiguous pages since subsequent pages are likely order-0 as well.
>>>
>>> With large mappings, vmap_try_huge_pmd() may free an empty PTE table
>>> left behind by an earlier vunmap() and install a PMD while vread_iter()
>>> walks the same range without the mmap lock. Set VM_UNINITIALIZED on the
>>> area until the mapping is complete, as __vmalloc_node_range_noprof()
>>> already does, so that vread_iter() skips it.
>>>
>>> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
>>> Co-developed-by: Dev Jain <dev.jain@arm.com>
>>> Signed-off-by: Dev Jain <dev.jain@arm.com>
>>> Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
>>> Tested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
>>> Tested-by: Leo Yan <leo.yan@arm.com>
>>> Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
>>> ---
>>
>> Apparently this thing here fixes an issue:
>>
>> When CONFIG_PROC_FS and CONFIG_NUMA are enabled, a race between vmap()
>> called with VM_MAP_PUT_PAGES and a concurrent /proc/vmallocinfo read can
>> cause a NULL pointer dereference in show_numa_info():
>> CPU 0                               CPU 1 (/proc/vmallocinfo)
>> -----                               -------------------------
>> vmap(..., VM_MAP_PUT_PAGES, ...)
>>   area = get_vm_area_caller(...)
>>     alloc_vmap_area()
>>       // publishes va->vm into
>>       // vn->busy.head without
>>       // VM_UNINITIALIZED
>>   vmap_pages_range_batched(...)
>>   area->pages = pages;
>>   area->nr_pages = count;
>>                                     show_busy_info()
>>                                       spin_lock(&vn->busy.lock);
>>                                       // v->flags lacks VM_UNINITIALIZED
>>                                       smp_rmb();
>>                                       show_numa_info(m, v, counters)
>>                                         for (i = 0; i < v->nr_pages; ...)
>>                                           v->pages[i] // NULL dereference
>> In vmap(), get_vm_area_caller() allocates a zero-initialized vm_struct
>> without setting VM_UNINITIALIZED in area->flags and links it into
>> vn->busy.head via alloc_vmap_area(). When VM_MAP_PUT_PAGES is set, vmap()
>> subsequently assigns area->pages and area->nr_pages without holding
>> vn->busy.lock, without using VM_UNINITIALIZED and
>> clear_vm_uninitialized_flag(), and without a write memory barrier ordering
>> the two stores. When show_busy_info() concurrently traverses vn->busy.head
>> under vn->busy.lock, it sees VM_UNINITIALIZED clear on v->flags and invokes
>> show_numa_info(). Because the stores to area->pages and area->nr_pages are
>> unserialized and unordered, compiler or CPU reordering allows
>> show_numa_info() to observe a non-zero v->nr_pages while v->pages is still
>> NULL, crashing the kernel when dereferencing v->pages[i].
>>
>> --
>> Cheers,
>>
>> David
> 
> Hi David,
> 
> Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
> area until the mapping is complete, so show_busy_info() skips it the
> same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> the stores to area->pages and area->nr_pages before the flag is
> cleared. So this race is covered as well.

Is this patch already upstream or could we still add Fixes and decide on stable?

-- 
Cheers,

David

