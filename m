Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EF1606A32D
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 21:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=RScnBT9x
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgSz86CDrz2xMt;
	Fri, 04 Dec 2026 08:52:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796334756;
	cv=pass; b=S/OVPRM0tRNUNGgFOL9tZRxxFz3hUbK1uXxsJ8502mMq4Eogk+O8e3d6xrS2FICezSOdaAxvbAs7Q24JL7WX28DV7gC1LAlFp23e1kzMd7DUiMaNAvBebPy57nDHrHiwgBSaqlkZD+FvIhfKoL17DqvpUTXy8JgvNeCd4GQ3dDKnxSo7A0CSEH3WC/0atnjTd3EAgzPPCEcpgFzAzqiDGoJyuXSyakS4ibb0o0zrrgxFi0VmYuJU3z6tlznJNrEiruXNtcBaVX6U+FnxqSnTBC5MaX4gOmFKOwCdIAmLhoT/HCkydl/Z9uLUAcXZOQQB93I/aMi6wrvWRaapH8UPRw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796334756; c=relaxed/relaxed;
	bh=I+SIOkiXdHnXS7+YXu03AssP3csbgQ3gl6WVWnYzgJ4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=NvDG4jkz3ySURliHQGdT5nbkJAjh2WfIhzXIJzSDl5xJuB1p141BVLLabfaF+tyHWJ+7aMPuPZKFxz/XR+k9XlVYAImTNgXkdH5U6ycf9GrpcPYWwfCclLR1KgOSQMxtb6/C1G3psuy1oG4W02sZYi87tazr+l1qRl8C94/rTBrnTzw4TPhf1eZd7xAJvqHvy2Za5voddUOpk0TMJt48EBd5Hk1a1ZykmxdKhxMnv/Xv585DlBpY3SYBCR6PCNJZzBdj1XzGddFEOF8xyyHDUD0JNO8YapJIqFDdf0iGrtF0zLJfiIRA3VCXJK4HVNBC+dY3L/mVIYnjIpfaGkb/qQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=RScnBT9x; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=vladimir.oltean@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=RScnBT9x;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=vladimir.oltean@nxp.com; receiver=lists.ozlabs.org)
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgSz74HNfz2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 08:52:35 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iyMUPkxW675c62CIKD/BEZmjt/UMAbFN3WpyH5Im6ruzlvq2lmrv1mzlcBO/jY25XESBQD3cinr5xRfF3FpDqyAep7lBTydMdzH+LbWkAzA8IOcst8IDSpdEQDFUjJMhuJavJ5XXi1J+NjT7IDXZrk9qZur44yO2jCZ34XHorHMKwnmBGyPrIZRUTeEr75oz5uf7r452JQXHmVyxhAqC3/4df58WETzYttzLtpe13oXlYJtdg+0zYN8Ful7HVNYzUrdGUuT9u0SRoNA+4wM0A2da8u3gfzZKC1MgWE0VCAAtBpVXxhQtxiavd6sN9BAhd1rOn8Ohs4LJnWZLFnXITA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I+SIOkiXdHnXS7+YXu03AssP3csbgQ3gl6WVWnYzgJ4=;
 b=TjvqMb8tAcnIXMBrKVz6HvAMKTxXqWFvXViQ5E24SD4JQ0gDfdyyRBrm4eFlL3VJx6JgP6hPhWZV7WvjhX7TlTJ1N6Fg50IbgfjyXCiiNBIOYbq+Jq55yrCZdpm4FCRsbU/c2ZoS232rw5+N9P8HgAVqiuA+0JbQwU8TPD3UFgkx3NuAE2nWQV4FlbueTWwTefcZxq4tmsHHIpWvwaEzg58LQFdBxeSnM30nwo4HvTXjgHL7itrUqMEYozP+VKCRZyMyyDcS9m4eK9v6C+pbDF7I4awsAv9pNLmu5KJu3JKYgXbXxUHoLinD8U6GuboxEDWBB5dOYjnEakS7ilr3HQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I+SIOkiXdHnXS7+YXu03AssP3csbgQ3gl6WVWnYzgJ4=;
 b=RScnBT9x6q+MX5d40uRRaC/JX4Fi1Nel1TWPHev2v/OVh5WH4EGaEmIxdz92Ol8yn5kzwtKamzl0/oQOb2QPD6BxBbk1wH9qM2O7xWzrgmZeLJUJmpwrW4a8khN0IBYEdbphyaHiwGV+58t7rIRDk46rJ9+VeonTMEsBQcEEhUr0ObbQ8hV4zfphQHAswsqYncOswedNSDY2EK5fkVWzbwJyGgASVsI1wVUI2hqK14WSCdOYl2wiCir7aSujwIAzVf6imOTKdPDT+QQfCO1KhDyTSv9SigAqS1Amtmeg5+Zp7rMGBxeLlFynHKRjpfd2nmNGk0/U0sogT4BHxO5zeQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com (2603:10a6:20b:107::20)
 by AMDPR04MB912755.eurprd04.prod.outlook.com (2603:10a6:20b:749::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 21:52:20 +0000
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6]) by AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 21:52:19 +0000
Date: Thu, 3 Dec 2026 23:52:15 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: Anthony Pighin <anthony.pighin@nokia.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Claudiu Manoil <claudiu.manoil@nxp.com>, 
	Camelia Groza <camelia.groza@nxp.com>, linuxppc-dev@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before
 enabling QMan and BMan
