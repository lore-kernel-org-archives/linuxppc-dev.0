Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51439606A680
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 17:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSK5adSz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdWwK1Zt5z2xyh;
	Tue, 01 Dec 2026 04:58:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796061505;
	cv=none; b=cXyBjZnJref1Bze5a5PofZUUE+DsCbg+X3kCG0e+F9o2P69Rv0qV64QQhX9tTkbVgT5+xnPjS3FezOFL2p7wGDYehkyuCNVhTwHmGXoqJaOSrtEcwJLNVffUFz09sJ3o8BLX2S0xBDdb4BUEe7a5UYHUBNn7v9Ewu/Tek8i55SKYD3J7pQrEkyKQz6LOhmPFHW/k6gTxzZscrnYQ2amvTZ9+G+ZrVKtrgGMPOzwxa4yGrLppbB7XOFkCP1gqyAj+BCXj9gOM6Kr2I9N9DeWdWX2fS6FNeMAwkIn1OudyCn1bkEOK8F88pItGlgIarDJhMymDkXuDYh2Pi+j3JffIyw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796061505; c=relaxed/relaxed;
	bh=SutIdhMJ6LWmZlLrsLpRnOgZQErK3NS9u6EWac18GSU=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=jLb3DwFr7y6ZPPaJDZU+9DJfEVV0HmpbcsJC+rXv68dWsrFvFiR7cGI/qKalIWMTf1x2n/sjdSFsvQUH3N5fyRDltJPZMmJhYJS0l2I56JOkI2o8MYP+2hSQsbEiJ8YgsSNcBDosUGS/kyjljioiaPV3gbJK08tTceeKClg0NZIafA/ZGydIfl968QNxs6Um5G0OQhdpK8aEy6ch7t+CXPyL3wOoqHcEhkJpXeek8IAjLfV2tglhukkTK5IFau7CVWrjD1ANjMgDZ6CtADaIWxA27KzH8KlDxcPhTgn2ZVCmh9uueMgKE2RZMlznGH7DTrouKgrcKHM0okXqQ5PTaw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSK5adSz; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSK5adSz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdWwH6ThRz2xL5
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 04:58:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 635574325B;
	Mon, 30 Nov 2026 17:58:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B1C1F000C1;
	Mon, 30 Nov 2026 17:58:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061500;
	bh=SutIdhMJ6LWmZlLrsLpRnOgZQErK3NS9u6EWac18GSU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GSK5adSzFiU1ocuzs8DGICXFDs4QjkTnVPQ/1K9j7zs/0vjPT4vPHyxjECoeTa5NB
	 G4rRI4gQ6P+C3PCBQpLY66ZpSMiFmA0dNw64rAVK8MiYSNFR0Mo/dssiVKvXU2WoZx
	 3cwEKNvQYMvODex37gAKbF/axpKd+qxNhgmN4Xba2n8T+gVGyX5xGhY0Jo+4TsQmQp
	 ef7LGgmG1myzLGUhlN4WKEfkfrl4MX+jZ9kez1VVIg4a5OrkK/kjYQzL8sjdassYgz
	 XgovE/zrXQOBiBtn/ZUkYi1Tb8B3qtnJgufyOrBEYlGtLQ++2aGI8vhPYLbobBii1S
	 oKl4qB9BdxjzQ==
Message-ID: <82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
Date: Mon, 30 Nov 2026 18:58:11 +0100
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
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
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
 Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson <andreas@gaisler.com>,
 Usama Arif <usama.arif@linux.dev>, Kevin Brodsky <kevin.brodsky@arm.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
 <20261125174035.1412724-2-nysal@linux.ibm.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261125174035.1412724-2-nysal@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 25/11/2026 à 18:40, Nysal Jan K.A. a écrit :
