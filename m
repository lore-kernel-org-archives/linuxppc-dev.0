Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262AF606A688
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 16:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sy9lLQ5V
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmFRS6G9dz30T9;
	Sat, 12 Dec 2026 03:30:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797006612;
	cv=none; b=iZIsgvFHdykhr4Et4R2C6XbIwEcixoT85tCnYnRdKKm8y/tcu5A/2j3iu9V8HI4Uw48wNLhDdaRqmFk5e1Osrq/JHmJ/HXagyEkO4hcfJytIq7eLHNQjdHMUEGOze5eHgqq0GvCKruaCdb+uWiI6WcxD1XeZQFaj3Fqzfdeph9xcEGfGdc11G4s9lx0ao84TnQ+IwxXJQTcejhAg9PY3cE2DGomElJZcnXJYNCqWtdIULw4pf7LvD/RNnfck6hPJGZ60ggu5MWJ2mRn6tiamoI1FLAx2ztxk2pUwl7oz6bygVhzj6C2NPxGmFWqCOv5wvGO31mCOdbcMlN0tTvrYiw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797006612; c=relaxed/relaxed;
	bh=NHz0sjxgw/ljKhkDLnZvi01TCqS3nn+Ak67h5VOjiR8=;
	h=Content-Type:MIME-Version:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc; b=SU6gF15yJghC0NHRvNoMDFkNM3zUVRDwe3qKyn34kIKA0A9omlSnCGTHpWbhSynBdyjVEl9mEg43KUyXMYAPFmxi6AC3AG7jiN/fnrumvDUzlU3AI8arTH7BKujAs+HMRyB4IB7DpM5pRqWuCAleItG9NRti8Z1QUMjeo+McEnVXY6z/fSv6DUmlHiVHnxY/sx4lR5Czf+VJSGmJw1qjl1iRtK0riZ0uGkPGHbPqVYilk+W9r/gYIgBGK1D3/OVEHzAf42gSO84j7OLCfcDVUEtPG1aPD76VSV4fQQvPFizC6hSjD3mf2ion+VFvjBxpbLpFugh6tLiboRWQ7lkyTA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sy9lLQ5V; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sy9lLQ5V;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmFRS0Rzwz2ygJ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 03:30:12 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C97084346C;
	Fri, 11 Dec 2026 16:30:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C711F01563;
	Fri, 11 Dec 2026 16:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006609;
	bh=NHz0sjxgw/ljKhkDLnZvi01TCqS3nn+Ak67h5VOjiR8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Sy9lLQ5VTFRsBjxGAXpT+NrA0pQSrWGmuPDynZCYwkldAg5U5jfHLt26I7eqOZULg
	 MGZ7TURcwbwDVKopHV6ThbyKgQU/tK7/LDPKXvg4O5YswQuQFwXLS/tLB3MI7CY8BI
	 rk2fevGzGRUwgTl3P2GzXuTCNi/Ca2vM1WMozE4SssBUdQ0Q3K778ITA9MHPlV6Rjk
	 EGnV7ftSPOwRddX00BLhaN2OacZqtKAZxFxYJ9FObJJrNFZz+RdpVbcq1sHNOJFnLe
	 FsTZOf4NcYAKRBABPNpo8xhxKOsRaW3X6Tlf3xPPsT8DzUyhNYqgUogiFYUmx0TDrU
	 qZ8mlIbzaHRxQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BCC391B055;
	Fri, 11 Dec 2026 16:30:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v9 00/13] ibmveth: Add multi-queue RX support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700660815.784872.7116764625298730350.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 16:30:08 +0000
References: <20261201190216.62407-1-mmc@linux.ibm.com>
In-Reply-To: <20261201190216.62407-1-mmc@linux.ibm.com>
To: mingming cao <mmc@linux.ibm.com>
Cc: netdev@vger.kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
 sshegde@linux.ibm.com, nnac123@linux.ibm.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linuxppc-dev@lists.ozlabs.org, horms@kernel.org, davemarq@linux.ibm.com,
 haren@linux.ibm.com, ricklind@linux.ibm.com, bjking1@linux.ibm.com,
 shaik.abdulla1@ibm.com, willemb@google.com
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue,  1 Dec 2026 11:02:03 -0800 you wrote:
> ibmveth receives on a single RX queue with one interrupt, so all of a
> virtual ethernet adapter's receive processing runs on one CPU. On
> Power11, PHYP (the PowerVM hypervisor) can give the adapter several RX
> queues, each with its own interrupt and buffers. TX is already
> multi-queue; this series is about RX.
> 
> This is v9 of "ibmveth: Add multi-queue RX support" [3]. v8 patches
> 2-9 became "ibmveth: prepare the RX path for multi-queue" [1], now in
> net-next, which made open/close, buffer pools, interrupts, replenish
> and poll take a queue index, with IBMVETH_MAX_RX_QUEUES still 1. This
> series is the rest of v8, reworked after Jakub's review [4], and turns
> on multi-queue (MQ) RX on top of [1].
> 
> [...]

Here is the summary with links:
  - [net-next,v9,01/13] ibmveth: Keep a buffer pool enabled after its allocation fails
    https://git.kernel.org/netdev/net-next/c/5866e76321e5
  - [net-next,v9,02/13] ibmveth: Keep TX statistics per queue
    https://git.kernel.org/netdev/net-next/c/6b7a6698cd50
  - [net-next,v9,03/13] powerpc/pseries: Add hcall numbers for multi-queue virtual ethernet
    https://git.kernel.org/netdev/net-next/c/377031ad9d7f
  - [net-next,v9,04/13] ibmveth: Add RX queue handles
    https://git.kernel.org/netdev/net-next/c/ea5e7f338628
  - [net-next,v9,05/13] ibmveth: Register subordinate RX queues
    https://git.kernel.org/netdev/net-next/c/f8abef2eb8db
  - [net-next,v9,06/13] ibmveth: Add subordinate RX queue interrupt control
    https://git.kernel.org/netdev/net-next/c/5f4cb9bd4741
  - [net-next,v9,07/13] ibmveth: Add the MQ RX buffer submit hypercall
    https://git.kernel.org/netdev/net-next/c/292dbad86c3d
  - [net-next,v9,08/13] ibmveth: Start every RX queue on open and resume
    https://git.kernel.org/netdev/net-next/c/f3a2d857f34a
  - [net-next,v9,09/13] ibmveth: Keep RX statistics per queue
    https://git.kernel.org/netdev/net-next/c/704db97abc50
  - [net-next,v9,10/13] ibmveth: Keep rx_no_buffer across ifdown/up
    https://git.kernel.org/netdev/net-next/c/a39eb84eeaa7
  - [net-next,v9,11/13] ibmveth: Report per-queue statistics through netdev_stat_ops
    https://git.kernel.org/netdev/net-next/c/be6dc4f77194
  - [net-next,v9,12/13] ibmveth: Enable multi-queue RX
    https://git.kernel.org/netdev/net-next/c/e2a2365dc223
  - [net-next,v9,13/13] ibmveth: Allow changing the RX queue count
    https://git.kernel.org/netdev/net-next/c/85732021e62e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