Message-ID: <axHal0I1elB82tF_@lxl00025.wbi.nxp.com>
References: <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
 <20261203185901.1734264-1-anthony.pighin@nokia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203185901.1734264-1-anthony.pighin@nokia.com>
X-ClientProxiedBy: AS4PR10CA0013.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dc::20) To AM7PR04MB6902.eurprd04.prod.outlook.com
 (2603:10a6:20b:107::20)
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7PR04MB6902:EE_|AMDPR04MB912755:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fe8be17-82da-4474-5bfa-08df5187b3c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|10070799003|376014|1800799024|366016|23010399003|11063799006|4143699003|22082099003|18002099003|56012099006|10067099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	0S8rZcp0WM5FCUMBngJJoi9TvCLj/m3qdyIBhUmqj91O+VlL+ch95VBlspL0Y7KY9fPnEyo0sJmx8aXjK91F7jaTe8Hj1XE0DWLwn5WIwZ7J7Akh8/qTskS/5bNvkCbRAr+H34q+Zm25FFUqpU/DlizlDaoTeKIxDGtvYRF+kWRL32TJaWhAFlDp/KGR/arpnyB0j2RgAQ00hmEaJwK2VFJvTSgVmz95FcQFfz/CbJ/SwElL6Ba2uAxFXQ0xlaLmmSxUpwGx1+rzHnE8kGH2D9Ih9pfNaQenFBoiDZZOIssvWET5wxnaKtKwaVMHiRBeNSO2hEWj8657TjcLWd+qyrS6YUA0SCIUsLYffcKDqfU5ucsZH984sjYy7nXZF3fNlvSwyqxa3nf/MD96HTU0krynQ/KhnuH+wbTVPK/Teff6ya3aCdQRH3rpAzU0tPl9GuQwXo3grgxaP7JLS6Sx+eCOxwjzXJZpu3gkA8rc072Y6/8U5IfdSrD7Tt8YXs3cPNosafn/sHQ6Ao8l63glPxnOznhT6Cu7s9ySf8CcDmQKi9tQMaa6nRfG0XHTtIXOTTIq0PlRe2Lst9eOYVndJ6x0koJI7zq5KMLyIBtQR/CUtX2+P4J5gb3zcuNDGKsNRGHuNFwRnxTo8PJGOCVm1SN3W52dqr7QF67R9YCZTa8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7PR04MB6902.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(10070799003)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?o8fg/Is1pTJN3+hmJ9FiXrBdLcPEjZxBnO+sYrcMptx6cWfU0f1dnzfYl0lv?=
 =?us-ascii?Q?Gt49Xg11xApPMZQu8aU13QrJsVf3Z9oqLnhU/28CuXOKkwPihfSZt6NZoXVd?=
 =?us-ascii?Q?mrhm5F4e9ovym51BJ7zY5v2/1WUwi8vWkde0XUvkLc3smlNiYm/djsN47/T1?=
 =?us-ascii?Q?RkcshvvW+WeqpjfmOuNv234ryhNiO+LN00FLnPBPg8kjBDr7vUMUZf8KUtu7?=
 =?us-ascii?Q?MomDD1UmClJiSbQ8Ccc3jbdnERhpGYIs5y+CBgepfKzYKIMD9KdcCpybIerl?=
 =?us-ascii?Q?ai5JuA+YC65LhakZtiwssvYfJ4HsXeiRMcGjXsN6V1eLqYmMjN09/PX4LHNK?=
 =?us-ascii?Q?gBxABOnXx9F333NvUAoOYrQsQIOxrOSqmdqsS5bKr3LXsbkZqPxWXgC7ZKuy?=
 =?us-ascii?Q?JKOdQHzwRTCZBlrBuRn4vFx9Xe33crdVcRxcqVT++RuUhU3B9LKjCsOexXTv?=
 =?us-ascii?Q?BM5+YRa5RKj/HmlOKCgyey6plqqsKBWK2SzcG3JQa2ysxdQrF/j2v7kXy8XX?=
 =?us-ascii?Q?VSOAPsyh1c4fW2fyazjNdj16EHEuK1BRH7+C6S2w8qbNWVwDWm5diMOe+h3F?=
 =?us-ascii?Q?LX8w7HxMiT3u+qxH49eZnN/GQzqBa6sjh5QPNMsTCHWt3tVhjshDdRedtiV5?=
 =?us-ascii?Q?yhj92IhvWrRny6NMXGyaSCCB/abynlgVGduA/SsKCRiEutoOZJOru9NL1qAm?=
 =?us-ascii?Q?1tXcKqaCfq0HVF01MY3Ep41thcRMR8PqkDee9OJLeWml4jhCuKQzGD1L4/bH?=
 =?us-ascii?Q?Uno4v4xD8+Tx4CjK4+KQAOQTO/z7lKDRvQrXdVLYb1iy2Vd9uXHTrOZoa/va?=
 =?us-ascii?Q?AS4Mp47MPyleIM7eS8TZOIRNJM4q2DmdGBO06Ur2mebltKJij2oIE/hj7nQX?=
 =?us-ascii?Q?FvVjdjPDC9I1Or1eyTR/dLwquvQ9tVrprRsfsR5cIKTrmAQQC32+KRa6xLtm?=
 =?us-ascii?Q?z7Y+62mGuBnjzBobyyEofe+4MrZfB2edGKqs+1mrvfVF1xLYj3SPIqrYXndj?=
 =?us-ascii?Q?TU6Wa+0MeDHFQZQ/lC+Qy0TovWjwxk++b7MOI8ZY8gLBCA5dansvXW8kC60S?=
 =?us-ascii?Q?vxUY2I87C0y8EUmvc6J9yoV+NM++/UiPM9Gz8lr0g61qPMrDXMipnKGLgrFN?=
 =?us-ascii?Q?a8G0JjJ05vN0tL2Rd2WlFmzeSkVqb8Ib10f4hM0XHB1XdfQK8HJTxu6l6ZCb?=
 =?us-ascii?Q?Zn188TIH6GPYK80ArYueBQeIPsbC7pZ0QjBc4n0pmkzaiGvgtLVC4/J4+mcW?=
 =?us-ascii?Q?zZIxCtEnbMBUk/rTHaLfKJMPNwpN6Q3iPxaP2E3U397dvFfKR5TqvRrZvTW6?=
 =?us-ascii?Q?0B9/Do9hr4wPJaB9IjG+VpuNNsYIRxXRZqVtcqFMOkE591awGwc75emsCiN3?=
 =?us-ascii?Q?33ePW0j0cp4t8TRChbrH6gJ0nvVVD3adCTxh27Jdp6lbRwJMo/YRFvArqm+r?=
 =?us-ascii?Q?YNtZcAK7Cg64Id13aRXrxiRLc4MYYZRMnVex3fsYha4VuHfGAuH6UgwtPVJ2?=
 =?us-ascii?Q?XTjEfZhqTlbgjSctZDsvX7BxiazHuYN5xltggEe0aNFY9xkUyJzAXRMVtf1K?=
 =?us-ascii?Q?VHfSounn5P3MWwsPK2tkTz4zVeA7JEoqTAptQ28JLRpNhI8YzAZQqPxXGNhJ?=
 =?us-ascii?Q?/lOw7h0hm23/jLXl1W9oFVsJO27QVIBUb7CmJd35SZW2FYbUIPEDzkP6IRVQ?=
 =?us-ascii?Q?zX/qa28aDPcIAeTIR/DX5ptph8T7D2WxJc6dzDR9/gJBnUEjNu9lOnNI+/M6?=
 =?us-ascii?Q?HWH2Rpf+OSvfEkg1rZAguVNM1EqErJ7KSLvr3opwpgJR0Cs5cC4tX1NAl2kL?=
X-MS-Exchange-AntiSpam-MessageData-1: dH6z8QEcW4EBKcrMCa65ggjnXr6SFPp/7SA=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fe8be17-82da-4474-5bfa-08df5187b3c5
X-MS-Exchange-CrossTenant-AuthSource: AM7PR04MB6902.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:52:19.6213
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1Yh1nVDHNq8GqIJJjxFb4K5UvLdXzH8zMbbn9RwNEwd/MpRg0T4fqQMNRVv2l6ayygwOI0/spY4y/Tl4tTZ70A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR04MB912755
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anthony,

On Thu, Dec 03, 2026 at 01:59:01PM -0500, Anthony Pighin wrote:
> Yes. Only a dirty line written back over data the hardware has stored
> does harm. Clean lines are never written back, and the CPU does not read
> these regions.

You're not being clear. Does your UEFI boot firmware actually produce
such a dirty cache line for FBPR? It means the firmware has also written
in the FBPR DRAM area, it's not sufficient to have mapped it.

What problem were you actually seeing that led you to send this patch?

