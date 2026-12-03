Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2687D606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 20:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XbIElCNi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgR9c70b7z2xLs;
	Fri, 04 Dec 2026 07:31:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::831" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796329892;
	cv=pass; b=Cj2+NgQpIBklagXd1tUZnpDlPjGJXqE5vK2Zi2sLp0IMWENHDoPdn8AczK/AiaYv1UCYdF112xR6PdlWCSIajVdwskhDqlYqdJrcVMXgJaynmFMPxnMnfHCYo11rMgMcVfnVi7A6UscXRysn01i2umQSl0mBtzPbBItG6k8RBwWEQV4mXYXz0thx94pBUJc09XAp/4hCRuu7JzCqGLlnCD0vQlJSc7rIz0GLjyLqSq3Y7vUr8nrvSAEMMSyETUzNKXWorkcE2G02A4ZkvG+zNH/peuuGohWeuI7NciCDkA/CxjinjLz0YzFnH7tVtHpWStHjPT169F44HM6sAVtfAA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796329892; c=relaxed/relaxed;
	bh=23H1U2P72U/UY7mebnSTp2cr8v2mSvDptFCecZV0KuA=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=CIbvPyCJPWta83kko3n/rb/KXQhfA3S5kVokl+e6Bgpr/EKqktBNNSVIIR5Y55RrKqQHgOR3pgDrfps1GXfA9QVHx+uQYyQ9ev8yklRRl+VkNTBgoMMiCk2jAhzeP2sui5y9xz2OJo0VK2HvXEbZZRTcWQjkr90OZbJzfgLgqih/YUKZ3coqkeKLWaJJKgR23l5GPuJ6rwutBzIlps8dXQR6RzLnRAExKWjBRqSKMC7JKrlPPNkElC/8LB6LxaEj+daR/v1dwEx5O/N625+WdF5A09mzL4qxjymgw8NbPLNckFbCtvP7wg2aqDMLYiKCmhjeFaJTqFidSGCqq6+T+A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XbIElCNi; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::831; helo=mail-qt1-x831.google.com; envelope-from=surenb@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XbIElCNi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::831; helo=mail-qt1-x831.google.com; envelope-from=surenb@google.com; receiver=lists.ozlabs.org)
Received: from mail-qt1-x831.google.com (mail-qt1-x831.google.com [IPv6:2607:f8b0:4864:20::831])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgR9Z40gVz2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 07:31:30 +1100 (AEDT)
Received: by mail-qt1-x831.google.com with SMTP id d75a77b69052e-55df91cf1e0so49821cf.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 12:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796329887; cv=none;
        d=google.com; s=arc-20260327;
        b=GdyWUmI0sYk8OIsXE57faVIQ7XWl5LxEWWgskuiDc4WwtrRqu5OX8+Corfd4KYSJRq
         XjKm8R5gce9xFlsx+BzhjQkl9cWjerJIUy5V9swAg6FB9g8/iMNNPjdm0LCcbSZz9mQ9
         uRnkFDje131MEdLYSuL32VwAd0TgNdQYgBJymt4f+5E7R4QVc61EFJ6P3p8a7LGFrO61
         8DE8WVSn4kM6bkEpSz/XleszeF3WFSUMXVGYBUqnR5KqBphCI4FL1eR50qPsMlfjD2ww
         /FF4zkRXikeM9F26gRPwP1oo/j3IoDlxiuli55S+jhKU5m7O+C22Xuvyb/krNeB/b3Aa
         6Z6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=23H1U2P72U/UY7mebnSTp2cr8v2mSvDptFCecZV0KuA=;
        fh=r7ejKhZhjHt33JAesO75DwL761P6GyxWEph8a47YU/E=;
        b=DDykDsUjQ3zZR0l4zu38bU8ytZWUEHZJze/Ce8GF0zUl6+RhBm/AAxhDVVpzb4UeWN
         xhoVAZ3z7ZlSSksysGHlDhgPW0vYS0+OOYja2V2vMBKPWnpzAsecYc7ypY+q73plne41
         MqwEwmUuuiTALIQuVcI7dKaNPdMY4LE20YjKUC/EW14o+mWFLxZnE/PkdxNjkKf+OpEs
         8hylqOUIZROij3oJ2yk94BJ9PZRxbDuULlJHMJN2ecf+35HeuGGWL+wERCQ+og8z+bGI
         OY7/sQvJBk1+/pxc1bFRJ8CtD6ad2+YnaDjms9hf+z3WBTxOBLtsFI6EzFIw0SPjBnY2
         eXSQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796329887; x=1796934687; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=23H1U2P72U/UY7mebnSTp2cr8v2mSvDptFCecZV0KuA=;
        b=XbIElCNiBZn/krqnTdKo3bK4vCAIc+2PCUxCHGOK11H5KAzDwDw5onMGwR0vvvKSxA
         ylodqUIF0UwKEDK8xk9LXcUXjrQH9WP1URS97nG9XcVo+MHwHYT+hCjqwaG9Wj5vZR2G
         rcmXYO7fNag/f7RzGSob/PD8q3I+7zHZA4VB1XAmqeDJ+0BXIc1jn00i+TgftAhyyUaH
         pVz8TJow4kBNQthNr2ya60VDMf20hVFW3xxAaNbsvc4nm14jjg4mA1Tz+VAZqXcw/Sdv
         QWUqmfuH47+VVmMWeG3wVs2wlj6Et5ohNiVMCOz5IvZpGH1kvNYzhktJyrIHaMnvfspl
         wpAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796329887; x=1796934687;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23H1U2P72U/UY7mebnSTp2cr8v2mSvDptFCecZV0KuA=;
        b=z6WUGh1D4x6s/3invilgZ/WCt0qApw9rl1b+bXH2BaDCb82eYDd+u4i6Zc4HuYWp+v
         R389Yf/uEqlKPfktvUJMrrdP5IDBmGnDemccnftSBZ/35Memyqw2sghiCrgznVEV4HBN
         PEcBhOqScFV6+HCxL5Q62P826+TBs5/aPRABHRgAd7Gfn6Z3V7Q54uVieWwmDBbK4OR4
         ozOHWnwwc+LAHyoGsJNQW8UlvJd55r1GYPwnFzyFFD5/XtiUUwKXXXZgY2VWjsRehZ5x
         NAzKKV1NrQXN5bAH5hQdO20Lx9Doch8pVBwMdCFstzDWZDxEjWovaSdwHyznvqx5uBs8
         jZPQ==
