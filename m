Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF724606A6AB
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZdcGJVhO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCDn6Vzmz3c1g;
	Fri, 18 Dec 2026 14:04:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::6" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797563081;
	cv=pass; b=mrnUrsv7HWV7gUPdMhYqfrKlAr4xVR9d+VZKR2EwzdyU2UN4LObzirYphXL0OSc/wmmnd1K8Se33fPNols7+MOJY/dDfPvqIy82clxDxTiLRqH4wH98L+Z+U4qgxsUNETo3KHqYf2VVi/5BjRIWVwPlRaS4M9DBop/gKvStdOdqFZC6jMP5bL/G1hFPhdIF7lcLU560yc8akeOzawv+fzLpw+1zvyG4iYSoaJvS2IW1taxJeG1lq4ymQaBI7b24xJg95GvF7LgXORsRCxLzBChrEhnAgFf5X5ZohfynBVag1PQaJWtxMoqQQ+Ke0HxozKIe9eYiyGnvT5J6QbMQz9g==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797563081; c=relaxed/relaxed;
	bh=3S9/OadRWcNKqTfTkznlwyFgqWS5PgTEEEEpouklbwY=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=QN3Ovj/XLgZq0Igrcm5aewOk+rRCkccHeuRZks6Xzv5z94lFoTCSqJFNg4wc3hF0l6VivNFIT99fpBZ9Cw4taPLfMEnV89I9Tu7agyFk/tSXmrGdYKW1JdvSAjck6MDsljD2YHDZaaQh0i5K2hU9EHv9CuJCA4NdSQyYLXIFVqeVg9xVQnkUnO6WkBoop4SECDEQ8yk7aqeTSZIitdMHz8SsrrJDkgf0kOaESpE+ibWWyX1JrEwAIQksexKtHon+sk8JA0yaiymJwqnG4iu+cCr6tzcGPWJ64eg59yGdyfVkIgm4Y/agaVCuSKIKU42tNFHE80llMMwGewoZqfnIig==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZdcGJVhO; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ZdcGJVhO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCDm6VJsz3c1D
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:04:40 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ptwUgsI/6jXRMIYfvAwmo6CrQb8AUiVJt5KthkDHQVahs++S+eBNN6FthPv8YSFeBoxjTjk9w5R8ncv0crhIW3AIUJK5w3t+LI6zLGsmZ09tSFAl4i6YAOD6n7/bxOOeMfn+sIdHED+zuUqm58LmHQYItj7R5/WSB280/jYdc+pfUSZD8ByPPoqM5gba7DCpeg7cS7fdS/8+GF6Dad/cRjQAhs6wMk8jLAzkJghAXxaP0KLALaxNgIgWaDRTkXGlGNS+gS23olcd+YxDjyDd649V5CyQ4iPJzgDagyl+Jw4mJjurZz8JJtSkHHo9PDZkxAv4fCvPhKksVZtuiifv3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3S9/OadRWcNKqTfTkznlwyFgqWS5PgTEEEEpouklbwY=;
 b=EM9z4r3ciJ57d1NwoPxuIf0322lT0Ybh+ljdUpu36Gm7ViQTPsmyZkXOzIbVc5tPKAEKxClquZbVoCQv82v5jaTGaCDiHGQHEG8QYPKxsrRXMoJeWzESKWCFdOdYXRwySI6ftOlBbUd+8DMJZ41DUgSW1/k5I1ISlR2VbW4I0Mz5hHUQBydxK3G07zBtPhPUbAU31wcOI+ppsIaHDwUahxrcyX/jEIEEtzF9+3TADrPpb2IiUIIvYJXVAnxdgshB5kS4VgjyBqETb77d9DyElkZlKdQsA5uvW18QmMmg42X7NEG4KmE4cX3F38KSXcYHyw+ZV3+dpmJlBBMT5eyMDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3S9/OadRWcNKqTfTkznlwyFgqWS5PgTEEEEpouklbwY=;
 b=ZdcGJVhOBb2P2C12TBlF/trsZF+StMgVj1a2zrljGwH3cn7p7N4yRqjIdYJrWIYKClydVL2U9EZ7/Fba++vbo9sjXPC1cCYIUtV/WwJD9epkEkV+CCxtTQ2KNfP1ntDV0F5YkmVWVAwUnhtvZnivKl0XFwX/M6DizCu1bhwZRNCw2gK3BG9Gj29fmN22lczHmmFKJ0lif7OmfhjycmEZnI/RVjStNxpSSrOJkxKEXo78TVv30NKYRx3dPu0DyII6hFalRYeTN8HXLHAPR1ihCLpbQ8NKGTeLcBM8Z+cEaKkXJDhJ01yF85UiFyXVz6yMmyb+nhVsxbrqhrpjaiANzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by GV1PR04MB10480.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:04:24 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:04:24 +0000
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
Subject: [PATCH v5 net-next 07/14] net: enetc: decouple BPT logical config from hardware wire format
Date: Fri, 18 Dec 2026 11:08:34 +0800
Message-Id: <20261218030841.2664848-8-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0165.apcprd02.prod.outlook.com
 (2603:1096:4:181::15) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|GV1PR04MB10480:EE_
