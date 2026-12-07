Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808A3606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oWCn6aEl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZ2L52xVz3bWn;
	Mon, 07 Dec 2026 18:47:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796629658;
	cv=pass; b=ZoPLzb4FbvMaEAat7p139F2VG+NB3c26RnxwTiv//LTsfVlWOWB2uOP2hwun7Sd6UrhrTuUuFJlbpYwMDpRvX97nC0RyriwWeon8v/aaKMuWKGLzfiJ0uzpSi/VEVdZFnMc1XVPryx5HzH0clXfjQVzaT2LcttxJtA7wfeYugqypCz4cNUGsZo/pbbkZs4CwzsNC5ppxQ9tZ6Q9NUhjZbOWl8cYQXZeXMyjeXIcX2ARR2bhq1zaHbaNI0Bo6pPVAEjsKr70qFXln87pgxpCTBqWmrsTnBUS7X6Yp4zIaZjlTQfqXS9o/MftoQG9POEMPnm5p9kN3XVdAb+8nGCJL9g==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796629658; c=relaxed/relaxed;
	bh=/UELgNCQUn91WWvmIkS9luPNWkAZ2pRYBYr/XoxCkTU=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=KPyYg7GmKhrAqto3HVpBn+QlVpXOzkJB3K1JCiNRaH31SN0ahgvYQ3orLJEJwyGc8vKwxwv3TVHMW06r0tBK7vEqcYy5EwFWHuXKFG5we0pMeTKEOnJiwDvOE5lQ7MZT2DF0Hl7VdL5zMOncxt3RXlgHbvWoL5Drgd25/mcRF2fNAd/yGzWaax9G/R/lWRF7KQjx+RuzUq31EgSErWRwrcVd29hPzIx+9nOeVmoPJJZf2sfUJqNtaRhFNqx0GT9l0SaN4yccXB8Tdbz8reKgVkKEvycDYvAkTEH+aRTMgRugi08nCm0ORzXXJ9FvyMR75C8/LVj5xqc7QKFEAh7DdA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oWCn6aEl; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oWCn6aEl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZ2K67pRz2yLY
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:47:37 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YZie0sAS2Xui1IgjE4yUhml+5aGTQaSMn4Q+V1COAoqVvbA4ZNvB2p67NdMXXWJWQC8IYfUek/K24qtgETi7Ty0iHler45P+VSmeJYF0rIHZhl0nus+NE9yQepCgvF07UHybyoIqDBjhqtNmpIGRpYSE3oouvjuUZnJEEBoyJcpa+a1hcdh1FWBJqbA2oumaupA+ug2nu4B44pjS5li0/xX4Q0sL/suFG6/n48V9QCpGmHVCK8k76nQqTD78rowngc+EnAhhPOCzS1pD38tyM892ZwpJyBUwwaXfs7mEr9vaKQBNNOT6727AbIDAgHu6auxOVTikx6Z887nIHbUruA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/UELgNCQUn91WWvmIkS9luPNWkAZ2pRYBYr/XoxCkTU=;
 b=MjB9rt2gL7WIXkJJLvWRjvTKPes9pzcl+dYPI0ugjp4egUxulltqGqbNKzG28cPkrk/wDEvDw2bxnR0QW/UUb2IOEYOWuDqrSPkk75P6CU1KzJoXT43FJ/qxo+xFEbR9l6CZcttxfdaSJlEA4PFqCMtjPVQo5Iv8CCgxzRwW2sKdqMVFvGEwdrO6LJcoHofRSkSVqAjJCQj2ELEZOHeqXTPnBupcPy7x9j30tTfgPVApefPtT15+/BD6sZ/4iJJ7uwHPEeyLEgI+oQpahiHust9EHMpoF6kkVsB3lJoCEjetURU0T/hFEjAKxzw+1+wzYRriVdlnL+NLqoMKAbaT+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/UELgNCQUn91WWvmIkS9luPNWkAZ2pRYBYr/XoxCkTU=;
 b=oWCn6aElvcN6ZSTQ4lO8UyIF/eZsnN27oYuvkkbzNhON6rdVW91F9DnZz8T6Vx2qIODRquZ3HGyQ7BsQv3ls6ZCIDMtoplcrZqNYaV84POitZQxWeMUm3PwLat8F8c1PiN9+uSvKtNh2Gm6x8qTla5BlWLO6ZxDe8k1TuoMjW+XKCRybv+s4dZT7MbZtqqdMwI3p+w3VaP6VCYrdTdc+pIdkbNHvTYnJwnxB4lb67UXR3/NWkBALMn/5IlYjzqhlSN/yaf6HPIXqQYjbXl/MXXEmmaeKruUQQWhQ5Hcc6QkfJdExLFTfGXNRoJTcYSBA4kmkW+YN5a7saj75V2JcKA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by MI9PR04MB847236.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 07:47:21 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:47:21 +0000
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
Subject: [PATCH v2 net-next 14/14] net: enetc: convert the RSST to the generic NTMP entry helpers
Date: Mon,  7 Dec 2026 15:51:07 +0800
Message-Id: <20261207075107.1711731-15-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0155.apcprd02.prod.outlook.com
 (2603:1096:4:c9::18) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|MI9PR04MB847236:EE_
