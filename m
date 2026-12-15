Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB88606A32E
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wSChc27N
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWZw3m4tz3c9G;
	Tue, 15 Dec 2026 20:14:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326072;
	cv=pass; b=N/3a1BwmD/qBqA7VJSTBGJzvCM7QbytEUNw6jFFTShfvoZ45f5ANKmCOYqFiHlAG5VU2HUGk4ROnWZOaRrWpEuELUVKX7nqwDcT7PmbXD6fj25XYlnVc1en1JPd4R7kkczvawrCGFuN3Bx2OJlF5N0KidP1tCP0G7QFb1zIZPlGc0hHMOw8okTYSDSxalCyOWiSeLFF8L4GeXb0JUncuKkuXI1AWYNhdjXuMgTyvizA4YdIiuCxS5jU1jS0isf3de8amso9dty/LAMrwMsP9wTYW0jOG7GEcsd4ihe9Is94sduyxH5m9I+ifvEg+2K85dlBM2PpNzntAX/L1fWvFyw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326072; c=relaxed/relaxed;
	bh=8YxekLhtmtcobCUa3E4+hpuKB1NbLmvIPhJQh+e3usE=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=mR9hY60c6jwGG9n+Pbfai7mTpD0xIozFDP6m7B44869pH81riYU7dp+VuJWzJHPbdxILSxn/v9BsCnuhLUgqN3YvgMt0cOX/3yyLVTDB/J6hMG5NSfOz5EK4f3TfCk1pB2X/a4Lj4Acu84NWZFAzXKLcx8LNTzBq8D6BYP0GTX8TYU/Vp8503ABgIOd4jrkQvbqcWIz38gDDYJl3OWR8iz+HshOS800dStS+QfOOINuUmMuJwLB7MZ+pi8KHWRb5SXZvhWCQuNF67qWqIhpUlkQ5QDoR+3VpeK2fkKZD0oHwG9kn4F99DXO9uaQVo0fCNOKXB9u7x+moEGYAb64Ccg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wSChc27N; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wSChc27N;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWZv35f1z3cgh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:14:31 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wmZ/WEyALuzjlaMD6zPDZO1vXAf99GmHX57iAL+WLKAMB2VJDpDlyiQaSRgVkJrERam4MXSS/AbL/P5kSjvVpn79yCcHnACsLRoh+cA5W391nlQgJesjlglPvC+e0IHDslorb6oC/ieP9WDsfjA/+2Nw1vD+Dc9BMLQrcWbMtro6GVWA0+KK9/2U2dVGJFJH9n41ICNPMze6Jhw5np5JOMX3dWI3VfZlbWuqTXAU1XKbSac4hqS8OeyzdS9jMzEuUhNj8sju9WKUvkmNHUQTOwAW8qqbhcd7HzgdudNHdeBiJG3MbEMVafu8M7RJn8mU7ujnh7U+C27PWYbLyyR8wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8YxekLhtmtcobCUa3E4+hpuKB1NbLmvIPhJQh+e3usE=;
 b=m9JT3/qON5B0Vck1dDTgFjXhyLxCCDqJk1/8+yJ+JBftyQHmimfrn6bc4qqtCZg7D8xCbzPQDKj6hFyx5v/NFoIO7fiXuTE8jk7SuNJzv3heIaLBxUEcl5+mdTiuXzXlK6sJahiwnhlcTxnvyV8YUH1/4RWMIFp8GJZtD4/FR/1xr7bmCxtNUEXeXRs775mY7aG/gu1KbKSntVau9zLgqzsTFq9vb/vXUZX87mL7yOY5tSwNznDI2VLFmYVe9KGewrzGAR+5sTNWYKd05b9t/dJsnCzX+8Zv4naKCiC7s+cF26OzQuaZu3mbBs5LGsGSupb6cdSIi1sBzr+KkPhdbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8YxekLhtmtcobCUa3E4+hpuKB1NbLmvIPhJQh+e3usE=;
 b=wSChc27NxB0zHtBMg8Dsfi8jHEfpOl9hFPPGwKsJOwveza2txVsp2ldUVSEke6wWmkN0VRHRHAzl+HpvuuCriROhP7cwfC04iiXeH6Ajl4MPjRZ2BkWfWYIeA2hzh39N2Hwxcx9cTHdrMBVwgiFB+Eg447u739lgWTDTPMbt/iFh+QjMEIrlN0YqNYM4DPRLAOTBoaNs/9QiaAXAQqUof0MhjWjVWrTcHYzNgaJ9ES9DrZa9HD7cWajCXJKG/gizAJup+zCMUiCDGyGWjG+EBwJOGTboi0m049PYiLvYBnW3r6KJc8y6PZzxbs+4dhiU6TGzt3mY59SbOaccbYQnRQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AS5PR04MB11369.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:14:25 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:14:25 +0000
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
Subject: [PATCH v4 net-next 11/14] net: enetc: share NTMP add and update handling by entry ID
Date: Tue, 15 Dec 2026 17:18:28 +0800
Message-Id: <20261215091831.3522881-12-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
References: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0018.APCP153.PROD.OUTLOOK.COM (2603:1096::28) To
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AS5PR04MB11369:EE_
X-MS-PublicTrafficType: Email
client-request-id: ee2deba4-b629-4c0e-9cd9-1001a9dce4d9
request-id: 07aacd87-e2d2-4e1e-512d-08df5a8bd021
X-MS-Office365-Filtering-Correlation-Id: 07aacd87-e2d2-4e1e-512d-08df5a8bd021
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|19092799006|7416014|18002099003|22082099003|921020|10067099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261028144727099003|261102130727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	xVAfcYFzRAcDT9IdOElaDzC7GgWq8s5R9mmgIyfVt4bGrzVSyHudzIsox3FMsJRQXobykPqlsXnOL/uFEzVD79L3OuQdBOX6OT0QS4Qf+9B38D7HgwaH9/NzA+4uNmwM59WuyQftaGyJyGlRloOD8C6sA8J+/srE3aK38Vkvr8cWOwyugC0BJx1UHIiUIsdDwgFDs2qsBAg1QdRathPT2hKaGhqCz/GGy/MTllUweg8j1rUrOAt6G3vO9VlpfuaMCi/BwT40pOt/1rKDXxBea31lJ6BKBi1O8OH/H9+uIqqDsDuu1lAgMj0809Z+7w73iQyQxgdY9Vy4wF7j4jnUt/XlKkgb/rXrb5x3YNubBto1VpEqUpMLI3heqNDtm+K9fZaIF4mW56vtDtjWng7gRv8oaBk29Tkd8eSSXqGo1J59fB57rwkgnOZXuWudUhPwkgp7G8BnB4LelEUCGJu07I4Oifj0PhlwE0nPv43VHN3ZHFrHCTYmYkXFp5YYrt2ulcnVrhiT1UwZdVntZxj5Ou5Rt/fmVkGZEuTy00GtcXx2rfengGbo0Yn6+fyv8NvcutPb83jJawTKMlriEQ2k4KeovW22fKIhv6Imj7Q4UmdDaeJz3P8pOdg2A+nSMkxBzTJ/8aJk89PYUi5q+ocxKEmEx/NRd7Yd7T0I7M818eaCVMcbwzbENaD8nx9DnAgMEMAeM9TNW6J2JdBeWp3vAw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(19092799006)(7416014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261028144727099003)(261102130727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261021123027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/VH6nPl95Knqr85+DSXuD3JUqzox8ANsNTJWib+mQXl3Lru+WP3xId9ibEIq?=
 =?us-ascii?Q?BcV7myvMDVTCluAVbr6KVuxPW6pwNk82vo/YVjjg48jnpW31xRpx8Ex+j/G3?=
 =?us-ascii?Q?PGce6t4hdIIBQt7lNsanMOixMwpmvR1IiCUyU/o9+Gh+8xjsBT/xb/pYYk+v?=
 =?us-ascii?Q?MoArctTHSVYbIEGevRKx8xbnz8yqtLEMr6F6AF28aU87N7D16vCmLB3UuCfI?=
 =?us-ascii?Q?6l1D2zZW7THtW2CO54mwAzxHxxRldFe7LabbL4xQ8U9dRSVEOr5AgEWCQVk+?=
 =?us-ascii?Q?2jeq9sxKjHQf2PP+ajgXEqn3i5bSAQ3z7ZLVuCqmSQPf040hrSYlbyPF15/W?=
 =?us-ascii?Q?tD95j1VWSe/RFCk1oVB0skZiKaFwLW5cSkbPro68AO0IRhEHZquNAIP/rQbE?=
 =?us-ascii?Q?/N9bVJ3n1m0l5S1RQXQtjeaw/9iMn8FR8zfhpMjmUEWDLYwbShQd3teAxS9C?=
 =?us-ascii?Q?K3xeEIgbd4DHHfLSwzq60dbhVHemHHJr0tJBC13lDMtX33ZqpW5Og9RKa/VO?=
 =?us-ascii?Q?sTcUp6HohFDvHul4DM1qZfF+7Rq1W+lCgvfrpFHalPUv353Z4ST3PjFPozJj?=
 =?us-ascii?Q?p7k1B6etKXnJDJRcVPHgYicXc/3QOOcY7BdvmE9GwIdsIdJQK2BHEsuZm7i8?=
 =?us-ascii?Q?Mq/nOYDn43A4fcJt/yGOevzen0ZkF7PgArB/hjhVkOwevyvg4wOAozJoE8Gr?=
 =?us-ascii?Q?isGFeXUvbUvmanofD+86DDDofER+7bvopkXVDUFzNcTRX9lJFmXnaHdodyyi?=
 =?us-ascii?Q?YM9EGk+blHDlAGx8QQq94VD5OtbVTD5pgjPIGTRNgTu8AaoHam6NaxWznMGX?=
 =?us-ascii?Q?7uwS0bkrzrs8DrB/NqqLJxtYjg5CAm0Gpjtb+Wxzh07fAiCFMIbSDzB6k92q?=
 =?us-ascii?Q?aArnz9y5hHYcu2RYP0+HknIrOtQ93KhqOyhZrHMF62n8HbEMbe64IGGcQ4yu?=
 =?us-ascii?Q?d4MQSEyPQO6gOtORvQypbo6ytUT2N4owUaG9qxUkvHZo5ucdrKe80bzpVK/k?=
 =?us-ascii?Q?PsZOZcHaCl2cDZn63E3O3955YmqBRK+BCmFiEWPTbZu0g2V70aUlJsMguLoM?=
 =?us-ascii?Q?rB5QU3q+zAoLp8Dgh6XZYmncENQTbOdTY/+vwdiHiETpIy/pduXJa04nBLjM?=
 =?us-ascii?Q?nUepvSouC6NSHHngHcReDt1SniQJjybHPlV+0SCp/WVtvg4QcnyD8kIXntDP?=
 =?us-ascii?Q?n7DQHy4JMGmECt+nPdml5wZM470yTzCVjG6LMb+VB8rTS0TMk5WzQCQznA8I?=
 =?us-ascii?Q?qLDGqj84XjTsuNedQehj1KPmSoZqy50P2WaGI58l7yduzmao8sA0o7wqD2In?=
 =?us-ascii?Q?e6H9CHBl2DGyHyMRKueSC7cWB/B6d5eGgStd9Uh6OKYZGF4Fjb9Q5OZqokKp?=
 =?us-ascii?Q?+I9X10FFRPmiQ99OfY1Ka5aLd5q++5R2wXz1/50rRSvjfTNpkj31wHNSKvAY?=
 =?us-ascii?Q?TbBmR5mDxgDChoDTdLQufbXl4/jl064oXdD/f5k0hJNuofPSa9hsN3gp8S3Z?=
 =?us-ascii?Q?gnaoq1GvVMPONrtD6LG1CK2NYtxPneWhAjaz+pNlo+xkIhuFKKn0fO8HHTKM?=
 =?us-ascii?Q?qahJS6Fjapx9An4zayaqqrmSX/Dgy7rAj36lC2rPWlLfsXBMWZhCgX73anjt?=
 =?us-ascii?Q?3eg9+tGXgqHC1hm5ChwB3qe9JbDMcd9ww0HnKPzObkNoZSlwpLrV2QoxRN5J?=
 =?us-ascii?Q?qXIcd+MZZGOM03s0jfmQt7SjtDQTpyJ/gv99XcSYUQ12Mnhbvxkvh/yvoZiV?=
 =?us-ascii?Q?AyCDMIzrslTLqtmOb2thPPsms5cYVVlcWa0qs7EVX79x/C+v7tzq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07aacd87-e2d2-4e1e-512d-08df5a8bd021
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:14:24.9993
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4btHEyK61ORaO5aWUvBNzWnBa3WsDgrldkvwV2sZ7BaKtx6J02xejdvzPidGtw1lS9pWv0HMPVxsjsermLIP50Wl/8OAuVmXp7BsUx1H2VZvQGM6+HztaW9P+JGdGb3W
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB11369
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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


