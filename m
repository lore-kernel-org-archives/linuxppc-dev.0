Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B43606A339
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 13:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gy/ZghRL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtKCV6w1Rz30Yb;
	Tue, 22 Dec 2026 00:40:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797860454;
	cv=none; b=iLGTPf49g9pDdVJyE7VwYwvL1qIAKSyW27aa6KPeIekhit61ktq+N7qn4DWrfPt3WYZPppGyCJ6iiJ9G3H5I+EjdxEPqrQJJuOJypFbdalbas+1UCVywGpSXae3z4IQZpMzofrONTPrICgBgKsZGGqf/t7PhIi1Bu4FesCxKTHuLWusjzVlRaPc2C16mD0wLa5UzUgxXgXshV3Ye9kLKB2Yokar61x29iJpIEceymFicg7VNE6DCFxP/DNr9gA201joakvVo6lkEnHb+sfdcY45yicfo+Fva5mTvhuqD5l5dgV57Zd+7BjF5EENTlKFQnfiBW2b+oKwypp9aMZCS1g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797860454; c=relaxed/relaxed;
	bh=FMyBUzEOAsxMoEnOHwCricrNwkOaB/qK1cPoR/YdVr8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=bL+DGpe8w27B4DC2tr/2jDFRnVsZmt7yTCMMgHy9wyKNVBMtQg73X/5Bu6ginSkvjyj0V5Ncg+8msmeGDQqn3/JefrUalWLUxF/1OKBmTxD4YeXWril2nb8ylbp5wWYTwWD/dALtaY/kMPNsbVMqJXY52vrLrs3xDUU0ZurpkCh80v6TiUDE8tDpRjbocxnXi6VS024GldHaXx5BCFc6XbfcovJN4A2LyVqFNLQJUmjsgO+VggMK5fCm/lvs/ggcchk6/ArF0f+whR3hnEK5Aqr1LfLFAJCNMnKfEIPKHgHrQZNvVyVKTHi1lbzZsUqlpYfcADvQuES2Ii6dtZE7ag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gy/ZghRL; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gy/ZghRL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtKCV20yCz30Wh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 00:40:54 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D6AE41B17;
	Mon, 21 Dec 2026 13:40:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63261F000D9;
	Mon, 21 Dec 2026 13:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860451;
	bh=FMyBUzEOAsxMoEnOHwCricrNwkOaB/qK1cPoR/YdVr8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Gy/ZghRLCTrEjWSeruXq7bUz1ItbMn9n5FwgTZtxFGN+6TUx5tGvNTkI8P7GZ9KL5
	 vIisAr9dGBZVdJnkkktjuyxwat+Xm4dp/44FZZH4B/io+P2QJ1GIPqoeyb9WDa4EB3
	 ZaB8AYnEwUZm/4H4PRPcYkzywsbmu+81cyF8FwJoYLZGQDIVDvN1HrFhUShIqQmksM
	 L/ZrsDffOOz2cIhSKhqj6+z/QBZHYshm1TD/8X/qOeWyZVBIwY5v+9sE0emKfanyvy
	 gcBv9OLLye232vj3zQDRqPvvY5NmQVW5j20nJGjrfNpdprcqJ9XYfbpyCdT8pytAh/
	 oId1/4GwYRbmQ==
Message-ID: <e62accdb-6961-467b-814b-85489df2b09d@kernel.org>
Date: Mon, 21 Dec 2026 14:40:48 +0100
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
Subject: Re: [PATCH] powerpc/boot: add "memory" clobber to MMIO helpers in
 io.h
To: wangyang <wangyang25@otcaix.iscas.ac.cn>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin
 <npiggin@gmail.com>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <179784542786.438758.15642953234060751385@otcaix.iscas.ac.cn>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <179784542786.438758.15642953234060751385@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 21/12/2026 à 10:30, wangyang a écrit :
