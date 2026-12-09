Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E48606A687
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pH1OL2LO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl34p38p5z2ySb;
	Thu, 10 Dec 2026 04:39:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::52f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796837994;
	cv=none; b=NAZORTe+bNyF100Krb9qYKRXbepZwQZu3eb51EPOmRfF3y4bKwf/pB968Q44j/Re2teobPw2aHgyddA+zDAXTlc13TzleuHqQ9RiyaF0pyGL7FycZ2U2qrVP3D4+NLH+Y85ZwXF/GGf4F8z2mKe9hDU1FtKYZRDpCV1HEDFZZ79D3kpdEMhAYlrdXJWL4Pq9IgUPRLvYciI5J35oKbOWS07JGQaOw8ZbXlNhh9pxa4GkuT/IprVVNQXAva8mNqu9VTbeXlbGQApMnNXeKzPe9CVmyxtHECzuKcpw2cmbrL3A4B8CThsuPGwOxe77wT0HjG2bzzdD3oHSvQv5D9V5Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796837994; c=relaxed/relaxed;
	bh=ae0uwivZ15WaiCeF9CiWACjDbP9j75qX3+rG2/rsoLc=;
	h=From:Date:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=WpGSp/zvxjm/X4vve9IHnB8gJ6c/4y5PoF2cy3608JJPHTuqtVtzqoJ/sqWzLLenAcK1AJBYAIenbiE9grIEOCKE1jKhbfE5igSQXL035p/A4OrtZwkF+CsXw5BRZYtNLiXOi0mpXl5W6dyey2Uz3NVo6Tq7bHOMkOfjBuKx35cUNwpEQ9eMOd/u1eSIv09/NPfFbWJZzV99l/C6MGLmS9EfaEbUAWvwQmecuChzId6ZmlogeFQ998Ko2V2d8ViScB+V33b6QJVv583cYnqu8+VUzBrZKeAoruKwAo1lvsTTqEAkIJOMopvgZic/4tcYRzrd6ioZc4R/h1Jdm17ecA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pH1OL2LO; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com; envelope-from=urezki@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pH1OL2LO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com; envelope-from=urezki@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x52f.google.com (mail-ed1-x52f.google.com [IPv6:2a00:1450:4864:20::52f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl34n0nWlz2xsW
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 04:39:52 +1100 (AEDT)
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso1270572a12.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 09:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837988; x=1797442788; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ae0uwivZ15WaiCeF9CiWACjDbP9j75qX3+rG2/rsoLc=;
        b=pH1OL2LOKRu18eF9MomzhS41oKZpW+vdFRS0k24v+hDW/35GU3kiYGGo2s9YiOIjm6
         0IL6DpLJe4Sif5fKbPbrMcnzLrJUVhT+0aG5NPqo2xLCgwXwwZ5cmlJSnMCU1x5n/sU7
         N87othLaDzIUZQ/IappUKv0ygoIVFO9HhQ68FZUeOJbHdLXs2c58zwaVGAJldOqjgTWc
         Jv0nK21Kh4hLvUlV8UJFTO4NT0hGk8wXMoIlQsdTsUngN6HpNb7UqG37mob45uPuvktC
         osI4JpU9EcQ8ldyjEUNmjrQVY5BdLy0NewLzlZS/9k0VZm1hb73xEGWLtMVVseuMWBBJ
         WTCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837988; x=1797442788;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ae0uwivZ15WaiCeF9CiWACjDbP9j75qX3+rG2/rsoLc=;
        b=uqacO/WKv9s1qlPc2J2a7mq+vHRpUNyAwDL4a4VTQdll5Mqro/EGWzX4FKxPb+CUGV
         bogHtUgFXKdnQ8co+1AdG/9wuFNTUbR7pM67BflKBrCVaGjSiDuXx5rb7WqoeoJae2PO
         6fPtWynYBMbEznMnVDPibu9RmECKy6MzjAjo/RhIy40yfeeWYFl0C9Ht2CJOTh2IosSs
         UchhDzuuM90Ych+DXqS0PMRkZLsln8+8waAepQc51eV3xw8IJcYWELjAlV1jVmjpJVMS
         7+aC9pOs1vudUyjeSx7g9sXHZhOwBc0bHk5rsTmDyApMbal/jyvtDY4tzDzPU3b7Em/W
         tiFA==
X-Forwarded-Encrypted: i=1; AL+hErEW2IW5ABp4SiEZ5izHDFNbtbWGy0s8xNtRT1jfRJ3O/tK7XxuHu4lNhdBVXfiDAIWzCz6CX17fgbSkx+Q=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHfvh2dDoSjdx6ShR6N84g8nmTaLxsaiB/NtIuaGIG3HBYvj78r
	1kYMUrKj/UrA2qH+SHbim29wgOQfSKlU9niAQ7M3gMdmFuJciDrKCDT3
X-Gm-Gg: AZFdTZcPX7VOanCE3orCyUz/DXBVlFdeYKpqX9tgy0/8OEDrra7P1G3aNwH+IUAcgI9
	fOPRk3ObU3NnNAfneuRv2XMyQf1vAqRmVy4uR0mN/rM9P87gzFTAt/KPF63gFpypKNwjc+xs4lm
	BuVuUGrHJT6YyRPieT5iqGJXSxhpOoAJv5ZsXUdTjOS51wzG9NBUzJ4wJeGSl2y8dY9l8HO4FAQ
	0m+da8wNNj9j4hFqfbPe7d9wKkJrzVMkFRV8Hvam+R2luMYDPAmFHur7iMzMox2/HHp8xx2l2vt
	KK2tfq9ICVdcxJS/+TW2mwbNwk1k5l5uDCv/lcsN/AJy2BzH+LrfDTlC0S8jJS2HcPCLAucndQY
	7ccGy7oj5fK2yY4R8WAkk1PGGN5a+dP7CB/8fz0cTgDTyfAHmDMjtH74a5AZMxlreGgXZ6tcBZj
	WUQ0EyBxvfrvyT3OaB/yMeYQaACwlTX1CNRimnXkrMMwSL5RehwQ6Brrpwk2BBkUCk7h4Ha2cqk
	RWE73sab00kaWEMnjPheGwjbhrupfnv8F+j1L7AeSXOu9ME9y6+Tdo4ugPX9ObBAPVG
X-Received: by 2002:a05:6402:1ec5:b0:6ba:9b13:1726 with SMTP id 4fb4d7f45d1cf-6be65f9e612mr1978284a12.16.1796837988083;
        Wed, 09 Dec 2026 09:39:48 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660a10sm894701a12.26.2026.12.09.09.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:39:47 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Wed, 9 Dec 2026 18:39:45 +0100
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com, linux-mm@kvack.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v6 07/10] mm/vmalloc: undo what a failed
 vmap_page_range() installed
Message-ID: <axmSYSASzxsGQLou@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-8-hao.ge@linux.dev>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203092728.157806-8-hao.ge@linux.dev>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:27:25PM +0800, Hao Ge wrote:
> vmap_page_range() maps a physical range for ioremap and arch setup
> code. The walk may fail halfway, or the KMSAN metadata may fail
> after the walk, and the PTEs installed so far stay behind. The
> callers do not agree on who cleans it up. The ioremap
> implementations free the vm_area, which unmaps the whole range,
> and powerpc calls vunmap_range() itself. The arch setup code that
> maps a fixed PCI_IOBASE range either ignores the return value or
> has no vm_area to free, and leaves the PTEs in place.
> 
> vmap_range_noflush() now takes a mapped_end argument that tracks
> how far the walk got, and the error path undoes [addr, mapped_end),
> never past the failure point. The PTEs above it were not installed
> by this call and may be in use by somebody else, clearing them is
> not up to the undo. If the walk completed and only the KMSAN
> metadata failed, the whole range was installed by this call, and
> all of it is undone.
> 
> The flush_cache_vmap() also moves after the error check. Flushing
> a half-installed mapping is pointless, and on UML it is worse,
> flush_cache_vmap() there is flush_tlb_kernel_range(), which syncs
> the PTEs into the host OS and would leave host mappings behind
> for a range that was just freed again.
> 
> The undo paths use the new vunmap_range_nokmsan() helper, which
> flushes the cache, clears the PTEs and flushes the TLB, and leaves
> the KMSAN metadata to the caller.
> 
> All callers are sleepable, the teardown passes can_resched = true.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> ---
>  mm/vmalloc.c | 72 ++++++++++++++++++++++++++++++++++++++++++++--------
>  mm/vmalloc.h |  3 +++
>  2 files changed, 64 insertions(+), 11 deletions(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index dcf3ddc0c6c0..0f2b50ad1a7d 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -188,7 +188,8 @@ static int vmap_try_huge_pmd(pmd_t *pmd, unsigned long addr, unsigned long end,
>  
>  static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>  			phys_addr_t phys_addr, pgprot_t prot,
> -			unsigned int max_page_shift, pgtbl_mod_mask *mask)
> +			unsigned int max_page_shift, pgtbl_mod_mask *mask,
> +			unsigned long *mapped_end)
>  {
>  	pmd_t *pmd;
>  	unsigned long next;
> @@ -203,12 +204,15 @@ static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned long end,
>  		if (vmap_try_huge_pmd(pmd, addr, next, phys_addr, prot,
>  					max_page_shift)) {
>  			*mask |= PGTBL_PMD_MODIFIED;
> +			*mapped_end = next;
>  			continue;
>  		}
>  
> -		err = vmap_pte_range(pmd, addr, next, phys_addr, prot, max_page_shift, mask);
> +		err = vmap_pte_range(pmd, addr, next, phys_addr, prot,
> +				     max_page_shift, mask);
>  		if (err)
>  			break;
> +		*mapped_end = next;
>  	} while (pmd++, phys_addr += (next - addr), addr = next, addr != end);
>  	return err;
>  }
> @@ -245,7 +249,8 @@ static int vmap_try_huge_pud(pud_t *pud, unsigned long addr, unsigned long end,
>  
>  static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>  			phys_addr_t phys_addr, pgprot_t prot,
> -			unsigned int max_page_shift, pgtbl_mod_mask *mask)
> +			unsigned int max_page_shift, pgtbl_mod_mask *mask,
> +			unsigned long *mapped_end)
>  {
>  	pud_t *pud;
>  	unsigned long next;
> @@ -260,10 +265,12 @@ static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned long end,
>  		if (vmap_try_huge_pud(pud, addr, next, phys_addr, prot,
>  					max_page_shift)) {
>  			*mask |= PGTBL_PUD_MODIFIED;
> +			*mapped_end = next;
>  			continue;
>  		}
>  
> -		err = vmap_pmd_range(pud, addr, next, phys_addr, prot, max_page_shift, mask);
> +		err = vmap_pmd_range(pud, addr, next, phys_addr, prot,
> +				     max_page_shift, mask, mapped_end);
>  		if (err)
>  			break;
>  	} while (pud++, phys_addr += (next - addr), addr = next, addr != end);
> @@ -302,7 +309,8 @@ static int vmap_try_huge_p4d(p4d_t *p4d, unsigned long addr, unsigned long end,
>  
>  static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>  			phys_addr_t phys_addr, pgprot_t prot,
> -			unsigned int max_page_shift, pgtbl_mod_mask *mask)
> +			unsigned int max_page_shift, pgtbl_mod_mask *mask,
> +			unsigned long *mapped_end)
>  {
>  	p4d_t *p4d;
>  	unsigned long next;
> @@ -317,10 +325,12 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>  		if (vmap_try_huge_p4d(p4d, addr, next, phys_addr, prot,
>  					max_page_shift)) {
>  			*mask |= PGTBL_P4D_MODIFIED;
> +			*mapped_end = next;
>  			continue;
>  		}
>  
> -		err = vmap_pud_range(p4d, addr, next, phys_addr, prot, max_page_shift, mask);
> +		err = vmap_pud_range(p4d, addr, next, phys_addr, prot,
> +				     max_page_shift, mask, mapped_end);
>  		if (err)
>  			break;
>  	} while (p4d++, phys_addr += (next - addr), addr = next, addr != end);
> @@ -329,7 +339,7 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>  
>  static int vmap_range_noflush(unsigned long addr, unsigned long end,
>  			phys_addr_t phys_addr, pgprot_t prot,
> -			unsigned int max_page_shift)
> +			unsigned int max_page_shift, unsigned long *mapped_end)
>  {
>  	pgd_t *pgd;
>  	unsigned long start;
> @@ -346,11 +356,12 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
>  	BUG_ON(addr >= end);
>  
>  	start = addr;
> +	*mapped_end = addr;
>  	pgd = pgd_offset_k(addr);
>  	do {
>  		next = pgd_addr_end(addr, end);
>  		err = vmap_p4d_range(pgd, addr, next, phys_addr, prot,
> -					max_page_shift, &mask);
> +					max_page_shift, &mask, mapped_end);
>  		if (err)
>  			break;
>  	} while (pgd++, phys_addr += (next - addr), addr = next, addr != end);
> @@ -364,6 +375,7 @@ static int vmap_range_noflush(unsigned long addr, unsigned long end,
>  int vmap_page_range(unsigned long addr, unsigned long end,
>  		    phys_addr_t phys_addr, pgprot_t prot)
>  {
> +	unsigned long mapped_end = addr;
>  	int err;
>  
>  	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
>  		return -EINVAL;
>  
>  	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
> -				 ioremap_max_page_shift);
> -	flush_cache_vmap(addr, end);
> -	if (!err)
> +				 ioremap_max_page_shift, &mapped_end);
> +	if (err) {
> +		/* Undo the part the walk installed before it failed. */
> +		if (mapped_end > addr)
> +			vunmap_range_nokmsan(addr, mapped_end, true);
>
Why do we use vunmap_range_nokmsan() here? Shall we just remove PTEs
without flushing? Since the mapping failed and should not have been
used.

Just __vunmap_range_noflush()? Why do we need to flush the caches and TLB?

--
Uladzislau Rezki

