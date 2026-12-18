Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4438606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 10:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KlfNZop9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrP9K49btz3bbY;
	Fri, 18 Dec 2026 21:32:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20a::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797589941;
	cv=pass; b=YCTokhS8y6NFOGmMffZbCai3WNzlMqgpVeowzG+mPrYPwEbfbln/UCIqhjxJFJPDMM6D+HxaZ001VU2OahoN6KgKYevYKkIy52BZEf3NYlRUpLf82LAni/TPoqf9rVGWZOQftOZOgEO3yZ/MQHrj5Zfzj9qTVpgmuuvfGJWK98O/I7UdP4epzPpujEjqdrsUjyyCI3UYIH+j48BSw6gg8P+LWIy5dOSCWzThrSTd8MOBpGPh0ODSp5DxcA7+lOcIpzzJOnFiocfEGiKgy+RB9H38qT5QoILVSFk48frHkbpKfHpsQ1ltQjbwYpORUEiRPkeZer8M153HIkqIf8h+Xg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797589941; c=relaxed/relaxed;
	bh=3a7m/jiMeEiLjAa/J0BUrF1bo+8guM/IBiUdbNMLVyA=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=NMSk1KUYEXq+s0ESUI7edFdSCCxDmFibEWSo0X3Sz+WR+Yht876G3BxQOu/YyWkA+7s/oKo4F3KhSLBWgvWNs44MdaQA+fQcYmBu7NgzX11xkgFCO/YbWL5cUNGKarKuOyNvsS3EoTMd4+zogQtI8838xqNb2aCRBRJ6wJDYQ1EKVJK48Fhh9th+TBSwdVkhm8/ouzIrwyx6VlFYWtk35omZ17s3gbyv8KhwGyuVCXaW42Osr0mIgiCl81wi514sRyonZxHXjGND8BRhycuHTJlPlbTIS+q/ip3+O6EefQKsMfCUrEAE2isuM3cKhd/KVGTAJDUantc/bXLZ89syGQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KlfNZop9; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KlfNZop9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20a::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrP9J3JR7z3bWX
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 21:32:20 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QWDJt4fyiBtGUGkScmtjhIS9AL5uzbyvfTX5fT9R6P2c9JCIOsHVVMpLB5LCurjKVnIjlfBwu3alKFXTcp9BaCKCkTmMJBhm1gpHd77TrBUDoXAAbv1LbeOPTJGTjoX+a4NOsWwBFA2k+kw6VLsYhSsIbgX955KYfac93/xEQgSRI6JH0uaSndgyH/lnbcraqGaeM2yTawuEjdFaaU2MV9C6Crkkwgp72INyvC5zcQh4XOYGnZftYGcGhvGRfmM6GJ4rbQEbob2/RuPrUumtKo12o4c6pJMHSESEAt7rgrVR9qP97fi9KErAHfayr5HzI2jiyn6xEWzj7aTUSza9QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3a7m/jiMeEiLjAa/J0BUrF1bo+8guM/IBiUdbNMLVyA=;
 b=kCzhPGIvU6x+ntOb0gW5/r+/3iqC2x1R9lXK+vSmc4IHq/S1GH8XQJ8bBBkJLT9vGYpSu1xeB7X1FVP5kZg5HcqhhrUsfMm44Bto9IU/nayOV3pQbfA/NWddEUk29RBGPIPkeL5ASHtqMATyh7Lj1ykHSRJlKSvlGpf3wQBQDRsUyjgDLYm5FkJ82DT0OIe2PqlntcToFgF1OlPuoU9GYZy7IY/UdwbbG43HAvKEWLLzfXuHxWTQvh/myNsXy+AMyoSdtFNVYklwxojIA36KzuWXswmh8GmFJBCxHt/etyLfQNhgvfRPyoZrGUDZ9eaSofkR7m1p9GY1uYB+ya2Maw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3a7m/jiMeEiLjAa/J0BUrF1bo+8guM/IBiUdbNMLVyA=;
 b=KlfNZop9Kc89z72AG3u/fjmwtDz0dNiU3bAE3saY1kkmhun5eKg8lh7AYpDx4bZ8HX00NeuW3rJ2X2ZN1J883JPEb0sz1seZlaxb2AkEIvuvvnHld0rxTQfRX8K0f3U6BJHwmhWdoYAxlrR51rW1bvvgsjEmgZRiDWvcljA1yRJsi4zOsp+NkwggkPD0IYpZ7cYEaiWkK672CfGKkz24Z12wJBpyZaX6Qsyh6+Dz+dbdJTaiRvYR4hCa6Cvh9Jg7tdv/Unqv1YIZU+HX8cDBLXvHW0E8iJddxeyCPd6SakjDcHALpLsGqpmF93hhu+oBk0TLlJYAHC0ipSWiyFHeBQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by VE1PR04MB7341.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 10:32:04 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 10:32:02 +0000
