Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BA2606A325
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 12:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Ly00S9N/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdN5z0rzCz2xRm;
	Mon, 30 Nov 2026 23:06:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796040375;
	cv=none; b=FhUA3H/EZCQTp4g5jrXCHpDORQhjcvoxm+oDRjw42eEWxS6aNQrp8Hi4RXieYWsQP91qrILcMZOe+x/o+7AwLcUXcTJ3asctD207c51G2qMM7XDi8l2owmCE4qLEdQfn0DAObqNzI49iavB5qGL+M6fmorjXnxMZsfRIhcltxEQLFCZ0DDCt77HIrD1PJH7ZQuMDuwsfZ9sA58Yvb51o/JmSDLTqV6HIq9a9lzHE29zUpgecxuFqAdmdcdTFH1HBFJkEZfbbaswV1NHJUWp+yZmu+LJ13Pyepq3qngrHJoMdYAdAZp7Lc6Jt9XZWaquzgbXtv3pE7iOMuifT3TNBcA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796040375; c=relaxed/relaxed;
	bh=PGuvYYuL+37BOVT47QH7Zu/42NoVrChaoZJs5fuY1vE=;
	h=Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=najp9jxCFPgnz3tToRhhPwbrp7rlMPHds2wIZCExTGJHbriEMf3Rt3jcTAn+hhIPkQU7QGmzI2KiJzdP+Ium8sp2toLHKjPOUKxm18Tixkii5nVxXOm5F8tKiheOcLvEgYRv8ernYJsAorTUWPeo0B66eFTeXzyEDI9RmZr0KlsTCpeHP23JQ1I8h5XWaNLwjvfqOjPTVFFhfJqw4p7DZIBdMrT4e7g3DZP9WH1x/IUsvLFbN+EiWmU+iTu7CzE+5oE5jw/JV5TjYhf+wma500LVwjVQd4YecMD/iG0ogDZhA0BVnYGHTjmXkCrFSaz6RXk2ucP2pMov75Uv7zqkAw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=microchip.com; dkim=pass (2048-bit key; unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Ly00S9N/; dkim-atps=neutral; spf=pass (client-ip=68.232.153.233; helo=esa.microchip.iphmx.com; envelope-from=prvs=78763810b=daniel.machon@microchip.com; receiver=lists.ozlabs.org) smtp.mailfrom=microchip.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Ly00S9N/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=microchip.com (client-ip=68.232.153.233; helo=esa.microchip.iphmx.com; envelope-from=prvs=78763810b=daniel.machon@microchip.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 63 seconds by postgrey-1.37 at boromir; Mon, 30 Nov 2026 23:06:13 AEDT
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdN5x2lt1z2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 23:06:13 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796040373; x=1827576373;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hekcY+dZ7nsk6YswTOxqnQLjxfLjYPW50sPN6GWZGhs=;
  b=Ly00S9N/mRDV7pFem2PqVO9ted34VxYOg7CAUjSc/WyF0mDEk4ICWUfy
   BjdwAkj4Sohk78NxEzI3ymXegAQed7xlGF2pEcnwSLbpPfb4b2Rw2HUmR
   rM3TYikYNdG0Jhd9uKJD0d1kNcVFI9V/JMzqdof4CrYoV8gBJkGujci48
   nZ/zdesxV4YEeKFzwjAnjZmpQNmhSztCMPbRM2XW09T345ynSkUfDWPWW
   Qty0FsgLQwJe0V290yN55ZTB3N8BxibYhVVj/yctFdeCBsHJlVbqa3J93
   Mjk7J6RfQ90dA3vkivFvtnU4YkvmwCxPSH0R1w+J5zLiPCIKZuLW3JUHq
   w==;
X-CSE-ConnectionGUID: yn+XeoUqTaCAAyxwmdk/TQ==
X-CSE-MsgGUID: yHU640m6RX2wrQKg3grZrg==
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="298629099"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:05:06 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 30 Nov 2026 05:05:05 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 30 Nov 2026 05:05:02 -0700
Date: Mon, 30 Nov 2026 13:05:01 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Mingming Cao <mmc@linux.ibm.com>
CC: <netdev@vger.kernel.org>, <nnac123@linux.ibm.com>, <maddy@linux.ibm.com>,
	<mpe@ellerman.id.au>, <npiggin@gmail.com>, <chleroy@kernel.org>,
	<ritesh.list@gmail.com>, <sshegde@linux.ibm.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <linuxppc-dev@lists.ozlabs.org>, <horms@kernel.org>,
	<davemarq@linux.ibm.com>, <haren@linux.ibm.com>, <ricklind@linux.ibm.com>,
	<bjking1@linux.ibm.com>, <shaik.abdulla1@ibm.com>
Subject: Re: [PATCH net-next v2 0/2] ibmveth: two TX and reset fixes
Message-ID: <20261130120501.wkwn2i6uuesh7v7m@DEN-DL-M70577.microsemi.net>
References: <20261123075102.2962-1-mmc@linux.ibm.com>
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
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261123075102.2962-1-mmc@linux.ibm.com>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mingming

> Two independent bugs in ibmveth that exist on today's kernels.
> 
>   1. After ethtool -L shrinks the TX queues, a sender that already
>      picked a removed queue (AF_PACKET PACKET_QDISC_BYPASS, pktgen)
>      can memcpy into a NULL long-term buffer. Drop that packet, and
>      stop TX with netif_tx_disable() so a sender already in xmit is
>      done before ethtool -L allocates or frees a buffer.
> 
>   2. ibmveth_reset() closes and reopens the device without checking
>      whether the admin already set it down, and can bring it back up.
>      Skip the reopen if the device is not running.
> 
> Both came up during review of the v8 multi-queue series [1]: patch 1
> on v8 06/15, patch 2 while splitting that series. Neither was
> reproduced; the fixes are based on analysis of the code paths, and
> each commit message says so. They carry Fixes: tags, but the
> triggers are narrow and the second multi-queue series builds on them,
> so please take them through net-next. The first multi-queue series,
> posted separately, does not depend on them.
> 
> Tested: on a PowerVM LPAR: ethtool -L TX shrink under traffic,
> ifdown/up under iperf3, and a queued reset while the admin has set
> the device down. v2 on QEMU pseries only: TX shrink and restore under
> UDP traffic, MTU change, open/close churn.

1/2 was pretty easy to reproduce in QEMU:

  BUG: Kernel NULL pointer dereference on write at 0x00000000
  NIP [c00000000009dac0] memcpy_power7+0x40/0x7d0
  LR [c00800000079104c] ibmveth_start_xmit+0xd4/0x550 [ibmveth]
  Call Trace:
   pktgen_xmit+0x144/0x1490 [pktgen]
   pktgen_thread_worker+0x12c/0xaa8 [pktgen]
   kthread+0x124/0x130

With the series applied, the splat is gone.

Nit: in 1/2, the same buffer is called "ptr" in ibmveth_allocate_tx_ltb()
and "ltb" in ibmveth_start_xmit().

> 
> Changes in v2:
> - 1/2: wake the TX queues under netif_tx_lock_bh(), and map a new
>   long-term buffer before publishing its pointer (Sashiko)
> - 2/2: say the bug was found during review and was not reproduced
> 
> v1: https://lore.kernel.org/netdev/20261119000235.15622-1-mmc@linux.ibm.com/
> 
> [1] https://lore.kernel.org/netdev/20261109235556.60604-1-mmc@linux.ibm.com/

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>

