Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6770D606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 02:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DhG/j6uo
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlGMW12XDz30Lw;
	Thu, 10 Dec 2026 13:08:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796868503;
	cv=pass; b=ZL2PpfX3IyUO29jkyNBOt7ZPGwN39X65w4d3nNGlWemKJ/98wugIA9/ekSpO42tlhUXb2ponacsRb47HUjzg75w256lSIKl5I03BzhRxcQWaEMc0At0OV2GVSWWTd4k9lrdfiZPC/h6PPOrSAPkMCZq9GADbZjvdaj0XlplWpGCkNarlQHjFo0dUbS5dZW+FTuMBXHCsU3n6fY9hvpwQDckbMp6FscYkzg8d3KJfCtEqKQolgoiT8xeBODnYvYSkHCgPY3T3RwSaDDQkgeUAcGXg5skE7W+2YEr7HTh8br33GW8uwUCVEpPruc6NF6U5rASYLO6tvDuNR/F/rkdz4w==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796868503; c=relaxed/relaxed;
	bh=mS8ESZjuoHeDytGlsyFcs5QT1sSxVfW2oeiO6d2cgoA=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=h6liP7QluUBgtA4nqN+7Nw2YfsGV7Wr3dYPOfBwuuuNDLNp2J1sTcooybHhYKk2pGBkocv/GLu7NWvWRpbj6tJ3X70yxUNsIwiJraT4X4BlWet5ghHMVANaqssbghpvrMsYyMEkaUWDK8P4TiY1ygm9vmX3n/sccMnkWcq+3fioFNlrnfR2tP7XQrOV8TGORkhBrCV79bskCpwOMVt8qZqQyZTemZpvulfhZbjisXI47qCYPvSegRfORigJ1TshO1qIbQd1d9+07VBe1PQEFRjC1UMW5ZiqtQ61rkbO+ipo1134hQuBV4rt0UbXa+ADnhuMUdRx4hzX1mQWFJgDxjg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DhG/j6uo; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::3; helo=as8pr04cu009.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DhG/j6uo;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::3; helo=as8pr04cu009.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlGMV32PMz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 13:08:21 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AMMVB55Cy79jSiMxa7//VglfiE+jfygeGAESfjxt8ttiswKiUv059fG0Z9lTf/IiIEktI9DYsNC/BIgknyikYB25PX/MRm1fSi0HdU6YfVt1nif0AsivtnTAHlw7Itt4paK+I3jiB44VfXAZeNcJteOxIr8ycvWSAjWQ7Ly+qnmLZkKj6fVhzAnOD7QqpE96DZAM6QtYprvsn9FVDEp5Y98TamZRuoJ0qoHj1szz1W3xJFlvvKb8P7YP7iTu0unmvSh/KALnXJlBhY6F1kfnM5+a/IsiIo7Jp6uxpwLIPGuLdHO0TECRPpzzj+JYS3uyMEdY3f05bmF4rXDhbQf8vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mS8ESZjuoHeDytGlsyFcs5QT1sSxVfW2oeiO6d2cgoA=;
 b=vO8qPLi8im7k3Xlq4L7o+mmCSmPiv8ykICLWiEl49OSob6EGqLV35qpbCbZc1AAWP9jOLV7Ct7ZsGWkErxZnnmT8LUIK4RdHoisrSgrw1aoOWqUdBzjXaLOMbV4WUVZpOyxWcs+wbzeAAXpKIKd4LV+Q85BhKbm7QygGgd2C+Xj1TB2gs51AgsKcj8hZcA4bIfeTWe+rG2LwJJ4cShFQr5ML/ivJb7gxzLh2k/CJ030hQXkoqStR5ntqSO0ZCxZ4uhiQ/4blBTMeriXpn5eYEZrLMvxyCuJlQgE1T2Oz8dJt7rB2aGluwYuo9hjKeT2BZsGA3d2QYWuvT3bGhWKYhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mS8ESZjuoHeDytGlsyFcs5QT1sSxVfW2oeiO6d2cgoA=;
 b=DhG/j6uojUtCGssphkIkkkOIgB2qQrgIzXinzT9AXImkF0dg4/uek98ngUs08gSjQz6Ne3vr/VRoTKrPcH44zpBjcYdXXtk4RlpUh/qYsxoC0skcMRfat1Yq5ZHS8bRfz0u+Mdri8xg38roGXwADVkYPLjc8BAwwJjRSGsDm5AVjV0XDbLjInkaPkjmzJVZAltICjmtFwDPaa0SBni4zcElQXnwRNJNItytJsukzVJ4HUfEpjFnLPaAUBBKd7Iz9poLOqeeO7uWwiSAxgGOD1iSUMp3LlqT6dBI1Tq9JrLPuxR6kBTNmpEjIT92kP2TaXV/h2ib6hB1y6WHvzTLVSw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by AM9PR04MB8505.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 02:08:06 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 02:08:06 +0000
From: shengjiu.wang@oss.nxp.com
To: shengjiu.wang@gmail.com,
	Xiubo.Lee@gmail.com,
	festevam@gmail.com,
	nicoleotsuka@gmail.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH] ASoC: fsl_sai: Enter cache-only mode before disabling clocks
