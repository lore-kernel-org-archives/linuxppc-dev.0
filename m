Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF261606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dnK82Qw5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjKg1Xc0z2y2J;
	Fri, 04 Dec 2026 18:09:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::6" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796368167;
	cv=pass; b=feNdHENxqa/EGlfgAncNFuOknF2KSIJBzJmAjJtCDjKnxYS/qUJedFnvyGSVYk723lfiXV/JlZBDalrxWYY4FfA7IfyLHYvNIkLfe6Yr1DyKUjh7vfpdBV1siPNe87PesJpbUZsF/keHGfP69sMRAII9Wh7/DFY/Q+EC9y760mOp0iahLw1wy9Id7P4UVPuMbybUrNPjRh+FwrikJ96BZqe9WkO37s6UIjsqyX5HxWN967YWucUx6X71Rfyakm3eMpgNqIbQTXur9AACiGrEXL64nOvVyjRAveCI17CIbHcDEoXU4UY+0dEMYejL6Smry8PzEz6Nwt4PD4hvW07Y2g==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796368167; c=relaxed/relaxed;
	bh=7dnuCKqJjecqAtJLmaz+vNn5KHeHQQt/6bh86CoZTjw=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=MO4nHeyKazGVm3dB/RzoVwiLNC4m1kQSZkDVSg1KkMKbsvAy0IedoyfSUJmA/gnb4y3BL0v/gp08wyX94utF0TQuAzbiGTVPbZutdSCfFsiD5Vl68aVYTWt1+lhUHJNm8zFp1RoFPCyzCKUlakYaTy4H7pIpJJ13C2Pi7LGE0/M3quLjlFY0jLZG1JVZ5G8xUhJYt1Ev0XEQHsVPYN6yE09BKlxqrDCbTwylR9vtVMTKaEU1jtMkiRmWrPLGAPzuTWW+7s3hJLrn6eIO8y6BTZwJ5kdLHNEUNPstIXSwuSN00x4rCC46LF964BnIP9gepoQbQbZDCc+bP8EYGYYgWA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dnK82Qw5; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dnK82Qw5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjKd4n4vz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:09:24 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PUnS0nxo7LbDzqleR03kBxu0wQ/+t//l+5XdEdcmeSJXV6eTMvTmQA8HHQCgdueyjPLfixCFE+v3maZMxcmJ6qDWJQkvIItiO3PFB4MzLrBcBMhZWfFIzFutxLPWQj//Bpb1ztclCVv4JdlXmEt9NJfBvyWt4FdKa0+XzuyqK2trsII3rJl7DIZsxUMzR86ELk9BS1Z5o4gk09tx4KLAHgVi5ROtbRDx149DwVsC1CxuiqQo35iAf0stFsByhy/1bKRwz9//nOpdef4outagH7M3Coz1BXA8UxHtfN8wgIUm63URL203tcAQdbsRngFATcv0NfxNBH2UW9lU1JxJUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7dnuCKqJjecqAtJLmaz+vNn5KHeHQQt/6bh86CoZTjw=;
 b=rR36Rumy2RLRl4hKD8SMvBqjSGiNLCxJbZtlDqlYL0771df5QrXQX3yCnNoVSSzLsV5yTTkObNwNmtDBBniPd+9/nIGI4nm/y2owDgRuT3YB7rv6pGrBYipTHnZSVGZWFsjpOiP+/v0lNH7cQkFH87ss2zLJJ7o5iMwp+7ob1WW0PpDbZOcoH1+sgP69GctVl4nGCibkrmEjJppOYsrorv3YInrJlrHul/ziUREHugXFwuSuOaCCJMzk5+qLrOyh5Jtf592T6mEqAZdg/40Xz9kcb+dkFwmLgRAgZSmRSDrBYoZrQfxJbPJ7zGS2JLLQbaIxL6sgd0QtIZLSh5oj8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7dnuCKqJjecqAtJLmaz+vNn5KHeHQQt/6bh86CoZTjw=;
 b=dnK82Qw5yrrJh/k42DpP3IlluYCYrEYgRc0otvH9iddVnGKj26wxFO+Xto2T46GMt0UDwHFr7k/ofdeY0E1jbK9B410RnNTBfSkV9nXLMO17dhW7iSvyF1UH7UWYfLGqAz9y/wCd4dXt/HcVmBPgo6Yl4pH54pDvXr5Pw/t+tTxx5IELRvINNj8eFHX+0Go/J1AwVv0wD+x8UvwRCv95O+2nfmYkIyvA5m57v8ml92YceXf/hZVRQ/Waf+zUYgQAoIZtE+AAxV9HfbCZU1zc6De60eOzfJ0aPoAq8PmUgQkagHgdPOXp7wUFEV0HR00qSsE24udr8Ll1D3zMlASTcA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMBPR04MB11763.eurprd04.prod.outlook.com (2603:10a6:20b:6f2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 07:09:03 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 07:09:02 +0000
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
Subject: [PATCH net-next 00/14] net: enetc: refactor NTMP table handling and add generic helpers
Date: Fri,  4 Dec 2026 15:13:56 +0800
Message-Id: <20261204071410.692071-1-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0049.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::13) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AMBPR04MB11763:EE_
X-MS-Office365-Filtering-Correlation-Id: a6e130a4-c269-4793-3e2c-08df51d579f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|18002099003|921020|10067099003|56012099006|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Joocn9TL/iy8CKgkaiaimrRJYBYXFxt8Gt1UvFzmgQoW1zk1XEBy7u+daIn+Ccv23zUwMPqTMKPmpu1en4Kf9xIdFfGV0FyPYOZ9JkP0CoLJUIu7FJWu7a7kPzin0bNGozMYIPZq9QHmEtrYrSE9PzN7T6uyHgjmNwtVC9ufnZmmG6s2XwA1/CPTWGCMXLZttcPD1JKaKEh1yJwvl4kUufVVWdH6k4vFXUGrUthtAUJGW69YVX/iRNF5OXIkw3dQZWW/ESTDBNYX+IVXS0h+jZQwmC+bMOVtV3Vqon+IzMf1Kx4QFLaKD3oteJ3lM91XV3PnvEdNt2OoK5B43q0Y49xmjRnyuS0WivBLH0uQjEBiNCyJTxgRDtbq3K+TKmsi6oRhLRUnjp3iO2kaJhZC5gf8lW0LRJvaXcaGBAjnbmeXP1zXkFFrTyYhyHLd2cUI09n0LrER1hP0y3g9N1HeSPSzuikwdXWYwiQLmjVfbGRc1Gfl3kvI1L12+UOXzKeSX6s6yfK9m0jhMUtcjgD8EjHbxc4EN9MvVvGL4ICkYRP59wM4Hd9E8ts7HD+AR2uj6X+2nSmIJy00r7fxuJs9WuKKnD1eQNiGi5+EZ1fvcaIamNqD3E//WIL+QXBxjGE5jIymC58CT/uXMCmM7DNT4Erhl9XXwn/APdz8eO3U9eh5/kELSOaWyguIGZy35O3+PQgWJ1ipOHAVHc5TTXUnZg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR04MB7216.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(18002099003)(921020)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hjliBUMLT9zTgdiWMzljBh0+bpqZdJ0hR160GfZoEjAGud+aZht+JElwpjQJ?=
 =?us-ascii?Q?Wcv2Ntd5+QHy6FeNj+qUxzUS6LkByFKFWfGiAiA3mp+XTiQ0mKUETFNrjPt1?=
 =?us-ascii?Q?/NQ/83Yhslu2u0ULSSW5MzHxYMR4lOxEv1aPrENZN/ihURn1GTBXHoysvufc?=
 =?us-ascii?Q?yc/ES6ucASBUtxqVbOrGV66K52J7T+C/1/I6ArCXMBUcDpZD6IX+m61dRL/1?=
 =?us-ascii?Q?IH5iHgN4pt4rssTaRxp970FkFEUMSRVeE8D4PKhbkPpP+Q8Vcr73Mr0a8x0n?=
 =?us-ascii?Q?sQGPWzJojxvbAZN/DkrElaZaceC9CduzTzt/1ayB8Znlzaaoo8fVUB1z6t8B?=
 =?us-ascii?Q?n3ihB+DOsdFq9N+p5ehjOgKQIac00gghzMS3G5DQGHiWTwVtZqu7pS4JvWpL?=
 =?us-ascii?Q?L9e3l2nYrb504stU7zGBUgFjKCenTXmHcwk0ANbuzv0pVhR/jPeEDy4gHWkS?=
 =?us-ascii?Q?D3anRAl4gSLL43t3sBUCMLZ0biHy495spkLsESxfiEpx28I6aJRhsK7ICA4U?=
 =?us-ascii?Q?d+BYveXgx/T9zmBNnEijsOEyJvwAY89yByFawdZWOEblt5U3eKYKm27D7/Sr?=
 =?us-ascii?Q?OK+EVxuCcQdMQoaFYEH5U+OUEgWNJtyt3SDAWWclFOMo+BU2+dUT5jUUdeQn?=
 =?us-ascii?Q?6m5coenseLI2ZOwFcosmV522ISxuF2G+nmRnXL8V9DdHa8jmOofGdE1a+lbp?=
 =?us-ascii?Q?axgCbF9ThCBsx+wzgo9WhY+jwYItOiiVNfsiLI1h0v95GeOOOV/8AWUgCTDv?=
 =?us-ascii?Q?NX6TtbLp4ZyvXjXkiq3+Ip4IdL4peFpQAN0E0sPJxKh5kNjTLHSjb9dJkuyb?=
 =?us-ascii?Q?AZyMThpZCLTujGyf7y36L1AEbgaHqNL15OBdQRnbERjMb0q7+V9g5YHqdDl8?=
 =?us-ascii?Q?6t1AloXbrv/wIenbc++83tfNricvg5hM5k8gpFupUGbTmjp63WYUo3RhtSKA?=
 =?us-ascii?Q?PzCstiBzD11NlzNEyi2ioFEjWNLfPP7rCE6PDWjejLk+7Wj/i0CxzRgQB1nl?=
 =?us-ascii?Q?38Q4Tj6CTCB0nrjU5ZdvH5B+2c8Brz07xtcPYgu+bNdWGnMn814xNAJy8nrs?=
 =?us-ascii?Q?cWTYXMvs5CUwhqA2r2qxJnVQ3Ey1H6yIugFAw9yrCTk+DTn0WMIMFYmoP5TB?=
 =?us-ascii?Q?WtbSahfARTh4y2NDShJ6JMmeLEZpnRTUtcQX0GQ3OtoBfMifCt5gFRixMIrT?=
 =?us-ascii?Q?qeJRq4aBchFV9OAd7Jpr7f2je4eVeVH/FxUdHfOXehp5BDZWBMAn4C0AbmfE?=
 =?us-ascii?Q?lBHbm1tzcBBTBWCAjDdAQQndO0xzaSQhnRtJyjImDcpBNx3LHwv1a0Dh3jQg?=
 =?us-ascii?Q?HexTUKjyBoAsGlYUQAQedKY5bYewWNc3qhlEagAb7g3zIstRTjl8Dbn1ytxH?=
 =?us-ascii?Q?VFlebq4KXDvO4Be1rc/tMoTzUYIMoGtDXS6JIiRd4aPhgwQVMduToPN8zNrj?=
 =?us-ascii?Q?QlhuQbSeg/MvJ6pNpm65QlCC2/90A2a1+hRJnRYmghXRXnn9mOcts1IJjdlt?=
 =?us-ascii?Q?S+1i7OYk0UB57PlRH6bzgOWACu5807KRBQDVNnLW4hort9lP/9ta01Ug3O5P?=
 =?us-ascii?Q?Q1uvKQEKZYhSh3neKxsJ2NW7eRtNZ6D38yoQu4Y6s9zLeAxu0LuAPCR3TiCe?=
 =?us-ascii?Q?iXs1rO5Y2Iu/ZPhlEL/b8qm/wa5IwpoF2U6F/EZvSsK2EqrFFz6RBez9LyX6?=
 =?us-ascii?Q?FtqXbVsJiDp1mQMwE0j4qWxB732+SpH3UvgQwZUrhrQzJLJaENke83lDWqRi?=
 =?us-ascii?Q?dZlJXo/WG0u1bEpZQKuUl4rejC/vcZlgFS1cAcZwXElEkPxYOJR9?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6e130a4-c269-4793-3e2c-08df51d579f5
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:09:02.8084
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4QVZza9G9eyhGsyXP2rowBqz4Uy1V23HKnWvXX+kZ7G51kG3Z4L7TPaXRtoGJamNZjJuUCtlqlOAWUK6Q27B646EFecopiGwRBE8tvrF4oLi7qcbu6OLMLj9Ot5nhHN1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB11763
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
  net: enetc: add a generic helper to update an NTMP entry by entry ID
  net: enetc: convert ntmp_ect_update_entry() to the generic update
    helper
  net: enetc: add a generic helper to add an NTMP entry by key
  net: enetc: convert the RSST to the generic NTMP entry helpers

 drivers/net/dsa/netc/netc_main.c              |  231 ++-
 drivers/net/dsa/netc/netc_ptp.c               |   28 +-
 drivers/net/dsa/netc/netc_switch.h            |    9 +-
 .../ethernet/freescale/enetc/enetc4_debugfs.c |   10 +-
 .../net/ethernet/freescale/enetc/enetc4_pf.c  |   19 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 1247 ++++++++++-------
 .../ethernet/freescale/enetc/ntmp_private.h   |  149 +-
 include/linux/fsl/ntmp.h                      |  219 ++-
 8 files changed, 1129 insertions(+), 783 deletions(-)

-- 
2.34.1


