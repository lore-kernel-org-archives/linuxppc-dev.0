Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5E6606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Wm6gl60e
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjM75bKbz2yTK;
	Fri, 04 Dec 2026 18:10:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796368243;
	cv=pass; b=DvJpOdbL4MMyPkuCd1CjoLiBHIXOb0NBT3sMg0ndVe87Tb1vgRKz9LNT69cecv8WXFAV+ncaDilRGQbwtrHfW8K4fpxGqtPAWQ4I9eoQM0g1yV7M0y2ITHJhMYEcHyOVgWl9bns4AMb0Ff4TKtXkPNv7WX4rjDouB08456UYxI+NLczUWeygq/KHr27dQEDHc2lcpwWUQ7votmTWBOUauwyxfNAuvyKnKI5vzp9p//KfKMbCWlV0qia6H0s7dUsFkF9DsZ7zP2+NaB93MqNPCQvcUnsLqqranWJj71zxlm+JhTb8317GoIO5uJ+cFU9DzzFsLaXamlPtqSbT6qFpkQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796368243; c=relaxed/relaxed;
	bh=xbELmGSCeISLBaX3KtQw0pZ5T5l9FGpXj7rE/H9smpk=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=cYQFl+h5lCyEVMT5z9jopFFfzOC7Lyi4uhWBB/VY0Fcv88WsTJrqkw9vNeOlXEH1w1NcrvN6w1DP8r/t9Mb36DSHxaWeCkfyecaEFxlaluj9t2TSgtC6F9HjuphHb3m4dts6zmYs4dkSea45wP6SS26I4stoqh7zNYRnOCqbkXQOlamC2lWNXnkjF4mikcAlkEgDG4z4bEG//5jGHd62936ab666dBG9oCfLkuFjPFZMMG8cDMjOP+iqydE7mkWkllCG7N7PnunPgLwZML69hPTEi2LMC71KV52VE7tUPJddKXCFyHDmQBLoID8Tum6RXsBT/RC+dBC7mFS225leYQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Wm6gl60e; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Wm6gl60e;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazlp170120005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjM707qhz2yLH
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:10:43 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bM6Y2DXrbM6OYnXyEZJNV+y0ewKzXJBtp/dIJHFlNxezBcmLhHKFobw/7z6XteVJgSVxCT7OXd5uxSFVpJU35R3aAgdQ8MAH7pqpYBOqPiEkCmw/v9hGdAgvsgtFWBfXxjNmDV0ecMzRhgNSecka3Mhyb/CClii9Z/5LQ2sFYeomg0tIAwNc2FbYvcsb3TeeJCoubnY6K6H8NPsDODQ0lQ1rB65xBblzbIbVyS7BBBYslTNdzgchY17rIDg8KuyznAyGmSDhaNun78HJQIU6VzIPneiPtWOWvrp6yfdOcTi/pRx+eXil6888GEonia9Z3NohWPy6iju2w4yfTvhXxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xbELmGSCeISLBaX3KtQw0pZ5T5l9FGpXj7rE/H9smpk=;
 b=XiKcODoizHsnBQMP/nEAyLuxilyAJ9fBzSz8/JbPMTNgweWJwb/5iK3++Ddx/cUDqtugOEBuAtFJ+Oo2SBJr06L9V3oj1i3khtIVW7WNDJLEg2rcCYzz0A7ci/jnfcj2WwMpWw95KHwmY02P07iBMrk1zAODVn11IGa9TSIHy34iv3vnWjjXMLzLNURpvrcrTdqJ1kn0LL7QUMkZBFckv9VFBpYr0D0k1G5zdIyIqzKaO+JFKQ4Y5TcgY3c51TS+VEA3AawJOPvcwUe9s6B8JLlbUoZ1wxVdSO7Fjye416JM6ZQ78J8li7fWPICnzwbEAzfiX+nGlHWs4k92q2Ov4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xbELmGSCeISLBaX3KtQw0pZ5T5l9FGpXj7rE/H9smpk=;
 b=Wm6gl60e3y0Z6wEPaCOsmXOAOgsdp3XfOFhmszhEiaFYkQZP+ru2V5CbQQlKWn1j7B65PeUqa/DWVpwUSHz6RKTVYkBc/sMo20bVwgYsRqixQffgO0DmJSOnl1717Tu5AW2Wy+e0YwJfyhTx7xjvf44ge2wzCQ46G4l6WT63Kg/G7++f4c/ajoeaQKR0Wb6Tv+X8EaJ1gEJVTEBZx/u4gI+JCtviIOS4Zf0eBqtnqcRdvT1xWN+YfwpQx/jTjtQ8X45CTx0OwC6VH1rYk17YZyAmp5Efg7konyC8Q+0Mssoc+UT3t+EiElBsUqAWI3NVKpFy38fP97TCug7hgwDPzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DU4PR04MB10551.eurprd04.prod.outlook.com (2603:10a6:10:588::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 07:10:27 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 07:10:27 +0000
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
Subject: [PATCH net-next 14/14] net: enetc: convert the RSST to the generic NTMP entry helpers
Date: Fri,  4 Dec 2026 15:14:10 +0800
Message-Id: <20261204071410.692071-15-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204071410.692071-1-wei.fang@oss.nxp.com>
References: <20261204071410.692071-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0012.apcprd06.prod.outlook.com
 (2603:1096:4:186::13) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: fbfe373b-f0a4-4511-faef-08df51d5ac49
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|366016|23010399003|1800799024|11063799006|261009223027099003|921020|18002099003|22082099003|10067099003|56012099006|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261102130727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	frpYUJVPrEEimgqyc4Rf/lSxsa1B6RZjBbsphxXw2UL/iEcoopRBSaBwrXKbDQgm+/V2JVfRBGM0uw2cJ4U7fGwlFjfg7XZJYXHYdtc6BDjl42rHL0WiiFfSE2nEIWkiifaNXo4lZsIXU16DTZzlxXn2h8wZo8kp3EgMo9vpFujIVsz/oUE/UYCQmSc5Ujr46PktMnYTJXRbTSB3Uf+hGxOTxpzWBrjOsbh62IswHEjDDppQvUl7ZNs4n72RUnWkfLtcO1bycF/bS+KLYw3eybz5tL1PvFJJT8AKkNCOw764cxoaJEnCrblSwmWPL0vNLtwUgZ56sTzyAN3sGSv3RZ5g/Es7ngw42ywbT0keuBhepNUZGn5ENAb4v9u2VjJw5omAMs4yzNxJ6hcSVRZZyFU0ns1qqMHyvkeMkwQo1oCvrf/HSAnrRuy/PzHotkpaSRZoUOOCzV5bfuHL2PC0IPHSrDc0cguGdkorfBzxa4YP1duh8JH0GcKvEfVmJTAM89/8keKPVOn/jJL+M2D0+ODPhpqIkXtGT/ghxbXQpkoinMBPOExfCqikX7J4CLi4dmeHCmO8SqbnAcoQJVQbR2echjvpNtQCiyRYVZz7s70JTq8Ut534Iln2iaRkPPfxbPulvbP/8bt/Cv+Z/Drd5SmLxjCLBL27sGZsMveCzJ4AZTt1zvCYZpLoC/xv4BaZR7JNrvB7Nz33w1k8Ah9oRw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR04MB7216.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(921020)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261102130727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4Vcyy7AGhREqW3/JWBYPz/hynCssa1Hajrq5FEI5XJ17mBXHxuhQ5YTbSHLE?=
 =?us-ascii?Q?Ir1lSYI3cEoC+sWjBUTEmg2mWwY3N5HyTO99C7CTnLLbrHaHH28i0XVVMO02?=
 =?us-ascii?Q?xLF1Hm/ay83S99ZRSAZq/C4NnUCC31cEtdtVKQFcdk32u/sSVRxYlA0s5EXd?=
 =?us-ascii?Q?9PREbYfgkJZiJ4AtSnE0HKohVLzRb6s2P0CZs21eszMcheFzW5brWhIT4zVg?=
 =?us-ascii?Q?MOLMsZ8iLAkP2VsnRXLrDjmdYAlxHQ0v/ycYTC4xh39itrf0AopydViLPBpG?=
 =?us-ascii?Q?svkUJJduJwuLsNQgNnkLuiwfR7FVzxVypmU5enYsk7J01D2A863ohMROZBBN?=
 =?us-ascii?Q?LbCDCnLeuePnMW7mOXXQsdvZb62TbEgZvw5qtEtASH4nLI/rjxf2IjanDJCU?=
 =?us-ascii?Q?Imj3iGeWzrDvLfvuAcLZB9VRkfxEV/a9Ie6RcGeoOPGA1L9m0sSsKBIWTqb6?=
 =?us-ascii?Q?LVHAfoodwIdcfTWxTaCzFbQr2TgtTiUnfNBYL7PSs51Zzk69Ifl9/7GNBaGK?=
 =?us-ascii?Q?jwXnfpNWHe8Sftfxw0pNSY+OxJdWMu3JKVqUQsEn63kj5kmQ9xxYBhJ48WQ1?=
 =?us-ascii?Q?N4Mem8XQFGDygbp1gF6rGt+3HZQFO5onsLHeLBqFoDKWfDxWXf85OkYFb8/b?=
 =?us-ascii?Q?lwHMPqDmjtGQrUcIaJbaqWwd2EamUtf/iFqp2tLdH23q6MwaJ76fqJj/qXcI?=
 =?us-ascii?Q?apsFLIT2yXJ4A3u81Kj0bKXbEifEAjSDamalBAag9GoPtrk8FPLwAZwCb0WZ?=
 =?us-ascii?Q?3mXXtzOmf4yhj+liANfANlpCjHztOIDVY66s5jAoIYSa8XKZYQKJsnM3fuYB?=
 =?us-ascii?Q?C94rFHyReDgOfOqeii5yPOToVxFfa35cOeLR7hRP1BAdm5Z3sH3171d3Qh77?=
 =?us-ascii?Q?Y/51EUAG0/BWKa3xwE0yjzzzOoBgx1O4hb3hmxTLTg8AM16mDGMdLCY/gDxm?=
 =?us-ascii?Q?t8uWxJDcS7T/2UByjaopjcgqMVx8LMc6k7HhQ/5xSD5FKXv5eB/dKcCMl5AH?=
 =?us-ascii?Q?pyYtUlrkOya+Wt8uo7C5wYrO7eedWTzTYN/d3S96r0ni2Quh9WASY7+eD4Uw?=
 =?us-ascii?Q?UGAliL15jsK52ea/EvIGMFsDjoObHUP+YUxVDaNMA8sgyqpYE2gIWO2zPA1M?=
 =?us-ascii?Q?0qe3WaCmHc8xT5DqbsCwIuxSQTGvluPHgYQg+cqwYzFKuNA20LQs+hagoaMx?=
 =?us-ascii?Q?LIzekLdczCca8fN1q+3cFRpVvqW/LxA6e8GIE23IscB642ptdvN0riaw02WQ?=
 =?us-ascii?Q?wiWN0Dt8zfTIcg+OOMxv5WA+k5gLaJ2bk/i9HV4gGh9jYatLq/d5k9087DYj?=
 =?us-ascii?Q?jokJZYp4Dghfqxc5qqviwI+AbSn7DMo5NNnCvvr0owsdmQELAIsa8xSEOjzx?=
 =?us-ascii?Q?sMLpNmVVvShx3wZCn9mWt67Bov/3YFGa6wqpt8JcN+rOPPEnuBYFksrJDQjG?=
 =?us-ascii?Q?pgfGvsFlWVuyj8XHZDRgs62sYvjAyR67/Er51EtbeVjQ+aDZyZj6tX+oPq9W?=
 =?us-ascii?Q?Dr1R0iK9oaFskWTbJ7LVMp+UikRLBCd8X3ma2YGohZVhQC5ygyn1t41dP/vO?=
 =?us-ascii?Q?y+Be4cU8Yd7wEcbUJnBthyhMbFHC2Gh8LKwGZXy747RZ+pHrBzUsIfqP5zDr?=
 =?us-ascii?Q?aNT4tMIEuUCPtI5moVEvHCc2/ENm1khr922MyZa37M0If6IvjetEgbq1NBES?=
 =?us-ascii?Q?8d9hApb3ncWrOn+Z7CfgYkAyfTsND4ujSeiZxjKKMNlfLzRN4hyv6rLwUKyr?=
 =?us-ascii?Q?iLJu/yro9A6tU92gl2ELGKLhWiiglD9TX5BLCqsafKCEwcKjnRlj?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fbfe373b-f0a4-4511-faef-08df51d5ac49
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:10:27.1695
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y66qKhig+QypNgyQsx1UKqmUMrPRGQotLYdypeuE4wzkRDBheqNyRpqO4gnS7UApAk1BNVOj9wq34J3N35RoRRJph7uhp53OC0dz3Vo1eyBPie25WD0BuuGNN7G6ar6h
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10551
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

The RSS table (RSST) still open-codes its own CBDR sequences for the
update and query operations, duplicating the logic that is now
provided by the generic ntmp_update_entry_by_id() and
ntmp_query_entry_by_id() helpers.

Add a set of table ops for the RSST, moving the packing of the group
values into the request buffer and the unpacking of the queried
groups into ntmp_rsst_pack_v0() and ntmp_rsst_unpack_v0(), and
register them in ntmp_table_ops(). With the ops in place, convert
ntmp_rsst_update_entry() and ntmp_rsst_query_entry() into thin
wrappers around the generic helpers.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 109 +++++++++-----------
 1 file changed, 46 insertions(+), 63 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 0622e7e0b5756..1c295dc6d5059 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -347,6 +347,45 @@ static const struct ntmp_tbl_ops *ntmp_get_maft_ops(u8 version)
 	}
 }
 
