Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4DA606A680
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bps7bpkq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCFH4f0hz3cCC;
	Fri, 18 Dec 2026 14:05:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797563107;
	cv=pass; b=ep1VEjth6EuzVciapjqoq0fuVIwdlFgA6gaqLNGl5N9EMbA5KnPtGa0njlY0/0M4yLyDzNm/is3EYPzlyxaOMBT1bXHA480EVMts8uM1B1A2v5G0m76kiWzJxU88ZGM6KHb6tkZ3OOrQc4CQ5O1G34jdjhzCyXexHIHX+Kn4gY3NggpIbu/QHoDGYX2+Df0CV+Oq1LOMmGohy3Dc7eSxommFj2Beihh6pT4BJE3musE4BL6yxMj5ekINJqxXTzamBahnaWlCZzIzvB8AHyIw+unBpGftRHTycnAk/J7dVMxXsfIAIGxskTC1IZic1DKMzhnJFXNJS28a8IHD8SLCHg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797563107; c=relaxed/relaxed;
	bh=8YxekLhtmtcobCUa3E4+hpuKB1NbLmvIPhJQh+e3usE=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=NIucPL9PPgEGPP4qBTnA5V5vbiIsDeRz1RNjITePHDlcfzwp/et5/qY8TadB7b2pU3RRlABreNVlyxrsZRBinXTdlsi9C19LjaPPsDDXrH0+n+GZLACX8DiThN4gAjroztoiqHR2nxq3qgkBoEefYLn3sl6E2T0Mi/Vx2EYN1xj2ihiA3h+DmOYKq3HmfIxWu5zsZ8YXlrYIinByJ/SHwNh3HpfPRl7kF0e4mA73mxK9w1fQBble+FGgK4y4mp1ZEV4xc56R0TJqAbpABNmgygqbRqOryweGma8riuFKpAEFx/xYaTF8o5jmuoGasAZI/BIgPXru3yPya0j07x9z2w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bps7bpkq; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bps7bpkq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazlp170120005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCFG2Wngz3cF4
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:05:06 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d3ia36fAmqMStn1DxF7gcJtQST4Gmq4MWckTY/Ty9r8kKdtZLkoYoDQXjqqkxSbIbUS4F6zafO5/Pzvq5+n3Lo8hCf35OuQUz1kRULLYUEH4ymqTCIjEFXScxgBIC+yL2xC8JV1aVy/b3WcBeGubk0g34pYfxxHW5lKGcEZQv9Nnv0OgQAf6Q4bloSVrJEOO0NbH3e6uXpzLiPmzTFtzdbgShfxQErnYf5BkEsd3tjEC1HImzw0Kew9zg4iPLbdCXLhEOP75HCivRNEoh6WYfahkuvh82jLrLu2WKRtAFwap6Jgbg2iMFOnnIILuY50SCdGmHhyZEt98giO8kI1juw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8YxekLhtmtcobCUa3E4+hpuKB1NbLmvIPhJQh+e3usE=;
 b=Xxgs/6qAkyzQ3iANh5y1DPtVpIZWE2FPT4FXuMZHi4nW3oncHi9gmvSwBjlXQAT79QrgYNkPcEdnAUrx8ERyUXOZ3R6TVWjjO2cW2fGXo2dTjfUlrzcTQ0yfeat+9ThKU1bSPn5odThWuW3Y14B45qDSwPfslh6PvT7H+qiN+xykS8LZmc38JM6PT9oOUuyWSZruP10v3Pw2+QU5/n0t0q2K3aQJ0S2hEemuOJTm8S/kXUDyNkkqa5qTpAhArXm3XIEJa7YAYM5PAR7oXTAYrfNu0dZiSAv6xlQ4FSRWUhQmmEXzxtazjwihmZda9cZmsOWsob4AN77pzi12vHVD8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8YxekLhtmtcobCUa3E4+hpuKB1NbLmvIPhJQh+e3usE=;
 b=bps7bpkqqewI7FAQ0vrbqpo6fgnF3SDSKdg9n9Q994g6MjgzlclDuS4m4Am58PNDEszHTct0rCyTZBFvPodd9DuvP3u47VkqRxTiPi1vOMJ93uets6Gkfn6F524yNi7ml38kbIfItOI30iVavEWKqH/IiqxHja9+NZj6qWxxxbUkwLuYLFrLUWUjBBOoHqHmVwrBIzVB+U8aUEoDG4X/WDiuaY12ivHU14pTXvM4m4CLGy0kgkGbmlz/urEu8z4kqSzo2tBE3E03423V0eBcUiBeEN1K4Pub3wUZIo+9jvWX4nlLM1TqKu/6W+KJ/y0jhW7qBdmeDHT4mdhrpWvECw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMBPR04MB437815.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:04:49 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:04:49 +0000
