Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0930D606A327
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 10:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7fqL4t7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlTL55Gn8z30TQ;
	Thu, 10 Dec 2026 21:22:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::631"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796898173;
	cv=none; b=Q2WCTzlW6caT4UY7MR3SKUbjM28tOhRiaF7Wo0mUnba9isvuIy7jIMOtQ6YghDzLBpOyreQjjstHQZtT84XercjMVJt1HwGm4PJNnByUlSOb8pJOZQFZb+Ij0bXwOuMtf3DdUWCS2aL5VRL4JrQ5Sm2n5aCYoiwav6zPGooEN3RMf0b1KWc0KznV+mi6/cvNi0Ga1Ikr59cqNS565gz7r6pivAhLZfrMHyiF8iVq+/rcCiAoR4cLLnf54nPOpdgBxP/F7gCO/sQy1VKBXoPTLx827PRcZaCUhgYweMb1Lb01IeTpx/7X1lXPEKob0UYbICjfWlBYAD/Jtw3na7SxoA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796898173; c=relaxed/relaxed;
	bh=lUllgRNNFVkKRhgZEoLq9hKbqqbJtEUrYANSFtovbDA=;
	h=From:Date:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Ls+HL8CzyIGQcJ50U8gh54CtWAu8OLqGwTQhl1nmIoEvdnbDi5T+CETO4eYUg7TKssESj/j3Wtr0RaO3jR0rbgY2FhqefUivRLAw++gf/xqVZkUJnkpUmuT3VSbG5qgg9fbEexJ4uPzTFwyTBccjGZTYzPYKSQ7Z+0NPiiwFV21DvCmrPWUrd2CjstYZp64S7MJwSSMYwPSm1LkVrvDeuHXYfQ6batatJyHkt1HlAUD1xxR4QczdjWHkXC+uOUmiLP88rzePAM5OMrKUkTYmryK5SVEjiQZHr0kG2SPcomy8+MDKlSfdckMaHN4ASQoWgn1GYhdydZbJCDHQRayk6g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7fqL4t7; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com; envelope-from=urezki@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7fqL4t7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com; envelope-from=urezki@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com [IPv6:2a00:1450:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlTL45BsVz2yhY
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 21:22:52 +1100 (AEDT)
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c5545be03b2so81110866b.3
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 02:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898169; x=1797502969; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lUllgRNNFVkKRhgZEoLq9hKbqqbJtEUrYANSFtovbDA=;
        b=R7fqL4t74J6+KAzQyLtbYNzy+EiaoA2iKA90kj9aoEtxa9FUgJ2Nt9sEGQOjAgb8Z8
         J8CBnieiq5JB5Q9OCEHT/KtZqcq8zsNsjnAj2k7dzOYTKIl017VGyjTxl+GgGiEJXznm
         aUQMrvdCuy2z0iVxzPSM2L445/sf/pXIOpUpU/E2Fps60qdap7mfO2jyA//VZohoYzop
         8GDLny3+ObBX4F1TMaCcDcDAVqN88SKgXWZUIHPA2pSP9wNgXifKpF7l22icqRukuBhZ
         g94ymLY2Bjk/5eCsh8zehe7Lo2LSFuLXphg+ViszK0x4YiugjtNkJ/3ad4fSV0pmE0TB
         XThQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898169; x=1797502969;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lUllgRNNFVkKRhgZEoLq9hKbqqbJtEUrYANSFtovbDA=;
        b=RgABU1qh4R5Lwq9kqjrVIS9rS4+GKy199ii9noxVmc56lSOgJ9H6Teodtca+YkkVil
         bG0aX0n9Lej5/E4eVOn4UHUJUVYlv1rQ1236SoziIKCwH62qtbv4Awi0IClcEfdFON27
         9hKXsFqoepjqR9qxOMjAG8wcxQ+RKHrfd5dV9HtDduQVvYn5QZ/V5ScnfTF843n4KmR6
         4/rglblIxv1syK1vdYJrFSpdys0joc3dN667uursbdx3iW+UZGlPK5YFk8j4XcNLmQwh
         gfTqqxUSDYy1ZM1pyg9EnFtC9KgWe2GFSOQs/SWa8VULCYyBFMi3h3nnoo/WvS/EEdvW
         6Oxg==
X-Forwarded-Encrypted: i=1; AL+hErHFcWGnsuNRlsoOcZCC4X6bRToHmubPAF3uSyBRS1C3+rXpx4v0v05lDevpq70Lw3wZCbD6RoMgq4hZ8sQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHnDFH2dspF9J1zVdypCyp4G50CByuXqOhsU+P731fU1oLVdklk
	DC4jAt3NkYF+N0XAnTcwJYmec/1XM8wXm/aQsfhjVA+U7ck1QDwQ9Mkn
X-Gm-Gg: AZFdTZfc0P1O6Zggd2D7q3TQneV4LrOAYgP0z9O96q/o/HI2dCZWEfWjFiB2DjacIDg
	QDSl04JPIa7UBZ8FZmWwzLCpTO1opnqs09Ooe7ZtBVmgN1+1D2hQKEAf1Lep2UVWwaglqESwUHX
	NrFQjUzRF9iMhszqfZ57jIYf6AQLGlGCTnimZQ1NLgq4sekaKUu7Xs1vQURo5IiLg+cgzvq2uQg
	MG+KkkFqscaP2pL0Q8H3PhzrcSND46Ty3uUM1Hp1MnOp6Yw81G5bkQ/TvEEKv69VC6/acnMmcwe
	UkfVuU7FZqXhBg+ektHKy3e6P7ouoWERqYYzaTH8WbdiYowSt4RdlsEUfLSyBc18bPaoiIOnb/i
	6s9pD89rh3CH7JdAPL9wbb9feGCjgtpw022V2J7HWs1KZm38SRwwO7PUsbh7RBRxWHAF6iRibGU
	LIRMNfs5uWy+v35NUXDwVF6A/UG8eg1BIZmu7eheS7aIYz4ZspWBnQcun+PubyBSblkbyibA1S6
	7buzPTS9g7TMfTDA9e5pTlwFAFyHXbCWZNifZKnm1ls1RRD0ihUu13KmDoxjjmd/3mJ1Q==
X-Received: by 2002:a17:906:5184:10b0:c3f:c878:7c1d with SMTP id a640c23a62f3a-c55960f5a57mr387525366b.9.1796898168380;
        Thu, 10 Dec 2026 02:22:48 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9863bsm172654766b.82.2026.12.10.02.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:22:47 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Thu, 10 Dec 2026 11:22:45 +0100
To: Hao Ge <hao.ge@linux.dev>
Cc: Uladzislau Rezki <urezki@gmail.com>,
	Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>,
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
Message-ID: <axp9dfB6gVAGu0UH@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-8-hao.ge@linux.dev>
 <axmSYSASzxsGQLou@milan>
 <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev>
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
In-Reply-To: <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Hao.

> >>  int vmap_page_range(unsigned long addr, unsigned long end,
> >>  		    phys_addr_t phys_addr, pgprot_t prot)
> >>  {
> >> +	unsigned long mapped_end = addr;
> >>  	int err;
> >>  
> >>  	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
> >> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
> >>  		return -EINVAL;
> >>  
> >>  	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
> >> -				 ioremap_max_page_shift);
> >> -	flush_cache_vmap(addr, end);
> >> -	if (!err)
> >> +				 ioremap_max_page_shift, &mapped_end);
> >> +	if (err) {
> >> +		/* Undo the part the walk installed before it failed. */
> >> +		if (mapped_end > addr)
> >> +			vunmap_range_nokmsan(addr, mapped_end, true);
> >>
> > Why do we use vunmap_range_nokmsan() here? Shall we just remove PTEs
> > without flushing? Since the mapping failed and should not have been
> > used.
> > 
> > Just __vunmap_range_noflush()? Why do we need to flush the caches and TLB?
> 
> Yes, the mapping failed and should not have been used. But we
> cannot guarantee that nobody maps the same address with different
> pages later and then accesses it. We do not flush the TLB when
> mapping, so the stale entries stay wrong until somebody flushes
> them.
> 
> This is based on my limited understanding; I may well be wrong.
> 
No problem, i also may be wrong.

We have a reserved vmap address space, i.e. via allocator. If we
fail to setup PTEs. Do you have a real example how, when and whom
it can be reused?

--
Uladzislau Rezki

