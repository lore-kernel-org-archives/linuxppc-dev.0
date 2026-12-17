Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A88F606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 11:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6OP4V0N
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqpXJ1Zypz3bl5;
	Thu, 17 Dec 2026 22:31:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::330" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797507104;
	cv=pass; b=oLUEn8DEYipDYSJtkdmKB/UxWkcOpExRsaE0gkZ77HI7AxuylnqlTRHnjq8jsfyP58s7CmzV8jPIMOWsEZyE3SXya8nvtcrHATugs26MZCpQfPJBopjTrxuR4kYOgaR9CcnJ5EZz/8VL7zb7fuAklr97LNiN77UqP4QHTpYN1qJcO0nTEVSnXem37fpMLBCf8IKmDyTf1GNLC8a64bP/743L0e0He2Fn6DyMblKXBelo45ru3sz7i5UJuFz8Pft7h8O62z+502XuVTKrIIzwCvONZpo3TQ7xOjvW17WJ1862auLxkCwvtWQxUjaz+xLwqNBmJoID7MqoTotB5h/JPA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797507104; c=relaxed/relaxed;
	bh=Axu+8+EkHe+lPV+pIfGL+2dRJP33j90ZzMyycMmuZz8=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Y4yCiKKSgQ13z+KveyzFQPT7yMUcrVWPysxw1Vx27r6YHRtDwPqQGOHqXPCb5qNuxUB4OfHFPXGYXwFARjA0mUUWtGOnP4TCDGqZUD3pmc2OK2Rs3v3spCFs4aoNT0sQu7EwJrBo9HNvechzZD+FfNVqk+TskhTpjQX7OCpEEtkDXWFWe7dhBXVDiYxWmz7366FQLsFFtGJRP3Zki6fisWMHxKEFCq7SXmhhGqZ3GD1WVoJmHUQqRPxibajL4dRWrTYqY6dE1w5lLMr4ev2dJudadQ4gLjTO50DdaXWGUxPjsckiQVc3hTE1R9bZYFD4OpCLXWmMSLmoH8gGySCsRA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6OP4V0N; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com; envelope-from=shyckless@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6OP4V0N;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com; envelope-from=shyckless@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com [IPv6:2a00:1450:4864:20::330])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqpXH1jK7z3bjb
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 22:31:42 +1100 (AEDT)
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso6090835e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 03:31:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507100; cv=none;
        d=google.com; s=arc-20260327;
        b=gtkWGVhHMji0D/scHQIexAhvG6T1sDlbC2P81hEpIIhmfshuRO8k/UYgmlR5cE0Sps
         58NtHgyw8zi5Epne6GwgfQsX5aNi/soLA3VhACciJFeVKJS8aLJ4+p5xb/6Y3Z71t+PH
         CAoasGkuJej0n5G4fdey3MxI+Q5mkQv6BJcJsbWjQOV2GfD0f1XAa+YNCUfCGWFZIqL5
         kuSKH7tkJCsnCJW+tU9dML1sflczP4W3ObbV+X6qGtsRjP0lsMncil/+pzGxyGwc/Yjd
         UNh0fd10/2pWZmEijvAC6jG9Vs7xTEenHujKGcCXTeqtZpa4rwXq0BRb2AM59QYyUZcS
         OsRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Axu+8+EkHe+lPV+pIfGL+2dRJP33j90ZzMyycMmuZz8=;
        fh=eq/3piLQTgubx7klYdQvxtGRwjaESynfVxPBU6ASKLI=;
        b=pB3xpyRHRHAJekptfaddueRUkCmJDivDAtme/UhTvP+Nyl6WVxCeW6KVL3bmFmHJee
         V3u0YlSOEzrKQd+PnPFIbLQSXSUH9L8HOdl+Bx26ougf/NlKJmhctcRe+qfbggasiQwX
         w2IPHsLJmt44wdkd7zRtAidvPi+6dLXR24wXHqFs0z7kLTpYMQfD9rxYhDzpSn8X0QoX
         nb/1weoLkE8zbjDJVnIDtKj/ol+63Q5LQVQi7xTZQzVKzn2w/55ECFZUZ2UAq1lpPwxB
         tru6iBYNMV38FWeH9q7RdAeI9g+5UocFs1JGxEXhRBDKx678mXHLRzUDHC8ju54O9Ytk
         W16A==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507100; x=1798111900; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Axu+8+EkHe+lPV+pIfGL+2dRJP33j90ZzMyycMmuZz8=;
        b=v6OP4V0NgQieJMSoMf0BBDzkWjv5rPmdzPb2XUg8rLXpLMXZS3U8bEyyoZtrkB1yCG
         KRa1PRf7qcj+MneJ9WCuqRKdxgMwt22vZM9ce8ClEZNZZLN4IH2qvdp7vcycsayINd0b
         U3CrsSh3YDi65Ap1jb8gW0C+fuWNf84ZBcUCS0SARNBQicHkWKBgDVxoBZNiZ4UWvCQ0
         o17ZF5BUZTcjF4ArLtERGDo1MZ5GENjwBSiBxa8mIzUX2tFV5Iil7LJ3Vy6CMkX4yl6N
         NOUK1QjscFWAGcCa5CjCsrZ5FzWAbw9CbJTrA36Pc8M7x4vh81J1zuE+90sLaYe47Wvj
         On5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507100; x=1798111900;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Axu+8+EkHe+lPV+pIfGL+2dRJP33j90ZzMyycMmuZz8=;
        b=I+oaFo8BHvULlXB6uIafOm0advxkUgOww5OwHLbCcw30pGtm+lMGGxPARia0yx+FtN
         UJvXno9knaSFePa5KeMhB4FZOb6RYS6K31Wc2iUFixVOemJbRI67UG0Sp0W9MWsYAyJe
         LEvMoofyRmDYT7G3+Sm7DfHjhSyFvAowObys9Ds9Q/yoPPJFRFna2MQmZ8HJLbGliQB8
         w9T/3SCJF3LdH+l0VTiHIxRBbibElSSCCB9EhiiSq/Za56I3tqyQFAvy7TypenI78DqJ
         uuBp08gFwP1PAfe8ZlR3Jh4yTVBx+NRY49LfrHXMZuGaoByIcjoOsyKXswVA2aIS0UXf
         ughg==
