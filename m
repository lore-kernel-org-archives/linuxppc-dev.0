Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD24C606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 20:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TEb5sBB4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfCY13Lbfz3dwr;
	Wed, 02 Dec 2026 07:44:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::636" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796157845;
	cv=pass; b=lQ+iNdkVwMuszqE6f72zZFBgR3IHp5pu2x3CwcLYEUMVXk9W2bU1nD11MOcz4TOId/pK/5w/19JgXCC0IIgEZf+9JTOg9qNEJQLjRhCAFLCrCoSocj3Xd/cXCelxL15fX8TdczEmAA40pxu99XQi2hd5jneRao1UCTyOUI501f72/sXgiHK3aj7lsgaHDd06Ogo1mOo76ZNA4ZHj4lLdsWYFfhQFE8kkXqygTOvXSxLVoaYyfukPX0WZanMr8WEdz9o4LXCq9AcYQ2B04z6liazzBSCcR5056U6CFAiWtxICHnuBiFdv1JvPumw8eYFDymwNGR2yYr2uGrK/vMS7Eg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796157845; c=relaxed/relaxed;
	bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=YmaRbgOzHhgh4DeQv1yvwmp2ikgpN5aRF8M1n9GRb1kr4t93N8z/+E5QfTy8AQLeJPEgpMVFigmjX1bXDsgOMej4jXyidrHp7g4hKHx1MPFFwO6jQNrx3urrIdnpwqvs4rDT4RKsZsS4SfE50JA8HtRYgw9GBtLogiH//2CnZSIgivDGG+o9r+Z7eZvSttMrqMlzc3LEvPz8YMsZEsv5beBQaXz3Eyre+5qaCox6DAsXnjnOn7cCY4JdcHGiK/xqO1/bnDdkDoDq6Ks8fyKqRA79RWjX7vrhdQj2AluFKzKl6UGkodGBWzPuWCs55SHe3pRVmAfyMbFgEVIaeX03BA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TEb5sBB4; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com; envelope-from=shy828301@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TEb5sBB4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com; envelope-from=shy828301@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com [IPv6:2a00:1450:4864:20::636])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfCXz3PW3z3dvs
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 07:44:02 +1100 (AEDT)
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1877801166b.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 12:44:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796157837; cv=none;
        d=google.com; s=arc-20260327;
        b=qHkoU4350s3qhwqKrlr6d1AmAV0rkiVJRVAXNCt/TOoWitUJypnCN8NBgP1+50CV4R
         5OzK8OiOJSgLIPMeahf9dsdhGpfhBZEPr0kBSJ8ppgKuwHgA3wo2hQatemmXw0hd3yT0
         G8qIsy2N5wksqaAq2oRVXiOBtLTc1XC6YzER6DZY4PrGAuUS3DWzdGXKciCNjaGxChod
         1SUoIxPnkdVbLKO0IqW+IAjUBNwPari2amOwBzUcqx/AEgY3m/4yqSgYTT15MQTZaz3K
         UZTe9T2ZtGpZVqmfyXN+/McDagbqgbgivtL+C77geHq2l/dQ2ZGXz0weLDqwtvAqSh0F
         lwtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        fh=9L96V/uhGvRxyCE8Dpfx3mUaGou0XZpNRzj6nuh+yOo=;
        b=JxW6SRJm7EaGKaZjx/n2qm6hJaZlaRBC4rowlkDnHuT7DosFw0EUijZUrkD3XkdNov
         q9gEw06is0OQifl92EwVHTvImatIRmsk0WJH6mhdqB2rZgioifAQSculdtTT15HUe4I6
         CS1LRxshfg0vZFrJwO25cS/SXbGjPzUIukOpR1khPOzP5zuwWgg6ojWUySCX2efNibRb
         VIAWIyLKK0cKGvHwwfQwN9Ec+kQegWVcpKFfCJsK9h4DKrVeyUZwQDfwft2qXR9hru7h
         jQ9lUk/KroZr1iigOlyq5LljyrLfzJHc1E/uYfoTI2Ypp8rrKcme9nD0SsHIXpSlAS0B
         HrIQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157837; x=1796762637; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        b=TEb5sBB4MH1OPo/ETamut5zJdiyjSBCEZtJUUVB8uAyh+bDdsn8BeDi5r+G2yHoMe8
         1WzCHyThBx/ooKvxGDzd9+ot7Gwg3ynp4n8Gc3EBBAaPkGXNRKGH9IbRMiIeCJODYROj
         cYHS+4etzhnSNxUkumJZCb6iHPai99osr/NSOHvh8aXYVMMY0abENqSEwaALG3q9ULOV
         0f7kGs7P9RgBI3vaCEnXQ9wuGrNmmOgYGuksEk6kW+0NBPMZ2h65du8x+xlkOkRTLaYu
         GnuYobBX46lUAcRenpuCQHToMN76E1a3m6f+qkxw8QXnRxjt+pV4WUeisLCKfwquQEPU
         q8RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157837; x=1796762637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        b=lAGlROZt+sNsj1EFQmB7NedxKH5QjXvSSupfPXaU6no+wGkg6o5HiSE5NHFBbKOqch
         wMbHLbmOSrGXthNrGvXFx89UEbqknVR8Y507y/4jNwUGY0viuvD81WrL7IDyX2WzZFVk
         89A3INIyw9vzAyIFcfVfO+nPhensft0FTMbCoZLroOWVFrEYTV4VE2DTReRbPsaBJ5Vl
         3ZHqCrMYFbG5VK678AE+dUVG+DElaMIifCVoEMx6YYNqX3Dv8MpHgP0OVEI9sg7xrY53
         4f9YkDqb2arBPaS+OzHF1jAp7xIngsz29jeA1sdPiVuJT5PyIyE5eWaPFnI3Qq+nZv3O
         s5Uw==
