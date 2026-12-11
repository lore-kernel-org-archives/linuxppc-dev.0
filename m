Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406D6606A6B3
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CgfAkpSA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlzmL0ymLz2ygJ;
	Fri, 11 Dec 2026 17:13:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969634;
	cv=pass; b=X/krgC2GpWkwQuwbNlqOMUkJ7gGYu1RG8+vpSO5eKZvlk7t8n3XUz/+s8Vh2G20wHHxSphrcwL6K+KUY8OCWYEU94+8QMP6KYwx+ZAg8numSoJIYNG9zo+vkq0cPxWjceTe3VBOwpMwtreBJk0QAVjKNSAB7eqf5Msepe7AKiQd15M43o0tmevjunhI1sRvrrkidvpOW5PevAXR1InbPhd7xXvSx2fagwiPo4EKUUcNgeEyie8OG2hfbjAmnKgZlX16/VIlAkSuj0a8uFEBhQTmiaQ/0RrCQm9kUxTXLjQ0Wac/OWVd+1ZiRd7FCJjxce2i9pKLopwml+s8oI1FftQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969634; c=relaxed/relaxed;
	bh=xzxyuM6Xix+7bW3sC975mKJH27FWlaUebBjz37UCVZU=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=dLlnM6Xco2qdcrbI5d7WAItx2OiLgzByLItYZ+WFdkikwKcDei9DXiI14u8pC2Rn1+y/9illorr0k2cP+dw4DW1imlTOScAbXAtcNhHzQ/uhi1J0GvmG+41BIMGEnmI3fwTZk+J08U6+6juhE8VK5ngguDr4ly9lBdxBLwMwMjiWyxboJ56ViowWPPUfwwhz/GOOpPKZc5RyNhInnNeR+AYd6QEOX+zWSYO/TlB2jLjUY6JDokW745Iskn8VjcVXBXOukZZNkysD6CuPlXPa04TBcVqW6H45HSdH78qSDzVXVFmyQgKuZfyB23Q15m/x06fqnvZwt1NwUe3aLKIBcg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CgfAkpSA; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CgfAkpSA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazlp170120005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlzmJ4qTbz2yYs
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:13:52 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YK3xrzGUnqFHtL4mBWzpHJgLjTP5AMrkXcpeTFYWodSCxoodEDoX8f9BwqCR1cBcZiLTj0W6i1qsDHVq17d+aKB/hXg/SI7uBfvAqrQtm9phqwSAgjTg7cnRJGdeNmUdQ1c3RBh6EFV4PPoNEqLqCKutqNZN5yTK5dMlGvin7i7DD1ADQkIuqLyzRCW04EJS9iOd4VzkK+nwH0hEc5GrCaiXHD9fED0yqWqNWMx+/ZiJehpo3koCYDFaqsdDmu3/aRuaUukzRcJPMm/qqn3jgA9hMF0oW9+NUs6+UyrSAA4OTJe7K0N+XBUVfvD48jjrddiiwfI/Ncu5auklvEZ//A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xzxyuM6Xix+7bW3sC975mKJH27FWlaUebBjz37UCVZU=;
 b=kTgHPV19I6x2rfmPaawAfIYXxfKxJVeuYA3ANBqe3Dz7ApKwxr0MOdPRHpDNAPKOYCgabc9VPwGbYcXW2dn7xsjaVZ75OYMdB3hJfzwIgrc1+//SbyBa7G9jN479XwOS0Ek+2+k7ohO81WDbujVtIpp8bcc2UF3NAcOAIsgjlksru4POuDqzr/cTTJc9ypQIX6OurcDNlRYNMu16FPWp8HNeETv1RBNDUwjix3BUiXXJLYLddMprAp0bsWKKFWYyE0qLz1rzu5qn3u58m1No6B7Oc3zzjrdiR798AlNxcLdUHQOXzx872lrYxk3n/FxKbnBywadVOOR99OEfftwCRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xzxyuM6Xix+7bW3sC975mKJH27FWlaUebBjz37UCVZU=;
 b=CgfAkpSA6TC+bQDRdSwPGssNhoCMeRi3FDknZT60tnYSWToSY66HHz/0BmTHYcyqbfMIIvQLKgiNiVeGRxc+on2dIcv2Jw0lwgUFVhGQnXwEF3goF209Z1oT1t4XK47EGK182dMR0nopnpWbuNEFkqUfx1jXXJHgdyEWoHNDG8gRbFVbUwaqMc9dcAoP5dbOhV0/66X+ZWLlF7ciP4L69HB5RDsdXMKpaoeO+9Pxt/9s7/46MwUrBNDSqRGx/1C0cJumIJ1YjFe8lvs+sxERDhOhe6GTFzO+aj8nLQPYMm0glsEVnNkY1JMBCU8c9eH0Q7m0H2ZWjAKpFNGc9Gg0ew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by BR2PR04MB363639.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:13:36 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:13:36 +0000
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
Subject: [PATCH v3 net-next 05/14] net: enetc: decouple VFT logical config from hardware wire format
Date: Fri, 11 Dec 2026 14:18:07 +0800
Message-Id: <20261211061817.597311-6-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0201.apcprd04.prod.outlook.com
 (2603:1096:4:187::23) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|BR2PR04MB363639:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8888d1cc-3fb7-4660-aaf1-ba365279a5e0
