Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7134606A6A9
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dPz/4NYF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlzm53zFqz3bcr;
	Fri, 11 Dec 2026 17:13:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20a::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969621;
	cv=pass; b=fD+CwGWILfiforJN1ADp7Rk7Zo6n/BGGWEzY/+hZ5th8iK06RMoHGpO5PmfMdnV+bMEQZWBFRH8c1rYGRWR5CAmK0RJVtrP1v1/Rp8zMYAtAdpjh+ic0VUYVoBRUGl0WNmGBNVCtBC/T4xmJTsEHsUOZ34GdxtqzH4rW162fUCSMeToQC4yObtp/0ZZu8GlkvtGaMDLOy0bSuJPLsjw1RM2EjNkXQzKD8iepY7jcF1aYrxmzIT3dYm8y432ej30qk+JzLgya9Q4fpm0u1PSXiADCrPBG0SaynXfhLme8xJxh3w3OscdFl/NLwvAl0dkRFaGr9S3vdZpo0ltuXoaVtg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969621; c=relaxed/relaxed;
	bh=Lyb2TTg7HOQ+jnPq1TSX3IgUmhI8SW6EzfXQI3V11Ec=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=RHo3hlG4pV5azXq4gZcrPEu+UWHitg8/P4yn46U3cLQ0O7Zdn/nWNN8W3yNRF62CNo1xbOyxZxaqvNQ3/V8K4XrdC5sLH7J3leUkhwgtK+zXqIXLGOFNDJLYsAQ2HLNBhA9auT5DTPLzfWs8ZyjIhUBtXckVLNXbg0dGLFyEjDwXLAHCyriQmN99FjDQ9cQTHAPyv1f/UZMzpJbpMMPsRsMZtBoOCWlYZ/mcIPMW4yuUnW0Ot69pMbbLMU0yGle0WbzPpEzxsYrjp3nV1sRmWb6VqmFsGaLC2UCoEwPqb+V81zF3ubKx4kNrrnQy16q6jG2euGDQtN3S2XWHeNjf0Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dPz/4NYF; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dPz/4NYF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20a::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlzm31Zjxz30hr
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:13:38 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D2Swk6jaMKpRhCWytdLvWjtU7VoCwPlTtozdJVhTBLWNxmfH2lkjg2rXKFAAniSBsy8kICcWakBqx4LTPdK7iZaakj+yi1Quxpv8f+y1Yu7q8RNwogWY1zop0QGfraAkbS6Nn63qSNGNIhAyXn6zs/JHZAIQnL/Q0GIBOLCOMocCuWhCDnyBluydGjD9MH6qq//mjBdrofqL1L7pCb/GlXaOYglv8Q6hZu8qYH4yhrNPAfDfLxQv9Dh5K5jp1ofQ33A0sW39FeKNbbopS3jkfHNRw3WMaFQN7ajNxJmwVJcUba8WibEiZmfZW0kQRiwfJL3JRFVJ8rsguzqancVOEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lyb2TTg7HOQ+jnPq1TSX3IgUmhI8SW6EzfXQI3V11Ec=;
 b=c6gCpJTMK90YQVmsSB4hgIaIFk1Ass+SULjs4s+1AUvma+s8AcAbp/Vt4T8pTsYWWE7WbNzEn1BPpKWInaSftt/wLPaprdpSDxno7tFpQD2iot76Fm7yoWpb8FpbPlRZTgT1EU0DlDfSyh9VN1Jx5tsyiMIi7w9HXcHaglHjkyYWeyJlLG/4CSP/hQP7wemNLZrMcP18e7I3ul9kG5mZOyvakcA42jPlyE6+VOkZqZ6i41gLP7/Rwl49ViW5Vns362puR/zEF17clxxRdfS91fEDMjqfgLTIv1CPG719HB6marCd/NCP58XUZmTfWuriRDYQkrv5w74u/a1QM4y1zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lyb2TTg7HOQ+jnPq1TSX3IgUmhI8SW6EzfXQI3V11Ec=;
 b=dPz/4NYFVHIz7N/wLQHvByVyaHGIH4XGwrp9lOfK+4bDb+qTOb9Nf0u5k7mGDH2eSGEQ2g0p2tNsGuc5XaqkPXXdtCLZ3pVsX/PSQLencoNrWCdJDZ4ZDeCPnDMd+Kz0nCunyKdF09qIGB2sCee2uQlb3eHmxqHDpH/m/mVIQkZhEMs1Wf9hZYeu3cFvYy/lGMH3rbfzdbLbep1DVQECtBQkfwWDKuQMJ+HgUA7Jw0xJ9uhoLhh1TE1bt6erUuaj08bm1wGnDaK44oi8xoFSZalYr+C3F4mH5rNcoQP0njzjdEHFYgcuHt09/x3rWs2fZG7/fcBkNHykDmtxjq60+Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by VI6PPFEB5EBC5BB.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:13:24 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:13:24 +0000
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
Subject: [PATCH v3 net-next 03/14] net: enetc: decouple IPFT logical config from hardware wire format
Date: Fri, 11 Dec 2026 14:18:05 +0800
Message-Id: <20261211061817.597311-4-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0001.apcprd04.prod.outlook.com
 (2603:1096:4:197::12) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|VI6PPFEB5EBC5BB:EE_