X-Forwarded-Encrypted: i=1; AL+hErFGiGTy76z7Q4lyBigyS0s9dQ3Nu6PeS3qUBfGHK0eE+PdA6rYUdxqTuBDuEKciJTQKXvQx77lH8wNyWO0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+tRX6u8oGD+7dhup6mGVv4ymBMiwBfiAX2HQ4Kz15gywIq9PN3
	WblpKVR0K7EBEvfTglIBTFZE14z+D3b+HMzZb9v0hHKWpyONeNFBmt1t27dGNmqL3ZiTBZHfDeX
	7I1uBrNE3BLEM9bHgSRJy5yiRkRS8mVvLuzAs8Y2o
X-Gm-Gg: AZFdTZeT9BEJxttTtWISmfiwWcp350aBglA/dotKVO0s3nsvNcr9S9TbCEJ348YQFH1
	G0CPxHaE77OH+FddSUXvQUIIwN0QiMa9x1yW0Mu8jInLvzJa0nw0meoIXUo7ILMtLqkDx4xt/75
	8c34hWf0oyoPWuoEDLfiBTkPr2W/2E8ysV3GigoLeEAQbM1qHN/1t/JIpj45S+HP6T2idD+9lHM
	cVhTiKVP5DANE7W3PZjKwMWik5/+iYcY7JfvoDF0VMFRVQY+lQfaqM7SfQQzCJD7tJNWyvxIBny
	/7C/4DHpGLc6P9iZef+r88rpDI5NH5Ii2YlPHYGnDlyzjzCKiFI9xtyjrcMJx/BfobCoXvMUymP
	RIbAcgIyVxf3QELSD5EGncM5RLfDC1ibVIJaqIoJcjHNwRfGmdWfN3aHEOEjtcZYXeyTS5m5kER
	xwbnR6TEg1bR+qolsaVR5isQqnX+A=
X-Received: by 2002:a05:622a:4008:b0:536:78de:775f with SMTP id
 d75a77b69052e-55e3406c901mr3397521cf.15.1796329885958; Thu, 03 Dec 2026
 12:31:25 -0800 (PST)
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
References: <20261116071325.263682-1-hao.ge@linux.dev> <20261116071325.263682-3-hao.ge@linux.dev>
 <CAJuCfpHOZS6mp_no3wKmU3-S4HKspnbriUw8Mwtxf3nmw0-pfw@mail.gmail.com>
 <CAJuCfpFv=sCeib+SDWJNW6oqbNnhT+m3YjnfKh8jNkquzuYORg@mail.gmail.com>
 <793d63ff-c48b-431d-8a2a-4044feb45721@linux.dev> <81b05a10-1b20-4132-8cc6-c71b88f21414@linux.dev>
 <b63bc354-0f29-49fb-84ec-313bf4283360@linux.dev> <72aa22d6-9212-4778-9657-c52bdca3f159@linux.dev>
