Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E86606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 21:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfEBHfWw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7kL3Q4Hz2xlq;
	Thu, 10 Dec 2026 08:09:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796850554;
	cv=none; b=bMW3ZmWlsKn2v3TnmJ7SxJuDBdjWqDvTR4OCYRbQAg+rAVbNJoAdd6ymX/t+Sg/8zKXp028G3xidrcVI6Y+Lm5UHJCKRv5rD+BEynSAaXFd/nYOouuLmlRZ+7CQYeODG9uH3YJ17XUvDNtiH65JZ2wJHA1CY4HohYlmCRVx1o3q+Wbj7wZh6SEActfXQUgPAjPhL91scZFGJvdzMLMftuf3H0lAbfx+T3N15YtiBzO2tgeIIkbjn3YzvEWSLRYxW74zEYKALA8q+ccpVzNIsK9aaemiyeYt70iq5XtmDZrP1qP2byBhqQxWBEwBTpj+SFlU0VMYII/e1IRWHzJawbg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796850554; c=relaxed/relaxed;
	bh=7uURJGsp2hMwOX2v9qIcapdlLQ4GRJnDQb0l5XneYOI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=letdX1eFieH8Nz/BcUqsZfWu4fnKK6jknzgsVLBWQ/YQCFqtLMfZv6iQfPDnZCLsb1y3bK9STCcBaSvVKa5R5JqvpQTBgPk0Yp3V4PN466oxYhfhWFsxD8pBXt28XeV+Ck02WZqGJE45xWJs3Edd5sacq7rHswp2rmQWpOWyLT7Ha0Ff0+m30oRb/FQyzOeGlZQ2PkTm3qlv1ooG4nWf5gRmHrqs1qENEOicl1NQwWAer7U13yKiZhlxa6GhywObzq3o3xB3FNrfzL+NutqN/TdxnZ7V9ccewwWzAX8Qxoqk7+u0RDbGLPE1NDJz/0qPB27Ei/WYrU3kw1wZuvlo+Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfEBHfWw; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfEBHfWw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7kK4N6Wz2xlh
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 08:09:13 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B9FBB41215;
	Wed,  9 Dec 2026 21:09:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 720CF1F0092B;
	Wed,  9 Dec 2026 21:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850551;
	bh=7uURJGsp2hMwOX2v9qIcapdlLQ4GRJnDQb0l5XneYOI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OfEBHfWwy+pq6XC8jjmUP4vAxTdbWTxTdDeIFFKu+6IA9UX2UNXVxmBV6dTWwXg6a
	 OWBOA87iSJQbdJzdSb+IUQt37v1BatZ2V9oVk2Zx3B5grrj53qtUqTMNPsyciK/D3h
	 EQxleVzYOgNsuzQeI5CUTb7jKqGC4hE6uzT2XBWda4ICxwJospcJpzGrOXWNQkEyJn
	 VCoWk8AEJ3vo2hfv/7M/cu95J4BV27zU9DN2cjFNlcJlpY4kyPm8QD9xJcBavj60DX
	 4o4qLfLenpdecyXbWRsB4Ur//Y8lp2o28pNIRiPvNjlN1Lf1Ky8UK0+PpaVRw3rjC1
	 +KTFRv4C2t6Cw==
Date: Wed, 9 Dec 2026 22:09:07 +0100
From: Thorsten Blum <blum@kernel.org>
To: Anthony Iliopoulos <ailiop@suse.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc: remove unused profile.h includes
Message-ID: <axnDc2TSuKHJhwJe@kernel.org>
References: <20260820131225.13848-1-ailiop@suse.com>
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
In-Reply-To: <20260820131225.13848-1-ailiop@suse.com>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Aug 20, 2026 at 03:12:22PM +0200, Anthony Iliopoulos wrote:
> None of the code in these files uses declarations provided by profile.h.
> Remove the unnecessary header includes across the various files to clean
> up dependencies and reduce include bloat.
> 
> Signed-off-by: Anthony Iliopoulos <ailiop@suse.com>
> ---
>  arch/powerpc/kernel/irq.c    | 1 -
>  arch/powerpc/kernel/irq_64.c | 1 -
>  arch/powerpc/kernel/smp.c    | 1 -
>  arch/powerpc/kernel/time.c   | 1 -
>  4 files changed, 4 deletions(-)

Reviewed-by: Thorsten Blum <blum@kernel.org>

