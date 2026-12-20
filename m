Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E5F606A325
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 15:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IS8F6tmw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jslgR3c6Yz30Vv;
	Mon, 21 Dec 2026 02:29:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797780579;
	cv=none; b=IuPF0QZNU9g+ejn5sKlafe5x4gbBbvZJ/JvnDD1GpgLh2grm0SmZQ65KRDT0i+gW4n/Geq4EfGhBv8QKUDJl+gdmszXaR74lSaRCox0B7+dQW1/+gW5+S7cjuZGNT2EoisyEcP54GUyQ3cE7Hj6IBy9rBSj7pNCVQWbwRKb9bZ+NdHQJ8dZC2J5AaTl2+cNzCrWHHr+NPQGSpcZ4A7OcLJR00kiEBRPnKDOXoyvYGdAnpUTO2srsbNnzaQyFAVXUUxDotJW1NcBvY/tCh6YpGwsWr3CHfea1/qHjz0XivDbAP0424nyR6iOOK9TFv9OoiPLf2A/sIPAzshozaBKIAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797780579; c=relaxed/relaxed;
	bh=ko7lga++Wv6i9spY3WvFUh8bzc9en8SUmH5drZ5SFug=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=JR44vu5Bf/+0phK0Kd38IABUKCNl9gmu8TWHPzUOBx8eXyt6KMgUyPpTHqjcEvS63itmdKhQcFkp8Mz9SJWDz67szb8zjaj4QvBISDE/DPTU2pVd0YbLo7yAQbXDCJYBiJR32TFnBehIPseXPaQBJWVjIjXahRRYBTi8tJzDZQD2wJBRE+Yx5TIUitHWNMH/HKVOM3PVSj8OigGDq8DFRQ1UTlnFr8UQFrxLEUlcm7UNtznj0ZOa8a+3eT2i/D6AW/RIfMEtiWFoECzg1BiO0NjVFwq/AWmXl5BtE6AUsRmchVeNu2zGXWGKsIREO0MarYee+wzJNZCPaoHCfVR9Pg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IS8F6tmw; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=kuba@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IS8F6tmw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=kuba@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jslgQ6VWGz2ySY
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 02:29:38 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 12FB16148D;
	Sun, 20 Dec 2026 15:29:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386D41F000D9;
	Sun, 20 Dec 2026 15:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780575;
	bh=ko7lga++Wv6i9spY3WvFUh8bzc9en8SUmH5drZ5SFug=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IS8F6tmwQMZV82fZdhpbC7clYwMiFx9cn5bV9xJkDvmCImYiWj21pwpq96ZTBhgC7
	 S+e/+07QUm1qvPEljkuGBz4worjFM23iNtrMTN7KZZMVp22ctO4fU6DbYzUAuE+ONd
	 +vRyIGf5WxfDSsc1vnfgxcsM5UWMNwtDU/Xyik00F5h9IrMfQushpAUrSvpWUmPAxQ
	 C3uw6fCe4S0Ec4lK2dh82U3gWeG+ti0tzWNTGGK9JPUma875VIFE+GfPxtOH3gPgZM
	 Zzykihh0eup7P23mP4dtVrOvYNPxR3En9n3Od+hf+1WkrVDZWKSKRbbfDeynCJ+6+0
	 LY14EFHtwd/GQ==
Date: Sun, 20 Dec 2026 07:29:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: wei.fang@oss.nxp.com
Cc: xiaoning.wang@nxp.com, claudiu.manoil@nxp.com, vladimir.oltean@nxp.com,
 andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, pabeni@redhat.com, chleroy@kernel.org,
 richardcochran@gmail.com, andrew+netdev@lunn.ch, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v5 net-next 00/14] net: enetc: refactor NTMP table
 handling and add generic helpers
Message-ID: <20261220072934.40f97469@kernel.org>
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:08:27 +0800 wei.fang@oss.nxp.com wrote:
> This series refactors the NTMP infrastructure to improve maintainability
> and future-proof the driver.

Didn't get to reading this in time for 7.5, please repost after the
merge window, sorry.
-- 
pw-bot: defer