From: wei.fang@oss.nxp.com
To: xiaoning.wang@nxp.com,
	claudiu.manoil@nxp.com,
	vladimir.oltean@nxp.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	chleroy@kernel.org,
	richardcochran@gmail.com,
	andrew+netdev@lunn.ch
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 net-next 11/14] net: enetc: share NTMP add and update handling by entry ID
Date: Fri, 18 Dec 2026 11:08:38 +0800
Message-Id: <20261218030841.2664848-12-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI6PR03CA0015.apcprd03.prod.outlook.com
 (2603:1096:4:285::19) To VE1PR04MB7216.eurprd04.prod.outlook.com
 (2603:10a6:800:1b0::22)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AMBPR04MB437815:EE_
X-MS-PublicTrafficType: Email
client-request-id: d10c7b26-39df-4011-a04a-52118d1fc3d0
request-id: f55951b3-133e-4a67-50aa-08df5cb3adce
X-MS-Office365-Filtering-Correlation-Id: f55951b3-133e-4a67-50aa-08df5cb3adce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|22082099003|18002099003|921020|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261102130727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	dX88sxY8kTTsIZ3QvcIrTm3YGihkWDhWafgBQ4e7bdNCTi8dtkpjOSzw8c/DBgVHVSIM3TKEHRu+3l3boSkvz1WiNX9QTSAD7O/O1IehNLrS0OyQ62nz3mTsczbi861hSp3Aclyk90MyseZ9M6Gcdc6u2XALxktLTp8sfWcC2TqVcjswkoUv61oya+WKwAy3OWDZ2k2/R9zMnSQLSuT8eWsw2D0CvMyViqmfcshqbw3FFcgxwOsWnZ26fpU2KxeL3Sq/UlLYhG6VggHmDQjjtdisS+5x2+f2cuNSld3tUnF+5Yw6wZaG7bZw8frcqwwUdHNdGxfjYmI7TycDpbjjbBEcXMRfAuDBALvyIxpucC0MjORIxdQP5MTRojVT6WjHiRZ+I4TenCNXvY7CnZVtJdT5/N7ojaliHIfFMX1daprlCPjrwXyJVAeXuepuuUV7yViGLrh8isGbbCTr5dv2dKVFb3JjVX/ypnjKzzi5hpBhu0LPwPFuqJ9ddU9/6kmyUGiHTG6Y/uAK7OzbIEXflTOmb+wne1GdoY7JSgxN/kvTds/7k1FahRiOsBu0X+rR0vH0yEZ+p0Z8CBhiQF13uTAM2cnD0ClCo5W1iRBIQY9tOEFV+y7Sw0rhJE1ys9UexdweLes5zpT/NPYBjxa93pGyaNuisScpI3CIdAAhEhitAbxaAqsyi1zulsOhjQT08A4ki1eBFJv5hU9RbaQPaA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261102130727099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9zFPTV+YIN7p4bIp2TkRCDzpmC/H5FMS0K5MaitrAjWScgGgo4g7vgmLSqzA?=
 =?us-ascii?Q?G2V5kmztvTMUuB+3XfQoIw93Ro9r2o+BrZj9LMpQFmwKAFdBn0v1kTWRKTy7?=
 =?us-ascii?Q?fuH4pVhvB9IMcRqoBo/dyNJaGQyAJLdpNd6qvK62jO8laj80CZpY6WE27G5v?=
 =?us-ascii?Q?l92aRi1u0G2ftneJo0XVTcCPbz4TGy8/9Y0Lq03i+U6gwti+wmKfxASnwuBv?=
 =?us-ascii?Q?cInAWvCCIBLZXgAljgBydGangDNsmPEj1L3wNiCDu8v0Ng+4CzomzNmgG+ZU?=
 =?us-ascii?Q?8OdaASadOTJSeQirhsraJ8Pkil14kQs/LcpAqebv4f1SwS5BrYnLjg+LO29K?=
 =?us-ascii?Q?SG+kogmo64C3+cdU6TFEo/78z10qyYmNl6BkggTG17R6Xwo+MmB6aPLuI2Q1?=
 =?us-ascii?Q?gL/gh79GJ/FxiTvg0Qn5yFNBwIYSmxwQUONuGtp1xXnTqta1JX4PTkFVuGXA?=
 =?us-ascii?Q?Y1SWS7PdJGMobyP9S7biriv5t9N+/rihsL4uNisha1h209y+EUBH88nJgTvX?=
 =?us-ascii?Q?8V8EJcaV77w1KNvlX1qsfk/2iSzoOA5yLThYl7FDAW+nqFmIburBogRcbxMR?=
 =?us-ascii?Q?fTsKTdv2iGud8eW7MYooxfyGZx4B6XMc2OtpFs1YCtkckDmwhHCZ/p+0nlkk?=
 =?us-ascii?Q?VSnyC9JfOBBgw9SAT6zxXsBsez7LIxTrPWLqcQXkPyPcylJPR0dGvZu4M/Rf?=
 =?us-ascii?Q?Z1YY4XxOhHaLc1+d+23x27EhN/DyPsi9WYw8J/QR1yeQ9A7Kh5mFcOP9k+u1?=
 =?us-ascii?Q?XozhXFR5exaD5R/UhbbBYbJl57n+GtQmmXKxJfu6Jcjift9TKZsLZ1rFOARf?=
 =?us-ascii?Q?zgqI47WyHzUV5DR3fKzJSmcnvNFInUwdxZ0JI5t1tAZRZMm0PB+XLguEhDyp?=
 =?us-ascii?Q?BNtK68khRt6/HLAtxlIHM7cyPbyy0tFI2H/GLx49J0jBQtjRuEgZXaWuLq17?=
 =?us-ascii?Q?ZjL5J7mD8aywR5nUMWSKUjlltKg5GNHj5lT/e3rg60dxhsybeWFNfQ4IMlDg?=
 =?us-ascii?Q?CP/N9GiaM2GFtSP9coIBYL3zQDI4aCfiwLDzIKWBK8H4LGuJYWRJoLu/NeoR?=
 =?us-ascii?Q?mt9flIIiKRO7gZCy1Um6+iw4vndmKgERdYy0Dg4Gm2XqYQHIaG7WZEmxdhtB?=
 =?us-ascii?Q?eh4h6d9LIW8RXLnR55+N5sJ6ZPoMbWqijsuZlSFpuhEUiXxjRL+5J+qAOv5J?=
 =?us-ascii?Q?kKua9aPMv+an7LtNv5bppo8pe284DqCkUVHx7BuSyC0tBfNUbQiBq7sDAPtX?=
 =?us-ascii?Q?CCEJX7iG6HJMjwYU2eEcse3adkjSDep5y/KmZtgYahO14YfTxVqt+IFRct+E?=
 =?us-ascii?Q?GsJ6g9Xnqioc4ylVLamq35/bapLsWEjugGXyS1bvbhq1YyBuAspT9kVgyZTL?=
 =?us-ascii?Q?Hhr2LfMRFXnIKhpKiW3pTHdSZpHG/f1cO+6w5AkWZuJa0R3wHbx03fRazXh0?=
 =?us-ascii?Q?BASiqf3lTqaupnamJDCu3wMZKv2Al+2QRmQFnqtsfb4gEGnjO8ECfsdNjwNj?=
 =?us-ascii?Q?XKgeVZkLToDf7p7ors0Dxvtiml98OQP3EaUjy+/J+UUHLkC/7eJ2I+Wu3cD8?=
 =?us-ascii?Q?T8Fa0yMMTGSJR3hwb90xtVgzDGzUNIoVcZPpf457+kzx6r60ZAgm9AL/xUK5?=
 =?us-ascii?Q?w814OvrjCIDHcWizHtnKGI2cswtrEqpkANWBwCdyrBYi6gdUCzHsVhVLGcdh?=
 =?us-ascii?Q?rUx+Wp00n30gyfOa7NQ4gPgL1sBeGYEGbK8vbqKL3SmYgfUH61S13JG6G9Gh?=
 =?us-ascii?Q?bLufZYgbL3K3GEb9qrT8gej4psJ1DYil8Ft9izsY+x/fqY/wwSzq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f55951b3-133e-4a67-50aa-08df5cb3adce
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:04:49.5969
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6U2L9eGLRtooO5hLgQqW4tJfXLr5o2xYDeXIfUaCuY+s9VPdzA0iasLq8MXKzSEVWvS9EtDEiu8QSft0yPPMp/IH0tiUqhkta3bHRhiIXJMqxKe5eZIjvh/qoZTzudLp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB437815
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