+static void ntmp_rsst_pack_v0(const void *entry, void *buf, int access_method)
+{
+	struct rsst_req_update *req = buf;
+	const u32 *table = entry;
+
+	for (int i = 0; i < RSST_ENTRY_NUM; i++)
+		req->groups[i] = (u8)(table[i]);
+}
+
+static void ntmp_rsst_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const u8 *group = buf;
+	u32 *table = entry;
+
+	group += NTMP_ENTRY_ID_SIZE + RSST_STSE_DATA_SIZE(RSST_ENTRY_NUM);
+	for (int i = 0; i < RSST_ENTRY_NUM; i++)
+		table[i] = group[i];
+}
+
+static const struct ntmp_tbl_ops rsst_ops_v0 = {
+	.req_ua_len = sizeof(struct ntmp_req_by_eid) +
+		      RSST_CFGE_DATA_SIZE(RSST_ENTRY_NUM),
+	.resp_query_len = NTMP_ENTRY_ID_SIZE +
+			  RSST_CFGE_DATA_SIZE(RSST_ENTRY_NUM) +
+			  RSST_STSE_DATA_SIZE(RSST_ENTRY_NUM),
+	.pack = ntmp_rsst_pack_v0,
+	.unpack = ntmp_rsst_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_rsst_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &rsst_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static void ntmp_ipft_pack_v0(const void *entry, void *buf, int access_method)
 {
 	const struct ipft_entry_data *e = entry;
@@ -670,6 +709,8 @@ static const struct ntmp_tbl_ops *ntmp_table_ops(int tbl_id, u8 version)
 	switch (tbl_id) {
 	case NTMP_MAFT_ID:
 		return ntmp_get_maft_ops(version);
+	case NTMP_RSST_ID:
+		return ntmp_get_rsst_ops(version);
 	case NTMP_IPFT_ID:
 		return ntmp_get_ipft_ops(version);
 	case NTMP_FDBT_ID:
@@ -1002,82 +1043,24 @@ EXPORT_SYMBOL_GPL(ntmp_maft_delete_entry);
 int ntmp_rsst_update_entry(struct ntmp_user *user, const u32 *table,
 			   int count)
 {
-	struct rsst_req_update *req;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	int err, i;
-
 	if (count != RSST_ENTRY_NUM)
 		/* HW only takes in a full 64 entry table */
 		return -EINVAL;
 
-	swcbd.size = struct_size(req, groups, count);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
-	if (err)
-		return err;
-
-	/* Set the request data buffer */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_RSST_ID], 0,
-			  NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU, 0);
-	for (i = 0; i < count; i++)
-		req->groups[i] = (u8)(table[i]);
-
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_RSST_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev, "Failed to update RSST entry, err: %pe\n",
-			ERR_PTR(err));
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_update_entry_by_id(user, NTMP_RSST_ID, 0, (void *)table,
+				       NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU,
+				       0);
 }
 EXPORT_SYMBOL_GPL(ntmp_rsst_update_entry);
 
 int ntmp_rsst_query_entry(struct ntmp_user *user, u32 *table, int count)
 {
-	struct ntmp_req_by_eid *req;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	int err, i;
-	u8 *group;
-
 	if (count != RSST_ENTRY_NUM)
 		/* HW only takes in a full 64 entry table */
 		return -EINVAL;
 
-	swcbd.size = NTMP_ENTRY_ID_SIZE + RSST_STSE_DATA_SIZE(count) +
-		     RSST_CFGE_DATA_SIZE(count);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
-	if (err)
-		return err;
-
-	/* Set the request data buffer */
-	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_RSST_ID], 0, 0, 0);
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(sizeof(*req), swcbd.size),
-			      NTMP_RSST_ID, NTMP_CMD_QUERY, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err) {
-		dev_err(user->dev, "Failed to query RSST entry, err: %pe\n",
-			ERR_PTR(err));
-		goto unlock_cbdr;
-	}
-
-	group = (u8 *)req;
-	group += NTMP_ENTRY_ID_SIZE + RSST_STSE_DATA_SIZE(count);
-	for (i = 0; i < count; i++)
-		table[i] = group[i];
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_query_entry_by_id(user, NTMP_RSST_ID, 0, (void *)table,
+				      0, false);
 }
 EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 
-- 
2.34.1


