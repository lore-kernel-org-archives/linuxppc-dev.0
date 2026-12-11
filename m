Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B051F606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YQcXT27O
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlzn31wGpz30Vs;
	Fri, 11 Dec 2026 17:14:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969671;
	cv=pass; b=leipMZCU7y2QIkk/Aj0Y5wsLWhcQ5GdTNo9hyPmgkTN9k7N4PYOrfEjCLKCt17LkNi0bUyaEEqrF2piE+QsukzQJXu+3I0HBAlaryevogISPeHQCukqH8uj43Tp46pTrrKxDMi5IDKOS5Bx/uXCNhYjBYzU4TkmqvQ54zy66hdw9gTYbfNvogeP5MSQBjnPpjKX4hqCOg6jp3nu7FvduyMP4NVLoNylVPcHZ81e0B8jyZp/B2ZvxtlqY1YYyDmvagxVfsLlxIZ23Li5dc03BeWfrIReL2kYUE2QIZIACjrFfqMF2E8c24l4e5xCggO5pixMCEF+GMbbg7hq0PHpupw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969671; c=relaxed/relaxed;
	bh=8YxekLhtmtcobCUa3E4+hpuKB1NbLmvIPhJQh+e3usE=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=dunudYgY46K8urUUx/P5CbP/Hfl1bXg+aOhkYP9at2CtbeeuoGpds+SmDkhMjBTbPz7tYBnNsB/M9NXky6S7FcCdIZWS3bQPEqxaeJKsa3Z5Z4/7ZuusZHh9E32PufFTHTrYDrzyL+tAwlv1H+l5Nv6r5bKm9/CFDIlOGVr5WtbJmYSvjBlyiUrBwqQRWWlqiNDMzkND2EEdapQKpRmZ8oxQI0Qll2Oz0lX2h0Ej2rDTiZ9qQ6+s/2WBZIX3A9Bkd2rfm9aH7JsiBgnnYmZPO1zlYDrpobIDRe2D5rpsdnm9jFUboZlg60jKWU98LCJdTm9qNG68rxEzkhhEbFy5pw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YQcXT27O; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YQcXT27O;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlzn21gZLz30Vb
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:14:30 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nkQcPA7iK2Us5D+XXSlnXIAsNBhtVMDw3ovCsyRgsCBix3VMRonGhyj+FDQluQN5MVMm0iD4CRmSxhm4XJ3yD2Rt83LJqX5TSuGBXLu7ugwKppo6rQokYPxbrwzIkGZeTQCbdp53ZBA7l66JdmaGTP7GiXg9FHi3wDP+E+Qh7AJlp9RtENvUS0i0e1hnsRhlz7kPfE4G5QJoiXBDtAKh97TngEO1IbuPwC3qsC6OpxfVfbh/OUlKlmyrhCi06DHFMdqHZx96WSIMF1YVyPw13/dKnTgAoDpnz/E9Kn3XlFUgVy1ltK+9K1ynIZl1oKjo1/N9VpwC5ebgWgy40/lddw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8YxekLhtmtcobCUa3E4+hpuKB1NbLmvIPhJQh+e3usE=;
 b=v4uz9BuoEn3FJ0Xuqv4KbwjikbpJZLI0Z2C+oyLKZ7ZoD6/RwbuSKmm3kqR+HGWaooq4qp/e8gCmGtq9hOk2eJJcNSUM1q/SIVM8b8AYq+O+PYEL+QbqppVE6N2ZbFtg+/12fK92PlpCWSnM4q87VYs4SNMC7OB6is6/FxyvQakjsT2Q/H99uxGLg3d4cESO70TSUcZz8iVWbG5qTgKy3prik+D+sOA7FW7PT/EgtUehKuc+2KaCzNnAlU1X9XI6pwvuZmuo30Y4BwN/KdC6T9T+eBh+p/sd3GVCcSw3FZRROBExZUjInmIk7T9ShXQmEEPxD59uNZmFbzReQidVYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8YxekLhtmtcobCUa3E4+hpuKB1NbLmvIPhJQh+e3usE=;
 b=YQcXT27OWO49HjXWXkgnXy+xvgwWUVgLKdTHm79/afJn/IZDUOkSbOXzlccj6XxILZC91tORXWoNbLfIQ4oCX6g5InZjSa8sazwOU4nkGdNkt1AuLzh8J5tu7Puok8w/znC/sSICHX2R4dDH3K/J84mB4/ZVCAXd8+DOmZctCsUOFlMu0FGspZ29jLdK8Dxqha3TRG+CSaeAK34MYDeYnRurnPiJkHt1CgR12WNtKxdpwqi3sRHMxHNGkTXDNGXzVBC067BrZDDB19BwakdLXTrHjoi44WRM4WS0eVvHXsrnrrJNr2wxQ5a71uLrNLzEO5ypdUadL6gsCA4Hi+3p9A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by VI1PR04MB7024.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:14:13 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:14:13 +0000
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
Subject: [PATCH v3 net-next 11/14] net: enetc: share NTMP add and update handling by entry ID
Date: Fri, 11 Dec 2026 14:18:13 +0800
Message-Id: <20261211061817.597311-12-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0008.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::14) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|VI1PR04MB7024:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8d50ae99-b1d9-44c4-8180-8b86742bcfe8
request-id: 0a987297-8f3d-4dee-66d8-08df574dfa4d
X-MS-Office365-Filtering-Correlation-Id: 0a987297-8f3d-4dee-66d8-08df574dfa4d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|1800799024|366016|23010399003|56012099006|11063799006|921020|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261009223027099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261102130727099003;
X-Microsoft-Antispam-Message-Info:
	Nm2BM6VsTdfeuagkrseY9SsXv3CpvSLjywgGcUG+dyJODgwaR8XMwLsiPkTaMc2o9qlZ1EUILB36tl79Dji7vgnx/Wtbvn3vJPtvULzRgT1dCO5Iqjl5psbhuA6rAHD/bVT+RTVo6vSyr1ynQ3mpzxeRO6qRDOwH2nyGqqs40Mue2PK629FoyCQ1PSXsrVKM5z/HpSqI3NZZkLt2PM9iWj8Eqv/p4hSyqfWto0cnUuLSOKAxxcZJZ/GYaEu0w3s9K7vlZNJbTmY781pVHGEaustqv9B0EnoG6TGxTTE6BSw8u2jPclryEz2Qze1QmJyYvGxiPfiq2Epshh9+GbxMeIVLow0NHciuytAqrABWeUc4NN8eiPfDMpp1fX7yqYCvJ6Fu/blWDgDs/dclpwWQMz+MxXy5rbUi6hbAETrgUl+/hZDIwpnoi17j98VV4C8YpIugqggOPjk/mAMiJ6lxixLgsU1xAt2fYt0cuNCPw1hGzFCYU2TwKza2Vj6IVSCXU1afWfGmaeFRuWuCVj779ciTHTYPwtLXYoYYHKRmeX3vXaQZUoSIh+28GK3e+JbK9MvX0JqDO0EQpLgCwQjji0GyqG9locJle7O9dw2mG4+rrJj9O2Cz3Hbg4znDag0QKsnCulmEr1e7E8M2AH5d9FwJyWpB7D6PV4odZ+26eHB9qjjkBxSJZj9speE7/4pqsMHggIrg47fc3m6rBlXaIQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(921020)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261102130727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?D+8ID3Rikki7tWlM08/UR/GIbhtXOzSQC19si8bZ9f8P42M9DdpO30fZmu8N?=
 =?us-ascii?Q?d0Gv0Q6iHjK2U5PWkQcN9n6vWs5ltPp3Va6VMolsEKlw+hfSwBNp4RNdns+Y?=
 =?us-ascii?Q?pQEy3hVnw54Aq2h/v7A6a1gF5hIYd7z3REhIa6oVsQv7WczdyaGdspFx9ChM?=
 =?us-ascii?Q?x55PiZioQemLmMjfu4uAH6obqu+1NZuYFQf4zamtgs77JzPQmuLUEDvFGI0u?=
 =?us-ascii?Q?GN9y4dWAU0MXIwpVG6BMT87UTp6O/vTr4VtMdEcGVxiBESqWD2gYgumt0YX7?=
 =?us-ascii?Q?JqSB2QEprqhP8jO114VWWj6ouAYXhBnlDkmDUtPZdFprAdUYOHXsz8I0D2TZ?=
 =?us-ascii?Q?9+JzEdOLklZimXOx+Du3gZqic8dwiMe60cx31a9L9VgZVQiLYqSwBxt7/Opu?=
 =?us-ascii?Q?HR0qs2IO/ggpxvxZVvRoGLOwPRpszIwf/BAhr8urcNYHac5StA0E5zlzTzBY?=
 =?us-ascii?Q?0LjKFGFf5lV7L6pWa30wnsIlavM/+rw8AcmocWioWT+HiwhqeEHJ3/DrQFW4?=
 =?us-ascii?Q?5J2jZdM70bKycFsSeH2iZxCgs/FMwGmBSOLyDItgHmTdZJYtvXFYGccbcT7P?=
 =?us-ascii?Q?C0uXnQcDYTd5D2i1oXkd4WZhLSZcZyx+vhtY5pR3d3Kp77KuWOeGMA6aNrj/?=
 =?us-ascii?Q?eueD7AGsL3WjiKmNOzWy2ARyCejPNeA+YvjB2maQGtcdA2xTji6fbJP47Ae1?=
 =?us-ascii?Q?NGXa442U2TrSBq/GIM8wFmhDOk/lGboPFIXorRPDghIysNAjA8wrgj86lSmt?=
 =?us-ascii?Q?kKRtQVd41L2jvtV0i+VdHv5ZTbte7FgugctV3Q6QMdpVtdzS7eHZK7E6VZ76?=
 =?us-ascii?Q?g+Q4EOkZgRIjLLDhNdXwTFV4RzlNVotWPZnhsX8zeapmrfXno9GEBpfQEdx1?=
 =?us-ascii?Q?nwCB9ML0VqgGeSnLF1JEFupBgxMxGa6JlO+3z3YWWl8rVXcTxDsNRHNe5z+X?=
 =?us-ascii?Q?1+cVDnroiNVqG0CQwRVTb/lMuImQI1hvtz1gHpeONh4qcOah6uz0aSF0Wjm4?=
 =?us-ascii?Q?cwFN/fPSl2ZrDcGxzMoiW+uJqIXSoMjC/zmyoy/l+PABbBDJPO+3/9tbsbh5?=
 =?us-ascii?Q?bVCZbfR0+TAnvMXqDu1eRr9CiTBs0INGa4pAET2hwiA269LTFxVtwCVQ8LEC?=
 =?us-ascii?Q?M7wBWWNUfLI6AIuWp5sCj8pX5aURSw4yeCv52/Bctozz9wcyxZI2fsvcou9F?=
 =?us-ascii?Q?8gfc68GzYtuvNmtm0HGhNo5nbvkYLphDwFBxFMwUcv3S7GgUKIMx0ukUOEjd?=
 =?us-ascii?Q?uLNKqy6Xi7qDfP46pk2ouyGJuN8S9kvs/wLi8OI5iuZfAorDNGgssxTVH8Sd?=
 =?us-ascii?Q?Lf7dx4pSYZeL3dRSd3DQULLvx2Z++jOv2Qb/pKL16KUCxFnFr3RStWzBfw3k?=
 =?us-ascii?Q?hASfpxXEIAopQpdg8bk+RjUIAT35BEUPpOv7gRUuXY9yWhT0Ly4tY2iC9FPV?=
 =?us-ascii?Q?FDUJ5hVUu3d3mqZJgFGpvDVqozYVMj/fyy6bvEoi4RQkg0axNgbaUB7PYRyi?=
 =?us-ascii?Q?31vOW830boNb02jwZj1p6wgc7mplw7+SRjnVFaCBbCa9a0cdyT5Opb0bx3PB?=
 =?us-ascii?Q?LD84sLvKlldGLDJHe7WmLbtacznqQiX6S5zBOhs/LoznXWdYp/OIcx2KVJPh?=
 =?us-ascii?Q?3CTyfPb90BZz6yBn2KKpw22nY422fxfAYZrzeaxJEOo7LwWqYOSQrzBMt60z?=
 =?us-ascii?Q?KELWXaWz1xwbwzsG+vTS9iIYV4IoV10DQipwvrSLpfR7Tg2AXbw/ApzOW9aa?=
 =?us-ascii?Q?74IovcLpruXOs3VpR8HTC9Mo22iwL1s1wQvbSUYzKtvWp+oF5Nhv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a987297-8f3d-4dee-66d8-08df574dfa4d
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:14:13.5183
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V/arqO4TIlvR9lEWQPUFH2VR/rH0HJGnKuPwENPPfsP4140xhgSGEcAPsR4OyXhYR7XMz9sirkcUBO9WvU0hJ0iaYsaY3i9RzmIdHJXtQB39Ua8PPAfsbJQXuDHsgJhd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7024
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