Date: Thu, 10 Dec 2026 10:09:57 +0800
Message-Id: <20261210020957.2465166-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0230.apcprd06.prod.outlook.com
 (2603:1096:4:c8::21) To PAXPR04MB9351.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|AM9PR04MB8505:EE_
X-MS-PublicTrafficType: Email
client-request-id: 458dd869-564a-4b90-9bd3-363a257fbf1c
request-id: f8a8ec65-a633-418a-8c27-08df56626df4
X-MS-Office365-Filtering-Correlation-Id: f8a8ec65-a633-418a-8c27-08df56626df4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|376014|7416014|23010399003|1800799024|11063799006|261009221227099003|261009223027099003|921020|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	oWlDZ24r5LS7Fvsk3ZNYGQxSu/JOOPjby1R26zeJ++vTT9RB8XdoM8IeimsLPQS/Le9uiYArChF68aYA8BHgeWg33fvBwiY5l6DFY5G4fch5OxE/2/REpDvubbVBt5XWK7ZrSv5JfXMib48a3pkcwDSf0vPsQ4rlMd7bc80zWAhaVgko7QlY4cIVSrckzumS0xklcmRB3OAiHhDVdmfZM5d4en+fXksM4WetV+9UNrQwHz2+laqev3nkyFql5nVW5yCFi2TyYtH2eAgRsoKy56lnR4SfWRUngDqHUYRV4EQVtS+NTCCLxJf8WyvZy6FSSVCZWp3Dcp3BR7hIen+nL/U+djiFcNAfpUHK7ClVWUkpr4Nxm8OG0856bl6nQ6FumXfhcvCmPpUTIqYvPb+pYBywEqVnqwmWgp660Vp8iP+uKW7LwdWcPwKz74yNblA3fWT0s+jLBi4gGFIdL0mxw2Pk34VsBAAe6DBrLc2DTomeY/J2NoUCbgy3Jp2knWPMyPMUuZBI8HkmxGDSg7wR/V4TB2M5rBNAmF/nwcSF/Wc5SZWJEyxkjp1nI+SkBZj+MEGqFkbMA1zdSdXDyQRByr9lRPNTLs3Zjq4BgVROTpRID19lylQY8uBE9kz8eBq4fdObIdRW0ZCI/lBtCFiAeGW41MaJnUnmmdWHqIJnhNXxk3CTIhH7QcJ3E6srUJbAB0YutvGTmO/MmLNdlHJN4w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(376014)(7416014)(23010399003)(1800799024)(11063799006)(261009221227099003)(261009223027099003)(921020)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xYvnJNS3Y134NhKenE8Os+hqDM74JiaRn2r+VfyqfCisZ8htLFVeswNSmjcZ?=
 =?us-ascii?Q?Ju0XCIqQJ9cw+HNonWaNlIm4AAHLCdele8KSI3hb2bWZn3FL2o7Tfz41hW1x?=
 =?us-ascii?Q?eqtVL8lTvzQu5idiyi/BNXAUNAMaE83vqTjXISNVr7A29rKEMJg6tZeZDu+A?=
 =?us-ascii?Q?1y9lGKmGpyC0fkuXcLIkqSZUiW+6uxuuytKq2OyQh/Dv/MwME5oC84BpYdMp?=
 =?us-ascii?Q?+acWSZ6NB7xZK7e3hF4dhXCbKMT5Eho8l4P4VxoVgY+2ZvmUt9Riw2DNUYhy?=
 =?us-ascii?Q?OZESsp356SWfwJ4SIAGDIeVjW3s6Ihi6sfd1L2FApSKVoY0ySIU132rpJJwh?=
 =?us-ascii?Q?IEJrgavn+/4KpLwcaiAtJnKVPegx/OB895GYD+Iyk+5lh63GFO5JAGIxVids?=
 =?us-ascii?Q?tD04J582D790G0wGe3gdj7aj40EvIisCYVRFY1dCA+91er8GUll27FYwEdcq?=
 =?us-ascii?Q?pX92KNMHH7t5FkKqxdcqlACqCII/XyOA+QfnWrAtmkmgAHwwVf0x0Zk0ShIM?=
 =?us-ascii?Q?akUhIAGb9Qj2XF0+9bXCvb//UTcgB2o0RwuCNhMpgE42feUcE3frUNGI34QW?=
 =?us-ascii?Q?T8RIwR0TObuybMFPFpdkicGSoZeSot5+ZJ9h+wAs91nU3GgOfLKSJ1tBZWmu?=
 =?us-ascii?Q?sh039lWKLtWdFzlTyiDPUG9Hr2iUwR9mGAp1zh6h4dXM90zigWBb8jwL3AyL?=
 =?us-ascii?Q?EazunR/EMq2Y+osqr0/Nuc2XTWuM4fSo2v3OUESjEJzlKTsmMC9ZvluY4KtD?=
 =?us-ascii?Q?1q6PY06yudelF6TKS66CLg5jXiAaLktJGQ9vfgWp5dN0T2mT7qzPVGmSw5h9?=
 =?us-ascii?Q?jW6sZm/GzW495TVdmPn+qwdttbfvKZI0AjQYIasD977MMz0gy5ZQ9EMuIONM?=
 =?us-ascii?Q?LxoHTirHCw8xJZSYUVaSoE8gzX8Hl9NfKujgdRx+Lp3j9q0hwmbrYVjrXwy/?=
 =?us-ascii?Q?KLS2zWWwWh1pI0tSjmSZq/fdNy/ZbnMkjfYo1e2TizMIFK3ctg9pun0/XcZy?=
 =?us-ascii?Q?IAj5R/Q3H3plKUafINtkruShWQAddnkRJ0JJ9nkZ4VnOrwz8ETlyqHqpMLDf?=
 =?us-ascii?Q?D+CGEWB0D+niAVZkPf9cm/pwwPrMCcEhSLRWkcSjX/1i2dh2FH6lm8qEzZk4?=
 =?us-ascii?Q?o4hODlYoQuphRzPuQ1mDsjm/Ntxo3vPWsl0zLJypBdOHlyrx0FsD0u5zsVwU?=
 =?us-ascii?Q?duBYJ9+mvXCya29OWNUGyQC8ClwaWc1LeI/DmL56o8KCIjOKfsi+pBJpfEMj?=
 =?us-ascii?Q?7xJSb7hvHajxnPm5lUJHY9Djw2uaYYVzQ5110uKYxoevxc0SD+jvHdxgiVw5?=
 =?us-ascii?Q?qqnR+3Wx4RbneLaGzmMuEecjRMDpnRTwSG2z5mn3MTG+y18Vy70tgMDRO1QQ?=
 =?us-ascii?Q?nF/mGKfsZRCo/awrUW8F9NiD9Asr1tNNhmf3PK75fdF9GbfEyL2sOShPhYbR?=
 =?us-ascii?Q?UwqfoM7vp5F/Iz8fuPh3K6Txnif9etCcwyjTKCXy3cUX/7RXnsz4RmZD5MiA?=
 =?us-ascii?Q?RYhy7rWDq50vp9uUwJOIkSCJ9wHW7DSjUhZQRqUZyynEinJAFb/kigZKLOdn?=
 =?us-ascii?Q?Y/h7g1MrZDpIonBp7AGK05+WFVA7hpkPhDueuaR2czK2nkVfwlkk0sU83NHi?=
 =?us-ascii?Q?4zxmvRkbEq5/huCyJf9yt4bt8FwzhnxXLodwGQ6U21zq7uUwgpuHUajrRyiT?=
 =?us-ascii?Q?euat4AwJ63+lLIx+ypPF2u5hPaga8DiqN/l+51JgxuMhXgGJs9/2nI2wNawR?=
 =?us-ascii?Q?shBvnOePkB9n62YSpZAsPsuZDAnOI98tPY6Pau90H6HAz8QEdvlvN7p/WdB0?=