X-Forwarded-Encrypted: i=1; AL+hErHZ1Cxxx3bOpGQaHCQqbtWc1GRX0DKRTmrdMMKOO+uKhMYCNdk8/GUkxtEKONzRCH//I525R+AjxdKza4Q=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z99G8uWiQtJitIpv/I9VYZBD+DJ0/95eLqo84ORG2Mu0Q2fBjSN
	lQ13I98PKh/avCNTf9p9/hxWSqyOlMQHE8kuBDORBsudlcOEs6fhqNoa9t0boimXa5CMFsvrcwg
	KdxgHCc3INzlz0d6kTb03ptuAj0L4hGs=
X-Gm-Gg: AZFdTZcI188p2NS0b98ulw+AtqufVOei7K41FvQQjNHZfTwlswyk6ShWVNjSPx4yOG3
	alh71yHRWbvvyMtTeHlQ+ZsY9lNw9Iqsr4mWLX++I2YTjpW/jw0gMEoZ/c7wJc2udbkyOAgTGga
	7mWXw2KmHkSdd184CFjWP/8fO0wXRJ1keT8wZ4ORspPFIjaMgWueLzmWzBHcoMNw8cs6S8k1UJq
	h7P7+nfK721fzFbC910QZACFcMQko/+2l4hx4EiGVWBBJ09Nlv0RWwuKLMeqxeme4ofez2EnkdA
	fcmHtT16WKzVbs+BrT7PBEcDhTFzlPNvoXT31O3/v3RiENxltG4yNsk6kHhuaR+4TboKUx8sjF1
	crdcyp2RLUSvTiBrDkjdW0bHOX/4POQ0F
X-Received: by 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id
 a640c23a62f3a-c513a8920damr2439665866b.31.1796157837046; Tue, 01 Dec 2026
 12:43:57 -0800 (PST)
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
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org> <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
From: Yang Shi <shy828301@gmail.com>
Date: Tue, 1 Dec 2026 12:43:44 -0800
X-Gm-Features: Aa3M54rvAtJCwguDo5WqltJPp70zbYB_NIvDhvBpVryQVkmYvCD0F2FPwgTnEgQ
Message-ID: <CAHbLzkqTxentkVauiGVb=dJza9rQU9vVdzAJz12=9MZMyQrFog@mail.gmail.com>
Subject: Re: [PATCH RFC v2 52/54] arm64: count the mappings of the linear map
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>, 
	Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 3:23=E2=80=AFAM Mike Rapoport (Microsoft)
