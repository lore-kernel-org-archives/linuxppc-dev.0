Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9BF606A333
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 06:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0G/ol7B
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk8Vs23jVz2y2B;
	Tue, 08 Dec 2026 17:40:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796712053;
	cv=none; b=iopd8DLwJ38ONXeclVkgvjKk52zOJVhAqYOys/q1nk90mRkT+7Fbjul++JUoETxT6ktdtAM9eI1Dd1IIc5MbOM+LvJW10qtBe11S/FX2LfgmYT/HkyHBHbj6sKERKrum9mWziYMUJwtwMV4yoo3uRvG4EQuy9+h8Ml+r7dHBHxpg3Jq4Kp7zqaFdmeGMvPrKKNLZT+uGYR5f0S2VJUxl9Wdcrpu4XbquthR6ydLi/gAATxXnvQCcg++4S7KtHGpwOI1thbB6TspnAsmq67SevEobcD8iSZARgImgI2ootXJXcciplPgSqGmT7dAwGSfA2fC398XLyoOQUi3prMs66g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796712053; c=relaxed/relaxed;
	bh=Y8ItjsHL4DMShyA8sHD6lby4wBnXWFz+K03I2fan3aU=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=oQdL/cOHZXV9XzTIsVKw39UjJi5bfwfDg2Q5oVEGOlxSg+s86Lmp/dQulOgpHPBKUCSMqJ7tTF2VkBPI1BsLBP2QdhTW4P8vI7kXyzYnS+ochQEtDNIcTnTtxaz2gUNNkPc4nFEg8fzItVe2W042d/Hf/YMzF1iMq/LEeUo4ZAfdMnZ3vTGUTJNkjZk0cqzWzQZSR3GLCJr+imiLe0AGVxmOgJ8jh1btWH5BoHqiMpNxNj5+MCZX2d6J/vGy3pA1yfq09DZbrmhJaQ3AOUwqdanhViFzLEnChj0w5JMYFAbzr8hcNdd1wHYJjaoAFAP3MI1dpmQFSCJZw9wIE5b+eQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0G/ol7B; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0G/ol7B;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk8Vr10Svz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 17:40:52 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9AE0A4161F;
	Tue,  8 Dec 2026 06:40:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CF621F0092B;
	Tue,  8 Dec 2026 06:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712049;
	bh=Y8ItjsHL4DMShyA8sHD6lby4wBnXWFz+K03I2fan3aU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j0G/ol7BPobwclH3/Lz5Z5KNI4bh7LyS1p6j/Js4vTFbNnbkFh9lG8ZwLdnRiB52x
	 mlC8c11fO8SkNZip+O8AT+WJn/n+xaEq0lglHFM3grn+V3SZ2VxZ06RWKZDZNqWt0F
	 slSoDkZE1kPY5NQONp3qMsQjTv2fziTmCnWSQDdBuDhT80KnekD8Sf5YqseznwEpVj
	 Zr4LDjrv0hvzFzODgzFFjbzvS1uQe0BRBj0IrKpWJ40Qa+mZQj1eY7KMyiAPoTt+ZE
	 /3V6esQlOgXBKH4b4BLDeumk7VbSGgix34xkLpUqzuZI10ESdpCKa2wtOSzZ8Kmjyh
	 I7pB8kchjKdKQ==
Message-ID: <eefbe298-44f4-4be9-a866-8ca61df206df@kernel.org>
Date: Tue, 8 Dec 2026 07:40:39 +0100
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
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, linux-mm@kvack.org,
 =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Andy Lutomirski
 <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Borislav Petkov <bp@alien8.de>, Brendan Jackman <brendan.jackman@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 David Hildenbrand <david@kernel.org>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
 Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett"
 <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>,
 Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Vlastimil Babka <vbabka@kernel.org>,
 Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com> <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
 <axasUJOknSdOWZfc@kernel.org>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axasUJOknSdOWZfc@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 07/12/2026 à 13:53, Mike Rapoport a écrit :
> On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
>>
>>
>> Le 03/12/2026 à 15:30, Mike Rapoport a écrit :
>>> On Thu, Dec 03, 2026 at 11:49:25AM +0100, Heiko Carstens wrote:
>>>> On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
>>>>> set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
>>>>> inittext section writable").
>>>>>
>>>>> Remove it.
>>>>>
>>>>> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
>>>>> ---
>>>>>    arch/s390/include/asm/set_memory.h | 1 -
>>>>>    1 file changed, 1 deletion(-)
>>>>
>>>> I'd rather keep it, since it would be useful for execmem_force_rw(), which
>>>> is doing set_memory_nx() + set_memory_rw(), which could be replaced with
>>>> set_memory_rwnx().
>>>>
>>>> set_memory*() calls are quite expensive on s390 (I guess that's true for all
>>>> architectures). Collapsing calls doesn't seem to be the worst idea.
>>>
>>> I agree that it makes sense. riscv also has set_memory_rwnx() and it can be
>>> added on x86 and maybe others as well.
>>>
>>> Since the rework is going to be slow, I can take it from here and post
>>> a more general patch that updates other architectures too.
>>
>> RISCV names it set_memory_rw_nx() not set_memory_rwnx().
> 
> True, but the essence is the same :)
> And I like RISCV name better.
>   
>>>> Something like the below maybe?
>>
>> Yes would be nice to just do like for set_memory_rox(), with a fallback in
>> include/linux/set_memory.h
> 
> I'm rather thinking that all architectures that support set_memory should
> have one-step set_memory_rox() and set_memory_rw_nx() and the stub in
> include/linux/set_memory.h will be empty.

For powerpc I'm fine adding set_memory_rw_nx() , it already has 
set_memory_rox() anyway. Make failure handling easier, avoiding partial 
changes.

Christophe