X-MS-Exchange-AntiSpam-MessageData-1: 6RQ1T3O/AjM9WA==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8a8ec65-a633-418a-8c27-08df56626df4
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 02:08:06.3397
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ALX0iZFu7InP6TZU9w1++EY7/Xrg3XB1v3W5EqYCqA3s8OIRSTxdjpOMWrot6NH1WO8DhFQVv52gDuRo2o6Kettaoh4AvvaKdU7KhQK5f6rbVqbvPJxC128GA+dNrg8G
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8505
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shengjiu Wang <shengjiu.wang@nxp.com>

Runtime suspend disables the SAI bus clock before putting the regmap
in cache-only mode. If the interrupt handler runs in that interval,
its volatile status read can reach the hardware with the clock off.

Switch the regmap to cache-only mode before disabling the clocks. The
regmap lock serializes the transition with in-flight register accesses,
and subsequent status reads fail without touching the hardware. The
interrupt handler already checks those read errors.

Fixes: 2277e7e36b4b ("ASoC: fsl_sai: Don't use devm_regmap_init_mmio_clk")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/fsl/fsl_sai.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_sai.c b/sound/soc/fsl/fsl_sai.c
index 606ec7259608..ae4e860a0654 100644
--- a/sound/soc/fsl/fsl_sai.c
+++ b/sound/soc/fsl/fsl_sai.c
@@ -1928,6 +1928,9 @@ static int fsl_sai_runtime_suspend(struct device *dev)
 {
 	struct fsl_sai *sai = dev_get_drvdata(dev);
 
+	/* Block register access before disabling the clocks. */
+	regcache_cache_only(sai->regmap, true);
+
 	if (sai->mclk_streams & BIT(SNDRV_PCM_STREAM_CAPTURE))
 		clk_disable_unprepare(sai->mclk_clk[sai->mclk_id[0]]);
 
@@ -1939,8 +1942,6 @@ static int fsl_sai_runtime_suspend(struct device *dev)
 	if (sai->soc_data->flags & PMQOS_CPU_LATENCY)
 		cpu_latency_qos_remove_request(&sai->pm_qos_req);
 
-	regcache_cache_only(sai->regmap, true);
-
 	return 0;
 }
 
-- 
2.34.1


