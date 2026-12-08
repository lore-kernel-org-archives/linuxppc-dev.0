Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F09606A338
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 12:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdilbHpl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkJCL6G2gz2xfK;
	Tue, 08 Dec 2026 23:27:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796732878;
	cv=none; b=JABvM2XLa/ivyEKSYs0KLNee1ac1tlXDj5MUhvAeXWYr7Ym96dLnlgtL4JyKV+btDK1YzGurZOXWRfmaGCvp/OEi+a7DS4wnKIjFyYQngyQ0Eia+f/soC5isiDriMQpLuRmll9FrNtbecAU+nMj8dJ5FrOi/caMGzOv91PD2RdkHg86WkuycI6Jv8VkvBL6GKHdlcThNoK+/ZwaYm009GzyoQNrEtorxH0S+EvkjjwHxuMnMU9FUk/7EDYAW/PLbIbabxY6fKrjBTZXk1YoGE6GRsYceUGZMiXT/jds7pk489zdwniH8GCh74Uy/HWCX8H6g6hx1ELMwJgnoqfo/Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796732878; c=relaxed/relaxed;
	bh=jhNtBJPqBKt51yMTuSKMyrTXMdU+VtE1EzXUnt0eVsA=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=WTOYN3eVTxj32P6U3rluM5NWi9eCb0WITkG0Jk8Y41JHmIcxV9sEIYEjWxYOFoKd+Rv7dau3v730SiDvgOmRXFNs//LxqD9FsM86WvmxvqdQa1Nmo4MbhHjxVM6jEGPrAdCdqlj3pz9w1YcvSy2EOJBBbKCfZjkQHn9lx2KMKtPKn2bMcDlLrVAqLIESjr1XazJjFuuc0bvhz/GZi25gtxz222rTZzEjkphM4po/Eapb2FSD/BNfIiiFfGQbHde0k2mxqLpOPlowklWdY5H46XN6tiqe0oDe6cufPTmLkH0xu22SwpUv1YMrjE6hzMdJcUh9GDhLS7/+mVNphiJjEA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdilbHpl; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdilbHpl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132a.google.com (mail-dy1-x132a.google.com [IPv6:2607:f8b0:4864:20::132a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkJCK321Bz2xGr
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 23:27:57 +1100 (AEDT)
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-387486ad5abso8006720eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 04:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796732874; x=1797337674; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jhNtBJPqBKt51yMTuSKMyrTXMdU+VtE1EzXUnt0eVsA=;
        b=qdilbHplvkVJjeIDHC8mjI57YqMMhYZOg/xbtAJLcYA348V0P36giiFIq23ZIyAeGg
         LFYO8Lm4jq+vfdPBjllHb5M4xvdOLGuL7NjR4ybpH93ArGYraIPns7qNwJCwspWjyiBl
         pDT3h1ubw6ikGtO5wqGUh+qDf9uTNsZEuFjpP+3PQDGrvqDP7E4cwGYJK+c01l2aeIte
         AXHfwEwzg1NwleqBho2MvCz9RA0bsK/GEjKh9En8eaKX9KOPjkpviYLetPnEFuTKP6Sn
         zSf/fSwV7+nlcNZtA4naOjNMdwv2P21+i2MFmFE0B82dQQMBnCCtsszIPFy6pvRM2TCi
         IP8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732874; x=1797337674;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhNtBJPqBKt51yMTuSKMyrTXMdU+VtE1EzXUnt0eVsA=;
        b=J0P5JffL7puB60ltjUZ/MZFHh6ACSizdiitkOmHdxpGWbQVggJdqxcUT0fQLvMHG42
         3GAEm+lQNiwGXkMmChmJvt7GA5m9UiLRsjsH1mPLusO5VY2+DrhR0Op17H4XzFHmnzH/
         qg46f330NC/u1oO/gBEsFP3RqK1cxKKi3BBiZQoa893YQCOi74oxGahu+MyaPkggGd8N
         IBUYmyfW5DlLvaySdPzZV7a79jzgIotufjiXVwqKCQILraQdovyPf17vTI+OTmeH4Bzj
         1mpbwhvf0I3STJbMmvgMMb+0TTTOjlJOAwq+QgMuA87882Pz7zy+jJ/+FTnsoVMP1Fv2
         i8RQ==
X-Gm-Message-State: APuU4Z9WFzY7Jj1cvePqzuH3linb0XzmKIGlMzgZHCZZHTcenC3sjWG/
	a/P5prEO8TRUBNmVBpURVsn/jvIIi04tvRQB1JgbiQwYpyAtp73v8Dg8
