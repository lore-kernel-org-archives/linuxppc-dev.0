Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C2A606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=O3vqaCNT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjLj6Q6Cz2yQl;
	Fri, 04 Dec 2026 18:10:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796368221;
	cv=pass; b=OFRo0TYFI56bhJi018OSXXgd4neCxc0v9Y1xc+hU5TFCFWcNFcNJxP1snFSRujr0OCPAGejQsI8Y3+/uHiqs99tcp7FeJ8xQdIBcwao2p5z/kz1A4uGej/GBPoO6j0eRGC/4+a4z8a58BecrJuNkuh4fyFdW6aAR6Hq3u2CSdmGQ+aaswYunHFfPQ9WW3jYgsvLOLV1/WhsPM2hQWEl8AbGSvnShsjDONb6wOJ0eEaZHuVmC1EuN38dh0SkTLrQj+9fPzER0An1k6XN+2R/DgqA+Cj6/sxbLxfbd5stA0mXVQqdhdk83k1bl3LBiYJVuZS3Pr5CSnHY6OY3SFXZ4PQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796368221; c=relaxed/relaxed;
	bh=VzYQzVYHvwCtoBB6bGOsq8bnzNSVabaKZMqP55px2Z0=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Y1fC0DuaO48HwwV8ZOPDjdnkNtRmpVxxn5XTdTLMFtH1Us6/DM3wz4K7DDI7qdiWk2g24mjIzXbGXBGvZFL2Ej54Cj6e9fHstOBULpS84HJQ66mJhvKCf6TDqu40faccteVnIcl5CMceO8rxHJLKOy/quZMz7zbfSt2TUMaGjlZOkTttA5i1AczeKN5zx1WZXlhF41FYXHY5yooQH1Mc5tuw1F9d2VfZmxfrPd06gyVt4qhdvBTUQBMhNQnNR+k3a+PPGMby/REis92tzxOCOsFQCCsRnHNU/3/UqDjRyAq0Lv3H7GGKZKKQM713+JgqUoyhiH7222kqnHgDkT0ImA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=O3vqaCNT; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=O3vqaCNT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjLj1hd3z2yQJ
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:10:21 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ww11gI5jehgf/yTQ4eCEaq8S0NOJz48BNhBM6Q/myyGXwKxwQUpXWQVc5jF8oiZK4KSNSDu6WfVacZRheXUEXZIf9k0l8cXp16XaRNdSDzga4Hy12IL+r10JMsPP02+4FJsrsoS3a/MCyUuNsvWVgozr5FXoj4/duZmQUdayPvlA2sV1UmkGbnMvLqz8P4FM451ihypAXpSk7weI2NGQ2BlWB2cU2xYNsn4yfXS6H1mBMyUjfN1EKB1mM2OzXykeie77/kxzYhyTfKGNZZS1Hr+LPdGS2l9jHM1DybYqAAM3V8adxeqrfIoSZtoYYQXzzDVexaHOj6cHmN6TySOq8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VzYQzVYHvwCtoBB6bGOsq8bnzNSVabaKZMqP55px2Z0=;
 b=Mx1poEEAuLaCJ6AL2uJe045GvCvI4h0SevtR2wGBo4hGEslxNxkLYRzK+6cOLhMFK4GZBnQ2HAxNSuB6yPI1U0SgKQmyqLCmSP4F4Za+9IQNsZIkA1fyrxTCKySYxHVfpjDoHuw9+zeVqYejrWEQdPgOF3/y/jjS5q0tedAsLRSRtvGOEjer9B+hbPPC756Ik5eJ/3W60FlXmNB/8xWBepjR7ZtZYnBS9ywElAZmf7mR4q7Q+eSVY1EKtTzVo0wg5IqKT0tR5mexfmvIMPcz9USS1VB6mJ5spkSfrXa+yEb99qgjLrPZEPloW/6p5SSZmMnjRnD6PV+z2090q9Ttew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VzYQzVYHvwCtoBB6bGOsq8bnzNSVabaKZMqP55px2Z0=;
 b=O3vqaCNTva6pWxiTjJSwmAp4uRf/jXxQtzckkaDyOd0YV+o9+DFBLFHKlRFz2VnQNyhzx3LG1P09hU2hEfWS88xBX32ObObZkj7TTVUQ/5VTQWoeM1mUzw8f2GDk7HX0ffP3qgvvdfHaMVylAiI5OZ21cUkViyHDALAF8Sn3oFWYy1svV6hHLRRHPhOC1a7WE66Kq9N5N4SlxbTBtdguI/XzPZ5l903X6luSOCbnKiO/rYEoZJjk2vXVqGFTC0Xv2KBs+W0tFw1zTdiiHPh1FQ4DAQ26trA32PYQyNN/aAffLlf7E76G6o2n5si/03xo+/JVHnHsFMHRu6StkZGQAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DU4PR04MB10551.eurprd04.prod.outlook.com (2603:10a6:10:588::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 07:10:04 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 07:10:04 +0000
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
	richardcochran@gmail.com
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next 10/14] net: enetc: add kernel-doc for ntmp_delete_entry_by_id()
Date: Fri,  4 Dec 2026 15:14:06 +0800
Message-Id: <20261204071410.692071-11-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204071410.692071-1-wei.fang@oss.nxp.com>
References: <20261204071410.692071-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0011.apcprd03.prod.outlook.com
 (2603:1096:4:297::6) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DU4PR04MB10551:EE_