In-Reply-To: <72aa22d6-9212-4778-9657-c52bdca3f159@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Thu, 3 Dec 2026 12:31:14 -0800
X-Gm-Features: Aa3M54oR41XV0ecuPFhwYgNHuyDr6aNwxKXfxTVIAgFhlbF4E0oYS8NKqxfw9oI
Message-ID: <CAJuCfpG=ukze-0tftJJAXhBHuVnRYkG18tXXygMM9rNBCTcaOA@mail.gmail.com>
Subject: Re: [PATCH v5 02/11] mm/kmsan: undo the shadow mapping when the
 origin mapping fails
To: Hao Ge <hao.ge@linux.dev>
Cc: Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Alexander Potapenko <glider@google.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, linux-mm@kvack.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 5:00=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/11/25 16:20, Hao Ge wrote:
> > Hi Suren
> >
> >
> > On 2026/11/23 18:15, Hao Ge wrote:
> >>
> >>
> >> On 2026/11/23 16:12, Hao Ge wrote:
> >>> Hi Suren
> >>>
> >>> On 2026/11/21 05:49, Suren Baghdasaryan wrote:
> >>>> On Fri, Nov 20, 2026 at 9:14=E2=80=AFPM Suren Baghdasaryan <surenb@g=
oogle.com> wrote:
> >>>>>
> >>>>> On Mon, Nov 16, 2026 at 7:13=E2=80=AFAM Hao Ge <hao.ge@linux.dev> w=
rote:
> >>>>>>
> >>>>>> kmsan_vmap_pages_range_noflush() first maps the shadow pages and t=
hen
> >>>>>> the origin pages. If the second mapping fails, the first one is le=
ft
> >>>>>> mapped, and the callers do not roll it back. The next vmap of the
> >>>>>> same metadata range hits the stale PTEs again and fails with a
> >>>>>> WARN_ON() and -EBUSY in vmap_pages_pte_range().
> >>>>>>
> >>>>>> Undo the shadow mapping on that error path, the same way
> >>>>>> kmsan_ioremap_page_range() cleans up after a partial failure.
> >>>>>> __vunmap_range_noflush() only clears the PTEs; nothing has touched
> >>>>>> the shadow mapping, so no TLB flush is needed.
> >>>>
> >>>> After a second thought, kmsan_ioremap_page_range() does not skip TLB
> >>>> flushing. __vunmap_range_noflush() comment at
> >>>> https://elixir.bootlin.com/linux/v7.4-rc1/source/mm/vmalloc.c#L497
> >>>> says:
> >>>>
> >>>> The caller is responsible for calling flush_cache_vmap() before
> >>>> calling this function, and flush_tlb_kernel_range after it has
> >>>> returned successfully ...". There are no mentions of guarantees that
> >>>> mapped PTEs require explicit access to be cached. Please double-chec=
k
> >>>> if this is safe.
> >>>
> >>> That's a subtle detail. I've looked up the relevant documentation.
> >>> You are right, and my "no TLB flush is needed" was wrong.
> >>>
> >>> The Arm "Learn the architecture" AArch64 memory management guide says=
 it
> >>> in "TLBs and Changing translations":
> >>>
> >>> https://support.arm.com/documentation/101811/0106/TLBs-and-Changing-t=
ranslations
> >>>
> >>> If you change a translation table entry, or the controls that affect =
how entries
> >>> are interpreted, then you need to invalidate the affected entries in =
the TLB. If
> >>> you do not invalidate those entries, then the processor might continu=
e to use the
> >>> old translation.
> >>>
> >>> The undo changes the shadow PTEs, so the TLB has to be invalidated.
> >>>
> >>> I also checked the Arm Architecture Reference Manual:
> >>> https://support.arm.com/documentation/ddi0487/md/-Part-D-The-AArch64-=
System-Level-Architecture/-Chapter-D8-The-AArch64-Virtual-Memory-System-Arc=
hitecture/-D8-16-Translation-Lookaside-Buffers
> >>> rule R SQBCS:
> >>>
> >>> If a stage of translation is enabled for a translation regime that is=
 not out-of-context,
