Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7601D606A338
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 03:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PI8WoGsY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdlxY1KNbz2yD3;
	Tue, 01 Dec 2026 14:00:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796094017;
	cv=none; b=W6tDyqQayVOTKIJV788LDveKBhayhga/ZN+7RlNqKQo5XKNZd6WrLqpauDksHqVqQtKjXDBgETB45YaqaV9pwkgh6aBiAkdfKdK5iLWUGCVynlviwuaz61CkWooQvtXjid1QrpA7Qae01P7EXyayz+BApQVdWnE+mQTrCaygSybRhpGDSrRCdARo7ze522l69IHcCrCIks3c7Qzmg8dR2prLkDuFvufpvyhLJKmoPodYH5kmZW8udPZUCWARRIFAi4PkAjovRt9WPryvn+GFd9hx+1+ghWD9vyWlOt+3dGtOTSVnM8bSyWDVkw10E3Ej9i6ONean/IXFqeCJUCa6pg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796094017; c=relaxed/relaxed;
	bh=hlP2JrfaSJP/a4x7dXqVrXAlwVEkiaG0kXJT2WmtuCo=;
	h=Content-Type:MIME-Version:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc; b=Jn25FdCcJ3HLd3eLRZNh67+Ze8UhSmPM+ahSeqixCFhc3NBPVBSzVMEoJDXd6LwmRBAqrKkJOR107/p/OR87RYmfSQ037d30UaVFCqdqCGtF++qG3osrOi8SnXNDt+2MolFx+PPzna4b0m4wAmYJRm7SClKREySYS4uI7EFuCUiLw12vZgZlWG5IodGMFSTdCBkM/L6pHIzQDQPHoaxaMacWfiDvMQdwxyxkG1HeZPKbXM/4iKSlCZhtBMeHsyZbA15GnAbSPX7OzOxsxoUoVMzA5A9GJkDaITrdK+bcci2bQbphriqfpVys6jTNtayirVUWbvRPpoDdWEzww5WNGQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PI8WoGsY; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PI8WoGsY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdlxX4DV2z2xlq
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 14:00:16 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6402142354;
	Tue,  1 Dec 2026 03:00:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E54F1F000C1;
	Tue,  1 Dec 2026 03:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094014;
	bh=hlP2JrfaSJP/a4x7dXqVrXAlwVEkiaG0kXJT2WmtuCo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PI8WoGsYVWxRATghK97MUEdAS8Ss3BaRkFKiHu1p8rXLrucmqTrrSkeIR6y34L5Vd
	 60ey5VtuvPxrSGrlC1JRyG+lNXV6LScCwv2kbK+60WtsBoXDJq6E1A5XXEU4UgI2be
	 gTKsQXJlQ0npwvn1HLeztSQFQdf21JAd6iuv2f4/stg0XVJYL1oRbSUIH8rFGbZhe/
	 3GvV1FbnWimnEPSQmYoive28vk4MOg2y9GlxiQR8ggMtejwlTKPTckKwjsgPbttyDk
	 dws5Y17Gqkg1KEtis9YCLXUlGr2pCHz912JEFj3cZ3d5yrYo126ssYU7yQNqzblDOS
	 zOk0zTKhRkEkw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3472138068C0;
	Tue,  1 Dec 2026 03:00:14 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2 0/8] ibmveth: prepare the RX path for
 multi-queue
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609401274.4152033.13146714419047911908.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:00:12 +0000
References: <20261123075136.3278-1-mmc@linux.ibm.com>
In-Reply-To: <20261123075136.3278-1-mmc@linux.ibm.com>
To: mingming cao <mmc@linux.ibm.com>
Cc: netdev@vger.kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
 sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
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

On Sun, 22 Nov 2026 23:51:28 -0800 you wrote:
> ibmveth receives on a single RX queue with one interrupt, so all of a
> virtual ethernet adapter's receive processing runs on one CPU. Power11
> firmware can give the adapter several RX queues, each with its own
> interrupt and buffers.
> 
> This series only reshapes the existing RX path: open/close, buffer
> pools, interrupts, replenish and poll now take a queue index.
> IBMVETH_MAX_RX_QUEUES stays 1, so every loop runs once. Same
> hypercalls, same ethtool behaviour, no new ABI. Multi-queue enable
> is a later series.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/8] ibmveth: Prepare MQ RX adapter data structures
    https://git.kernel.org/netdev/net-next/c/09a20f1c4a7d
  - [net-next,v2,2/8] ibmveth: Refactor RX resource allocation for MQ RX bring-up
    https://git.kernel.org/netdev/net-next/c/dc027baa849b
  - [net-next,v2,3/8] ibmveth: Refactor buffer pool management for per-queue MQ RX
    https://git.kernel.org/netdev/net-next/c/bd218d43efae
  - [net-next,v2,4/8] ibmveth: Refactor RX interrupt control for MQ RX queues
    https://git.kernel.org/netdev/net-next/c/f34a001a50d3
  - [net-next,v2,5/8] ibmveth: Refactor TX resource allocation in open/close paths
    https://git.kernel.org/netdev/net-next/c/ac67fa2a4408
  - [net-next,v2,6/8] ibmveth: Add RX queue register helpers for MQ
    https://git.kernel.org/netdev/net-next/c/010e77862814
  - [net-next,v2,7/8] ibmveth: Pass the RX queue index through replenish and poll
    https://git.kernel.org/netdev/net-next/c/a127b2b4bd38
  - [net-next,v2,8/8] ibmveth: Split RX poll into per-slot helpers for MQ
    https://git.kernel.org/netdev/net-next/c/ea25991402e7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



