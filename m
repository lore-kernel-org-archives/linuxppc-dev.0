Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F4A606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 15:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Osaz4qk0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzvKL5B1vz3bhq;
	Thu, 31 Dec 2026 02:35:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798644918;
	cv=none; b=JJs+VlE4dLXBNWsbpWoO/KB6BZJ3qJdlat2/UKSQ3fV+uh0yVBYXhu2aKD9s9b5HCcGWHYF+5U03BzZzP5QVJBD7ENJNryNoc7vsAnOnDateigiDyS4FQRsqd2wcUFowCGIZA4JRAyP/L6AccwphImvnXQ1szQSYXcq5dtmEryr9v32loxCvrzJVKMdAqKIkR1pt6oHjhud3CJ2VPoEvhkF126E+a4qWGi/11+1AFKEwavEKL3y5AM4OmFZA4abGzPj01qwH75k9UpUdZ4jgB9JnAszTkFRx+uAh6qoEeUM1u3w5irGXOh7GebYUpWVGkuvbP+3ehJzSK9Y7BofZKg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798644918; c=relaxed/relaxed;
	bh=r/nVWyo7ugMJa4iZKEcTRZfnjHQJn1ZewCKcjxKzh5o=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=OwMtS0CfIrT31GdEzsl0fDV34CNTeSiJyCQD6CNeoNuwOOVulD/zQLTa6+iQT10jaO3jPmkk/kE389UYVCgzbIeVFM4cfu/9jdZfsHrCR470IRbPMH0gisPeOHKbnoI33GYtZ2DCrcG2uzLetaqZJICgOskySCf5HgZQNzqqadStzHtyKr8FOzHro1V+GXnFL12DOWIqk9sVXQtQQ7nj04YzAQ73ttFlVvH9qQpU1RW+eP7FndEjE6lsK8c0djtQJaMQAHMo7cs//bXazDQIKwCpC5x6XDiWFqodEwoPGqoYiao4DiGRohYTvwXveI4ghWkiKHK/haAEX8IdbX158g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Osaz4qk0; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=kuba@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Osaz4qk0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=kuba@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzvKK6BxNz3bgq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 02:35:17 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6F2B76198A;
	Wed, 30 Dec 2026 15:35:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941641F000DE;
	Wed, 30 Dec 2026 15:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644914;
	bh=r/nVWyo7ugMJa4iZKEcTRZfnjHQJn1ZewCKcjxKzh5o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Osaz4qk0B5No0B+lSQM+KjtfpIcVEWpDGmtUFKr3ynrQa8zL4l1Q1MhALgCfIZLt7
	 UXWDxm3mVayL6yGzP3yd5xv4NKwdqDU3pnpzUJ3l17QRwo8cGYTvh+a3WuyYrgY541
	 WBqNjuqBNSb+Ub5tIW0/Qxjk6xFMjdLe+lVffztwEU6rhb1iMrbCvcjfY+0pPklOS6
	 JvhL3X0NSFL0gbSY98GfhY6QS8YTS0Us0LmZeprzQaD/5KFFEF11H//sESpiq9hYcY
	 RYhyAaxI7NcbqOGeE9lnkGwrpRfhYPqtOUt7WjYS7fqfJKZj3JBrghaSs0zufoH5OT
	 s7Awk3PAIS03A==
Date: Wed, 30 Dec 2026 07:35:12 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Marek Vasut <marex@nabladev.com>
Cc: netdev@vger.kernel.org, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, "David S. Miller" <davem@davemloft.net>, Andrew Lunn
 <andrew@lunn.ch>, Clark Wang <xiaoning.wang@nxp.com>, Claudiu Manoil
 <claudiu.manoil@nxp.com>, Conor Dooley <conor+dt@kernel.org>, Eric Dumazet
 <edumazet@kernel.org>, Frank Li <Frank.Li@nxp.com>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, UNGLinuxDriver@microchip.com, Vladimir Oltean
 <olteanv@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document
 optional MDIO clock
Message-ID: <20261230073512.5be05b96@kernel.org>
In-Reply-To: <20261230145707.213850-1-marex@nabladev.com>
References: <20261230145707.213850-1-marex@nabladev.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 15:56:59 +0100 Marek Vasut wrote:
> Document optional MDIO reference clock and clock-frequency property
> which allows configuring of the MDIO bus MDC clock from DT.

tree's closed, unfortunately, and a cover letter please.

## Form letter - net-next-closed

net-next pull request for v7.5 has already been merged, and therefore
the net-next tree is closed for new drivers, features, code refactoring
and optimizations. We are currently accepting bug fixes only.

Please repost when net-next reopens after January 4th.

See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
-- 
pw-bot: defer
pv-bot: closed