> >>> any translation table entry for that stage that does not cause a Tran=
slation fault,
> >>> an Address size fault, or an Access flag fault is permitted to be cac=
hed in a TLB or
> >>> intermediate TLB caching structure as the result of an explicit or sp=
eculative access.
> >>>
> >>> So it may already be cached by speculative access even if there was n=
o explicit access.
> >>>
> >>> For the kernel side,  Documentation/core-api/cachetlb.rst
> >>> https://elixir.bootlin.com/linux/v7.4-rc1/source/Documentation/core-a=
pi/cachetlb.rst
> >>> says that The "TLB" is abstracted under Linux as something the cpu us=
es to cache
> >>> virtual-->physical address translations obtained from the software pa=
ge tables.
> >>> Meaning that if the software page tables change, it is possible for s=
tale translations
> >>> to exist in this "TLB" cache. Therefore when software page table chan=
ges occur, the kernel will
> >>> invoke one of the following flush methods _after_ the page table chan=
ges occur:
> >>>
> >>> The condition there is the page table change, not whether the range w=
as accessed.
> >>>
> >>> Likewise, I believe flush_cache_vmap() is also required.
> >>> The sequence in cachetlb.rst is
> >>> flush_cache_range()
> >>> change_range_of_page_tables()
> >>> flush_tlb_range()
> >>> so the cache flush has to happen before the unmap.
> >>> This is exactly the contract that the __vunmap_range_noflush() commen=
t you quoted spells out,
> >>> the caller is responsible for calling flush_cache_vmap() before the c=
all and flush_tlb_kernel_range()
> >>> after it.
> >>>
> >>> The code will do:
> >>>
> >>> --- a/mm/kmsan/shadow.c
> >>> +++ b/mm/kmsan/shadow.c
> >>> @@ -258,6 +258,13 @@ int kmsan_vmap_pages_range_noflush(unsigned long=
 start, unsigned long end,
> >>>                                             o_pages, page_shift);
> >>>         kmsan_leave_runtime();
> >>>         if (mapped) {
> >>> +               /* Undo the shadow mapping set up above. */
> >>> +               flush_cache_vmap(shadow_start, shadow_end);
> >>
> >> Sorry, this should be flush_cache_vunmap.
> >>
> >>> +               kmsan_enter_runtime();
> >>> +               __vunmap_range_noflush(shadow_start, shadow_end,
> >>> +                                      gfpflags_allow_blocking(gfp_ma=
sk));
> >>> +               kmsan_leave_runtime();
> >>> +               flush_tlb_kernel_range(shadow_start, shadow_end);
> >>>                 err =3D mapped;
> >>>                 goto ret;
> >>>         }
> >>>
> >>> Thanks a lot for catching this, I learned quite a bit about the TLB
> >>> along the way.
> >>>
> >
> > Let's revisit this. Unless I'm missing something, the unmap counterpart=
,
> > kmsan_vunmap_range_noflush(), appears to be missing its TLB flush.
> >
> > Taking vmalloc as the example:
> >
> > vmalloc
> >     __vmalloc_area_node()
> >         vmap_pages_range()
> >             vmap_pages_range_noflush()
> >                 kmsan_vmap_pages_range_noflush()
> >                   installs the shadow/origin and flushes
> >                   their TLB at the tail /* flushed */
> >
> > vfree
> >     remove_vm_area
> >         free_unmap_vmap_area
> >             vunmap_range_noflush /*shadow/origin PTEs cleared,
> >                                  no TLB flush */
> >             free_vmap_area_noflush() /* area -> lazy list
> >
> >     ... later, when the lazy list is settled:
> >     __purge_vmap_area_lazy
> >         flush_tlb_kernel_range(start, end);
> >         /* no shadow/origin tlb flush */
> >
> > So unlike the normal paths, KMSAN performs the TLB flush when the range
> > is reused and re-mapped, rather than flushing it immediately after unma=
p.
> >
> > I'm not sure this is safe. Reading the documentation, this should not b=
e safe,
> > perhaps I have misinterpreted the documentation.
> > If this was intentional, maybe a TLB flush is not required here, but if=
 so I would
