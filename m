Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4295606A685
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bPSp2JqM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCD94lz4z2xyB;
	Fri, 18 Dec 2026 14:04:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797563049;
	cv=pass; b=jr5eBNAhpt8gw2gKfbbFtR1m4yORdeS2TndZIqhH3TpOGdgDG+DXfBNFSaNWOW9tgWcSJHO6fm7Cm8bX+KPHUazCRPuYiFcjwR899eDajDrnkyEldC1G131yVFOX4yVkPndUzR0o3RX9OW7RorP5ypX4apuoT8+lhQhQ2CX5n539tBhM/JuVNTzvk6g5TJQc4Bae/YJluOQkK8smGoXLGiS8unUcQyxdXBCkZ8l232Rw2SelvHSfqk05u+njmmllBV41c1sG+ROZXUwrRAqh1s7+oIFnOf2gNkl21qKCVNsrqWQTCWRQQJiLFws2dAgYuc4VZyKY87TkIsJB+pp9WA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797563049; c=relaxed/relaxed;
	bh=swKjdUPqojUYg2iAHIDAK4uM+UA1ckEqwxnG2cfJNug=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=HX0tf7Zeg76ec68UWdOI3E1ImSdxVa4aGyba+/xWWrVWY+cqKRi7xmq2rJg4qwx3SaOVKlkmOctCxGOCcfGUE5+ZXNUzWDjCCkfQIa8VJdIhyRgzmhDqvHn6RwsXEgsvr2HdcSJOc/RbGtJsys2efRQlC/lDDHx7CdiP8yOtgAUGSuhIEE91fi4QH9KivcKWFfl3EqowS1kvN7C2qIXZ9uuqyjrFStCb/AWog9QlptCGeAa7vIEsyJS5a3mnjGP0xJC74tOh8Afem3deDe3bKys/AWeHix46ShRKlJYfnGVncPjct435MTvi8eIMeDjbjUYL4GdaWhJ7kr7gsCRzGw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bPSp2JqM; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bPSp2JqM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCD82GqDz2xSF
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:04:08 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ebxaR1lyxjkmGaIOIqhsmD3cpP0ndtmTnF3SBmANnwLSBZGuGj2Vi4StQ5qCoZi1OFSDlp/YArbMJlipCByKNyqZESsieeMhhMj1lTfHAxvXSXYPeGWxeXQ/45zSfWToJLlq0aNSFGBfhIW6NmcLN01d2+2RTOUfvvQYyCDqxThRxNEW1NqcS1Uw/pdmYSykE0+Y0yFCzVoBXSuZ+JVCB9gd2hmi0WilyZ2HOKHQAkQm8Lz7UgnxgykV8s8shzNLbwVw/VPIxwn2PJA52W55nNI4XS+KKecR5e38bIO85PsPhA44jP2Vg83SDHhxKYBV30KTV16OWT6HBdEqbn4L9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=swKjdUPqojUYg2iAHIDAK4uM+UA1ckEqwxnG2cfJNug=;
 b=gp2Ftf1zJPSI48oxnK2/0nvXFduy2xA1insCTv0L86aFWH20t2S4CiMQBNDRQw3Aq/1AP35fEuycg0x8yBw7bnAy3YYmduASW51sIC4C+tnehjIY4FmqC7+gXH7S7sWOdOEgTxeEwt+Xgkpt29jxXOctu+Uvr5NTqZRL6fupf3pnHwXp+ZijveU6xJIowaAxu+8yr0FFRv/3ePT8l443zZjVzZKD3CYDhvOveAatTilIQBxlb4TzXL0kjap/GIpWQjyn1IKL+6re4IQGrW1PxWzqEfmo2F9VqT8d0z41kfEisoWoJyT3SOxB0xfQdt6EGP/nv8Y9Gr8hPF3ptZZ9Yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=swKjdUPqojUYg2iAHIDAK4uM+UA1ckEqwxnG2cfJNug=;
 b=bPSp2JqM9HIJbTWkpi91731PYZE299PMSoHaPMPfpqqjkStKZk8AUKbscqd6VRKAIOS+4remXFN6lotjbwnrN7VnvBopBjUyhMSKnuTpb0fsfuwCvz8nkE38jdKkmhgdDZ4rFpuV+dImRfWEd1R7A8UtTBHlW4E3XKcRsOSIBlFdzxuj0N5X7Sf6g5hCunM0o3F55RDqlzfR2gXATSK2PC0FrNzisd6xhhSjVZg3jqhTDu2OwoSzIPltyBcCbyuOFdgVLlYGYNrSUAcZpjAZ4SRogFSE6l8zKb8u1S7Ytr0K0BRv1oUy93pB1HXd5EP3EkAh5rn5PEXE0zKgY8DAOg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by PA1PR04MB10368.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:03:47 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:03:46 +0000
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
Subject: [PATCH v5 net-next 01/14] net: enetc: use an ID-indexed array to track NTMP table versions
Date: Fri, 18 Dec 2026 11:08:28 +0800
Message-Id: <20261218030841.2664848-2-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0137.apcprd02.prod.outlook.com
 (2603:1096:4:188::17) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|PA1PR04MB10368:EE_
