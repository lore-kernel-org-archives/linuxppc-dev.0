Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A47606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 16:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M+Kjl0su
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfjzH5KcPz3bSy;
	Thu, 03 Dec 2026 03:35:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::831" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796229307;
	cv=pass; b=HbtB7j7ffLgv9WnC6Ch7eIbUvpEc3oy+QMinJqlkzjvi+ITZO0WQm9ZPlX6l8WJYZ6QW5lg9JCZMgWcY970uo71aAHF5NHj9c+7qo2eWW9RRjnAANl7+ziJjcOeSVgTA3kXF++CZZ7AEgRdQnJQJ4qzejVPtA2NDbaxmMn3XwptTrBYGMaSFOS4XUf6B41TakffzuQP5zrE9MHM++YGU2LpGaEeAA1w5F3PBCRf6Jd/eR0MMDcuc2gdjHrIMeMwfoK4IT0wo8uXI88QqF796ql1E4kqM91+sL1y2Eb1pwa9cVTr4UzNI02saTuPo4QT8CcWY6OjtbuB5xHmw35pfZw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796229307; c=relaxed/relaxed;
	bh=+j+RWs/iCou086J/9q+9FttrSIlG1Nc8dwgXnulpmqs=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=YQGqlXRu9TCDr4NRULTqg/xBlj/w1+rcx+GkCn5Z0sVmNGa1NOiyGjAqyQ1Z7+Sw8ebBkuqa/VgsIbRGmFZcisczOtSCUF6zYuSK+qgCTZu7Q0FJiut9VirS9qpQzUF3KkY5YZx/w09GtUyhKGqO/GYenzGbgzGIJbVLgiI6RP1ehbG3F6XjRV2A+kl7UV8+DZRxXd+5XDxskE0o/Ei6Ly2E6rnS7gQ3OKqpVps/VBo30EnwS2pCQVk3oicfGtnWXevE7zAZF48BlkPikYzoiWl1HCeDjspCYfXivcn1hjZ2x3Vuf8trd135uCSFxzG5uCvfHVMnn+egB5pYP3HoLw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M+Kjl0su; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::831; helo=mail-qt1-x831.google.com; envelope-from=surenb@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M+Kjl0su;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::831; helo=mail-qt1-x831.google.com; envelope-from=surenb@google.com; receiver=lists.ozlabs.org)