X-MS-PublicTrafficType: Email
client-request-id: cc9d0115-0c6b-49dc-be9e-1b69e430a967
request-id: a75a0ab4-d08e-4a09-fcee-08df574ddd0a
X-MS-Office365-Filtering-Correlation-Id: a75a0ab4-d08e-4a09-fcee-08df574ddd0a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|19092799006|22082099003|18002099003|921020|10067099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261021135927099003|261021133027099003|261009223027099003|261022113327099003|261021130227099003|261022115727099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261102130727099003|261026135527099003|261026130827099003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	IsEiIDd8Ppaxu5nDJg3QEOJGu9iuVroYBdnX3F7vt9wIX7p11WdiK6hjAhxiS7g1tPth9slY7WPmCEgEtA4tCg7Sa/4LcXcv+omi7VH2z962oeMhp43tE322iaVZlc9MI1nG53VClTLBgZV7IgyrSYXNLjpSLsIi+xJkmcUNA05jEBHH9BJj2lsGIIe2jnOFzJRm3wTBObWoxRQYM9jMeXUQH3iXvP77UrRgE5Tfke60Yy+DIOxpXPUD3sWyHKKPieB+fT32wYiMiwuHGtoxXV3D4WwTFyBZAejR6H8i+9fwaiWLIXjQENUCwWouLiLsOVm4q03vxWD6d5tgCdpP1oDPUxNQK78t4yNlVP4DmHTo/VhXOykwhGZU+1tmQH3/FJ/U5y7duEs8p82NPTmKKw3LdCS8c8op0540K+nOLd+pXB/Cqi3fjePMNZgPso+ZG8aMEi+3vH8SqS0SPlS0j2yDyDEIlYEa35t9eSLw3qjH5lxgMZjhUcCaw7/pJU+fuQWYY1anw6elVvN9PSN7gwQFlL4wbm65WYQDSZ8Aom2D72jfpl4GwzpQ5P6Zp0tvAxiG94rn2X9F5we9zO8XsLqsy6ZDy10mbk/K/4Ewy2rSNZlfmaTrILZrbSHzOEnTZ9izawPCrBxO3yvdY/bESDOV51cTaTrpbR2P0LQ7oDCTnMPy9z3smDlGQnV3AQqpz9OuwnBVRUJIIfq51q10aw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021135927099003)(261021133027099003)(261009223027099003)(261022113327099003)(261021130227099003)(261022115727099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261102130727099003)(261026135527099003)(261026130827099003)(11063799006)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ejd4hU8S9gYD1fr5Xmhk1cw4X6x2PcMRFU7SJqo5AHJ9jHODLCIBtb4yfddV?=
 =?us-ascii?Q?JTZoX226x04L/xW9qgCVVnampLb44eHUDfE34Sp27NRfIwPXSpfD5m3RNU2A?=
 =?us-ascii?Q?jicJen2TE+Hfd0RCcH7Kf00bmvqWDaQpbcBbhY/1gBKlE7W+Yma+jnd0BBQ7?=
 =?us-ascii?Q?eM/fRv7VqtKisJI+8wxL0Jf6q86Mveq9OsXdRa5Yco1n7qXjn6QdFvpitQ9J?=
 =?us-ascii?Q?1k3m4qGJHEMAu1tV5N21yasxpGWnpJxAIDX5wgEF0Zvg+5cwPnX/2ukTjS+U?=
 =?us-ascii?Q?bTYxjz1IGqPkzQ5lhyRVdW3BuwK9vMW8DH62ktfLILKsXBHrf2XrNKjnbeUq?=
 =?us-ascii?Q?HOrc4JGXS92x/IQStmgOmKsOOHKs8gmKLsCo6Dt/6DI1AP6BZ8luSYSm4d47?=
 =?us-ascii?Q?6BsqknjCNBVivQ4PdWZx5GiS2TzoujTdqWiAEkU9X4jKIWN/aWA1edcoy/6i?=
 =?us-ascii?Q?UWbaMFmJ5okq410lH2zYYBFE7HcZkcghbwPpdXjMBNZnXaY82dGmdTGvoi96?=
 =?us-ascii?Q?RfjXi9RQUGnWe8DwBpFpJtPYR5RXT8ab2syrKW0e/uqCSACnwMBojxQYAnHJ?=
 =?us-ascii?Q?8UdKisMxG+IFPB7lTPz3enCr1xC7/Wa6HHiQZoPMHjB3cCSDqY/fvbw9c1IN?=
 =?us-ascii?Q?Zf9yadIvgCCeqtD3ord3Z7+91QlbF2UByJdHD5S0yOYaeIHNM+wLwiW7hiBQ?=
 =?us-ascii?Q?rd3ujWZYFFBuZeWSBUSZbk9/fBZP82h+SL9r2zLaX4vlqa/QXiz+H1uKzyLA?=
 =?us-ascii?Q?tWoZguzn0slyHMMr+ksF8oEgHR3xYd3CkGxwnk3nWsJUh/q5Uto6ra0SP1t0?=
 =?us-ascii?Q?p1F5aYu/U0xzyIFr97lmYWrRnctr9lN0VKcQo/D5emerYgTtNcMnKJeLpwpA?=
 =?us-ascii?Q?8pFkDwpCmmfHJaCQuEHN/o16GW8RV9uC3pQQK/EoCqqOJXbY30fbgq6cn3y0?=
 =?us-ascii?Q?7S52t0QyXwwpZdcnntpANApdAuaHEnA521FwGpjLDPaTC/9M/SB4ic5UQJSk?=
 =?us-ascii?Q?m0hp28nFYC0VanMXxPUSb9HIu7RYd6ImRGi7k/h0JtSbvA9jJ/fl4dprybpA?=
 =?us-ascii?Q?QobSunheKhfHrubLPtZAau++kAyQzKvW7KrYy+7oxr/Xuoo7uNKIYKAeMUDm?=
 =?us-ascii?Q?g5gQipwemZNWt92ImmdAsfV4kp4vhlttdqBMuK28jV6x6MR6zdtTEVUvCcAG?=
 =?us-ascii?Q?473BuuFBxVuaGyqAkPRQBFUKvR/8A5cmq510llX2SLqX6NYn8kUgjnRkSb6S?=
 =?us-ascii?Q?n4nD8anbsgdM2rNiITkJJz2017T6yHf4rXw4nd4+u0CSZmLxKj9LIkdE1Mav?=
 =?us-ascii?Q?Zj8DMFMUBvnNxaxRpia/wyRgA3t/yj7k5ECbtDjW8HJX1G8MfIZsTQMTw8mf?=
 =?us-ascii?Q?lwkKKIAQKLKUzqGECaFg4Htk6DDfdd/MaKa+/oAEjTu4stzmsV5mTG9xviq1?=
 =?us-ascii?Q?EFzxiPHAFEPvyQPCtjqIhqS5x3ZvUdBE46K3205ELuVmboyjQ7/Ui9zyD5MR?=
 =?us-ascii?Q?1mXg3QtZESDBKnNfIEkuHhujCBpZrz589d3ZLtorKyJzMwgv9kIXJhy091IT?=
 =?us-ascii?Q?8SsEj1iDXABg8k/DlW3qk0Y6rjOn6i9hLAOr5ccE//s4Fd3UlP459PbtV90k?=
 =?us-ascii?Q?24TE8Fz0LUfEF8dc/hL1DJPOTeK8FKJ7nlCHwg1Yi4a+h4hCjo2fBK4SVAdh?=
 =?us-ascii?Q?ZnBToly4VyjyfV95nRCzYjOn76Zr4WY51jh+cBGmTO+esYY5+7gV+qMFdjAL?=
 =?us-ascii?Q?rDAK+QlQPG/I+EvNezlltIDF2DOeB984v5T0A3xc57qkvnVwxq7k?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a75a0ab4-d08e-4a09-fcee-08df574ddd0a
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:13:24.4247
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Igxee0R7/ksWxw7Z0JPpE6YE/6y3DygXAXSKMtaAl6K1aaqofUfc3rjoZp0KPT67p7nAFUDPohLFCp5S9JBqWTHhcDgRN/uXfE+8B4ciVBivdor1J/7xE4fGiVm2cy/S
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPFEB5EBC5BB
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement IPFT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
ipft_entry_data embeds the version 0 hardware KEYE/CFGE structures
directly, so callers must know the wire format and open-code endianness
conversions. This interface is hard to extend: once a new version
changes the buffer layout or size, updating the callers becomes
cumbersome.

