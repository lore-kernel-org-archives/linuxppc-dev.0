Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA2C606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EOxYnyhp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWZd684yz3c8D;
	Tue, 15 Dec 2026 20:14:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326057;
	cv=pass; b=cYnEbIXFI519YdciLlZL0GDr3H57ndEElFMPGiW4PZHkSKQas7xEUuxRc788AwO/OMT1BMhcnvEg8mTRVFPg9ZuyltrZuXisxK2+BI3VXyWUzrMTYvgUGmiVhqb7e+SFUCw46aFEj5HWHimp6uyWjZ4YZkukGYHE0gNEh7jhoPA9DdAhlZfzCS+2cvSI0pu1JuCZoLjTH2uddn+UJ7fJwTzErWr0F4cpepqmcFZcfza5mzUce9M6Uso7kSn/FRpyQhd24gnYqqUFomxj2Xe6d97/Cfj7iRu0FjHnzsdhLcQLFykKzbnSlvT3BOVFtBldp/h6G/o8RgXsRWBn1WPQlA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326057; c=relaxed/relaxed;
	bh=K6n5zVkPn9pBy7H8cDCo9VgMN0BoU10RfLycDXCZAwE=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Nx249q0sPGOqLEGzYCb00rnEcOqOunsgHqYIipD/OqYg1ke2xUyp7/6KePec63NZoIN9cDGRv7IKywRlHJFVXVlU/OlyyauzO1CH/5oPWmUqete6oUBweohRgRV0nHWfVJ+LxzNC+V26zp/ctAwXKEBPTU2yvfVAjOXJ9f8RvvkbFesyrvxlElS8gauLMpgqfLR1WUgOtV8mzk4oWESe5yoOVEkP3fjt6k7wYcuGLdvbD15kb72CQR0Y/8xmlvcCHsHIDwE8Ki4jQkQaokE2oja33+njyGwrHIn19aL4/00QC00VMqW3JroqaFDJ68mCZ3P4T9JkIKgy1DJlj0V/5A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EOxYnyhp; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EOxYnyhp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWZc0xj2z3cRP
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:14:16 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eEK56ZWGji8DXhQgMZLGC3E2e+zLFCvGJn5kK/YxDGfYZb5ZkvCoaGWxaG81ROAW7DTGa+kJalwejjALi9uGhu/R0/U3glD0p0uTGK738xGWvLdFN4aYwPbrX/h8DhOskxE/ZbUAqiMn8CACqfUtglgvr1lc7dXsj933I1NOZH3fyuJHAIki7hM3ISZjN07C2Z6MidsbTg1MObdqtLvj7aiDNY4Pvj+qScMlsjTgOKIWVHQsw8Y9hKKkdhH8XOylgorCnXgHa9XSQJvVsKD1ry2kXECKlY5Ta3WXave+8dB4lzBueNfnxMec5LWW4Os+wGCZOvKwwgO9nQvtUM5WcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K6n5zVkPn9pBy7H8cDCo9VgMN0BoU10RfLycDXCZAwE=;
 b=ywX4u4FRvVPHCOTQYNmIAxvYKLhECfVo1vY8w6i7iK/sPughd6db0tfOboU9WpjdydNrsPgsjWR0NCHJXZBjJAPRxkAEGQ8JrULwNv/2/SkyQm+O6RFAy33sL+tabRyAfOj2SkOyKce4hm+B3yYFhKaeKWL9+hreN6DjQxLX10tuO25Cp5W7aa1UeWE6bhUBEO5wQBHv0FRyNXvApKnR5t5wYaP3rgEzNEQ6RWL4bMKU6QoW29vQD4+HsxS4nqgnF8yLhsCS0CUvd9FuUG3hPBWNeTiKCJToOlmEIFBbRKsymYR2GW6raTwNc+IZNE3ZSMERfUsaG24cw03gyPck1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K6n5zVkPn9pBy7H8cDCo9VgMN0BoU10RfLycDXCZAwE=;
 b=EOxYnyhp9VkNVt++yHDj20m6PITQChy7mp+EDlXdVVelohna4msa8KMGp16cxVUiz9EaXBB8GVFTTzi3kp83YJBv/YssrRGNsq4nzMuCgJNQBGdt+qRO71Lk3NMc+mbZ5vF5P/WM43VlBkV4hzCSGj4VxFlTUDbbCcW4BHga/cxF3I7gIhj600wzwRxzcvC9NYmTPK/KuSXPeqVnlEAVj4g98ewhP00MvqvpY/4Jq7PWXSg3C5RDTjFPYUb3H7hr6MtjT6bcqhmUNxa5ZRhMzpmH8w0Apn5aOp2/pDA8CDc5EdQ/8QHRUgoE1pLVXkufw4ypjMYwa3NFhAJcKRF5Ow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DU2PR04MB8775.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:14:05 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:14:05 +0000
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
Subject: [PATCH v4 net-next 08/14] net: enetc: add generic ntmp_add_entry_by_id() helper
Date: Tue, 15 Dec 2026 17:18:25 +0800
Message-Id: <20261215091831.3522881-9-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
References: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0007.APCP153.PROD.OUTLOOK.COM (2603:1096::17) To
 VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DU2PR04MB8775:EE_
