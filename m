Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E993606A329
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 03:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FC7VCtqL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdmc16hJzz2yMk;
	Tue, 01 Dec 2026 14:30:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796095809;
	cv=none; b=hTSu/3Ryv6RrTXi5zrc7WqTqYptbVUNTdfdIlTSYuf6fgKsLoo0gJxSSIV+gE5A5BtO/nyGO5P13bpBHX4fgQsGlSOClxTnR2bGE+4LeXWd7AGZjgzj7kKsWErupOIVHrBgtrhelVwCoUFVE7PcpHoVfpYpLSvh0E8Fmp+Kw/HvyDMiICwsnO573CBhOY+aOpeki+8/bVgoRz61hW2ZdIO9gQywnvrq6+8yCMo+sTUkaZUvPGYMKL7NeW0pHcJN4BirXJTD03CwqfULseOL423+yFkMpQOHOQ/UMCJmzeLexvxHYPQb02jpXgu1LnVEpv8sH5SdxR5mFZgaZMXiQQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796095809; c=relaxed/relaxed;
	bh=/S2nxGQmyqDYjjpKWNt+fEYn3PFiksDH2IopC9aPJt8=;
	h=Content-Type:MIME-Version:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc; b=g7Y6KAFYAZMMgKKOin/uwT5++D79l5QsLxcw6nKk3CTlrKteiunOsudnU/sUrhcvqow7ZkG8J4FtlO3WHG4nIHuidb0TnXJ0wLOTPCERxA2JBiZjYu1vvwsBzEKI9ub8O2nllcvbo+v75QUpiA8ugc1Xka5B2P9RaN1owT+zDLz3tde5JSZiu2crrKa78jUNrluWqItdCldJWOzODRYbo5CahNOUt2/pfTgaG1ZKzlTD6ikW77Xl4xx8DP5g1g9W8ViuI4wP03GdE1a+TjZu0s0hhoBGod4W1GQIYQGIIuEhbJP410/swmNvApBtoaU/GGPNWzHc35KQnbB0xGqjRw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FC7VCtqL; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FC7VCtqL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdmc03t1Tz2yHD
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 14:30:08 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0F6A9605FE;
	Tue,  1 Dec 2026 03:30:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6B501F00893;
	Tue,  1 Dec 2026 03:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796095805;
	bh=/S2nxGQmyqDYjjpKWNt+fEYn3PFiksDH2IopC9aPJt8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FC7VCtqLtaRTNxiF6A7+91KQVhcbxLbIG/9JXFYJoyl0bcbakhlrPv4VqHzb0r4yr
	 w1l6s1HozYiMX2ayLccyUs2jwDEZn4ePYBMDbW027B125FH+hhcAYEt08+moiPXHeV
	 JX7r1c6cwySLKGSXu+apSQZ3Zh629vCwxsTtYI6Jb/E6VlwXHnMI4B0isWrSGrQBk/
	 Z4n8FJlaLuE/FESNfFf7WB1o/eeT3ix0YX4Tq2RWnuxDDC5YG9JiF80g347NrL0/IG
	 kfOoT+IX7g9H57utDUSVq2/fMizrX+//QlDgZ6Eyoo5S5UMMpiRFQ6HP8hTJTDT0xR
	 UVbIo4Wzcqcig==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE7A938068C0;
	Tue,  1 Dec 2026 03:30:05 +0000 (UTC)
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
Subject: Re: [PATCH net] MAINTAINERS: update ibmveth maintainers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609580453.4168356.10017259737300255530.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:30:04 +0000
References: <20261124184241.40470-1-mmc@linux.ibm.com>
In-Reply-To: <20261124184241.40470-1-mmc@linux.ibm.com>
To: mingming cao <mmc@linux.ibm.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 maddy@linux.ibm.com, mpe@ellerman.id.au, linuxppc-dev@lists.ozlabs.org,
 davemarq@linux.ibm.com, bjking1@linux.ibm.com, nnc123@gmail.com
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 10:42:41 -0800 you wrote:
> Nick Child has left IBM. Take over maintenance of the ibmveth driver,
> and add Dave Marquardt, who reviews ibmveth patches, as a reviewer.
> 
> Acked-by: Dave Marquardt <davemarq@linux.ibm.com>
> Acked-by: Nick Child <nnc123@gmail.com>
> Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
> 
> [...]

Here is the summary with links:
  - [net] MAINTAINERS: update ibmveth maintainers
    https://git.kernel.org/netdev/net/c/5b5339693f00

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