X-MS-PublicTrafficType: Email
client-request-id: f597bd01-5389-4b81-9ba7-69bf034fdae2
request-id: 7037eb87-2243-4544-bc2c-08df54365360
X-MS-Office365-Filtering-Correlation-Id: 7037eb87-2243-4544-bc2c-08df54365360
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|366016|23010399003|1800799024|11063799006|261009223027099003|921020|22082099003|18002099003|261028144727099003|10067099003|56012099006|261102130727099003|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	vvn6PNR5Y0xWqXUuduuv0zfQomvn0l9Dvx9BUFEgGUvodmQeH/GuWcm/BE55WsQZBz4Nr1TH5piCEQaUFbbYC9Zb2ITq9I1gtdoV+KSrz7KWPAWHWiuOSTX0ITVhS9519g21nI6dMHJSTi3b0SdSsFx6Msyyj4pNQPwsLaefkPjUDFJnTyv1U/fFPDqw5ESE3MJ7lTdDToqwOZqf/jrts9Lne6G7gIhyqad+QQBiZC9bzVBBv4dmcDcKeq4PPLqmXRepS88xaCMedZoKVn3741C56xfpf4bKlJ0FkO/iitBwR3KxYHxObNfmTNAJlVPBKFJ2KvMRjhH0Jh3LfkBxN5eqPHP5lGvyqVVs2YNdhKyAZ+mtQSQoR8TMUqffvju9anAOMO+lkKAZ3A1lpK12Jt6Rz19g8mCiD9ObfH2CMM9b4X5NEbH5cF/IA8gvE5uTNfw0tGsjrZTbOkxu2GZxwug0jNoqKRNxnWFaChQ627ypLtFc+9auZVeR+uRUvmo9U2MbMXmKDVMuuCTAuBaKaXNLRjbvsmLN27E52YXKeUq87RmeUIscRi0djVFFLyhL9kOTke2/86Qo63jCz8wPuP3tvF2JGAWnhPSUu0ZWsLOqcA8rQoYbViRQW0xCnK2V06iWAbUUqN8cdn4kjqNFNTSjsHdLnSf03uts+ySRntQCYZ3CW+UFAn1Adu5qcKUxIBVTypBs2ionm7ki4vqPkg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xTGX8dVX89+4CzyTCUN4MGWRtXnUc17NARZ6pOoglcnQplPsGCMw/DkVvzVs?=
 =?us-ascii?Q?OOSycED8LW07o7uYhq/YUqFFfQ9QPor+DG4lrvvbxOIcc/UtAtEeW57rdUTx?=
 =?us-ascii?Q?kZW/qUHag/apVhnEy0UGE+maj66FTTVIwqtmCQD3T7R4DKaVTA4itGU5Hsaj?=
 =?us-ascii?Q?S7xkFEy/ojC62JbnbWTI7dWG+eMga0Y9+OasiE8PH8xZ71x9P9V7niew4aOy?=
 =?us-ascii?Q?3NhtKdBU3I7ZGoCs683a0CQl6ipIfK+a3Q7kjIt01i35YA62oRtcCL0dCIf4?=
 =?us-ascii?Q?pt3B6gOnlpnTj7pyxkUGh47toLnxfkwhO/0AIx4MNbQm+PcwIKlfTOOoxML3?=
 =?us-ascii?Q?mfTACtmHccZU5znc+JhqW1yQNzaD7HJByiE0Bk4hr+RgOoJ2WH1H8xRQnhAe?=
 =?us-ascii?Q?i0hMcH2fJwcZDjq85ozvFv18mgrscrQz16Iiy8mxTy2YHmnTOVgsBXx1nHmC?=
 =?us-ascii?Q?M3WopmxJz4wOmmMTH63K9gsSzLjMj1d1HLb7x3w/iFff0oraSLWAsFPls0VA?=
 =?us-ascii?Q?bwHLKSL+oIUrWI8t03fSNuSgTI3X61+eJJ0WctxU3Hbxh4xRZPMABBBeITRU?=
 =?us-ascii?Q?0KDvZK3PMSLZn6oelNJ8GSXVVGNbgz2l8LWoxhrZBdJjIdwZgPiNn+d0xvMU?=
 =?us-ascii?Q?kEeWUthNAgI8x2g5l6+6KtwSQ6bn47sfyis8NbFnjEdfpR5CvK5OofEvsSe9?=
 =?us-ascii?Q?oAbvdgZMvmFB9YZyFNRjlZ0TAk6uPjLlYZpaZul8N9P15E59XXXKvbwk57CL?=
 =?us-ascii?Q?oAYVMwdvX+PGUoC5ZEbPW/qGh8PWVdztpd8NwaSkODaQaiBboWPDDJHwCu5T?=
 =?us-ascii?Q?EF/uGKoT9Fv0T5+G5L68pxa07828p22jx587R7+mq2e13txD0sA+pxwoKKpl?=
 =?us-ascii?Q?k0XVz/VmLqXOubFiA2uUXDv9FxIpOSrOOVnWPDLLekbaACWEpUNKOVN+iymI?=
 =?us-ascii?Q?eaL7F36JW5DLu0lKCZPj3Uc1a5i9M7ofBjCinrSdGEKrx1c1fKTk/0yZC5yk?=
 =?us-ascii?Q?F4KrFuz1JmhMnv6/F3okiKUv+ZbiEuJSp7tqYaBXcjW0IvQqg7PwOohNqZjQ?=
 =?us-ascii?Q?dLvbPacqg4RoJWsHGbjIeIeu7F3FmZFHR6Cyih0SVGl9Tl0WM61UDOQcZel2?=
 =?us-ascii?Q?AZcOUR08/HdiGFCQF9ZR9kztIu8x9bGcIJvl73sFsx8hmIMIX23wB4xxVsk5?=
 =?us-ascii?Q?XXjDTQMfNpid2Q9SP5h4tPx83Qpq8wAHAv8Oq7iZ0I/hr9WM21Fsur0lTNvQ?=
 =?us-ascii?Q?uuFM9VmpXfw1/7t9fmz8InS8+nUytCRWgsAmXSdGT5sdAnTS0By0XLAWpSrs?=
 =?us-ascii?Q?yprEl6Tkbbyvki2UGNeC/lXKsmHsqhzncZi6gjNvUyas1b12gKgKsyxz40eH?=
 =?us-ascii?Q?d9wE5FDqaoQvAzWr/Cp5U3l2TxFqqLuVjp+1GmziefDdKgPQZFjKWrRu60qe?=
 =?us-ascii?Q?iVU5VdXKegVT9UAs+nlqqw/DQoh96Be84RwfZz0Q52ZOjB1n6mISCGwI0aei?=
 =?us-ascii?Q?/9KjdQ6jFCFf+6k6dGZRc8LmLBL02pPoT2m2rjJKNbY1R71vj5VVSWE5q8he?=
 =?us-ascii?Q?+04hPJUxCvBlIjj9xChvd2D8dQ13pGA5xHPKI/CFs9v816KggFcECzkTg5gN?=
 =?us-ascii?Q?qsBMHFqq6+RMORHK/ZaSjHX8kKirhi8wICoPUwL1zgXLqo3t/3+Ja4pGwaau?=
 =?us-ascii?Q?d3ZZigby2PE4US0Fj8RaZSldEtHOjs1ii4FxgaHCa+rz0Wh1TeWhBp82JKnp?=
 =?us-ascii?Q?AcaLl38SQKuHH8CfiEb5jUhZbXgp2CzHXqQiO6lMZbnN/fvmdG4m?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7037eb87-2243-4544-bc2c-08df54365360
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:47:21.5093
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FmpKsmj8bPLve7gaDiY/TG/dBgfIpI8mkxGV058v2XY5cqSjK6Cv2V1sIqV3+BoWMTgSNkYNgp8REecblnZ2Y31YiqtpARKpKbsSYlB3ZhsvdSwIQzwd+/+OcbA/bLPs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB847236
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
 drivers/net/ethernet/freescale/enetc/ntmp.c | 112 +++++++++-----------
 1 file changed, 49 insertions(+), 63 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 4e3aa41ae826e..5d8ad91782514 100644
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
@@ -1003,82 +1044,27 @@ EXPORT_SYMBOL_GPL(ntmp_maft_delete_entry);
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
+	/* RSS table only supports entry_id 0, so setting compare_eid to
+	 * true is meaningless, so set it to false.
+	 */
+	return ntmp_query_entry_by_id(user, NTMP_RSST_ID, 0, (void *)table,
+				      0, false);
 }
 EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 
-- 
2.34.1