X-MS-PublicTrafficType: Email
client-request-id: c7555761-5ff9-432a-8c3d-1be63b3ecc0e
request-id: a9987261-d05a-4cb5-e80f-08df5a8bc49d
X-MS-Office365-Filtering-Correlation-Id: a9987261-d05a-4cb5-e80f-08df5a8bc49d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|19092799006|22082099003|18002099003|921020|261021135927099003|10067099003|261028144727099003|261026121527099003|261026130827099003|261102123227099003|261021121427099003|261022115727099003|261022113327099003|261021130227099003|261022105027099003|261022075727099003|261102130727099003|261021123027099003|261026140227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	scBFwJ40kQjyU68lEKr2Z7pbEcBbcpeU5Yiy2eqV7nM0q04ZDo+IKt/VM3XUx+P8xNmddF9DEK6P1oz1+4mlLoXikN3GybYb2KfxWWt+tQ9PfmHSZtV7BmUSapvJWFWz5ADxMtfEB0Y3p13/i6PGffKiiYxsDgpFDzFZsueKP1deQsxxI1yIHzDCHxEUPKi4112AoqnspPhONr5YusXMF1vaFcJPi1DbwIu074Fd6jZBdRRJrgi/kpOjbAUQFV09lTm4UHRnuIB++GPpFIfNU4WYmUBI+u7Psgbm3cfhuGay1mzo2vDfWCH0mYp73PaoR3WgZePAJzio2fQIDRruvGkkV5tG5fbZZrFw9pA5CFYUeUvZRm6T6a2ymfNkb3wdr4VPNtJj8C06D1+XVet1S5EEVk6hKkypuzUmYhrAgvl0bDVZow1e9mz9mzZDf1VbQZ5+F22G95Gv+d31+hDNN+OPfCOVDx9jdFvnU6XMRfeZIgUBfwPOFNS6BlAmDmCoMTuvd11l3NWSoJQxuy3ZBrsJxXKVZAmlPghf4rbhIfjbsHjU8ufzo3vQ4UD9wYdz2Atr+acWoQhUhtTcgFrLi65h00TWT3P4uPOLr59Q1bm9dPMJNi8m4WGFAtXtvFO0tEU2LEyNtZrhxhS9h0Qt0+SghFRS+PpmHcanaF48FxXi0pWhM1GG042tReqHE8Jood+iDAepkzIUsRZ4kUlniw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(19092799006)(22082099003)(18002099003)(921020)(261021135927099003)(10067099003)(261028144727099003)(261026121527099003)(261026130827099003)(261102123227099003)(261021121427099003)(261022115727099003)(261022113327099003)(261021130227099003)(261022105027099003)(261022075727099003)(261102130727099003)(261021123027099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?p6uK6qbWkgPypiWCHuAYGL24/qw7q7DfyHY0cKpHEOaekVd8h8siA7VaenTB?=
 =?us-ascii?Q?WvCBPSNw6Uw9pY9shfsTic/tc2Le5vl2RRdygVwuMbEZSx+ohFBZK57e9lbb?=
 =?us-ascii?Q?PnPE+Nv/tijkVyDPN+tB7ZebVCBpgM1y0NHDE9cs8TIYHZapUssQIPCrB2Pd?=
 =?us-ascii?Q?Put1tyUHJy/SbJnRhmRbvYnbYlbhBnFOwdtwtJsJ/FGPuJS6EIsR6BlwHHcJ?=
 =?us-ascii?Q?qK8ooT0Ct9MNMktzv63P/AoK2xgNDg95u/PLjKGHveiopJB/qkbyDhOim2eT?=
 =?us-ascii?Q?2YK4cR9bfK19ec+0GQSqHcMFhIusZ1U6boEmmjTvWv2pQy3bf7r0M+xd6fLJ?=
 =?us-ascii?Q?q2wSQdRRQMdwz9Kim/qu+r26SFlPKP5nKg5V2qbOohMtxT0FcCtcONRfpyBJ?=
 =?us-ascii?Q?iSoHWuslz8OYxOh8Xqr1/cAtnHpbyytZIKvLXDw/m6+7VBE6oygXb2+EeTDY?=
 =?us-ascii?Q?l8D/wTmGOiK1bqQUxqqiq+4fvKZryj4fuURi9XAvsaAKGXWjdo1REapJ7LaI?=
 =?us-ascii?Q?332DLuPri3C2tNfR2ZdUo5YMQUupli41kw1ZheK+6H2mEWHLHfLV1Cc9MVbz?=
 =?us-ascii?Q?Dy8o4NqJD7Q4kr+2XqzL3IDt9GZ3O0RnMuz4DBFY2kz8Td84WwXzG0VRkPLe?=
 =?us-ascii?Q?cioKeFHSXsQQrJOHOHj9pEhSvUZCLI2CdyDJovDwdyyNuRaB2IW+tKAiBtIs?=
 =?us-ascii?Q?IcGEOExkyHItCdEdgk85fdidDGtNk+5QgB6E+ppw+nXLG+bDx4FrJu8xPvNj?=
 =?us-ascii?Q?zdYLCdnEZCU50Tug3+L2MeekmxGFCf+twtoF55nZn8krFGvG+fhYUe7FPbvz?=
 =?us-ascii?Q?x2pSp0Oh9VjJ0VAfRBesTgNBusBkgtMlh6nYboTRtEKLDKwyx88vW3M/9oXN?=
 =?us-ascii?Q?tVGnepqjtRWgBV7haRSc8JswNAW30CY14wVXMDxyOdals1OUmUgc3oUQc2kt?=
 =?us-ascii?Q?PDsTJZPKqxoHevSnUzHZHd2CZViIOyonvT+BhuS6ejE6y5itlyt7LeWAnELU?=
 =?us-ascii?Q?ozzDqBHUmJoIbfE2TCpVT0ZsRdbf1xd5mFY2Ugv/V4NoX3XGoy5iRVRoh2ZI?=
 =?us-ascii?Q?Ix/gtU+ezl5QiyO19WSBDv6TjBKn7ePXPPqqBZwor7QOjGFKyQIwNSMwE9rL?=
 =?us-ascii?Q?CnHU56Dmec6D5A8JlDhcFzVQkxk3grMy3MRzrdu9W1Q2quoxuoBo7PoDBRb0?=
 =?us-ascii?Q?jqHxbMSd1XSFCC3jF7Wk/8VocsN5G+XyystmV5i1cVGSvyvp8CjN4qPhxRNa?=
 =?us-ascii?Q?/UPG2ONhKvPgeeZklN/xgQtX09S8wxfcoCBUs6eTHuycI3XsrWTXJ2B6Knl5?=
 =?us-ascii?Q?ZjKuGPfF29rTe4lfxOTg4eg16bkE7MKgQ8bGN3yvR+dnRjjPvN6/iRihQO/o?=
 =?us-ascii?Q?vDwG+aKIJH2/scN0IL9J7mYSn7jtGG+qTB/jRt/uoehoIzvCjwEx6QIhupR8?=
 =?us-ascii?Q?POoMSaP+duFFfodT6l5YZ6wQvEKAropW4WGf7DzULLptde72UkSGyt9yK11k?=
 =?us-ascii?Q?VnnUqS2axCvak4hYQd3WS2oy5fxHjGsNid7Brr6oxcTyLwWFdOLavb4jEJbY?=
 =?us-ascii?Q?t9hQ3vXs6eJfm6C9AEK47ZsEptDFIhknKReUzDO/JvTogio+2lGDlDpM5hxM?=
 =?us-ascii?Q?C1+rwZ/Jt8XpGNomQisJDzhTAbBH1NoC27xxyzw6Q0w6vFM7TpeDqP0VK6Fr?=
 =?us-ascii?Q?xWspRXoRbpO/Gxi2U/5MYGffV4azAR7n8A7cUMxVkNGJGwwdh5MNK1PF9Ybv?=
 =?us-ascii?Q?VoKwlZ7rbUM1kJ5L69Fz014++WHYcDWgXH9Dde4Zm5d3TamE09EZ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9987261-d05a-4cb5-e80f-08df5a8bc49d
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:14:05.7328
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7eB7zcXBJbsnvKEr1e0ii/bCfqEYnyoCgF5G287R8obGCGIzxm3+HMxmAiRWKyfomdJ2ZU8vu3UC5u4Vo74Xbv/oWYm0q14s1Ri7spuwVG0v+fqIvIb1AAuLxYZjADRZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8775
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Some NTMP tables have their entry IDs allocated by software, and adding
a new entry to them follows the same logic: look up the table ops,
allocate the request buffer, fill the common request data and header,
then issue the add command over a CBDR. Adding such a table today means
duplicating this boilerplate.

Introduce ntmp_add_entry_by_id() to factor out this common logic, along
with ntmp_table_ops() to select the table ops by table ID. The update
actions are passed in so callers can request the needed element updates.

Convert the MAFT and ETT add paths to use the new helper. More tables
will reuse it later.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 185 +++++++++++---------
 include/linux/fsl/ntmp.h                    |   3 +-
 2 files changed, 100 insertions(+), 88 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 1a33d88a94876..ddb97f6009e51 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -640,6 +640,76 @@ static const struct ntmp_tbl_ops *ntmp_get_bpt_ops(u8 version)
 	}
 }
 