> [Vous ne recevez pas souvent de courriers de wangyang25@otcaix.iscas.ac.cn. Découvrez pourquoi ceci est important à https://aka.ms/LearnAboutSenderIdentification ]
> 
> The in_*() and out_*() MMIO helpers in arch/powerpc/boot/io.h execute
> hardware ordering instructions (twi/isync or sync), but omit "memory"
> from their inline assembly clobber lists. Without "memory", the compiler
> may reorder non-volatile memory accesses (such as DMA descriptor updates
> or ring buffers) across MMIO reads and writes.

I can't see why you want to enforce ordering of other surrounding 
accesses. The purpose of the twi/isync here is to ensure ordering in 
view of the current access. If your code has some logic which relies on 
ordering of other accesses, it has to use explicit memory barrier. 
in_*() and out_*() are not meant to be memory barrier I think.

In addition, it looks like those twi/isync are historical debug 
remainders that are overkill and not necessary. To be investigated.

Christophe

> 
> The kernel counterpart DEF_MMIO_IN_*/DEF_MMIO_OUT_* macros in
> arch/powerpc/include/asm/io.h, as well as sync()/eieio()/barrier() at
> the bottom of arch/powerpc/boot/io.h, already include "memory". Add it
> to all ten helpers to match.
> 
> Not build- or runtime-tested on PowerPC hardware (verified patch context
> against current mainline).
> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---
> diff --git a/arch/powerpc/boot/io.h b/arch/powerpc/boot/io.h
> --- a/arch/powerpc/boot/io.h
> +++ b/arch/powerpc/boot/io.h
> @@ -14,14 +14,14 @@
>          int ret;
> 
>          __asm__ __volatile__("lbz%U1%X1 %0,%1; twi 0,%0,0; isync"
> -                            : "=r" (ret) : "m" (*addr));
> +                            : "=r" (ret) : "m" (*addr) : "memory");
>          return ret;
>   }
> 
>   static inline void out_8(volatile unsigned char *addr, int val)
>   {
>          __asm__ __volatile__("stb%U0%X0 %1,%0; sync"
> -                            : "=m" (*addr) : "r" (val));
> +                            : "=m" (*addr) : "r" (val) : "memory");
>   }
> 
>   static inline unsigned in_le16(const volatile u16 *addr)
> @@ -29,7 +29,7 @@
>          unsigned ret;
> 
>          __asm__ __volatile__("lhbrx %0,0,%1; twi 0,%0,0; isync"
> -                            : "=r" (ret) : "r" (addr), "m" (*addr));
> +                            : "=r" (ret) : "r" (addr), "m" (*addr) : "memory");
> 
>          return ret;
>   }
> @@ -39,20 +39,20 @@
>          unsigned ret;
> 
>          __asm__ __volatile__("lhz%U1%X1 %0,%1; twi 0,%0,0; isync"
> -                            : "=r" (ret) : "m" (*addr));
> +                            : "=r" (ret) : "m" (*addr) : "memory");
>          return ret;
>   }
> 
>   static inline void out_le16(volatile u16 *addr, int val)
>   {
>          __asm__ __volatile__("sthbrx %1,0,%2; sync" : "=m" (*addr)
> -                            : "r" (val), "r" (addr));
> +                            : "r" (val), "r" (addr) : "memory");
>   }
> 
>   static inline void out_be16(volatile u16 *addr, int val)
>   {
>          __asm__ __volatile__("sth%U0%X0 %1,%0; sync"
> -                            : "=m" (*addr) : "r" (val));
> +                            : "=m" (*addr) : "r" (val) : "memory");
>   }
> 
>   static inline unsigned in_le32(const volatile unsigned *addr)
> @@ -60,7 +60,7 @@
>          unsigned ret;
> 
>          __asm__ __volatile__("lwbrx %0,0,%1; twi 0,%0,0; isync"
> -                            : "=r" (ret) : "r" (addr), "m" (*addr));
> +                            : "=r" (ret) : "r" (addr), "m" (*addr) : "memory");
>          return ret;
>   }
> 
> @@ -69,20 +69,20 @@
>          unsigned ret;
> 
>          __asm__ __volatile__("lwz%U1%X1 %0,%1; twi 0,%0,0; isync"
> -                            : "=r" (ret) : "m" (*addr));
> +                            : "=r" (ret) : "m" (*addr) : "memory");
>          return ret;
>   }
> 
>   static inline void out_le32(volatile unsigned *addr, int val)
>   {
>          __asm__ __volatile__("stwbrx %1,0,%2; sync" : "=m" (*addr)
> -                            : "r" (val), "r" (addr));
> +                            : "r" (val), "r" (addr) : "memory");
>   }
> 
>   static inline void out_be32(volatile unsigned *addr, int val)
>   {
>          __asm__ __volatile__("stw%U0%X0 %1,%0; sync"
> -                            : "=m" (*addr) : "r" (val));
> +                            : "=m" (*addr) : "r" (val) : "memory");
>   }
> 
>   static inline void sync(void)
> 


