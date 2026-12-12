Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5461606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 08:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HXkf0Xyx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmfZF2f5sz3bcr;
	Sat, 12 Dec 2026 19:22:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797063749;
	cv=none; b=fv7ZARoPyjQW9Ggu4+VIuk6U20whdq3yevI3prH1+TynhUAyEMUzc8LrMkav9CvmS7Q+1LKSqMT1pHzA2rJcoKM5JRSOzb4BUiGG1Q/Xcu8isRZH13hLawGtfTrlcbrpnlPnGjViiM7ev4HYdXxkd20Svyo655cfPxtAsskX8pFTO60jAGE8J7HLUdLkGerdpu2oBi7M+4Ji3ZWm/Cq7MwqJqoSX7n61mWRVwXum/B6Hdr7syM3tf3X9H1jETWoBNdj3j9AttQwfe9NmjG6AftOHuafRoF2FVZxkchGqYpJSMWwUPfftEdPbaS60tADIE2cL92/fQs1hZP37ttVCWw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797063749; c=relaxed/relaxed;
	bh=LjQ/zcpKAquwUDghIgmPlI7597UlUjh4zcZ7Att7lfU=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=lppAxnFPdDvsdDbURqXprXDFxzXQLffRpUfKeA944YaPl6RUakVD+UKd8rwh784t3z+7UaNA/VQ5UGgQSGVYJGM5PSHO7p4vqzpm2h17xcmtV6LBipDsbrZphcpPOHxjWdsedLVMwIV5iM0MJtuCV74uRAH716snMyqcPsPPj+OD+EruFxeTzKDfSXQISiYVcErNRWMuh7hmISlbLc6YPGf2gVf4ESZdDSNpqERF9h+++0hn9dnfdjC0eglBDh3kVdANvbgUmgK797uJB5VIDtiDqiHMyzzxPAZZei1gWzGHdSVLJ8lWb2hSu39bI43hx6qSTyO6UUp1YA/l8l4Dww==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HXkf0Xyx; dkim-atps=neutral; spf=pass (client-ip=185.246.85.4; helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HXkf0Xyx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.246.85.4; helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmfZC4j1Zz30WF
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 19:22:25 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3085B4E41984;
	Sat, 12 Dec 2026 08:22:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E912760439;
	Sat, 12 Dec 2026 08:22:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AD4A811ED0D21;
	Sat, 12 Dec 2026 09:22:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797063735; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=LjQ/zcpKAquwUDghIgmPlI7597UlUjh4zcZ7Att7lfU=;
	b=HXkf0XyxbpjbBcBXrlTPlMrDaDT5PwsEheDuo0tyyVItdHQJkSvljAcoNweFCf+vlgZ9jm
	gwEy37C2T/0yDlUmasNT4cVgnORhWwLkcEoO2oYIM725GKoGP8SjckGVf+xNu6hx2uzAEA
	Jole7WD99QigBpL1cVvK5qXO6skyLB1AaekvWGkWN7AD/pgdLxdKGxZAPx/hZJO4VK/GPi
	delPTusfwTnLboQdGlv+ExKx2DADhJv108yFqAoapH/CDrA8HMpkbiUEE+QBd5p4R0bqr7
	smPScMsn0Q7dgC27R46hz657BMo/DJTDPQNUVHmSOe46K1fHQAIbpifpZxdcrA==
Message-ID: <758b0aab-b839-4851-a062-156d3b00b43c@bootlin.com>
Date: Sat, 12 Dec 2026 09:22:09 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: ucc_geth: init priv fields before
 register_netdev
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Cc: stable@vger.kernel.org, kees@kernel.org, rosenp@gmail.com,
 horms@kernel.org, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/12/26 05:18, Yuanfu Xie wrote:
> ucc_geth_probe() publishes the netdevice with devm_register_netdev(),
> which releases RTNL before returning, and only afterwards assigns
> ugeth->ug_info, ugeth->dev, ugeth->ndev and ugeth->node.  ugeth comes
> from devm_alloc_etherdev(), whose private area is zero-initialized, so
> between the registration and the assignments ugeth->ug_info is NULL
> while the device is globally visible and usable by name.
> 
> During that window an ethtool rings read (ETHTOOL_GRINGPARAM over
> SIOCETHTOOL, or ETHTOOL_MSG_RINGS_GET over netlink; neither requires
> CAP_NET_ADMIN) reaches uec_get_ringparam(), which dereferences
> ug_info->bdRingLenRx[0] with ug_info == NULL:
> 
>   BUG: KASAN: null-ptr-deref in uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
>   Read of size 2 at addr 00000000000001a8 by task trigger/77
>   CPU: 1 UID: 0 PID: 77 Comm: trigger
>   Call Trace:
>    <TASK>
>    kasan_report+0x96/0xd0
>    uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
>    dev_ethtool_locked+0x735/0x3a30
>    dev_ethtool+0x5c6/0x710
>    dev_ioctl+0x1a5/0x7a0
>    sock_do_ioctl+0x147/0x190
>    sock_ioctl+0x2f6/0x410
>    __x64_sys_ioctl+0xc6/0x110
>    do_syscall_64+0x116/0x5f0
>   </TASK>
> 
> The crash happens while the trigger holds RTNL, so networking
> configuration also hangs afterwards.  The ndo_open path cannot reach
> the uninitialized fields before the MAC is written, because
> eth_validate_addr() rejects the all-zero address; after
> of_get_ethdev_address() writes the MAC only a few instructions remain
> before the assignments.
> 
> Fix this by moving the four assignments before devm_register_netdev().
> All right-hand sides (ug_info, device, dev, np) are already available
> at that point, and no failure or remove path depends on the fields
> staying NULL until after registration.
> 
> Found by a static analysis of probe() ordering in network drivers.
> 
> Fixes: ce973b141dfa ("[PATCH] Freescale QE UCC gigabit ethernet driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on the shared x86 forensic kernel (Linux v7.3, KASAN + LOCKDEP).  The
> window is only a few instructions wide, so a kprobe module (included with the
> private reproducer) delays the return of register_netdev() by 1500 ms to
> widen it, and the device is a synthetic platform_device whose OF node matches
> the driver, built out-of-tree with a compat shim for the PPC big-endian
> accessors; the driver sources were byte-identical copies of v7.3
> (ucc_geth.c 4a56c99477e4..., ucc_geth_ethtool.c c69d4aa1aa83...,
> ucc_geth.h 5fe120ab851d..., each identical to master b83b037f934e).  Before
> the patch, 3 out of 3 runs hit "BUG: KASAN: null-ptr-deref in
> uec_get_ringparam [ucc_geth_driver]"; after the patch, the same trigger
> produced no crash over 10000 ETHTOOL_GRINGPARAM rounds in the same widened
> window.  A further unpatched run in which the trigger dropped to uid/gid
> 65534 immediately before the ioctl hit the same report, with UID: 65534
> in the KASAN header (the ioctl itself needs no CAP_NET_ADMIN).
> Also builds clean on PPC32 (v7.3, four builds, no new warnings).
> On current master the patch was verified with git am and checkpatch only.

I do not understand how you tested this. "the shared x86 forensic kernel" ?

This IP is found on Freescale PowerPC devices, and you have a depends_on PPC32
in the driver's Kconfig.

You added a "compat shim" to test a driver for a device you don't have on hardware
that doesn't exist on a CPU architecture that's never going to be used for this device,
and give a KASAN splat as a result, this has very little value IMO.

There's no need to go this far to prove the code is incorrect.

Frankly I don't see that as being worthy of going thought the net tree, this
should go to net-next like all the other theoretical bugs found by "a custom
static analysis tool"

Maxime


