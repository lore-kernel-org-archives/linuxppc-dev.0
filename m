Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0DF606A320
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9oOHU+3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq9C66SGxz3cdM;
	Wed, 16 Dec 2026 21:29:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::335"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797416978;
	cv=none; b=H5ZkY80TrI7ShDC+F1vQwxoiSug8V+uZFEtrPL3VRlKCxn117k56DVaMFAy9y02SYyMTIX5AI02hXAs+Fw24TGOvm+/RRyg0u5bC5Mg6HSqh987QR8DAszuMgk3oSJc2ABK8bSjijmRiq+Ob7HH9b0VGC3jXYyOO3q+HXD4qZRA1dUKJJPuZc/3SF5cc2FWm64r5CUm5749F4BDI5EstZRKRh8DJtVHxHai+26ezOTbFPxgMe/8OWBiA4oNNmkZKJdXLhdiaSoy+tVVwjYGplbw3FBsBfqSSuvetqOvo57g6MeFW9TydPob+Md49YGLCE00heOshzgIX3xcPzH8Jfw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797416978; c=relaxed/relaxed;
	bh=QdJBmY1lkt6A2vZrDvagn4J74nUttZQ11MplYlWf56w=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=YzpKqiJ0hpGj0zqHEe/mM8V4IPtXnpZr/z9yu7DuzV9DJlYjqHWR+eQbdSGTEaO0fZQ4CjlNp+oEEj7QGCCVRmNmdMwhc6qsIPk64XPZbj+N/p4IC7NH0bVKuX+AIH2ABhi3/tu6rYQ4C+FvI3XSQ/iRrbp3Ru3nNQGfOQ4apM9CnO3F3akDMQtIQxOD98pZdQdrvXfD1fwahWvlr4O0ghBCd6l1sL+5yBpNwPoREXF+ruOZnZuFVIdcGXh0qlfzfLuJGGyF79nSGzmCt9Jc/lyogqHoD76QhJszGpjzKqk+Bf7YdI9wJwWrXSMSI+AMaZxRxhijiG7KuD+Z+p7lkg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9oOHU+3; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9oOHU+3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com [IPv6:2a00:1450:4864:20::335])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq9C46wDLz3cdB
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 21:29:36 +1100 (AEDT)
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so10492895e9.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 02:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416968; x=1798021768; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QdJBmY1lkt6A2vZrDvagn4J74nUttZQ11MplYlWf56w=;
        b=S9oOHU+3DF9ZqsmVeQ6DyA6lgPQxWlAtMDGU6zT3vfaByqxQRyTsHcDasTYqM2zVNY
         vmHIpaUZSnKEGcZmCjbakkpEH/D5itT57kjQuubf0J8W43n6hmE11oISCmdlNVjhkmya
         Eslp2b5gGTIVeblMVDNSw0MUS9efyDAxRaVl43ZlaxhwJFw6THFeJlDNRlbMehHsaHVr
         p7bcWpJZlFe833o2UVQrMJ+sHygFAPrd2ydFWHjr8jhjxIJbXunMKwad2ogkvsaPuZav
         CftV7YxDTJ0nS8G7W+RqW+rVo9MkdTIPEdCovk6qREZka9Gl+SLmD8ODq0M1jSG7kHZv
         MNig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416968; x=1798021768;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QdJBmY1lkt6A2vZrDvagn4J74nUttZQ11MplYlWf56w=;
        b=FOSZHCdOr3JzuZi/Mek06tql18lX1+ALDa7s94MppUd1M7Rlpp0MRNT4toVEkq/2M4
         4EDF9YlkkjBiMncCOGNoARqfIYf6X3p6XDoRceljC0QvC+AoJbb7jsv3AEH7o51tNRv7
         YmauymLG1j/V1cxM0lGb72vwIsIgzi54o6GlLl130fwa+PICVCZ8yQdMVQ2s2F/UAzly
         hJatZ4i5i4GjNewwUVzP3DgGaBEgpRvbpz4K6kQF2sdX3IGsAi/L5lJzlDHWq3PfvPIp
         H7vMH4AMti3gnXYzE2J5a+d+Ii1cO2PABNE3l1KkyGTJZcQauj4POQBEG5sgp+KL7SCM
         psBw==
X-Gm-Message-State: AB4q+uHbR+MZx2Dge1Iso2lfsbcnn/plSPGSfVePnps7pvffXEjnzlHq
	TYZZSdQ5yGoQgtVPGZ+Uv4td9vsc83Wz31VxNETpxHpQnw91hgyXLRBk