From: shengjiu.wang@oss.nxp.com
To: Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH] ASoC: fsl-asoc-card: Exclude S20_3LE for S/PDIF
Date: Fri, 18 Dec 2026 18:32:15 +0800
Message-Id: <20261218103217.3394647-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI6PR03CA0008.apcprd03.prod.outlook.com
 (2603:1096:4:285::17) To PAXPR04MB9351.eurprd04.prod.outlook.com
 (2603:10a6:102:2b6::17)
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|VE1PR04MB7341:EE_
X-MS-PublicTrafficType: Email
client-request-id: 19ef4c9a-a97f-4bd7-84f6-830499a1d5d8
request-id: 97afbf43-cb14-4a27-e9f4-08df5cf22754
X-MS-Office365-Filtering-Correlation-Id: 97afbf43-cb14-4a27-e9f4-08df5cf22754
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|366016|19092799006|376014|1800799024|18002099003|921020|10067099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261026121527099003|261022075727099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	0Q80K1ZY8dkpO4XsieegHbL/j69+NjjDJB+FDOFSFPMoqYjX9ESgoZaOA/swL8gaL5wTdA/yet1PBpL+uDUTSgY63k8xOOMeqgmhs8VGM+SdpzG54HoTeT+ybQg1yxZDXwn0Kh1KAWr8Be0tI5qa/dMhMnMy4mypZn6Mkf9YYBw8RwZqrjFy5DfY2mnNmb1+/gXkI8laI5uut3uGn8ZyWKlP/lQz5IK8/Lf3GAt0BLskji6zfrZnfA/GwSgy8VIOC/6EyqI7vbcHZ5tlFFPuM1/oNwHHavicC6WlhtMHGkBBtdhCAjLRmg1pwpCKB/0GK/huGC5eYVeEiqyD9BbKf3peARzpg7eg3D0sfQE5fB7hE9hi8RZhZh1xT3Vd10LefR2rSirZXFWUVSM93hTr0n5JVgeG6ph77SBOR33+yAif0ul13lvI7JY3VJx8r+wMuqZuRoYqzeQztKFa/DxRV1VnL1gzd+IHEt9CdhVi7vUwd6uB89NV4b0wlS5A+tQ6H6cuiZBmsrciv/8iQYy3z+M3DLxfgO5DFEJ7BH3BcT59D+eshNfuxcfT6e4PP6eJK+1kpxnlnkBWV7bqk1LG2Q8Zd7dlKEOl1avyOLkmx4X7N3gXzzjrCGTmqgHfSKJJl20LkgIFh8GjPgppONlOYT21RNPfz7nHOuqEfFzU+lcUjq2lZFZMp3qPAsnn2+hxTzW3CTrE4y/38TaSvRpGyg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(366016)(19092799006)(376014)(1800799024)(18002099003)(921020)(10067099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261022075727099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dE2mjtqtexErElxg3qgROAYWbYi8oKqq64B2HNPpa4gztRAM6kZTkb3jEAgq?=
 =?us-ascii?Q?3M/zTArt33ISNTjX9HnT1tN5Qgv0NDInpyURMFSDMtXu10sij/z6Z+8gfpbm?=
 =?us-ascii?Q?A1DW4R9/MesNPQC+Zl8BvizplMwfk2y4MOWYyN6UVNgsTdp6b0pUjXWKMGSS?=
 =?us-ascii?Q?ZOZWyIbTxTQ0zVoYeN/lPXW6PtORI3UpDiHaHBnJBhYRuQJyzj6szLN8qwrR?=
 =?us-ascii?Q?0K493Cqp1x6r25vK4DqfEoYFQN0J1ij34QyDXGyYcT37l4OL+QxRsBssN8ja?=
 =?us-ascii?Q?gnyy6ocEGZl4Bvq6wDzmxurFDgn1Ef7CUHGEQ+Y0V3MfWEYvtKFph0jUORDV?=
 =?us-ascii?Q?sDSuXPApP1R+2YKRyroRBpvOZHWSP88km9US9lNxaTNsoQGvHjxVq3V0r7ax?=
 =?us-ascii?Q?WAhTt6VU4AgwYyLIaVF8NU2RAjdmyb/jn0V7D9vLov5iOWL2gsnMXoKAOQbH?=
 =?us-ascii?Q?p5XrFm5wrS1juOULXbu6KFADqtbw6ln8b3FgZOPMZQQ/29AnWF6kTkjfncu9?=
 =?us-ascii?Q?Yx5ONwoQsEfJtmvl5ybeMYSwDHVMioHsUP5zIGuydfDS8O61pyvPvSdzW6ua?=
 =?us-ascii?Q?NlujrJyh3+unIBcslrByYtfR1AR957uYOYx/3u+04AFH6VjF2VsO9y4oQjPV?=
 =?us-ascii?Q?E2+1/Vp3hVxEiKJur2UgsUw+IuQThYduLotgS7EVpuj92FpmK4c71/dY6jOC?=
 =?us-ascii?Q?Wm9kqUXfgO2DA1H/yld18g7673j/aKkmrWDP87yabIVVxYto6JKLLPvTAQW2?=
 =?us-ascii?Q?IeQmaldve58KEgnlbPDF7++k+aEU7/maOtDo16jYPsaVpqSzmqLelKlPL4bY?=
 =?us-ascii?Q?Gl2mC7/Hd2esJi03ZmTx/UAwVLc8UvkvEUXhuRhbjFu5edpHBmHbIRFBziip?=
 =?us-ascii?Q?W4G3Cz4PZIM4DhU4JlPoWG+iqFwGxv9R5tKZ6j1aUkidV9FJr+mVrvk2Z64d?=
 =?us-ascii?Q?FSBuNQS8WOPmwmdw5oCsY03cUBKOV//LMUps8vm8HCTUg+zcn+Vx/OX9SObF?=
 =?us-ascii?Q?eoptt0YLHEZLPZf+bnAeQ4Z6c6T9fufx17qMXvbkq2Zc7LUM6s55Exw5TA3K?=
 =?us-ascii?Q?fJKzwzfJmWX6+CfXu2CuwvYRKbakPOFuyz4GgsHD3VNxm0rEBaS7k0wwV30U?=
 =?us-ascii?Q?y+BDdy/GmUfFlu8L/tRQc91+P65aBFrwm9z2nYl36vhXKJmpKzGKignAORFM?=
 =?us-ascii?Q?bVaiSYPDr34F3Fln0+qrppR6l0bQd4zPKT5KvtqfB7EOkH0ehjBDQ0xak3/P?=
 =?us-ascii?Q?vhKzy6p6CWeNtpb+8qRvm/3vOlOrCeRh+ZEm7gIqeY5eeIcKPYVdDaPagjuu?=
 =?us-ascii?Q?3OAWmwEAWArHlFY5Y6LqmUoDG9wf92fg/s0onaYH8LXdoiOMheRsT3O2u0Pc?=
 =?us-ascii?Q?QvDf7p432cuZQ+wU32EIVJfO2P+7PRVDTYlDEYUkgp49x+2V6NQItSPrVjlG?=
 =?us-ascii?Q?JdQB5o1jNpOChF6KHSRizdVZXxpZeqzLS/3OtTww/S1qaodPqvJaFtpfgqPR?=
 =?us-ascii?Q?GnBvI4GuqyuBWQSlQBoqL6okG+5GRMycj1nlz3cJ4/g82Kc86lsyHXX6WuxY?=
 =?us-ascii?Q?qUNPnPFr15r+j19tgBGCrnqp4IFM+kVOAVOm7U72e0H6AsbQaTKfH4ETZ1n4?=
 =?us-ascii?Q?LLq/9yycUr1UES+XDnJOWnVK2r8NOkc1kaPxtasy9w2moo7TptHp077w3mZr?=
 =?us-ascii?Q?2GsoZhr6i6kqX8zVXo956SFaMF9yBIeOHwxvc7ciEiyiPS61X9n2xiV8iIjz?=
 =?us-ascii?Q?SNShmtJ/Xw65CQ7yifuAS04XLTP9RrdSs86Xw/mZos5VeD+lk3i4?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97afbf43-cb14-4a27-e9f4-08df5cf22754
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:32:02.4455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rmzdl58tdwoXHTQqVdfn0aHphS7n/4sTVIB6bzIU02u3T/FRQORHRuiMvTbeq0gjERin+kTCHDsBXAZP6hfNlJSj4OcLM6iYtQsz0pr3jTE/4iUCCEuJ4hG+vJ5ZQ3XW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR04MB7341
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shengjiu Wang <shengjiu.wang@nxp.com>

SDMA advertises three-byte transfers because scripts such as
mcu_2_app and mcu_2_shp support them. The mcu_2_spdif transmit
script rejects the three-byte descriptor command used for S20_3LE,
so playback can underrun and trigger cyclic DMA channel restarts.

Exclude S20_3LE during PCM format negotiation for S/PDIF cards.
This does not affect eDMA-backed S/PDIF, whose CPU DAI already
limits playback to S24_LE. The eDMA driver does not advertise
three-byte transfer widths.

Fixes: fa7d8ea56c58 ("ASoC: fsl-asoc-card: exclude S20_3LE format for WM8960/WM8962 + SAI")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/fsl/fsl-asoc-card.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/fsl/fsl-asoc-card.c b/sound/soc/fsl/fsl-asoc-card.c
index e0153dbc0b17..93f8f7c49688 100644
--- a/sound/soc/fsl/fsl-asoc-card.c
+++ b/sound/soc/fsl/fsl-asoc-card.c
@@ -598,6 +598,8 @@ static int fsl_asoc_card_spdif_init(struct device_node *codec_np[],
 		return -EINVAL;
 	}
 
+	priv->exclude_format = priv->pdata->exclude_format;
+
 	priv->dai_link[0].playback_only = true;
 	priv->dai_link[0].capture_only = true;
 
@@ -853,6 +855,7 @@ static const struct fsl_asoc_card_pdata fsl_asoc_wm8904_pdata = {
 static const struct fsl_asoc_card_pdata fsl_asoc_spdif_pdata = {
 	.codec_dai_name = "spdif",
 	.dai_fmt        = DAI_FMT_BASE,
+	.exclude_format = SNDRV_PCM_FMTBIT_S20_3LE,
 	.probe_init     = fsl_asoc_card_spdif_init,
 };
 
-- 
2.34.1


