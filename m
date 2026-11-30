Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27985606A320
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 22:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UI0yQ+ar
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jddJv38mjz2y2T;
	Tue, 01 Dec 2026 09:01:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796076095;
	cv=none; b=VRKNt38NTJRMK+JiP2WD5uWRAncIJoZwtQ72g7FXyM16rP1BbA/PAexFqqU6qzbK71XgR0ctT7f8JAkpann4iOnpkmCxZY36DEOyquLyE96RTV6LZzi4jI2AHbmRXlWCpVYGVsUNy3jAAi1hXhNoc0s4aabq53rBvM9DNecjTGmcVRDEzBEU3c2JaXwH7cw0rLXsgWz5Tq0WlLUIl7zc6vHvlwvwxe+ofHMCQ8gFQgIeIVCXn9+ZYhOfyMgBs7S8Jo9jkiNFcswYz2wvptw2gjPEgMeKWKldfwlQjRyRN6nMJooEvcTp3xa+Vut7hQqCl/DS1VBHFIzHZXQBwQTdRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796076095; c=relaxed/relaxed;
	bh=Pty4eB3p/OJmEByQhW69YBZOv+f3Kna44RyhpRVyf8I=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=NwyEfoO9KcGnMlXscWTvTPndTrI0PcVk4BS7yjOoRtkHrQYUAFc5znmk3u5SDeGRG9hq3AmSe1SK4O2qUkA6x3iTN3l3KcXQhAH7lGa6uXU7G4the4mrnZeIy4/anfdP+OWbbwqK1tCPfHbsW3DxmdMD8AdSfFdJWERhsrLeFvr+68XI1MlyeBtPZ87QpWMKzvlnkA9QAeZSdfqXOI3vQM22kHAEqc6LJ3sMoQXKEWahQsZrM7wSq4yaTHS0Eb6KKHy37kWftWEPYI2QhITTLOKMy0kUYp06RJwMYT0gBFHu0qGttD1eE7KVrobE9RyOhf/d51FHmF9d27wPkAG3aw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UI0yQ+ar; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UI0yQ+ar;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com [IPv6:2a00:1450:4864:20::32f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jddJs5tTdz2y2R
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 09:01:32 +1100 (AEDT)
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so65155065e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 14:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076090; x=1796680890; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pty4eB3p/OJmEByQhW69YBZOv+f3Kna44RyhpRVyf8I=;
        b=UI0yQ+armcagpeom7dn4HL5zJ4WJSgwvduBLov7Sxb8d63w74Z1VEzE0fwg+Z4osMZ
         gXElknTKPseNXpIY6gVAFaPYyg6IsIyhyN5tt9agW1R6Wjf5onFoY5BFTygLlF6MeHzu
         gPcEpVobdRI4NaVmzuABrKOxx6NEO7J3C1piwq+7qwIv9JynqwUucLGw09AVjCU0HI/H
         Ank+ezuFJuiKTsDugwFjxWswNWHhMpN3w6x7k0TdAPmmuBnfUr1dOmO7aAgO4E1kBdAz
         ZSlUqcSOYIhXkTCfW60bmqXNwhT4WRbf8pNiFwvgmVhZ8siKVkr++/bA3QsCAoBOXZub
         gO3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076090; x=1796680890;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pty4eB3p/OJmEByQhW69YBZOv+f3Kna44RyhpRVyf8I=;
        b=hIU/zMw9LFKrU4QKNumBA3GwYzaf9ytX3eBe5WpyvEV5WcDF9v/9rWIfmWym7rIfoJ
         3rxVsKBcZFt/kL4WDDV5lja3Va4ZysdwtYlo6NZRUJ+K6bqBOHJBvYPoUjjULon80Oyy
         NVKHaKrHW5Vk1RLpB7d2reTEZtcunj/Zpj5ZdZSk40Zz4phQ7qIPRwnaGnxkh5yKqKvp
         Jszr7NvJDZSEnXPOvG2gsmHhX+8caT++/r+1VuMZ+fK3IXU0s0q7FtCGROlKoCPYM+bK
         KBDXhkFH2Qg9gXABJWWdBVNkXnZFL/tLzlqbfh/OfhP0+izmFKvPpr/Ort1kI391E0Am
         8tBQ==
X-Forwarded-Encrypted: i=1; AL+hErFM0sq54yt20CjHnvnqnXM9HgHE2XRfKVJuHqQDhPACSobyD1liidNXONTFb+pDreGuxbre1Bhiwt/8mqw=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8tShpMA3lpdjdW1DPKq7/B09UwaMnymBSsX9oYcQXif+cGFUmh
	brBiEQI54LJrV+W9Pcbp+DwUW50hypCv5dFynozIlklB6MdJO6/MI4n2
X-Gm-Gg: AZFdTZcLAs0gC7vc98M3qZiowIfjkDcoQE7/xPfaOpHBvBPoDKm43xxbUZWSkuOrLLf
	KD9SvcUt7NJMPttdAJKeaelLW6lkFPPHgpeUoKm9DPdj8pPXcB0JAaijg/NaGzsLYZ01WF6+/tm
	KgKbPzeTqPijVOSGO9oJtGWa5842vH5VsglM1mPwU/+YkDpdGeDgbZ8ZKnKRjPOGxbEk3I1xn4r
	ikffFBDGO4EuUSGI1YLaFzwzGSUKAxz2n/yFDtG89xEzyx3Pw1VyLo533sQBNbaX3TRz6Kj8QnI
	KKN/mdKtKuyVL3ZqgYXJ1qHqsUOo2t52rhG3gtr7yonylA16rZXCOfVe2OYC1dlqeOxFsUI2zhe
	Ung/Exl3dw2biQ44Th2l4/ynhP+/UD3rkWK+56qA79qmF/pbeKWjx46fiqc/34nffSio6ZkHyjo
	/Z0UrmEf0uwPRFBPmIQiQtja4ACrXI26rwsplyAgpztsZ6NnNPxw8d17zh9w0zgUyB1pRk2fKef
	5suqEb6d/DiNtTyxp/WH7wGdIylLN0v7JsOMivXTJsseMN7EYgP00ZoBM29QX8U5AsBXUo1U2XH
	RtPC9r3SBgZMAvgER371ZGvjGhl296+6xovFBhxqhTLvBs7CCgtB/76dKC+LI92atg==
X-Received: by 2002:a05:600c:a08b:b0:4a5:87b3:ddc1 with SMTP id 5b1f17b1804b1-4bb88922c52mr649440175e9.13.1796076089477;
        Mon, 30 Nov 2026 14:01:29 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1016757685e9.14.2026.11.30.14.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:01:29 -0800 (PST)
Date: Mon, 30 Nov 2026 22:01:23 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 Jeevitha Palanisamy <jeevitha@linux.ibm.com>, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas
 Piggin <npiggin@gmail.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan Chancellor
 <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Andrew
 Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson
 <andreas@gaisler.com>, Usama Arif <usama.arif@linux.dev>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261130220123.1cb380db@pumpkin>
In-Reply-To: <82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 18:58:11 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 25/11/2026 =C3=A0 18:40, Nysal Jan K.A. a =C3=A9crit=C2=A0:
> > Implement arch_cmpxchg128() and arch_cmpxchg128_local() for 64-bit
> > little-endian PowerPC (POWER8 and later) using the lqarx and stqcx.
> > instructions.
> >=20
> > This enables HAVE_CMPXCHG_DOUBLE, which allows SLUB to use the lockless
> > __update_freelist_fast() path and provides kmalloc_nolock() required by
> > BPF task-local storage and arena allocations.
> > Select HAVE_ALIGNED_STRUCT_PAGE to ensure 16-byte alignment for struct
> > page as required by quadword load/store instructions.
> >=20
> > The lqarx and stqcx. instructions require a consecutive even/odd
> > register pair, with the most significant 64 bits in the even register
> > and the least significant 64 bits in the odd register. Leverage GCC's
> > PTI mode variable attribute to allow the compiler to allocate suitable
> > register pairs. On little-endian, the halves are swapped to match the
> > memory layout.
> >=20
> > Link: https://github.com/linuxppc/issues/issues/463
> > Link: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D106895
> > Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
> > ---
> >   arch/powerpc/Kconfig                   |  8 ++++
> >   arch/powerpc/include/asm/cmpxchg.h     | 60 ++++++++++++++++++++++++++
> >   arch/powerpc/platforms/Kconfig.cputype |  3 ++
> >   3 files changed, 71 insertions(+)
> >=20
> > diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> > index c3b6cd655606..79cda056dfc4 100644
> > --- a/arch/powerpc/Kconfig
> > +++ b/arch/powerpc/Kconfig
> > @@ -15,6 +15,9 @@ config CC_HAS_PCREL
> >   	# do pcrel yet.
> >   	def_bool PPC64 && CC_IS_GCC && $(cc-option, -mcpu=3Dpower10 -mpcrel)
> >  =20
> > +config CC_HAS_PTI_MODE_VAR_ATTR
> > +	def_bool $(success,echo 'void foo(void) { unsigned __int128 u128 __at=
tribute__((__mode__(PTI))); }' | $(CC) -x c - -c -o /dev/null)
> > +
> >   config 32BIT
> >   	bool
> >   	default y if PPC32
> > @@ -214,6 +217,7 @@ config PPC
> >   	select GENERIC_PCI_IOMAP		if PCI
> >   	select GENERIC_SMP_IDLE_THREAD
> >   	select HAS_IOPORT			if PCI
> > +	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIA=
N && CC_HAS_PTI_MODE_VAR_ATTR
> >   	select HAVE_ARCH_AUDITSYSCALL
> >   	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
> >   	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
> > @@ -234,6 +238,7 @@ config PPC
> >   	select HAVE_ARCH_SECCOMP_FILTER
> >   	select HAVE_ARCH_TRACEHOOK
> >   	select HAVE_ASM_MODVERSIONS
> > +	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && =
CC_HAS_PTI_MODE_VAR_ATTR
> >   	select HAVE_CONTEXT_TRACKING_USER
> >   	select HAVE_C_RECORDMCOUNT
> >   	select HAVE_DEBUG_KMEMLEAK
> > @@ -341,6 +346,9 @@ config PPC_BARRIER_NOSPEC
> >   config PPC_HAS_LBARX_LHARX
> >   	bool
> >  =20
> > +config PPC_HAS_LQARX
> > +	bool
> > +
> >   config EARLY_PRINTK
> >   	bool
> >   	default y
> > diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/=
asm/cmpxchg.h
> > index dbb50c06f0bf..b3164c3c0b81 100644
> > --- a/arch/powerpc/include/asm/cmpxchg.h
> > +++ b/arch/powerpc/include/asm/cmpxchg.h
> > @@ -6,6 +6,7 @@
> >   #include <linux/compiler.h>
> >   #include <asm/synch.h>
> >   #include <linux/bug.h>
> > +#include <linux/types.h>
> >  =20
> >   #ifdef __BIG_ENDIAN
> >   #define BITOFF_CAL(size, off)	((sizeof(u32) - size - off) * BITS_PER_=
BYTE)
> > @@ -617,6 +618,65 @@ __cmpxchg_u64_acquire(u64 *p, unsigned long old, u=
nsigned long new)
> >   }
> >   #endif
> >  =20
> > +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> > +union __u128_halves {
> > +	u128 full __mode(PTI);
> > +	struct {
> > +		u64 low, high;
> > +	};
> > +};
> > +
> > +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> > +static __always_inline u128					\
> > +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> > +{								\
> > +	union __u128_halves tmp, r, o =3D { .full =3D (old) };	\
> > +								\
> > +	__asm__ __volatile__ (					\
> > +	entry_mb						\
> > +"1:     lqarx   %[r],0,%[ptr]\n"				\
> > +"       xor     %L[t],%L[r],%[ol]\n"				\
> > +"       xor     %[t],%[r],%[oh]\n"				\
> > +"       or.     %[t],%[t],%L[t]\n"				\
> > +"       bne-    2f\n"						\
> > +"       mr      %L[t],%[n]\n"					\
> > +"       mr      %[t],%L[n]\n"					\
> > +"       stqcx.  %[t],0,%[ptr]\n"				\
> > +"       bne-    1b\n"						\
> > +	exit_mb							\
> > +"2:     mr      %[t],%[r]\n"					\
> > +"       mr      %[r],%L[r]\n"					\
> > +"       mr      %L[r],%[t]\n"					\
> > +	: [r] "=3D&r" (r.full),					\
> > +	  [t] "=3D&r" (tmp.full), "+m" (*p)			\
> > +	: [ptr] "r" (p),					\
> > +	  [ol] "r" (o.low), [oh] "r" (o.high),			\
> > +	  [n] "r" (new)						\
> > +	: "cc", "memory");					\ =20
>=20
> Why a memory clobber ? Is it to get a barrier ? Otherwise I see no=20
> direct hidden memory modification in the sequence.
>=20
> > +								\
> > +	return r.full;						\
> > +} =20
>=20
> You get much better code if you leave the last three 'mr' to the=20
> compiler, something like the following IIUC:
>=20
> diff --git a/arch/powerpc/include/asm/cmpxchg.h=20
> b/arch/powerpc/include/asm/cmpxchg.h
> index efd7261a4a53..1770d48a11b9 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h
> @@ -651,9 +651,7 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old,=20
> u128 new)	\
>   "       stqcx.  %[t],0,%[ptr]\n"				\
>   "       bne-    1b\n"						\
>   	exit_mb							\
> -"2:     mr      %[t],%[r]\n"					\
> -"       mr      %[r],%L[r]\n"					\
> -"       mr      %L[r],%[t]\n"					\
> +"2:\n"								\
>   	: [r] "=3D&r" (r.full),					\
>   	  [t] "=3D&r" (tmp.full), "+m" (*p)			\
>   	: [ptr] "r" (p),					\
> @@ -661,6 +659,10 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old,=20
> u128 new)	\
>   	  [n] "r" (new)						\
>   	: "cc", "memory");					\
>   								\
> +	tmp.low =3D r.low;					\
> +	r.low =3D r.high;						\
> +	r.high =3D tmp.low;					\
> +								\
>   	return r.full;						\