X-MS-PublicTrafficType: Email
client-request-id: 861313a5-9d79-4854-83f2-c3cbae6b7eeb
request-id: 527d909f-bdf5-4d4d-c081-08df5cb38847
X-MS-Office365-Filtering-Correlation-Id: 527d909f-bdf5-4d4d-c081-08df5cb38847
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|376014|7416014|366016|1800799024|11063799006|56012099006|261009223027099003|921020|18002099003|22082099003|261026140227099003|261102123227099003|261102130727099003|261026121527099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WFQOSUcqK6/lhbX+K/emRakESkI5rVpA+9rBT/jyw8pDJPtpQp/EQcTHkFMR+tyKA0WycgFCycXGH1FPXtcwhZGnLYN3sLmioQ8pWUovD9elLURtmpkRiwPeiIow4FJUjW7S6AFmtsuve5i7cPbl9lCcvdoP4Ui9cnTzE53hXbJSsciiTHLTL40yajNfVJtAdLYZU6KgUJBZQw/rge9ge4iJgOODSXdxjDREVFMtWEIpIRUOZRYJoR9ArSqLiLMTZkYL7lSlVtmKUhRLvCuh8FJH15To45DGEq0bGw6Oo+zPJjcisTUw1sfKX5k9bHn0Z5Xe7IjDxm3/N8H390uh5fzPfFyY27RP/x3A2jh3ve/HcmWHv5WMNuy+l+awabtOjMDHWDzs1GwHXhooBX5SaL2webd1F2o5FGwTqtBSqfh3SHz7w3D3iEbsc6sNq3VJMrZFgY9LJrCZpEpqsMhknN9C9FOR+w0LC0eAN/HpR/pQU74slGCjAb0CgfrioTRco4AQz7RGncGUQKNah4SXqILXKUF1fkkBieHg9iTaAr9UgI20JKWfCe0r29mMMfXZOoYToGNOlodtxm2OAr1FREChVern92qWkJ2W78SZvKlsMc5NYpQdnBfkrPz37WGBTwakNXub7AuBRfIAyPT/rAJnlcCn5/cHBvx/adAm1hZAwCiA5uUNnGMSicYxXs/7eeGztWPA9fO7JHFYapvpMA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(376014)(7416014)(366016)(1800799024)(11063799006)(56012099006)(261009223027099003)(921020)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261102130727099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SnmVaKZlhN/7OCedCe5TuVx/OguxusAS7P4GqFemGfZNgOdnjqcRfm068bxZ?=
 =?us-ascii?Q?GgoJPFINytXIZMeteJLPbFmyD4rsu3vUUyxnszje9d2WqXMB92Ht7U70hbuo?=
 =?us-ascii?Q?pk/jSQWZwULoZjiCBKuc5Lx4NNs7NAYuY9vBBo6qk0P03knTlAxMwy5po3jI?=
 =?us-ascii?Q?M1voQR7CoO2mkP3K835zPGespZihiBYfYp1zNQG0GXe/vvreBw5jkKQhZi1v?=
 =?us-ascii?Q?F4ZAxN9Nsg1zAPJcBonBvoEcHH3zdis33zyT0kUObUESfdKnMt0TKikcyE9g?=
 =?us-ascii?Q?JYz1YKUjsik9BkpPQhLtx6YBFO0d0L0QzTu1sW+yrPonHgvm8lByhxYmjJv6?=
 =?us-ascii?Q?mAEtD4sqBVmob7m/Fy+57MCQ4OfEIIgRTgwJc26TebqUFfv9V2iYrUo1Dh5B?=
 =?us-ascii?Q?gdwGq+qErW2Oa7HqJ4XjHEAGeFrc8JE4MhR5wvNoVfP+bLokVcJJxgo30CHe?=
 =?us-ascii?Q?BlQcAAIeVOsrSV8ofbdoXlizQhi3MamNL4POry5b12SBPuFJAKRDRdQzsmCM?=
 =?us-ascii?Q?jP3MO7ydNi1uszj5t4iqPRc+yf2xcCbhn0c38r1Bf7z03PoYRfqM8DIpuqVN?=
 =?us-ascii?Q?LmngL3ofwyKD7qmxSH6PhkrfCuG8mzHlveM0OcXOYa9hJlmAY1t5CL5+vgME?=
 =?us-ascii?Q?cFDykLg2SaMbDWwc52Wl6o8OkIPcdpdujyWsyPcamwwvqZbMEuP4eM5f5UF+?=
 =?us-ascii?Q?CwZltSdPHo9/VprHeojkMCiTt6J/tQNFO9+hmrYPFxH+bZjN3mHEaQzh3Zw2?=
 =?us-ascii?Q?GQQRK4ut4WGNN0sljbNxzFKR0qQexExS9eGQrhgkIUKyWL37iSwDsD9VZ/IR?=
 =?us-ascii?Q?b1qqJVqZ9RJnSQX0BKZxBTucdMLS/kOOCRtiEXV+If5HTk7MOP/uGyr+tIcy?=
 =?us-ascii?Q?ry4vIkJ22p3z7iLCRDFuceJpCQUMADCn205I2qDIJSiMa8o8IcTJBwhMKxRd?=
 =?us-ascii?Q?Qd5vo1UBle300KXx1WRvcv81huq7fpr8aTuZvuDoDM6v/uj+/Edp/aHNBFXG?=
 =?us-ascii?Q?yONnvhg8nRCVphNCHsO0SpDEeta+N+iMALlvnST96V+nkKV59V5BmaaI1/9Z?=
 =?us-ascii?Q?9oBmkK1Kwowg/1M9a9tyGZSJ7SHlWJsy6GCCimWqiunMwik9GYCho94WvoNU?=
 =?us-ascii?Q?8WsOPWMFLfcy415zNvKWf9JzSTQkYtACT5BIwm6ObTTBrXQXgQpFe4lr9le4?=
 =?us-ascii?Q?ly98W3RIuB+AgHZ1pXuYMgamYXMYLDitE7J6bJThy5kNYdjZMXPzmoTAIwgb?=
 =?us-ascii?Q?yTaaeuJ+fG5Ur+wb4sPErryYQ42Bildyp4snIq9gQgjnppTUPk556lnSoUhd?=
 =?us-ascii?Q?GXTLFezzK8MVAGB781E2Ol9F2+9EUy3ey6M16rZ3axBC2IrFoCLmHrGk2Xw0?=
 =?us-ascii?Q?QR0PjVJNnXiJoMbrhCCFy6SSRq5T5HM4oAidQHu4kBhuAkwH4ZQ0zaxmiWSY?=
 =?us-ascii?Q?qAJs7jO2GwgOAzbddPr0IdrHS/1usafkPv4IRv3xXGvwLG2D5LyubMpIP37+?=
 =?us-ascii?Q?kGyCrIuSOzylZQjHImD3Skk1uEUlMSyMm96lXrymFBWV0dCGzRy7PUrUeOWH?=
 =?us-ascii?Q?IXAF9Jpkpn4aoEl+971xnUs1vYlKItHf3wFw0HuuCmOPcSMvf799C1d3e5S9?=
 =?us-ascii?Q?EcA0vEvthTCbLDTMMjbC/UZDDaBBCJrhdG/S5TU77Muy2LNMkaL0+HXVuitS?=
 =?us-ascii?Q?WXOL9XLPURY/MJtxBHg5xTrxX2dGCkERZfXt45B8FEtgqoBBqCYOHa0q+yo/?=
 =?us-ascii?Q?D6JU/pqFEPiGcnoDQhrO+tPitAQOlzJt33aB9qSlutoAQ1w2us3C?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 527d909f-bdf5-4d4d-c081-08df5cb38847
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:03:46.8377
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tliKaBwOhjxdW7dGsHGXduvTp+aYi5pIx+QZNEiVfH/0c7R6otKrtKll8DOs2wREANsbsOeWTYhTEjInO8wpZx4U7Uy2aBnreoGmXgIxsGwL8YMwc78x/Q+DhwGI49YW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10368
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

