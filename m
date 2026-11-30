Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C69606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 18:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmVFh4ft
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdYB55JkTz2xnv;
	Tue, 01 Dec 2026 05:55:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796064925;
	cv=none; b=Up7VfmV3JE1VSPLo/KQqofKwqzELsXEdtZDxM3LN+RTfFejW2ic9HJx6p+CrxmcaFDikSx/9QPHQL/zv//u3TrIlkltLTxJN4y1s9+EKXvIQq0l86GFWiD6fCrSq9DSPHXX2hrKT2j3MggsrErA+WkhFYdTEOKyYvj7R54UeEjS6ZJvCX1I+SnFAtGp6ZDG5sx3FdoDa7ZDLHInG7gaF1coR2VXWmY5s4Hb5bK+tEwr+fTqELJAGYUxWzxl5BveOdvzbuUrd5SLcOeM8aUfg7NsXXSBZH0rVuwfyKCQbCZVIbi9WSL4ok8D3u3o3HIh6TwAN047SsdmhgawpGN4LGA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796064925; c=relaxed/relaxed;
	bh=G0Dx124Od/JIPV8WJauAVYZA+N00gESO0lj8THPeVxA=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=JuRL5ebzU75CX+1IClk87bFqZcpQI2SRhTCl6a5Ehr3jNte5KlrYEXbfa5ueftWeztSjdhQ1z+5gJhXC2DXzc9IT4FlNjt35SlAtFl2NSqxZqXBOhoB+lOW2Mwn/1c7SCuy9u6NelPNcjq+E1vIZ0F6TQYJ8ErlMEvrV4cq2Bp9Po4+7o4yi47YgptDTwe6sc/Hf3/J3M/BB6FNgB6GZT4O8kvGd3S6SljGaP1OmKenjVGoFDL2vxaOqW/BNEQyGo2IxiyRRyT+vfUkv8V17UwV7X03N40AhyITzFNr2owWeaCJG11VFMMs5VJ3GIU61fxT5pm5CQNr82YZFJx7UfQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmVFh4ft; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmVFh4ft;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdYB444Jsz2xL5
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 05:55:24 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A26460A79;
	Mon, 30 Nov 2026 18:55:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7222B1F0089B;
	Mon, 30 Nov 2026 18:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796064920;
	bh=G0Dx124Od/JIPV8WJauAVYZA+N00gESO0lj8THPeVxA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DmVFh4ft2SVSzE13k322jgiUwX8Ddhh2mJ7XDcl6SQlhMc4cV6IHZSbuhLX6WjQFg
	 VQBzBNybC+Yyjaa+i151hFi1hOuP+/0T6bY7uPwsnnFPlE1X0ewxULrXJPSdTmHvRH
	 ClO0R07Hfi1RVTSv7/aCrcJOTHITdtcBra/HWUSV5QHKnm4slKUShJ1kQ3yEPh1RsT
	 48z6Oxd7ICUfEIBo9i9TfDqIiv95lmnc63+xpKtn90NW/KkU6sXDNC6O3syigBXceJ
	 RhB5ebif/O12xqPeZdxWsdEwidInBshpkpTJTHTTuZZCgA1B/oTLz2dnvrADrbS/gk
	 jC5vi6uZY9a4g==
Message-ID: <20ce451a-6dbe-4b49-a553-7cceca56f94f@kernel.org>
Date: Mon, 30 Nov 2026 19:55:06 +0100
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
Subject: Re: [PATCH 2/3] powerpc: Implement 128-bit cmpxchg fallback
To: "Nysal Jan K.A." <nysal@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Cc: Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Yeoreum Yun <yeoreum.yun@arm.com>, SJ Park <sj@kernel.org>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Kevin Brodsky <kevin.brodsky@arm.com>, Usama Arif <usama.arif@linux.dev>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
 <20261125174035.1412724-3-nysal@linux.ibm.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261125174035.1412724-3-nysal@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 25/11/2026 à 18:40, Nysal Jan K.A. a écrit :
