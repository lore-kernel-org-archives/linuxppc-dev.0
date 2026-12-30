Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A294E606A68B
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 15:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=LWoLt5VD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jztgd2Wbhz2ySV;
	Thu, 31 Dec 2026 02:06:05 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798643165;
	cv=none; b=diwCQp5gC8U1iosTdLHhWcKuEcBBNQj7G2y0idabwHt66VzT8u/pza2H/gF87lj6BylFVbC+x1myBvtGI+BkgDXAO416fMOGPSfPIUBDIH1AZF/3zuEnx+8oqesze0WBeTqnhgcWZIZ6LheOt824lYV1u58TR1qwuGPi7/+UhIEDkfpruup7KqE1u/0/bXBczMT4Q2/9/Avnfs4jl6eMcXT6pbaMVD9IAaHhrq3Ozqm+L2KC9tuM4RSVtLHwggZ3g0JdS1bMSfJKMGTFId9DcOhVANd/Trlaf2wdtp1seYvtOA1nt3xcFdGmuW3C7TWar9XrA30oMajwp8DwoqTJwA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798643165; c=relaxed/relaxed;
	bh=0/dXJIz0n5/eqE1OO0C3bZ1YARwwcO5BvPa5LoBXId0=;
	h=Message-ID:Date:MIME-Version:From:Subject:To:Cc:References:
	 In-Reply-To:Content-Type; b=YgAk9SvmsfmO7V9tdk3QDcR7hdJWtV+SaICXh1TshrZ1s9+hRUCG+Gap9RB/Nsh++d4ivQCFjFhRcAhsnIAzDjPhP9WA4CMvFyF0gn9XDh8Q40HMv9S3q8u4QFCJxebgNKkdHLVo5/YGaWRx1ugFHSpNUDZoRJ8eWwkWW8vnwPON0XuLJaPlpkfylH2qPo8Mk9FVEWYyI1C2QqSMWakjpLAj9s+w88cDQWosc8UCpfxo9UAhfkZGfTOOuaR28M+Y0ocy+2F+RfNc+O0nz2iOx2qR6hYPZkDcarHeHKNGFVNNbmc2cos/8MRI1jW/XCz65pVJfZjVMdCdCmSxTp1rzg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com; dkim=pass (2048-bit key; unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=LWoLt5VD; dkim-atps=neutral; spf=pass (client-ip=178.251.229.89; helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=lists.ozlabs.org) smtp.mailfrom=nabladev.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=LWoLt5VD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nabladev.com (client-ip=178.251.229.89; helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=lists.ozlabs.org)
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jztgZ5VpXz2yCr
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 02:06:01 +1100 (AEDT)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1A75B10CE93;
	Wed, 30 Dec 2026 15:57:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798642657;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=0/dXJIz0n5/eqE1OO0C3bZ1YARwwcO5BvPa5LoBXId0=;
	b=LWoLt5VDDZ1HObYoiTo3VKs16a3OOdL8x0+zl3rCJ/xoEqHrfFlLGcTfcVEc31lkGQR9oO
	UYtDVRB5zWWNCbmdkyN7dGb4vpS60DkFoiSD2AeWHLLVljjiNx7loXcyV+oZafz347ldw6
	aYwOllYqmKypmLkbRN0yF6WQMZJTVnRuHitEBBlec7W+8N9o3mL5KdwExb/Fy0OURTLT4G
	5TfSiFkygoIZehWwBJTgVP+bWeQvW+gyP+GcOXVmTl/HZQfaf4lAnKX/Bc7vSRTNzGG4Yl
	l/78S2N14SMqABUGfuYPnXe+wOuI7gHV+gKwKJAQFL8CBkvSMxINYMxFDwY1hw==
Message-ID: <7c5d1290-f651-49a8-afa0-87698cc7286c@nabladev.com>
Date: Wed, 30 Dec 2026 15:57:35 +0100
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
From: Marek Vasut <marex@nabladev.com>
Subject: Re: [net-next,PATCH 2/2] enetc: Make eMDIO MDC rate configurable from
 DT
To: Vladimir Oltean <vladimir.oltean@nxp.com>, Wei Fang <wei.fang@nxp.com>
Cc: "Frank Li (OSS)" <frank.li@oss.nxp.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Clark Wang <xiaoning.wang@nxp.com>,
 Claudiu Manoil <claudiu.manoil@nxp.com>, Conor Dooley <conor+dt@kernel.org>,
 Eric Dumazet <edumazet@kernel.org>, Frank Li <frank.li@nxp.com>,
 Jakub Kicinski <kuba@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 "UNGLinuxDriver@microchip.com" <UNGLinuxDriver@microchip.com>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "imx@lists.linux.dev" <imx@lists.linux.dev>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>
References: <20261016193344.115518-1-marex@nabladev.com>
 <20261016193344.115518-2-marex@nabladev.com> <atKDNdxl0w65s8yQ@SMW015318>
 <DB9PR04MB933217F7ADCB6223A44DACA7889A2@DB9PR04MB9332.eurprd04.prod.outlook.com>
 <661412ff-3942-4d1c-be6f-1ef6c54620fd@nabladev.com>
 <AS4PR04MB933821150913BDCF35C4827F88982@AS4PR04MB9338.eurprd04.prod.outlook.com>
 <fe920b05-6d89-4dc1-83d3-0664fbc2e00c@nabladev.com>
 <AS4PR04MB93389CB9849950CFD78411DE88672@AS4PR04MB9338.eurprd04.prod.outlook.com>
 <ucqfjqsvvnxp7csa53lsbtxxeti4n53wdrybzuemargqkt556y@amr6rfv5oq4f>
Content-Language: en-US
In-Reply-To: <ucqfjqsvvnxp7csa53lsbtxxeti4n53wdrybzuemargqkt556y@amr6rfv5oq4f>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/21/26 5:15 PM, Vladimir Oltean wrote:

Hello everyone,

I apologize for my late reply.

> On Tue, Oct 20, 2026 at 10:43:12AM +0300, Wei Fang wrote:
>>>>>> For ENETC device, we already have a 'ref' clock in the enetc node, so
>>>>>> devm_clk_get(dev, NULL) may get the 'ref' clock rather than the system
>>>>>> clock of NETC.
>>>>> Shouldn't the clock be described in the MDIO DT node ?
>>>>
>>>> The enetc_mdio_read_* and enetc_mdio_write_* interfaces are not only
>>>> used by EMDIO devices, the ENETCs and NETC switches also use them.
>>>> NETC switches and ENETCs can access external PHYs or internal PCS/Serdes
>>>> through their own port MDIO registers, instead of through EMDIO devices.
>>>>
>>>> Your first patch only modified the EMDIO binding-doc, not the ENETC and
>>>> switch binding-doc.
>>> So I need to patch also
>>> Documentation/devicetree/bindings/net/dsa/mscc,ocelot.yaml ? Any other
>>> binding document ?
>>>
>>
>> fsl,enetc.yaml and nxp,netc-switch.yaml.
>>
>> However, once again, I don't highly recommend adding a clocks property to
>> the DTS to obtain the MDC source clock frequency. My reasons are as follows:
>>
>> 1. The MDC source clock is the NETC system clock, which is a fixed configuration
>> with a fixed frequency for each SoC, hardcode the rate in driver is simpler.
> 
> In the RCW project (https://github.com/nxp-qoriq/rcw), we have for LS1028A:
> - R_SQPP_0x85bb/rcw_800_sdboot.rcw and R_SQPP_0x85bb/rcw_800_emmcboot.rcw:
>    set CGA_PLL2_RAT=8, giving 800 / 3 = 266.67 MHz.
> - R_SQPP_0x85bb/rcw_1500_gpu700.rcw: sets CGA_PLL2_RAT=14, giving 1400 / 3 =
>    466.67 MHz.
> 
> Apart from these, yes, the other RCWs do set CGA_PLL2_RAT=12, giving 400 MHz.
> But the statement in general is false.

I have now submitted a V2 patchset, I hope it is a bit better than this.

