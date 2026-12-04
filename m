Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46EC606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AOs8hKQ2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjLl0kLyz2yQJ;
	Fri, 04 Dec 2026 18:10:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796368223;
	cv=pass; b=khT+gq2cr22g76CK6T3sLifww5SuQxPHfTS/kfJFCpek9qy5pIsjMIoajeW0JBnY1rdo+C/SbBO6R5vIFf6kM3gdJcpqdBcPcZsiLw8jjZFyqvMV7shQh5UIduUhpsLDL8PQUicvpWvtrP6hf4um8rNZc7hM3bP96U50UA6YCoxaL7iwzFuj4CreyhyN0TiS6h4S89VwPwweUYmsufm6qm9Vkmpb6y5UazuW4TTwiDj0rjkKggDwOdoQ1XsgJWiKnCEgDCPPyyQDODXzJaLpRIAbfS1y9AUbA9DYr40AxQPn5l9CqFPuEuj8G2wX8MEt8zneNsANgjeT7XgSbw2g2A==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796368223; c=relaxed/relaxed;
	bh=H9a59DRnix7dO4MQzIapVRDRgieG9/uygGiuJJKLXVs=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=mI2MA+H50T5uu8nzTSa19zX47Ugn+LQZAIQ9IWhbhFxPFKO9GwHSRU/vIP8H6CeIub2NWoufy3ocAJHSPB9XEO1yhks+5ze2lKm/pOXZgrdoP1bV8YSBfRLSgQT87XnPRONtW1MynJkyxzzZqMjRK7ClW8iwLbzd7eTArpDZlozJ2KofVvn8X1vrMEJGICdk8BzxOBG9hc7JQtfPRR5W1HF5uTfC19ot5O5ULbsFWafVHI2qljflDsDagl/eBzz0ntvTBsFHTtnQLKgU2mr5Fp0E+RMZeO7/xRPw6kQ0CNIh0GsyHRDqZi8bww5AzH2sIw+9gL86/MY1HktuMCuCJg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AOs8hKQ2; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AOs8hKQ2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjLk1LxWz2yRZ
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:10:22 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vJMIvAR2EUiiL3YT2b9lyUnBbrC0a3RyKOEKlet6D10PjRUTTni3DWQK04fUIQFeyMYLXQQBbhL5tnonfajbUS9+RaUuTwG6MfDYBY4od/+UUe1HaB57Ygaxx3l/Wo/iczQAXOroOLV9h2CNLMlvPnntD3k9KWN4SWFcU7fpHXFSEsib/uhEU5xh6gDbd9TCN79C4iuxBVgMKN8wDaxC+mUIAjr/Ia8aSpFyxjXJJLn4BkBTehSwGo/R7vbMd+qhc2ytHjAuI1qzMQePiRXSOf9SYYFwX959A+9785ClcCx1bBGFUN0thNW+j7fWIAxRR3BZQLMcJn7dQPr3OvNYxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H9a59DRnix7dO4MQzIapVRDRgieG9/uygGiuJJKLXVs=;
 b=tFf6wx4k22lxTCdv22LuSDQlCpRFw7i6mYcFZMzBJjfzN+rxfDBh3ZJK2ylBfz142ekF5ahj3ZaAr4Blj4/N8TLpf1CeSv4kiHFPir4dJfzG6x0tJdR97n9uPGkd19gET2ulgQTTinyPvJ6nFCL/DkxyXC2oJJQ8lw9fgokA2Mhxr5dPm4tIJ8gdekhDibSGUN3ofdIxqqx5q9nyVj4sFCpHzuBCb94+iy2GnGXNRCrU5LjRgC1jLVziI36d0/vcG/rSPaXclLQynzG85LuXj0p2PSpI7hCdS/fX2VDyXjl2idz1cnzpDwnFID6P/zUYweTK0SKaiVV1zk1RDBW+9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H9a59DRnix7dO4MQzIapVRDRgieG9/uygGiuJJKLXVs=;
 b=AOs8hKQ24tmJOGrMoiomUy2kyujNznS4UoETEGD3jA3uElGzcda9jOxof+/s9UYduKQLY0d9VY0y/BNarbjhtqu0n3FerlCbTGawE2vZMvrTHdqiu500/UBc0NZcRKHhJDd/nz/4fs5AZ8mJFcsQGWcVjDThz22vvpf7DM2GRcelqIvKcyE9cMiBr9HQdY1QkX+exWnfYxavyq4l1bH9Tt9K0DgdNcmbQ/eElRe0Q4YMWt44RjfvjOwBhNL1406RWW3LXTa8dl1FKKrnaGt6ljYFILk110Y2JIVghZ01t2h0baThrGm4mTxevwkHbkTyvlf73GSnItqAbTQVqDHDvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DU4PR04MB10551.eurprd04.prod.outlook.com (2603:10a6:10:588::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 07:10:10 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 07:10:10 +0000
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
Subject: [PATCH net-next 11/14] net: enetc: add a generic helper to update an NTMP entry by entry ID
Date: Fri,  4 Dec 2026 15:14:07 +0800
Message-Id: <20261204071410.692071-12-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204071410.692071-1-wei.fang@oss.nxp.com>
References: <20261204071410.692071-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0028.APCP153.PROD.OUTLOOK.COM (2603:1096:4:190::9)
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DU4PR04MB10551:EE_
X-MS-Office365-Filtering-Correlation-Id: c9addb09-d847-441c-b9a0-08df51d5a1fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|921020|18002099003|22082099003|10067099003|56012099006|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261102130727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	PKxJcN9UYuBObLkxX0Cr5T6Cbo7e+t2bpBXKTixZRpdKL25roRAGFgre5w7MnaPOBLUGfbhR5PNhbhsymmpeGZOEFll1ypEHlbOwvfrR7lJ60/vMu2p/uFTTD5St3RaYf27MxRp+/mwtMBAFntW8d442E7yJVNXuJkMmALYZqjy+RpK6Bky9bhZW039olVaNm66ffHzhTT2H/NifprXzqrD06f8YaDz9g6a59r9kQA2eHX/PNSXVF2PcHh9yTNDxgnV+ofid271vl9iycC2CPJ50Gz2qiL5tV4Wx78waj3+HkDxpmP+RoxaGsEXh8lvT+73Cd00hKeLpMNVXISHRrLYde8tP4BwvPqHJOyXYh1P7Gq8P7G+Q68U1KMJDcMg4bOhoYn1jLpUIPQk9b1W77qgaBnssHtbuaA/ZFui3vP1pKtwtsqzLs0vZcjMjJUphmfszwhO7u0+EC1NbGQrjfcave50YO4RAbSq6cs8sj8uMLbYKy1hpNB3AWvtc/4+pse++6xgaa6nivQIQSnMpORYcCXZh2D3vLja9S1R0kCauqBCUD4lsYb5jJTVAhFxDgTY/jsMpwZqqq45dbyMLZIGAmkZG4miDRl3EVqmmcFtAlQ4WFh36v2qhvTa5ShwF2d7WoncPNzrjH1Hlwbfnf1HqPwQ87ajJVIvVm3YyskZBL1qZRQ9CSYOyhVg768v6zxMwQbf4u5EZ/dVN3VQWyA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR04MB7216.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(921020)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261102130727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OMwqOYJma1mEgxVsxZPp1+mH2QvB0HKFcRaflDZEI4zO4nxRcIQiK4mepVJh?=
 =?us-ascii?Q?6jgqGJluRJWBA/hWVykhUloahStQWcMBWwvHBs2L1nBgz7dizKLeSO2mniby?=
 =?us-ascii?Q?dqC51nKQGSbod0SN5ChGvKvS/uf/VrGkMPhImQE5uvmNldutBumNT2yxHA+n?=
 =?us-ascii?Q?kHeJjDrWjYKIabhzR1ZpWIyjIzOPTaJP4auEQ80XsghHlba67RyA9c10u/IW?=
 =?us-ascii?Q?0bkpin2Ovq89R6azsJuFMcXyqeN3Z4Dz3c+G0DXrUpkEUxntX47Qyadsn34P?=
 =?us-ascii?Q?Jg9w+/UN4qvM5Oyj0d2o0cuR39eGNrR2p7yYPHeu2ZxheMU5C853rLtcZyZc?=
 =?us-ascii?Q?DrnpygZufzMVdaO8LONtnkn+dIrMSNfVI0hlLK4m8AKu7x1lXL6iAOIcy4vr?=
 =?us-ascii?Q?Nx4+67gpvRyz2R4bXAy9y1B09Cpg/OI54sgPYHouQThN+9z4Ab9JcdOo0kU0?=
 =?us-ascii?Q?dGeFgada1RmQ+b+bgemujXuf7XbASSldTdsRwDylxzyQWx7B7JGt3kC2iFD6?=
 =?us-ascii?Q?84BG+oWbOrSF6pJbC2Ixm+zW3C76hjIjPRqrvohZhupLa64BJZGaRBxDlWVz?=
 =?us-ascii?Q?s5Q2LGRYiZHT2NKUZ+97k5sply/GjLvgaZTNBQNQGwYU6eTNacU3F0mhJbWE?=
 =?us-ascii?Q?9qORQFtYN9Z5S9cZTdBLNU1wZAVK5Rli/+S4DRbf8kSBhe68inqwr5gzqKIc?=
 =?us-ascii?Q?g+MrprYftufgDX23jTOSWPdFTLeUQT215VFodzjgSg+EZF1z2rs31oYBVyZL?=
 =?us-ascii?Q?tMlWC47jdPoMdvpka3K1FV8e+oUWVixc66Ymc9D7BoZIewkMAkaRsnN7+vQX?=
 =?us-ascii?Q?hJgXlIjHqIpD4tsrhG/uLxjCdC3ANF+k9p1yE/EmylIxwp8/3N7R4Tz65D91?=
 =?us-ascii?Q?+K6IY5lLziDOMl6HYKjWi0yiaa3ygcr/gAcJ08Cx8qRQAD8rf7FbftuaRhhX?=
 =?us-ascii?Q?UI2ZIVxDoMR9BqdRswh3GSPqhujTkntCXatxGy0RTY8PP9APsxUwXbGnKFdv?=
 =?us-ascii?Q?zOiaCnKjR6oGRMTTgo4yc6GLRwflIJ4Dp80gElmRfjf/WKTnn5HhR/Clv+ne?=
 =?us-ascii?Q?x1gjsIxcjPsDLVqI+8z5QwHD2GjVZ+tTs0BhziG3E8wpbGOPXtHWAcQdYNPC?=
 =?us-ascii?Q?e4ZoXUdQimKWKB8cdeLXmaFWcV/37y4BlPGh0fJ0JdtXANUHVcSekqWnPeuK?=
 =?us-ascii?Q?/HtU9ybnpYIHIljrZl/7rfPM6aB3J4failRh2WCEnGnXftsg2uomtjlOtoBw?=
 =?us-ascii?Q?mPkVEn9UIN+PnyONtaalN/JbK/LTkfR0paORhk6RtqjMWQnZx/DCGNjBCqgx?=
 =?us-ascii?Q?pFF4HtpKVTwdhuYBwJIe1sqr57u25/KItq8GQeZKUVaWrqhTyHx4v/Gn2ycV?=
 =?us-ascii?Q?VTpfk6UAiis5X3qic8cWEX/0ev4J4SrEQ4KY7ErF9Vg3bB642RtudJvrxlzB?=
 =?us-ascii?Q?4Ec7e5VOa3Nheu/5FTq9TOzH0jwqED31x2JDKaaRXNo54H6XjQxn1+OdPUVn?=
 =?us-ascii?Q?pZlVVxjaLRYU7UGc17kVv+jFGKZtlEF4CCMslGhUfjRY7y3sryLMHYRzyWA9?=
 =?us-ascii?Q?0P6qKVwznXl0nLq0BcxYpzgOfw4c/sJ0va7PBlJSJHGHIxmUOZF0YprHfmMK?=
 =?us-ascii?Q?9ks3RZvxvEKfSa+CvI2Ug5g0JxgSKTY3PJ+VxwV6E7t8/SxSYQKOr3eI7/RB?=
 =?us-ascii?Q?RO2WqfrheqQbLFQQtYlAONqUZpgcz2Z6IFR3tJijHKFEDoeIoO3iVkDvnVWX?=
 =?us-ascii?Q?noMPxETh3ndqVpvivWH4tMNb4Osx9fRdaAo54bbwc58tbiGG5gMb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9addb09-d847-441c-b9a0-08df51d5a1fd
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:10:09.9367
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Pl40Oq3Isc77f+kjRLNqo8zf6QIZqQgJmdWNDvDT7xW5bVC4MYkdgbrE31+rOrO1ubMiWWLBbGQN7TnRrfJIzQSm0NGs2YBxAudId2PYlSS3ufvnDvgcg2iEi69JCrJQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10551
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Several NTMP tables implement their own update-by-entry-ID routine, and
ntmp_fdbt_update_entry(), ntmp_ett_update_entry() and
ntmp_bpt_update_entry() all repeat the same sequence: look up the table
ops, allocate the request buffer, fill the CRD and entry ID, pack the
config, build the request header and issue the command.

Add a generic ntmp_update_entry_by_id() helper that carries this common
flow and takes the per-table specifics, entry ID, update actions and
response length, as arguments. Convert the FDBT, ETT and BPT update
functions to call it. This removes the duplicated boilerplate and keeps
future table update paths consistent.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 174 +++++++-------------
 1 file changed, 63 insertions(+), 111 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 837bb37a349fe..a0605f0d0b106 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -710,6 +710,61 @@ static int ntmp_add_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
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
+				   u32 entry_id, void *entry, u16 ua,
+				   u32 resp_len)
+{
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
+	union netc_cbd cbd;
+	void *buf;
+	u32 len;
+	int err;
+
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(ops->req_ua_len, resp_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
+
+	ntmp_fill_crd_eid(buf, version, 0, ua, entry_id);
+	ops->pack(entry, buf, NTMP_AM_ENTRY_ID);
+
+	len = NTMP_LEN(ops->req_ua_len, resp_len);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, tbl_id,
+			      NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err)
+		dev_err(user->dev,
+			"Failed to update %s entry 0x%x, err: %pe\n",
+			ntmp_table_name(tbl_id), entry_id, ERR_PTR(err));
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
+}
+
 /**
  * ntmp_delete_entry_by_id - delete an entry of a table by its entry ID
  * @user: target ntmp_user struct
@@ -1081,42 +1136,9 @@ EXPORT_SYMBOL_GPL(ntmp_fdbt_add_entry);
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
+				       (void *)entry, NTMP_GEN_UA_CFGEU,
+				       NTMP_STATUS_RESP_LEN);
 }
 EXPORT_SYMBOL_GPL(ntmp_fdbt_update_entry);
 
@@ -1543,43 +1565,8 @@ EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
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
+				       (void *)entry, NTMP_GEN_UA_CFGEU, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_ett_update_entry);
 
@@ -1642,44 +1629,9 @@ EXPORT_SYMBOL_GPL(ntmp_ect_update_entry);
 int ntmp_bpt_update_entry(struct ntmp_user *user,
 			  struct bpt_entry_data *entry)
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
-	/* Note that BPT_UA_BPSEU is used to update the BPSE_DATA of the entry,
-	 * which is maintained by the hardware. The BPSE_DATA is not present in
-	 * the request data for 'Update' operation.
-	 */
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
+				       (void *)entry, NTMP_GEN_UA_CFGEU |
+				       BPT_UA_BPSEU, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_bpt_update_entry);
 
-- 
2.34.1


