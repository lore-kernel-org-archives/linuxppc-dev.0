Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01247606A32F
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 17:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=WdWCvg3T
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgLWK5WTGz2xf8;
	Fri, 04 Dec 2026 04:01:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796317293;
	cv=pass; b=CKAvvi5lDi4SVRYmZODqlgxEfBHo9xAjw9vxP0hD4MGdtkp1l+0gY+bxOY6dlPqVmaqbCHesSgIW2icaa+PzheC7mhjkinWD6u7HHKcsMpQ4ITYHBi0B8jRQTzsRPSrlaLeIQQboRpookM+X6SDoeSEU2JhAG0lJzZJ1nXz8TGbIoVIihLTP413yynsAIKtaOnsvKNq97ISEz0U5JVZo9VmN/AgOuaMlNfr8OTA0rgeyoSaksom+ie1Ai4JaE0S0QBbVCjqZqq6nipGLlz+6S5BS810wmM4vi2VguFKEoMTmCIOFS0l7nA5igpK0hA76hhudOCLnRy92gcdBTIW2FA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796317293; c=relaxed/relaxed;
	bh=twJXWk+yqK30tBd8nvpOc41zNQNsiA7/HMqA6PCzlOE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=R8FR5Gv//0Jz8KZPOOhbQcaQ+guMT22Rsh8LSuGddqMLb3YE8lyrXDk1jnnvqMTOqaqXqt9B5c+MLTiP1WEpB48dJMR6eyprKtAZnlE6w8KvvkzKWyp7f2bKu3s/m6DHi5w6pGTUBY0xlhIyjqz5QPJ8FpMBcqGYxKW8h2ufPmQgCbvjM8II79GBKWw0laFIJZu3pOzN8OY65v1tg9yxWPm7GdiijTtBQnpaXB2MmeHFawaM+z337sG4v4NzH6l23EqkGYSGuRCz1c3Qin9wZOL+MFZnxGR6TLtDn/8ctGmG5hPTr+W+USC6qiP9bFXJAEYRkoOF8D7eaoR5GOJZ7w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=WdWCvg3T; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=vladimir.oltean@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=WdWCvg3T;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=vladimir.oltean@nxp.com; receiver=lists.ozlabs.org)
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgLWJ5Vjmz2xLs
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 04:01:32 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jw1664NCSL9KreTu7jrAZE8d4f431T1ZwjcAYau6dYA/zVshelEX/RL3SupPVJyOs1ZUIoxJYgYA1SZFtFrxIawiz4JkqW/I9FYqtqT/ZZw9SCnQOYP9GS6AIev4gVcJDfVIuuv4Cy1kY/z2eWydRlip0vwFCBatvjC4BabXMt4L3gKTaVpeKLTP/lsYH9bgfDtufrcIKWpsHmHw39nUAuk4++9TWei+2wJ8ruNj6Ir16HKCR5unyrQw7arzq3IgZtjNBemdhfdXnkK7sU8CsSIDFCUlYV4rtjslBDDQiht+pelPgBi4CT2+ahLW1WDTonJZl4dFQaqQ5hMt4AjLBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=twJXWk+yqK30tBd8nvpOc41zNQNsiA7/HMqA6PCzlOE=;
 b=fmwOoe2u1WTUgXOXWR4xKD9s3a2Lnq9XPW0cNMJd8hecSq7I68ouqJ6mgauKEAdLrn4/RYjeiLBSbmHzf/WDidYikcnDPei+gAF10c7XJiH6ZT+w04sV+ESVC3379ruv1gsPeC5V8Rf6TSG+QhXvL7TFyKvJEkWkZv/ISPuLuU6WvP1L9EZPWP9Hyl1iBZOYn16MR/Janjhd1MAfEaZwDdKElLNnziVVCinTLcoK+IY1XSAdHUkLVEm5jPBwtTSP2FENfmBz3qpPLAi67NUUIFTpccmBSzZ+7y/tYgYa8iVyqj4VuKwIvjYwNoGFHiiSyvSBqKag8hPCcY+2ZEUqRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=twJXWk+yqK30tBd8nvpOc41zNQNsiA7/HMqA6PCzlOE=;
 b=WdWCvg3TFfc9R0ZnSRwJPXLelhGErlfVl3ucGC6o+kXTwUNQ6i5mjSFjjRcipw7sRIeEgHk2nZrS7SRAu4rgL3+ac1R3gdRjEMNhk5Ny7ffL4afqv4Mr/s2llOfT/GDkjPhIteRtq6QQ0fmDu0LJZhnrm76brPX+M8qctvvZOijTdxTrfBK33BTt789abikfkJ0WYEtFX0uBr5V4KlYPUH3sALIz99O7O8S4GdAXj2SCZIXsTkTqM/gcuGTKVWDr1EFpVOAIyR1MlWcLXYirAbngYUO2byxDEbb1ifax9vSUR/CvLy8hyUQtse02OE8QSXa/Fri0Pn0VKnFHy5+XPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by AM9PR04MB7522.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 17:01:17 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:01:17 +0000
