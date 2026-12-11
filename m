Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC234606A693
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ab/Y1oqd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlzmS0lC6z30M6;
	Fri, 11 Dec 2026 17:14:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20a::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969640;
	cv=pass; b=ZHSThyOE8cInWWupnE0WPV2UBAnJIYcpOm5JFDGfoiUuy9e/HZAEiU++Gt3iR+x43cabZrb+ySsnVZJa2UHXl6LJrw3AYhH0qtoHYUnsp/I+owOxjmmzCyvci7qjIJyRMjBKyUnmyzmvw5QAv0GvHQFCmfEo7RNPWQfteAUw/NXyrcmaXAVlWjNZJkKAMpdlEy0VqOKJ3OOKgGPB3sn8jNZdfmgK2YSr1yLnSyzD03bLP8FiibIWIyOYXFU/6HOr1bAC2lHAeWFc98hTlkeJI4lAQ+xa0yGJW4JqRKtxqkMUV5SyfvUwPFBqpRhqjBeO858yWSbadkMfvtLPgd3Qew==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969640; c=relaxed/relaxed;
	bh=FqIeRLCM6U0DTUPTp9yeAVnI+o8R/nA32xRUghh8Vu0=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=cWU3w3J8xctqHYERhOkzY8GPh62B4vx7am3D0yHHTVg1cmelpK2OLv9ZjHyDgVhWJC1a/D0XUJvFJCR4ICkxOGBE066MQHjYmegItmaPlxvd+AuoZ/gXzK1/jwcwKbvRPPqblsHddaA+tZ0hZ8oqFWcrB/djZRPQ7uASyEx9WG0t2kYFX97kySu8uu3BFfdvRlxknRAhUroNBcdRL8zcYVCaM6rxTrLnIbl2ZeoxxBU2zERmOrSsTSZ19ge1QMnmazeQkqNKpcr1JI+F+YRgR3XWJbiSPGvdd03scpejqSM+ZzXWp+6Mqv4aWREz9FvKdRNvUtBHDttRtkfjFMG3fA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ab/Y1oqd; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ab/Y1oqd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20a::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlzmQ6Z5Pz2yYs
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:13:58 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PnhPBL23vLMy/cKXMhPO/kuX5iMXr07IK7SaaySpNNwhtroq+dHzen12U75DNBN5RYwI1tL154GptRLR86gpH7btIbulw/Hq6MxsnyalqcDjV9vvKJthwRp5yzpjWoVCrWwq4Iaf6zLRic1CB03lmkzNFgBI/INvtFniQf7Ysv5AbfnMovg2p4YmAa6WGq3XEKJ5FSQWvIiVOx2h2EWNOgrHWGoKw1lPn7CF7uQQhqxqkR+ZJoAtxnfUrREE5Xe8kEeDyV5ezly2dGKbVrnZWxP9mthmnCXyUGHvYCN2C5ljJuuOJxUsbUUFxeIUJ92pm3ELV5L398j0HSt+kkwh4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FqIeRLCM6U0DTUPTp9yeAVnI+o8R/nA32xRUghh8Vu0=;
 b=yclW6KIqwwI/NhAyHCeATCfgAWOb63Nb07K/D/ayb1O7gt82pKFJ6f3uKZo9ecbc3trK7/7OLAh6gWi+HceiAx7XmeEv7UAmRc9+m8Pv4Z7hO2jImmlVj72iNAJ7/J2Xqt22wi3F4ZJxysuCy4wr1Fwv5byF40U+DaDbm6folfWE2uful0FPjJhaRuwTi8Gx96FQi6fKwyfnriGB+O7w+owHhoS3GAK5xCU+UFaq6qXDdaZ+aZztt99AWnKyscS6BaZgJYjsz1idOe9WEYK/2dVOXDn+swhtNCGc2ItICGcNh9XIQYfGmENca/5lBYTtC+ctK8usY32NbaOOLDy30g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FqIeRLCM6U0DTUPTp9yeAVnI+o8R/nA32xRUghh8Vu0=;
 b=Ab/Y1oqdpGkgU3E3uzg5G0D7s/IXovGCWvHGDjnO81q0vEQ14ePHNIdNLZHAfh3jpsuRWON1msgwoXJt7HJ6OXZ+nODsspzJuJLPdq11YYcj3RBcVZOSyQutRhluw4du9/jjFUYKizyYo38kXqmendxXyVnm0lpNyMkqQ4P+/KfRrRWaS7s/CvFaAXm4Fb8Y5jC6pm+LOkP4CYJPjGEyJs++SYzXvY1gj0xVy5u8dx6A3Dk4pnPKSS7sMex04V4BqNM/rTUW5EuPjm9MUo2lPQlSn0/i/fniL1Ax7tMgBlq3N+iQgZqNQs5LPNDDP1yoMhsH2CAXM5IE6VOq5HWFSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by VI2PR04MB10761.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:13:41 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:13:41 +0000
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
Subject: [PATCH v3 net-next 06/14] net: enetc: decouple ETT logical config from hardware wire format
Date: Fri, 11 Dec 2026 14:18:08 +0800
Message-Id: <20261211061817.597311-7-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0147.apcprd02.prod.outlook.com
 (2603:1096:4:c9::12) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|VI2PR04MB10761:EE_
