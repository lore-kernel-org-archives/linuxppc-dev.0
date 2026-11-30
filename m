Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8F5606A32F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FirZvujs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdTWm3Cycz2xyh;
	Tue, 01 Dec 2026 03:10:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796055028;
	cv=none; b=TEsO4F3EZR13QM2PmHAw7YqRJH0pY0lFDQ0TCQCyrypv4qmzLV6JDJhcQ7oAzuRn9n5OS+2wkdO3luQ6el9QKoUOgtS6NDLJERnWSVzmwW1rAWABxFiA26PSj2ggM34CoUIfAu1kbju3hKhULgM+5k6BOHdfjyRecnnmBskDd/7Eqdb6ur9YSuysAaiaI+EAmAqq+AU84sEWqff0oAGM78tfCaeOuci5hUjDlsqCH1A5kQ4x1Oteoh6pWd3oZuoQ3cuFlNZmNFV1pY46b4AjWUR21UaM4TjGtNvNLTWtVAq/f12EonZZOAOJpMA+Cfs9EL/ZLQa8f5tdKKqzWQbidw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796055028; c=relaxed/relaxed;
	bh=OUEaJmwqESdxvM4jQnf2GsYhNycFKOoZfJZCx4C7VBU=;
	h=Content-Type:MIME-Version:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc; b=WNi8jzdZp836kIlhpt23M57utpqTttoUP2jL+s3vjBu2VZupyTH9rjsOb5QOoaWbI2GilahaRMqPP117CpWXYQGL/SZLeT06+fMPBlEpLJjYt0NSuujgCWZXF+1h2M14llxOFr/0ahV2weJddRL8iwZ3zEvVwHA9Z0ChWlDDqb36dfZRqsXiqAtqTacYRTeVhPt1/N/UUi09wKf/HVaXni7Y4SSCBZTZ4ahv9wyUlz+weMuP/znfuPNr3VrOiRXPLJh+9juAt8pUbe6KyM2T8ErJ5PwfMj6vgGVAwmdhZF+xJZOLq5synTN/P6JjLdUpG4EH6kIHJI5U7uER9WeTag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FirZvujs; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FirZvujs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdTWk1k6kz2xnv
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 03:10:26 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AD4D5417C3;
	Mon, 30 Nov 2026 16:10:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802BA1F00898;
	Mon, 30 Nov 2026 16:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055023;
	bh=OUEaJmwqESdxvM4jQnf2GsYhNycFKOoZfJZCx4C7VBU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FirZvujsSUSAI71La7po6PCM0UT0G3W8BWiptcat3Bl6rwULJRxH+JDBwwgJb8KIb
	 NBokSvQV4ghN3LZHCK+AyzNpeTZZNO2l2qjewmF7I+LcUz1nZ5grHso6pJl9PYt4fb
	 VdvxI6se9nq5h58sVJMvRpny22qLr7y6BBoyE1y19XxvyER/tdkocAWlwBXEj7i8y+
	 vpC8SewST5VwZwenF1dJSLumcdrf2R+1+Obq1rRIdUvu/RFM61UnMyZgu75XYl/IGk
	 djNyfSc3VNkFd14r3RnDGiqnKxsybX64y1U6Wq0tAwM1zV7WG+VpqRxfy9lolL1CAT
	 1B6Wn2SiqmEzw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7173539E4DAB;
	Mon, 30 Nov 2026 16:10:23 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/2] ibmveth: two TX and reset fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179605502199.3403811.4379247868395033122.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 16:10:21 +0000
References: <20261123075102.2962-1-mmc@linux.ibm.com>
In-Reply-To: <20261123075102.2962-1-mmc@linux.ibm.com>
To: mingming cao <mmc@linux.ibm.com>
Cc: netdev@vger.kernel.org, nnac123@linux.ibm.com, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
 ritesh.list@gmail.com, sshegde@linux.ibm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linuxppc-dev@lists.ozlabs.org, horms@kernel.org, davemarq@linux.ibm.com,
 haren@linux.ibm.com, ricklind@linux.ibm.com, bjking1@linux.ibm.com,
 shaik.abdulla1@ibm.com
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 22 Nov 2026 23:51:00 -0800 you wrote:
> Two independent bugs in ibmveth that exist on today's kernels.
> 
>   1. After ethtool -L shrinks the TX queues, a sender that already
>      picked a removed queue (AF_PACKET PACKET_QDISC_BYPASS, pktgen)
>      can memcpy into a NULL long-term buffer. Drop that packet, and
>      stop TX with netif_tx_disable() so a sender already in xmit is
>      done before ethtool -L allocates or frees a buffer.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] ibmveth: drop TX on a queue whose long term buffer was freed
    https://git.kernel.org/netdev/net-next/c/eeb2b4377350
  - [net-next,v2,2/2] ibmveth: do not reopen a device that was set down before reset ran
    https://git.kernel.org/netdev/net-next/c/60838e936e1c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