+static const struct ntmp_tbl_ops *ntmp_table_ops(int tbl_id, u8 version)
+{
+	switch (tbl_id) {
+	case NTMP_MAFT_ID:
+		return ntmp_get_maft_ops(version);
+	case NTMP_IPFT_ID:
+		return ntmp_get_ipft_ops(version);
+	case NTMP_FDBT_ID:
+		return ntmp_get_fdbt_ops(version);
+	case NTMP_VFT_ID:
+		return ntmp_get_vft_ops(version);
+	case NTMP_ETT_ID:
+		return ntmp_get_ett_ops(version);
+	case NTMP_BPT_ID:
+		return ntmp_get_bpt_ops(version);
+	default:
+		return NULL;
+	}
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
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
+	union netc_cbd cbd;
+	void *buf;
+	int err;
+
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
+
+	ntmp_fill_crd_eid(buf, version, 0, ua, entry_id);
+	ops->pack(entry, buf, NTMP_AM_ENTRY_ID);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(ops->req_ua_len, 0),
+			      tbl_id, NTMP_CMD_ADD, NTMP_AM_ENTRY_ID);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err)
+		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
+			ntmp_table_name(tbl_id), entry_id, ERR_PTR(err));
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -714,41 +784,11 @@ static int ntmp_query_entry_by_id(struct netc_cbdr *cbdr, int tbl_id,
 	return 0;
 }
 
