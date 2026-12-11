Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6558606A6B1
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Qr1BRRcm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlzm449Knz2xfX;
	Fri, 11 Dec 2026 17:13:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969620;
	cv=pass; b=fyFRWABqwh0NJIe0UIUcWQ3mvtdQiAnGaeqWvN5/3GqgXI25Re49pu3yMdPgGpHY2Ojn7HTjYGV030Lu6FnckO+wQnnSjOBjtnXDysG7wFv6aO0JZYtjsiHWpO/i0opEmkQSXGUmvxHgqfv6upWax5wzZ1bGEgtQtWeTUPag+4MlX6NVm+mq+kTTvK1m1gCpI9Zx95RdA2hOzKo7KTUnR2fO8FRIDLTVf+Qy7VrR3cRqUXMW2hiPl0Y53O4QM21hGDijJ5o69uQPX9ob8ZOSFIVmqh0vuZdhoDokPUxlJuHR8LKjls46KnaUrCV4aOuR1//fgXx1DbxGjXgS9aoFeQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969620; c=relaxed/relaxed;
	bh=2stJUxYS95lqB7RvA00Oh/CHOhFOUepaeJPU+50UHPg=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=W7EXd+q06F/rc9YkZjzWLPW8D/J9rOmmA0RCc7mpFr1MO9giZhn8egTZJcDJFxpKftjtsgd1Cj6kjIoIS1BCgB0kEozp9Sj4/LqWUBHCNg9AHI3iKdG5qaHAevIA8eRb/eCPLarrh7r0VRu/DxfIfgG2G6BdfeLvfA0eRqN9/DgtH2XuODeTo2k1VMubmKsqny/zlKlClXFS7vbbHqjeB4qxoNEcLU/V7sfdWH+aw31kvlZtrz/TUmSZQ+ZAYQQYHCynlEXzBROyL0pGtgZEAdEGdqPXY2/z0uNVYyWPxfVQvu46OUGiaHFC/mNKqE10uqut3/KNKXXgRCfmffU2qg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Qr1BRRcm; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Qr1BRRcm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlzm24VpWz30Wh
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:13:38 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=woo1vgrLpcMpv7QzE+j+q0+HUoLSsttANcBgNi6KVPS3rh2G9nwL40ON39Jo8uQb97OZi+nVj1mUyGGSmDzsAeox2goZ2E5iBRTmwUpraDKoO96mo5j/iSt8djQ5coDawn/9bjaHOwlafoCMYwW7TosMt44RloGvEqqkx4jSbbZCguTw53oslb+fovTQbagJmF4LJi50m7NuoUhlX9LToHRe/S9RTzQPIHic7NRqCKagUdWm8BPZ1/qRbIskDVUOhF0HglStNkjaa35DmqILL07yl3cf1f2SnB9r1x3h6pMslwuIUHn6ELnEj/JHXAVRYtY0kD3jURXc4LP/6W70fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2stJUxYS95lqB7RvA00Oh/CHOhFOUepaeJPU+50UHPg=;
 b=RAOhK66Ua0yYz309X8QAEEAj4iE+sCcG/IMjrPYGs3wJvZ7emr0ZtlG6KuvzCZCvWr3kWNV+khO5dVCdvfb8b/32Ime66JD2WWa0WiJ3EKbOQgpjmvdCq1fk58fJgBjMviVA6fOtuAdEk1gyFsMfEJqO1Di6OqXdncCv+ZUPXTHhntm5ss+s1SmaEsecOK5rQeGu+dNaL+Z8NP/hbbB5KfYNbblRK2n3hbP30QtiQ/HH803KGdYa3jP+clZ7ExGL65COLxXlfPV0rZOvyB/79JGRc1b/aymnFx9JJOY6vcvRhq0Hfehyf19HZPcK8J90lHbGSwYPyS8nrK0DThNIig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2stJUxYS95lqB7RvA00Oh/CHOhFOUepaeJPU+50UHPg=;
 b=Qr1BRRcmG4PKifS42Z82uM52cxY0OZdh7z3Vf9BxVJzvaEwbvBX7istF0ZP+xq97heYy+bG+p248Yx51Y8HnGlDwFEE9dX9cY9Jc89aBa1HZt2CLj6PJxkg/YoOFR+qHSP/mDZiKyrEO1hnpL9q5+xwqOu0v06Uy73500gW+IDTZUZSjxtBrhW0o25RhppeGcwcd/SRWkX/Ao4DseaonQ5k7TvZRMXu2hjF9cgjxJwgW2Pca/s+u9wGVdkaNvg7wAZonW1ro5K0l9narNU+9OJ1VhNUpZvtbUs6O3HixPQn5iZRXiZ5VJ+ab/HLObLb/+xel1XsUYMFw/PieTmoLJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by GVXPR04MB10780.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:13:30 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:13:30 +0000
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
Subject: [PATCH v3 net-next 04/14] net: enetc: decouple FDBT logical config from hardware wire format
Date: Fri, 11 Dec 2026 14:18:06 +0800
Message-Id: <20261211061817.597311-5-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0019.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::6)
 To VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|GVXPR04MB10780:EE_
