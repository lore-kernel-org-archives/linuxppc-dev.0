Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736D3606A325
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 17:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WW2sAK4O
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlfNH1Fvvz2xMt;
	Fri, 11 Dec 2026 04:10:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::62c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796922623;
	cv=none; b=iPnFif4Rf2JRpSHJ2uz/ghoZqxLAHNFIT8awwNDww25I5SrlwYy1AF32iUKKzExz9fAac/k1WZUiCocjCBs01hvq2OYTThjJk6mUoNWfkehFuMAPyl8XhoEigFgABWs+guG43bbWM4vIr1bpBL/yeGwOVVUav5OrEUa8LmFt3wDrclMLZoDGS5fLyomA5hU6XCvl9ZyN/3pg52uEN9XNZp7l/odbKdH8P8BkP4uUx7P1w3cGGie0mcL4DG/p9E+6jswvSY86YVFwladgEEcVsQ4J7cux3/VE/yxeDUkPigpUWPumUvkfwzn2RxmoeRABh6uGQlchsLUBd4EIp0yiOw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796922623; c=relaxed/relaxed;
	bh=ASSewHaq0M9kun/y/V8Cy0eNoU297y4doxlVQ5EQE+g=;
	h=From:Date:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Rrb8T0U85m3pcbOKakQ9E+1Um2MZfuSVlOeOHQrHMWvRIHS2xUUvozjcsSA1L6RiMvHSt42xcjOcgC/XUpmUCLWzwyR6HNdkIWcZFaatbx+IhuuIJsgI3qsOglU0u4qZL5qf7s6/0UaZxSwS344x6pFDNT7YpDHHttWKi8aB/rJipW16GBTzVfDLJ2F1xIekVmClCeamoZJQ5R9Ax2geuUG4dLBiqxr/jy4SLpr+TV2K8910ynRTRmetaxC72USNRMQzBqPMDkV7HSPrMK1Qy4CRgXJf3sTITEGGKSGEoBD/TqgUhmxChWVsD/uFrEi+vD3YROLxJbtQlST1JjdN+g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WW2sAK4O; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com; envelope-from=urezki@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WW2sAK4O;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com; envelope-from=urezki@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com [IPv6:2a00:1450:4864:20::62c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlfNF4Rqlz2xGF
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 04:10:20 +1100 (AEDT)
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c530a7692bcso5137366b.2
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 09:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922616; x=1797527416; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ASSewHaq0M9kun/y/V8Cy0eNoU297y4doxlVQ5EQE+g=;
        b=WW2sAK4OxcTo6WTyfBWX6yi7PbrYa3804PwXUPALZmp9ATcVeiLEAIy19SKJV+i7wj
         uwZhj4E6PafmdmgBMaLYYx2nJydwuPxXV1VMR7mLpbF1O4S29ZxIR0oQXQnFKVd5scJ1
         JRgpt0z+xmw5pWcOSIAOKcGLqgp32wXMsH9VsleoT+eZzUD0uXVNheAZXwT1++id5M/B
         93SxEg90PATZdevISGY9dcyxorg2nevQEaBKaU6XCm4NMh4Jz6aDfEHxTIEEeeb87Z1c
         veCNTvzhbZ9SO7wZ1MNjHCDMDOH6WAPhO5uq7HY525nGO4oc9xbmRG/Q+1aAPuuyvuOM
         EyhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922616; x=1797527416;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ASSewHaq0M9kun/y/V8Cy0eNoU297y4doxlVQ5EQE+g=;
        b=ShngtzJBtXE7Hmed+YulC79cHQCR7tTK78gR6DMhcBQ05UvBEJXwM+0sLZ18BySONg
         KSNk0v18ixQrHx/jjmzztkLFbDo+vaxeqnihUxh/rwt60lfIFsrotZXQNnBZjg5q4bSH
         WYq33Nfe2xQs4vaI37bRzJnT5uSLxtz91ZCTbjHN3VI/dGGr5KHtWfTjUKoOVBIaF83P
         jQvKmKv4wCS/PjOQNBmj+lwBvoeOuciM1CG9PLZcM7tEDDIavSRgZnppcEDwgzIgYPBA
         sQdsu0bKckwImGj+ftzq14Sm4zFZVgMg6uqWGHor0ch0k8peEnE3MwZFeT6CBKsV+l9m
         /BOw==
X-Forwarded-Encrypted: i=1; AL+hErGYMi8uCNp5znrHpsD2gMSsZC1WDc+DsmqTRaoEsXcL2beZk9HXRjYRkL5NXeuueciKu6Bb0C0WuVZJsGM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+NrEzr9gz13eNp8HsoA1wYAaN7VSswyfUjbW9xhg4LTgt/ukeV
	m8baLXhvs0FJO2XAQcRNakC/VDJy4/Ok6eZW7SSfx9nhcM0mI4d0Tg0J
X-Gm-Gg: AZFdTZdOsnMHYMuY9Wj2bVL6inzy0PA9l9sC/FDqGoGxv12rpCxAKWXyMorAdaIAjks
	5wN1TZOOADvChYG+6+b12PuRisw4yn5leY+sn/Gsj9uEQSVF1f/SmojxOnl/cV5A5u+UeccYGbX
	piw8NkBYPBEIBVnVbJLVLNmRXiVTU4nsWI7MXcZpq5Ckht+5JprE+Je5uBvSUcJLIuQkzXqpvl7
	e/HSVNY1uA2tPnyCZornBTnbHRpSyOeA/iHZzNM4R1o4ijx/oK7ODY79BFlf6EeJyF6DNAaJeTY
	UvTpY73xcnIiudgq61/h5HErmCeFgLO9UmiqA429s0jJTcQacKGQozJj56N5CWaM4JgrHrOa4f9
	bnt3UnInTGcf8gm6ecA1V6Gkfq7SEnTa709TuEmJAoxOSwD9j49nwnsNYa31gf5GZf5amnDxJ5V
	wSqW9b5lMtUaOQ5VfNO6MT2i4VG6zf36VddowJyPK8hF49RJa4u0wFTRSMRFc95Zvux2KXYCdQ2
	gqOFLqTpBJdKjlY6Mnwt+VnrgAoxl75bQLjXNVcjMi6WEzr4de+0e0JbPl0hdKlXl3tBQ==
X-Received: by 2002:a17:906:3e50:b0:c52:4c56:bb56 with SMTP id a640c23a62f3a-c559609994dmr411392966b.29.1796922615643;
        Thu, 10 Dec 2026 09:10:15 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7a18sm213919566b.29.2026.12.10.09.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:10:15 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Thu, 10 Dec 2026 18:10:12 +0100
To: Hao Ge <hao.ge@linux.dev>
Cc: Hao Ge <hao.ge@linux.dev>, Suren Baghdasaryan <surenb@google.com>,
	Dev Jain <dev.jain@arm.com>,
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
Message-ID: <axrc9EENNEUQMr7m@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-8-hao.ge@linux.dev>
 <axmSYSASzxsGQLou@milan>
 <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev>
 <axp9dfB6gVAGu0UH@milan>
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
In-Reply-To: <axp9dfB6gVAGu0UH@milan>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Hao.
> 
> > >>  int vmap_page_range(unsigned long addr, unsigned long end,
> > >>  		    phys_addr_t phys_addr, pgprot_t prot)
> > >>  {
> > >> +	unsigned long mapped_end = addr;
> > >>  	int err;
> > >>  
> > >>  	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
> > >> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
> > >>  		return -EINVAL;
> > >>  
> > >>  	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
> > >> -				 ioremap_max_page_shift);
> > >> -	flush_cache_vmap(addr, end);
> > >> -	if (!err)
> > >> +				 ioremap_max_page_shift, &mapped_end);
> > >> +	if (err) {
> > >> +		/* Undo the part the walk installed before it failed. */
> > >> +		if (mapped_end > addr)
> > >> +			vunmap_range_nokmsan(addr, mapped_end, true);
> > >>
> > > Why do we use vunmap_range_nokmsan() here? Shall we just remove PTEs
> > > without flushing? Since the mapping failed and should not have been
> > > used.
> > > 
> > > Just __vunmap_range_noflush()? Why do we need to flush the caches and TLB?
> > 
> > Yes, the mapping failed and should not have been used. But we
> > cannot guarantee that nobody maps the same address with different
> > pages later and then accesses it. We do not flush the TLB when
> > mapping, so the stale entries stay wrong until somebody flushes
> > them.
> > 
> > This is based on my limited understanding; I may well be wrong.
> > 
> No problem, i also may be wrong.
> 
> We have a reserved vmap address space, i.e. via allocator. If we
> fail to setup PTEs. Do you have a real example how, when and whom
> it can be reused?
>
OK.

<snip>
5.10.2.3 Details of TLB Use
===========================
...
Subject to the limitations given in the previous paragraph, the processor may cache a translation for any linear
address, even if that address is not used to access memory. For example, the processor may cache translations
required for prefetches and for accesses that result from speculative execution that would never actually occur in
the executed code path.
...
<snip>

So, TLB has to be flushed.

--
Uladzislau Rezki