-int ntmp_maft_add_entry(struct ntmp_user *user, struct maft_entry_data *entry)
+int ntmp_maft_add_entry(struct ntmp_user *user,
+			const struct maft_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_MAFT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	int err;
-
-	ops = ntmp_get_maft_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->req_ua_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Set mac address filter table request data buffer */
-	ntmp_fill_crd_eid(buf, version, 0, 0, entry->entry_id);
-	ops->pack(entry, buf, 0);
-
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_MAFT_ID, NTMP_CMD_ADD, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_MAFT_ID), entry->entry_id,
-			ERR_PTR(err));
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_add_entry_by_id(user, NTMP_MAFT_ID, entry->entry_id,
+				    (const void *)entry, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_maft_add_entry);
 
@@ -1460,17 +1500,32 @@ int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid)
 EXPORT_SYMBOL_GPL(ntmp_vft_delete_entry);
 
 /**
- * ntmp_ett_set_entry - add a new entry to the egress treatment table or
- * update the configuration element data of the specified entry
+ * ntmp_ett_add_entry - add a new entry to the egress treatment table
  * @user: target ntmp_user struct
- * @cmd: command type, NTMP_CMD_ADD or NTMP_CMD_UPDATE
- * @entry: the entry data, entry->entry_id selects the entry and the
+ * @entry: the entry data, entry->entry_id is the entry ID and the
  * configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
-			      const struct ett_entry_data *entry)
+int ntmp_ett_add_entry(struct ntmp_user *user,
+		       const struct ett_entry_data *entry)
+{
+	return ntmp_add_entry_by_id(user, NTMP_ETT_ID, entry->entry_id,
+				    (const void *)entry, NTMP_GEN_UA_CFGEU);
+}
+EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
+
+/**
+ * ntmp_ett_update_entry - update the configuration element data of the
+ * specified entry
+ * @user: target ntmp_user struct
+ * @entry: the entry data, entry->entry_id selects the entry and the
+ * configuration element data provides the new values
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+int ntmp_ett_update_entry(struct ntmp_user *user,
+			  const struct ett_entry_data *entry)
 {
 	u8 version = user->tbl_ver[NTMP_ETT_ID];
 	const struct ntmp_tbl_ops *ops;
@@ -1480,9 +1535,6 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
 	void *buf;
 	int err;
 
-	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
-		return -EINVAL;
-
 	ops = ntmp_get_ett_ops(version);
 	if (!ops)
 		return -EOPNOTSUPP;
@@ -1499,59 +1551,18 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
 
 	/* Request header */
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_ETT_ID, cmd, NTMP_AM_ENTRY_ID);
+			      NTMP_ETT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
-}
-
-/**
- * ntmp_ett_add_entry - add a new entry to the egress treatment table
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->entry_id is the entry ID and the
- * configuration element data provides the values
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_ett_add_entry(struct ntmp_user *user,
-		       const struct ett_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_ett_set_entry(user, NTMP_CMD_ADD, entry);
-	if (err)
-		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
-			ERR_PTR(err));
-
-	return err;
-}
-EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
-
-/**
- * ntmp_ett_update_entry - update the configuration element data of the
- * specified entry
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->entry_id selects the entry and the
- * configuration element data provides the new values
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_ett_update_entry(struct ntmp_user *user,
-			  const struct ett_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_ett_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry 0x%x, err: %pe\n",
 			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
 			ERR_PTR(err));
 
+	ntmp_unlock_cbdr(cbdr);
+
 	return err;
 }
 EXPORT_SYMBOL_GPL(ntmp_ett_update_entry);
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 8ed18d83b669b..6659a1f0b75ff 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -281,7 +281,8 @@ u32 ntmp_lookup_free_eid(unsigned long *bitmap, u32 size);
 void ntmp_clear_eid_bitmap(unsigned long *bitmap, u32 entry_id);
 
 /* NTMP APIs */
-int ntmp_maft_add_entry(struct ntmp_user *user, struct maft_entry_data *entry);
+int ntmp_maft_add_entry(struct ntmp_user *user,
+			const struct maft_entry_data *entry);
 int ntmp_maft_query_entry(struct ntmp_user *user,
 			  struct maft_entry_data *entry);
 int ntmp_maft_delete_entry(struct ntmp_user *user, u32 entry_id);
-- 
2.34.1