X-Gm-Message-State: AB4q+uHZn+2/O+7oRF0mKzGZ964S9UPvRYkvMsezHczxGOHJw+/6/eKj
	ZzrBCyHppTlr41HG2HGC8u96FpKkr2FJs2prfpar7WFO/fNP/nK7DCP61kPtm26mT3j18abo2PQ
	f9/fMA6QtEb9Jk3ZfP2edahjlQSzMo+sXRF9gY1Y=
X-Gm-Gg: AZFdTZebaqGnzOTwWikEIZHRwDVaTyqGLpNin0oE+yZCmBtPaNKujkjBIW8OsuiqyDa
	jCLVxqpCTaHDr7Lky08NEDyklLLxhz1XgzAwW7WDRBYAp8MNP2zaOhGZrm2xXk3kfmdBpSXMIz0
	uTti4QxBVaQcTXgyjaXsCSq6ho+tlnq/mExjTQgYT1Hxkjr6DlnADX5/C6WVnVAFAAu0Y3kP3hu
	S9cfq6wJ9W+kL3ODFeYhVCIb710QaR1NuckpWjitT//cYPQDOo9rf1Kwd3//XYp1QiJJXRq1vP4
	E0MQFPwNsatggSM3Fk4oALrCtnQCfxZ5NmXcP595x9avqTSRLgTCmsre3DohL56NSmw0zn3MSC1
	/WAi0aBFIqPZgrg8AIUsSjQ9GWoUphhT6reaSyuI5rHYKKeMNb6SxSvTjdnQjK7K4qxPsZmaqik
	vdQ8kKxR45mzktHcYb03cBUeD+BbJ2t1JfSOmh
X-Received: by 2002:a05:600c:37c4:b0:4bd:9136:4190 with SMTP id
 5b1f17b1804b1-4bd9e11a7c1mr25048245e9.11.1797507099274; Thu, 17 Dec 2026
 03:31:39 -0800 (PST)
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
References: <20261201205558.1318-1-shyckless@gmail.com> <20261204101403.6ab8973b@shazbot.org>
In-Reply-To: <20261204101403.6ab8973b@shazbot.org>
From: Wong Steve <shyckless@gmail.com>
Date: Thu, 17 Dec 2026 19:31:26 +0800
X-Gm-Features: Aa3M54o10knwFcut2c31YTS2EeLPJmrUlwWGcPenJXoGL9DFv2k2Z81zvd2eHao
Message-ID: <CA+X8SdjU4o6jTjO67t=4yLLs7YMCyh5vtkW0UtYtJ2GJ_mMFNQ@mail.gmail.com>
Subject: Re: [PATCH v2] vfio/spapr: Check the whole IOVA range in VFIO_IOMMU_MAP_DMA
To: maddy@linux.ibm.com, tpearson@raptorengineering.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Alex Williamson <alex@shazbot.org>, mpe@ellerman.id.au, 
	chleroy@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Madhavan, Timothy,

  Gentle ping on this one. Alex is fine with it. Madhavan, could you
  take a look at the change to iommu_tce_put_param_check() in
  arch/powerpc/include/asm/iommu.h, which now takes the number of
  pages? Timothy, could you review the vfio_iommu_spapr_tce.c part?

  Thanks,
  Suyuan