Or even just:
	return (u128)r.low << 64 | r.high;

I missed it earlier, but you don't need the instructions to
word-swap [n] (aka new) either.
Just get the compiler to allocate them the correct way around (aka swapped).

It does look as though your struct/union naming is wrong.
I think the first u64 is the low numbered register and the high 64 bits
(so doesn't really match a u128 for LE).
So you need to do o =3D { .low =3D old, .high =3D old >> 64 }

This is also a real function: u128 f(void *p, u128 old, u128 new).
It looks like that uses r3 for p, r4 for old.lo, r5 for old.hi and r6/r7 fo=
r new.
That doesn't help code generation, I think you need new.hi in an even numbe=
red
register.
Actually is using _PTI here even worth the effort at all.
Since it is a real function you know where the values start and which
registers can be used - so just use asm to define register numbers that
minimise the number of register-register moves and sort out an order
for the arguments that makes life easy.
It might mean you need a C wrapper that swaps things around.
Something like:
u128 _cmpxchg(u64 o_hi, u64 o_lo, u64 n_hi, u64 n_lo, u128 *p);
#define cmpxchg128(p, old, new) ({ \
	u128 _old =3D old, _new =3D new; \
	_cmpxchg(old >> 64, old, new >> 64, new, p);})

But maybe that isn't quite right.