Turn struct ipft_entry_data into a version-agnostic logical config, and
move the wire structures into ntmp_private.h to keep them internal to
the NTMP layer. The packet header fields (VLAN TCI, EtherType, IP
addresses and L4 ports) use network byte order to match the kernel
structures the caller copies them from; the remaining control fields
use native CPU types. Add a MAFT-style struct ntmp_tbl_ops instance
holding the buffer sizes and pack()/unpack() callbacks, and select it
via ntmp_get_ipft_ops(). ntmp_ipft_add_entry() now marshals through the
ops, so the caller works with the logical config and no longer touches
the wire format.

A future version can then be added within the NTMP layer by providing
its wire structure, pack/unpack helpers and ops instance.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              |  18 +--
 drivers/net/dsa/netc/netc_ptp.c               |  28 ++--
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 148 ++++++++++++++++--
 .../ethernet/freescale/enetc/ntmp_private.h   |  42 +++++
 include/linux/fsl/ntmp.h                      |  36 ++---
 5 files changed, 210 insertions(+), 62 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index b071c0c1e46a5..9529eb66571c2 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -1883,10 +1883,7 @@ static int netc_port_add_host_flood_rule(struct netc_port *np,
 	const u8 dmac_mask[ETH_ALEN] = {0x1, 0, 0, 0, 0, 0};
 	struct netc_switch *priv = np->switch_priv;
 	struct ipft_entry_data *host_flood;
-	struct ipft_keye_data *keye;
-	struct ipft_cfge_data *cfge;
-	u16 src_port;
-	u32 cfg;
+	struct ipft_entry_keye *keye;
 	int err;
 
 	if (!uc && !mc)
@@ -1897,11 +1894,10 @@ static int netc_port_add_host_flood_rule(struct netc_port *np,
 		return -ENOMEM;
 
 	keye = &host_flood->keye;
-	cfge = &host_flood->cfge;
-
-	src_port = FIELD_PREP(IPFT_SRC_PORT, np->dp->index);
-	src_port |= IPFT_SRC_PORT_MASK;
-	keye->src_port = cpu_to_le16(src_port);
+	keye->src_port = FIELD_PREP(IPFT_SRC_PORT, np->dp->index) |
+			 IPFT_SRC_PORT_MASK;
+	host_flood->cfg = FIELD_PREP(IPFT_FLTFA, IPFT_FLTFA_REDIRECT) |
+			  FIELD_PREP(IPFT_HR, NETC_HR_HOST_FLOOD);
 
 	/* If either only unicast or only multicast need to be flooded
 	 * to the host, we always set the mask that tests the first MAC
@@ -1918,10 +1914,6 @@ static int netc_port_add_host_flood_rule(struct netc_port *np,
 		ether_addr_copy(keye->dmac_mask, dmac_mask);
 	}
 
-	cfg = FIELD_PREP(IPFT_FLTFA, IPFT_FLTFA_REDIRECT);
-	cfg |= FIELD_PREP(IPFT_HR, NETC_HR_HOST_FLOOD);
-	cfge->cfg = cpu_to_le32(cfg);
-
 	err = ntmp_ipft_add_entry(&priv->ntmp, host_flood);
 	if (err)
 		goto free_host_flood;
diff --git a/drivers/net/dsa/netc/netc_ptp.c b/drivers/net/dsa/netc/netc_ptp.c
index 46aa3b7ba2d2e..b27674486c8d3 100644
--- a/drivers/net/dsa/netc/netc_ptp.c
+++ b/drivers/net/dsa/netc/netc_ptp.c
@@ -454,15 +454,15 @@ static int netc_port_del_ptp_filter(struct netc_port *np)
 	return ret;
 }
 
-static int netc_build_ptp_ipft_keye(struct ipft_keye_data *keye, int port,
+static int netc_build_ptp_ipft_keye(struct ipft_entry_data *entry, int port,
 				    enum netc_ptp_type type)
 {
-	u16 src_port, frm_attr_flags;
+	struct ipft_entry_keye *keye = &entry->keye;
+	u16 frm_attr_flags;
 
-	keye->precedence = cpu_to_le16(NETC_IPFT_PTP_PRECEDENCE);
-	src_port = FIELD_PREP(IPFT_SRC_PORT, port);
-	src_port |= IPFT_SRC_PORT_MASK;
-	keye->src_port = cpu_to_le16(src_port);
+	keye->precedence = NETC_IPFT_PTP_PRECEDENCE;
+	keye->src_port = FIELD_PREP(IPFT_SRC_PORT, port) |
+			 IPFT_SRC_PORT_MASK;
 
 	switch (type) {
 	case NETC_PTP_L2:
@@ -479,11 +479,11 @@ static int netc_build_ptp_ipft_keye(struct ipft_keye_data *keye, int port,
 		    type == NETC_PTP_L4_IPV6_GENERAL)
 			frm_attr_flags |= IPFT_FAF_IP_VER6;
 
-		keye->frm_attr_flags = cpu_to_le16(frm_attr_flags);
+		keye->frm_attr_flags = frm_attr_flags;
 
 		/* Update frm_attr_flags to reuse it as the mask */
 		frm_attr_flags |= IPFT_FAF_IP_VER6 | IPFT_FAF_L4_CODE;
-		keye->frm_attr_flags_mask = cpu_to_le16(frm_attr_flags);
+		keye->frm_attr_flags_mask = frm_attr_flags;
 		keye->ip_protocol = IPPROTO_UDP;
 		keye->ip_protocol_mask = 0xff;
 
@@ -507,23 +507,19 @@ static int netc_port_add_ipft_ptp_entry(struct netc_port *np,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct ipft_entry_data *entry;
-	struct ipft_keye_data *keye;
-	u32 cfg;
 	int err;
 
 	entry = kzalloc_obj(*entry);
 	if (!entry)
 		return -ENOMEM;
 
-	keye = &entry->keye;
-	err = netc_build_ptp_ipft_keye(keye, np->dp->index, type);
+	err = netc_build_ptp_ipft_keye(entry, np->dp->index, type);
 	if (err)
 		goto free_entry;
 
-	cfg = FIELD_PREP(IPFT_FLTFA, IPFT_FLTFA_REDIRECT);
-	cfg |= FIELD_PREP(IPFT_HR, NETC_HR_PTP_TRAP);
-	cfg |= IPFT_TIMECAPE | IPFT_RRT;
-	entry->cfge.cfg = cpu_to_le32(cfg);
+	entry->cfg = FIELD_PREP(IPFT_FLTFA, IPFT_FLTFA_REDIRECT) |
+		     FIELD_PREP(IPFT_HR, NETC_HR_PTP_TRAP) |
+		     IPFT_TIMECAPE | IPFT_RRT;
 
 	err = ntmp_ipft_add_entry(&priv->ntmp, entry);
 	if (err)
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 21174bf2320a6..6143e8b5c6b1f 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -347,6 +347,127 @@ static const struct ntmp_tbl_ops *ntmp_get_maft_ops(u8 version)
 	}
 }
 
+static void ntmp_ipft_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct ipft_entry_data *e = entry;
+	struct ipft_req_ua *req = buf;
+	struct ipft_cfge_data *cfge;
+
+	if (access_method == NTMP_AM_TERNARY_KEY) {
+		struct ipft_keye_data *keye = &req->ak.keye;
+		const struct ipft_entry_keye *k = &e->keye;
+
+		keye->precedence = cpu_to_le16(k->precedence);
+		keye->frm_attr_flags = cpu_to_le16(k->frm_attr_flags);
+		keye->frm_attr_flags_mask = cpu_to_le16(k->frm_attr_flags_mask);
+		keye->dscp = cpu_to_le16(k->dscp);
+		keye->src_port = cpu_to_le16(k->src_port);
+		keye->outer_vlan_tci = k->outer_vlan_tci;
+		keye->outer_vlan_tci_mask = k->outer_vlan_tci_mask;
+
+		memcpy(keye->dmac, k->dmac, ETH_ALEN);
+		memcpy(keye->dmac_mask, k->dmac_mask, ETH_ALEN);
+		memcpy(keye->smac, k->smac, ETH_ALEN);
+		memcpy(keye->smac_mask, k->smac_mask, ETH_ALEN);
+
+		keye->inner_vlan_tci = k->inner_vlan_tci;
+		keye->inner_vlan_tci_mask = k->inner_vlan_tci_mask;
+		keye->ethertype = k->ethertype;
+		keye->ethertype_mask = k->ethertype_mask;
+		keye->ip_protocol = k->ip_protocol;
+		keye->ip_protocol_mask = k->ip_protocol_mask;
+
+		for (int i = 0; i < 4; i++) {
+			keye->ip_src[i] = k->ip_src[i];
+			keye->ip_src_mask[i] = k->ip_src_mask[i];
+			keye->ip_dst[i] = k->ip_dst[i];
+			keye->ip_dst_mask[i] = k->ip_dst_mask[i];
+		}
+
+		keye->l4_src_port = k->l4_src_port;
+		keye->l4_src_port_mask = k->l4_src_port_mask;
+		keye->l4_dst_port = k->l4_dst_port;
+		keye->l4_dst_port_mask = k->l4_dst_port_mask;
+		memcpy(keye->byte, k->byte, sizeof(keye->byte));
+	} else { /* NTMP_AM_ENTRY_ID */
+		req->ak.eid.entry_id = cpu_to_le32(e->entry_id);
+	}
+
+	cfge = &req->cfge;
+	cfge->cfg = cpu_to_le32(e->cfg);
+	cfge->flta_tgt = cpu_to_le32(e->flta_tgt);
+}
+
+static void ntmp_ipft_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const struct ipft_resp_query *resp = buf;
+	const struct ipft_cfge_data *cfge;
+	const struct ipft_keye_data *keye;
+	struct ipft_entry_data *e = entry;
+	struct ipft_entry_keye *k;
+	int i;
+
+	e->entry_id = le32_to_cpu(resp->entry_id);
+	if (only_eid)
+		return;
+
+	keye = &resp->keye;
+	k = &e->keye;
+	k->precedence = le16_to_cpu(keye->precedence);
+	k->frm_attr_flags = le16_to_cpu(keye->frm_attr_flags);
+	k->frm_attr_flags_mask = le16_to_cpu(keye->frm_attr_flags_mask);
+	k->dscp = le16_to_cpu(keye->dscp);
+	k->src_port = le16_to_cpu(keye->src_port);
+	k->outer_vlan_tci = keye->outer_vlan_tci;
+	k->outer_vlan_tci_mask = keye->outer_vlan_tci_mask;
+
+	memcpy(k->dmac, keye->dmac, ETH_ALEN);
+	memcpy(k->dmac_mask, keye->dmac_mask, ETH_ALEN);
+	memcpy(k->smac, keye->smac, ETH_ALEN);
+	memcpy(k->smac_mask, keye->smac_mask, ETH_ALEN);
+
+	k->inner_vlan_tci = keye->inner_vlan_tci;
+	k->inner_vlan_tci_mask = keye->inner_vlan_tci_mask;
+	k->ethertype = keye->ethertype;
+	k->ethertype_mask = keye->ethertype_mask;
+	k->ip_protocol = keye->ip_protocol;
+	k->ip_protocol_mask = keye->ip_protocol_mask;
+
+	for (i = 0; i < 4; i++) {
+		k->ip_src[i] = keye->ip_src[i];
+		k->ip_src_mask[i] = keye->ip_src_mask[i];
+		k->ip_dst[i] = keye->ip_dst[i];
+		k->ip_dst_mask[i] = keye->ip_dst_mask[i];
+	}
+
+	k->l4_src_port = keye->l4_src_port;
+	k->l4_src_port_mask = keye->l4_src_port_mask;
+	k->l4_dst_port = keye->l4_dst_port;
+	k->l4_dst_port_mask = keye->l4_dst_port_mask;
+	memcpy(k->byte, keye->byte, sizeof(k->byte));
+
+	cfge = &resp->cfge;
+	e->cfg = le32_to_cpu(cfge->cfg);
+	e->flta_tgt = le32_to_cpu(cfge->flta_tgt);
+}
+
+static const struct ntmp_tbl_ops ipft_ops_v0 = {
+	.req_ua_len = sizeof(struct ipft_req_ua),
+	.resp_query_len = sizeof(struct ipft_resp_query),
+	.pack = ntmp_ipft_pack_v0,
+	.unpack = ntmp_ipft_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_ipft_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &ipft_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -586,8 +707,8 @@ EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 /**
  * ntmp_ipft_add_entry - add an entry into the ingress port filter table
  * @user: target ntmp_user struct
- * @entry: the entry data, entry->cfge (configuration element data) and
- * entry->keye (key element data) are used as input. Since the entry ID
+ * @entry: the entry data, the configuration element data (CFGE_DATA) and
+ * the key element data (KEYE_DATA) are used as input. Since the entry ID
  * is assigned by the hardware, so entry->entry_id is a returned value
  * for the driver to use, the driver can update/delete/query the entry
  * based on the entry_id.
@@ -597,16 +718,21 @@ EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 int ntmp_ipft_add_entry(struct ntmp_user *user,
 			struct ipft_entry_data *entry)
 {
-	struct ipft_resp_query *resp;
-	struct ipft_req_ua *req;
+	u8 version = user->tbl_ver[NTMP_IPFT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	u32 len;
 	int err;
 
-	swcbd.size = sizeof(*resp);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_ipft_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
@@ -614,12 +740,11 @@ int ntmp_ipft_add_entry(struct ntmp_user *user,
 	 * the entry. The STSE_DATA is not present in the request data for
 	 * 'Add' operation.
 	 */
-	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_IPFT_ID], NTMP_QA_ENTRY_ID,
+	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID,
 		      NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU);