X-MS-PublicTrafficType: Email
client-request-id: 81dff459-8dc7-490a-bb77-b020771ab5b8
request-id: e5bacb3e-891f-40a3-0d29-08df5cb39f0a
X-MS-Office365-Filtering-Correlation-Id: e5bacb3e-891f-40a3-0d29-08df5cb39f0a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|19092799006|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102130727099003|261026140227099003|261009223027099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	QiQInpZjVn9/5J2KzWwZTLHoWkSYw5L9E3O2U43ywW9yPVbFtx9MKAbiqNHH1z5+g3IEAy4+eVStXi78rx7/UDoNNQryqpY80oBH+Wq7tdIome4pRXj/p1H28OCC38XkNOpexfPuu3atqxsVu8z5iL2bAs0mJFm9He7GLtlbI2jsCSz1UnwWw0lLA5peZNZhsY00jYwO9u1YiqmN8JUhXtvS8laji+mL2Wd5dRSqHUVW2lmjeS57Cs1AlV8zuMm0/hr89yvC/Nke3AL5+BaLuhWwodl8w07ykDyxpqc4OGbMus1J3wBDLJGL9o3z7WOXEr4tdiyxc0L76puahgjo9QzX3DwSzQZyeapmd1thsrt1IhxO3fR+MMhLy9sV3Oic/rRagbuRS645lTnudon/lVRBiWSaYoS/1jsMO9O2y5dcCsA7NDZOGtQs/tT761UYKAffKtq97RtE42GSTN7SymuLxR07VsApS2cka74wH2DuMG3hL6AR6ccigibQKlZW57idaTjsEM72XPzLii4Br0KdE3FNEluJn75PsDfaCpjUFZoFOjAd+S65zLLJM9kbairzBfRao98OBSzHxjct9WJhns9le3I8Mep56ELuCpkK0DDcIEdQbktpCUgblcfn7WixLav5gaXpOVVeAH4rSmlKm62Uh++Eslq2e1QYTqXqhyRmCGtSdRyNc+9EoYMOkQkL3JHoYtmktjL7EIz5aQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(19092799006)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102130727099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XMbfogy8WIcJWD+Fn783ifBZlkf8qEbBUnPm/GpYTwWMGLvazyLpW3m21kv5?=
 =?us-ascii?Q?GyFDSafXkCNh3lLi0gyZV+e8SFfzJXiZ90D9J3ygKTY6mDTK7WiW8S70BmG4?=
 =?us-ascii?Q?5X7iIgz25QHE+xOzimPXcBdlaLG5I0VVspNw4i8P6Utqm7j6rYgZNH6Mq4U2?=
 =?us-ascii?Q?ZiOv/TZ0ep4qlcJyKUV7gwDrBdx25xPQphMX+FaL4PFdWZF92hU1HKazUgiM?=
 =?us-ascii?Q?y7Y6TF9daLimzDsvkWc9zgRdj5UVXK1U66vjgTd6tBn2Q24HiMmg9VTekXfH?=
 =?us-ascii?Q?3CvG/iIk0i5UYtpduPyIe7J4ozIct9yGqOJzesOLIXRyFJAWLduc3KiS51Ia?=
 =?us-ascii?Q?NfyyqjFYn2ByGCEpykP2RoImuikfHPMxohWaq0srRHx4PJBKSjABBwlNBfAN?=
 =?us-ascii?Q?nxReFerGgQ/YrdEWIiXUuVPQevXbe4vlu7rtDJk2O0wmR5UWgatWskxoE1qK?=
 =?us-ascii?Q?wPyzpVOFsKNpKgkC+8KagtmSMECHJd2CruuTGsuSW368YEdS3b5GBTDFa5Dj?=
 =?us-ascii?Q?TSHLrkp39mpKBCvSm1vCAnwdcNAuRHb5eYujqsBW0aGTpkmz6k2kletzaxvD?=
 =?us-ascii?Q?hUkbNSS3MtA5O7GFiGocuEUG0rWitTWEykhxowkeeTIxiAbnEnZ5kBmlIm4N?=
 =?us-ascii?Q?GF4oadezltFd3G2Y1GsZZydYi28X8RLrx3hamcB7mFMeAg1rTVBWk4Tn0nl6?=
 =?us-ascii?Q?0bY2Sj4t3/Gflxf4HuqZsh3fBpnHob2sTQgryfasd7YlPpe03SRflmDIJ/p5?=
 =?us-ascii?Q?lwtNzXPVed4PLQeDNjsPVnFPDeoyCUD4nxrb3Rnoud42gyrBhK2HG4nwj7tO?=
 =?us-ascii?Q?Cy5JZih83iPBJbelBbv/v/mnyMyu9XNYh/YNy4r6p+BNPD0+YjP+UkrI3YyQ?=
 =?us-ascii?Q?UsbrvXya/hSzFK7V55U4mYgbXzaK1zfY7Rlng8IVm1/QiBHnPkzQfi1M3mbc?=
 =?us-ascii?Q?N107zudwWYJsWS8LZNv5TxEuHjusBw9FwqnR7UlhcfFovKPJJ8tYXkn4op1L?=
 =?us-ascii?Q?Xt7olocycU74vmKOs5dHncCHQziG7PzIYwkEI/Ext7UzyCRiChy5N9e3VZZk?=
 =?us-ascii?Q?97Uh3jsX0GQO0C/eEszpAJmRJMweVXCFcBO4VXuSnupO05syYhUUer3okm/P?=
 =?us-ascii?Q?Egaz/Bc1S0DWKTZdr2+5lBNq14t32n0LCX2rLtzjmuGTnDNnIofSTJZeQ8Ev?=
 =?us-ascii?Q?rUerTtDBhRjb6RghUc6oP/eERxfWSVp8vXa+4UldxDJLRan0qU6YgdDHPXOj?=
 =?us-ascii?Q?Wqjoa2vnhpV6VTyz4IbbhlTNpeKTTbZY0YfQOZ61eC1THQA6ON7Uts0G0VeH?=
 =?us-ascii?Q?BfpbGo7eDC8AyfD672fZ1nd5kOtOrJRcMp6m7fhhDGz/iFqIMhljzy9RDx1Y?=
 =?us-ascii?Q?o8CawHt+8IBxmdfxQzkNTM4dNa2XXyyxuGHK7QxKa9LnnrKzhaQHIhzfb5bZ?=
 =?us-ascii?Q?rgiq4UVkCN00CgXHWur/85g3dqHq0d0VX/zINBhsdbtKUuXH48kFt/AFscJy?=
 =?us-ascii?Q?kQ0w2xGWRKezNngSDzKEZR8f5sI3dz91IlJj3k5XCSAAT1Ch50rBPOwFovM3?=
 =?us-ascii?Q?UIJNRRul1UX2OxV5xajRHKYS9JtY22+k8nMOZ2twyQ3BCwvtmnbt6lpl5tbO?=
 =?us-ascii?Q?aNb5weilSMVMfaWk4iGGVDMX1LD6oU608RfnJ9Tjfab7gasaZZG4HiLipbJ8?=
 =?us-ascii?Q?cVgy6DkYbBKt4TRte1ldbr7sq6DSnmeK3ol1b4a3c+UoFFKyCyeLykBudE05?=
 =?us-ascii?Q?KX3AfPyfJtAY/O1EpcQmyCzOzsORiISDTmtqgOIoAaPCeEEG3nSH?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e5bacb3e-891f-40a3-0d29-08df5cb39f0a
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:04:24.8120
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G8ZAMhzDEem5CvHvHRl+96Qzmm5LMCPRPqH7joymk10kEjS/SCPNIPC/rG779UPeaBQs1sNMBNYi3gt6f04I+5bGVe6GPqbom0zIoxY80tPavcyGSzuoR4pyAVMd/VHk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10480
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement BPT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
bpt_cfge_data and struct bpt_bpse_data are the hardware CFGE and BPSE
structures, so callers must know the wire format and open-code
endianness conversions. This interface is hard to extend: once a new
version changes the buffer layout or size, updating the callers becomes
cumbersome.

