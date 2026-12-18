Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764F4606A681
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BSfPfsy0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCFg67qsz3cLH;
	Fri, 18 Dec 2026 14:05:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797563127;
	cv=pass; b=RWiOcY0VZ0eD+UWYfWqqgmm699L04HF/BnwfI+3Q+E5RsQ+syzDrJsdYenjIo2wIcFOeKJtJVk7rOcOPhqSC/MxaOQQQBdo2iHmMStM93Ies8/+FGO4sHGEaXSe2Ek7Hr31UvC+pScHEcA3BexeJuBzGgdF6JCI/nV8kubW6OsjnZH16ozI6RpvhAkxLrFv5sHGiXORV9O037rhkKcgFXyXHwJ7zbPoDtpiWhLdU6Bn72p3pfqZdAvMStkO2Em8rndVeqLikkjSlakhn56NpgMcurObsAXSxaOKx7wy63toOlwViP4SSdQQvYThS9utkRGvPJWjSMC5jg2zrhX/nCg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797563127; c=relaxed/relaxed;
	bh=JpOOtXYPHOF+3YMGJXNgO9/G1LM8T/KhXARtOhzMnRI=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=NX7/ZCxrSKay5FQu6sC3IkfCX+WLw98FiqDA5dh7M9DWOJjYD9LTWE/SDKyeuP55krpqmBV+tR7KjDEIawmnTHhejUTX/YB50bP/FaJH/U3xPW7mlnkX2x0+jsnybOa3xTCGw6XM2AinoKCcSvH3fdTItTAFYcZDB3kVzXmKVf9giFz0vFuLf+F9nskzuK8uYIpjCk5Twpxqf7pOCUYXm+Y54NYrGHWbAmDVNH/F6ZUiRYNG4oLN7ubOLSldRvPFtJ0fFUkT51kaZ3F43zRVTrZ9KVInEku/dMh+myERlegtbYVVMDm+L8AgOYuTbyn2V6uSBEiPeTxBUuealKCC5Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BSfPfsy0; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BSfPfsy0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCFg0WTJz3cLQ
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:05:27 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ld+VOIHxAt9hryam2CW0AbVaLQsI50p0ES+utVudz84lEdHltaC70g369imGNr6QC/jTL8YMzEq8Mr2LAYnJe/uwRaLrRggYnq0lRAn2FQtlpgVCfFzBZPQ3WpNsZLzHm8ZgVVWDHQYePBi5YpuZ1klCjjLniv+5XXIDXWnDfZSISnDsNkP/DMD/KiSQICL63GQgzzKSfRHuuvzgJ5mqXv6OJ0HGRflhOWxPFvnX6UfDoxhtKVuZBkQpBXruEooCPN8cJnmyjFC3t2K6MlDyjmIf22WQWheZlhPVs9ra9Eutr9NKUK7IjyW3bfGD3kHrQX+OIZ7H92Uwv474HOFjIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JpOOtXYPHOF+3YMGJXNgO9/G1LM8T/KhXARtOhzMnRI=;
 b=HXCJXAsrNNjXpVitZflK+K0wIatCpyJ8t2Xd0ZnIjTy5MT55f7syotzM3jwqWcJqPVz0jF/EJsDHr8VRTj1rABv6+fRXX+1W16VRHMN8xTsXydrqTmwSPuvOS/qDxUN1VfnfOVQKxaGIGUaSJ4hkWOtPKUSz0chGzRvp3LSERL24PP4MZutDqr5Df26reOJTn+Mo9LZNPsS4nN201Ui7gatY7jGsNuRYaZlLxPP+tY0n2YEZQVp7TSiFmFhzcyiPhPPeB9s8i84KS9RWv2mR7PdDF53KyaGbsp8pEo2vYPwsAwIj/lZxSJtozGhtBJ3HNFou9WUFJxVEefjD7m+IRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JpOOtXYPHOF+3YMGJXNgO9/G1LM8T/KhXARtOhzMnRI=;
 b=BSfPfsy0uFNGTLtncuLzjCkgg88q6TCYCxbAGeq9DovhII165c81/VRRKPaOZsSpZnrOvZ9oXr2Ke4t2U/TVgq2Jcb+tAI7mv6msDxZqbpRnsx6xokYGGQQTRF2Q6kE4QnOYqnlz9R+4agjy+KEtu3jYiybYcGGoIhUr7vLjTpzO5AA+Q7IzcW5eYWH6N7i14Dy2cL2GIOi4J8u/sguSmhRiIZLk3p8fSXUIibid8DWZt6ScPlvHkU/cK/AeEyA+e0l2/M8lXlH385uHpL57NpHNziiq0T8Gni4FB/dHhiAix8mJLpKFRRy0qc/qe4m6Y/rFN5V4IQL/XY+tQeXnEw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DB9PR04MB11658.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:05:12 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:05:12 +0000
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
Subject: [PATCH v5 net-next 14/14] net: enetc: convert the RSST to the generic NTMP entry helpers
Date: Fri, 18 Dec 2026 11:08:41 +0800
Message-Id: <20261218030841.2664848-15-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0008.APCP153.PROD.OUTLOOK.COM (2603:1096::18) To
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DB9PR04MB11658:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3d9ab8fa-e1f3-4b14-a5be-6c02cef01804
request-id: b6ea3046-b55a-4e5a-ecd5-08df5cb3bb50
X-MS-Office365-Filtering-Correlation-Id: b6ea3046-b55a-4e5a-ecd5-08df5cb3bb50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|1800799024|7416014|376014|261028144727099003|22082099003|921020|18002099003|10067099003|261102130727099003|261009223027099003|261026140227099003|261021123027099003|261021121427099003|261026121527099003|261022075727099003|261102123227099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	rN6hVb9Degy9ZAFtSp8MM8hy2U+WbfT8KWGQJ83/STj9I2G3xu6J208cEXVga9ak7C1e47I/lDi55pKPm5QKdwY/WjP6SE0MUbIrLsgfH9xFJElmIjViOErLx9MUS/8VH6o7HXcWz+nkRXYBjZTQ5LRtSeZtWhFQi5ywsitpFogD/vx7qMUf3BL07bRuh6j352LMHgIqxARgRltGdsTTS/fp4fHRO8S4gaYQy1nu1wpE8CLJf2vNvrA6yhjioSxuk9ANMWw1xk+RzQr8/f1dVrfNT7spcaW9vBLFmgMKvGvFz+krVkUZAZvJOFL6CRxS5M2MdmCmYBf/R2K+VBn/2pAicFAOozuYQtMg4tg/J0a9NyKQoADaljdqxdgnT3A+QjJd8yMciaH9pwTaseAUndr0/yNJrJCRiw8O3wIiQqOIZUDNa+c2PY8QXHlqRrhuigWuOtV9T4jM4YnJH5HJwtVmCm4eZUa3aWE4TzAV0hgkWC4uTu/UsME8wRjgsW3GogjxS9LbIFjH5lQVUzJQsDnqapy6hWck6YA7Npd89hMsas0mfXmCt0xgWzLNRACRZo9mTAbU4Ak8nQkJWQc/EfRZCllNF7Zkf5p1UvvbB9183GCgC3s2wUpa3FsZEi8i1dRUGFZ2dsKdiDDQctYCzxn9ONkMr//DmBtpfilKP2QyRWcPtfCWWs7UXjL6L1AgrpxChwH9Obc0/mg6RHQDsQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(1800799024)(7416014)(376014)(261028144727099003)(22082099003)(921020)(18002099003)(10067099003)(261102130727099003)(261009223027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261102123227099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?u6d8RXRP+DfN2oK6gf1MAfNhgc/joDbvN/aSki4XLJiR95SB5/PfVN1JtMiW?=
 =?us-ascii?Q?Gecx9YNrxPoy4OVd4FaFf2s7rPelDcEoEv6LSj4pwuw984wWbE9xj5/nrCBK?=
 =?us-ascii?Q?ATzcD/G2Yhu+OStzFS2pFJM6K16BW2rjioLi1B/wzyqZ7YWqSZ23NnGJ+MBt?=
 =?us-ascii?Q?t08RJPiPPGfvekA5aJDPEt6qTHsNgfYIXax6z6Kt+KUeRdj+iRicq1k9/yZ/?=
 =?us-ascii?Q?GnBm3Ok338/orTQ0tUoftV8Ms/PCR1EVxZe74dD/Az2nFN8HLk06v8PyryTp?=
 =?us-ascii?Q?8++JMhP/1R0wGuhl76+yMpfGYpZHXvGa/0nQxhXri0KBJt/JSHUcyQRoHCR8?=
 =?us-ascii?Q?OnI0MWc6du1pSXt1CN4tQemumJhP/aYx2M/ShRTn51Z7wVdOqkwsM5KhRAzC?=
 =?us-ascii?Q?MPoiHLAzdIebqekdhR9KKchZxgfB5OGozZBJIF1FNjDfPoogJwBqqSCQmUn3?=
 =?us-ascii?Q?B+2Og7rlnJvIZDnuiw/g3zONrhuBqgmzAcfm5EbwnVLTzTZdKFPysXyNLq5h?=
 =?us-ascii?Q?4+2j7PaUy1k/XT0srk+G7yoacVtZA4VVjsSKhS16OUiHekT8iJpgQVYiO/JE?=
 =?us-ascii?Q?h2eu1HxuyDLsj1abmJ1cF3pZWWxtYQLEdO5z3kR2z/yyrzX4VTnlilnRuTBj?=
 =?us-ascii?Q?wfPrXTvlU/C+qZ4GMuvM1MDSSvbc+XQya3r0Lw9cLpZlcvJmRKmvPvuwT0Of?=
 =?us-ascii?Q?xm+1P8fCEENSGMVUsMqKn/ALF+eMrC+lzRgJKYiDIGhrN3iyxlidLpU8vTkZ?=
 =?us-ascii?Q?6N6wW47gdjutQq3lAOuNmHh5BzmisXKsTZWJzAz/KsZ0FxmWyo1aLs9QgqKq?=
 =?us-ascii?Q?LxAScZvY2YN043N7JqEqOCnWasmo/X20y025C+rzCe+v+jpRUzDIoh4HLeOk?=
 =?us-ascii?Q?Fx9yz+P0UMOmi9NBGUBWPAQDogC8FkgHFFVClFEIzKPeO4KaOf/I1M32evsK?=
 =?us-ascii?Q?Af7Ujtw9f4RdbEGgscsSG5avFPOY8a/M4fevH7CpPZiEHYAC3BMyrPp1/bbq?=
 =?us-ascii?Q?f+2ev++P9xp8bZ3xSuw/WJ6M4drs3zeXmh5U+zKpxJ4uwFXU5th1aDpxyq0Z?=
 =?us-ascii?Q?a2Ez7U2g8DQZwJ6G/JZlECEnBZ87+nTrCnJ8T4VntvLSe/uHaUxIE6hSKJAF?=
 =?us-ascii?Q?4/sOUxyARqlaZZ/aRLZU9OgdTBbsExfgwLeQHB1YAdMnTvf2FoN09qQbDnUp?=
 =?us-ascii?Q?NJC1oRVRTbb9QBs5Mj+f+Zo1xDHwdWw0dKxgMGcdeB6k2BNGsj76brw0gIiF?=
 =?us-ascii?Q?Vo+UfSvgEJv8zn1QNMXwLsXHcYDUQVo1bTFL7rjndeYLzkUgBBi0GEfkpCHC?=
 =?us-ascii?Q?ZCCFna+K9XwleQo2ha2ysp0S46ZxYDaV5Xja/FRaNN094mnc7SVegzT9nabO?=
 =?us-ascii?Q?hpCxKy/A3sR6pYwOeneMZmW/1fPv40P9MBxwVrRWuqqfnbljK0Y0IC8YHepF?=
 =?us-ascii?Q?jYAVu16Kp9V6m4t/sDs9hbF0f5Lp7XuYXJVxcrrqz1/+vLv3+T6QNnUSMUZr?=
 =?us-ascii?Q?LL0T8uh3TDr5x7o6VJBgN2qCGRT/ywiEqMQ2vQsi4VR9CGtVB10TjG0CDFyL?=
 =?us-ascii?Q?BjhBdbp1wDanGSdH/DZVmsEiczVn0y4wpCFuKbwLTugzAP6VvaRhBeBosIDV?=
 =?us-ascii?Q?nGayJ3Mn/kCczen1XCPG0draLlCELmjKWn0suV5E0WS5jsfmkVD2Z3/zIaab?=
 =?us-ascii?Q?5V/tF2SKc/30NUSLNi8kaVxukGGuY4R2vrShTOYOeDWYWdSJmMkKhYGzKtzf?=
 =?us-ascii?Q?wPecyG/sQQKxIpfX7t864sU0h4BpN4uy4K2fmNXCGEVMu9ygkD2I?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6ea3046-b55a-4e5a-ecd5-08df5cb3bb50
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:05:12.4327
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6ya7ng87bMykVxWGOYxga3b3du75sjecv0XZXuTXaG1NWnDqNbseYY0IJp7R2zT8pQOmtcnkiKv9mDAcAiXdds7JHs/7mMYRsk4UXuN2U74ApeSRytrK6ldZjaDbL9BM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB11658
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
 drivers/net/ethernet/freescale/enetc/ntmp.c | 114 +++++++++-----------
 1 file changed, 51 insertions(+), 63 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 5d45de0f32550..6fc86c98eaf1d 100644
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
@@ -881,7 +922,8 @@ static int ntmp_query_entry_by_id(struct ntmp_user *user, int tbl_id,
 	}
 
 	/* For a few tables, the first field of their response data is not
-	 * entry_id, so skip the entry ID check.
+	 * entry_id or the table only has one entry, so skip the entry ID
+	 * check.
 	 */
 	if (!compare_eid)
 		goto unpack_resp_data;
@@ -997,82 +1039,28 @@ EXPORT_SYMBOL_GPL(ntmp_maft_delete_entry);
 int ntmp_rsst_update_entry(struct ntmp_user *user, const u32 *table,
 			   int count)
 {
-	struct rsst_req_update *req;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	int err, i;
+	u16 ua = NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU;
 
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
+	return ntmp_update_entry_by_id(user, NTMP_RSST_ID, 0,
+				       (const void *)table, ua, 0);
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
+	/* RSS table only has one entry, so setting compare_eid to true is
+	 * meaningless, so set it to false.
+	 */
+	return ntmp_query_entry_by_id(user, NTMP_RSST_ID, 0, (void *)table,
+				      0, false);
 }
 EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 
-- 
2.34.1