Received: from mail-qt1-x831.google.com (mail-qt1-x831.google.com [IPv6:2607:f8b0:4864:20::831])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfjzG4yTSz30WT
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 03:35:06 +1100 (AEDT)
Received: by mail-qt1-x831.google.com with SMTP id d75a77b69052e-55c7445cf85so275121cf.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 08:35:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229303; cv=none;
        d=google.com; s=arc-20260327;
        b=EDWs0/9uF3Uiw+zvCtDbJ/H1cXaTdXVmc84Bn42QaqQjMaHMSHxw9uwdqwmrGOL0jr
         0lwEYGQdPCDU7YzU9rFMLP4F6q14E1vZsULKb8+hgYhVXf/bxgt9ymkVwSSV3i9RAPc3
         1hsfhP/TCETovdAsky2x+jY8IoOEx0nHzrNq8AL7mJeu7zo8jHi0Ub5Df0w8/8LjDwwa
         Z+pQuqIUnTjBCoqEJXP2PgV0RxOe+MSbbGjfJVtXW7sW1KrqVxMA9dn1RTe6Eej/I+nN
         TMzG8jrw/yuVvyDPMvZOn2uf6FMwUWFWYBXr5EBdonH5tTW2L8DCnrdVfNtjjau+RlnC
         rM7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+j+RWs/iCou086J/9q+9FttrSIlG1Nc8dwgXnulpmqs=;
        fh=PARdRxKnmRjovnyZaiZfKvL9btmYeLkGYy0J7dQes74=;
        b=UD1yJ7sTjlLBpWnw7qoqS89Q9nwPxvz2dxzrN7JUPDmaWGSXFLfQZZC6VYyYawGA47
         W0nKHbWCpfXp+BaMLberuOIEAvCCX78I7ZJ8bbpPSxKicxPUACqhUg4mwbciqzuCKsmS
         mkXp2agKH3f7JBbCuxjhzaZ6rbSseQAqn50HdGDitGJNeEHXwGVHGDTkI9dUMz4yoeo/
         zOoZhY4RnT5WHiO92pMJLeez+s28eOUk4i8fEBiKtKtOU08IYaHBtJLbt/023IN6kM8N
         wEq7+DCvO5zz4GfofvxQFPXYdlnzq+hyMdhtPCCVWFIBZ3pgraMiabQlPu6m2Zdhl2Y1
         CPPw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229303; x=1796834103; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+j+RWs/iCou086J/9q+9FttrSIlG1Nc8dwgXnulpmqs=;
        b=M+Kjl0suQh4YwnyzOGETbqeLSBvmWw2p5RKNHNaknky/YSMLzADxHa0jI8P3jUUvV2
         oIw3zaqroCE/O4YcOIcNk7OeOnmj/lq/egP/wug+BHO7wIeYID3gzC2BsLYombqdXys9
         X9hzEG/7uZXI0PEux6JsWa/I0XQVPxJFTBq7zABGlCPp8BeaKMWX3CwVGc4II4zxFBK1
         QkxCP7RCCBoaU00CV2LkYqnW8C2glrK1YWER5noyskZoJCpefOKxVxlrFPTAyd3ZCpJW
         BCRJ9Ggc0qbtqAO61BzDqrIlVVguKW/MaVJC0Z+pU/kjoKPnk+n7vEW+JEPKb8p0Pzhm
         Dqng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229303; x=1796834103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+j+RWs/iCou086J/9q+9FttrSIlG1Nc8dwgXnulpmqs=;
        b=bYjn81QdSFbd//JdAY54Zq8k9qiZFOszGRoCDE0SZs4PX+XSeNk7L2yMwHSHKCiXkS
         nCaapEIu2D4hWLBYDbLabN0PnJAsncchRpEitxEv3Lz+DMN2XIVNI7L6PG5ENqBfBZMf
         EYoQ32SQ6bCP3oLgnHgqdF+srlX4xSzTTVNXlFjPB6Z81MBAWU4UoWfQPbprLt7jGryW
         oG1kgadFmJEwmzHLRC2eSpefQPWABZi0wJ26LNCDZfCcPWWjkOEg3sllpIPsUu/MfFIj
         I8ZHUdD1Gsap7n7pNCRAgLN0QTnv3sGVqMTfDF7WRDWWSbYdB8ObRrZzoeCcSnKD6/48
         zAGg==
X-Forwarded-Encrypted: i=1; AL+hErG6jKeY1MUPb1engTYoiYwCz0mE5e3WNfAO9YPrJY62NeIEkWSGiuLWrc6E+5CdtG2UWP7txn8YrQvQ5lo=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8v+9KLfr0IU6KL0L3kOcABRPimH9Gzp5NrQfPwC3P87xyMHMvu
	cE92Uq0Npw4O5oSTPAArG//rK2LCwiLT65dsEVnD/3rWygBg91tKFUcYq7dc1wju9R/fUj6hMKC
	gdiHPzVp2a91o4rKbLn90KiegjRMjkKjOIAtJ4/xt
X-Gm-Gg: AZFdTZfw4q7OHrydgBwArUFQdxl3NjtN3rhVeVZlFuPGkIQhraJk+uW2xN2oPcRL20M
	GHTLmumBgyCr2AqbhxqGKQsZD5VGFEY9gyzMP9vHM/CuXWBL62hKtKGvFcPHvj6jA3hyof59Mhl
	dVH5GUSoPuG5q39/pCJmwVNxt7UU/zwU5a6pEenkCFvmoe9+F0KXoOtWTtIRnrG4get5+MgwkDg
	YHg8y4fcguz2D0FmYeLOMfh2g5uKAja8GmzNPfZqk9DTFJFAqKVI65KNpaYdi9srG9QFnuOwSXr
	bV0Qnfcg6gRJCcLVot8owa3Rlwpe8VyzjDBw+HrP3vbrq4YYBbzQLmbbjj3xAIS/XLU23kzF8Vk
	bkcHF4EFabHAOa9pnZfu29UTiKktrDMF6+f7aLcehTD6qHBzYfnzttUEFb6lAEmMoaTSLH7YHNt
	NuIDe2EJBgeKRS8cjT4kwdV4urtKGc2UtIfXvGa1pZHnkB1a1L