X-Gm-Gg: AZFdTZf++vWIheGMi7RCWOn8EK4GX7uQcx18OlpMGhjz07Nes47wZjyMf5Y29Kaxe8G
	GSNPHfn8rKR5X3/kQ5aMtNZHtLQafqBRqeAzTiVv5udqOoMulOlPIfri5B7mQsnT/3fwdurFgHx
	OT+7Lva0Ey2/GHAXMJkOsGfLQcyx6qRahUFemMTCt0znYDFdCK/byo48MR9DJeKgPKaPoiA6FBu
	kzOGv5q30r/ACvCzM2P3YmoQjXC0XFPP8CSywVUtnQ69w6KUhAeViIB2PNbQJRU9Xg5nMggo3tQ
	eWOXoNm851ZGBFCABCwGYeUgsc7pEtBcpYneYE2m1JDf+g6gCxm10h2w1S48Ywl13FT4AgRhIl2
	67at8q6K1r19oSdmyiDfWNecHhSuH8384eOg7JWw6nutqTemmy5XV+hCkYQbmH8Mi9vWdLbsk1/
	fBVQk3EYtLxunXTA4nxC75H8J4Mm6mihtvViZLU5BrLOrip7aEdZcqO2kbEbWrPCU/udRsj427D
	D+RX4KvgdDv6UWPzzxB5i0cxgEJ5qgBU2glHzzc7R9ly0939JKP+/+9rytVNWW87wFLn36vb1Vb
	A42owjiJX+g1MPkcz07HcHJD4V8oCsHFpip9Xxi7woV+11J4JDqqIfMvhSBkHAGZ94Izd1GVlZy
	eg1l1rd8jaiZRSceC3IdsSe/GWtGYgLT8
X-Received: by 2002:a05:600c:6384:b0:4bd:910d:f003 with SMTP id 5b1f17b1804b1-4bd936bdf7cmr33930145e9.5.1797416967815;
        Wed, 16 Dec 2026 02:29:27 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm144981775e9.11.2026.12.16.02.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:29:27 -0800 (PST)
Date: Wed, 16 Dec 2026 10:29:26 +0000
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
Message-ID: <20261216102926.7ba25896@pumpkin>
In-Reply-To: <20261210134202.1595683-2-nysal@linux.ibm.com>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
	<20261210134202.1595683-2-nysal@linux.ibm.com>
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 19:11:47 +0530
"Nysal Jan K.A." <nysal@linux.ibm.com> wrote:

> Implement arch_cmpxchg128() and arch_cmpxchg128_local() for 64-bit
> little-endian PowerPC (POWER8 and later) using the lqarx and stqcx.
> instructions.
> 
> This enables HAVE_CMPXCHG_DOUBLE, which allows SLUB to use the lockless
> __update_freelist_fast() path and provides kmalloc_nolock() required by
> BPF task-local storage and arena allocations.
> 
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
> Link: https://github.com/llvm/llvm-project/issues/246292
> Signed-off-by: Nysal Jan K.A. <nysal@linux.ibm.com>
> ---
>  arch/powerpc/Kconfig                   | 11 ++++
>  arch/powerpc/include/asm/cmpxchg.h     | 78 ++++++++++++++++++++++++++
>  arch/powerpc/platforms/Kconfig.cputype |  4 ++
>  3 files changed, 93 insertions(+)
> 
> diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
> index c3b6cd655606..fc6350c733d2 100644
> --- a/arch/powerpc/Kconfig
> +++ b/arch/powerpc/Kconfig
> @@ -15,6 +15,12 @@ config CC_HAS_PCREL
>  	# do pcrel yet.
>  	def_bool PPC64 && CC_IS_GCC && $(cc-option, -mcpu=power10 -mpcrel)
>  
> +config CC_HAS_PTI_MODE_VAR_ATTR
> +	def_bool $(success,echo 'void foo(void) { unsigned __int128 u128 __attribute__((__mode__(PTI))); }' | $(CC) $(CLANG_FLAGS) -x c - -c -o /dev/null)
> +	# gcc: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895 - first fixed in
> +	# 17.0.0, backported in 16.2.0, 15.4.0, and 14.5.0
> +	# clang: not supported - https://github.com/llvm/llvm-project/issues/246292
> +
>  config 32BIT
>  	bool
>  	default y if PPC32
> @@ -214,6 +220,7 @@ config PPC
>  	select GENERIC_PCI_IOMAP		if PCI
>  	select GENERIC_SMP_IDLE_THREAD
>  	select HAS_IOPORT			if PCI
> +	select HAVE_ALIGNED_STRUCT_PAGE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
>  	select HAVE_ARCH_AUDITSYSCALL
>  	select HAVE_ARCH_HUGE_VMALLOC		if HAVE_ARCH_HUGE_VMAP
>  	select HAVE_ARCH_HUGE_VMAP		if PPC_RADIX_MMU || PPC_8xx
> @@ -234,6 +241,7 @@ config PPC
>  	select HAVE_ARCH_SECCOMP_FILTER
>  	select HAVE_ARCH_TRACEHOOK
>  	select HAVE_ASM_MODVERSIONS
> +	select HAVE_CMPXCHG_DOUBLE		if PPC_HAS_LQARX && CPU_LITTLE_ENDIAN && CC_HAS_PTI_MODE_VAR_ATTR
>  	select HAVE_CONTEXT_TRACKING_USER
>  	select HAVE_C_RECORDMCOUNT
>  	select HAVE_DEBUG_KMEMLEAK
> @@ -341,6 +349,9 @@ config PPC_BARRIER_NOSPEC
>  config PPC_HAS_LBARX_LHARX
>  	bool
>  
> +config PPC_HAS_LQARX
> +	bool
> +
>  config EARLY_PRINTK
>  	bool
>  	default y
> diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/asm/cmpxchg.h
> index dbb50c06f0bf..f57478ccdfff 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h
> @@ -6,6 +6,7 @@
>  #include <linux/compiler.h>
>  #include <asm/synch.h>
>  #include <linux/bug.h>
> +#include <linux/types.h>
>  
>  #ifdef __BIG_ENDIAN
>  #define BITOFF_CAL(size, off)	((sizeof(u32) - size - off) * BITS_PER_BYTE)
> @@ -617,6 +618,83 @@ __cmpxchg_u64_acquire(u64 *p, unsigned long old, unsigned long new)
>  }
>  #endif
>  
> +#ifdef CONFIG_HAVE_CMPXCHG_DOUBLE
> +
> +union __u128_halves {
> +	u128 full;
> +	struct {
> +		u64 low, high;
> +	};
> +};
> +
> +#define __CMPXCHG128(name, entry_mb, exit_mb)			\
> +static __always_inline u128					\
> +__cmpxchg_u128##name(volatile u128 *p, u128 old, u128 new)	\
> +{								\
> +	/*							\
> +	 * lqarx/stqcx. require a consecutive even/odd register \
> +	 * pair for the operand, where the most and least	\
> +	 * significant 64-bits are in the even and odd		\
> +	 * registers respectively (Big-endian register layout). \
> +	 * PTI mode attribute gets us a register pair that	\
> +	 * meets these conditions. The field names in the below	\
> +	 * union refer to the register pair view, not memory	\
> +	 * order.						\
> +	 */							\
> +	union {							\
> +		u128 full __mode(PTI);				\
> +		struct {					\
> +			u64 high, low;				\
> +		};						\
> +	} tmp, ret;						\
> +								\
> +	__asm__ __volatile__ (					\
> +	entry_mb						\
> +"1:     lqarx   %[ret],0,%[ptr]\n"				\
> +"       xor     %L[tmp],%L[ret],%[old]\n"			\
> +"       xor     %[tmp],%[ret],%L[old]\n"			\
> +"       or.     %[tmp],%[tmp],%L[tmp]\n"			\
> +"       bne-    2f\n"						\
> +"       mr      %L[tmp],%[new]\n"				\
> +"       mr      %[tmp],%L[new]\n"				\
> +"       stqcx.  %[tmp],0,%[ptr]\n"				\
> +"       bne-    1b\n"						\
> +	exit_mb							\
> +"2:\n"								\
> +	: [ret] "=&r" (ret.full),                               \
> +	  [tmp] "=&r" (tmp.full), "+m" (*p)                     \

What is the "+m" (*p) expected to achieve?
If it did what you thought it meant is would need to be "=m"
otherwise the compiler might discard a write to *p before statement.
However I've seen gcc spill the value of a parameter to stack
for an "m" input parameter. If it did that for an output parameter
it would copy the uninitialised stack back over *p.
(I failed to get it to spill an output parameter.)

In any case the "memory" clobber ensures everything is fine
and is unlikely to generate extra register spills.

David

> +	: [ptr] "r" (p),					\
> +	  [old] "r" (old),					\
> +	  [new] "r" (new)					\
> +	: "cc", "memory");					\
> +								\
> +	union __u128_halves retval = {				\
> +		.low  = ret.low,				\
> +		.high = ret.high				\
> +	};							\
> +	return retval.full;					\
> +}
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
>  static __always_inline unsigned long
>  __cmpxchg(volatile void *ptr, unsigned long old, unsigned long new,
>  	  unsigned int size)
> diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
> index f0adbf7ecb7f..f9b5e22dba36 100644
> --- a/arch/powerpc/platforms/Kconfig.cputype
> +++ b/arch/powerpc/platforms/Kconfig.cputype
> @@ -129,6 +129,7 @@ config POWERPC64_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER if CPU_LITTLE_ENDIAN
>  	select PPC_64S_HASH_MMU
>  	select PPC_HAS_LBARX_LHARX if CPU_LITTLE_ENDIAN
> +	select PPC_HAS_LQARX if CPU_LITTLE_ENDIAN
>  
>  config POWERPC_CPU
>  	bool "Generic 32 bits powerpc"
> @@ -163,12 +164,14 @@ config POWER8_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_64S_HASH_MMU
>  	select PPC_HAS_LBARX_LHARX
> +	select PPC_HAS_LQARX
>  
>  config POWER9_CPU
>  	bool "POWER9"
>  	depends on PPC_BOOK3S_64
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_HAS_LBARX_LHARX
> +	select PPC_HAS_LQARX
>  
>  config POWER10_CPU
>  	bool "POWER10"
> @@ -176,6 +179,7 @@ config POWER10_CPU
>  	select ARCH_HAS_FAST_MULTIPLIER
>  	select PPC_HAVE_PREFIXED_SUPPORT
>  	select PPC_HAVE_PCREL_SUPPORT
> +	select PPC_HAS_LQARX
>  
>  config E5500_CPU
>  	bool "Freescale e5500"