X-MS-PublicTrafficType: Email
client-request-id: c20fd93a-7064-4c04-a599-9a83acb65147
request-id: 63dd7763-a4a5-4cf2-ca28-08df574de77c
X-MS-Office365-Filtering-Correlation-Id: 63dd7763-a4a5-4cf2-ca28-08df574de77c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|18002099003|261021121427099003|22082099003|921020|261022075727099003|261022105027099003|261102130727099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|10067099003|261009223027099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	SWWfuQ5w/WYH22ZtFXAzp0fTccHGKqgSsoSaNXT2VPsRBCvKtQtxMFwn+4u9ykmrBzmrY3yRTPe+Ix6CK57Pvh4zNbXQS537CzI0+/z3qpN6dnrlf5Erc95ANs3O+TYj1xkPP3i89p5wWBB1rCAelQxqFCWhfiG+9SBPTzx6NUayZbfztQQf1RaMPU6oj4GKO893sfPB3MXQ9oIf3lc5F/u10hN44GlOI8IK7+n5IfZ5jhnoDWA31V9U6F5HdFKV3XKsL8hKSHyadoCdTHS1sd9lFp/B3HkZEESV2xjN1hu4Ww7kjkaRO+9/QZCrAm8KsXJCAqSr9zARnrHpRLoyAV8w/qAXK2NlaKFU6qLJODfxWPI4RYrli+08BESOll655EBVKWEsXJmhHhrldb+blXj4rhESKPsJnl0qkg2msjMj9y9HSLbG3nvqitfR8RsNtsEUv/qqcxfEJJW+rshV02lx4r5udB3NLD8x2NjV7IbP5LsTQWEkAvkohXjBm6+6bukVGRyKIXFqKYkiLNvFQlTvIPMrai5BHwiow8PqKFCjhodAINAshMVdGNbGLaX+Sx1fBxynl2D2l5LBp8gANFZnGttoDIymwMEJXylZ0EOeetuf5fqlwTA5duKeawFyN64ZftmUGZr8FuyJzAGF1e4aIZeTyZTctlhq3fPiwMpeqYPHSJtBoBkbAUtAUr+dmt8MELe+gngDMWt8Ub+xeg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(18002099003)(261021121427099003)(22082099003)(921020)(261022075727099003)(261022105027099003)(261102130727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(10067099003)(261009223027099003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CrX/XIsHTjwY+wKJTq9qG44X6ilisIWoA6AmNq9G6IkdUBfuOvA8Vl5x/Jz/?=
 =?us-ascii?Q?C9rgrN9LuMl0c6AMhiGuvd7WFu3iy8pi5VAKCFLtWosXKoXD1Emb+UFWfVcl?=
 =?us-ascii?Q?HVpuuru0PErs9h9luRYblc+h/ValR9BG+9rNWkbotu+rkEPSX48B0yaqO+8C?=
 =?us-ascii?Q?xAzgEvznoTvtYrCRyr+XkIDLknFODsiCHUvsLR8tF7sTTLEbC7fxYSBngDsl?=
 =?us-ascii?Q?whBM/l9elNL29VZ/0xmlUk1AtKiHXOo9VCfE7Zshubefon1VjhDqIuJnQiWm?=
 =?us-ascii?Q?sVGbUVe7W89vliquzwsIxzOSj5axWC2Kxnk025mPB26jWHLR4mfdOJHL2Xg3?=
 =?us-ascii?Q?ZpVfSl1daI6Fcppxl+yTrOOtv3sG7MTneZOFQtTB8NQf+1zTzVoIwH1SEQC5?=
 =?us-ascii?Q?9rcR3Fk2V/0A1rp1ypvDbJfGB86aR19pjqe80K/AyLlNciQ9FhEaBeJ9UyIv?=
 =?us-ascii?Q?tQ6pFByyDoEqjFGakJ0E0uzst7waq/kpyXKqLN15JUnwRKYhC4uaZ8V86C6i?=
 =?us-ascii?Q?Q3CZO8Xv6ITfwF+wknroM9y9Fd2oHtmVSK9Z8HRmZLgwryiIcdAujin0pXZO?=
 =?us-ascii?Q?171mV/4uEjaS+XfhNk4elr4ma4PwDaBlOFtyvqFia4hmdNDINL7Dozn5ov4e?=
 =?us-ascii?Q?EQcRm2st+ME6QmN2ZkC2A8pagTFrO85SBC3Wg0qK4CGEOELv1JKdxXBnUU9e?=
 =?us-ascii?Q?oob5TfiBMhsMe9RXy4y9MEkO8K1Yz0k1YvF4+IyTisN7BtbpBcvYR5RJpaN9?=
 =?us-ascii?Q?lyw+6glU1mBU2OMQo2dsrdsGzdWyQYoF1vdXKJj3fIJEjqlm8Bclraf74WL1?=
 =?us-ascii?Q?lgk/9Z8WTvBZ0F4rti3LIWHbzqXDFpVcSXit7iFwNQ3Vo/o82l/s29Zatdxe?=
 =?us-ascii?Q?ctV3ouTYrGX+V6cChxAaGiXl/pEwmd6lzvfEBjPPGcnFSSoab8opS0UG7KnN?=
 =?us-ascii?Q?vwOlHJINcy6CbMcCcQHhpjsbyslkwXKkpwBAZ9zedzz6HZYBPk/g9WBq9Fpq?=
 =?us-ascii?Q?rsE/rIBCpftcYtS4Aa/xQk2dyvk3lphTOMntldVQVUW7YBltaNtW1LKKBD+f?=
 =?us-ascii?Q?KENmW34ojg/HJ+YC15QL6BijlYHh1wQpbytQYXAbm+/31HPT+5nodNoivF08?=
 =?us-ascii?Q?cyEOshpgDG1n4jgsVlxA5yDGeW3UivvspFzWJUjS+wJjTyRDhzjDwmWYHe9L?=
 =?us-ascii?Q?trhPWkbGXoeER5DxQYEwEwgaeInTgSU2hxdijPgOPXfUA/J8ZE6B4Uusmvb5?=
 =?us-ascii?Q?onpQZRbKtGbGut0nqFJTFhI6pVH0GvgtdhMTHBL4lpEtcTFfAurI18W4Mrws?=
 =?us-ascii?Q?Da3+E8GQ4CM3QF7WbbAfd9H71z06hxnLwgPvSuXGWrMZfodW8tNWnBi2dHlV?=
 =?us-ascii?Q?qOCiFcF43fqW0ZCHpTfar1b+06OYNTlPha1FlnWVsjoNmR6wSaWzM+leuD9J?=
 =?us-ascii?Q?cKo4PvAmz1XfVlPs6WNs3ZUouy4PQ236D0pHcjwCiEfJp+nRx5809DCZk+DG?=
 =?us-ascii?Q?Iu3TDZDhJbj9MZarN02TsSW5Ejw41ffjHHqu61HKBWEYfcZSUZzkUtJhL4F7?=
 =?us-ascii?Q?rkz4Hamai4Ohwh+YHSIt83OO2Pj560qEunEal+lOCtHKnnRYEPeVpGzH/HC8?=
 =?us-ascii?Q?c8L1jefpnur6xGSr4mUKzw5Tl8o6Ph8zAsW2ug2Ezr+X/+tzTahIkaUP3R2W?=
 =?us-ascii?Q?MNPfuYlKnqCFu46aZQ74pOjlsYmkuaGxi2g8u5xQdOYXkKO8m2ri0l31SvzT?=
 =?us-ascii?Q?9rQ+ypYcSaEigzJO57YN6gRnARtM3NkqlpkIKCPOU+nX4cgoAKSt?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63dd7763-a4a5-4cf2-ca28-08df574de77c
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:13:41.8889
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ek6FsL+ATX6fi15FEBbSeh1d2d7cCff4vOa9F2C/bxFm9MnZWxXKxJsL62nvAA3SxTmMR5s11wgyEv0tnQIO7tiFb4V23ZFpEhPrbp8DpgjNcyHMWMX0NxId8qeogfPq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10761
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement ETT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
ett_cfge_data is the hardware CFGE structure, so callers must know the
wire format and open-code endianness conversions. This interface is
hard to extend: once a new version changes the buffer layout or size,
updating the callers becomes cumbersome.

Add a version-agnostic struct ett_entry_data that uses native CPU types
and also carries the entry ID, and move the wire structure into
ntmp_private.h to keep it internal to the NTMP layer. Add a struct
ntmp_tbl_ops instance holding the buffer size and a pack() callback, and
select it via ntmp_get_ett_ops(), following the MAFT, IPFT, FDBT and VFT
tables.

Reshape the ETT interface around the logical config. ntmp_ett_add_entry()
and ntmp_ett_update_entry() now take a struct ett_entry_data pointer
instead of an entry ID and a separate cfge pointer.

A future version can then be added within the NTMP layer by providing
its wire structure, pack helper and ops instance. Callers may still need
small adjustments, but they no longer deal with the wire format or
endianness.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              | 23 +++---
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 80 ++++++++++++++-----
 .../ethernet/freescale/enetc/ntmp_private.h   |  9 +++
 include/linux/fsl/ntmp.h                      | 23 +++---
 4 files changed, 92 insertions(+), 43 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index ce29b586f3c13..1ac6ec0087aa0 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -1251,16 +1251,17 @@ static void netc_switch_get_ip_revision(struct netc_switch *priv)
 	priv->revision = FIELD_GET(IPBRR0_IP_REV, val);
 }
 
-static void netc_init_ett_cfge(struct ett_cfge_data *cfge,
-			       bool untagged, u32 ect_eid)
+static void netc_init_ett_entry(struct ett_entry_data *entry, bool untagged,
+				u32 ett_eid, u32 ect_eid)
 {
 	u32 vuda_sqta = FMTEID_VUDA_SQTA;
 	u16 efm_cfg = 0;
 
+	entry->entry_id = ett_eid;
 	if (ect_eid != NTMP_NULL_ENTRY_ID) {
 		/* Increase egress frame counter */
 		efm_cfg |= FIELD_PREP(ETT_ECA, ETT_ECA_INC);
-		cfge->ec_eid = cpu_to_le32(ect_eid);
+		entry->ec_eid = ect_eid;
 	}
 
 	/* If egress rule is VLAN untagged */
@@ -1272,30 +1273,30 @@ static void netc_init_ett_cfge(struct ett_cfge_data *cfge,
 				      ETT_FRM_LEN_DEL_VLAN);
 	}
 
-	cfge->efm_eid = cpu_to_le32(vuda_sqta);
-	cfge->efm_cfg = cpu_to_le16(efm_cfg);
+	entry->efm_eid = vuda_sqta;
+	entry->efm_cfg = efm_cfg;
 }
 
 static int netc_add_ett_entry(struct netc_switch *priv, bool untagged,
 			      u32 ett_eid, u32 ect_eid)
 {
 	struct ntmp_user *ntmp = &priv->ntmp;
-	struct ett_cfge_data cfge = {};
+	struct ett_entry_data entry = {};
 
-	netc_init_ett_cfge(&cfge, untagged, ect_eid);
+	netc_init_ett_entry(&entry, untagged, ett_eid, ect_eid);
 
-	return ntmp_ett_add_entry(ntmp, ett_eid, &cfge);
+	return ntmp_ett_add_entry(ntmp, &entry);
 }
 
 static int netc_update_ett_entry(struct netc_switch *priv, bool untagged,
 				 u32 ett_eid, u32 ect_eid)
 {
 	struct ntmp_user *ntmp = &priv->ntmp;
-	struct ett_cfge_data cfge = {};
+	struct ett_entry_data entry = {};
 
-	netc_init_ett_cfge(&cfge, untagged, ect_eid);
+	netc_init_ett_entry(&entry, untagged, ett_eid, ect_eid);
 
-	return ntmp_ett_update_entry(ntmp, ett_eid, &cfge);
+	return ntmp_ett_update_entry(ntmp, &entry);
 }
 
 static int netc_add_ett_group_entries(struct netc_switch *priv,
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 69998b744035a..5ecd47f54511d 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -580,6 +580,34 @@ static const struct ntmp_tbl_ops *ntmp_get_vft_ops(u8 version)
 	}
 }
 