X-MS-Office365-Filtering-Correlation-Id: ee5817ab-c654-4612-4f35-08df51d59ecf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|366016|23010399003|1800799024|11063799006|261009223027099003|921020|18002099003|22082099003|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	lYmwNPVEQYpN1Fv2RtEUaj33X0+4ur2/4xHHCyKpkZ4nqWyjHmeOYfTzU1mlviWhHij1+dM3d526USPk1Z1p/3t5bCXwQTTx3uiC6dYcCfmKXJ/3ytRgu1XYaBwLpT6LAXnW2mvMd7aOZlTjDjpbWgZT9eURTTBZkjSdhppZSua38norcxkaFYLlnV0zR+G6c4H+uGE1eixNiD8dofirkORhyunu9FDG64gBnaKrZICb6kA7lnvsza7ZgczTkMIRDkhWV/7KIllHY+OQBkoUNrR9nlvYCQaQpGPQitAQrRJyGREfeC1IZvCBfg0qojNPV/lava2c93Sg9vpNtkp+dVb4MlRYpZj6F47lDdJ2Plvb/L9fpjMz3MFOtmJlVrQTx2a2WgX4J44XapVAcyzcRY5Fm4Cb3XzsWLht6EMxrgR+CfSm5vnLQry/n6tRyOoaydLzIGBRkpVI66EMNzm66+f0jEO/2yMx5v6MS7EOeX3NQTuTo06gUFvrRzVVDl1lDn6d2qVcPWeUmWdf485xIcFHU6s60d922HhOb8gT8bDgwNEGAbRo31zEGXl5nxAUHsqPYU9deQrEf0t9Wfm7MluREszHj12oPQS1qSlPc1Fual7U3g4g9l04zitR2pDSFG7MAY/56zn/qPU+ZacMu9IApjlJxZ7qSdOoI7/zLTM3KsMWYQuZfEjysmy0/Y43o93XHk694Hj8nTFFNi7sWA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR04MB7216.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(921020)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?n+1PhTekaiSXHOSw0zRROI7PsN2nM5t7lJ+Xbn7S/Nq/9pJxC491qcEnIi3g?=
 =?us-ascii?Q?z0XNYRSTwf6yj3TIBSRfmaSHr4aTAXh9deEDmSTmKFAw+rUs2bMavfA0tae/?=
 =?us-ascii?Q?jmeByxQN/i3uKGgVrr6IXnldSh7rH9LvqQ+MNNLeaBdBlVp9w8JbArP75VOF?=
 =?us-ascii?Q?IadGRHhpZtlMTpWVRCC42rwYgez+uwTv96bBy3ceUvzhgoR8/JI8MIKwi1t9?=
 =?us-ascii?Q?7wUyEg8RMGq8u0lRQUjx81W1Vh9HHYQ/j6Js9+aD0MvxynJW7s+FTSFAZ8I4?=
 =?us-ascii?Q?MEYs2uZnr8RzBYYVLSdGQb1rjDPH02iuj76V5NbQ8vEggEB7rt4ai5V1LHmh?=
 =?us-ascii?Q?o4ZMnPLsX7qkR3sih9jrkaXcYLUknhKLL+0VBwovuPA4oiI/dtTI4Z42/3+n?=
 =?us-ascii?Q?8EQL+Zv7eS8/AEGet3VnI7QH8dn9eGDzfh2fLCVK0e9B+hs0gDemVmjoP9Jk?=
 =?us-ascii?Q?IprDTpr0VnwaM1OzKt91YFyULY3zBhLXe29VGXS2Hj2DCzlHDAthY7RSLYBf?=
 =?us-ascii?Q?NTJ6JzeK1cgHg9sJ9yY2JcJAib+818Fm19WO0fu2TbMDru8ArR1/Iw6SzOtK?=
 =?us-ascii?Q?IDCteQh1AIUrdWbsbkLFZf57gSmfk8VrWLLJ23jAfsxGsrOjFszc3vzJhS8H?=
 =?us-ascii?Q?zoXLIRuCTDqHNf7m7fbUGVffy/o7iPWNYbmF5lhaGq9V657oRtelHmKqKDuI?=
 =?us-ascii?Q?8n3d1cuHffmID0LaJiBSMe79WSe8yCeBr+89jcPFbjMMR0lv6VQSfzECVkKs?=
 =?us-ascii?Q?o9rsv7zKLald++usYlMPr3qE0RfvkH3dye+sMzUCcXE09q4k996w0vH+f9lt?=
 =?us-ascii?Q?1/zMiJihF1DRaqDsmbs2Kq2oyf4STCpMS2Zr7yM/7NmCelGH7HcUVbVEHllQ?=
 =?us-ascii?Q?/dd38CEflwV+63bo+b8MTrSm6AWvgBequcsVY9SfHuUzj39T7wvuO6pmA75O?=
 =?us-ascii?Q?7WeLVySv4At+vBUCPGjYQOw9XsjjIjm5JSvGpGuRp6SSlwpJBQaOY2WtHRF+?=
 =?us-ascii?Q?9gd7yYR5Knrp6/2Nu08415WlONnTUGKfOzIw3t5/V5vEuN6qI7TwzOkXnlJc?=
 =?us-ascii?Q?Wfjm/jyoHB6VtUnAtwmb51WMZ2ONw9UNnZYETrOkkj2YV6iyoY+j7Yendyq0?=
 =?us-ascii?Q?kNOYc7fDshoeAGp7UicDpr9XayLGmTqUBMHqqv2vD7c1z50EUYWL79VwE85g?=
 =?us-ascii?Q?NuHzYAoYwckHfZxuwRP6o4FkGohIkSvqsn8UjL4Ks98ODrGQpgm7eC1SnDty?=
 =?us-ascii?Q?jtQGTUJA0wabATucnI9MVi0qCPTY8dsKXzHpH8wPN9qnKeyz9RYF1cIiAL4k?=
 =?us-ascii?Q?Q7EmuMWLSAY4dAeV7Ogq/kLM2piU1eALDFMNmqsZSxPk1l+TAB6O5ggsmDrO?=
 =?us-ascii?Q?lLHewDUJc+U7PdsnLVlQDOeTpJCh/TWJrdKJuYbYn9ERCarj5mMGIXvjG3NF?=
 =?us-ascii?Q?iZGenE/2gT6eau5N2w5B9dSggyVvev3fVS90dBz4AO8TdWK90ykwFpouybLf?=
 =?us-ascii?Q?B/gyLZwsMalD33SPpQeHqXrk6uuBU5Dy7iqcz2AkBWRWqHGqqp+eGecJDD5t?=
 =?us-ascii?Q?d1HGZYVaYhaFBBONN8En5wGwcSd2iPhklYLWlKE1x0GtyDPSeD+0AZul3Wo8?=
 =?us-ascii?Q?UoNdDh9PmRKxIFWcYvMMVc+9EAhMr3psCV8Km/+25ECKLWv0ddUZqPJUy0j9?=
 =?us-ascii?Q?MIkZpxMtuKyrrZQ/xrFwwrwtT3WQ8HwmR2K/mXUPQWs9t9hDdSqkQhFID7yy?=
 =?us-ascii?Q?9iBgX3/QNOK6OJWtrzl2ud0jZsiDFaMMWf1NwxV8r93J22DGVHQ9?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee5817ab-c654-4612-4f35-08df51d59ecf
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:10:04.5504
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xshoP6zaqvhN5fzaPh6NbHjp1e0He3ap0ltmZKWgA+iYm0yyN6EupGfW3WgnUgq9Ms53dAFweRH+F2dYP+3G1QbEETjiFbztfOIJtHVjRidST4NhbI3krcNpuL6pDrIM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10551
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

The other generic by-ID helpers already have kernel-doc, while
ntmp_delete_entry_by_id() does not. Add its kernel-doc to keep the
documentation of these helpers consistent.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 40085fd2fe61d..837bb37a349fe 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -710,6 +710,16 @@ static int ntmp_add_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
+/**
+ * ntmp_delete_entry_by_id - delete an entry of a table by its entry ID
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry_id: the entry ID to delete
+ * @req_len: length of the request data buffer
+ * @resp_len: length of the response data buffer
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
-- 
2.34.1


