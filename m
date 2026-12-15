Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39E3606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDck/n6G
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpb9732wSz3c2h;
	Tue, 15 Dec 2026 22:55:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797335755;
	cv=none; b=UEMePQ4sxF6oG1ac1J4NyTuq7v1JBBfGFM+VMQA8SBQQeSYx3pwzJZQ/jI4+K8xyqZu6ApP+b/hdcBXzJenaTcLu47kxQ6q3Px5ZPZckINEuiaKxH2atramMX7/HB9saST4tmCzE+mVOms3/Ap3ZA8EFlNyFTPmJltKfwaMqNeWw2NEjtNLdAdMQGClTcTW09LWCFbtC9pwHNhFiffG9qQUEFnk9JTL277tgHry2x01OS4LGJzxjFQVP2RwjlSSEJLMHRBK8BF1uaCJjIBR8I8bo/nLrBBgfYKSWOVuCRwN0jcXbpjdRh7JwyGq2pYWTbmshNvNLHg3O6LRLnXZJbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797335755; c=relaxed/relaxed;
	bh=O6thULM7R5/BNeEPfrRHXrko1JKZ2fHfJPlMLx8SJi0=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=UCd9vxEPzP0iFGHJz7eJwOn34/j5V8r8wj/31IGNt+tXM3NnF4pH0Mxo2Dx5A8fwgK4Hv5/s6JNl/PHXLLG3YCpknLW6rJpSSw8MlKDWx4ATd0YBIxzxbZBcd+wqHsfiTb8fUl6q+D1JFj6y9Zum7lB8u2XoTZX0wMqqCqFhT17vrZ2aqWAXQLRC0k1/8QrHZaThQX3ax9p9rQvngkfRft0e3RlT1wgbiNOXbMHgTj3S9ZHvWlH0ree1k3cXaPxSwbJrbRtu7rAkL39F/uclRdPijhHZskKvMcH9o3ZMk2Uo7pBZBqlpp6ING2HK3iUgDYlpLNLCq+RVp0UJzLJhDg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDck/n6G; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=vkoul@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDck/n6G;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=vkoul@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpb963qrrz3c1S
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 22:55:54 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 86F66620BC;
	Tue, 15 Dec 2026 11:55:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633441F00936;
	Tue, 15 Dec 2026 11:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335751;
	bh=O6thULM7R5/BNeEPfrRHXrko1JKZ2fHfJPlMLx8SJi0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MDck/n6GfebdN4dqCZ3yl8cCw6vw6W6KxUtZcL4fgq4zDz0YiDELS0I7pgYNWMkSN
	 d4nABdrTxga7cZ15dA+RRK+T1sPSpUb0oWOWvs7+TSADbp5g5t5zVfYD5gDxPxv7oN
	 zERG7JMzz+nkjTg02bVURxCs48Yv+JwdioN79nX73SUx6U7qDOxnRB2o0x6z88GqfN
	 Sj7LOT/Epr3HqYtPTrg/EyAHjkCquTMyUpFEZ2YPjq7/Ms5WBJhXT86vdfUvTVVFS3
	 l7olXMqzhSIzgYKEZ+mmgdL4rIE9FcP1o3tJuUEmJscgGVnR0s56t+/75TyzbgOFqa
	 Zv8YSWlYUnwmw==
Date: Tue, 15 Dec 2026 17:25:47 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Brian Masney <bmasney@redhat.com>
Cc: Ludovic Desroches <ludovic.desroches@microchip.com>,
	Frank Li <Frank.Li@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andreas =?iso-8859-1?Q?F=E4rber?= <afaerber@suse.de>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Linus Walleij <linusw@kernel.org>, Zhang Wei <zw@zh-kernel.org>,
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org,
	imx@lists.linux.dev, linux-actions@lists.infradead.org,
	linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 0/3] dmaengine: convert to subsys_platform_driver() and
 subsys_platform_driver_probe()
Message-ID: <ayEqw3xkFixGpFXH@parshuram>
References: <20261106-dmaengine-subsys-v1-0-780eeddbf3ef@redhat.com>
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
In-Reply-To: <20261106-dmaengine-subsys-v1-0-780eeddbf3ef@redhat.com>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey Brian,

On 06-11-26, 19:06, Brian Masney wrote:
> Reduce boilerplate code in these drivers and convert them over to use
> the macros subsys_platform_driver() and subsys_platform_driver_probe().

The fails to apply on current code, can you please rebase

-- 
~Vinod