request-id: 412cae56-3805-4898-8376-08df574de3fe
X-MS-Office365-Filtering-Correlation-Id: 412cae56-3805-4898-8376-08df574de3fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|6133799003|22082099003|18002099003|921020|261022105027099003|261026121527099003|10067099003|261022113327099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|261102130727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	IreE0CYh8lc6pt2c6x69jUdTz8wNkglBEHkCueczAycbdpBHgZt5xNnjYOigoKGMNymGIVwdFkBFmdyaDBLzdACEQTlW2KD4wX+9knmZXlVIsrAHn2wDgv7Wgn3S2uKqmU3w/j2mt+KFgN2jaAHiWthWaQYQtkhzqCKtAxEhuJHdPUL/qSNTLazprkDZvqIbnaxWL5mwTJp0Cke2AEbtlYGgtXp9BUOktp2rEmhvShJrW1ITCq1WEWkrcfd8M4kEizVmRLi0I6MsD5FtvAT96OLVEq7xEppm0BVPK5QHgmpxjP7i9Qr6bHnK0iYzy2LFNKM6K+bCL9hSOx7tsjHq4R2nnJhx9OyJrIG8KfuM5f1S2o1alHhY+dkQhyQ94zkIpqVioPLkLYel4PIUmp1HLQmr0YZecn/jjhNwEi6a7ow65MRHkjFA9cDqQkO/NXdxam0UXjEUcwRRhVdH3sULh5F8xYRBtV7igoiRFFmQz0SH85GieXurVzJe4D2I0egxfceE0kRoCQs0qAx8Eszh7m9pYMIwjC/64MTfgoDQJncevVx/T/MM8JAxTFcycxvC3GeNhuVa0uEudu3WDd4DQHuEi5zWmev2sz2XzPFiFZTuI7kmg1bFkZ/s9347zg7IZd62HJ2aiVngU1GblGfVrGZJEPP9a9MD2qSzuuYFdRyySSgeXVyVyqTylTzHEXRkUlRSEtMiYkW4rnWQW0kF4A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(921020)(261022105027099003)(261026121527099003)(10067099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(261102130727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CPEvsM22NFgOQ4qut4KxctNq1FFyEcWTBZzxuSd65ipg5elL1HPHpv8v8HXf?=
 =?us-ascii?Q?FxWAb2G9L5oCOE+wwvsg+ykwEwRdfV4yd0Zh5lGDy6KmQMd6qmHTwiHv3e3o?=
 =?us-ascii?Q?dA6IQeY4Yw5Yco3fZ0Ei1N4Se3ACxSxZHr8pqCA+A7Zceepc0cXe8bKs453F?=
 =?us-ascii?Q?wze4aFey1kVTtFSMODi47r+/IZsqXc4hD6/ftFDT+k21YPLE4iatM+uk67Fd?=
 =?us-ascii?Q?9GPEmTcYFxcrSAUWumAszEfGiZ0oH4w1AqMY+71XnRojR143Yo1sKn45lntS?=
 =?us-ascii?Q?GTyKEo9MwYjRm+Ij9FrKceq0sG5TwPruZbHjyfsBILC50uWIXLCYwiQcYSmX?=
 =?us-ascii?Q?PWokWJIBkomW6E6cKXWJhKcLUTGLJ046CX8TLAocUYo9Kuh5NMGUSKP+ygjF?=
 =?us-ascii?Q?idjEz28JPLbfITKFypNFxsHKtR15gnvuqESjxXglPw7LIEF//i/Dimg28dku?=
 =?us-ascii?Q?cSVJQ728ImLHVy54Gz2Qns4AonUZI6C69eP5TeyJk+Wxeh1DA9qgLwt7wN6K?=
 =?us-ascii?Q?DACvRWNHu9uRFAn+cE+bvB3cbVdu7qplSougIFmRShrnt4dGnQdmmE5rICmk?=
 =?us-ascii?Q?T5yZSb+jhmE1V+9asHOXWhV6LwXjY5BiElCXY+NUxzBdZK6w/CnJNwlDRcXv?=
 =?us-ascii?Q?izffqvhIhQT6hovA/ZD9uetzmPM+Mx08s50Cx+7NnCe172KMQTDL/i4jM3Hy?=
 =?us-ascii?Q?O8ZL5XktHKu/Z4seIi+Bpk1ibHiETy76vTmt3LcT3OpGB7gNpGAOKd+Buhwn?=
 =?us-ascii?Q?QvN0agmegSafqEhVCBHzKWTwABhM+Ir3dBiLmXsFXa1EJY5TdC7Ms0OUzuNH?=
 =?us-ascii?Q?mDu4q1AqNmf1/jNAF1iwIEOetp8mzLx4CvoDsk1hTjgOjgoC8GPU97TvzMBK?=
 =?us-ascii?Q?y00DPWfTZzJwLFFN5R9jS30LWvKvqAxU36ZBJtmU528EEbyQ3qiGCXVDzHhl?=
 =?us-ascii?Q?19NDtt1B9ZFt/v1Q9fjsvDySScOEijBqMBdTmuxjBw6cds55mwkYiKWd2Snx?=
 =?us-ascii?Q?6MbXN+kxop/Ws2YEXUmvhJd6n8KFKVGBvY41H57V21lf17EVB01R7CLp6sWn?=
 =?us-ascii?Q?XWhP1gO8iKOlOeQhj2USiwZsJilC8jFeH/WZXlMSa+Y4eVwW2y/ePs73SQKG?=
 =?us-ascii?Q?8/gNFw2hXfa9AwHmgbc2noJCp9I3tFDSdhL49t7mkIg3D/5evgu8MyMi5Ogu?=
 =?us-ascii?Q?xiXH5NjOw7KTGyWXQKzXtNc45fLV7NOU+25HupGK987xAr8UeoynUzmZgUVc?=
 =?us-ascii?Q?5SZyOgeEwTwknO+60+dCldSi7r6qp/SOlsgd6Vcz3BgztCuUlLd3pacyVHbp?=
 =?us-ascii?Q?rjM+gmwF3SYewRHhObTZ20aU4X29o5jA35mL8QeQqNE3vOovqDokf9fUZaLJ?=
 =?us-ascii?Q?fP+Bfz4BmSdmzvNbg4xWQJ/6PPMO4q1eGQebBk/nlRGXBZK6/0jQjPHwSt3T?=
 =?us-ascii?Q?7T59kSDpvG9Ya0w7ChG5fA7BRL+LReaff62VoGNaZEQzvHwe/Q4c2Ll3td7e?=
 =?us-ascii?Q?y+lwPn/J/ZGZFWNmh04nfLLRO2RM1LTelgcoV/SX1xN5YXN7vmgl30Rf0vpv?=
 =?us-ascii?Q?07Mjw5EKHr+dvAY6D8WwKiJ98x2ijaTS+6g/UuzzYVmagEHeDo4g++xVJedE?=
 =?us-ascii?Q?jf4vsz470TSx8l2rtyom1yafAYYgeX7WV12NoIHuTc9BevspNySd+7mX7lug?=
 =?us-ascii?Q?jVhSZckIId0dZUKBWGyL25+AefNOY5/H+fvSFGgLcSFZ1zFlSb5dr/oplK2J?=
 =?us-ascii?Q?79pqsDGOR9oeAj3Ye6vsphHot1sFsLzaKuRnx/Xiq9aNWFV5JRVw?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 412cae56-3805-4898-8376-08df574de3fe
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:13:36.0394
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8rebqg/qW644TXmTtn7BCgHaFqY/TBBCnd3uLCvuA1FvkJFhiNTphEH7zXjQObcVtnIpTxyYynPsZ9KO1MD2KmvyHYbqsy8fgrSGQx3tE/5fi2WzwLROq7bRCQt7SO+6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR04MB363639
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement VFT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
vft_cfge_data is the hardware CFGE structure, so callers must know the
wire format and open-code endianness conversions. This interface is
hard to extend: once a new version changes the buffer layout or size,
updating the callers becomes cumbersome.

Add a version-agnostic struct vft_entry_data that uses native CPU types
and also carries the VLAN ID, and move the wire structure into
ntmp_private.h to keep it internal to the NTMP layer. Add a struct
ntmp_tbl_ops instance holding the buffer size, pack() and unpack()
callbacks, and select it via ntmp_get_vft_ops(), following the MAFT,
IPFT and FDBT tables.

Reshape the VFT interface around the logical config. ntmp_vft_add_entry()
and ntmp_vft_update_entry() now take a struct vft_entry_data pointer
instead of a VLAN ID and a separate cfge pointer. Note that the command
in ntmp_vft_add_entry() has been changed NTMP_CMD_AQ. This allows the
NETC switch driver to track the ID of each entry and access thoes entries
using the entry ID match method for future expansion.

A future version can then be added within the NTMP layer by providing
its wire structure, pack helper and ops instance. Callers may still need
small adjustments, but they no longer deal with the wire format or
endianness.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              |  83 +++++-------
 drivers/net/dsa/netc/netc_switch.h            |   3 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 120 ++++++++++++++----
 .../ethernet/freescale/enetc/ntmp_private.h   |  17 +++
 include/linux/fsl/ntmp.h                      |  25 ++--
 5 files changed, 161 insertions(+), 87 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 9573672d65a3f..ce29b586f3c13 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -43,7 +43,7 @@ netc_lookup_vlan_entry(struct netc_switch *priv, u16 vid)
 	struct netc_vlan_entry *entry;
 
 	hlist_for_each_entry(entry, &priv->vlan_list, node)
-		if (entry->vid == vid)
+		if (entry->data.vid == vid)
 			return entry;
 
 	return NULL;
@@ -699,18 +699,17 @@ static u32 netc_available_port_bitmap(struct netc_switch *priv)
 
 static int netc_add_standalone_vlan_entry(struct netc_switch *priv)
 {
-	u32 bitmap_stg = VFT_STG_ID(0) | netc_available_port_bitmap(priv);
-	struct vft_cfge_data *cfge;
-	u16 cfg;
+	struct vft_entry_data *entry;
 	int err;
 
-	cfge = kzalloc_obj(*cfge);
-	if (!cfge)
+	entry = kzalloc_obj(*entry);
+	if (!entry)
 		return -ENOMEM;
 
-	cfge->bitmap_stg = cpu_to_le32(bitmap_stg);
-	cfge->et_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
-	cfge->fid = cpu_to_le16(NETC_STANDALONE_PVID);
+	entry->vid = NETC_STANDALONE_PVID;
+	entry->bitmap_stg = VFT_STG_ID(0) | netc_available_port_bitmap(priv);
+	entry->et_eid = NTMP_NULL_ENTRY_ID;
+	entry->fid = NETC_STANDALONE_PVID;
 
 	/* For standalone ports, MAC learning needs to be disabled, so frames
 	 * from other user ports will not be forwarded to the standalone ports,
@@ -720,16 +719,15 @@ static int netc_add_standalone_vlan_entry(struct netc_switch *priv)
 	 * MFO_NO_MATCH_DISCARD, so the frames will be discarded rather than
 	 * flooding to other ports.
 	 */
-	cfg = FIELD_PREP(VFT_MLO, MLO_DISABLE) |
-	      FIELD_PREP(VFT_MFO, MFO_NO_MATCH_DISCARD);
-	cfge->cfg = cpu_to_le16(cfg);
+	entry->cfg = FIELD_PREP(VFT_MLO, MLO_DISABLE) |
+		     FIELD_PREP(VFT_MFO, MFO_NO_MATCH_DISCARD);
 
-	err = ntmp_vft_add_entry(&priv->ntmp, NETC_STANDALONE_PVID, cfge);
+	err = ntmp_vft_add_entry(&priv->ntmp, entry);
 	if (err)
 		dev_err(priv->dev,
 			"Failed to add standalone VLAN entry\n");
 
-	kfree(cfge);
+	kfree(entry);
 
 	return err;
 }
@@ -1385,7 +1383,7 @@ static int netc_add_vlan_egress_rule(struct netc_switch *priv,
 	if (err)
 		goto clear_ett_gid;
 
-	entry->cfge.et_eid = cpu_to_le32(ett_eid);
+	entry->data.et_eid = ett_eid;
 	entry->ect_gid = ect_gid;
 
 	return 0;
@@ -1407,7 +1405,7 @@ static void netc_delete_vlan_egress_rule(struct netc_switch *priv,
 	struct ntmp_user *ntmp = &priv->ntmp;
 	u32 ett_eid, ett_gid;
 
-	ett_eid = le32_to_cpu(entry->cfge.et_eid);
+	ett_eid = entry->data.et_eid;
 	if (ett_eid == NTMP_NULL_ENTRY_ID)
 		return;
 
@@ -1427,8 +1425,8 @@ static int netc_port_update_vlan_egress_rule(struct netc_port *np,
 {
 	bool untagged = !!(entry->untagged_port_bitmap & BIT(np->dp->index));
 	u32 num_ports = netc_num_available_ports(np->switch_priv);
-	u32 ett_eid = le32_to_cpu(entry->cfge.et_eid);
 	struct netc_switch *priv = np->switch_priv;
+	u32 ett_eid = entry->data.et_eid;
 	u32 ect_eid = NTMP_NULL_ENTRY_ID;
 	int err;
 
@@ -1447,7 +1445,7 @@ static int netc_port_update_vlan_egress_rule(struct netc_port *np,
 	if (err) {
 		dev_err(priv->dev,
 			"Failed to update VLAN %u egress rule on port %d\n",
-			entry->vid, np->dp->index);
+			entry->data.vid, np->dp->index);
 		return err;
 	}
 
@@ -1462,20 +1460,15 @@ static int netc_port_add_vlan_entry(struct netc_port *np, u16 vid,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_vlan_entry *entry;
-	struct vft_cfge_data *cfge;
 	u32 index = np->dp->index;
-	u32 bitmap_stg;
 	int err;
-	u16 cfg;
 
 	entry = kzalloc_obj(*entry);
 	if (!entry)
 		return -ENOMEM;
 
-	entry->vid = vid;
 	entry->ect_gid = NTMP_NULL_ENTRY_ID;
-
-	bitmap_stg = BIT(index) | VFT_STG_ID(0);
+	entry->data.bitmap_stg = BIT(index) | VFT_STG_ID(0);
 	/* If the VID is a VLAN-unaware PVID, the CPU port needs to be
 	 * a member of this VLAN.
 	 */
@@ -1483,18 +1476,15 @@ static int netc_port_add_vlan_entry(struct netc_port *np, u16 vid,
 	    vid >= NETC_VLAN_UNAWARE_PVID(priv->ds->max_num_bridges)) {
 		struct dsa_port *cpu_dp = np->dp->cpu_dp;
 
-		bitmap_stg |= BIT(cpu_dp->index);
+		entry->data.bitmap_stg |= BIT(cpu_dp->index);
 	}
 
-	cfg = FIELD_PREP(VFT_MLO, MLO_HW) |
-	      FIELD_PREP(VFT_MFO, MFO_NO_MATCH_FLOOD);
-
-	cfge = &entry->cfge;
-	cfge->et_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
-	cfge->bitmap_stg = cpu_to_le32(bitmap_stg);
-	cfge->fid = cpu_to_le16(vid);
-	cfge->cfg = cpu_to_le16(cfg);
-	cfge->eta_port_bitmap = cpu_to_le32(priv->port_bitmap);
+	entry->data.vid = vid;
+	entry->data.et_eid = NTMP_NULL_ENTRY_ID;
+	entry->data.fid = vid;
+	entry->data.cfg = FIELD_PREP(VFT_MLO, MLO_HW) |
+			  FIELD_PREP(VFT_MFO, MFO_NO_MATCH_FLOOD);
+	entry->data.eta_port_bitmap = priv->port_bitmap;
 
 	if (untagged)
 		entry->untagged_port_bitmap = BIT(index);
@@ -1503,7 +1493,7 @@ static int netc_port_add_vlan_entry(struct netc_port *np, u16 vid,
 	if (err)
 		goto free_vlan_entry;
 
-	err = ntmp_vft_add_entry(&priv->ntmp, vid, cfge);
+	err = ntmp_vft_add_entry(&priv->ntmp, &entry->data);
 	if (err) {
 		dev_err(priv->dev,
 			"Failed to add VLAN %u entry on port %d\n",
@@ -1528,9 +1518,10 @@ static bool netc_port_vlan_egress_rule_changed(struct netc_switch *priv,
 					       int port, bool untagged)
 {
 	bool old_untagged = !!(entry->untagged_port_bitmap & BIT(port));
+	u16 vid = entry->data.vid;
 
 	/* VLAN-unaware VIDs have no egress rules, so return 'false' */
-	if (entry->vid >= NETC_VLAN_UNAWARE_PVID(priv->ds->max_num_bridges))
+	if (vid >= NETC_VLAN_UNAWARE_PVID(priv->ds->max_num_bridges))
 		return false;
 
 	return old_untagged != untagged;
@@ -1541,7 +1532,6 @@ static int netc_port_set_vlan_entry(struct netc_port *np, u16 vid,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_vlan_entry *entry;
-	struct vft_cfge_data *cfge;
 	int port = np->dp->index;
 	bool changed;
 	int err = 0;
@@ -1566,12 +1556,11 @@ static int netc_port_set_vlan_entry(struct netc_port *np, u16 vid,
 		}
 	}
 
-	cfge = &entry->cfge;
-	if (cfge->bitmap_stg & cpu_to_le32(BIT(port)))
+	if (entry->data.bitmap_stg & BIT(port))
 		goto unlock_vft;
 
-	cfge->bitmap_stg |= cpu_to_le32(BIT(port));
-	err = ntmp_vft_update_entry(&priv->ntmp, vid, cfge);
+	entry->data.bitmap_stg |= BIT(port);
+	err = ntmp_vft_update_entry(&priv->ntmp, &entry->data);
 	if (err) {
 		dev_err(priv->dev,
 			"Failed to update VLAN %u entry on port %d\n",
@@ -1585,7 +1574,7 @@ static int netc_port_set_vlan_entry(struct netc_port *np, u16 vid,
 	return 0;
 
 restore_bitmap_stg:
-	cfge->bitmap_stg &= cpu_to_le32(~BIT(port));
+	entry->data.bitmap_stg &= ~BIT(port);
 	if (changed) {
 		entry->untagged_port_bitmap ^= BIT(port);
 		/* Recover the corresponding ETT entry. It doesn't matter
@@ -1606,7 +1595,6 @@ static int netc_port_del_vlan_entry(struct netc_port *np, u16 vid)
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_vlan_entry *entry;
-	struct vft_cfge_data *cfge;
 	int port = np->dp->index;
 	u32 vlan_port_bitmap;
 	int err = 0;
@@ -1617,9 +1605,8 @@ static int netc_port_del_vlan_entry(struct netc_port *np, u16 vid)
 	if (!entry)
 		goto unlock_vft;
 
-	cfge = &entry->cfge;
 	vlan_port_bitmap = FIELD_GET(VFT_PORT_MEMBERSHIP,
-				     le32_to_cpu(cfge->bitmap_stg));
+				     entry->data.bitmap_stg);
 	/* If the VID is a VLAN-unaware PVID, we need to clear the CPU
 	 * port bit of vlan_port_bitmap, so that the VLAN entry can be
 	 * deleted if no user ports use this VLAN.
@@ -1646,10 +1633,10 @@ static int netc_port_del_vlan_entry(struct netc_port *np, u16 vid)
 	if (!(vlan_port_bitmap & BIT(port)))
 		goto unlock_vft;
 
-	cfge->bitmap_stg &= cpu_to_le32(~BIT(port));
-	err = ntmp_vft_update_entry(&priv->ntmp, vid, cfge);
+	entry->data.bitmap_stg &= ~BIT(port);
+	err = ntmp_vft_update_entry(&priv->ntmp, &entry->data);
 	if (err) {
-		cfge->bitmap_stg |= cpu_to_le32(BIT(port));
+		entry->data.bitmap_stg |= BIT(port);
 		goto unlock_vft;
 	}
 
diff --git a/drivers/net/dsa/netc/netc_switch.h b/drivers/net/dsa/netc/netc_switch.h
index 3c8dd539ed830..c61d3e3a366a0 100644
--- a/drivers/net/dsa/netc/netc_switch.h
+++ b/drivers/net/dsa/netc/netc_switch.h
@@ -141,10 +141,9 @@ struct netc_fdb_entry {
 };
 
 struct netc_vlan_entry {
-	u16 vid;
 	u32 ect_gid;
 	u32 untagged_port_bitmap;
-	struct vft_cfge_data cfge;
+	struct vft_entry_data data;
 	struct hlist_node node;
 };
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index dd5d72dcf10f2..69998b744035a 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -524,6 +524,62 @@ static const struct ntmp_tbl_ops *ntmp_get_fdbt_ops(u8 version)
 	}
 }
 
+static void ntmp_vft_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct vft_entry_data *e = entry;
+	struct vft_req_ua *req = buf;
+	struct vft_cfge_data *cfge;
+
+	/* Currently, there is no need to support NTMP_AM_ENTRY_ID */
+	if (access_method == NTMP_AM_EXACT_KEY)
+		req->ak.exact.vid = cpu_to_le16(e->vid);
+
+	cfge = &req->cfge;
+	cfge->bitmap_stg = cpu_to_le32(e->bitmap_stg);
+	cfge->fid = cpu_to_le16(e->fid);
+	cfge->cfg = cpu_to_le16(e->cfg);
+	cfge->eta_port_bitmap = cpu_to_le32(e->eta_port_bitmap);
+	cfge->et_eid = cpu_to_le32(e->et_eid);
+}
+
+static void ntmp_vft_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const struct vft_resp_query *resp = buf;
+	const struct vft_cfge_data *cfge;
+	struct vft_entry_data *e = entry;
+
+	e->entry_id = le32_to_cpu(resp->entry_id);
+	if (only_eid)
+		return;
+
+	e->status = le32_to_cpu(resp->status);
+	e->vid = le16_to_cpu(resp->vid);
+
+	cfge = &resp->cfge;
+	e->bitmap_stg = le32_to_cpu(cfge->bitmap_stg);
+	e->fid = le16_to_cpu(cfge->fid);
+	e->cfg = le16_to_cpu(cfge->cfg);
+	e->eta_port_bitmap = le32_to_cpu(cfge->eta_port_bitmap);
+	e->et_eid = le32_to_cpu(cfge->et_eid);
+}
+
+static const struct ntmp_tbl_ops vft_ops_v0 = {
+	.req_ua_len = sizeof(struct vft_req_ua),
+	.resp_query_len = sizeof(struct vft_resp_query),
+	.pack = ntmp_vft_pack_v0,
+	.unpack = ntmp_vft_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_vft_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &vft_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -1200,43 +1256,51 @@ EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_port_dynamic_entries);
  * ntmp_vft_set_entry - add an entry into the VLAN filter table or update
  * the configuration element data of the specified VLAN filter entry
  * @user: target ntmp_user struct
- * @vid: VLAN ID
- * @cmd: command type, NTMP_CMD_ADD or NTMP_CMD_UPDATE
- * @cfge: configuration element data
+ * @cmd: command type, NTMP_CMD_AQ or NTMP_CMD_UPDATE
+ * @entry: the entry data, entry->vid selects the VLAN filter entry and
+ * the configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_vft_set_entry(struct ntmp_user *user, u16 vid, int cmd,
-			      const struct vft_cfge_data *cfge)
+static int ntmp_vft_set_entry(struct ntmp_user *user, int cmd,
+			      struct vft_entry_data *entry)
 {
+	u8 version = user->tbl_ver[NTMP_VFT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
-	struct vft_req_ua *req;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	u32 len;
 	int err;
 
-	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
-		return -EINVAL;
+	ops = ntmp_get_vft_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_VFT_ID],
-		      0, NTMP_GEN_UA_CFGEU);
-	req->ak.exact.vid = cpu_to_le16(vid);
-	req->cfge = *cfge;
+	ntmp_fill_crd(buf, version, 0, NTMP_GEN_UA_CFGEU);
+	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
 
 	/* Request header */
-	len = NTMP_LEN(swcbd.size, NTMP_STATUS_RESP_LEN);
+	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_VFT_ID,
 			      cmd, NTMP_AM_EXACT_KEY);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err)
+		goto unlock_cbdr;
+
+	if (cmd == NTMP_CMD_AQ)
+		ops->unpack(buf, (void *)entry, true);
+
+unlock_cbdr:
 	ntmp_unlock_cbdr(cbdr);
 
 	return err;
@@ -1245,21 +1309,22 @@ static int ntmp_vft_set_entry(struct ntmp_user *user, u16 vid, int cmd,
 /**
  * ntmp_vft_add_entry - add an entry into the VLAN filter table
  * @user: target ntmp_user struct
- * @vid: VLAN ID
- * @cfge: configuration element data
+ * @entry: entry data, the vid and the configuration element data are inputs.
+ * On success, entry_id is set to the hardware-assigned entry ID.
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_vft_add_entry(struct ntmp_user *user, u16 vid,
-		       const struct vft_cfge_data *cfge)
+int ntmp_vft_add_entry(struct ntmp_user *user,
+		       struct vft_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_vft_set_entry(user, vid, NTMP_CMD_ADD, cfge);
+	err = ntmp_vft_set_entry(user, NTMP_CMD_AQ, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to add %s entry, vid: %u, err: %pe\n",
-			ntmp_table_name(NTMP_VFT_ID), vid, ERR_PTR(err));
+			ntmp_table_name(NTMP_VFT_ID), entry->vid,
+			ERR_PTR(err));
 
 	return err;
 }
@@ -1269,21 +1334,22 @@ EXPORT_SYMBOL_GPL(ntmp_vft_add_entry);
  * ntmp_vft_update_entry - update the configuration element data of the
  * specified VLAN filter entry
  * @user: target ntmp_user struct
- * @vid: VLAN ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->vid selects the VLAN filter entry and
+ * the configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_vft_update_entry(struct ntmp_user *user, u16 vid,
-			  const struct vft_cfge_data *cfge)
+int ntmp_vft_update_entry(struct ntmp_user *user,
+			  struct vft_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_vft_set_entry(user, vid, NTMP_CMD_UPDATE, cfge);
+	err = ntmp_vft_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry, vid: %u, err: %pe\n",
-			ntmp_table_name(NTMP_VFT_ID), vid, ERR_PTR(err));
+			ntmp_table_name(NTMP_VFT_ID), entry->vid,
+			ERR_PTR(err));
 
 	return err;
 }
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index f75129af40606..d75cde81f81cf 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -291,6 +291,15 @@ struct fdbt_resp_query {
 	u8 resv[3];
 };
 
+/* VLAN Filter Table Configuration Element Data */
+struct vft_cfge_data {
+	__le32 bitmap_stg;
+	__le16 fid;
+	__le16 cfg;
+	__le32 eta_port_bitmap;
+	__le32 et_eid;
+};
+
 /* Access Key Format of VLAN Filter Table */
 struct vft_ak_exact {
 	__le16 vid; /* bit0~11: VLAN ID, other bits are reserved */
@@ -316,6 +325,14 @@ struct vft_req_qd {
 	union vft_access_key ak;
 };
 
+struct vft_resp_query {
+	__le32 status;
+	__le32 entry_id;
+	__le16 vid; /* KEYE_DATA */
+	__le16 resv;
+	struct vft_cfge_data cfge;
+};
+
 /* Egress Treatment Table Request Data Buffer Format of Update and Add
  * actions
  */
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 411a3f67c0268..202fd49ac8933 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -196,14 +196,19 @@ struct fdbt_entry_data {
 #define FDBT_ACT_FLAG		BIT(7)
 };
 
-struct vft_cfge_data {
-	__le32 bitmap_stg;
+struct vft_entry_data {
+	u16 vid;
+	u32 status; /* resume entry ID */
+	u32 entry_id; /* hardware assigns entry ID */
+
+	/* CFGE_DATA */
+	u32 bitmap_stg;
 #define VFT_PORT_MEMBERSHIP	GENMASK(23, 0)
 #define VFT_STG_ID_MASK		GENMASK(27, 24)
 #define VFT_STG_ID(g)		FIELD_PREP(VFT_STG_ID_MASK, (g))
-	__le16 fid;
+	u16 fid;
 #define VFT_FID			GENMASK(11, 0)
-	__le16 cfg;
+	u16 cfg;
 #define VFT_MLO			GENMASK(2, 0)
 #define VFT_MFO			GENMASK(4, 3)
 #define VFT_IPMFE		BIT(6)
@@ -212,9 +217,9 @@ struct vft_cfge_data {
 #define VFT_SFDA		BIT(10)
 #define VFT_OSFDA		BIT(11)
 #define VFT_FDBAFSS		BIT(12)
-	__le32 eta_port_bitmap;
+	u32 eta_port_bitmap;
 #define VFT_ETA_PORT_BITMAP	GENMASK(23, 0)
-	__le32 et_eid;
+	u32 et_eid;
 };
 
 struct ett_cfge_data {
@@ -300,10 +305,10 @@ int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
 int ntmp_fdbt_update_activity_element(struct ntmp_user *user);
 int ntmp_fdbt_delete_ageing_entries(struct ntmp_user *user, u8 act_cnt);
 int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port);
-int ntmp_vft_add_entry(struct ntmp_user *user, u16 vid,
-		       const struct vft_cfge_data *cfge);
-int ntmp_vft_update_entry(struct ntmp_user *user, u16 vid,
-			  const struct vft_cfge_data *cfge);
+int ntmp_vft_add_entry(struct ntmp_user *user,
+		       struct vft_entry_data *entry);
+int ntmp_vft_update_entry(struct ntmp_user *user,
+			  struct vft_entry_data *entry);
 int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid);
 int ntmp_ett_add_entry(struct ntmp_user *user, u32 entry_id,
 		       const struct ett_cfge_data *cfge);
-- 
2.34.1