> Compilers that lack support for the PTI mode attribute (such as Clang
> and older GCC versions) cannot dynamically allocate consecutive even/odd
> register pairs for inline assembly operands. Implement a fallback path
> for 128-bit cmpxchg using hard register constraints:
>    - r14/r15: pair for lqarx target (old value read from memory)
>    - r16/r17: pair for stqcx. source (new value to store)
> 
> With this fallback in place, remove the compiler dependency for
> selecting HAVE_CMPXCHG_DOUBLE and HAVE_ALIGNED_STRUCT_PAGE on
> supported CPUs.
> 
> Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
> ---
>   arch/powerpc/Kconfig               |  4 +--
>   arch/powerpc/include/asm/cmpxchg.h | 42 +++++++++++++++++++++++++++++-
>   2 files changed, 43 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index 79cda056dfc4..0b9071b16b21 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -217,7 +217,7 @@ config PPC
>   	select GENERIC_PCI_IOMAP		if PCI
>   	select GENERIC_SMP_IDLE_THREAD
>   	select HAS_IOPORT			if PCI
> -	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
> +	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN
>   	select HAVE_ARCH_AUDITSYSCALL
>   	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
>   	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
> @@ -238,7 +238,7 @@ config PPC
>   	select HAVE_ARCH_SECCOMP_FILTER
>   	select HAVE_ARCH_TRACEHOOK
>   	select HAVE_ASM_MODVERSIONS
> -	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
> +	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN
>   	select HAVE_CONTEXT_TRACKING_USER
>   	select HAVE_C_RECORDMCOUNT
>   	select HAVE_DEBUG_KMEMLEAK
> diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/asm/cmpxchg.h
> index b3164c3c0b81..efd7261a4a53 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h
> @@ -619,13 +619,20 @@ __cmpxchg_u64_acquire(u64 *p, unsigned long old, unsigned long new)
>   #endif
>   
>   #ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> +#ifdef CONFIG_CC_HAS_PTI_MODE_VAR_ATTR
> +#define __PPC_PTI_MODE __mode(PTI)
> +#else
> +#define __PPC_PTI_MODE
> +#endif
> +
>   union __u128_halves {
> -	u128 full __mode(PTI);
> +	u128 full __PPC_PTI_MODE;
>   	struct {
>   		u64 low, high;
>   	};
>   };
>   
> +#ifdef CONFIG_CC_HAS_PTI_MODE_VAR_ATTR
>   #define __CMPXCHG128(name, entry_mb, exit_mb)			\
>   static __always_inline u128					\
>   __cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> @@ -656,6 +663,39 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
>   								\
>   	return r.full;						\
>   }
> +#else
> +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> +static __always_inline u128					\
> +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> +{								\
> +	union __u128_halves tmp, r, o = { .full = (old) },	\
> +				    n = { .full = (new) };	\
> +								\
> +	__asm__ __volatile__ (					\
> +	entry_mb						\
> +"1:     lqarx   14,0,%[ptr]\n"					\
> +"       xor     %[tl],15,%[ol]\n"				\
> +"       xor     %[th],14,%[oh]\n"				\
> +"       or.     %[th],%[th],%[tl]\n"				\
> +"       bne-    2f\n"						\
> +"       mr      17,%[nl]\n"					\
> +"       mr      16,%[nh]\n"					\
> +"       stqcx.  16,0,%[ptr]\n"					\
> +"       bne-    1b\n"						\
> +	exit_mb							\
> +"2:     mr      %[rh],14\n"					\
> +"       mr      %[rl],15\n"					\
> +	: [rl] "=&r" (r.low), [rh] "=&r" (r.high),		\
> +	  [tl] "=&r" (tmp.low), [th] "=&r" (tmp.high),		\
> +	  "+m" (*p)						\
> +	: [ptr] "r" (p),					\
> +	  [ol] "r" (o.low), [oh] "r" (o.high),			\
> +	  [nl] "r" (n.low), [nh] "r" (n.high)			\
> +	: "r14", "r15", "r16", "r17", "cc", "memory");		\

Would probably be better to declare some local variable as asm("r14") 
and asm("r15") instead of using clobber, something like:

   register u64 pair_hi asm("r14");
   register u64 pair_lo asm("r15");

Also, why using non-volatile registers, forcing GCC to save them and 
restore them ? Why not use r10/r11 instead which are volatile ?

And do we really need r16/r17 at all ? Can't we reuse the same pair as 
lqarx ?

> +								\
> +	return r.full;						\
> +}
> +#endif
>   
>   __CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
>   __CMPXCHG128(_local, ,)