+static void ntmp_ett_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct ett_entry_data *_entry = entry;
+	struct ett_req_ua *req = buf;
+	struct ett_cfge_data *cfge = &req->cfge;
+
+	cfge->efm_cfg = cpu_to_le16(_entry->efm_cfg);
+	cfge->efm_data_len = cpu_to_le16(_entry->efm_data_len);
+	cfge->efm_eid = cpu_to_le32(_entry->efm_eid);
+	cfge->ec_eid = cpu_to_le32(_entry->ec_eid);
+	cfge->esqa_tgt_eid = cpu_to_le32(_entry->esqa_tgt_eid);
+}
+
+static const struct ntmp_tbl_ops ett_ops_v0 = {
+	.req_ua_len = sizeof(struct ett_req_ua),
+	.pack = ntmp_ett_pack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_ett_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &ett_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -1403,33 +1431,39 @@ EXPORT_SYMBOL_GPL(ntmp_vft_delete_entry);
  * ntmp_ett_set_entry - add a new entry to the egress treatment table or
  * update the configuration element data of the specified entry
  * @user: target ntmp_user struct
- * @entry_id: entry ID
  * @cmd: command type, NTMP_CMD_ADD or NTMP_CMD_UPDATE
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id selects the entry and the
+ * configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_ett_set_entry(struct ntmp_user *user, u32 entry_id,
-			      int cmd, const struct ett_cfge_data *cfge)
+static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
+			      const struct ett_entry_data *entry)
 {
+	u8 version = user->tbl_ver[NTMP_ETT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
-	struct ett_req_ua *req;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	int err;
 
 	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
 		return -EINVAL;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_ett_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_ETT_ID], 0,
-			  NTMP_GEN_UA_CFGEU, entry_id);
-	req->cfge = *cfge;
+	ntmp_fill_crd_eid(buf, version, 0, NTMP_GEN_UA_CFGEU,
+			  entry->entry_id);
+	ops->pack(entry, buf, 0);
 
 	/* Request header */
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
@@ -1445,20 +1479,21 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, u32 entry_id,
 /**
  * ntmp_ett_add_entry - add a new entry to the egress treatment table
  * @user: target ntmp_user struct
- * @entry_id: entry ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id is the entry ID and the
+ * configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_ett_add_entry(struct ntmp_user *user, u32 entry_id,
-		       const struct ett_cfge_data *cfge)
+int ntmp_ett_add_entry(struct ntmp_user *user,
+		       const struct ett_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_ett_set_entry(user, entry_id, NTMP_CMD_ADD, cfge);
+	err = ntmp_ett_set_entry(user, NTMP_CMD_ADD, entry);
 	if (err)
 		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry_id, ERR_PTR(err));
+			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
+			ERR_PTR(err));
 
 	return err;
 }
@@ -1468,21 +1503,22 @@ EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
  * ntmp_ett_update_entry - update the configuration element data of the
  * specified entry
  * @user: target ntmp_user struct
- * @entry_id: entry ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id selects the entry and the
+ * configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_ett_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct ett_cfge_data *cfge)
+int ntmp_ett_update_entry(struct ntmp_user *user,
+			  const struct ett_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_ett_set_entry(user, entry_id, NTMP_CMD_UPDATE, cfge);
+	err = ntmp_ett_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry_id, ERR_PTR(err));
+			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
+			ERR_PTR(err));
 
 	return err;
 }
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index d75cde81f81cf..710ab88560c7d 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -333,6 +333,15 @@ struct vft_resp_query {
 	struct vft_cfge_data cfge;
 };
 
+/* Egress Treatment Table Configuration Element Data */
+struct ett_cfge_data {
+	__le16 efm_cfg;
+	__le16 efm_data_len;
+	__le32 efm_eid;
+	__le32 ec_eid;
+	__le32 esqa_tgt_eid;
+};
+
 /* Egress Treatment Table Request Data Buffer Format of Update and Add
  * actions
  */
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 202fd49ac8933..23a612ec0b969 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -222,8 +222,11 @@ struct vft_entry_data {
 	u32 et_eid;
 };
 