> Implement arch_cmpxchg128() and arch_cmpxchg128_local() for 64-bit
> little-endian PowerPC (POWER8 and later) using the lqarx and stqcx.
> instructions.
> 
> This enables HAVE_CMPXCHG_DOUBLE, which allows SLUB to use the lockless
> __update_freelist_fast() path and provides kmalloc_nolock() required by
> BPF task-local storage and arena allocations.
> Select HAVE_ALIGNED_STRUCT_PAGE to ensure 16-byte alignment for struct
> page as required by quadword load/store instructions.
> 
> The lqarx and stqcx. instructions require a consecutive even/odd
> register pair, with the most significant 64 bits in the even register
> and the least significant 64 bits in the odd register. Leverage GCC's
> PTI mode variable attribute to allow the compiler to allocate suitable
> register pairs. On little-endian, the halves are swapped to match the
> memory layout.
> 
> Link: https://github.com/linuxppc/issues/issues/463
> Link: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895
> Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
> ---
>   arch/powerpc/Kconfig                   |  8 ++++
>   arch/powerpc/include/asm/cmpxchg.h     | 60 ++++++++++++++++++++++++++
>   arch/powerpc/platforms/Kconfig.cputype |  3 ++
>   3 files changed, 71 insertions(+)
> 
> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index c3b6cd655606..79cda056dfc4 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -15,6 +15,9 @@ config CC_HAS_PCREL
>   	# do pcrel yet.
>   	def_bool PPC64 && CC_IS_GCC && $(cc-option, -mcpu=power10 -mpcrel)
>   
> +config CC_HAS_PTI_MODE_VAR_ATTR
> +	def_bool $(success,echo 'void foo(void) { unsigned __int128 u128 __attribute__((__mode__(PTI))); }' | $(CC) -x c - -c -o /dev/null)
> +
>   config 32BIT
>   	bool
>   	default y if PPC32
> @@ -214,6 +217,7 @@ config PPC
>   	select GENERIC_PCI_IOMAP		if PCI
>   	select GENERIC_SMP_IDLE_THREAD
>   	select HAS_IOPORT			if PCI
> +	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
>   	select HAVE_ARCH_AUDITSYSCALL
>   	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
>   	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
> @@ -234,6 +238,7 @@ config PPC
>   	select HAVE_ARCH_SECCOMP_FILTER
>   	select HAVE_ARCH_TRACEHOOK
>   	select HAVE_ASM_MODVERSIONS
> +	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
>   	select HAVE_CONTEXT_TRACKING_USER
>   	select HAVE_C_RECORDMCOUNT
>   	select HAVE_DEBUG_KMEMLEAK
> @@ -341,6 +346,9 @@ config PPC_BARRIER_NOSPEC
>   config PPC_HAS_LBARX_LHARX
>   	bool
>   
> +config PPC_HAS_LQARX
> +	bool
> +
>   config EARLY_PRINTK
>   	bool
>   	default y
> diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/asm/cmpxchg.h
> index dbb50c06f0bf..b3164c3c0b81 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h
> @@ -6,6 +6,7 @@
>   #include <linux/compiler.h>
>   #include <asm/synch.h>
>   #include <linux/bug.h>
> +#include <linux/types.h>
>   
>   #ifdef __BIG_ENDIAN
>   #define BITOFF_CAL(size, off)	((sizeof(u32) - size - off) * BITS_PER_BYTE)
> @@ -617,6 +618,65 @@ __cmpxchg_u64_acquire(u64 *p, unsigned long old, unsigned long new)
>   }
>   #endif
>   
> +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> +union __u128_halves {
> +	u128 full __mode(PTI);
> +	struct {
> +		u64 low, high;
> +	};
> +};
> +
> +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> +static __always_inline u128					\
> +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> +{								\
> +	union __u128_halves tmp, r, o = { .full = (old) };	\
> +								\
> +	__asm__ __volatile__ (					\
> +	entry_mb						\
> +"1:     lqarx   %[r],0,%[ptr]\n"				\
> +"       xor     %L[t],%L[r],%[ol]\n"				\
> +"       xor     %[t],%[r],%[oh]\n"				\
> +"       or.     %[t],%[t],%L[t]\n"				\
> +"       bne-    2f\n"						\
> +"       mr      %L[t],%[n]\n"					\
> +"       mr      %[t],%L[n]\n"					\
> +"       stqcx.  %[t],0,%[ptr]\n"				\
> +"       bne-    1b\n"						\
> +	exit_mb							\
> +"2:     mr      %[t],%[r]\n"					\
> +"       mr      %[r],%L[r]\n"					\
> +"       mr      %L[r],%[t]\n"					\
> +	: [r] "=&r" (r.full),					\
> +	  [t] "=&r" (tmp.full), "+m" (*p)			\
> +	: [ptr] "r" (p),					\
> +	  [ol] "r" (o.low), [oh] "r" (o.high),			\
> +	  [n] "r" (new)						\
> +	: "cc", "memory");					\

Why a memory clobber ? Is it to get a barrier ? Otherwise I see no 
direct hidden memory modification in the sequence.

> +								\
> +	return r.full;						\
> +}