> > expect it in the purge instead, together with the main range. After all=
, vmalloc is
> > frequently called, and lazy TLB flushing is an existing optimization fo=
r vmalloc.
>
> Update this point. While the logic is shown here, this change is not pres=
ent in v6.
> I originally expected this to be relatively straightforward, so I've spen=
t the past
> few days working on it. The code change is not large.
>
> However, I've noticed one subtle detail about the x86 TLB.
>
> static void init_flush_tlb_info(struct flush_tlb_info *info,
>                                 struct mm_struct *mm,
>                                 unsigned long start, unsigned long end,
>                                 unsigned int stride_shift, bool freed_tab=
les,
>                                 u64 new_tlb_gen)
> {
>         /*
>          * If the number of flushes is so large that a full flush
>          * would be faster, do a full flush.
>          */
>         if ((end - start) >> stride_shift > tlb_single_page_flush_ceiling=
) {
>                 start   =3D 0;
>                 end     =3D TLB_FLUSH_ALL;
>         }
>
>         info->start             =3D start;
>         info->end               =3D end;
>         info->mm                =3D mm;
>         info->stride_shift      =3D stride_shift;
>         info->freed_tables      =3D freed_tables;
>         info->new_tlb_gen       =3D new_tlb_gen;
>         info->initiating_cpu    =3D smp_processor_id();
>         info->trim_cpumask      =3D 0;
> }
>
> On x86, when we call flush_tlb_kernel_range, a full TLB flush will be per=
formed
> if the range exceeds tlb_single_page_flush_ceiling (which defaults to 33)=
.
>
> void kmsan_flush_tlb_range(unsigned long start, unsigned long end)
> {
>
>         flush_tlb_kernel_range(vmalloc_shadow(start), vmalloc_shadow(end)=
);
>         flush_tlb_kernel_range(vmalloc_origin(start), vmalloc_origin(end)=
);
> }
>
> @@ -2447,6 +2448,7 @@ static bool __purge_vmap_area_lazy(unsigned long st=
art, unsigned long end,
>
>         if (nr_purge_nodes > 0) {
>                 flush_tlb_kernel_range(start, end);
>                 kmsan_flush_tlb_range(start, end);
>
> If the lazy region being purged actually exceeds 33 pages, we will end up=
 issuing three consecutive
> full TLB flushes, two of which are unnecessary. I still need to think abo=
ut how to optimize this,
> so I will defer this part for now.

Hi Hao,
Sorry for not replying sooner. I myself is not an expert in this, so
had to do my own research a bit.
I think KMSAN gets away with this by flushing TLBs during the next
allocation inside kmsan_vmap_pages_range_noflush() (even though it's
called _noflush it actually executed TLB flushes at [1]). I think this
works because KMSAN shadow/origin backing pages are never returned to
the buddy allocator; they are effectively carved out. So, I think a
stale TLB entry sitting around after vfree() won't cause aliasing
issues and in a normal vmalloc -> vfree -> vmalloc cycle all CPUs see
the new shadow/origin PTEs before the new VAs are accessed. Again,
this is based on my limited research and understanding. I could not
find any discussion about this on the mailing list to confirm.
Thanks,
Suren.

[1] https://elixir.bootlin.com/linux/v7.4-rc2/source/mm/kmsan/shadow.c#L264


>
> That said, it has been a really good learning process for me.
>
> Thanks
> Best Regards
> Hao
>
> >
> > Would you mind taking a look at this concern, or letting me know who I =
could ask?
> > This would be a good opportunity for me to brush up on my TLB knowledge=
, and I would
> > greatly appreciate your input.
> >
> > Thanks
> > Best Regards
> > Hao
> >
> >>> Thanks
> >>> Best Regards
> >>> Hao
> >>>>
> >>>>>>
> >>>>>> Fixes: 47ebd0310e89 ("mm: kmsan: handle alloc failures in kmsan_vm=
ap_pages_range_noflush()")
> >>>>>> Cc: stable@vger.kernel.org
> >>>>>> Suggested-by: Suren Baghdasaryan <surenb@google.com>
> >>>>>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> >>>>>
> >>>>> Reviewed-by: Suren Baghdasaryan <surenb@google.com>
> >>>>>
> >>>>>> ---
> >>>>>>  mm/kmsan/shadow.c | 5 +++++
> >>>>>>  1 file changed, 5 insertions(+)
> >>>>>>
> >>>>>> diff --git a/mm/kmsan/shadow.c b/mm/kmsan/shadow.c
> >>>>>> index 0c88d89bf0d6..212449db34a1 100644
> >>>>>> --- a/mm/kmsan/shadow.c
> >>>>>> +++ b/mm/kmsan/shadow.c
> >>>>>> @@ -258,6 +258,11 @@ int kmsan_vmap_pages_range_noflush(unsigned l=
ong start, unsigned long end,
> >>>>>>                                             o_pages, page_shift);
> >>>>>>         kmsan_leave_runtime();
> >>>>>>         if (mapped) {
> >>>>>> +               /* Undo the shadow mapping set up above. */
> >>>>>> +               kmsan_enter_runtime();
> >>>>>> +               __vunmap_range_noflush(shadow_start, shadow_end,
> >>>>>> +                                      gfpflags_allow_blocking(gfp=
_mask));
> >>>>>> +               kmsan_leave_runtime();
> >>>>>>                 err =3D mapped;
> >>>>>>                 goto ret;
> >>>>>>         }
> >>>>>> --
> >>>>>> 2.25.1
> >>>>>>