-struct ett_cfge_data {
-	__le16 efm_cfg;
+struct ett_entry_data {
+	u32 entry_id;
+
+	/* CFGE_DATA */
+	u16 efm_cfg;
 #define ETT_EFM_MODE		GENMASK(1, 0)
 #define ETT_ESQA		GENMASK(5, 4)
 #define ETT_ECA			GENMASK(8, 6)
@@ -232,11 +235,11 @@ struct ett_cfge_data {
 #define ETT_FRM_LEN_DEL_VLAN	0x7c
 #define ETT_FRM_LEN_DEL_RTAG	0x7a
 #define ETT_FRM_LEN_DEL_VLAN_RTAG	0x76
-	__le16 efm_data_len;
+	u16 efm_data_len;
 #define ETT_EFM_DATA_LEN	GENMASK(10, 0)
-	__le32 efm_eid;
-	__le32 ec_eid;
-	__le32 esqa_tgt_eid;
+	u32 efm_eid;
+	u32 ec_eid;
+	u32 esqa_tgt_eid;
 };
 
 struct bpt_bpse_data {
@@ -310,10 +313,10 @@ int ntmp_vft_add_entry(struct ntmp_user *user,
 int ntmp_vft_update_entry(struct ntmp_user *user,
 			  struct vft_entry_data *entry);
 int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid);
-int ntmp_ett_add_entry(struct ntmp_user *user, u32 entry_id,
-		       const struct ett_cfge_data *cfge);
-int ntmp_ett_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct ett_cfge_data *cfge);
+int ntmp_ett_add_entry(struct ntmp_user *user,
+		       const struct ett_entry_data *entry);
+int ntmp_ett_update_entry(struct ntmp_user *user,
+			  const struct ett_entry_data *entry);
 int ntmp_ett_delete_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
-- 
2.34.1