Date: Thu, 3 Dec 2026 19:01:13 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: Anthony Pighin <anthony.pighin@nokia.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Claudiu Manoil <claudiu.manoil@nxp.com>, 
	Camelia Alexandra Groza <camelia.groza@nxp.com>, "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>, 
	lkml <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before
 enabling QMan and BMan
Message-ID: <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
References: <20261203160158.766599-1-anthony.pighin@nokia.com>
 <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
X-ClientProxiedBy: AM8P190CA0027.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:219::32) To AM0PR04MB6900.eurprd04.prod.outlook.com
 (2603:10a6:208:17d::10)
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
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|AM9PR04MB7522:EE_
X-MS-PublicTrafficType: Email
client-request-id: bcde4ad5-2500-4986-8b26-45cf040426c8
request-id: c2452cfb-0c50-49fb-d30e-08df515f0b99
X-MS-Office365-Filtering-Correlation-Id: c2452cfb-0c50-49fb-d30e-08df515f0b99
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|1800799024|376014|23010399003|19092799006|366016|261026140227099003|261026121527099003|10067099003|11063799006|56012099006|261022075727099003|261022105027099003|261021123027099003|261021135927099003|261021121427099003|261009223027099003|261022113327099003|261028144727099003|261102123227099003|22082099003|18002099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	2gCucrNCIj+xJDdVIvETxa4HxYsTnrHm8nXABqTTlP7ht6EIZqXQ2lyEno6C+Ps/HMAqi2VeH0HOtLxP0Xiq+eMOf/jYPbPcuId6s31xmWknJnwpjBXXcuma5QG8oqP2cNhDziARadiCZZj0alW8vi9VtafgD4brgKdiQWZmEsj8H30n/GMr8A+kWGP6i7PYMxsP+NP7Yl+9P4tnnsbQgTsAMGDURf9bliNoyF6scYHxmiywiRvVQon8n4ucZG3yy8c3eaPJ8cRgUEcJODNdDXwqvdhpbOkODrTTFm1lbdSzl6S5pqq02k/XC7S58GuXlhElJswyD+edVxjHX/laD5vQjX4Ao9OqxCeQCov0ZaBz1iW35t0gpsgdJ1vspTO/+jxRVdoxrVeG88sFUpzjaFMBiFDtBIsLOlFG6yMADJm5tnx0X6FzORJdMX91d3o7SB9fOAY9gmoTT9RP3M+jc18W+yhP3LKb8dOwLK0JKz/y3I9moSo80qYVLroqWAkL1Hz1+dQWKvVXuKlD7qcfYYBnBcAUn9gerkOEO2d6EMZRi8THCXnq+uSPHOVHGYrj8oiYX951E3OrJoD0SuZvrpnel4J0pVJUI1aWboLb69PohyTp0jtN2kVrhKLUdBKagY3j//iv7dEbe6JCzW34MeHfvK1eRrw0a9aWkpqCb9s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(376014)(23010399003)(19092799006)(366016)(261026140227099003)(261026121527099003)(10067099003)(11063799006)(56012099006)(261022075727099003)(261022105027099003)(261021123027099003)(261021135927099003)(261021121427099003)(261009223027099003)(261022113327099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?izcn5yWioHFRF8zuuplJjYGAA0+jOambsM4E/UElTt9xHrm3OG6A15aKh77P?=
 =?us-ascii?Q?3ouvgLVsWjvfF5QAgzpuCD4hQaWKm20fWSG9npWOphndoL5w1YVVP+Aao16W?=
 =?us-ascii?Q?7WmWkJlbxK4JPZivncR7kmyY+c9y7G6w7Ll5tecxfG9x4sdN6ckB0V1tV8rQ?=
 =?us-ascii?Q?Bgdc2+VbGfkdslmRyQI4PgjO6tjIsRL97oRKuX0v9Kb2BUEYvGpMB0BSmUZ9?=
 =?us-ascii?Q?9oMgYnJYiOdmH+kazy+lEGXdc9dPfZvumxRLMtwAC5HZ72cy7Wdqlo/8q8sn?=
 =?us-ascii?Q?i/a21W9xh1ZudgiQO8h+Mxs3+yLfF2G54QNnbNcUHuA6Qlhwbl3Avh4URyGd?=
 =?us-ascii?Q?1c6cffyqEMvGfDvTa50cvQyEojqXrctEg2Z0bp6CoNCXSrrjFOO1pUph5bCa?=
 =?us-ascii?Q?brkFJ9qy4bfdZUTCECkAi6sSqY4/w03CpkKVw0DNM2fvtvtF+9vZiqien3lb?=
 =?us-ascii?Q?ZzjIsVPSMdNmeRxVF2R0oo9HXna70JaN/tM5gl3xqDkLbswvkHyqc1e4wgBI?=
 =?us-ascii?Q?9Y0uXGli3CwlCiD1z/m6xmClwDmT5pdbEauhj68/Bu5rg+wAxIy8cHu/tX3P?=
 =?us-ascii?Q?G0Sgy/RYc1JaQv6dRpyH5jG9IQncX+Z/zbYfNwzvHJy5LfduGNQXyoNSOqyd?=
 =?us-ascii?Q?uo00c92EqYGLE1QYyz9chnh5nqI0NrhzKBaTS3wUnVvAOC+qEg7NXiFJeGVe?=
 =?us-ascii?Q?WuCIFBKJ3x3uZjfGxH1rjmJZv3O4o42JYKUDVcC2D71SNzRNs/OiF71RfX4f?=
 =?us-ascii?Q?/VvtU/sfSlbSgiccZgGfYcpyRFRjUbP05Kz15bSEu/2OeJq5jWRJX/dRj1T4?=
 =?us-ascii?Q?wmVwLa+gWDZipmwsIBdD1OgrWbXr039Fm9lZ32C9E+biB5rxPUapqgcdr3Lb?=
 =?us-ascii?Q?StngCm+KDShymhWpZR+ZNYX0NgkVwKQuDDN5nOr2YPrZAQOkws+gFXbj1Qtw?=
 =?us-ascii?Q?8ldD7508g6189Xjlst4aaNJk6rktfeUVz1Jhy1Ir3KFPU+TvgL8oKspsHPji?=
 =?us-ascii?Q?MQ7FLSGe9Ca9YoxR8oXaUNAz+XJoV2E7NOoTyMUgnCfgSei2aKIxaS1jgxXZ?=
 =?us-ascii?Q?9v397VzK5D7BbjVJaZFdkphCbQ8T7iyfjzpiqbb+CwAtmwFrYUS8YpOhs08q?=
 =?us-ascii?Q?igEzRcOKrKNGxrh+4ktddRNaHGcUcwbtsuzj5pJ5Ob2c8R05emHfPhQpJ41y?=
 =?us-ascii?Q?oW+RngLK5EJ4mvGFt6nP/SIcxqXKpTr9xDGKeckFXKWp13WLr8KMKICezWEh?=
 =?us-ascii?Q?zoUZcItYONMwEqFAaUpZnl/Mp6kff9GD5SsFNTUtFTxoYj+UVPpZNfhwh+1z?=
 =?us-ascii?Q?UUVEiHkxVJNFf4RRE26uLg1QYJTmHoScQ/SxmmjC//RGPeiMD+c6snAxeZqa?=
 =?us-ascii?Q?RdBY0Cg+h8t53LO+gAGT0OONRrea8/G9gL+RDKAcsWhAjvHc+FI8vbEhqHFt?=
 =?us-ascii?Q?OP48w2kF9/l/TPLwNSQQHDhVAiT0TCCx9kBlxUnIglu9RgW9ws5xDHHirgC+?=
 =?us-ascii?Q?iFB472KLFYvubNobLKgZC5iPlFOqkD96bi+TeRnEPLR876Ot5e/N51bIH8Io?=
 =?us-ascii?Q?Zydla71xo32TkQUXbiA5k+exbI9psQZQJhEkGLSovALcz2xBoxYhs5PSLg1x?=
 =?us-ascii?Q?YLl/eWf9OjJR5Jxn85pnv/qffbz29yQZynPommRz/e3Id9mFRGzkPbMKgc7b?=
 =?us-ascii?Q?YJsxXrBsZRWucfHyYf8afQmB2EQhkV4wEpwT7EA2MDPrTLcpd7PQfWOE18PP?=
 =?us-ascii?Q?8r7Ekyo1Nlut4O/U9f94WHtJmXejAjZeWjV7NAxOUFBY1WwyxEWy2SbL+QqY?=
