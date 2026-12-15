Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93338606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uvTrvbV1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWZv10vNz3cfY;
	Tue, 15 Dec 2026 20:14:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326071;
	cv=pass; b=CSn1VyKWa6BrbNlWXUl6XJt9fNbuLT+4S4b9kjUuZmdmCK6i3GKnMATdo7KqMmsQTQK7L3nqEkPaiU1Wg5xEGKqpoTqFXblZgpgwLG+O0rK6N7tJqxCCHlWBeerBoznNCyh0l10UYEzPZJ5/cNMTieJ5l47V6CYkmy5+LpwbyyR9E7ahDfghoXeUm9gQeeT655HYIM67lf/ViTGz0UUr6odcYUPF2zasx90yBlvUAkS5iHno3uccBQj48q1dbhToTMDeqaeW3iObDj90Gs8muMHw/8m7ywYrUy8SjpbyOdv5A0W9UK6XEJkNoP1zuEV23FxgO0xu/ZRkE8yXNyz22A==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326071; c=relaxed/relaxed;
	bh=cIckm+cXLGtOjFYe09Lq3ytxZE1Iu6GCnvSwkdsZqUw=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=GuIgjL7KfYpiTU73sDDAD3oROrROX605J9HnjQU6AKe89NvdJAItZ9V2ohsLLmaBhG35D5IsyM1sJOpBmZcgKas6KXDdkjhJ1YIQ7CP5xoEJngkF8xNlJjyINMx/5+3wUz+990bFzvl3QKXDq3Na2BzQ6PHXA33HwpHpoep822kok0fyBaDfWnatChP7banIu0UwwpwsDzQVxclzD9CsRciZWE/UUV+N99GQ+tuPlBGvLC7JRDcUDAKU0n5xrBJW+5bZS8hm7Ohk4/1eqsHJFmTMhuiu8bhyAKsT2o5Z8Au/CfwN2JQypIUoL4IBxp4g17k6eHwsDLJqnwmdvuz7/A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uvTrvbV1; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uvTrvbV1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWZs5k6kz3c9G
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:14:29 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F4qZe95kW22YENlw8GIFcpq9pB6OotqAkpLy2FZH5+v5A2ZKD7Nd4IboY+K/a1YSXcXvgW8LnRzDclbta1B9pqsaZEifAEQ4ztqun6aF4BMRAeISDj2t48BoRwvI8uIPayFn7VEmOvZQskGe1ipKykaBFYiMP4QDROBrdVtnrouDy5M+uuKp5+gvcXOFj0dXPpAYkv47+W4HGI+8hdx2UPKGapCFtSpENvpBaKKECfJrSeXndlFP2h50kJrlH2O9a9yNfha1Qnyr7i2gmHTOJjpIVIRNKq+rbK/fxDobd+NYDNcpmm0NsSF/mmm1z5v7MseKJCwjGXlGnT1KGP+KBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cIckm+cXLGtOjFYe09Lq3ytxZE1Iu6GCnvSwkdsZqUw=;
 b=tPpAMZK38y5Ro98GxTR3He+ru2C276p9ezoBhQXzF+HfUDyTIgeZfEcENtOP0eeyd5Colv4Jndz21370yYjEbNNKbdziUL5jjKDAxgISRqAQSL5/7q0t+9g0uVukDhkF4OXJpwuxOnKyS7PvlsHNMZinKM/Z5HoJsTkqyk2oSPdMVDuP40ct/ihAQBQbfGUZHUTBcX6jh2XpnWVMxm2N1vTYkK3B527UYXHfODITKdt58g52DO6q/6o4b2eIphjALyIGkBshSOXvyb5rtIIlBlfjitieZT2n5/E6eHdymgOEFopjE49GfDG2Oqx5IrCGQIGCxjDxtbA+FDUZxULLSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cIckm+cXLGtOjFYe09Lq3ytxZE1Iu6GCnvSwkdsZqUw=;
 b=uvTrvbV1t5qAnBstXXlXb3ajt0y78JSRJiTznZN5KJk1dy7w0CT2PyY7+d0SlM5P6ND+csKiDQLLnnq5OBESE1qpay0n5hkE5s4tKQapFIktcjHUat0GgUoIgbJSkeqUrWP87RkQ6bBstci+LdwdtRqhCdKaMCRq1mKkAha2OPi2EAFwT0GQsjjRr0xSwXi/Bt1mVYArxYbOFKUEe4ijuMUhJ+34UloC7x3l39LZCR6OTU+UN9tr+gR4QDDVQUFGXffoTPDBOiTRuF3crGyb5DYpXxI4VfARjv4uLJ80Ftn+6RXK66lPE4B87WUoR7A/2/WtpdGGNrct/zudP+P+vA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AS5PR04MB11369.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:14:13 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:14:12 +0000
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
Subject: [PATCH v4 net-next 09/14] net: enetc: simplify callers of ntmp_query_entry_by_id()
Date: Tue, 15 Dec 2026 17:18:26 +0800
Message-Id: <20261215091831.3522881-10-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
References: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0202.apcprd04.prod.outlook.com
 (2603:1096:4:187::20) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AS5PR04MB11369:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5ba6b0cb-230b-405e-b635-134024df9e8c