X-Received: by 2002:a05:622a:4111:b0:530:e335:4ef with SMTP id
 d75a77b69052e-55e16b02d8bmr20244811cf.2.1796229301873; Wed, 02 Dec 2026
 08:35:01 -0800 (PST)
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
References: <20261116071325.263682-1-hao.ge@linux.dev> <20261116071325.263682-7-hao.ge@linux.dev>
 <CAJuCfpEZ15zhoBsHuO1CD2JpYOQ5SrjOaZ_RkR=y8Gne557qMQ@mail.gmail.com> <a6e5f5e3-5d77-4fee-9287-cf37de34f1a6@linux.dev>
In-Reply-To: <a6e5f5e3-5d77-4fee-9287-cf37de34f1a6@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 2 Dec 2026 08:34:50 -0800
X-Gm-Features: Aa3M54p9vEDzI4XeeQofI5khjgDi7oVEs1Q2patjfgCd7M_l7q7XyT7f3mQaJx0
Message-ID: <CAJuCfpHt2SKhvRB--eT8-b4o+_dnqvGjgbrkDv6n+rscB0iacA@mail.gmail.com>
Subject: Re: [PATCH v5 06/11] mm/vmalloc: undo what vmap_page_range() mapped
 on failure
To: Hao Ge <hao.ge@linux.dev>
Cc: Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Alexander Potapenko <glider@google.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 12:36=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/11/21 06:29, Suren Baghdasaryan wrote:
> > On Mon, Nov 16, 2026 at 7:14=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote=
:
> >>
> >> ioremap and arch setup code map their ranges with vmap_page_range().
> >> When the walk fails half way, or the KMSAN metadata fails after the
> >> walk, the ptes installed so far stay behind. The caller frees the
> >> vm_area on the error path, so the next mapping that lands on the same
> >> range trips the BUG() in vmap_pte_range().
> >>
> >> vmap_range_noflush() now takes a mapped_end argument that the walk
> >> levels advance as they install, and vmap_pte_range() BUG()s before
> >> it installs over a pte that is already set. The ptes below mapped_end
> >> are therefore all ours, while a pte above it can only have been put
> >> there by somebody else, for example when the caller's range overlaps
> >> an existing mapping. On a walk failure the undo is limited to
> >> [addr, mapped_end), going further would clear ptes that are not
> >> ours. If the walk completed and only the KMSAN metadata failed, the
> >> whole range was installed by this call and all of it is undone.
> >>
> >> All callers are sleepable, the teardown passes can_resched =3D true.
> >>
> >> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> >> ---
> >>  mm/vmalloc.c | 52 +++++++++++++++++++++++++++++++++++++++------------=
-
> >>  1 file changed, 39 insertions(+), 13 deletions(-)
> >>
> >> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> >> index d99d7710e1ba..5c1eacc2a0ac 100644
> >> --- a/mm/vmalloc.c
> >> +++ b/mm/vmalloc.c
> >> @@ -117,7 +117,8 @@ static __always_inline unsigned long vmap_set_ptes=
(pte_t *ptep,
> >>
> >>  static int vmap_pte_range(pmd_t *pmd, unsigned long addr, unsigned lo=
ng end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask)
> >> +                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask,
> >> +                       unsigned long *mapped_end)
> >>  {
> >>         pte_t *pte;
> >>         u64 pfn;
> >> @@ -143,6 +144,7 @@ static int vmap_pte_range(pmd_t *pmd, unsigned lon=
g addr, unsigned long end,
> >>
> >>                 size =3D vmap_set_ptes(pte, addr, end, pfn, prot, max_=
page_shift);
> >>                 nr_pages =3D PFN_DOWN(size);
> >> +               *mapped_end =3D addr + size;
> >>         } while (pte +=3D nr_pages, pfn +=3D nr_pages, addr +=3D size,=
 addr !=3D end);
> >>
> >>         lazy_mmu_mode_disable();
> >> @@ -188,7 +190,8 @@ static int vmap_try_huge_pmd(pmd_t *pmd, unsigned =
long addr, unsigned long end,
> >>
> >>  static int vmap_pmd_range(pud_t *pud, unsigned long addr, unsigned lo=
ng end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask)
> >> +                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask,
> >> +                       unsigned long *mapped_end)
> >>  {
> >>         pmd_t *pmd;
> >>         unsigned long next;
> >> @@ -203,10 +206,12 @@ static int vmap_pmd_range(pud_t *pud, unsigned l=
ong addr, unsigned long end,
> >>                 if (vmap_try_huge_pmd(pmd, addr, next, phys_addr, prot=
,
> >>                                         max_page_shift)) {
> >>                         *mask |=3D PGTBL_PMD_MODIFIED;
> >> +                       *mapped_end =3D next;
> >>                         continue;
> >>                 }
> >>
> >> -               err =3D vmap_pte_range(pmd, addr, next, phys_addr, pro=
t, max_page_shift, mask);
> >> +               err =3D vmap_pte_range(pmd, addr, next, phys_addr, pro=
t,
> >> +                                    max_page_shift, mask, mapped_end)=
;
> >>                 if (err)
> >>                         break;
> >>         } while (pmd++, phys_addr +=3D (next - addr), addr =3D next, a=
ddr !=3D end);
> >> @@ -245,7 +250,8 @@ static int vmap_try_huge_pud(pud_t *pud, unsigned =
long addr, unsigned long end,
> >>
> >>  static int vmap_pud_range(p4d_t *p4d, unsigned long addr, unsigned lo=
ng end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask)
> >> +                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask,
> >> +                       unsigned long *mapped_end)
> >>  {
> >>         pud_t *pud;
> >>         unsigned long next;
> >> @@ -260,10 +266,12 @@ static int vmap_pud_range(p4d_t *p4d, unsigned l=
ong addr, unsigned long end,
> >>                 if (vmap_try_huge_pud(pud, addr, next, phys_addr, prot=
,
> >>                                         max_page_shift)) {
> >>                         *mask |=3D PGTBL_PUD_MODIFIED;
> >> +                       *mapped_end =3D next;
> >>                         continue;
> >>                 }
> >>
> >> -               err =3D vmap_pmd_range(pud, addr, next, phys_addr, pro=
t, max_page_shift, mask);
> >> +               err =3D vmap_pmd_range(pud, addr, next, phys_addr, pro=
t,
> >> +                                    max_page_shift, mask, mapped_end)=
;
> >>                 if (err)
> >>                         break;
> >>         } while (pud++, phys_addr +=3D (next - addr), addr =3D next, a=
ddr !=3D end);
> >> @@ -302,7 +310,8 @@ static int vmap_try_huge_p4d(p4d_t *p4d, unsigned =
long addr, unsigned long end,
> >>
> >>  static int vmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned lo=
ng end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask)
> >> +                       unsigned int max_page_shift, pgtbl_mod_mask *m=
ask,
> >> +                       unsigned long *mapped_end)
> >>  {
> >>         p4d_t *p4d;
> >>         unsigned long next;
> >> @@ -317,10 +326,12 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned l=
ong addr, unsigned long end,
> >>                 if (vmap_try_huge_p4d(p4d, addr, next, phys_addr, prot=
,
> >>                                         max_page_shift)) {
> >>                         *mask |=3D PGTBL_P4D_MODIFIED;
> >> +                       *mapped_end =3D next;
> >>                         continue;
> >>                 }
> >>
> >> -               err =3D vmap_pud_range(p4d, addr, next, phys_addr, pro=
t, max_page_shift, mask);
> >> +               err =3D vmap_pud_range(p4d, addr, next, phys_addr, pro=
t,
> >> +                                    max_page_shift, mask, mapped_end)=
;
> >>                 if (err)
> >>                         break;
> >>         } while (p4d++, phys_addr +=3D (next - addr), addr =3D next, a=
ddr !=3D end);
> >> @@ -329,7 +340,7 @@ static int vmap_p4d_range(pgd_t *pgd, unsigned lon=
g addr, unsigned long end,
> >>
> >>  static int vmap_range_noflush(unsigned long addr, unsigned long end,
> >>                         phys_addr_t phys_addr, pgprot_t prot,
> >> -                       unsigned int max_page_shift)
> >> +                       unsigned int max_page_shift, unsigned long *ma=
pped_end)
> >>  {
> >>         pgd_t *pgd;
> >>         unsigned long start;
> >> @@ -346,11 +357,12 @@ static int vmap_range_noflush(unsigned long addr=
, unsigned long end,
> >>         BUG_ON(addr >=3D end);
> >>
> >>         start =3D addr;
> >> +       *mapped_end =3D addr;
> >>         pgd =3D pgd_offset_k(addr);
> >>         do {
> >>                 next =3D pgd_addr_end(addr, end);
> >>                 err =3D vmap_p4d_range(pgd, addr, next, phys_addr, pro=
t,
> >> -                                       max_page_shift, &mask);
> >> +                                       max_page_shift, &mask, mapped_=
end);
> >>                 if (err)
> >>                         break;
> >>         } while (pgd++, phys_addr +=3D (next - addr), addr =3D next, a=
ddr !=3D end);
> >> @@ -364,18 +376,32 @@ static int vmap_range_noflush(unsigned long addr=
, unsigned long end,
> >>  int vmap_page_range(unsigned long addr, unsigned long end,
> >>                     phys_addr_t phys_addr, pgprot_t prot)
> >>  {
> >> +       unsigned long mapped_end =3D addr;
> >>         int err;
> >>
> >>         if (WARN_ON_ONCE(!PAGE_ALIGNED(addr) || !PAGE_ALIGNED(end)))
> >>                 return -EINVAL;
> >>
> >>         err =3D vmap_range_noflush(addr, end, phys_addr, pgprot_nx(pro=
t),
> >> -                                ioremap_max_page_shift);
> >> -       if (!err)
> >> +                                ioremap_max_page_shift, &mapped_end);
> >> +       if (err) {
> >> +               /* Undo the part the walk installed before it failed. =
*/
> >> +               if (mapped_end > addr)
> >> +                       __vunmap_range_noflush(addr, mapped_end, true)=
;
> >> +       } else {
> >>                 err =3D kmsan_ioremap_page_range(addr, end, phys_addr,=
 prot,
> >>                                                ioremap_max_page_shift)=
;
> >> -       if (!err)
> >> -               flush_cache_vmap(addr, end);
> >> +               if (err) {
> >> +                       /*
> >> +                        * Only the KMSAN metadata failed, the walk ma=
pped
> >> +                        * the whole range. Undo it all. The callers a=
re
> >> +                        * ioremap and arch setup code, always sleepab=
le.
> >> +                        */
> >> +                       __vunmap_range_noflush(addr, end, true);
> >> +               } else {
> >> +                       flush_cache_vmap(addr, end);
> >
> > This again skips TLB flushing after __vunmap_range_noflush(). I'm not
> > sure that's ok even if there was no explicit access.
>
> I haven't forgotten this issue; I've been reviewing relevant materials re=
cently.
> I think I can answer this now.
>
> You're right, calling __vunmap_range_noflush() unconditionally like this =
is unsafe.
> A translation table entry may be cached in the TLB as the result of a spe=
culative
> access, so we cannot tell that the range is not in the TLB,
>
> I'm still polishing v6. Thanks for spotting this one, you saved me from p=
lanting another
> landmine!

My pleasure. Looking forward to v6.

>
> Thanks
> Best Regards
> Hao
>
> >
> >> +               }
> >> +       }
> >>
> >>         return err;
> >>  }
> >> --
> >> 2.25.1
> >>