The NTMP table versions are kept in struct netc_tbl_vers, one named u8
field per table, while the table IDs are duplicated as private macros
in ntmp.c. Callers must pick the right field by hand, and the version
has to be passed around even though the table ID is known.

Move the table IDs into enum ntmp_tbl_id and replace the per-table
fields with a single u8 tbl_ver[NTMP_TBL_ID_NUM] indexed by table ID.
Update the call sites accordingly and drop the redundant tbl_ver
argument from ntmp_delete_entry_by_id(). And document that new table
IDs must be inserted in ascending numeric order so that NTMP_TBL_ID_NUM
remains one past the largest ID and covers all table IDs when used as
the array size.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              |  2 +-
 .../net/ethernet/freescale/enetc/enetc4_pf.c  |  2 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 67 ++++++++-----------
 include/linux/fsl/ntmp.h                      | 25 ++++---
 4 files changed, 45 insertions(+), 51 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 1bc769ecf9324..e71c481f13b6a 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -397,7 +397,7 @@ static void netc_init_ntmp_tbl_versions(struct netc_switch *priv)
 	struct ntmp_user *ntmp = &priv->ntmp;
 
 	/* All tables default to version 0 */
-	memset(&ntmp->tbl, 0, sizeof(ntmp->tbl));
+	memset(ntmp->tbl_ver, 0, sizeof(ntmp->tbl_ver));
 }
 
 static int netc_init_all_cbdrs(struct netc_switch *priv)
