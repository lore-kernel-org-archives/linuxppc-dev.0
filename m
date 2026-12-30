Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1383606A682
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 01:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1xLKQLb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzXyT0ng0z2yST;
	Wed, 30 Dec 2026 12:47:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798595265;
	cv=none; b=l/MAvqvVd9AdvfKQCWoZwUkaJZZTq9IH+EgeKh1+fsIJsPJz+/LWBtZo8/6kZEvBmnmYuw7b5V65IJEqpRvcyamcA8bVurGTjSli9OgshUGSKtaIoloFVh5UZ75dI28MSd8xokcbS5vK90yhebqa7XOFc7LLWcxlY9FTogBPpnRdGS45UANd8DPySgh3mGDTtPQhFYY0UbqRo6uTm8IcgUdkGl83s7oHJml5sbr7jYucYXsQ9jRjFKFyYONG9SA2baawyc60izmsD1g8Qdv/wdoi4R57ry0hifukq232IsbKQ16I5lMTTew+WPJu8sjOU55GifDpmCXHSw2pxLJ6hw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798595265; c=relaxed/relaxed;
	bh=9t2ptSnzlSySt8qUuC14dnYFH/V+Ttf8IWDL65bG7tU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=P8OBkL+7/CvnhTg/1LPw/7+KYLN2DAtnawdIL/0dEsztFSZ2Tj32qdd/ff8adT1ZhmH3T4Rf8riF1jRs3ASMACqtKwpeYOpnw64lHVQ0AGJTqex0kfy39KEhSiUPGZ5H4qnoF3NFLwrh6gHZZU+4JL0IEKXwoWa8phBDMlUTzNRTjXHebzwVKj91M3ht2dxfFQd7B5e27aZupl4gkVHB9dLrEZRBICJgJ9/RHESxIolHrsEHTC/bdM8FVFT30WijkBWXFrfRMHp9n7VGxDGJFiAsd+XTGxQCSTUl2pBX4TSAyt/q7ZGcY3GFcvEROzdtL3o4qNyFluF/X7kLaWRwZw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1xLKQLb; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1xLKQLb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jzXyS0vhSz2ySN
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 12:47:44 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id B5C244175F;
	Wed, 30 Dec 2026 01:47:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 116391F000DA;
	Wed, 30 Dec 2026 01:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595261;
	bh=9t2ptSnzlSySt8qUuC14dnYFH/V+Ttf8IWDL65bG7tU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=H1xLKQLbBx47GZWWng75+m+31KW+ahe+J2azAz5FCHk9uS0hhsw2uaY1K1cEnudLw
	 MKdc9mctm6b4Q7lfz83Lesn3gFIltpz4AEL5ynr7L3nfppRPZPdscmGzmJ6tDwayBp
	 gJh3pGFunky3iFfOXzSE4ilcqC5LyHMst4ea6+OayH4CUcyzADg+Q5f35rZWe5NFDs
	 HnfuZP0FY1OJo652wYldCd7R82NZWfFHyCTdgcQg59hlFWGTGcG9iTr9go/BhBbiWV
	 QzvVIDnQItaA5I1gd5K/pXv6kYWL8WZlINUkHMn2VZXLikVM93gtMqkkfc6TzUoVz0
	 U4x12GZNuAnfQ==
Date: Wed, 30 Dec 2026 03:47:37 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Ma Ke <make_ruc2021@163.com>
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
	peterhuewe@gmx.de, jgg@ziepe.ca, stefanb@linux.vnet.ibm.com,
	jason.gunthorpe@obsidianresearch.com, linuxppc-dev@lists.ozlabs.org,
	linux-integrity@vger.kernel.org, akpm@linux-foundation.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] tpm: ibmvtpm: Fix IRQ and resource leaks on probe failure
Message-ID: <azRiuVB0X6FQUtnr@kernel.org>
References: <20261224043843.2826441-1-make_ruc2021@163.com>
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
In-Reply-To: <20261224043843.2826441-1-make_ruc2021@163.com>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 12:38:42PM +0800, Ma Ke wrote:
> tpm_ibmvtpm_probe() requests the VIO IRQ and stores ibmvtpm as the
> handler cookie. If probe fails after request_irq(), the error path
> jumps to init_irq_cleanup. This happens in vio_enable_interrupts(),
> the CRQ init/version/RTCE-size commands, or the CRQ response timeout.
> The cleanup frees CRQ memory and kfree()s ibmvtpm. It does not call
> free_irq(). The IRQ handler can then run with a dangling pointer.
> This causes a use-after-free. A failed tpm_chip_register() also
> returns without running any cleanup.
> 
> Route all post-request_irq failures through a new label. This includes
> tpm_chip_register() failure. The new label calls free_irq() before
> releasing the CRQ, DMA mapping, RTCE buffer and ibmvtpm. Keep the
> request_irq() failure path free of free_irq().
> 
> Found by code review.

It does not matter. For me these are equal:

1. Code review finds it.
2. AI agent finds it.
3. You find it.

The problem is this. They are equally good.

Often people are merely throphy hunting at LKML these days i.e.,
they completely skip the part where they would need to do  some
work and thinking.

That is comprehending the AI dump. I.e., the only stretch that
is needed is just delegated to me.

When a patch comes to me it should be equal as if it was made
let's say ten years ago, and unnoticable from any AI markings.
And clear as silver. 

Not blaming here. I think the commit message is OK. I'm just
saying that the emphasis is not who does what but we cannot
accept this AI efficiency by work delegation.

Here I only demand removal of the last sentence, and perhaps
a proof-read of commit message so that you get it, it is nice
to read and you can proud of your work.

This was not directly pointed to you. I just use this less
horrible patch to make this statement.

So send +1 and I'll apply it.

Br, Jarkko

