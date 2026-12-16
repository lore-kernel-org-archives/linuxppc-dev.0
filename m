Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A24606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 17:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXdGzk4H
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqLd04Wg0z3chy;
	Thu, 17 Dec 2026 04:34:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797442452;
	cv=none; b=gH+frlG9R52wMwek3HYqGM0IRCSkLruw0BDNPvJdz1i4IfbZuVXDHVM+8MRmDxvgu+HvTz8PSa+qd6ng6KVc02UZqX5QiDT/DB6omI3AMT61b0as4sp3kWxoasJBO5F/tj92lsPv6UYHSxytOzUpi7fT1xVJuSOiJp9DWLw4l/xESWTayNI8iYpdDKx6vWq8aCfZrO3hI9pBCI83KHvXTb0j50Mx1p7VFFph2cwX4qj3MCqJLvP5VfuX9Cur2t9d5Y0gVKo0p7wifR4ibjKTsfeD4UqLmUe6mzS6EFUKsSnU1YRrEBJatNc5vL3QI6+couOz9rl5MCvdT4VLFBpeTw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797442452; c=relaxed/relaxed;
	bh=YqpXe5DBeoXZrHs2Ixt1/q6DJaMygwyePD8K3tU5zXo=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Bc6fXoqWkOfC7dhLhbaEyq5BMHo3SIA04QLBiEsuQ4xKkes2Ch9vCNGlix3SphiCL6kHnKzUat008z01v5ss+Wrn8FmQr5tD8OPegvWa9elbHzXaN9v4kFktUqtYUjcR2GWdW1dUBQgWvctMQWpDVhGAgKrE6Z80yLxl0znVr8IwvO5FQUvBSqbpVMRfPsgbinr9FvreuP2wXpwEPbNqX48jKVRxhTspFHPF03r/piSsYtweKV4q6aehuYYfaLmQNlxiM/pbbJTwPlD8c30LGCsyVZVHmoa9q9qr6ZpWBs+0ULL07VWmaq24IG9BMb37l4DjFH0hkS7r9mOVWBTVyA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXdGzk4H; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BXdGzk4H;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com [IPv6:2a00:1450:4864:20::32e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqLcz0NF4z3cfK
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 04:34:10 +1100 (AEDT)
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso19953925e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 09:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442445; x=1798047245; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YqpXe5DBeoXZrHs2Ixt1/q6DJaMygwyePD8K3tU5zXo=;
        b=BXdGzk4HqwUwEh8z2Zc6kdBtZIm3qnvZpz5azY5epntA7RRAo6FqkrlLdY6ac5cVRq
         LMXR9tFwkOE/4wqryrkssOI8qbbp3HIBJ6BWQpgjHnI67I8ko3LPuUE91dyKPYm8+jGs
         z/9U3daYEcJ9WBhrYUzsAz6TXfLu4IQHDtXefg3zaGn4KJXMeCaVpiK+dInK/cunJg7P
         RL47HuWa+3BTXOTEvJuLr254CGT2rSZpSQCSnFw8T5iVq9ElyB0a5IJrNYFOyR+rbpq7
         iCqJ14mT69edeu/ceWpzJQcDLsZsNsBo6PmDdlR6m+lH4qp0Uf5VsZlpRn7xVPlVbn0v
         O+jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442445; x=1798047245;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqpXe5DBeoXZrHs2Ixt1/q6DJaMygwyePD8K3tU5zXo=;
        b=nnuGJRwrKFLgru736ZhD7zQ6TTUJCdoHzkH3GXwMzaEzQW63mifpVxELqVGUOoaN8Z
         tEHNe7zpkqjAze5F1PyGsh7J7MLSdYLkDFvjWe0yFsX2fjKhPEILwaaBt5BHFpN4uYBh
         utrWGbSx4Xz67JbRj6zcALIBiRsCqUD/g3RpRM9eMmm4QGK4lfAMYdnKR4ByuIEB87xd
         n14dH951U+cQkNWKV0EUkvcrtgyy4nXC/xlLs6hnjGFgQL5SN+Uyflu0ZkTuZ/GmoyHn
         jfgzs4YUrLNmZ0wG+QNCqJ+7E6Nq9p1cF9VBbJvjbtkJpCq/90XmVht8CYMEiNdFvyhu
         eHNg==
X-Gm-Message-State: AB4q+uHFOhGR/rrdNAgy5yNVeLjh5qlYKaKtrZ5hTI0g5daqqvRHiET+
	i8miwEz6apvTZI0ow7hXfkGUpwyJ0YKGSCLf+0v6h+ZoszuYPbvqHuKS
X-Gm-Gg: AZFdTZcS1jdf5Il+Lt27DpivRZ4AHM8rnvbAMVmTla1Etx5Q6N17b5XtMhBX+46mbdZ
	tiM8Dr1VxiIf3DoPp2JUBa6gfOc+30iDWxYFk2lQuJw5MKEbEgAYQZ1eJoyCtbHaKNTBEQY7yHH
	roKlaE10zTXVaBmaziwzqO+bwOwLN6Jm+gpUKvO7VRL54lzttvyQTmavb720+2EZc4EclN7+4ka
	tkbXiBOHhidLH6AeBOJk2ttbzohKOTGqO3/Zx5PKXpv2WVgKAmhvx8AQa5KG1JTwAbIHwwKjTv7
	i2/JDILFf/qLqhc2uqQKiDbCndf72/88JBd0GpNbsM9PgG15ZPQUrr29BDIKJaT+D0/zqRMXdS5
	TmcTbDWhp/9GhCnyCA0kZmupkbnPQvADeIKNsO9LYv8P+Wnw222qIa8ra/CTNjmaWnPKqNBfL7A
	Bgz0m9z5w2mzMyEmbSRldiukKM2oFwxRQFCblsrP1C8y64EHvjJzeMukCHWD8D3BxVXlfFgxewf
	Dns61khOK5swvmwrNTLy8BV7KyAAR0HSoh20drsUWuyUOBYAZ3lGti/IYC3lFFMQcJhvESuUF/F
	BRBKGM3XbS51cN9gA62+74rC6UMQOgscEn/+OWUYwC8sOvYW9kfFkUCAvE0h0bNGEsfdncbuis0
	90Re279UEq9g=
X-Received: by 2002:a05:600c:4f86:b0:4bd:812a:57e with SMTP id 5b1f17b1804b1-4bd92d24735mr66507125e9.22.1797442445394;
        Wed, 16 Dec 2026 09:34:05 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7a7sm7063471f8f.17.2026.12.16.09.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:34:04 -0800 (PST)
Date: Wed, 16 Dec 2026 17:34:03 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Jeevitha Palanisamy
 <jeevitha@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>,
 linux-mm@kvack.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael
 Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan
 Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Zi Yan <ziy@nvidia.com>, "Kiryl Shutsemau (Meta)"
 <kas@kernel.org>, Kevin Brodsky <kevin.brodsky@arm.com>, Usama Arif
 <usama.arif@linux.dev>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261216173403.51a48f29@pumpkin>
In-Reply-To: <ayKmgwz0PDn4Bebs@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
	<20261210134202.1595683-2-nysal@linux.ibm.com>
	<20261210160557.3ffb5001@pumpkin>
	<ayKmgwz0PDn4Bebs@li-398ad3cc-28e7-11b2-a85c-e030a5b10d54.ibm.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 21:16:34 +0530
"Nysal Jan K.A." <nysal@linux.ibm.com> wrote:

> On Thu, Dec 10, 2026 at 04:05:57PM +0000, David Laight wrote:
> > On Thu, 10 Dec 2026 19:11:47 +0530
> > "Nysal Jan K.A." <nysal@linux.ibm.com> wrote:
> >   
> > > +	/*							\
> > > +	 * lqarx/stqcx. require a consecutive even/odd register \
> > > +	 * pair for the operand, where the most and least	\
> > > +	 * significant 64-bits are in the even and odd		\
> > > +	 * registers respectively (Big-endian register layout). \
> > > +	 * PTI mode attribute gets us a register pair that	\
> > > +	 * meets these conditions.  
> > 
> > That isn't really right. Maybe:
> > 	 * lqarx/stqcx require an even/odd register pair with
> > 	 * the least significant 64 bits in the odd register
> > 	 * (on both BE and LE).
> > 	 * So the hardware does the swap for you.
> > 	 * Gcc's PTI mode allocates an even/odd pair but, on LE,
> > 	 * with the low 64bits in the odd register.
> > 	 * This is backwards (from the hardware point of view).
> > 	 * Resolve by defining a union (that only ever exists
> > 	 * as a pair of registers) that has the u64 fields swapped.
> >   
> 
> Will add this description with some minor changes.
> 
> > >    The field names in the below	\
> > > +	 * union refer to the register pair view, not memory	\
> > > +	 * order.						\
> > > +	 */							\
> > > +	union {							\
> > > +		u128 full __mode(PTI);				\
> > > +		struct {					\
> > > +			u64 high, low;				\
> > > +		};						\
> > > +	} tmp, ret;						\
> > > +								\
> > > +	__asm__ __volatile__ (					\
> > > +	entry_mb						\
> > > +"1:     lqarx   %[ret],0,%[ptr]\n"				\
> > > +"       xor     %L[tmp],%L[ret],%[old]\n"			\
> > > +"       xor     %[tmp],%[ret],%L[old]\n"			\
> > > +"       or.     %[tmp],%[tmp],%L[tmp]\n"			\
> > > +"       bne-    2f\n"						\
> > > +"       mr      %L[tmp],%[new]\n"				\
> > > +"       mr      %[tmp],%L[new]\n"				\  
> > 
> > I think you'll get better code if the above are done in C.
> > (The compiler should be able to pick the correct registers earlier.)
> > So in the 'PTI' union definition add (say):
> > 	new_pti = {.high = new >> 64, .low = new }
> >   
> 
> Wouldn't that perhaps result in the register swap for new_pti happening
> always? It might be better like you say if the compiler allocates the
> appropriate register pair earlier, thus making the swap unnecessary.
> I'll run a quick test to see if it works in practice.

You can always hope that the compiler will delete register-register moves
by changing the register used for the result of the opcode that created
the value.
While I'd always do that when writing asm, I think the compiler tends
to do forwards allocation of real registers and ends up having to do
register-register moves more often than you'd expect/hope.
On cpu that do register renaming (eg recent x86) they can be zero cost,
but they still have to be decoded and fill the I-cache.

Here it is possible that the compiler has the value in (say) r9/10
(with the 64bit parts the other way around) so it can just move r9 to r11.
(But I bet it never does that.)

> 
> > Then 'tmp' doesn't need to be 'pti', not even adjacent registers.
> > Indeed reducing register pressure by using two cmp and two bne
> > instead of tmp may be overall faster.
> > I'm pretty sure you want the bne to be predicted not-taken.
> >   
> 
> Not sure which might be a better choice. As a test I tried using
> C11 atomic_compare_exchange_weak/strong() in a test program, both
> GCC and Clang seem to prefer the xor, xor, or. sequence.


Don't believe the compiler :-)
The "bne-" is statically predicted not taken (I just looked it up).
So in both cases you never take a branch if the values match and
always take one (mispredicted) if they don't match.
The code size is the same (4 instructions), the register dependency
chain length (effectively clock count) is 3 in both cases.
If you compare the word that has changed first (probably the LSW)
then you branch out earlier (slow path anyway).
The 'two branches' form needs two fewer register - helps code
generation in the surrounding code.


> 
> > > +"       stqcx.  %[tmp],0,%[ptr]\n"				\
> > > +"       bne-    1b\n"						\
> > > +	exit_mb							\
> > > +"2:\n"								\
> > > +	: [ret] "=&r" (ret.full),                               \
> > > +	  [tmp] "=&r" (tmp.full), "+m" (*p)                     \
> > > +	: [ptr] "r" (p),					\
> > > +	  [old] "r" (old),					\
> > > +	  [new] "r" (new)					\
> > > +	: "cc", "memory");					\
> > > +								\
> > > +	union __u128_halves retval = {				\
> > > +		.low  = ret.low,				\
> > > +		.high = ret.high				\
> > > +	};							\
> > > +	return retval.full;					\  
> > 
> > Just:
> > 	return (u128)ret.high << 64 | ret.low;
> > should work and may well generate better code.
> > (It is certainly smaller in the source file.)
> > I've had a feeling that 'hi << 64 | lo' can stay as two registers
> > rather than being converted to a 'register pair'.
> > In this case that might completely remove the register swap.
> > 
> > David
> >  
> 
> That does generate the same code. Thanks for the review.

You might find somewhere it is better.

Certainly when I was trying to get sane 64bit code for 32bit x86
You needed to avoid the "A" constraint (edx:eax as a pair) because
it pretty much always generated pessimal code.
(Even though a 64bit return value from a function would be in edx:eax
if it wasn't inlined.)
That is likely to be semi-generic for double-register values.

David

> 
> --Nysal
> 
> 
> > > +}
> > > +
> > > +__CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
> > > +__CMPXCHG128(_local, ,)
> > > +
> > > +#undef __CMPXCHG128
> > > +
> > > +#define system_has_cmpxchg128() 1
> > > +
> > > +#define arch_cmpxchg128(ptr, o, n)				\
> > > +({								\
> > > +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> > > +	__cmpxchg_u128((ptr), (o), (n));			\
> > > +})
> > > +
> > > +#define arch_cmpxchg128_local(ptr, o, n)			\
> > > +({								\
> > > +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> > > +	__cmpxchg_u128_local((ptr), (o), (n));			\
> > > +})
> > > +#endif
> > > +
> > >  static __always_inline unsigned long
> > >  __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
> > >  	  unsigned int size)
> > > diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
> > > index f0adbf7ecb7f..f9b5e22dba36 100644
> > > --- a/arch/powerpc/platforms/Kconfig.cputype
> > > +++ b/arch/powerpc/platforms/Kconfig.cputype
> > > @@ -129,6 +129,7 @@ config POWERPC64_CPU
> > >  	select ARCH_HAS_FAST_MULTIPLIER if CPU_LITTLE_ENDIAN
> > >  	select PPC_64S_HASH_MMU
> > >  	select PPC_HAS_LBARX_LHARX if CPU_LITTLE_ENDIAN
> > > +	select PPC_HAS_LQARX if CPU_LITTLE_ENDIAN
> > >  
> > >  config POWERPC_CPU
> > >  	bool "Generic 32 bits powerpc"
> > > @@ -163,12 +164,14 @@ config POWER8_CPU
> > >  	select ARCH_HAS_FAST_MULTIPLIER
> > >  	select PPC_64S_HASH_MMU
> > >  	select PPC_HAS_LBARX_LHARX
> > > +	select PPC_HAS_LQARX
> > >  
> > >  config POWER9_CPU
> > >  	bool "POWER9"
> > >  	depends on PPC_BOOK3S_64
> > >  	select ARCH_HAS_FAST_MULTIPLIER
> > >  	select PPC_HAS_LBARX_LHARX
> > > +	select PPC_HAS_LQARX
> > >  
> > >  config POWER10_CPU
> > >  	bool "POWER10"
> > > @@ -176,6 +179,7 @@ config POWER10_CPU
> > >  	select ARCH_HAS_FAST_MULTIPLIER
> > >  	select PPC_HAVE_PREFIXED_SUPPORT
> > >  	select PPC_HAVE_PCREL_SUPPORT
> > > +	select PPC_HAS_LQARX
> > >  
> > >  config E5500_CPU
> > >  	bool "Freescale e5500"  
> >   
> 