<rppt@kernel.org> wrote:
>
> The core keeps a counter of the direct map entries at every page table
> level. A split moves an entry to the level below and counts a
> direct_map_level2_splits or direct_map_level3_splits event in /proc/vmsta=
t.
> The counters start from what the architecture mapped.
>
> arm64 never counts its linear map, so the core finds no large pages to ta=
ke
> a split from, and the split events stay at zero.
>
> Count the linear map when it is created at boot and on memory hotplug, an=
d
> when memory is removed. map_mem() maps the kernel alias and the KFENCE po=
ol
> before it maps all of memory over them, so only the entries that were emp=
ty
> count. The split of the linear map at boot, when not all CPUs support
> BBML3, bypasses the core, so count its splits as well.
>
> Report the counters in /proc/meminfo.

Hi Mike,

I had been working on this a couple of months ago. Please refer to
this patch: https://lore.kernel.org/linux-arm-kernel/20260609214205.1260279=
-1-yang@os.amperecomputing.com/

There are three tricky things for ARM64 if I remember correctly (my
memory is a little vague):
1. ARM64 supports CONT_PTE/CONT_PMD, we do prefer show the counters
for them too.
2. Memory hotunplug. The current memory hotunplug code doesn't handle
CONT_PTE/CONT_PMD because it is unnecessary if we don't need to count
the direct mapping entries.
3. Locking. IIRC, x86 protects the counters update with pgd_lock.
IIUC, ARM64 should need such a lock too.

Anyway I don't think I'm going to have time to work on this. So please
feel free to take the patch.

Thanks,
Yang

