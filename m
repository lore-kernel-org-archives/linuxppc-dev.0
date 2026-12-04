Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115A2606A336
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 09:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LU7nF7JB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgmhn2gzTz2y2J;
	Fri, 04 Dec 2026 20:41:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796377273;
	cv=none; b=lEyKyCnxcJ3xLKrjLfL3Kkz2SvbpfCT1JppozOMN+3lOTdeqbOgR6IOycA9P0acVCfRm2go0DI2wLl+UHIrcxb9SRGRhRLdSKWtjusatghW/og7Y4kL4qh2lDiV190afqoxCf4rjYc6H6HgBGaRmevQH+0Rsro27UGBpejYbJ+zRJ7hlGzqVV/j+6nCBvLTOOQY3kW8fzD6sTDZleub6IXqWky1oTM+UJMCmodvsC30u64q0U9PzLqtNPCO5cHclPqV2ER5vdvVMG8ufiGPKs7e39y7BgLPnQcgALLzXxLaUK2nSVU4Kwy0D1hyX0su5suYQk2BE6XDsVsg7/vNXFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796377273; c=relaxed/relaxed;
	bh=ckT589NiZA+Qa4qNF6J/0MPfTBKHQrxqzNCPw9h5Oyg=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=QcftiyZX/ZbeR3va0bQuyDzDUe6I3D2Nb7rdfOPMYsklR5c+YJbRBj7/WHdqE+ALhjNwHyGXxnY4+trb6OGW4oFaXs+MnbGXSoExGyXeupQ0hZK/ZnDr1n9G2BH0yoSPyroftEV76lFESttyq1o2F32zmzq/yOnHI4C4OGil93eTRG7ZxOxWSSVeTEFnkLglfcC6ddsyA+KOqS+4a700baC5J7Ggd6QWMDTf2TwadGwSZKeMJB32jCbjEDPGLZvmplJb4b9N14RCVA8Kh1fqYl0v5M+XcO2SKzu1uslCmkkmUZJRYKtuUhgw6CcHs3Vti0JVOOPo/e9nq7qXKQPA3A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LU7nF7JB; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LU7nF7JB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgmhm2JVXz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 20:41:12 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5B27F40DC7;
	Fri,  4 Dec 2026 09:41:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60F81F000C2;
	Fri,  4 Dec 2026 09:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796377269;
	bh=ckT589NiZA+Qa4qNF6J/0MPfTBKHQrxqzNCPw9h5Oyg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LU7nF7JBpyj01lraF4xUTq0JhPQaYVATObGnT/QL3N5hw1J975FgQhnKLNAKWFXt8
	 o6vH/IS9s9up5CzFnQ3yYdDKTUlV+1AR3T5sIbxE9iTd6js2pYSFa9/n3tnfEJuu1y
	 wxGbFcnpzZwZb5R/WbtB3ImvmSbRzJeSs42yI98fQBJotaeWnSYPfhRR/OG/n26qza
	 LyJhXdyektUEgEEsXokUTxblwQDga1UXgkedVMy2zuMJ++Ssxg+7+rk+yCLHBWraow
	 YwOOFQukjd0WFxZArLvps78078bzPY0GGnBiiWHQdPvDwpp0R7ZnplCkBPij0Y5uh9
	 jnz5XtnYGVnTQ==
Message-ID: <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
Date: Fri, 4 Dec 2026 10:40:58 +0100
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
To: Mike Rapoport <rppt@kernel.org>, Heiko Carstens <hca@linux.ibm.com>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>,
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
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axF9BESVLl_aMnLm@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 03/12/2026 à 15:30, Mike Rapoport a écrit :
> On Thu, Dec 03, 2026 at 11:49:25AM +0100, Heiko Carstens wrote:
>> On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
>>> set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
>>> inittext section writable").
>>>
>>> Remove it.
>>>
>>> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
>>> ---
>>>   arch/s390/include/asm/set_memory.h | 1 -
>>>   1 file changed, 1 deletion(-)
>>
>> I'd rather keep it, since it would be useful for execmem_force_rw(), which
>> is doing set_memory_nx() + set_memory_rw(), which could be replaced with
>> set_memory_rwnx().
>>
>> set_memory*() calls are quite expensive on s390 (I guess that's true for all
>> architectures). Collapsing calls doesn't seem to be the worst idea.
> 
> I agree that it makes sense. riscv also has set_memory_rwnx() and it can be
> added on x86 and maybe others as well.
> 
> Since the rework is going to be slow, I can take it from here and post
> a more general patch that updates other architectures too.

RISCV names it set_memory_rw_nx() not set_memory_rwnx().

>   
>> Something like the below maybe?

Yes would be nice to just do like for set_memory_rox(), with a fallback 
in include/linux/set_memory.h

Christophe