You get much better code if you leave the last three 'mr' to the 
compiler, something like the following IIUC:

diff --git a/arch/powerpc/include/asm/cmpxchg.h 
b/arch/powerpc/include/asm/cmpxchg.h
index efd7261a4a53..1770d48a11b9 100644
--- a/arch/powerpc/include/asm/cmpxchg.h
+++ b/arch/powerpc/include/asm/cmpxchg.h
@@ -651,9 +651,7 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old, 
u128 new)	\
  "       stqcx.  %[t],0,%[ptr]\n"				\
  "       bne-    1b\n"						\
  	exit_mb							\
-"2:     mr      %[t],%[r]\n"					\
-"       mr      %[r],%L[r]\n"					\
-"       mr      %L[r],%[t]\n"					\
+"2:\n"								\
  	: [r] "=&r" (r.full),					\
  	  [t] "=&r" (tmp.full), "+m" (*p)			\
  	: [ptr] "r" (p),					\
@@ -661,6 +659,10 @@ __cmpxchg_u128##name(volatile u128 *p, u128 old, 
u128 new)	\
  	  [n] "r" (new)						\
  	: "cc", "memory");					\
  								\
+	tmp.low = r.low;					\
+	r.low = r.high;						\
+	r.high = tmp.low;					\
+								\
  	return r.full;						\
  }
  #else


> +
> +__CMPXCHG128(, PPC_ATOMIC_ENTRY_BARRIER, PPC_ATOMIC_EXIT_BARRIER)
> +__CMPXCHG128(_local, ,)
> +
> +#undef __CMPXCHG128
> +
> +#define system_has_cmpxchg128() 1
> +
> +#define arch_cmpxchg128(ptr, o, n)				\
> +({								\
> +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> +	__cmpxchg_u128((ptr), (o), (n));			\
> +})
> +
> +#define arch_cmpxchg128_local(ptr, o, n)			\
> +({								\
> +	BUILD_BUG_ON(sizeof(*(ptr)) != 16);			\
> +	__cmpxchg_u128_local((ptr), (o), (n));			\
> +})
> +#endif
> +
>   static __always_inline unsigned long
>   __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
>   	  unsigned int size)
> diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
> index f0adbf7ecb7f..a42fd4c64159 100644
> --- a/arch/powerpc/platforms/Kconfig.cputype
> +++ b/arch/powerpc/platforms/Kconfig.cputype
> @@ -163,12 +163,14 @@ config POWER8_CPU
>   	select ARCH_HAS_FAST_MULTIPLIER
>   	select PPC_64S_HASH_MMU
>   	select PPC_HAS_LBARX_LHARX
> +	select PPC_HAS_LQARX
>   
>   config POWER9_CPU
>   	bool "POWER9"
>   	depends on PPC_BOOK3S_64
>   	select ARCH_HAS_FAST_MULTIPLIER
>   	select PPC_HAS_LBARX_LHARX
> +	select PPC_HAS_LQARX
>   
>   config POWER10_CPU
>   	bool "POWER10"
> @@ -176,6 +178,7 @@ config POWER10_CPU
>   	select ARCH_HAS_FAST_MULTIPLIER
>   	select PPC_HAVE_PREFIXED_SUPPORT
>   	select PPC_HAVE_PCREL_SUPPORT
> +	select PPC_HAS_LQARX
>   
>   config E5500_CPU
>   	bool "Freescale e5500"


