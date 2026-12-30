Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EB8606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 01:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHhRQoME
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzY1B165Tz2yST;
	Wed, 30 Dec 2026 12:50:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798595406;
	cv=none; b=LqU8ASrYl7lbxBrjtmMlZQu4vLFxBb6n0NXojB4w+Qk/Xw/G1BtLyhfzywcYbuyc0oU7EB2ylsMBlDtsbYjfVu8GWwCOJH6Lai9PlC21xKjU///AK4CMzqglAMuYRVmBqWChXCm3snDVZ7qfYITMhP0IcDpw716Q/mndm8lpBjWwdKVB7OjrYKLsNnPIgKbeuxn7zGnNr9HD9l84L5NurnlnK5CnYqWWOpXLAFGBTm/T6ZGl4+joxC7ov79BpEYvrJ3cQE6CWv3VV+G5hylHEu2ywNS09ko5i5qtwu2k67awf7nh8KxVWNqgaqkUV4A/pRgMoa5RCtpFXcq5/xaoXA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798595406; c=relaxed/relaxed;
	bh=uW1Jt4raG3jwQf59TjPSQAtw9XdQuBOoVfkLMpaTT+c=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=ZvenXcMoQqGScaoOdMS6nknuuGhdABEfH0nFIjP8Xf/K60M4wpBvKdzEEpecWAs2B1CxWeQxumubsTlEKV/+hiP+L5tl3z5W+sXFwc692p4bJCY+SZreOwaVwAc3pAkXlcLEciBQeKyrjjdvYc5XJGJ2YfkWV7APjsyjrdv0Q9f/eU1slUDFe6Jw0tshnGXrHZ1hisdkji+y9ZjY++FoBgfH8y2AwDxIHXAiiA9ti+IIuezlNHmaQlBQBfc2x3EFWze6CPrcVceKqtkNEyIJxjCHf1hlKEqe5IGTFXPtlWQz7V9wpnjGP5dIPh94/GPSLAv47AcR/keE6b6emeH3DA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHhRQoME; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHhRQoME;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jzY192Smcz2ySN
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 12:50:05 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 8A16E60CD8;
	Wed, 30 Dec 2026 01:50:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DF30D1F000D9;
	Wed, 30 Dec 2026 01:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595402;
	bh=uW1Jt4raG3jwQf59TjPSQAtw9XdQuBOoVfkLMpaTT+c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NHhRQoMESdo4UANfunXPMLnqMJSrSKo273Be9lckpUo9ZsNUNg5jTI9mnRM8DIyqM
	 m52lHLnIjGEfH+CQwT0JR6mqU7K/3yhVcDEJzuFz6FTUFMbkpdLt73fXLhw37z4g3S
	 DzYF5rH5tVR3NseXnD0+QogmuWICgM7uw90SQOi8zXBZA+jxiF/VmP8tGM4j2KRq7+
	 AJ1H64CdPhPRa2SOR2woBJ3a7RjGr9A62ujhx2+Gwp5V/aYhqf43r5hnKZ1N0x6dbc
	 f86x1r5NYv7SEEVftz8rSCPa72IGAY6fFugyGoAjPotr7ona4FWA1AMgRwxAyYxGnD
	 j2XnqRn54QGAg==
Date: Wed, 30 Dec 2026 03:49:58 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Ma Ke <make_ruc2021@163.com>
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
	peterhuewe@gmx.de, jgg@ziepe.ca, stefanb@linux.vnet.ibm.com,
	jason.gunthorpe@obsidianresearch.com, linuxppc-dev@lists.ozlabs.org,
	linux-integrity@vger.kernel.org, akpm@linux-foundation.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] tpm: ibmvtpm: Fix IRQ and resource leaks on probe failure
Message-ID: <azRjRiKKdK2IWIhm@kernel.org>
References: <20261224043843.2826441-1-make_ruc2021@163.com>
 <azRiuVB0X6FQUtnr@kernel.org>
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
In-Reply-To: <azRiuVB0X6FQUtnr@kernel.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 03:47:41AM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 24, 2026 at 12:38:42PM +0800, Ma Ke wrote:
> > tpm_ibmvtpm_probe() requests the VIO IRQ and stores ibmvtpm as the
> > handler cookie. If probe fails after request_irq(), the error path
> > jumps to init_irq_cleanup. This happens in vio_enable_interrupts(),
> > the CRQ init/version/RTCE-size commands, or the CRQ response timeout.
> > The cleanup frees CRQ memory and kfree()s ibmvtpm. It does not call
> > free_irq(). The IRQ handler can then run with a dangling pointer.
> > This causes a use-after-free. A failed tpm_chip_register() also
> > returns without running any cleanup.
> > 
> > Route all post-request_irq failures through a new label. This includes
> > tpm_chip_register() failure. The new label calls free_irq() before
> > releasing the CRQ, DMA mapping, RTCE buffer and ibmvtpm. Keep the
> > request_irq() failure path free of free_irq().
> > 
> > Found by code review.
> 
> It does not matter. For me these are equal:
> 
> 1. Code review finds it.
> 2. AI agent finds it.
> 3. You find it.
> 
> The problem is this. They are equally good.
> 
> Often people are merely throphy hunting at LKML these days i.e.,
> they completely skip the part where they would need to do  some
> work and thinking.
> 
> That is comprehending the AI dump. I.e., the only stretch that
> is needed is just delegated to me.
> 
> When a patch comes to me it should be equal as if it was made
> let's say ten years ago, and unnoticable from any AI markings.
> And clear as silver. 
> 
> Not blaming here. I think the commit message is OK. I'm just
> saying that the emphasis is not who does what but we cannot
> accept this AI efficiency by work delegation.
> 
> Here I only demand removal of the last sentence, and perhaps
> a proof-read of commit message so that you get it, it is nice
> to read and you can proud of your work.
> 
> This was not directly pointed to you. I just use this less
> horrible patch to make this statement.
> 
> So send +1 and I'll apply it.

I see, looking at git log that some subsystems are quite sloppy
letting lower quality crap in but here (TPM driver, keyrings)
that will not play out.

It's not anti-AI to demand as good quality as always. I mean
shouldn't AI mean equal or better? In reality it seems to
be equal or worse. That's just empirical observation.

Br, Jarkko