X-MS-PublicTrafficType: Email
client-request-id: f2769ed8-f072-4584-b213-c344f1a9419f
request-id: 9b210254-feb6-4573-9cb0-08df574de092
X-MS-Office365-Filtering-Correlation-Id: 9b210254-feb6-4573-9cb0-08df574de092
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|19092799006|23010399003|366016|7416014|11063799006|6133799003|261009223027099003|3023799007|10067099003|921020|22082099003|18002099003|261026130827099003|261022113327099003|261028144727099003|261021121427099003|261021123027099003|56012099006|261102123227099003|261021135927099003|261102130727099003|261026140227099003|261026135527099003|261022115727099003|261022105027099003|261026121527099003|261022075727099003|261021130227099003|261021133027099003;
X-Microsoft-Antispam-Message-Info:
	oPp4YUDIARwolc2/SJxSr/SEbGaEbakrz7IE2PwtGxst4tFUhEMoxVwM4REHCwOffja8AGo+QO8/HqmtsCuiDhPUW0Wno0M7TB16EWzvLHJIZxt/3ZUjkghTULhlm7x8Dc8WgqbZMrwnYjen6gF0E0jPpGPjujZV581FI4vSW8Kmo2NukitpgNY0UbY3X88T5vcNxX+NghF5q5mQGrRxB5bJPPuVj/nx1XGI28lGT1YE0IzMB++ZfyNOzSY5z7R7x1LcgKDcWCL6uZAbJxz/F5lVOBCl6wEihwwi4axT9au7JALAyDsAIxA/k9zHp/DnMDAMNkq52jVIXjDyA7+ObhTMlYQaX40NQlmuJG2sSAr0hMcmeamtHwBPy5Hhgt0NsukgG20rRbZLa1AiNDULIXVizUOSA3/uC6mSc5ShS+A+ooYicwksLnaGVcbBi0pTlSFODHt6KnPo46YIH0YSAk6Z3tfkHooafPt/AN/b+xKrrXgbcuF4kgiImWMtB6t93og5py6E4T/NZ+KgU5pbMjZ+EdAfWmaSVgmYNOGd9T4kOqkZofLaHxcCjD6DEwYWFkvNRcSmEfll3rDolRuSBwpcaY3f7a08/B7boUYqSXao2aRHg6lQMM4YxjblX4SVEkJ3fpAbncFSD/Py+fXGOpO9GZ3Gqjx21JHR5nsONeHHkr3aGEiSfuSkJd3YmulLibAjfW8VYs/foYuRfMfzzQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(19092799006)(23010399003)(366016)(7416014)(11063799006)(6133799003)(261009223027099003)(3023799007)(10067099003)(921020)(22082099003)(18002099003)(261026130827099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021123027099003)(56012099006)(261102123227099003)(261021135927099003)(261102130727099003)(261026140227099003)(261026135527099003)(261022115727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021130227099003)(261021133027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?umjtc6Q/qdCmeVzaSS2QvQapn2ugF3S0EXMPtAzbc9Z3ah/xZN4i+ubenWQ5?=
 =?us-ascii?Q?m1QgReyI0nqx5QAQSWi3ZuifW7nPtYMYaueHV7a9eIioQlvfub4S0ujzreQE?=
 =?us-ascii?Q?o5VBAbNtTclgwD8Q1gukq3RE/VeayRdbGiOaIRCocPu4CNo5LUxARjfPyyR0?=
 =?us-ascii?Q?vj3921ph9RqDgSkxHoJbYrwwevG8jyKZXL8HMdmekHRCq7zCnC9QzFpdV/kq?=
 =?us-ascii?Q?xfmvJHxDDEn/YG25A2Jaa3+BQ6XYY/QbRxF1eKqvitH15ld0eT9I8tUgJrB9?=
 =?us-ascii?Q?A+5XLwffq3Qj7ncaGtYnwMn271ZIYhpKtGNOPHJdiXv2Vh61NfqIvTVSCQuV?=
 =?us-ascii?Q?sP1sDgZIZZrdp6ProDTEOmIRfmTe4AR03W9NJ0hr1d0rPaXXpIWtBNlYc00d?=
 =?us-ascii?Q?Ys27qQ1jfZx95yxodBPJGbwWS8gj+KyDkSEmFqT/G+BurfGNBak3GTYdYlrM?=
 =?us-ascii?Q?+SK8OKnWrj0iNB3MYuGo44w0WHCQsSjRMPr/8PbEIIvNzsR7kCPk6G2Ju1pE?=
 =?us-ascii?Q?EInbFKOxnkrlmczYd4wF2omZO2rKfVkeG/Xjyjz2CS2yrOJ8xQAfMpLWrS6Q?=
 =?us-ascii?Q?tiM9aPc40MA5mDsQs9YU2wJPuIeGAZTwsyTsTbH/FCkr7Sg+gNsJRvr76BVw?=
 =?us-ascii?Q?IS8g7sBirDgKtdeYifdDXPzwR3VvYRM3Bkt7yWcufSi/uQ9o6K/CI0XnZujD?=
 =?us-ascii?Q?mYGnkLh1LsU/UC4M3m3DKN17rj3IsgxwXau7j0ciFwnt+7EUt499T78cRqp8?=
 =?us-ascii?Q?YkZS9wjXEa7C4wdMHkKwmqFjCKCO6e7rjZ0wy6vDLsj1fvK5bNg1pXlBrNoD?=
 =?us-ascii?Q?Vc76dk4xnBYHlNnwcf4REaraS8qH5chtiAi1sm7K4loaYlg2/fGevylHI2hm?=
 =?us-ascii?Q?07wpF2pV+VB04GvS03LOE6+c0odUWeOUrr4GziHU9epAZOR7fEZJOWcK/AuC?=
 =?us-ascii?Q?vn5BfCvIFVj5l2SPgkArAPXgASiGTkIMkuHREWYIAhCDgFOaJeikpCwwFQaW?=
 =?us-ascii?Q?ASWu2Gqn/yYBxkM7pXsZLi5vbl3Xl8KyNa1n9Bd+h48hcFJwwx3a3qc4sI8y?=
 =?us-ascii?Q?1DrLiWy6bM0hiwaiQFSAFflyur8ByrxFDut3aM+rmbfuk/glYIZqr9gtZb3H?=
 =?us-ascii?Q?S1wNS4e3BJEVK47ABDGN68fpfGC2+IYC0RBjUfX27TFxQoAAAbCTUYTFh6ws?=
 =?us-ascii?Q?MEUF0ay3kwJysanjwEE1PRoW6h3nP9pCwl+6zUONjcyDezXYFZ3H5OnG+5vR?=
 =?us-ascii?Q?nxGiJK5LUP502rWmeax788QHvzthOCFva8E6OBs15dfSfbiZSDNdTpC/g13W?=
 =?us-ascii?Q?vc/fzbx5KBYPMPGbUAYWMZnnK8DS4G99GW+GV39DSN5qUlukpj5AmC0TogdP?=
 =?us-ascii?Q?rpJ3bBR9FuUNNvGQU7XkLlxvlDjKBbvbVXNO2NHAIVuycAEtaOThmxYlc6CF?=
 =?us-ascii?Q?ys8LUcxoAkT2Ljm4fpBn32fp0SbJEKa/8X5PlsGDCKnLRo/1uE4vjKigKVAI?=
 =?us-ascii?Q?Cm8LVOy251QRGggXoj3Z5gvVCqHDE2yaRLfuxZGqDCn89ptwG3KOql+mUpwB?=
 =?us-ascii?Q?0SkdxaHhHZCSgh1SLqubE7hcgI866Wr2n6hnyIPF17w8xKrW+JWuPCvyn0Tt?=
 =?us-ascii?Q?T8ij/koZFLB7779M6qL2r9rmtuProctQ6r5uy5O54IBXfTzRHEjBxCyxHQB5?=
 =?us-ascii?Q?MUrnz+txA+/MjYbSlNmU7MYIFDZmBVRylDfo4or909QhNemqLE2CvZ93eoDC?=
 =?us-ascii?Q?3dhDxZthuQU0I9lygF4HQ3Ld32CIo2p/eS0597F2rsHASXhd8jRF?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b210254-feb6-4573-9cb0-08df574de092
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:13:30.2987
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KlskNJav+v+ARW5E/cyM46ac+QebD2AsqNy7NQg7Fk5m1lYKkIB90YD4OlUF64xqoKTsr9HXnW8jbBkqNLfYI8rk4rNVNsYXTA9qTLvYMB5hFpEzESPrtXZnHHiffY4e
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10780
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement FDBT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
fdbt_entry_data embeds the version 0 hardware KEYE/CFGE structures
directly, so callers must know the wire format and open-code endianness
conversions. This interface is hard to extend: once a new version
changes the buffer layout or size, updating the callers becomes
cumbersome.

Turn struct fdbt_entry_data into a version-agnostic config using native
CPU types, and move the wire structures into ntmp_private.h to keep them
internal to the NTMP layer. Add a struct ntmp_tbl_ops instance holding
the buffer sizes and pack()/unpack() callbacks, and select it via
ntmp_get_fdbt_ops(), following the MAFT and IPFT tables.

Reshape the FDBT interface around the logical config. ntmp_fdbt_add_entry()
and ntmp_fdbt_update_entry() now take a struct fdbt_entry_data pointer
instead of separate keye/cfge pointers and an entry ID. Add a status
field to the logical config to carry the RESUME_ENTRY_ID of a search, so
ntmp_fdbt_search_port_entry() no longer needs a separate resume_entry_id
argument and its caller resumes from entry->status.

Note that some other FDBT commands still use the v0 layout directly,
such as ntmp_fdbt_search_port_entry(), ntmp_fdbt_delete_entry(),
ntmp_fdbt_update_activity_element(), ntmp_fdbt_delete_ageing_entries()
and ntmp_fdbt_delete_port_dynamic_entries(). So refactor these helpers
will be necessary if a future version that changes the hardware layouts.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              |  71 ++++----
 drivers/net/dsa/netc/netc_switch.h            |   4 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 155 ++++++++++++------
 .../ethernet/freescale/enetc/ntmp_private.h   |  15 ++
 include/linux/fsl/ntmp.h                      |  35 ++--
 5 files changed, 167 insertions(+), 113 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 9529eb66571c2..9573672d65a3f 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -21,8 +21,8 @@ netc_lookup_fdb_entry(struct netc_switch *priv,
 	struct netc_fdb_entry *entry;
 
 	hlist_for_each_entry(entry, &priv->fdb_list, node)
-		if (ether_addr_equal(entry->keye.mac_addr, addr) &&
-		    le16_to_cpu(entry->keye.fid) == vid)
+		if (ether_addr_equal(entry->data.mac_addr, addr) &&
+		    entry->data.fid == vid)
 			return entry;
 
 	return NULL;
@@ -739,26 +739,19 @@ static int netc_port_add_fdb_entry(struct netc_port *np,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_fdb_entry *entry;
-	struct fdbt_keye_data *keye;
-	struct fdbt_cfge_data *cfge;
 	int port = np->dp->index;
-	u32 cfg = 0;
 	int err;
 
 	entry = kzalloc_obj(*entry);
 	if (!entry)
 		return -ENOMEM;
 
-	keye = &entry->keye;
-	cfge = &entry->cfge;
-	ether_addr_copy(keye->mac_addr, addr);
-	keye->fid = cpu_to_le16(vid);
-
-	cfge->port_bitmap = cpu_to_le32(BIT(port));
-	cfge->cfg = cpu_to_le32(cfg);
-	cfge->et_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
+	ether_addr_copy(entry->data.mac_addr, addr);
+	entry->data.fid = vid;
+	entry->data.port_bitmap = BIT(port);
+	entry->data.et_eid = NTMP_NULL_ENTRY_ID;
 
-	err = ntmp_fdbt_add_entry(&priv->ntmp, &entry->entry_id, keye, cfge);
+	err = ntmp_fdbt_add_entry(&priv->ntmp, &entry->data);
 	if (err) {
 		kfree(entry);
 
@@ -775,9 +768,8 @@ static int netc_port_set_fdb_entry(struct netc_port *np,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_fdb_entry *entry;
-	struct fdbt_cfge_data *cfge;
 	int port = np->dp->index;
-	__le32 old_port_bitmap;
+	u32 old_port_bitmap;
 	int err = 0;
 
 	mutex_lock(&priv->fdbt_lock);
@@ -793,24 +785,23 @@ static int netc_port_set_fdb_entry(struct netc_port *np,
 		goto unlock_fdbt;
 	}
 
-	cfge = &entry->cfge;
 	/* If the entry already exists on the port, return 0 directly */
-	if (unlikely(cfge->port_bitmap & cpu_to_le32(BIT(port))))
+	if (unlikely(entry->data.port_bitmap & BIT(port)))
 		goto unlock_fdbt;
 
 	/* If the entry already exists, but not on this port, we need to
 	 * update the port bitmap. In general, it should only be valid
 	 * for multicast or broadcast address.
 	 */
-	old_port_bitmap = cfge->port_bitmap;
+	old_port_bitmap = entry->data.port_bitmap;
 	if (is_multicast_ether_addr(addr))
-		cfge->port_bitmap |= cpu_to_le32(BIT(port));
+		entry->data.port_bitmap |= BIT(port);
 	else
-		cfge->port_bitmap = cpu_to_le32(BIT(port));
+		entry->data.port_bitmap = BIT(port);
 
-	err = ntmp_fdbt_update_entry(&priv->ntmp, entry->entry_id, cfge);
+	err = ntmp_fdbt_update_entry(&priv->ntmp, &entry->data);
 	if (err) {
-		cfge->port_bitmap = old_port_bitmap;
+		entry->data.port_bitmap = old_port_bitmap;
 		dev_err(priv->dev, "Failed to set FDB entry on port %d\n",
 			port);
 	}
@@ -827,7 +818,6 @@ static int netc_port_del_fdb_entry(struct netc_port *np,
 	struct netc_switch *priv = np->switch_priv;
 	struct ntmp_user *ntmp = &priv->ntmp;
 	struct netc_fdb_entry *entry;
-	struct fdbt_cfge_data *cfge;
 	int port = np->dp->index;
 	int err = 0;
 
@@ -848,25 +838,24 @@ static int netc_port_del_fdb_entry(struct netc_port *np,
 		 */
 		goto unlock_fdbt;
 
-	cfge = &entry->cfge;
-	if (unlikely(!(cfge->port_bitmap & cpu_to_le32(BIT(port)))))
+	if (unlikely(!(entry->data.port_bitmap & BIT(port))))
 		goto unlock_fdbt;
 
-	if (cfge->port_bitmap != cpu_to_le32(BIT(port))) {
+	if (entry->data.port_bitmap != BIT(port)) {
 		/* If the entry also exists on other ports, we need to
 		 * update the entry in the FDB table.
 		 */
-		cfge->port_bitmap &= cpu_to_le32(~BIT(port));
-		err = ntmp_fdbt_update_entry(ntmp, entry->entry_id, cfge);
+		entry->data.port_bitmap &= ~BIT(port);
+		err = ntmp_fdbt_update_entry(ntmp, &entry->data);
 		if (err) {
-			cfge->port_bitmap |= cpu_to_le32(BIT(port));
+			entry->data.port_bitmap |= BIT(port);
 			goto unlock_fdbt;
 		}
 	} else {
 		/* If the entry only exists on this port, just delete
 		 * it from the FDB table.
 		 */
-		err = ntmp_fdbt_delete_entry(ntmp, entry->entry_id);
+		err = ntmp_fdbt_delete_entry(ntmp, entry->data.entry_id);
 		if (err)
 			goto unlock_fdbt;
 
@@ -1818,10 +1807,8 @@ static int netc_port_fdb_dump(struct dsa_switch *ds, int port,
 	struct netc_switch *priv = ds->priv;
 	u32 resume_eid = NTMP_NULL_ENTRY_ID;
 	struct fdbt_entry_data *entry;
-	struct fdbt_keye_data *keye;
-	struct fdbt_cfge_data *cfge;
-	u32 cfg, cnt = 0;
 	bool is_static;
+	u32 cnt = 0;
 	int err;
 	u16 vid;
 
@@ -1829,24 +1816,22 @@ static int netc_port_fdb_dump(struct dsa_switch *ds, int port,
 	if (!entry)
 		return -ENOMEM;
 
-	keye = &entry->keye;
-	cfge = &entry->cfge;
 	mutex_lock(&priv->fdbt_lock);
 
 	do {
 		memset(entry, 0, sizeof(*entry));
-		err = ntmp_fdbt_search_port_entry(&priv->ntmp, port,
-						  &resume_eid, entry);
+		entry->status = resume_eid;
+
+		err = ntmp_fdbt_search_port_entry(&priv->ntmp, port, entry);
 		if (err || entry->entry_id == NTMP_NULL_ENTRY_ID)
 			break;
 
-		cfg = le32_to_cpu(cfge->cfg);
-		is_static = (cfg & FDBT_DYNAMIC) ? false : true;
-		vid = le16_to_cpu(keye->fid);
+		is_static = (entry->cfg & FDBT_DYNAMIC) ? false : true;
+		vid = entry->fid;
 		if (vid >= NETC_VLAN_UNAWARE_PVID(ds->max_num_bridges))
 			vid = 0;
 
-		err = cb(keye->mac_addr, vid, is_static, data);
+		err = cb(entry->mac_addr, vid, is_static, data);
 		if (err)
 			break;
 
@@ -1855,6 +1840,8 @@ static int netc_port_fdb_dump(struct dsa_switch *ds, int port,
 		 */
 		if (++cnt >= priv->htmcapr_num_words)
 			break;
+
+		resume_eid = entry->status;
 	} while (resume_eid != NTMP_NULL_ENTRY_ID);
 
 	mutex_unlock(&priv->fdbt_lock);
diff --git a/drivers/net/dsa/netc/netc_switch.h b/drivers/net/dsa/netc/netc_switch.h
index ae5e24c91f1cb..3c8dd539ed830 100644
--- a/drivers/net/dsa/netc/netc_switch.h
+++ b/drivers/net/dsa/netc/netc_switch.h
@@ -136,9 +136,7 @@ struct netc_switch_regs {
 };
 
 struct netc_fdb_entry {
-	u32 entry_id;
-	struct fdbt_cfge_data cfge;
-	struct fdbt_keye_data keye;
+	struct fdbt_entry_data data;
 	struct hlist_node node;
 };
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 6143e8b5c6b1f..dd5d72dcf10f2 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -468,6 +468,62 @@ static const struct ntmp_tbl_ops *ntmp_get_ipft_ops(u8 version)
 	}
 }
 
+static void ntmp_fdbt_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct fdbt_entry_data *e = entry;
+	struct fdbt_req_ua *req = buf;
+	struct fdbt_cfge_data *cfge;
+
+	if (access_method == NTMP_AM_EXACT_KEY) {
+		struct fdbt_keye_data *keye = &req->ak.exact.keye;
+
+		memcpy(keye->mac_addr, e->mac_addr, ETH_ALEN);
+		keye->fid = cpu_to_le16(e->fid);
+	} else { /* NTMP_AM_ENTRY_ID */
+		req->ak.eid.entry_id = cpu_to_le32(e->entry_id);
+	}
+
+	cfge = &req->cfge;
+	cfge->port_bitmap = cpu_to_le32(e->port_bitmap);
+	cfge->cfg = cpu_to_le32(e->cfg);
+	cfge->et_eid = cpu_to_le32(e->et_eid);
+}
+
+static void ntmp_fdbt_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const struct fdbt_resp_query *resp = buf;
+	struct fdbt_entry_data *e = entry;
+
+	e->entry_id = le32_to_cpu(resp->entry_id);
+	if (only_eid)
+		return;
+
+	e->status = le32_to_cpu(resp->status);
+	memcpy(e->mac_addr, resp->keye.mac_addr, ETH_ALEN);
+	e->fid = le16_to_cpu(resp->keye.fid);
+	e->port_bitmap = le32_to_cpu(resp->cfge.port_bitmap);
+	e->cfg = le32_to_cpu(resp->cfge.cfg);
+	e->et_eid = le32_to_cpu(resp->cfge.et_eid);
+	e->acte = resp->acte;
+}
+
+static const struct ntmp_tbl_ops fdbt_ops_v0 = {
+	.req_ua_len = sizeof(struct fdbt_req_ua),
+	.resp_query_len = sizeof(struct fdbt_resp_query),
+	.pack = ntmp_fdbt_pack_v0,
+	.unpack = ntmp_fdbt_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_fdbt_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &fdbt_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -785,36 +841,38 @@ EXPORT_SYMBOL_GPL(ntmp_ipft_delete_entry);
 /**
  * ntmp_fdbt_add_entry - add an entry into the FDB table
  * @user: target ntmp_user struct
- * @entry_id: returned value, the entry ID of the new added entry
- * @keye: key element data
- * @cfge: configuration element data
+ * @entry: the entry data, the key element data and configuration element
+ * data are used as input. Since the entry ID is assigned by the hardware,
+ * entry->entry_id is a returned value for the driver to use.
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_fdbt_add_entry(struct ntmp_user *user, u32 *entry_id,
-			const struct fdbt_keye_data *keye,
-			const struct fdbt_cfge_data *cfge)
+int ntmp_fdbt_add_entry(struct ntmp_user *user,
+			struct fdbt_entry_data *entry)
 {
-	struct fdbt_resp_query *resp;
-	struct fdbt_req_ua *req;
+	u8 version = user->tbl_ver[NTMP_FDBT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	u32 len;
 	int err;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_fdbt_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], NTMP_QA_ENTRY_ID,
-		      NTMP_GEN_UA_CFGEU);
-	req->ak.exact.keye = *keye;
-	req->cfge = *cfge;
+	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID, NTMP_GEN_UA_CFGEU);
+	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
 
-	len = NTMP_LEN(swcbd.size, sizeof(*resp));
+	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
 	/* The entry ID is allotted by hardware, so we need to perform
 	 * a query action after the add action to get the entry ID from
 	 * hardware.
@@ -830,10 +888,7 @@ int ntmp_fdbt_add_entry(struct ntmp_user *user, u32 *entry_id,
 		goto unlock_cbdr;
 	}
 
-	if (entry_id) {
-		resp = (struct fdbt_resp_query *)req;
-		*entry_id = le32_to_cpu(resp->entry_id);
-	}
+	ops->unpack(buf, entry, true);
 
 unlock_cbdr:
 	ntmp_unlock_cbdr(cbdr);
@@ -846,33 +901,38 @@ EXPORT_SYMBOL_GPL(ntmp_fdbt_add_entry);
  * ntmp_fdbt_update_entry - update the configuration element data of the
  * specified FDB entry
  * @user: target ntmp_user struct
- * @entry_id: the specified entry ID of the FDB table
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id selects the FDB entry to update
+ * and the configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_fdbt_update_entry(struct ntmp_user *user, u32 entry_id,
-			   const struct fdbt_cfge_data *cfge)
+int ntmp_fdbt_update_entry(struct ntmp_user *user,
+			   const struct fdbt_entry_data *entry)
 {
-	struct fdbt_req_ua *req;
+	u8 version = user->tbl_ver[NTMP_FDBT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	u32 len;
 	int err;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_fdbt_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, NTMP_GEN_UA_CFGEU);
-	req->ak.eid.entry_id = cpu_to_le32(entry_id);
-	req->cfge = *cfge;
+	ntmp_fill_crd(buf, version, 0, NTMP_GEN_UA_CFGEU);
+	ops->pack(entry, buf, NTMP_AM_ENTRY_ID);
 
 	/* Request header */
-	len = NTMP_LEN(swcbd.size, NTMP_STATUS_RESP_LEN);
+	len = NTMP_LEN(ops->req_ua_len, NTMP_STATUS_RESP_LEN);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_FDBT_ID,
 			      NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
 
@@ -909,19 +969,19 @@ EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_entry);
  * port based on RESUME_ENTRY_ID
  * @user: target ntmp_user struct
  * @port: the specified switch port ID
- * @resume_entry_id: it is both an input and an output. As an input, it
- * represents the FDB entry ID to be searched. If it is a NULL entry ID,
- * it indicates that the first FDB entry for that port is being searched.
- * As an output, it represents the next FDB entry ID to be searched.
- * @entry: returned value, the response data of the searched FDB entry
+ * @entry: both an input and an output. On input, entry->status is the
+ * FDB entry ID to resume the search from; a NULL entry ID means searching
+ * from the first FDB entry of that port. On output, entry holds the
+ * response data of the searched FDB entry, and entry->status is the next
+ * FDB entry ID to resume from.
  *
  * Return: 0 on success, otherwise a negative error code
  */
 int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
-				u32 *resume_entry_id,
 				struct fdbt_entry_data *entry)
 {
-	struct fdbt_resp_query *resp;
+	u8 version = user->tbl_ver[NTMP_FDBT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct fdbt_req_qd *req;
 	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
@@ -929,20 +989,24 @@ int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
 	u32 len;
 	int err;
 
-	swcbd.size = sizeof(*req);
+	ops = ntmp_get_fdbt_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max_t(u32, sizeof(*req), ops->resp_query_len);
 	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, 0);
-	req->ak.search.resume_eid = cpu_to_le32(*resume_entry_id);
+	ntmp_fill_crd(&req->crd, version, 0, 0);
+	req->ak.search.resume_eid = cpu_to_le32(entry->status);
 	req->ak.search.cfge.port_bitmap = cpu_to_le32(BIT(port));
 	/* Match CFGE_DATA[PORT_BITMAP] field */
 	req->ak.search.cfge_mc = FDBT_CFGE_MC_PORT_BITMAP;
 
 	/* Request header */
-	len = NTMP_LEN(swcbd.size, sizeof(*resp));
+	len = NTMP_LEN(sizeof(*req), ops->resp_query_len);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_FDBT_ID,
 			      NTMP_CMD_QUERY, NTMP_AM_SEARCH);
 
@@ -957,16 +1021,11 @@ int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
 
 	if (!cbd.resp_hdr.num_matched) {
 		entry->entry_id = NTMP_NULL_ENTRY_ID;
-		*resume_entry_id = NTMP_NULL_ENTRY_ID;
+		entry->status = NTMP_NULL_ENTRY_ID;
 		goto unlock_cbdr;
 	}
 
-	resp = (struct fdbt_resp_query *)req;
-	*resume_entry_id = le32_to_cpu(resp->status);
-	entry->entry_id = le32_to_cpu(resp->entry_id);
-	entry->keye = resp->keye;
-	entry->cfge = resp->cfge;
-	entry->acte = resp->acte;
+	ops->unpack(req, entry, false);
 
 unlock_cbdr:
 	ntmp_unlock_cbdr(cbdr);
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index 5dcfc98b51066..f75129af40606 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -219,6 +219,21 @@ struct ipft_req_qd {
 	__le32 resv[52];
 };
 
+/* FDB Table Key Element Data */
+struct fdbt_keye_data {
+	u8 mac_addr[ETH_ALEN]; /* big-endian */
+	__le16 resv0;
+	__le16 fid;
+	__le16 resv1;
+};
+
+/* FDB Table Configuration Element Data */
+struct fdbt_cfge_data {
+	__le32 port_bitmap;
+	__le32 cfg;
+	__le32 et_eid;
+};
+
 /* Access Key Format of FDB Table */
 struct fdbt_ak_eid {
 	__le32 entry_id;
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 226c672c845af..411a3f67c0268 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -169,31 +169,28 @@ struct ipft_entry_data {
 	u32 flta_tgt;
 };
 
-struct fdbt_keye_data {
+struct fdbt_entry_data {
+	u32 entry_id;
+	u32 status; /* RESUME_ENTRY_ID returned by a search operation */
+
+	/* KEYE_DATA */
 	u8 mac_addr[ETH_ALEN]; /* big-endian */
-	__le16 resv0;
-	__le16 fid;
+	u16 fid;
 #define FDBT_FID		GENMASK(11, 0)
-	__le16 resv1;
-};
 
-struct fdbt_cfge_data {
-	__le32 port_bitmap;
+	/* CFGE_DATA */
+	u32 port_bitmap;
 #define FDBT_PORT_BITMAP	GENMASK(23, 0)
-	__le32 cfg;
+	u32 cfg;
 #define FDBT_OETEID		GENMASK(1, 0)
 #define FDBT_EPORT		GENMASK(6, 2)
 #define FDBT_IMIRE		BIT(7)
 #define FDBT_CTD		GENMASK(10, 9)
 #define FDBT_DYNAMIC		BIT(11)
 #define FDBT_TIMECAPE		BIT(12)
-	__le32 et_eid;
-};
+	u32 et_eid;
 
-struct fdbt_entry_data {
-	u32 entry_id;
-	struct fdbt_keye_data keye;
-	struct fdbt_cfge_data cfge;
+	/* ACTE_DATA */
 	u8 acte;
 #define FDBT_ACT_CNT		GENMASK(6, 0)
 #define FDBT_ACT_FLAG		BIT(7)
@@ -293,14 +290,12 @@ int ntmp_rsst_query_entry(struct ntmp_user *user,
 int ntmp_ipft_add_entry(struct ntmp_user *user,
 			struct ipft_entry_data *entry);
 int ntmp_ipft_delete_entry(struct ntmp_user *user, u32 entry_id);
-int ntmp_fdbt_add_entry(struct ntmp_user *user, u32 *entry_id,
-			const struct fdbt_keye_data *keye,
-			const struct fdbt_cfge_data *cfge);
-int ntmp_fdbt_update_entry(struct ntmp_user *user, u32 entry_id,
-			   const struct fdbt_cfge_data *cfge);
+int ntmp_fdbt_add_entry(struct ntmp_user *user,
+			struct fdbt_entry_data *entry);
+int ntmp_fdbt_update_entry(struct ntmp_user *user,
+			   const struct fdbt_entry_data *entry);
 int ntmp_fdbt_delete_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
-				u32 *resume_entry_id,
 				struct fdbt_entry_data *entry);
 int ntmp_fdbt_update_activity_element(struct ntmp_user *user);
 int ntmp_fdbt_delete_ageing_entries(struct ntmp_user *user, u8 act_cnt);
-- 
2.34.1