Add a version-agnostic struct bpt_entry_data that uses native CPU types
and also carries the entry ID, and move the wire structures into
ntmp_private.h to keep them internal to the NTMP layer. Add a struct
ntmp_tbl_ops instance holding the buffer size and a pack() callback, and
select it via ntmp_get_bpt_ops(), following the other NTMP tables.

Reshape the BPT interface around the logical config.
ntmp_bpt_update_entry() now takes a struct bpt_entry_data pointer instead
of an entry ID and a separate cfge pointer, and the driver caches struct
bpt_entry_data.

A future version can then be added within the NTMP layer by providing
its wire structures, pack helper and ops instance. Callers may still
need small adjustments, but they no longer deal with the wire format or
endianness.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              | 34 ++++++-----
 drivers/net/dsa/netc/netc_switch.h            |  2 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 59 +++++++++++++++----
 .../ethernet/freescale/enetc/ntmp_private.h   | 20 +++++++
 include/linux/fsl/ntmp.h                      | 30 ++++------
 5 files changed, 100 insertions(+), 45 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index b0b9fa8ddbc5f..54b77c5ccd64a 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -958,10 +958,11 @@ static int netc_switch_bpt_default_config(struct netc_switch *priv)
 
 	/* Initialize the maximum threshold of each buffer pool entry */
 	for (int i = 0; i < priv->num_bp; i++) {
-		struct bpt_cfge_data *cfge = &priv->bpt_list[i];
+		struct bpt_entry_data *entry = &priv->bpt_list[i];
 
-		cfge->max_thresh = cpu_to_le16(NETC_BP_THRESH);
-		err = ntmp_bpt_update_entry(&priv->ntmp, i, cfge);
+		entry->entry_id = i;
+		entry->max_thresh = NETC_BP_THRESH;
+		err = ntmp_bpt_update_entry(&priv->ntmp, entry);
 		if (err)
 			goto free_bpt_list;
 	}