X-MS-Exchange-AntiSpam-MessageData-1: nmOH9pnbnmD7dI+dIs95uzeCzpPuuHgkwe0=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2452cfb-0c50-49fb-d30e-08df515f0b99
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:01:16.9942
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zx4A08L6Fp2UEcBLO675B9iC5x2Ca1/bDRDR/xPVk8V0oXUcD5uEKR8at7Fn/duwUwwh+cAGtwjBpuAYu2SzKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7522
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anthony,

On Thu, Dec 03, 2026 at 06:41:07PM +0200, Madalin Bucur wrote:
> > -----Original Message-----
> > From: Anthony Pighin <anthony.pighin@nokia.com>
> <snip>
> > Subject: [PATCH] soc: fsl: qbman: flush the private memory before enabling
> > QMan and BMan
> >
> > QMan and BMan do not snoop the CPU caches when accessing their private
> > memory (FQD, PFDR and FBPR). The LS1043A DPAA reference manual
> > describes
> > these as non-coherent regions owned by QMan and BMan, and says that
> > BMan
> > starts writing its free list as soon as FBPR_AR[SIZE] is set.
> >
> > On arm64 the driver never cleans the FBPR area from the CPU caches, so
> > stale dirty lines remain there. A line written back after BMan has
> > stored an FBPR at that address overwrites it. A zeroed FBPR yields eight
> > zero-address buffers and loses the link to the next one, truncating the
> > pool. A frame received into such a buffer crashes the DPAA Ethernet
> > driver (x4 is phys_to_virt(0)):
> >
> >   Unable to handle kernel paging request at virtual address ffff4bcd800000f8
> >   Internal error: Oops: 96000005 [#1] PREEMPT SMP
> >   pc : rx_default_dqrr+0x30c/0x530 [fsl_dpa]
> >   lr : rx_default_dqrr+0x2fc/0x530 [fsl_dpa]
> >   x5 : 0000000000000000 x4 : ffff4bcd80000000 x3 : ffffdec2e49fe008
> >   Call trace:
> >    rx_default_dqrr+0x30c/0x530 [fsl_dpa]
> >    __poll_portal_fast+0x190/0x1b0
> >    qman_p_poll_dqrr+0x1c/0x30
> >    dpaa_eth_poll+0x30/0xc0 [fsl_dpa]
> >   PHYS_OFFSET: 0xffffb43280000000
> >
> > Commit 97777078d695 ("soc/fsl/qbman: Rework QBMan private memory
> > setup")
> > started zeroing FQD and PFDR through a cacheable mapping and flushed it
> > because QMan's accesses are non-coherent, but only on PPC. On arm64,
> > memunmap() leaves the dirty lines in place, so QMan is also exposed.
> >
> > This was reproduced on an LS1043A by dirtying a line over a record that
> > BMan had just written, letting it be written back and acquiring the
> > buffers again. Groups of eight zero-address buffers came back and the
> > pool chain was cut short.
> >
> > Clean and invalidate the private memory to the point of coherency before
> > handing it to QMan or BMan, on arm64 as well as PPC.
> >
> > Fixes: e868adf21c0a ("soc/fsl/qbman: Enable FSL_LAYERSCAPE config on
> > ARM")
> > Fixes: 97777078d695 ("soc/fsl/qbman: Rework QBMan private memory
> > setup")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Anthony Pighin <anthony.pighin@nokia.com>
> > ---
> >  drivers/soc/fsl/qbman/bman_ccsr.c | 10 ++++++++++
> >  drivers/soc/fsl/qbman/dpaa_sys.h  | 14 ++++++++++++++
> >  drivers/soc/fsl/qbman/qman_ccsr.c | 10 +---------
> >  3 files changed, 25 insertions(+), 9 deletions(-)
> >
> > diff --git a/drivers/soc/fsl/qbman/bman_ccsr.c
> > b/drivers/soc/fsl/qbman/bman_ccsr.c
> > index b0f26f6f731e..788e4dcfb6f2 100644
> > --- a/drivers/soc/fsl/qbman/bman_ccsr.c
> > +++ b/drivers/soc/fsl/qbman/bman_ccsr.c
> > @@ -104,6 +104,7 @@ static int __bman_requires_cleanup;
> >
> >  static int bm_set_memory(u64 ba, u32 size)
> >  {
> > +     void *ptr;
> >       u32 bar, bare;
> >       u32 exp = ilog2(size);
> >       /* choke if size isn't within range */
> > @@ -127,6 +128,15 @@ static int bm_set_memory(u64 ba, u32 size)
> >               return 1;
> >       }
> >
> > +     /* BMan starts writing its free list as soon as FBPR_AR is set */
> > +     ptr = memremap(ba, size, MEMREMAP_WB);
> > +     if (ptr) {
> > +             dpaa_flush_private_mem(ptr, size);
> > +             memunmap(ptr);
> > +     } else {
> > +             pr_warn("BMan private memory not flushed, buffer pools
> > may be corrupted\n");
> > +     }
> > +
> >       bm_ccsr_out(REG_FBPR_BARE, upper_32_bits(ba));
> >       bm_ccsr_out(REG_FBPR_BAR, lower_32_bits(ba));
> >       bm_ccsr_out(REG_FBPR_AR, exp - 1);
> > diff --git a/drivers/soc/fsl/qbman/dpaa_sys.h
> > b/drivers/soc/fsl/qbman/dpaa_sys.h
> > index 16485bde9636..be7517c31c35 100644
> > --- a/drivers/soc/fsl/qbman/dpaa_sys.h
> > +++ b/drivers/soc/fsl/qbman/dpaa_sys.h
> > @@ -111,6 +111,20 @@ int qbman_init_private_mem(struct device *dev, int
> > idx, const char *compat,
> >  #define QBMAN_MEMREMAP_ATTR  MEMREMAP_WC
> >  #endif
> >
> > +/*
> > + * QMan and BMan access their private memory without snooping the CPU
> > + * caches, so no line of it may be held in a cache once the hardware is
> > + * given the region.
> > + */
> > +static inline void dpaa_flush_private_mem(void *ptr, size_t size)
> > +{
> > +#if defined(CONFIG_PPC)
> > +     flush_dcache_range((unsigned long)ptr, (unsigned long)ptr + size);
> > +#elif defined(CONFIG_ARM64)
> > +     dcache_clean_inval_poc((unsigned long)ptr, (unsigned long)ptr +

Technically here, dcache_clean_poc() is sufficient, correct? Cache flush
is what we need, not necessarily invalidate (there are no subsequent reads).

Note that we already have this distinction in the existing dpaa_flush()
and dpaa_invalidate() macros. These are only implemented for PPC, however.
I am not requesting you to reuse these macros on arm64, because that
would create a larger change than the minimal fix for the issue.
But once cache maintenance operations are also implemented on arm64,
dpaa_flush_private_mem() should be replaced by dpaa_flush(), not by
dpaa_invalidate(). And while on PPC they map to the same primitives
(hence the latter being mapped to the former), on arm64 they don't.

> > size);
> > +#endif
> > +}
> > +
> >  static inline int dpaa_set_portal_irq_affinity(struct device *dev,
> >                                              int irq, int cpu)
> >  {
> > diff --git a/drivers/soc/fsl/qbman/qman_ccsr.c
> > b/drivers/soc/fsl/qbman/qman_ccsr.c
> > index aa5348f4902f..04b65c49fbe6 100644
> > --- a/drivers/soc/fsl/qbman/qman_ccsr.c
> > +++ b/drivers/soc/fsl/qbman/qman_ccsr.c
> > @@ -375,15 +375,7 @@ static int qm_set_memory(enum qm_memory
> > memory, u64 ba, u32 size)
> >               return -ENOMEM;
> >       }
> >       memset(ptr, 0, size);
> > -
> > -#ifdef CONFIG_PPC
> > -     /*
> > -      * PPC doesn't appear to flush the cache on memunmap() but the
> > -      * cache must be flushed since QMan does non coherent accesses
> > -      * to this memory
> > -      */
> > -     flush_dcache_range((unsigned long) ptr, (unsigned long) ptr+size);
> > -#endif
> > +     dpaa_flush_private_mem(ptr, size);
> >       memunmap(ptr);
> >
> >       qm_ccsr_out(offset, upper_32_bits(ba));
> >
> > base-commit: 0df89587a56e0f0392a9d5380334fb87ec4f2690
> > --
> > 2.43.0
> 
> Hello, Anthony,
> 
> adding Vladimir that was investigating something seemingly
> close to the issue you are addressing here.
> 
> Best regards,
> Madalin

As Madalin said, I am investigating a QMan PFDR corruption caused by
qm_set_memory() performing a memset() on a MEMREMAP_WB mapping
(cacheable as per the memremap() comments from kernel/iomem.c), and then
calling qm_init_pfdr() without flushing the cache.

I thought I understood that mechanism by now and I myself was just
writing a patch, but now I see yours and I'm surprised to see a BMan
FBPR corruption being reported by you.

The major difference between QMan and BMan is that bm_set_memory() does
not do any memset. So what am I missing, who dirties the cache lines for
FBPR, and why is FBPR even mapped by the CPU?

Note that out of all 3 DPAA reserved memory regions, only QMan FQD needs
zero-initialization. As the DPAARM puts it:

| The correct operation of this command relies on software clearing the
| FQD memory area before first use, such that QMan will find all FQD to be
| in the Out Of Service state (State field = 0 in the FQD) the first time
| an Initialize FQ command is executed on each FQ.

With the QMan portion of the patch I don't have a problem, but the BMan
I simply don't understand.