diff --git a/drivers/net/ethernet/freescale/enetc/enetc4_pf.c b/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
index 97f0ccb6b6ecb..2a9675e898ace 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
@@ -470,7 +470,7 @@ static int enetc4_init_ntmp_user(struct enetc_si *si)
 	int err;
 
 	/* For ENETC 4.1, all table versions are 0 */
-	memset(&user->tbl, 0, sizeof(user->tbl));
+	memset(user->tbl_ver, 0, sizeof(user->tbl_ver));
 
 	err = enetc4_setup_cbdr(si);
 	if (err)
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 0d83f0c9dc6ee..1fb7aa7a6e62e 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -18,16 +18,6 @@
 #define NTMP_BASE_ADDR_ALIGN		128
 #define NTMP_DATA_ADDR_ALIGN		32
 
-/* Define NTMP Table ID */
-#define NTMP_MAFT_ID			1
-#define NTMP_RSST_ID			3
-#define NTMP_IPFT_ID			13
-#define NTMP_FDBT_ID			15
-#define NTMP_VFT_ID			18
-#define NTMP_ETT_ID			33
-#define NTMP_ECT_ID			39
-#define NTMP_BPT_ID			41
-
 /* Generic Update Actions for most tables */
 #define NTMP_GEN_UA_CFGEU		BIT(0)
 #define NTMP_GEN_UA_STSEU		BIT(1)
@@ -323,8 +313,7 @@ static const char *ntmp_table_name(int tbl_id)
 }
 
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
-				   u8 tbl_ver, u32 entry_id, u32 req_len,
-				   u32 resp_len)
+				   u32 entry_id, u32 req_len, u32 resp_len)
 {
 	struct netc_swcbd swcbd = {
 		.size = max(req_len, resp_len),
@@ -338,7 +327,7 @@ static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 	if (err)
 		return err;
 
-	ntmp_fill_crd_eid(req, tbl_ver, 0, 0, entry_id);
+	ntmp_fill_crd_eid(req, user->tbl_ver[tbl_id], 0, 0, entry_id);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(req_len, resp_len),
 			      tbl_id, NTMP_CMD_DELETE, NTMP_AM_ENTRY_ID);
 
@@ -413,7 +402,8 @@ int ntmp_maft_add_entry(struct ntmp_user *user, u32 entry_id,
 		return err;
 
 	/* Set mac address filter table request data buffer */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl.maft_ver, 0, 0, entry_id);
+	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_MAFT_ID], 0, 0,
+			  entry_id);
 	req->keye = maft->keye;
 	req->cfge = maft->cfge;
 