The FDBT, ETT and BPT update paths duplicate the request setup and CBDR
submission already used to add entries with software-assigned IDs.

Extract ntmp_set_entry_by_id() from ntmp_add_entry_by_id() to share
request setup and submission between ADD and UPDATE. Size the DMA buffer
for the larger of the request and response.

Keep ntmp_add_entry_by_id() as the ADD wrapper and add
ntmp_update_entry_by_id() as the UPDATE wrapper. Convert the FDBT,
ETT and BPT update paths to use the new helper.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 207 ++++++++------------
 1 file changed, 79 insertions(+), 128 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 2a78ae59fb490..a892b0903f11c 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -660,23 +660,9 @@ static const struct ntmp_tbl_ops *ntmp_table_ops(int tbl_id, u8 version)
 	}
 }
 
-/**
- * ntmp_add_entry_by_id - add a new entry to a table whose entry ID is
- * allocated by software
- * @user: target ntmp_user struct
- * @tbl_id: ID of the target table
- * @entry_id: the software-allocated entry ID
- * @entry: the logical entry data to be packed into the request buffer
- * @ua: update actions applied to the entry, 0 if none
- *
- * A generic helper for tables that add a new entry with a software-allocated
- * entry ID. It looks up the table ops for the current version, allocates the
- * request buffer, packs the entry data and issues the add command over a CBDR.
- *
- * Return: 0 on success, otherwise a negative error code
- */
-static int ntmp_add_entry_by_id(struct ntmp_user *user, int tbl_id,
-				u32 entry_id, const void *entry, u16 ua)
+static int ntmp_set_entry_by_id(struct ntmp_user *user, int tbl_id,
+				u32 entry_id, const void *entry,
+				int cmd, u16 ua, u32 resp_len)
 {
 	u8 version = user->tbl_ver[tbl_id];
 	const struct ntmp_tbl_ops *ops;
@@ -684,28 +670,91 @@ static int ntmp_add_entry_by_id(struct ntmp_user *user, int tbl_id,
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
 	void *buf;
+	u32 len;
 	int err;
 
+	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
+		return -EINVAL;
+
 	ops = ntmp_table_ops(tbl_id, version);
 	if (!ops)
 		return -EOPNOTSUPP;
 
-	swcbd.size = ops->req_ua_len;
+	swcbd.size = max(ops->req_ua_len, resp_len);
 	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	ntmp_fill_crd_eid(buf, version, 0, ua, entry_id);
 	ops->pack(entry, buf, NTMP_AM_ENTRY_ID);
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(ops->req_ua_len, 0),
-			      tbl_id, NTMP_CMD_ADD, NTMP_AM_ENTRY_ID);
+
+	len = NTMP_LEN(ops->req_ua_len, resp_len);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, tbl_id,
+			      cmd, NTMP_AM_ENTRY_ID);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
+}
+
+/**
+ * ntmp_add_entry_by_id - add a new entry to a table whose entry ID is
+ * allocated by software
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry_id: the software-allocated entry ID
+ * @entry: the logical entry data to be packed into the request buffer
+ * @ua: update actions applied to the entry, 0 if none
+ *
+ * A generic helper for tables that add a new entry with a software-allocated
+ * entry ID. It looks up the table ops for the current version, allocates the
+ * request buffer, packs the entry data and issues the add command over a CBDR.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+static int ntmp_add_entry_by_id(struct ntmp_user *user, int tbl_id,
+				u32 entry_id, const void *entry, u16 ua)
+{
+	int err;
+
+	err = ntmp_set_entry_by_id(user, tbl_id, entry_id, entry,
+				   NTMP_CMD_ADD, ua, 0);
 	if (err)
 		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
 			ntmp_table_name(tbl_id), entry_id, ERR_PTR(err));
-	ntmp_unlock_cbdr(cbdr);
+
+	return err;
+}
+
+/**
+ * ntmp_update_entry_by_id - update an entry of a table by its entry ID
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry_id: the entry ID to update
+ * @entry: the logical entry data to be packed into the request buffer
+ * @ua: update actions applied to the entry, 0 if none
+ * @resp_len: length of the response data buffer, 0 if none
+ *
+ * A generic helper for tables that update an entry by its entry ID. It looks
+ * up the table ops for the current version, allocates the request buffer,
+ * packs the entry data and issues the update command over a CBDR.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+static int ntmp_update_entry_by_id(struct ntmp_user *user, int tbl_id,
+				   u32 entry_id, const void *entry,
+				   u16 ua, u32 resp_len)
+{
+	int err;
+
+	err = ntmp_set_entry_by_id(user, tbl_id, entry_id, entry,
+				   NTMP_CMD_UPDATE, ua, resp_len);
+	if (err)
+		dev_err(user->dev,
+			"Failed to update %s entry 0x%x, err: %pe\n",
+			ntmp_table_name(tbl_id), entry_id, ERR_PTR(err));
 
 	return err;
 }
@@ -1082,42 +1131,9 @@ EXPORT_SYMBOL_GPL(ntmp_fdbt_add_entry);
 int ntmp_fdbt_update_entry(struct ntmp_user *user,
 			   const struct fdbt_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_FDBT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	u32 len;
-	int err;
-
-	ops = ntmp_get_fdbt_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->req_ua_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Request data */
-	ntmp_fill_crd(buf, version, 0, NTMP_GEN_UA_CFGEU);
-	ops->pack(entry, buf, NTMP_AM_ENTRY_ID);
-
-	/* Request header */
-	len = NTMP_LEN(ops->req_ua_len, NTMP_STATUS_RESP_LEN);
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_FDBT_ID,
-			      NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev, "Failed to update %s entry, err: %pe\n",
-			ntmp_table_name(NTMP_FDBT_ID), ERR_PTR(err));
-
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_update_entry_by_id(user, NTMP_FDBT_ID, entry->entry_id,
+				       (const void *)entry, NTMP_GEN_UA_CFGEU,
+				       NTMP_STATUS_RESP_LEN);
 }
 EXPORT_SYMBOL_GPL(ntmp_fdbt_update_entry);
 