request-id: 36b32e22-216d-413c-9f6e-08df5a8bc890
X-MS-Office365-Filtering-Correlation-Id: 36b32e22-216d-413c-9f6e-08df5a8bc890
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|19092799006|7416014|18002099003|22082099003|921020|10067099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261102123227099003|261026140227099003|261028144727099003|261102130727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	bS1oK2smQ/f7QIB8yCFHBUZ8PxxITNEpxsJqUIqi3Y5xlei57JL0/257RXJEv0zwhmdZ3fJsD6eN/PeFQiX361D6mFv1kVmFSIWWYA9R3adF2Bzpaz1vWwWfpU3ZxhfdkCBe+8SJxtyQ76ZQUqkwfJLVMGrjxPJBQOWkB8TYhawyhmSub8RpRqhmxZBSAZxhnSDfhdhRRJ2IOBWQR3sE6AJiC7XnCpxZHlWzF/1xU2wsoGw9JKosbzpxGSakpr7km87gWvt1AqsrjOjapVcjbyMrq7RZ8CIstAf3MlVfxmW8HkOG9csRlsGvIfPYhDjH0KGAtYKAE6SBh37hsE3SjLF3xX8YUCBPOxHF/5ByfkleqDWwK90Cn2+raNQYkZnkm4kbasXplxg+/ECxePiu696OYrQUmb7AXw+TcEs4uYdX5cePrfN197+DMhzoD5FC2ceLCUCvRTKrMqoXKogQ86NJpVqB4gUgT58KIjjCYkUrTPKiONB1kkKBklzpxjOZEuXSS9U8ifAMZftKEPUJI/mLHYnXvIgJWG34wFcpU1GMw/zt/sxnlS2zYSU2gb0NMhWA5uGD1J7wDIyTXDXVVVP0sBzPIPu/s7hUbcUvnC1/QNJ6vEFcWeChDda9ab/Z9Fk+DeKHjFXJJXU66L4n7HYcEmItDES7DQmhz71w7Lm4L2bN3jILvCS1/nZp9fpdsbSWDlOL+e9ZnevrXCTFpQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(19092799006)(7416014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261102123227099003)(261026140227099003)(261028144727099003)(261102130727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261021123027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8iSkCONLOIjHS31p+Cm9sgiKy/DVW8sNzEL+/LIwaq4t0oktqSsfnB4sGRO3?=
 =?us-ascii?Q?Sg9g9HRBfFpihbNY86bwXeNRX1YL8EI91NLoPSFP+2xS1E9RVduZnurRrcHq?=
 =?us-ascii?Q?A2HJziHVFi1W5o+n1/g+6lgqfopPIQpSWRQSamQHyVCNxMQbjkRd+7RnWSBo?=
 =?us-ascii?Q?ifhy2Sj7SZ58moo/KFf9zJPTjs19vQTb1C31VS0eQwLKA0RNYxPaAnJzq4Wp?=
 =?us-ascii?Q?OUlb6RuoJU6qu8s3ec+WPUDEHQaALwmW8GxGuWaFRZswRu1CEG4tZ5kZf07q?=
 =?us-ascii?Q?eBiN5FFL3CRK14y7STyyzmyzyyJiHYG1pGwcuxhDlBCCCIB5jc0AHAsx15g/?=
 =?us-ascii?Q?lWMHwz7KSMiCtwIOQY+8lQSauk/xITn7bNQRymxCvafnNoIkIfoYl90f4gE6?=
 =?us-ascii?Q?AxlTM2zrM2bBzqAbNMAc//ZuKvQV65oaVBc8yIknaGI0YmY+4UqaS+BaUmRX?=
 =?us-ascii?Q?iSu768TToGXoXeksZGtL1EmFEGftnoHnsqhG/j4wQqJGS2MpLPi/aTE57h72?=
 =?us-ascii?Q?IhONSdee3ZgK90gYMwOch3oKBJ9ihtQ0mQCxIpquCv9CkAqn0QBRtta4aUqv?=
 =?us-ascii?Q?ue7jDGYESJBY5jZRKbpRlTvnS+/5P712M2RgPT8o8A0DVT/oXxR6/rOSowcH?=
 =?us-ascii?Q?X883iNN7LUiRsNsLh8xGZK1nsQiC5azATQUFDgJ0BvCcECvX004ER4v3CfqZ?=
 =?us-ascii?Q?CS/iFzKXyLqA2VNSjbeMkwi1pKrw+L3mWGyt/Z/FbiGvvo3QSzf+ZqEVjE1v?=
 =?us-ascii?Q?+x2aglitzrH9lFlsEXARHUcZRtU4hG3uz8DgBuYC4uDDr0+fbrl0aQn/R/Nb?=
 =?us-ascii?Q?lI4oEKrEg1jJOKKHcRoQ7JtAVDT04NpmLe9PPaa40Vqk0KWyLqqh8xaoXenN?=
 =?us-ascii?Q?Qh0nrEltngEDeKLxzu/5m/y/YMDtMhqlXnc87mdJd2Sn2BFiLlbJ0xz3TUOe?=
 =?us-ascii?Q?TC+oREgzlZheGyjCiXQxGWiMgH++aI7HQJsbg7N4+ODJ1/D8BdlAqEd7o7YU?=
 =?us-ascii?Q?TB6ASDY6fwQ/FDBmhkU08MNu7aL2/4nkzkg/8jqkNZsfPFar38vVwuG3TlFN?=
 =?us-ascii?Q?GBZ4LoC/HL4sZNSQWhfUHk0xnFuIQu/Ctk9D1OhgjSX+6oH2CREU60Lo/Q/F?=
 =?us-ascii?Q?xgbqmk0DuFoGlVnTCJdTWt49WPlLJW5KmSL7pyNEKYY3nsEYFaJrS2JgXJRE?=
 =?us-ascii?Q?DSE+4rD4b1BYbwhsKwfOp8yIk2MQAykhf1yX9NY3y9rEsmOJ3DhqPi8DqCTs?=
 =?us-ascii?Q?b/dvo0oa9avIIv1lWX8PWkT1sK+nh7rbCskxcbP94GgUNFqzCU2M0lAmHet1?=
 =?us-ascii?Q?OhEQJXArM0R9AQ75qNmBIkA1jc4nmKwhclxR8KCaLP1BDi3BSPHC4704QlwM?=
 =?us-ascii?Q?HEAiKWEGuKipFVlG/PfGnwH+2jmTFrNG54g/TpkFrxD9OILAU/xHEezGivMa?=
 =?us-ascii?Q?f7/NP1tIDxEmf0WvhVdcedZKoDhIzvTRrODH7bwZLNU247T/mrNp5xYd78x6?=
 =?us-ascii?Q?dOD5v33RC0kElISPcoibOcUFhucwHGK+89jzmlvKtq4eJuyZis+2rkIR3vZt?=
 =?us-ascii?Q?fDaswhEIIPxMMyVgInT+ETRPzG9jXv+8/kUg+2mdMQE5px+E24YuA99gCq+4?=
 =?us-ascii?Q?7YcwabsrCLIX8LkSNd9gYvkqcVT6/trVnDWwEMn7iQ5UBnjOhKExUQBoYt+W?=
 =?us-ascii?Q?aZC7REU+QrZBkZj6V1dHyVphZicaEftDnFrDpAF11pqKUKO8W2ey2n4dj9eY?=
 =?us-ascii?Q?QsTbrQ4WgpIe1GW/MN9xCSxOM9vc5PNzbGPq2pB9KfxOz24H4Y8r?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36b32e22-216d-413c-9f6e-08df5a8bc890
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:14:12.3794
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 34bis90TyKjSkVsj0sPXegsLFZQ5ERvGoZ8zQuqwU8JWrvycUAJBfg+YyXD1ZPH4DT0Ql84Dxob1Vutbp7CKSK+Q2WyZ9P2RvVhmQkIch/olnpmdKgrXUebQQIcNK8y4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB11369
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Most NTMP tables can query an entry by its entry ID, and they follow
the same logic. The current ntmp_query_entry_by_id() still leaves the
table ops lookup, buffer allocation, request filling, CBDR locking and
response unpacking to each caller, so every query wrapper duplicates
that boilerplate.

Move this common handling into ntmp_query_entry_by_id() and take the
user, table ID, entry ID and entry data directly, so a caller only
needs a single call. The response entry ID is now read from the first
field of the response buffer, which lets the one-field struct
ntmp_cmn_resp_query be dropped.

Convert the MAFT query path to the reworked helper. More tables will
reuse it later.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 107 ++++++++++--------
 .../ethernet/freescale/enetc/ntmp_private.h   |   4 -
 2 files changed, 57 insertions(+), 54 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index ddb97f6009e51..0f539ce5136b5 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -740,48 +740,82 @@ static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
-static int ntmp_query_entry_by_id(struct netc_cbdr *cbdr, int tbl_id,
-				  struct ntmp_req_by_eid *req,
-				  struct netc_swcbd *swcbd,
+/**
+ * ntmp_query_entry_by_id - query an entry of a table by its entry ID
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry_id: the entry ID to query
+ * @entry: used to store the queried entry data
+ * @ua: update actions, some tables support resetting the statistics
+ * after the query, in which case the caller passes the update actions,
+ * otherwise 0
+ * @compare_eid: whether to compare the queried entry ID against the
+ * entry ID returned by the hardware. Only a table whose response data
+ * starts with the entry_id field can set this.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+static int ntmp_query_entry_by_id(struct ntmp_user *user, int tbl_id,
+				  u32 entry_id, void *entry, u16 ua,
 				  bool compare_eid)
 {
-	u32 len = NTMP_LEN(sizeof(*req), swcbd->size);
-	struct ntmp_cmn_resp_query *resp;
-	int cmd = NTMP_CMD_QUERY;
+	u32 req_len = sizeof(struct ntmp_req_by_eid);
+	int cmd = ua ? NTMP_CMD_QU : NTMP_CMD_QUERY;
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
-	u32 entry_id;
+	__le32 *resp_eid;
+	void *buf;
+	u32 len;
 	int err;
 
-	entry_id = le32_to_cpu(req->entry_id);
-	if (le16_to_cpu(req->crd.update_act))
-		cmd = NTMP_CMD_QU;
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(req_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
 
-	/* Request header */
-	ntmp_fill_request_hdr(&cbd, swcbd->dma, len, tbl_id, cmd,
+	len = NTMP_LEN(req_len, ops->resp_query_len);
+	ntmp_fill_crd_eid(buf, version, 0, ua, entry_id);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, tbl_id, cmd,
 			      NTMP_AM_ENTRY_ID);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, swcbd);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
 	if (err) {
 		dev_err(cbdr->dev,
 			"Failed to query entry 0x%x of %s, err: %pe\n",
 			entry_id, ntmp_table_name(tbl_id), ERR_PTR(err));
-		return err;
+		goto unlock_cbdr;
 	}
 
 	/* For a few tables, the first field of their response data is not
-	 * entry_id, so directly return success.
+	 * entry_id, so skip the entry ID check.
 	 */
 	if (!compare_eid)
-		return 0;
+		goto unpack_resp_data;
 
-	resp = (struct ntmp_cmn_resp_query *)req;
-	if (unlikely(le32_to_cpu(resp->entry_id) != entry_id)) {
+	resp_eid = buf;
+	if (unlikely(le32_to_cpu(*resp_eid) != entry_id)) {
 		dev_err(cbdr->dev,
 			"%s: query EID 0x%x doesn't match response EID 0x%x\n",
-			ntmp_table_name(tbl_id), entry_id, le32_to_cpu(resp->entry_id));
-		return -EIO;
+			ntmp_table_name(tbl_id), entry_id,
+			le32_to_cpu(*resp_eid));
+		err = -EIO;
+		goto unlock_cbdr;
 	}
 
-	return 0;
+unpack_resp_data:
+	ops->unpack(buf, entry, false);
+unlock_cbdr:
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
 }
 
 int ntmp_maft_add_entry(struct ntmp_user *user,
@@ -795,35 +829,8 @@ EXPORT_SYMBOL_GPL(ntmp_maft_add_entry);
 int ntmp_maft_query_entry(struct ntmp_user *user,
 			  struct maft_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_MAFT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	void *buf;
-	int err;
-
-	ops = ntmp_get_maft_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->resp_query_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	ntmp_fill_crd_eid(buf, version, 0, 0, entry->entry_id);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = ntmp_query_entry_by_id(cbdr, NTMP_MAFT_ID, buf, &swcbd, true);
-	if (err)
-		goto unlock_cbdr;
-
-	ops->unpack(buf, entry, false);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_query_entry_by_id(user, NTMP_MAFT_ID, entry->entry_id,
+				      (void *)entry, 0, true);
 }
 EXPORT_SYMBOL_GPL(ntmp_maft_query_entry);
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index c356060a17bb9..3b16429708653 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -69,10 +69,6 @@ struct ntmp_cmn_req_data {
 				 ((a) & NTMP_QUERY_ACT))
 };
 
-struct ntmp_cmn_resp_query {
-	__le32 entry_id;
-};
-
 /* Generic structure for request data by entry ID  */
 struct ntmp_req_by_eid {
 	struct ntmp_cmn_req_data crd;
-- 
2.34.1


