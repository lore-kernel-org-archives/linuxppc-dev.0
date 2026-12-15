Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20ADC60A2603
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vrqMUREj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWYp68JGz3c2h;
	Tue, 15 Dec 2026 20:13:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::6" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326014;
	cv=pass; b=ejpYdY2L6V9cAQK4qFx0umIe9CcAfJUPf6de6chsJs8b4VSYDM/J7MCHIOsNx8mN6RO47YqQD1ZzrTFGd6KCR4VMdl1N53FUkx3NLc2gUeLltcJSo+sY42k8N6diG0kvyyAY5k/gb7x/slPu7/C7Z3n8nxftRszvb8rQpwWLURIJXQ/wGKyVINA9wlS5eAVl6+q6FL+7hLB6OB0ZZ5Mdh+iZH4wAX5C3uKg/D50qrmK9P5JBsN1Ts88jSjysqYIPSBnkleLDHoSZm6fpyFlIyipqIFMCKcGw9kY9jWcbb9SpPpiFJlHdtd3mVgHYmV4L2WHOtvpPc+fHWKs/mcfHTQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326014; c=relaxed/relaxed;
	bh=gqJvA14UmWqolk8OXr12tNdlEYUU4at1F84jA9fTEpo=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=Rs8GjHqAIWSIybLo/9y1ixgEDjQqS1nkVkC8DoVn9/xTmSiOKYErrkLkukLunJOzaW+tkJnseqmh6rla2DKO4RiqwjdkrYu4GxgubWOvPCCXHwJICmRZv620ZwmocvAetB3zPTIKJNF6RuUsePsBn7+NWxPYIXU6crW+Zk4/Ia3UpA0aPrvoNVArbIyuo/i5ThHwt5GejZocKL4G5wvvDH2hPLHHSDYgHWf70NAyL62n8HRTxFoFvi3mAgoG+heR/20l6oTRdVUeh7cumvqNLFTXgjOqa2CLIlz5+ySsoCFBBtFL9jY9JBzvp8hcUPYgeNuBHvDt32inZa6J8wpxlg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vrqMUREj; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vrqMUREj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWYn4jRRz3c1S
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:13:33 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S8FoA6JUcnb9Xoeq3qAlEjD1KoFF29AmOt3+aX1F+xsaDtvy9Y84puRPAW4ZrleoKMJ31RujGW+2w+2uSqVhGx5cVZw98lcjavzptoCccjSdXl8cd/etap11Q1VEGRbGAvR2qlIVURnXksGSITOdxd+OMB01FGfv6c9Ky/9senWDeDa3Qyya2Szf2XrcRpybCd8Tj92pOwTz59EItgqEkbv/CrKwjtFcS6W4hIAhRZ2R44kIkpx8FkrqddRESBw62SbWAHQ2A9uMVanYkvooXPMaEIu3/+s1056adROPP60zzMlwRh0xQ0uJ1t1I9b0kF2ZEa8Cc4qsWGVc+jo/X+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gqJvA14UmWqolk8OXr12tNdlEYUU4at1F84jA9fTEpo=;
 b=fmwXTQWnxDOD+A0olp+T3H+ta5+cfT3a6LQujc2beS2gnYGp7RT4LbXzaVLH7mImCuNQhrbeC6dQOq866d6weJyKvBONbPKCdPV7rLU5jFezj3L4h334rexg1/kZPWuyBGi+/3IE6ct53mEba4WSdxacSyDrcmDNlnIZAXjCwM9SkSW1HxLWa5U7KVPE/gq0cZVaB4+4/hBxialpqhI/0m0Z9Udp5LmD2M8PTgbOh6rTq2a8D55Nj3feR+R4FyznSVR/Y9xMPOTWxIt0T+qz8WHljAzoKizHQ29Xfszsfq5XJsYNv97sg+qghINyKf5Bu1OXTEEqpwke4BtnnisTrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gqJvA14UmWqolk8OXr12tNdlEYUU4at1F84jA9fTEpo=;
 b=vrqMUREjG/kyc9SduoEu7NSifT0lu78/KfKBSKAqU6RIGvbR/yYu14h6HbSiEPizP3KG/s2jbI1Wx0ar+z6NJ3artiW70vnUZSVnrZ7hm39zI/2rfBpcprNK1jCDO2AKJwBWAUIYGr/FO1MQ1A0wN24rewjtNyLj1weHOcROM/6coF76kONZ8QDJBTem5P4tjcCfMkRWTE7htL1kvOLR5Itqv4k5FZIhMCCblW+5npjNHns75zwY2qCXq9r3IKKabGWxumv+BaRaK9az5BvNDlx4pJWzS32cwE73bYehr2UuGDNxf6pltenCeCmO0ViLHkfyjVUG8HR5aqU+XiYyqw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMBPR04MB12230.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:13:14 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:13:14 +0000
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
Subject: [PATCH v4 net-next 00/14] net: enetc: refactor NTMP table handling and add generic helpers
Date: Tue, 15 Dec 2026 17:18:17 +0800
Message-Id: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0008.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::7) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AMBPR04MB12230:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5ec5572a-e45b-42ea-91e6-df93e1f85958
request-id: d1bea98f-3f46-4851-e35f-08df5a8ba5a0
X-MS-Office365-Filtering-Correlation-Id: d1bea98f-3f46-4851-e35f-08df5a8ba5a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|7416014|1800799024|56012099006|11063799006|6133799003|261009223027099003|3023799007|921020|18002099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WVdJ5+bOB152EnRWk0jACVBW4X8gf0Pv5N0yR/oEiGov7Y8A7+EjR0nWjKxgK+YfUIovz7QRyr7W0KDqY32VdeRFtogD4nkzyoEziPI63xJkPdFJGktUDnbGe1zJksNk9Xnm+fNGJfYgiSaqEzFCfn8mbyHfRne0hOQme4IFBaAy+JXH/b2uw1omFlXFm5G/Qy86xbxPQBmQw9C8W6RhRxHXH/u13bIUAEwYeCTKNFZeXtc1plqdW2QZKL1agzhLFxZmn4jN+Cc4ncOxjkE2bRa3kBa6cRMulWoRTJVJIFuG/Kd05cMvoeFXsuRssDURmOdQ1OUvPY6nviuiwG3y3QjHju7cU1+MWXdL7Vz1cVsKFk7jj9nj5TpKEK5y6ssYZBY7yoYhYovBRAtKhL2r9hItC9BFIFG9GwCQp82tZsibWFIf1Okl6a0X/7Kmwor2wqh0HYgeyklnfzFZia/S1Hw7D7BiJNLjIE5J/cTMpEDjYh1YFqViP1dW24laDnWGJbp6LUGE6CKyruzPfDJrMutgMwaRtGzfOG1mt1s7NdgFnREucVLa3LDWBNiYlJKXwzDaxJ5+4w8iGhrwfGzb/jwnoPtQdD3y9QFX1ZamgThjGCOf9ZqQP8Zpxq8kCGN5RSzmAThzJTHgBsGJMeFsTPyquJ98ghbNVa4k+rONnqA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(7416014)(1800799024)(56012099006)(11063799006)(6133799003)(261009223027099003)(3023799007)(921020)(18002099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6kU7aSKwTzUpSjmLIgb9Gcb4Pv/Doo689h1SDJxbXFAtkXTt15DT6cMOt/z0?=
 =?us-ascii?Q?pDx97e+RZiuJkmSjxN/lXbYQwZ3nzxK6oHyjVI0IIb6mdix+mF0FenPiVlNr?=
 =?us-ascii?Q?onAgSTabCDicm5sNTU7eaU85EIgg8gqftk5cXAorWnwqVcFub02OHm3oldod?=
 =?us-ascii?Q?vJeeZNrBfyLRC2yoYDVsg6Zq38+MllTpzTT981d50AZrWAaI+tnsNdj1gB6I?=
 =?us-ascii?Q?8DDgit+CcM8GOzWBWTg5qz8f2L+D0RDUvmK+B0h7qHLaw+it/daVKigdZsHt?=
 =?us-ascii?Q?1wsKOBAYsy6Alj3aqb13Vxp4NETa9+2TRS6KvP6qxzqRficfeUDk9b2fIdXN?=
 =?us-ascii?Q?KIe0VoxfPwv2KrOA9Cq3XmPvlLmok04Lrn3hohZ67tpXvMDWFvuAXTHH8qly?=
 =?us-ascii?Q?D2Lp1fXP/MCJpb46tkNqlVhpAafMhdw1PbWJUphouEre6uUadOb11OW9GJSI?=
 =?us-ascii?Q?8kqg3cZJHkvROI7+bIGd8B9lWPt+YVdPw083pbbwrolzwy80PvWPcLXapNxU?=
 =?us-ascii?Q?fZDp60K9VJ7aRf38lZpnU6T/XLoAMB0I745ROeGnxzueTCh/NFB9NoYeSKg1?=
 =?us-ascii?Q?CVNAOs934eGvoqtoKGk9bCl3ITePSw6dLwV9jDaXpu8dR9tuK2Sr28Z716ES?=
 =?us-ascii?Q?tMfMUqUSp7NhZaW6Ly9e5pj6pFGTMR3c5xG2IW2mm5Gh/mbw5yGAgf/Jmyr0?=
 =?us-ascii?Q?WwGYjbxRzlWIEd0guMEIJUcitwIxeGQ8+j5bAmgn96wVdhVfusRAGo3A68O4?=
 =?us-ascii?Q?BJw5ioCY1aVfSuoDazbNHYT3EABabxmH41zcyQjeikBOPDo6BLlZ5/CH4Dgt?=
 =?us-ascii?Q?kEKIc90xivay42gIoUe6ZoJ1jQh1xH3uR/GS96zNoj7Qdo3IVXeLCalWa/e3?=
 =?us-ascii?Q?cvpFt0ABY9TehcdgukwuvMfTYvCPgq3t8qyqH9kO0lPnMsul+CjdftgPu1QH?=
 =?us-ascii?Q?QNerjVy4ylrZ7vSumVntbrakAL/zBWXqQtxKGIp8kitkrpgtJLDqUkmYiPt7?=
 =?us-ascii?Q?YALDnm/kjtQpGrIuhSSrY04gAgRW/qgY4fgAeuyoJ4KHyErpa5FNnS8i3/fl?=
 =?us-ascii?Q?PlOpzmKjpQcWiYDsaQVhU0QBDvEslRzYiqV73AcVoeiRYOi3cL2GCikFjE2n?=
 =?us-ascii?Q?BmnqJ85RyHAix8g//7nkWIR+qPhd12aZJcH3vCvxpjRDIPKoMCWO+u1rqemm?=
 =?us-ascii?Q?BL3nNM2cd7V5CxOHPb7/DmORI6kU8mhsNsNCQef1IzLMKSMZ1Rji4rpdA4W+?=
 =?us-ascii?Q?Rnrs7Ygp2INtiPJycberHXPii2Rd3JqFWRRiax0TQuvH2+DVm04BonNt9fqT?=
 =?us-ascii?Q?NBkALWe2MJOH5TKqs9YngUKz70ArWAdhpkefZeaJRvp1MhChBGlAGCOrb4ar?=
 =?us-ascii?Q?XX6gPNOnuqpFKnSpEZnQd4sBj3rGkIM4sfOoUl05vRswrfKPUyNU+UXFAPVN?=
 =?us-ascii?Q?5/+/yfR2H5Cbch3HN6tNflRzUkFOmQ1nE7JT/zINriB5xZZqsRbJKJ+jX1KR?=
 =?us-ascii?Q?A+rds7CgucxNnapHCe+ZjBTqNxIO4rBZ5DOZOe8WQB4VtqGbf8sYjzFi9Sbt?=
 =?us-ascii?Q?i31kuG8IZGEmHBWn+llNLbYccxqU2F/qcUcUjYW3VurWsNnTZ2s5dhiM29mM?=
 =?us-ascii?Q?HOY/Q7ACGVRoCOSSAV8wbm3HsaSQLkFHPLUw/E3Q6aEX1VkXMa0LzYrmVnDT?=
 =?us-ascii?Q?0KFFQiy439iSzF6uIO6L+uqewQEW5YtK/4sNgktvNAEFRmvJ7RPA3SaYp8kn?=
 =?us-ascii?Q?I4oxDWq+gNurMCjGRkAiMZle/MRpZ3+DSr1PfBVm+QSArvQJ1ZH3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1bea98f-3f46-4851-e35f-08df5a8ba5a0
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:13:13.9875
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8JV0W36ktN9uh8jpXYhkd64VpwTTt64ZyqmTM8Ay3r3ZN1v/Wefv42eV1tfp516pusojQvaZRMBE/fX+2E2GMHhpJs5ycsb+ZuchTDWmKxUN8lLlMtWJeU/AR69oOEde
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB12230
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

This series refactors the NTMP infrastructure to improve maintainability
and future-proof the driver.

1. Introduce a public enum ntmp_tbl_id and an indexed tbl_ver array,
   removing per-table version fields and redundant arguments.
2. Add generic ntmp_add_entry_by_id() and ntmp_update_entry_by_id()
   helpers that encapsulate common add/update boilerplate.
3. Provide ntmp_add_entry_by_key() for tables that allocate IDs in
   hardware, reducing duplicated logic across IPFT, FDBT and VFT.
4. Implement ntmp_query_entry_by_id() as a unified query path,
   eliminating per-table query duplication.
5. Convert specific table update functions (ECT, FDBT, ETT, BPT) to use
   the generic update helper.
6. Decouple logical configuration structs from hardware wire format for
   MAFT, IPFT, FDBT, VFT, ETT and BPT tables. New version-agnostic
   *_entry_data structs use native CPU types; wire structures are moved
   to ntmp_private.h and accessed via ntmp_tbl_ops callbacks.
7. Add kernel-doc for ntmp_delete_entry_by_id() to keep documentation
   consistent.
8. Register table specific ops in ntmp_table_ops() and expose helper
   getters (ntmp_get_*_ops()).
9. Update callers throughout the driver to work with the logical config
   structs and generic helpers, simplifying code paths and reducing
   boilerplate.

These changes make NTMP table code easier to extend for future hardware
revisions, improve code reuse, and provide clearer documentation.

---
v4 changes:
1. Improve the commit message of patch 5
2. Remove the BPSE_DATA from struct bpt_entry_data
v3 link: https://lore.kernel.org/imx/20261211061817.597311-1-wei.fang@oss.nxp.com/
v2 link: https://lore.kernel.org/imx/20261207075107.1711731-1-wei.fang@oss.nxp.com/
vl link: https://lore.kernel.org/imx/20261204071410.692071-1-wei.fang@oss.nxp.com/
---

Wei Fang (14):
  net: enetc: use an ID-indexed array to track NTMP table versions
  net: enetc: decouple MAFT logical config from hardware wire format
  net: enetc: decouple IPFT logical config from hardware wire format
  net: enetc: decouple FDBT logical config from hardware wire format
  net: enetc: decouple VFT logical config from hardware wire format
  net: enetc: decouple ETT logical config from hardware wire format
  net: enetc: decouple BPT logical config from hardware wire format
  net: enetc: add generic ntmp_add_entry_by_id() helper
  net: enetc: simplify callers of ntmp_query_entry_by_id()
  net: enetc: add kernel-doc for ntmp_delete_entry_by_id()
  net: enetc: share NTMP add and update handling by entry ID
  net: enetc: convert ntmp_ect_update_entry() to the generic update
    helper
  net: enetc: add a generic helper to add an NTMP entry by key
  net: enetc: convert the RSST to the generic NTMP entry helpers

 drivers/net/dsa/netc/netc_main.c              |  231 ++-
 drivers/net/dsa/netc/netc_ptp.c               |   28 +-
 drivers/net/dsa/netc/netc_switch.h            |    9 +-
 .../ethernet/freescale/enetc/enetc4_debugfs.c |   10 +-
 .../net/ethernet/freescale/enetc/enetc4_pf.c  |   19 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 1256 ++++++++++-------
 .../ethernet/freescale/enetc/ntmp_private.h   |  149 +-
 include/linux/fsl/ntmp.h                      |  213 ++-
 8 files changed, 1134 insertions(+), 781 deletions(-)

-- 
2.34.1