@@ -1544,43 +1560,9 @@ EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
 int ntmp_ett_update_entry(struct ntmp_user *user,
 			  const struct ett_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_ETT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	int err;
-
-	ops = ntmp_get_ett_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->req_ua_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Request data */
-	ntmp_fill_crd_eid(buf, version, 0, NTMP_GEN_UA_CFGEU,
-			  entry->entry_id);
-	ops->pack(entry, buf, 0);
-
-	/* Request header */
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_ETT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev,
-			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
-			ERR_PTR(err));
-
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_update_entry_by_id(user, NTMP_ETT_ID, entry->entry_id,
+				       (const void *)entry, NTMP_GEN_UA_CFGEU,
+				       0);
 }
 EXPORT_SYMBOL_GPL(ntmp_ett_update_entry);
 
@@ -1643,44 +1625,13 @@ EXPORT_SYMBOL_GPL(ntmp_ect_update_entry);
 int ntmp_bpt_update_entry(struct ntmp_user *user,
 			  const struct bpt_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_BPT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	int err;
-
-	ops = ntmp_get_bpt_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->req_ua_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
 	/* Note that BPT_UA_BPSEU is used to update the BPSE_DATA of the entry,
 	 * which is maintained by the hardware. The BPSE_DATA is not present in
 	 * the request data for 'Update' operation.
 	 */
-	ntmp_fill_crd_eid(buf, version, 0, NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU,
-			  entry->entry_id);
-	ops->pack(entry, buf, 0);
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(ops->req_ua_len, 0),
-			      NTMP_BPT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev,
-			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_BPT_ID), entry->entry_id,
-			ERR_PTR(err));
-
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_update_entry_by_id(user, NTMP_BPT_ID, entry->entry_id,
+				       (const void *)entry, NTMP_GEN_UA_CFGEU |
+				       BPT_UA_BPSEU, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_bpt_update_entry);
 
-- 
2.34.1