-	req->ak.keye = entry->keye;
-	req->cfge = entry->cfge;
+	ops->pack(entry, buf, NTMP_AM_TERNARY_KEY);
 
-	len = NTMP_LEN(sizeof(*req), swcbd.size);
+	len = NTMP_LEN(ops->req_ua_len, swcbd.size);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_IPFT_ID,
 			      NTMP_CMD_AQ, NTMP_AM_TERNARY_KEY);
 
@@ -632,8 +757,7 @@ int ntmp_ipft_add_entry(struct ntmp_user *user,
 		goto unlock_cbdr;
 	}
 
-	resp = (struct ipft_resp_query *)req;
-	entry->entry_id = le32_to_cpu(resp->entry_id);
+	ops->unpack(buf, entry, true);
 
 unlock_cbdr:
 	ntmp_unlock_cbdr(cbdr);
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index 4d372dcc6ca31..5dcfc98b51066 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -141,6 +141,48 @@ struct rsst_req_update {
 	u8 groups[];
 };
 
+/* Ingress Port Filter Table Key Element Data */
+struct ipft_keye_data {
+	__le16 precedence;
+	__le16 resv0[3];
+	__le16 frm_attr_flags;
+	__le16 frm_attr_flags_mask;
+	__le16 dscp;
+	__le16 src_port; /* This field is reserved for ENETC */
+	__be16 outer_vlan_tci;
+	__be16 outer_vlan_tci_mask;
+	u8 dmac[ETH_ALEN];
+	u8 dmac_mask[ETH_ALEN];
+	u8 smac[ETH_ALEN];
+	u8 smac_mask[ETH_ALEN];
+	__be16 inner_vlan_tci;
+	__be16 inner_vlan_tci_mask;
+	__be16 ethertype;
+	__be16 ethertype_mask;
+	u8 ip_protocol;
+	u8 ip_protocol_mask;
+	__le16 resv1[7];
+	__be32 ip_src[4];
+	__le32 resv2[2];
+	__be32 ip_src_mask[4];
+	__be16 l4_src_port;
+	__be16 l4_src_port_mask;
+	__le32 resv3;
+	__be32 ip_dst[4];
+	__le32 resv4[2];
+	__be32 ip_dst_mask[4];
+	__be16 l4_dst_port;
+	__be16 l4_dst_port_mask;
+	__le32 resv5;
+	struct ipft_pld_byte byte[IPFT_MAX_PLD_LEN];
+};
+
+/* Ingress Port Filter Table Configuration Element Data */
+struct ipft_cfge_data {
+	__le32 cfg;
+	__le32 flta_tgt;
+};
+
 /* Ingress Port Filter Table Response Data Buffer Format of Query action */
 struct ipft_resp_query {
 	__le32 status;
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 558577c052e77..226c672c845af 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -92,10 +92,9 @@ struct ipft_pld_byte {
 	u8 mask;
 };
 
-struct ipft_keye_data {
-	__le16 precedence;
-	__le16 resv0[3];
-	__le16 frm_attr_flags;
+struct ipft_entry_keye {
+	u16 precedence;
+	u16 frm_attr_flags;
 #define IPFT_FAF_OVLAN		BIT(2)
 #define IPFT_FAF_IVLAN		BIT(3)
 #define IPFT_FAF_IP_HDR		BIT(7)
@@ -105,12 +104,12 @@ struct ipft_keye_data {
 #define  IPFT_FAF_UDP_HDR	2
 #define  IPFT_FAF_SCTP_HDR	3
 #define IPFT_FAF_WOL_MAGIC	BIT(12)
-	__le16 frm_attr_flags_mask;
-	__le16 dscp;
+	u16 frm_attr_flags_mask;
+	u16 dscp;
 #define IPFT_DSCP		GENMASK(5, 0)
 #define IPFT_DSCP_MASK		GENMASK(11, 6)
 #define IPFT_DSCP_MASK_ALL	0x3f
-	__le16 src_port; /* This field is reserved for ENETC */
+	u16 src_port; /* This field is reserved for ENETC */
 #define IPFT_SRC_PORT		GENMASK(4, 0)
 #define IPFT_SRC_PORT_MASK	GENMASK(9, 5)
 #define IPFT_SRC_PORT_MASK_ALL	0x1f
@@ -126,24 +125,25 @@ struct ipft_keye_data {
 	__be16 ethertype_mask;
 	u8 ip_protocol;
 	u8 ip_protocol_mask;
-	__le16 resv1[7];
 	__be32 ip_src[4];
-	__le32 resv2[2];
 	__be32 ip_src_mask[4];
 	__be16 l4_src_port;
 	__be16 l4_src_port_mask;
-	__le32 resv3;
 	__be32 ip_dst[4];
-	__le32 resv4[2];
 	__be32 ip_dst_mask[4];
 	__be16 l4_dst_port;
 	__be16 l4_dst_port_mask;
-	__le32 resv5;
 	struct ipft_pld_byte byte[IPFT_MAX_PLD_LEN];
 };
 
-struct ipft_cfge_data {
-	__le32 cfg;
+struct ipft_entry_data {
+	u32 entry_id; /* hardware assigns entry ID */
+
+	/* KEYE_DATA */
+	struct ipft_entry_keye keye;
+
+	/* CFGE_DATA */
+	u32 cfg;
 #define IPFT_IPV		GENMASK(3, 0)
 #define IPFT_OIPV		BIT(4)
 #define IPFT_DR			GENMASK(6, 5)
@@ -166,13 +166,7 @@ struct ipft_cfge_data {
 #define IPFT_RRT		BIT(23)
 #define IPFT_BL2F		BIT(24)
 #define IPFT_EVMEID		GENMASK(31, 28)
-	__le32 flta_tgt;
-};
-
-struct ipft_entry_data {
-	u32 entry_id; /* hardware assigns entry ID */
-	struct ipft_keye_data keye;
-	struct ipft_cfge_data cfge;
+	u32 flta_tgt;
 };
 
 struct fdbt_keye_data {
-- 
2.34.1


