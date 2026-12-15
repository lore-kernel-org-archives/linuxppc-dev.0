Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8BB606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBujzk8o
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpTrS6HgQz2xyj;
	Tue, 15 Dec 2026 18:56:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::232" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797321368;
	cv=pass; b=mPYPc5Z4f/VE4jNxwFuocMtGUJGVFSCusZfueDYrsI2Ko7mN3y66u/NRqi6ocqf6n5KbyPo4/YZjFer+1FWc1ecX/BsV5v1lN9xd9uy7cgHFX/JU+ezIpNWEt4OFeHMdp35aDBMdMZ9LiZsxE8OQ+wPvI9kO4q4xRvLRZ3trqzK4tNS9t7qiP3fdhKQSg2uEKxrR1OeT5qxcRvZutZeWIACImp+ltFvyCbwKwUohNQ7W++Akl+qpZYAmVuEtBWDMfh7W4N7e8wMTMRlfiLohB0NssiwyBmcZx993kActNRoxFuI9u6fiyZExsLb33nIlXnJEDiRUTXFqqC2OROG6qw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797321368; c=relaxed/relaxed;
	bh=rFSR/Qk3dIWwTvqBeXi5JPgR5D2hYQz4XLJVa1FQTUk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=GJljveyhscukd6ytAUn3mGzt1NliTwdK29Mca6aPWfPaXaVZNk719uUxdSq9fs2+dEzZd0ifC2aE1tiU5MwTDFNnokUuhboBMXsRINlxU1D+lsI7/KVAefLNEQo6x9KL4TxmwW+PzjFPPAfxZ4GKx4G+8mCNdo/K61VPQWs83ydhEyRnpQTnAI0Yi9TCZ4hu6rFhzKIEZnEFGTAHMbLlmaYUPu5QJmM3/iWcEu0d7leEj1vJuuW0pf2jXDjytgfR0SJlbZHNgwGGx1ZYV1MQq3+Zfe1u5ZUeE25it8MwGwAwsLJqNg6b+cv6O+syqCkv9tp/DCgAZYFkLSCHB1hXFw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBujzk8o; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::232; helo=mail-lj1-x232.google.com; envelope-from=urezki@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBujzk8o;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::232; helo=mail-lj1-x232.google.com; envelope-from=urezki@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-lj1-x232.google.com (mail-lj1-x232.google.com [IPv6:2a00:1450:4864:20::232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpTrR07w1z2xmk
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 18:56:06 +1100 (AEDT)
Received: by mail-lj1-x232.google.com with SMTP id 38308e7fff4ca-3aff917a861so4245741fa.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 23:56:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797321362; cv=none;
        d=google.com; s=arc-20260327;
        b=OvVngm/9NoDtyp2LtQyr5lM9hgf7lDb011DfOtRnNPgYpGgB9BLEEtLLOMPL5wd6IY
         Hv0NxF7gPzcxI8RUQLtNp2cg5EEtKFf8ap3NpOKamRFH0sk0iezntzygGvBepH15TjC4
         P1WIsVwuYRgcLjluDMhyH4m9coDt4Dp21pgAI53/iq/qigfavU1kKd4dvLohBYUrz43H
         WtPitcvp1yj2HiayM7sCAnYYWiVhq22YNpSbvi0eufqoo9825LiMzZftt9FkbwhvCTYq
         miqydhTEzP/2TLfUYJ/MDV++oq//rVCqkkctwoCEvEplSGV2gN5KVNDwc7bQwPPC074U
         QcDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rFSR/Qk3dIWwTvqBeXi5JPgR5D2hYQz4XLJVa1FQTUk=;
        fh=cg3QK5LSgQgwH3IzL3IGDFtPEFlORPQ6RX+/2bay2GY=;
        b=ivwIaE9eMIj1agQRE9neyYNVGBAvnPhEUGdNHScyVV7nr4kceRu7qOw7zYTIY/01+r
         Wdj/5NHJ5mvuNYaM53SLr8PBfZgskzrRDve7LGDSqq1jEXi1qEQQEoQrW4gSKSBhp3iO
         502n8Xnte3xirZfGaono9YzL3f48gW5tok8G5kr/mJnTc0W5IkIiK5c1xA0KSS0wMjEx
         1+k42+FswH9MfC9wyY7jZJ/64QDU6xuO/vSc43kjjwuAODsBxYs9LV4wuGacE0BR80Nk
         ysNwD83boqfITHTNRC+U5VkN3/2FdX6edcgTSUkFUJ4l6x79Rrsupf2cUc92jdF8fucd
         T9oQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321362; x=1797926162; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rFSR/Qk3dIWwTvqBeXi5JPgR5D2hYQz4XLJVa1FQTUk=;
        b=yBujzk8oF+FNu589OIpoWjxb0jNt9bpwuSwiHt9O/0wDKxKmgAWpGvxrg/CgVjRHAc
         p+l6zTCOdg9XqVv/Z/dh41o7610wxHPinAyDPklipkxY2zjhp5TH1G1LcaGE7XJ4+F5b
         y6RMfX0jxcakwG7SO/TiVuBJkYBws+mnf6/1IwM11ziK7BqGgGW8sjSSkucHV7EkiC67
         oFbu5bwMUIOiK6ozcgVGH++rDi8i+k0FCaaykr/doeJaDE+hvB8j55LaF/ooogd8kqWI
         xELBUnGv84BvfP7ke84Sw7FMXGjdyl9Sxoz+89mPxUMMXmv1gzupkmsiOW6j+cUDjpyh
         zwmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321362; x=1797926162;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFSR/Qk3dIWwTvqBeXi5JPgR5D2hYQz4XLJVa1FQTUk=;
        b=OPfHFiupGoQQItHNC7tSHFIZLJCIr7Zp8SaUtUkvTn6R5bL03AW4qsl2dwggPRssfh
         HnYioBLyDBA+uVdZStjoXS9Vm2nLGcJWuOqOVZT6KXZAzAko/YxSqiCMIkNrWDbjLsJX
         WZdaITRi1yRWkee8jFJUphe6kaI344O+bOL3P71T5W5x5l2l7+k5qApwG/TizpMgg5Zu
         AQAsyJ60BVjaMlcGymEQeP1hoL0YDKTgq7ZtSs2oJ8PKkzLZi1HSae0Mw7sbvSI5YSH/
         lgZogs2Cd2TphKGUxFopo/JG9WusxRxsOM51h0uhYqyDnLQvv2A8T8o4+OycQ2AKoTsN
         ib4g==
X-Forwarded-Encrypted: i=1; AL+hErF78nUOgSeoxMUG2G941enhfCq3021A9K6jkXzDiiS0V8rUlkcaQuDb7xf1+sWFFacvs6mgLfa75HD81CM=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEL69f5O80jCXIYsphVbf1MkcjD4Dfdu3J4xU+uUBj5o2CiSPUX
	3AJ0VUiFkFIbrC3LlGPHtDpmjboK0CM2bdUwozGU6nITwayR0Yg89qSk5C97v8XiRPm8TV6uw1P
	C3Vn16zVhIlRswt8JnY0vjgZtz+INjmk=
X-Gm-Gg: AZFdTZdkSaU+dPpmo1Cy3AfQ6ynDI3Rbvb88OcUMMk76Hi0g8PzIB9SRoGhQlRc3ymL
	UIYAmXWVCSsNJRhEVKoMPNG2YOgz6EPxlxvB5HmgXhhfGcGL5cwQXqyLOQlhUiKM0YpP9q7LRY5
	LmyxNMY4STIzm2ciIBGaeIaNSyQTva9mDEovB6/Pf2RIiNQCfZnC4OZGPIVs4Zp18+tlssRJY9j
	4FWyQqeAbiCIQXmYyBoVBmeOBgj61zjBrNTkLdGxVtzOfnTv/OnunBN8dJwiWFkdlrmkFE3bgfE
	j/xlErkDVpxe7dlXSzkElwvY6gxONlpW6+KYq5+mWIovWmyyLOFopOgLh6XUy7KMnYaxSVwEeJR
	Rejq2siafnwCb+zfKGUs+cIvKsEd6B+UrX//x
X-Received: by 2002:a05:651c:981:b0:3ab:3bf3:1606 with SMTP id
 38308e7fff4ca-3b875b139camr5689221fa.24.1797321361917; Mon, 14 Dec 2026
 23:56:01 -0800 (PST)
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
References: <20261203092728.157806-1-hao.ge@linux.dev> <20261203092728.157806-8-hao.ge@linux.dev>
 <axmSYSASzxsGQLou@milan> <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev>
 <axp9dfB6gVAGu0UH@milan> <axrc9EENNEUQMr7m@milan> <8682ec45-d1c1-4c4c-b77f-b3794a5bb5f3@linux.dev>
 <96a72139-cbe6-4a00-90ca-d4fd07eb7bc9@linux.dev>
In-Reply-To: <96a72139-cbe6-4a00-90ca-d4fd07eb7bc9@linux.dev>
From: Uladzislau Rezki <urezki@gmail.com>
Date: Tue, 15 Dec 2026 08:55:51 +0100
X-Gm-Features: Aa3M54qy9xUdv-oi_XX0ndW9x7dTEgC-XfpTD12A80K95ySxUDLeHlsu2EC7udo
Message-ID: <CA+KHdyWipphrocBDwzFQyFv_-pD2zZw-KZSY4PNf1xT3opqSVA@mail.gmail.com>
Subject: Re: [PATCH v6 07/10] mm/vmalloc: undo what a failed vmap_page_range() installed
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com, linux-mm@kvack.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Hao!

I will come back.

On Tue, Dec 15, 2026 at 8:53=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Ulad
>
> On 2026/12/11 14:26, Hao Ge wrote:
> > Hi Ulad
> >
> > On 2026/12/11 01:10, Uladzislau Rezki wrote:
> >> Hello, Hao.
> >>>
> >>>>>>  int vmap_page_range(unsigned long addr, unsigned long end,
> >>>>>>                      phys_addr_t phys_addr, pgprot_t prot)
> >>>>>>  {
> >>>>>> +        unsigned long mapped_end =3D addr;
> >>>>>>          int err;
> >>>>>>
> >>>>>>          if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
> >>>>>> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsi=
gned long end,
> >>>>>>                  return -EINVAL;
> >>>>>>
> >>>>>>          err =3D vmap_range_noflush(addr, end, phys_addr, pgprot_n=
x(prot),
> >>>>>> -                                 ioremap_max_page_shift);
> >>>>>> -        flush_cache_vmap(addr, end);
> >>>>>> -        if (!err)
> >>>>>> +                                 ioremap_max_page_shift, &mapped_=
end);
> >>>>>> +        if (err) {
> >>>>>> +                /* Undo the part the walk installed before it fai=
led. */
> >>>>>> +                if (mapped_end > addr)
> >>>>>> +                        vunmap_range_nokmsan(addr, mapped_end, tr=
ue);
> >>>>>>
> >>>>> Why do we use vunmap_range_nokmsan() here? Shall we just remove PTE=
s
> >>>>> without flushing? Since the mapping failed and should not have been
> >>>>> used.
> >>>>>
> >>>>> Just __vunmap_range_noflush()? Why do we need to flush the caches a=
nd TLB?
> >>>>
> >>>> Yes, the mapping failed and should not have been used. But we
> >>>> cannot guarantee that nobody maps the same address with different
> >>>> pages later and then accesses it. We do not flush the TLB when
> >>>> mapping, so the stale entries stay wrong until somebody flushes
> >>>> them.
> >>>>
> >>>> This is based on my limited understanding; I may well be wrong.
> >>>>
> >>> No problem, i also may be wrong.
> >>>
> >>> We have a reserved vmap address space, i.e. via allocator. If we
> >>> fail to setup PTEs. Do you have a real example how, when and whom
> >>> it can be reused?
> >
> > Yes, back when I dug deep into vmalloc, I was already impressed
> > by how well designed this whole vmap logic is. For the users
> > that go through the allocator you are right, the lazy purge
> > covers the reuse. But there is another kind of user: it takes
> > its VA once and then manages it itself. alloc_tag is the
> > example, let me show how it works.
> >
> > At boot:
> >       vm_module_tags =3D execmem_vmap(MODULE_ALLOC_TAG_VMAP_SIZE);
> >       module_tags.start_addr =3D (unsigned long)vm_module_tags->addr;
> >
> > execmem_vmap() is a __get_vm_area_node() over the EXECMEM_MODULE_DATA w=
indow.
> >
> > So the whole tag region is one vm_area, allocated once. It is never ret=
urned:
> > there is no vfree() in its life at all, the area sits in the busy tree =
until reboot.
> >
> > It grows on demand as modules load: module_tags.size tracks how far the=
 reservations reached,
> > vm_module_tags->nr_pages how far the mapping got.
> >
> > For brevity, I'm not going into the code, just describing the concept.
> > When a reservation extends past the mapped region, vm_module_tags_popul=
ate() needs to set up
> > mappings for it.
> >
> > vm_module_tags_populate
> >     alloc_pages...
> >         vmap_pages_range...
> >             fail halfway
> >
> > Even though alloc_tag disables further population when vmap_pages_range=
() fails, it will not
> > attempt to call vmap_pages_range() again later. But some other module m=
ight adopt the same approach
> > to manage its own memory region someday. If that module does not disabl=
e the feature after a
> > vmap_pages_range() failure, a subsequent vmap_pages_range() call could =
trigger the issue I described.
> >
> > So to sum up: callers may grow and shrink their privately reserved addr=
ess range via vmap/vunmap,
> > and we should do our best to support them.
> >
> >>>
> >> OK.
> >>
> >> <snip>
> >> 5.10.2.3 Details of TLB Use
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> >> ...
> >> Subject to the limitations given in the previous paragraph, the proces=
sor may cache a translation for any linear
> >> address, even if that address is not used to access memory. For exampl=
e, the processor may cache translations
> >> required for prefetches and for accesses that result from speculative =
execution that would never actually occur in
> >> the executed code path.
> >> ...
> >> <snip>
> >>
> >> So, TLB has to be flushed.
> >
> > Right. make sense.
> >
> > Let's think about how to fix the issue reported by Sashiko.
>
> Sorry to keep coming back to this one.
>
> I've thought about it some more and wanted to run one idea by you,
> though I'm not fully sure it's the right one:
>
> +void vunmap_range_nokmsan(unsigned long addr, unsigned long end,
> +                         bool can_resched)
> +{
> +
> +       WARN_ON_ONCE(irqs_disabled());
> +
> +       flush_cache_vunmap(addr, end);
> +       __vunmap_range_noflush(addr, end, can_resched);
> +       flush_tlb_kernel_range(addr, end);
> +}
>
> My thinking is that the case the report describes isn't reachable anymore=
.
> kvmalloc() bails out when irqs_disabled() since 693c2e04e3f1, and I could=
n't
> find another in-tree caller doing a gets here with IRQs off.
>
> I'd appreciate your valuable feedback.
>
> Thanks
> Best Regards
> Hao
>
> >
> > Thanks
> > Best Regards
> > Hao
> >
> >>
> >> --
> >> Uladzislau Rezki



--=20
Uladzislau Rezki