David

>   }
>   #else
>=20
>=20
> > +
> > +__CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
> > +__CMPXCHG128(_local, ,)
> > +
> > +#undef __CMPXCHG128
> > +
> > +#define system_has_cmpxchg128() 1
> > +
> > +#define arch_cmpxchg128(ptr, o, n)				\
> > +({								\
> > +	BUILD_BUG_ON(sizeof(*(ptr)) !=3D 16);			\
> > +	__cmpxchg_u128((ptr), (o), (n));			\
> > +})
> > +
> > +#define arch_cmpxchg128_local(ptr, o, n)			\
> > +({								\
> > +	BUILD_BUG_ON(sizeof(*(ptr)) !=3D 16);			\
> > +	__cmpxchg_u128_local((ptr), (o), (n));			\
> > +})
> > +#endif
> > +
> >   static __always_inline unsigned long
> >   __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
> >   	  unsigned int size)
> > diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/plat=
forms/Kconfig.cputype
> > index f0adbf7ecb7f..a42fd4c64159 100644
> > --- a/arch/powerpc/platforms/Kconfig.cputype
> > +++ b/arch/powerpc/platforms/Kconfig.cputype
> > @@ -163,12 +163,14 @@ config POWER8_CPU
> >   	select ARCH_HAS_FAST_MULTIPLIER
> >   	select PPC_64S_HASH_MMU
> >   	select PPC_HAS_LBARX_LHARX
> > +	select PPC_HAS_LQARX
> >  =20
> >   config POWER9_CPU
> >   	bool "POWER9"
> >   	depends on PPC_BOOK3S_64
> >   	select ARCH_HAS_FAST_MULTIPLIER
> >   	select PPC_HAS_LBARX_LHARX
> > +	select PPC_HAS_LQARX
> >  =20
> >   config POWER10_CPU
> >   	bool "POWER10"
> > @@ -176,6 +178,7 @@ config POWER10_CPU
> >   	select ARCH_HAS_FAST_MULTIPLIER
> >   	select PPC_HAVE_PREFIXED_SUPPORT
> >   	select PPC_HAVE_PCREL_SUPPORT
> > +	select PPC_HAS_LQARX
> >  =20
> >   config E5500_CPU
> >   	bool "Freescale e5500" =20
>=20
>=20


