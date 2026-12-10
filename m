Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07A1606A6B2
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9MQalNI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlZdZ3DWkz2xlh;
	Fri, 11 Dec 2026 01:21:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796912498;
	cv=none; b=fFXclBA/fEu24r37TdwhhRQ/zGTqn+Zux/4tBUa3RiS4/WUe4Ovm5hb1DcCF+QSG+pNd5BZb7kVbZQr+pnvSSugcGmwY8a6YUyBb53X+qapQrmqTztxAeufGp3p0huwRjIDjjjHr3TRwbUJUW4Y1u4kTgdPIc8uYZOk+RN4c9OGvMILcQPT/RLX4Q0h4tWLsXMXYsj4pgGUwScuxv/X10HdNZZEpxp5G7XKKYUFk/J7+pSBJJe9j8pmNjP1YzNdDoEWe2FPJdhBCteKKrqrVhlfFpRD56Wa59k7vo3dbkP3lMMqClvfmLlBJyGCgeKoYl63VgHkHx6dMNFmtCuSw0g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796912498; c=relaxed/relaxed;
	bh=s5A0AgReUBavmaXPxaVdjhWUO09c0mtp2MZQLTo87mQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=IUaRNigV5J5Mxly6XkQCFdHPbGR7nYJSmf1iJG9BG/j/IGZVB1NoZpphiT3DTk+bx2sGfEaOE5X+2TGcKVN1JbUHoYhBPO5FjHQCwkVkK84a16Momwg5RVd3UyLroMUDgqZmZ0wyMWfW7Uv3HtcXypgR/t2+iAcZgbIoMpnQQFWs7Olg6zlTWXlViPJL3NaEbOzXQ9rJKMGc5gnW6Nt2DD6nOtFXnIXxPPrttX+Q+GMn5CMyhu7sX88bqAI42MqZCk6XHhYjumXkWPW9Ev4rNE2Qf5i2FinTd4/tgZT3vd2Tewp4KlUPnZFjoY97kyHXvPOgg+w1WZlnoM1+q0RZ+g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9MQalNI; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9MQalNI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlZdY4FR2z2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 01:21:37 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC00B618B8;
	Thu, 10 Dec 2026 14:21:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841781F00A1E;
	Thu, 10 Dec 2026 14:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912494;
	bh=s5A0AgReUBavmaXPxaVdjhWUO09c0mtp2MZQLTo87mQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q9MQalNIEiRCpVrWvqrYdXfJaxa4jHQLSru284bHNCuYYCOE0TnB/eYqcJIVYkKN2
	 yegr233r8hc/cZ/6rb15/1oV3U+lldKXuzIsDwCLYGGF6F1bZdJV+r+7gHfE/7fPjb
	 cb4phSLs/lY9SH85jSVzTaP096ioTEAnDbUCTiBtJJH2GmcRZxVvbr9jO9bibVU9NC
	 l3lrvLfggvw9PCmjC+Mt8O9w6uresgljrEz0fRAbfZbB/S2GBRDcO5gcfJTNx3qSDk
	 0Z0uXLJ2/rCe9BpJu2fAZ4+pXV2ddEh2Wq83kMJiQJ6s1TF9rsbk9u05s8tdSyPY3J
	 nA+aBtmvi9W9g==
Date: Thu, 10 Dec 2026 15:21:30 +0100
From: Thorsten Blum <blum@kernel.org>
To: Denis Kirjanov <kirjanov@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, mpe@ellerman.id.au
Subject: Re: [PATCH] powerpc/powermac: Drop the unused debug macro
Message-ID: <axq1aoaGgT2LJLY1@kernel.org>
References: <20250125094651.70708-1-kirjanov@gmail.com>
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
In-Reply-To: <20250125094651.70708-1-kirjanov@gmail.com>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Denis,

On Sat, Jan 25, 2025 at 04:46:51AM -0500, Denis Kirjanov wrote:
> Drop the unused DBG macro
> 
> Signed-off-by: Denis Kirjanov <kirjanov@gmail.com>
> ---
>  arch/powerpc/platforms/powermac/feature.c | 8 --------
>  arch/powerpc/platforms/powermac/smp.c     | 8 --------
>  arch/powerpc/platforms/powermac/time.c    | 8 --------
>  3 files changed, 24 deletions(-)

Reviewed-by: Thorsten Blum <blum@kernel.org>

Thanks,
Thorsten