@@ -446,7 +436,7 @@ int ntmp_maft_query_entry(struct ntmp_user *user, u32 entry_id,
 	if (err)
 		return err;
 
-	ntmp_fill_crd_eid(req, user->tbl.maft_ver, 0, 0, entry_id);
+	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_MAFT_ID], 0, 0, entry_id);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = ntmp_query_entry_by_id(cbdr, NTMP_MAFT_ID, req, &swcbd, true);
@@ -466,8 +456,8 @@ EXPORT_SYMBOL_GPL(ntmp_maft_query_entry);
 
 int ntmp_maft_delete_entry(struct ntmp_user *user, u32 entry_id)
 {
-	return ntmp_delete_entry_by_id(user, NTMP_MAFT_ID, user->tbl.maft_ver,
-				       entry_id, NTMP_EID_REQ_LEN, 0);
+	return ntmp_delete_entry_by_id(user, NTMP_MAFT_ID, entry_id,
+				       NTMP_EID_REQ_LEN, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_maft_delete_entry);
 
@@ -490,7 +480,7 @@ int ntmp_rsst_update_entry(struct ntmp_user *user, const u32 *table,
 		return err;
 
 	/* Set the request data buffer */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl.rsst_ver, 0,
+	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_RSST_ID], 0,
 			  NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU, 0);
 	for (i = 0; i < count; i++)
 		req->groups[i] = (u8)(table[i]);
@@ -529,7 +519,7 @@ int ntmp_rsst_query_entry(struct ntmp_user *user, u32 *table, int count)
 		return err;
 
 	/* Set the request data buffer */
-	ntmp_fill_crd_eid(req, user->tbl.rsst_ver, 0, 0, 0);
+	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_RSST_ID], 0, 0, 0);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(sizeof(*req), swcbd.size),
 			      NTMP_RSST_ID, NTMP_CMD_QUERY, NTMP_AM_ENTRY_ID);
 
@@ -584,7 +574,7 @@ int ntmp_ipft_add_entry(struct ntmp_user *user,
 	 * the entry. The STSE_DATA is not present in the request data for
 	 * 'Add' operation.
 	 */
-	ntmp_fill_crd(&req->crd, user->tbl.ipft_ver, NTMP_QA_ENTRY_ID,
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_IPFT_ID], NTMP_QA_ENTRY_ID,
 		      NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU);
 	req->ak.keye = entry->keye;
 	req->cfge = entry->cfge;
@@ -623,9 +613,7 @@ int ntmp_ipft_delete_entry(struct ntmp_user *user, u32 entry_id)
 {
 	u32 req_len = sizeof(struct ipft_req_qd);
 
-	return ntmp_delete_entry_by_id(user, NTMP_IPFT_ID,
-				       user->tbl.ipft_ver,
-				       entry_id, req_len,
+	return ntmp_delete_entry_by_id(user, NTMP_IPFT_ID, entry_id, req_len,
 				       NTMP_STATUS_RESP_LEN);
 }
 EXPORT_SYMBOL_GPL(ntmp_ipft_delete_entry);
@@ -657,7 +645,7 @@ int ntmp_fdbt_add_entry(struct ntmp_user *user, u32 *entry_id,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, NTMP_QA_ENTRY_ID,
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], NTMP_QA_ENTRY_ID,
 		      NTMP_GEN_UA_CFGEU);
 	req->ak.exact.keye = *keye;
 	req->cfge = *cfge;
@@ -715,7 +703,7 @@ int ntmp_fdbt_update_entry(struct ntmp_user *user, u32 entry_id,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, NTMP_GEN_UA_CFGEU);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, NTMP_GEN_UA_CFGEU);
 	req->ak.eid.entry_id = cpu_to_le32(entry_id);
 	req->cfge = *cfge;
 
@@ -747,9 +735,7 @@ int ntmp_fdbt_delete_entry(struct ntmp_user *user, u32 entry_id)
 {
 	u32 req_len = sizeof(struct fdbt_req_qd);
 
-	return ntmp_delete_entry_by_id(user, NTMP_FDBT_ID,
-				       user->tbl.fdbt_ver,
-				       entry_id, req_len,
+	return ntmp_delete_entry_by_id(user, NTMP_FDBT_ID, entry_id, req_len,
 				       NTMP_STATUS_RESP_LEN);
 }
 EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_entry);
@@ -785,7 +771,7 @@ int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, 0);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, 0);
 	req->ak.search.resume_eid = cpu_to_le32(*resume_entry_id);
 	req->ak.search.cfge.port_bitmap = cpu_to_le32(BIT(port));
 	/* Match CFGE_DATA[PORT_BITMAP] field */
@@ -857,7 +843,8 @@ int ntmp_fdbt_update_activity_element(struct ntmp_user *user)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, FDBT_UA_ACTEU);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID],
+		      0, FDBT_UA_ACTEU);
 	req->ak.search.resume_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
 	req->ak.search.cfge.cfg = cpu_to_le32(FDBT_DYNAMIC);
 	req->ak.search.cfge_mc = FDBT_CFGE_MC_DYNAMIC;
