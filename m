Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54FC606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 22:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWWnDTkj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwNkS11V0z30P3;
	Fri, 25 Dec 2026 09:26:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798151184;
	cv=none; b=KZeGTlDdB4rKQyoQbDcCbp4N+8uoNvu3VqiaF5+sTm52EZ065F0GJCrDGHNNjF0fDrwwqkhwJGFePm0vmE02qKlrhxYsZx4+mVgglojcHHDsycsYjbwIHeiWsMja8ZZUG2PGPCHuZFNsxRJf3g5L96Ej4mnf2ZemSUoN6KLCqHORVB/FhbD0ZJxjC0NSpbVK0GmPrb64fW+ltEctFRQDLC814jMV7Ne7C09AWTwYtiMyGfrUcCYfyLH96EWxlnSaBT3JFUtkltQrrQtd141Hzslh+gckjolL3kDRMrN6SkMrs+RraIa0CVPaMbHCLdZOMPw2F4LRDRgFrmDV+WeuSw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798151184; c=relaxed/relaxed;
	bh=reteWXtDpQoGHd4JdgG+HFSpHZNs4+Jf9PSh31oidEE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=koWOq/CJZK65E148MvE3o9gVRYHmKvvP2vSbYeOVVKpEjc18ED6lQp9fJ3d1724tc7tGrh7qFYq9+uKfLoyVU/o+L+l3aLUv0A5i7cmMUvswMwtvCuJDqqDjlBAyHlvXrBSz1AaON+W0ihtK0DD95asb4rI+N0s2Scxo/2dFs6Hpk8B17lI7mF4g2cd0aohwLMNFH7yaCxlgwu4xXwtG5htAAnNr0cSP4haY/1TqiNt/oC7/aBOn5nyPrz+jOYi53HFbNhi6fPvvt4Piap1sfMB3LJhmeZWhW32/vKYUlTvGDxdPNUas0EqBHE/p+7PVfg8nOSn6n9xBoRMe9cH7yw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWWnDTkj; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=andi.shyti@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWWnDTkj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=andi.shyti@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwNkR2Czzz2ySY
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 09:26:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 67FFC60126;
	Thu, 24 Dec 2026 22:26:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22DCB1F000DA;
	Thu, 24 Dec 2026 22:26:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151180;
	bh=reteWXtDpQoGHd4JdgG+HFSpHZNs4+Jf9PSh31oidEE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hWWnDTkjmiGojQO3g5Qy4kXBjOyafpssSMxzdr5TGnKgn09t8zguNEt8G0UHqSPh5
	 ej0rXfly28GYcXK+8VF8ig08hecz1LeX1SHB3wsU9l32ijUZ8e/DODLljWu+TQXJdT
	 o+3Ol1vZ+RyxqDSfLf91uPNxccFZXLtkKeHVC3NS6hlEXZD7NhIJGH73sj5hyLkhhe
	 hD5o76rAhMK8yqD2yNTouEPoOuVHVjL6AGisyrL4nZBUEpHU05MJw57G3XfsiYHOL7
	 GFR8V6S4X9dFXBV7XjY6HfKmW1IyehW6mTXgCWf54UOeaGnAjgSkKXsb6xAFn3nAXQ
	 rjzVX/xZ8ZM7w==
Date: Thu, 24 Dec 2026 23:26:16 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Liu Zhenlong <dragonliu2018@gmail.com>
Cc: chris.packham@alliedtelesis.co.nz, jochen@scram.de,
	maddy@linux.ibm.com, vz@mleia.com, piotr.wojtaszczyk@timesys.com,
	mpe@ellerman.id.uk, npiggin@gmail.com, chleroy@kernel.org,
	grant.likely@secretlab.ca, neelegup@linux.vnet.ibm.com,
	benh@kernel.crashing.org, wsa@kernel.org, stigge@antcom.de,
	linux-i2c@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/5] i2c: fix device_node refcount leaks in 5 bus drivers
Message-ID: <ay2a8DAIZUaER0yc@zenone.zhora.eu>
References: <20260815181204.2321-1-dragonliu2018@gmail.com>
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
In-Reply-To: <20260815181204.2321-1-dragonliu2018@gmail.com>
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Liu,

On Sun, Aug 16, 2026 at 02:11:59AM +0800, Liu Zhenlong wrote:
> This series fixes device_node refcount leaks in 5 i2c bus drivers that
> share the same bug pattern:
> 
>   adap->dev.of_node = of_node_get(pdev->dev.of_node);

we can just drop of_node_get() altogether. The platform device
already holds a reference to the node and outlives the adapter.
This is also what many other I2C drivers do.

Please keep the commit descriptions short. Don't use an LLM to
write your commit logs. Write them yourself and use the LLM only
to fix the grammar.

Andi