Alex Williamson <alex@shazbot.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=885=E6=97=
=A5=E5=91=A8=E5=85=AD 01:14=E5=86=99=E9=81=93=EF=BC=9A
>
>
> LGTM.
>
> PowerPC folks, please ack the macro change.
>
> Timothy, please review.  Thanks,
>
> Alex
>
> On Wed,  2 Dec 2026 04:55:58 +0800
> Suyuan Wang <shyckless@gmail.com> wrote:
>
> > From: Suyuan Wang <stevewong@hust.edu.cn>
> >
> > VFIO_IOMMU_MAP_DMA checks the request with iommu_tce_put_param_check(),
> > which only checks one page against the DMA window:
> >
> >     #define iommu_tce_put_param_check(tbl, ioba, gpa)          \
> >             (iommu_tce_check_ioba((tbl)->it_page_shift,        \
> >                             (tbl)->it_offset, (tbl)->it_size,  \
> >                             (ioba), 1) ||                      \
> >
> > tce_iommu_ioctl() then maps the whole size:
> >
> >     ret =3D iommu_tce_put_param_check(tbl, param.iova, param.vaddr);
> >     ...
> >     ret =3D tce_iommu_build(container, tbl,
> >                     param.iova >> tbl->it_page_shift,
> >                     param.vaddr,
> >                     param.size >> tbl->it_page_shift,
> >                     direction);
> >
> > tce_iommu_build() and tce_iommu_build_v2() write one TCE per page,
> > entry + i for i up to the page count, and nothing below them checks the
> > index. On PowerNV, iommu_tce_xchg_no_kill() goes through pnv_tce_xchg()
> > to pnv_tce(), which for a single level table ends with
> >
> >     return tmp + idx;
> >
> > where tmp is it_base. So a mapping that starts inside the window and
> > runs past its end writes TCEs past the end of the table. Each of them
> > holds the host physical address of one of the caller's pages plus
> > permission bits. v2 also stores the caller's userspace addresses past
> > the end of it_userspace, through the same pnv_tce() lookup.
> >
> > To get there the caller needs an enabled SPAPR TCE container with a
> > group attached and valid memory behind the whole range (preregistered
> > for v2), which is what QEMU sets up for device passthrough.
> >
> > VFIO_IOMMU_UNMAP_DMA already checks the whole range, as
> > iommu_tce_clear_param_check() takes a page count. Give
> > iommu_tce_put_param_check() an npages argument too, and pass the number
> > of pages being mapped. tce_iommu_ioctl() is its only caller.
> >
> > This relies on commit 0b271f7d7f5e ("powerpc/iommu: Fix the overflow
> > validation in iommu_tce_check_ioba"), before which
> > iommu_tce_check_ioba() ignored npages, so stable trees need that commit
> > too.
> >
> > Found with a static analysis tool and checked by hand.
> >
> > Fixes: 5ffd229c0273 ("powerpc/vfio: Implement IOMMU driver for VFIO")
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> > ---
> > Compile tested only (powerpc64le, powernv_defconfig, W=3D1), I don't
> > have a PowerNV machine to try passthrough.
> >
> > Changes in v2:
> > - Extend iommu_tce_put_param_check() with an npages argument instead
> >   of adding a second iommu_tce_check_ioba() call (Alex).
> > - Cc powerpc folks, the macro is in arch/powerpc/include/asm/iommu.h.
> >
> > v1: https://lore.kernel.org/all/20261113-vfio-spapr-v1-1-e3107da71f5c@g=
mail.com/
> > ---
> >  arch/powerpc/include/asm/iommu.h    | 4 ++--
> >  drivers/vfio/vfio_iommu_spapr_tce.c | 3 ++-
> >  2 files changed, 4 insertions(+), 3 deletions(-)
> >
> > diff --git a/arch/powerpc/include/asm/iommu.h b/arch/powerpc/include/as=
m/iommu.h
> > index eafdd63cd6c4..33583dfca9e8 100644
> > --- a/arch/powerpc/include/asm/iommu.h
> > +++ b/arch/powerpc/include/asm/iommu.h
> > @@ -306,10 +306,10 @@ extern int iommu_tce_check_gpa(unsigned long page=
_shift,
> >               (iommu_tce_check_ioba((tbl)->it_page_shift,       \
> >                               (tbl)->it_offset, (tbl)->it_size, \
> >                               (ioba), (npages)) || (tce_value))
> > -#define iommu_tce_put_param_check(tbl, ioba, gpa)                 \
> > +#define iommu_tce_put_param_check(tbl, ioba, gpa, npages)         \
> >               (iommu_tce_check_ioba((tbl)->it_page_shift,       \
> >                               (tbl)->it_offset, (tbl)->it_size, \
> > -                             (ioba), 1) ||                     \
> > +                             (ioba), (npages)) ||              \
> >               iommu_tce_check_gpa((tbl)->it_page_shift, (gpa)))
> >
> >  extern void iommu_flush_tce(struct iommu_table *tbl);
> > diff --git a/drivers/vfio/vfio_iommu_spapr_tce.c b/drivers/vfio/vfio_io=
mmu_spapr_tce.c
> > index 1c0eec228cc6..f92db3c2f02d 100644
> > --- a/drivers/vfio/vfio_iommu_spapr_tce.c
> > +++ b/drivers/vfio/vfio_iommu_spapr_tce.c
> > @@ -948,7 +948,8 @@ static long tce_iommu_ioctl(void *iommu_data,
> >                               return -EINVAL;
> >               }
> >
> > -             ret =3D iommu_tce_put_param_check(tbl, param.iova, param.=
vaddr);
> > +             ret =3D iommu_tce_put_param_check(tbl, param.iova, param.=
vaddr,
> > +                             param.size >> tbl->it_page_shift);
> >               if (ret)
> >                       return ret;
> >
>