@@ -910,7 +897,7 @@ int ntmp_fdbt_delete_ageing_entries(struct ntmp_user *user, u8 act_cnt)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, 0);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, 0);
 	req->ak.search.resume_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
 	req->ak.search.cfge.cfg = cpu_to_le32(FDBT_DYNAMIC);
 	req->ak.search.acte = act_cnt;
@@ -961,7 +948,7 @@ int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, 0);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, 0);
 	req->ak.search.resume_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
 	req->ak.search.cfge.port_bitmap = cpu_to_le32(BIT(port));
 	req->ak.search.cfge.cfg = cpu_to_le32(FDBT_DYNAMIC);
@@ -1015,7 +1002,8 @@ static int ntmp_vft_set_entry(struct ntmp_user *user, u16 vid, int cmd,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.vft_ver, 0, NTMP_GEN_UA_CFGEU);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_VFT_ID],
+		      0, NTMP_GEN_UA_CFGEU);
 	req->ak.exact.vid = cpu_to_le16(vid);
 	req->cfge = *cfge;
 
@@ -1101,7 +1089,7 @@ int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.vft_ver, 0, 0);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_VFT_ID], 0, 0);
 	req->ak.exact.vid = cpu_to_le16(vid);
 
 	/* Request header */
@@ -1150,7 +1138,7 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, u32 entry_id,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl.ett_ver, 0,
+	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_ETT_ID], 0,
 			  NTMP_GEN_UA_CFGEU, entry_id);
 	req->cfge = *cfge;
 
@@ -1220,8 +1208,8 @@ EXPORT_SYMBOL_GPL(ntmp_ett_update_entry);
  */
 int ntmp_ett_delete_entry(struct ntmp_user *user, u32 entry_id)
 {
-	return ntmp_delete_entry_by_id(user, NTMP_ETT_ID, user->tbl.ett_ver,
-				       entry_id, NTMP_EID_REQ_LEN, 0);
+	return ntmp_delete_entry_by_id(user, NTMP_ETT_ID, entry_id,
+				       NTMP_EID_REQ_LEN, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_ett_delete_entry);
 
@@ -1247,7 +1235,8 @@ int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd_eid(req, user->tbl.ect_ver, 0, ECT_UA_STSEU, entry_id);
+	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_ECT_ID], 0,
+			  ECT_UA_STSEU, entry_id);
 
 	/* Request header */
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
@@ -1284,7 +1273,7 @@ int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
 	 * which is maintained by the hardware. The BPSE_DATA is not present in
 	 * the request data for 'Update' operation.
 	 */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl.bpt_ver, 0,
+	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_BPT_ID], 0,
 			  NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU, entry_id);
 	req->cfge = *cfge;
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 764ef28926085..57c4016c98fa0 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -30,15 +30,20 @@ struct netc_cbdr_regs {
 	void __iomem *lenr;
 };
 
-struct netc_tbl_vers {
-	u8 maft_ver;
-	u8 rsst_ver;
-	u8 fdbt_ver;
-	u8 vft_ver;
-	u8 bpt_ver;
-	u8 ipft_ver;
-	u8 ett_ver;
-	u8 ect_ver;
+enum ntmp_tbl_id {
+	NTMP_MAFT_ID		= 1,
+	NTMP_RSST_ID		= 3,
+	NTMP_IPFT_ID		= 13,
+	NTMP_FDBT_ID		= 15,
+	NTMP_VFT_ID		= 18,
+	NTMP_ETT_ID		= 33,
+	NTMP_ECT_ID		= 39,
+	NTMP_BPT_ID		= 41,
+
+	/* Keep table IDs in ascending numeric order so NTMP_TBL_ID_NUM
+	 * is one past the largest ID and can be used as the array size.
+	 */
+	NTMP_TBL_ID_NUM,
 };
 
 struct netc_swcbd {
@@ -70,7 +75,7 @@ struct ntmp_user {
 	int cbdr_num;	/* number of control BD ring */
 	struct device *dev;
 	struct netc_cbdr *ring;
-	struct netc_tbl_vers tbl;
+	u8 tbl_ver[NTMP_TBL_ID_NUM];
 
 	/* NTMP table bitmaps for resource management */
 	u32 ett_bitmap_size;
-- 
2.34.1


