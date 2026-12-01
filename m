Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E91606A325
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 14:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKoH/pee
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf3Mg2L2sz3c5y;
	Wed, 02 Dec 2026 01:35:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796135727;
	cv=none; b=dtyptDbF8L1BxPjzufgN+Pp4O3yb3kYvzSB6mu2njtwBAG1o4dJ9+bf6ho4+c+t2rGjj/v3G+b3KRRcMmGH76gY4dVJ3ZbYZBBlN1zLV+wAMGs5gjb1LRL+6IvgW8mxjJXTTb2F9WOZ5iCexICFxArOlDpsc7XnFQoELqJeM97fHm5oCIkHIvv8bmP3lmZsDoUiP5PtPu9a1NxcWG3XBnK2T1wH57La2BPsciqEmkPZg/tTJcX7IteKQCP32kykRllbCZfR1lUn+Z6+SRkqKYMJLFyMkMF5b6ZUqZdhaBuSsYS06YmR1MiiZ9c5WiDBV64tQMfId9lE+7drtntI4Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796135727; c=relaxed/relaxed;
	bh=zaCVC12xhDwUX3BTHHy6ZX3XsmSshMITArvO73aekus=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=YMSZbLssYB2Gr2NZbZhAawu6A/cr0FdsBmf6+f+dZNVqQkOJUkm4h6iLMUuUhjTLV2IrUqcvOcZQeT7Gdt3sjCg2xHBarobJR2ZteSliUiEN41SRxp3Q+ZGqN83Bxxi8Cr1INkrkK66zrXAvm3Ll5yJSu/sr3zSj14ZczlqdGaHFuZvWitVSmdknJf3nBu+Dp/GLNoW6fFB8XQBIaIWEkvaHVNovRrAnnPjVzN+AJvz1mDXxpRLyauUIbnPUPub/UUgADoQbijoAW/VK4BU4DZx0BmDzGV/ipYuUAp1+UX+m25GCCVYb9vtiBOQCs5VujRZ4PC8puyc6CzmexGGgbg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKoH/pee; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKoH/pee;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=ljs@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf3Mf2nS8z3br2
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 01:35:26 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0534D601C3;
	Tue,  1 Dec 2026 14:35:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 485301F00897;
	Tue,  1 Dec 2026 14:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135723;
	bh=zaCVC12xhDwUX3BTHHy6ZX3XsmSshMITArvO73aekus=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HKoH/peeTSCG8LjcTs1ywBIOsAP6iNihijSz6/UrC7i4Epafnv/SAbm3COPAvjxO0
	 7ZR8755PILm7IBXOVp4z81Iz8S0T43KnXWGOfhYim3PrtSFWhT7aK4nW8tNDhMT1q1
	 uJF4sZEokcThzeT1ynC3s8ocyiGhsDf9RzFf+zgtIdyoOBm9PyNVOXnsITBHZHzHWp
	 FkkVjITGPdfsmApQfq/YRvZ7b7Yi5g8GdQvyZa/2dypqd07JzFdUIRFocbKzZX1nl6
	 12fa3Uajf/1Rj/iwMfUP/VDwsi1kFi9Y3tPRfSosCE1VHAB+YmD1+h4AiWNsBD0llV
	 FveT5mk4s0kog==
Date: Tue, 1 Dec 2026 14:35:17 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 1/2] KVM: PPC: BOOK4S HV: Fix memslot rollback in
 H_SVM_INIT_START
Message-ID: <aw7bEDUZw7gdRUbc@gremlin>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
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
In-Reply-To: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 13, 2026 at 08:21:13AM +0530, Ritesh Harjani (IBM) wrote:
> If registering a memslot with the ultravisor fails,
> kvmppc_h_svm_init_start() is supposed to undo the memslots it has
> already registered. The loop walks them with "m", however it wrongly
> passes "memslot" instead (which failed to get registered).
>
> Fix the loop by passing "m" instead, the memslot which was registered
> successfully, for rollback from the beginning.
>
> Fixes: 2027a24a75ce ("KVM: PPC: Book3S HV: Disable page merging in H_SVM_INIT_START")
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

You need some PPC guys to take a look but FWIW looks OK to me so:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  arch/powerpc/kvm/book3s_hv_uvmem.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/powerpc/kvm/book3s_hv_uvmem.c b/arch/powerpc/kvm/book3s_hv_uvmem.c
> index 463aef870c4e..190f64d992d8 100644
> --- a/arch/powerpc/kvm/book3s_hv_uvmem.c
> +++ b/arch/powerpc/kvm/book3s_hv_uvmem.c
> @@ -497,7 +497,7 @@ unsigned long kvmppc_h_svm_init_start(struct kvm *kvm)
>  		kvm_for_each_memslot(m, bkt, slots) {
>  			if (m == memslot)
>  				break;
> -			__kvmppc_uvmem_memslot_delete(kvm, memslot);
> +			__kvmppc_uvmem_memslot_delete(kvm, m);
>  		}
>  	}
>
> --
> 2.39.5
>

--
Cheers, Lorenzo