X-Gm-Gg: AZFdTZcbnhXOXuKKarDBXiQGClpVnl3SIuyvP5h46cRwXpnFJUL01e9mg4+5ffPso8r
	6jQZgsjczPll6v+66nlbOb8+3KEqr+Yi17bLHXGmsuCnXBtgYiT98nb8zXdx8PMm9OgTf0DJe0+
	Tr+Li8czyMYsWOG2nksBeBAM9qhG/S95y1zXhp+0JC/Qxrldryg2mnt80n+lpsJ262yvYpa1Yc0
	DbSQOacSXKHRnZcQErxY/zet0G69zxshQnj0bxlgHXW5L9wnnQjX8me60b4Xbt4iWf3HxscpvQ5
	M8u3kSKodtFcb9kKhrGQ425DEJbkibDuGTdWY0sTrEGege1HQbd/w7TDOovm0jGwMC0WKRLr0xN
	KxM4e7hdWKC6nR38yQMnWE17RSPv6W3fImiqyS3XAspIx3VOf1emwbg8mq3o/u8jGp0h7CU50cQ
	tvK7FapKn4+eK0eZ74FSPUHFh8O8jQqpvYeRH7p4JZkBm7KpRzdl2OoPzBr0leIPA04D8TacceS
	KPBJFigv3H8+rdiEgRGpvs3Pv6Bp6UqGAKa31HCwlLIQnjql06fXQsQRZ0Rgh8++gUY6jaN1f+b
	EX2Zdy+/liVkjFD22NUw47lvL20=
X-Received: by 2002:a05:7023:e4b:10b0:1b5:d515:d2e with SMTP id a92af1059eb24-1b5d705ecedmr13107550c88.5.1796732873612;
        Tue, 08 Dec 2026 04:27:53 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm9222734c88.5.2026.12.08.04.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:27:52 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure guests
In-Reply-To: <axfylkW0wUOBPu0C@gremlin>
Date: Tue, 08 Dec 2026 17:51:18 +0530
Message-ID: <jylkufnl.ritesh.list@gmail.com>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com> <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com> <aw7bdETexi6sYIdb@gremlin> <ld60uv4f.ritesh.list@gmail.com> <axfylkW0wUOBPu0C@gremlin>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

"Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:

> On Tue, Dec 08, 2026 at 12:17:12PM +0530, Ritesh Harjani wrote:
>>
>> Hi Lorenzo,
>>
>> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
>>
>> > On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
>> >> Pages of a secure guest are moved to device private memory with
>> >> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
>> >> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
>> >> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
>> >> them. It does the reverse if the H_SVM_INIT_START fails or when the
>> >> memslot is getting deleted.
>> >>
>> >> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
>> >> IIUC, ksm_disable() was introduced for this purpose itself in commit
>> >>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
>> >>
>> >> Also, it seems there are other existing issues in current code.
>> >> For e.g. The current code can turn KSM on for the memory the VMM never
>> >> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
>> >> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
>> >> it's memory.
>> >>
>> >> Note: This was spotted and reported in one of the series which was
>> >> converting legacy vm_flags_t to vma_flags_t, showing concern around why
>> >> powerpc has to call into an mm internal functions. Besides, this is the
>> >> only remaining user of ksm_madvise(), outside of mm.
>> >>
>> >> Let's fix the existing issues and also address the reported concern.
>> >>
>> >> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
>> >> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
>> >> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>> >
>> > Thanks, PPC guys should take a look
>>
>> I also work on Linux on PowerPC (other than filesystems/ext4 area) :)
>> But yes, will get an Ack from Maddy on this.
>
> Apologies, not meaning to say you weren't a PPC guy yourself :) sorry rushing through these things.
>

No worries at all.

> I meant moreso the PPC maintainers in case there was any objection there.
>
>>
>> I was thinking that these two patches should go via PPC tree, however, I
>> guess your patch vm_flags_t -> vma_flags_t conversion is not merged in
>> upstream yet, which can cause a merge conflict with this patch.
>
> You mean the fix? The conversion itself as a whole is ongoing long-term work
> which will take some time :))
>
> Is this change predicated on the fix?
>

I think this Patch-2/2 will cause merge conflicts with this change of yours [1].
Since both are making changes in the same file to the same function.

Since your patch will go via MM tree and this via PPC tree, so I thought
maybe I can wait for your patch to land in Linus's tree first.

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/arch/powerpc?id=73ddf791f24945b66114d520a33935548524d111



>>
>> I can wait till -rc1 release and then rebase this to be queued in
>> for -rc2.
>>
>>
>> > but I love us un-exporting ksm_madvise() lovely :) So:
>> >
>> > Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit
>> >
>>
>> Thanks for the review!
>>
>> Sorry about the delay in responding - was on travel last week due to
>> other work priorities. Cleaning up the backlog of patch reviews this
>> week.
>
> No worries! We're all snowed under ATM I think.
>
>>
>> -ritesh
>>
>>
>> >> ---
>> >>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
>> >>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
>> >>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
>> >>  mm/ksm.c                                    |  1 -
>> >>  4 files changed, 40 insertions(+), 57 deletions(-)
>> >>
>
> --
> Cheers, Lorenzo