@@ -2400,24 +2401,25 @@ static void netc_port_set_tx_pause(struct netc_port *np, bool tx_pause)
 
 	num_bp = priv->num_bp / priv->info->num_ports;
 	for (i = 0, j = port * num_bp; i < num_bp; i++, j++) {
-		struct bpt_cfge_data *cfge = &priv->bpt_list[j];
-		struct bpt_cfge_data old_cfge = *cfge;
+		struct bpt_entry_data *entry = &priv->bpt_list[j];
+		struct bpt_entry_data old_entry = *entry;
 
 		if (tx_pause) {
-			cfge->fc_on_thresh = cpu_to_le16(NETC_FC_THRESH_ON);
-			cfge->fc_off_thresh = cpu_to_le16(NETC_FC_THRESH_OFF);
-			cfge->fccfg_sbpen = FIELD_PREP(BPT_FC_CFG,
-						       BPT_FC_CFG_EN_BPFC);
-			cfge->fc_ports = cpu_to_le32(BIT(port));
+			entry->fc_on_thresh = NETC_FC_THRESH_ON;
+			entry->fc_off_thresh = NETC_FC_THRESH_OFF;
+			entry->fccfg_sbpen = FIELD_PREP(BPT_FC_CFG,
+							BPT_FC_CFG_EN_BPFC);
+			entry->fc_ports = BIT(port);
 		} else {
-			cfge->fc_on_thresh = cpu_to_le16(0);
-			cfge->fc_off_thresh = cpu_to_le16(0);
-			cfge->fccfg_sbpen = 0;
-			cfge->fc_ports = cpu_to_le32(0);
+			entry->fc_on_thresh = 0;
+			entry->fc_off_thresh = 0;
+			entry->fccfg_sbpen = 0;
+			entry->fc_ports = 0;
 		}
 
-		if (ntmp_bpt_update_entry(&priv->ntmp, j, cfge)) {
-			*cfge = old_cfge;
+		entry->entry_id = j;
+		if (ntmp_bpt_update_entry(&priv->ntmp, entry)) {
+			*entry = old_entry;
 			dev_warn(priv->dev,
 				 "Failed to %s TX pause of buffer pool %d (swp%d)\n",
 				 tx_pause ? "enable" : "disable", j, port);
diff --git a/drivers/net/dsa/netc/netc_switch.h b/drivers/net/dsa/netc/netc_switch.h
index c61d3e3a366a0..f0a370dbcffca 100644
--- a/drivers/net/dsa/netc/netc_switch.h
+++ b/drivers/net/dsa/netc/netc_switch.h
@@ -178,7 +178,7 @@ struct netc_switch {
 	u32 htmcapr_num_words;
 	u32 num_bp;
 
-	struct bpt_cfge_data *bpt_list;
+	struct bpt_entry_data *bpt_list;
 	struct pci_dev *tmr_dev; /* The PTP Timer PCI device */
 };
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 5ecd47f54511d..1a33d88a94876 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -608,6 +608,38 @@ static const struct ntmp_tbl_ops *ntmp_get_ett_ops(u8 version)
 	}
 }
 
+static void ntmp_bpt_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct bpt_entry_data *_entry = entry;
+	struct bpt_req_update *req = buf;
+	struct bpt_cfge_data *cfge;
+
+	cfge = &req->cfge;
+	cfge->fccfg_sbpen = _entry->fccfg_sbpen;
+	cfge->pfc_vector = _entry->pfc_vector;
+	cfge->max_thresh = cpu_to_le16(_entry->max_thresh);
+	cfge->fc_on_thresh = cpu_to_le16(_entry->fc_on_thresh);
+	cfge->fc_off_thresh = cpu_to_le16(_entry->fc_off_thresh);
+	cfge->sbp_thresh = cpu_to_le16(_entry->sbp_thresh);
+	cfge->sbp_eid = cpu_to_le32(_entry->sbp_eid);
+	cfge->fc_ports = cpu_to_le32(_entry->fc_ports);
+}
+
+static const struct ntmp_tbl_ops bpt_ops_v0 = {
+	.req_ua_len = sizeof(struct bpt_req_update),
+	.pack = ntmp_bpt_pack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_bpt_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &bpt_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -1580,17 +1612,23 @@ int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id)
 }
 EXPORT_SYMBOL_GPL(ntmp_ect_update_entry);
 
