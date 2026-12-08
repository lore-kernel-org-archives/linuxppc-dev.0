Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC4A606A333
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 12:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcztWJIj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkHp93Jd2z2xfK;
	Tue, 08 Dec 2026 23:09:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796731777;
	cv=none; b=f9Dvy3SHDhrTvNP3V+0JyfaC6A6c+9mLasN/FHKQP2nvd9ReWT/7dj6H/vBCH+gOEOjUwjg+HRR/XmhYZx3jDqqm0BbSQ6EzLTRkRqDr2L7jA55m1zXc4S3r38yt5GrmsDwbC/LH1u51maY7bl55Ln2fN/Ulr1Q3+fvgtDu4wSK0RqKWcYZKv5BxDQyXcLZcC3e3PhsZEWjD+QDnSo29ZuK7kshsy3YLI6ySxvIL19OFEXNWDiGNNm7Lf7cBAn24XeEDwdJZBp9LfqAJgPn0oo9SRI920mJwuJzMt/3RVDWS+C+l2+aCcR96Fl7ixTPfZ2N1swVvmsMEBUMtHTXt/g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796731777; c=relaxed/relaxed;
	bh=csEnZGou48W2n1lQduooz8KUj68uG2wX4+piiREzhOY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=jl03Uci/VXXmSgGS4Yu54I0MOGy0391eVbR7f60JwF5OGxl5j7mtTAC6JcIy4EaAbhp/OhMb/T9oIxZyUb/gXMZ19GESRLA9xxrK5gPj1IhbJi67x53UGXVeQ3cryMo2KH8Z8u4tfNE5NXgIgYxXc/iJAVTOGZR8ZSuAokBX3WmBW1eHxB+Mqa0OZXX25FXXEOFLWDZE8LLukKJa0XBy0XSY5pCgX4oHTedltYHCHzHsLyAQKs+Hbs+VNHeBkJ0lmIeJqPdBnJW38uvwOIcFWqWTFlln+J48kNGeNef6BcJ8UvH9sWMiqmbrTdvCOkeEpi2F8ewaILXkjPhvDqTVbw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcztWJIj; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcztWJIj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkHp81rvvz2xGr
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 23:09:36 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A4B76190D;
	Tue,  8 Dec 2026 12:09:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2481F00936;
	Tue,  8 Dec 2026 12:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731772;
	bh=csEnZGou48W2n1lQduooz8KUj68uG2wX4+piiREzhOY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YcztWJIjHoa+NeSXap0nwX8Ol7bbuS07ghUcEehZC4/0T46mwtxDWhKiXOtx9l/cN
	 67WVB6fyrBecW2w7iUDHTlqJrtoXlH7FWL+H0/sKDi1t8JIgJaqU3zC9g9ZH6jKAQr
	 +T7isb2y1zFN6HWQ/3KRCJOROEIrzSxCC2rWJlWHPJMZe15aVUdnKVkPm+AvO0arqE
	 nOamRw410I/B9TeBcvnc9yyAZDOfc3qJUECNLdWHoxA8LCKM5vkt71xcLpKlGAy2YS
	 9ePug0+3grVYie8UlQkVh3pzDoPPu88oNTIl7zJkwZ0GTVsA2ppKBLEIbVk54fskjJ
	 tYDyopQNrCfzQ==
Date: Tue, 8 Dec 2026 12:09:27 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Ritesh Harjani <ritesh.list@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure
 guests
Message-ID: <axfylkW0wUOBPu0C@gremlin>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
 <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com>
 <aw7bdETexi6sYIdb@gremlin>
 <ld60uv4f.ritesh.list@gmail.com>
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
In-Reply-To: <ld60uv4f.ritesh.list@gmail.com>
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 12:17:12PM +0530, Ritesh Harjani wrote:
>
> Hi Lorenzo,
>
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
>
> > On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
> >> Pages of a secure guest are moved to device private memory with
> >> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
> >> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
> >> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
> >> them. It does the reverse if the H_SVM_INIT_START fails or when the
> >> memslot is getting deleted.
> >>
> >> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
> >> IIUC, ksm_disable() was introduced for this purpose itself in commit
> >>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
> >>
> >> Also, it seems there are other existing issues in current code.
> >> For e.g. The current code can turn KSM on for the memory the VMM never
> >> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
> >> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
> >> it's memory.
> >>
> >> Note: This was spotted and reported in one of the series which was
> >> converting legacy vm_flags_t to vma_flags_t, showing concern around why
> >> powerpc has to call into an mm internal functions. Besides, this is the
> >> only remaining user of ksm_madvise(), outside of mm.
> >>
> >> Let's fix the existing issues and also address the reported concern.
> >>
> >> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> >> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
> >> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> >
> > Thanks, PPC guys should take a look
>
> I also work on Linux on PowerPC (other than filesystems/ext4 area) :)
> But yes, will get an Ack from Maddy on this.

Apologies, not meaning to say you weren't a PPC guy yourself :) sorry rushing through these things.

I meant moreso the PPC maintainers in case there was any objection there.

>
> I was thinking that these two patches should go via PPC tree, however, I
> guess your patch vm_flags_t -> vma_flags_t conversion is not merged in
> upstream yet, which can cause a merge conflict with this patch.

You mean the fix? The conversion itself as a whole is ongoing long-term work
which will take some time :))

Is this change predicated on the fix?

>
> I can wait till -rc1 release and then rebase this to be queued in
> for -rc2.
>
>
> > but I love us un-exporting ksm_madvise() lovely :) So:
> >
> > Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit
> >
>
> Thanks for the review!
>
> Sorry about the delay in responding - was on travel last week due to
> other work priorities. Cleaning up the backlog of patch reviews this
> week.

No worries! We're all snowed under ATM I think.

>
> -ritesh
>
>
> >> ---
> >>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
> >>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
> >>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
> >>  mm/ksm.c                                    |  1 -
> >>  4 files changed, 40 insertions(+), 57 deletions(-)
> >>

--
Cheers, Lorenzo