>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
>  arch/arm64/mm/mmu.c      | 28 ++++++++++++++++++++++++++++
>  arch/arm64/mm/pageattr.c | 13 +++++++++++++
>  2 files changed, 41 insertions(+)
>
> diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
> index 40c5ac95f574..c415b81fb6f3 100644
> --- a/arch/arm64/mm/mmu.c
> +++ b/arch/arm64/mm/mmu.c
> @@ -160,9 +160,19 @@ static void init_clear_pgtable(void *table)
>         dsb(ishst);
>  }
>
> +static void linear_map_count(unsigned long addr, enum pgtable_level leve=
l,
> +                            long nr)
> +{
> +       if (__is_lm_address(addr))
> +               direct_map_count_update(level, nr);
> +}
> +
>  static void init_pte(pte_t *ptep, unsigned long addr, unsigned long end,
>                      phys_addr_t phys, pgprot_t prot)
>  {
> +       unsigned long start =3D addr;
> +       long nr =3D 0;
> +
>         do {
>                 pte_t old_pte =3D __ptep_get(ptep);
>
> @@ -179,8 +189,12 @@ static void init_pte(pte_t *ptep, unsigned long addr=
, unsigned long end,
>                 BUG_ON(!pgattr_change_is_safe(pte_val(old_pte),
>                                               pte_val(__ptep_get(ptep))))=
;
>
> +               if (pte_none(old_pte))
> +                       nr++;
>                 phys +=3D PAGE_SIZE;
>         } while (ptep++, addr +=3D PAGE_SIZE, addr !=3D end);
> +
> +       linear_map_count(start, PGTABLE_LEVEL_PTE, nr);
>  }
>
>  static bool pte_range_has_valid_noncont(pte_t *ptep)
> @@ -274,6 +288,9 @@ static int init_pmd(pmd_t *pmdp, unsigned long addr, =
unsigned long end,
>                          */
>                         BUG_ON(!pgattr_change_is_safe(pmd_val(old_pmd),
>                                                       READ_ONCE(pmd_val(*=
pmdp))));
> +
> +                       if (pmd_none(old_pmd))
> +                               linear_map_count(addr, PGTABLE_LEVEL_PMD,=
 1);
>                 } else {
>                         int ret;
>
> @@ -410,6 +427,9 @@ static int alloc_init_pud(p4d_t *p4dp, unsigned long =
addr, unsigned long end,
>                          */
>                         BUG_ON(!pgattr_change_is_safe(pud_val(old_pud),
>                                                       READ_ONCE(pud_val(*=
pudp))));
> +
> +                       if (pud_none(old_pud))
> +                               linear_map_count(addr, PGTABLE_LEVEL_PUD,=
 1);
>                 } else {
>                         ret =3D alloc_init_cont_pmd(pudp, addr, next, phy=
s, prot,
>                                                   pgtable_alloc, flags);
> @@ -750,6 +770,7 @@ static int split_to_ptes_pud_entry(pud_t *pudp, unsig=
ned long addr,
>                 return -ENOMEM;
>
>         split_pud(pudp, pud, pmdp, false);
> +       direct_map_count_split(PGTABLE_LEVEL_PUD);
>
>         return 0;
>  }
> @@ -771,6 +792,7 @@ static int split_to_ptes_pmd_entry(pmd_t *pmdp, unsig=
ned long addr,
>         if (pmd_cont(pmd))
>                 split_contpmd(pmdp);
>         split_pmd(pmdp, pmd, ptep, false);
> +       direct_map_count_split(PGTABLE_LEVEL_PMD);
>
>         /*
>          * We have split the pmd directly to ptes so there is no need to
> @@ -1424,6 +1446,8 @@ static void unmap_hotplug_pte_range(pmd_t *pmdp, un=
signed long addr,
>                         flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
>                         free_hotplug_page_range(pte_page(pte),
>                                                 PAGE_SIZE, altmap);
> +               } else {
> +                       direct_map_count_update(PGTABLE_LEVEL_PTE, -1);
>                 }
>                 /* unmap_hotplug_range() flushes TLB for !free_mapped */
>         } while (addr +=3D PAGE_SIZE, addr < end);
> @@ -1458,6 +1482,8 @@ static void unmap_hotplug_pmd_range(pud_t *pudp, un=
signed long addr,
>                                 flush_tlb_kernel_range(addr, addr + PAGE_=
SIZE);
>                                 free_hotplug_page_range(pmd_page(pmd),
>                                                         PMD_SIZE, altmap)=
;
> +                       } else {
> +                               direct_map_count_update(PGTABLE_LEVEL_PMD=
, -1);
>                         }
>                         /* unmap_hotplug_range() flushes TLB for !free_ma=
pped */
>                         continue;
> @@ -1489,6 +1515,8 @@ static void unmap_hotplug_pud_range(p4d_t *p4dp, un=
signed long addr,
>                                 flush_tlb_kernel_range(addr, addr + PAGE_=
SIZE);
>                                 free_hotplug_page_range(pud_page(pud),
>                                                         PUD_SIZE, altmap)=
;
> +                       } else {
> +                               direct_map_count_update(PGTABLE_LEVEL_PUD=
, -1);
>                         }
>                         /* unmap_hotplug_range() flushes TLB for !free_ma=
pped */
>                         continue;
> diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
> index a2f5266b77b2..5e6782ef4b6c 100644
> --- a/arch/arm64/mm/pageattr.c
> +++ b/arch/arm64/mm/pageattr.c
> @@ -9,6 +9,7 @@
>  #include <linux/sched.h>
>  #include <linux/vmalloc.h>
>  #include <linux/pageattr.h>
> +#include <linux/proc_fs.h>
>
>  #include <asm/cacheflush.h>
>  #include <asm/pgtable-prot.h>
> @@ -16,6 +17,18 @@
>  #include <asm/tlbflush.h>
>  #include <asm/kfence.h>
>
> +#ifdef CONFIG_PROC_FS
> +void arch_report_meminfo(struct seq_file *m)
> +{
> +       unsigned long levels =3D BIT(PGTABLE_LEVEL_PTE) | BIT(PGTABLE_LEV=
EL_PMD);
> +
> +       if (pud_sect_supported())
> +               levels |=3D BIT(PGTABLE_LEVEL_PUD);
> +
> +       cpa_report_meminfo(m, levels);
> +}
> +#endif
> +
>  void arch_cpa_decode_leaf(struct cpa_leaf *leaf)
>  {
>         enum pgtable_level level =3D leaf->level;
>
> --
> 2.53.0
>
>