-int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct bpt_cfge_data *cfge)
+int ntmp_bpt_update_entry(struct ntmp_user *user,
+			  const struct bpt_entry_data *entry)
 {
-	struct bpt_req_update *req;
+	u8 version = user->tbl_ver[NTMP_BPT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	int err;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_bpt_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
@@ -1598,10 +1636,10 @@ int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
 	 * which is maintained by the hardware. The BPSE_DATA is not present in
 	 * the request data for 'Update' operation.
 	 */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_BPT_ID], 0,
-			  NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU, entry_id);
-	req->cfge = *cfge;
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
+	ntmp_fill_crd_eid(buf, version, 0, NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU,
+			  entry->entry_id);
+	ops->pack(entry, buf, 0);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(ops->req_ua_len, 0),
 			      NTMP_BPT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
@@ -1609,7 +1647,8 @@ int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_BPT_ID), entry_id, ERR_PTR(err));
+			ntmp_table_name(NTMP_BPT_ID), entry->entry_id,
+			ERR_PTR(err));
 
 	ntmp_unlock_cbdr(cbdr);
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index 710ab88560c7d..c356060a17bb9 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -350,6 +350,26 @@ struct ett_req_ua {
 	struct ett_cfge_data cfge;
 };
 
+/* Buffer Pool Table Statistics Element Data */
+struct bpt_bpse_data {
+	__le32 amount_used;
+	__le32 amount_used_hwm;
+	u8 bpd_fc_state;
+} __packed;
+
+/* Buffer Pool Table Configuration Element Data */
+struct bpt_cfge_data {
+	u8 fccfg_sbpen;
+	u8 pfc_vector;
+	__le16 max_thresh;
+	__le16 fc_on_thresh;
+	__le16 fc_off_thresh;
+	__le16 sbp_thresh;
+	__le16 resv;
+	__le32 sbp_eid;
+	__le32 fc_ports;
+};
+
 /* Buffer Pool Table Request Data Buffer Format of Update action */
 struct bpt_req_update {
 	struct ntmp_req_by_eid rbe;
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index e756b6f8d9e16..ee07e959ba21a 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -244,26 +244,20 @@ struct ett_entry_data {
 	u32 esqa_tgt_eid;
 };
 
-struct bpt_bpse_data {
-	__le32 amount_used;
-	__le32 amount_used_hwm;
-	u8 bpd_fc_state;
-#define BPT_FC_STATE		BIT(0)
-#define BPT_BPD			BIT(1)
-} __packed;
-
-struct bpt_cfge_data {
+struct bpt_entry_data {
+	u32 entry_id;
+
+	/* CFGE_DATA */
 	u8 fccfg_sbpen;
 #define BPT_FC_CFG		GENMASK(2, 1)
 #define  BPT_FC_CFG_EN_BPFC	1
 	u8 pfc_vector;
-	__le16 max_thresh;
-	__le16 fc_on_thresh;
-	__le16 fc_off_thresh;
-	__le16 sbp_thresh;
-	__le16 resv;
-	__le32 sbp_eid;
-	__le32 fc_ports;
+	u16 max_thresh;
+	u16 fc_on_thresh;
+	u16 fc_off_thresh;
+	u16 sbp_thresh;
+	u32 sbp_eid;
+	u32 fc_ports;
 };
 
 union ntmp_fmt_eid {
@@ -321,8 +315,8 @@ int ntmp_ett_update_entry(struct ntmp_user *user,
 			  const struct ett_entry_data *entry);
 int ntmp_ett_delete_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id);
-int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct bpt_cfge_data *cfge);
+int ntmp_bpt_update_entry(struct ntmp_user *user,
+			  const struct bpt_entry_data *entry);
 #else
 static inline int ntmp_init_cbdr(struct netc_cbdr *cbdr, struct device *dev,
 				 const struct netc_cbdr_regs *regs)
-- 
2.34.1


