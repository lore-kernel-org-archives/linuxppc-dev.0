Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66244606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 22:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeAQrAmC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv8Sh4HBLz3bgx;
	Wed, 23 Dec 2026 09:10:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797977412;
	cv=none; b=JOHkRRoWBpf0ytSMqAuaJE12imWmQ7rU5PN3eSbOVv71/Nr0cGi5rFZMLWnYNu6iXjZxD20uVlwDmzA8cnYzN7YTqEng/rJIXwP5pdfDRCBo10WjKYyhPm0JZA87atlLb0xox+dBym3XfPQgJ5kdU8NLl07N70DzAHnOP4E35d7rHcRv3n3QH2tp7irEUldAKYoBOfWLdub7dT/Jc7ZuXNoXDSnpSsjzPuzrVwi9RNgpPh1/4nWaX9pR33l3OW4TuMTN0vcL8evECxvJKWzhJvSTdBlHXZpNRsGo2iiqBCXzi4Xmxqjfc3+9XzsmIvsK4e3OU11xuUF3dCiJz+6eaw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797977412; c=relaxed/relaxed;
	bh=f5JSla08rO6lyT2y8OItDTaYskTlxerSyj9azyWGSPs=;
	h=Content-Type:MIME-Version:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc; b=CKUXppTsbmq6qOpTEri526Y+uDC126s9go4U4MKFVSJw+sSvf1VRnKVoW1iWLSsXkhILJFhgD55A1kJwr70u28IdgheSNeFEEjT9dRpFRtfI8wYozKqdhJtYni8mk7Jt7DHizUqzvzg8xQStzB/CNqLkKDLIE7MKjFUa4nTso4M5X0zpv/9WNHPCtEVpJgu7Upv1juWifF71mYDfDuiRTcLARkbaxIklGxVGqICTsegsbpQM/xuxlyWU4Bp0FSwQiiwmmRr2b2vFGGeH6RbD8QXLVg5DW7RMhl/Bwp0l1HxfOYGkBEoURZeZA05LMJQbko2Fy3jNdoyI4ZedMFoOHA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeAQrAmC; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeAQrAmC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv8Sg2pTBz30VL
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 09:10:11 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 20A87447AB;
	Tue, 22 Dec 2026 22:10:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36E21F000D9;
	Tue, 22 Dec 2026 22:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797977408;
	bh=f5JSla08rO6lyT2y8OItDTaYskTlxerSyj9azyWGSPs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YeAQrAmCvEhKi3nehlOiHMpduYT1f+KPCllzx/p1JkqXy8fEG17cgi3DsZuOuDsDW
	 gjuRp+lLrhFyr47BmGzti3kUrp2hGbPHVDfzUm3O586/UnhjwVsS5eA/AvDlAs0x7J
	 Ae6aaDgCmPrJwS+aNQwzOthV4olhbk5foutkUr7eDXRqMslV1WrZ5znSsUt2ISCP2e
	 CkhPHXqvGiVmhyv9a7aOYPW/588sxvMxzLNAsblsZG5tGIhUzOwsvBhJoNyXY5ZmPu
	 nbZ63ZmfSok0inZ0C45tz7tqFrNqT81KXj7tG0flklxneYz5XAFMm5pDyG3zDM+luX
	 0aNKTXRJKPNVA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E9B3808236;
	Tue, 22 Dec 2026 22:10:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net 0/3] dpaa2: assorted fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797740675.1311904.10222329420264108293.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 22:10:06 +0000
References: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
In-Reply-To: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 chleroy@kernel.org, linuxppc-dev@lists.ozlabs.org
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 18:52:43 +0200 you wrote:
> This series contains three unrelated fixes for the DPAA2 Ethernet and
> switch drivers.
> 
> The first patch fixes the dpaa2-switch interrupt handler, which passed
> an uninitialized stack variable to the dpsw_get_irq_status(). The value
> is also used as input by the MC firmware, so the stack contents decided
> which IRQ events were cleared.
> 
> [...]

Here is the summary with links:
  - [net,1/3] dpaa2-switch: initialize the status variable with zero
    https://git.kernel.org/netdev/net/c/ffc99c21915a
  - [net,2/3] dpaa2-eth: determine the needed headroom after skb_unclone_full()
    https://git.kernel.org/netdev/net/c/666d5b819e2a
  - [net,3/3] dpaa2-eth: increase the timeouts for QBMan software portal commands
    https://git.kernel.org/netdev/net/c/e753a0966003

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



