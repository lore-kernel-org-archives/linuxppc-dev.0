Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED34606A33F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lpCp492+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCF23HhMz3c4P;
	Fri, 18 Dec 2026 14:04:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797563094;
	cv=pass; b=HfAtW5VBLF88trDT/jAbWvAuqZcbuhrb5llwvmCUPJLUe6Un6JG5W6xsOdpSeuzY7vNLyTDvQR5W4sIzvEXq2JLOiszrwzYWAImPxn3THwAgNMMTFvYznf8NW1feYWsLsZp6yq+T0mU2Bzto/m4iqIgVSJ+arzQrTIGc1phYsZUbHw1v+spXjG3+kjIr7foPbvCN9oqwmL7p9kTszuE/drlgK7RCuwPWoee7VJa0sL0VNB8kmqloGStw4ufRR8WqcfYKu9q7kv9wuP4VWdzq0B7cOcSLPZ3khIDxxVaKXbqAQCTJPVSOADiAwFF4Y6QtPl6VRvH3YPNXci0Nw/DVMw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797563094; c=relaxed/relaxed;
	bh=cIckm+cXLGtOjFYe09Lq3ytxZE1Iu6GCnvSwkdsZqUw=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=HebugcllkBhLy+m5He7OIfCEpdPuWPqTjSfC5cMIeoiNVE1cqntCurXNGf1hLJPUSkssRV6J7ylZfW7VnjLgyT6V7Yx7fVmERCkoz3RnIsfhQVMpoDNd+isG6ddFY3RsgCBra1j+rmzlJV9O/KStc/zd6P0897yBmVBv6SVGgP6BfijKgf9DPHxeoSfdbNmGMvHQs/ABmNdPRCJvDX+81Q2oKvigAIXBJNIa8NlSkQWrlvxB/9AtIHtJtby6+657U83qK9JbCTxhw5Tuj6jMghlu938td4mDACfTTf8RwBADdWWbrA1Jy/Q+P9yxHePDN4qroogX0yrdBtQ7E3erBw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lpCp492+; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lpCp492+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCF12V0Lz3c7N
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:04:53 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uab08eoVlmPHzDd6BXFXS/3XTBltHg8QRpVNtN1HyrBsQFY9+ChBuJk9iL/fhCrHC4V8ZTgMRwCFAlGf8pWWDX4p/+1cAjQ/zQPtDQGOQ+AKu2rXsXtVCRX8BG2ycZz2TK0z+cbjbkoP2UuE9mgemld+0zGrpyrbiTOBelkyXl93bayIWuWb1+bvPhaN+DpcDoZDFeyj3ETJlBHVNW8IAHqvBidUPJ42gBQ3GvL7ipwhoftC6GVkOIQ2/g+2FSv+4Hfw7FxfJa9CBoKekApH/gM/R63T3+Qtg1l067NnMR4UCAMNX8DYz+bFu/dsit2xJ3nStjvc0LjnmDBBc8ph9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cIckm+cXLGtOjFYe09Lq3ytxZE1Iu6GCnvSwkdsZqUw=;
 b=qw/uy4NJk/Mm9KC9jV2Nw1WPAXF9PUFyTmoXbRGsYaFQxUTWHS+g52TaVcojsHZxFNvna3XHQ+v3XAqWxNQvtSmM91IBL7t1HPR8hjOVqAvb30RAA7+o+maA0Im12Pknzyl2sUG8zG2mOWKlUf7fsgjv+zDzFF6lq/0WfEe0grAho3uz2G/6YD241UOZbH+sgy+DoOgaLpy/vMiCUpY7QtaIgSp+dn65STWyUcOlgnFaTIRmTNBngklSkbblBSIJOH6r6Asre6W5cSFPPpphQMd7APjbGieoolPC1PqmkauaJqNyT6+PVK4YUzdGhMpLW34Ap4men1bx1ydfGnSpzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cIckm+cXLGtOjFYe09Lq3ytxZE1Iu6GCnvSwkdsZqUw=;
 b=lpCp492+MQTawUTf1WC535fu/VDpxvHhwNOzxZk5kOR69sELW5fQpX1GL6sCsE6Bji4ATxRxWXVa990+s3vWnCJHbZTo/Bu9TbBpMi/10yYoNa8y6M2ymIfPK2KW390C0jY5EffpJ7PCaSl9YzOUa4VxoPXTDRn8kcJCSOpcvnrUgjD6HsC7TZ8FNR+pzFFketP+sAux2AEzDMvm78pgUGIv2dLAAHOKDHugdeL6yxyzwGFup6AeO/cShgPlvz6zPSK3xMGAPkj9cvT0sagxqmV4GTKZWysFx6sLH8Zo9Srz/1qLFTHvL99Gq1fV3ZmsY/Q7Bhmpsr1xDtRlzyL9HQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by PAXPR04MB8976.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:04:37 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:04:37 +0000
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
Subject: [PATCH v5 net-next 09/14] net: enetc: simplify callers of ntmp_query_entry_by_id()
Date: Fri, 18 Dec 2026 11:08:36 +0800
Message-Id: <20261218030841.2664848-10-wei.fang@oss.nxp.com>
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|PAXPR04MB8976:EE_
X-MS-PublicTrafficType: Email
client-request-id: 82004f96-60dc-4bed-9e30-84e7f0d603fc
request-id: 9e0a2975-37b7-4562-e9ee-08df5cb3a62d
X-MS-Office365-Filtering-Correlation-Id: 9e0a2975-37b7-4562-e9ee-08df5cb3a62d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|19092799006|376014|23010399003|7416014|22082099003|18002099003|261022105027099003|10067099003|261028144727099003|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022075727099003|261102123227099003|261102130727099003|921020|56012099006|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	j1in8xZcbwB8+HHPZzxDNkqcZtcTZQe50tOGDG//ULu7rnyghfrEEFsIpQXLZXoJQ3r/gv9mhK0GWlo5DZgCdZ4Ce4bNIGVmvgr4v4W7CJXVhRbtAf5kHpZCXE16bJLNE2F5VlVm4brJItr1Nlw0R3gMU2HDH+C4ZCckJwckSgBGoIL9pk309FocFifGJlfnuFsRiAX6jNEbsNr/eLhOzSciRekxlnd4J9B8BV4xp0/rN9ZCOh437upeW4HfGln4XXld+FvqUH9P5pdGBqOsHPnHGzGj21DzvEiYEApWipkkoZX7TDIXGGuh72PbHwni1qqVCPLCfPqn7rlzcNSlbEcNQ7KhfssWAkWeJKSphlI6A3KSoP5teD97dqFAZG7EwPNEb/AQGjbBGp7rNUerJPcxjMgPgTCEASTQNGaKoTyPyaFp9YKsX7qf+ZDbgobziBh0JUJzmBkm0Zza8EU82LeFefKhxDYY0bneQBaEgBmPVxufDK4uXoRdDE0NO1pY6u6z+zwTtu3iBBa3hD0hgrIafm+LN3V37lHuW8Wlz2tV8IWnK4RyLcEo+zv0wCLk0I98NJOZ9arnzxuEBBwmIILM4A1aLPX1AM+cPgG7Epx+mecVY5mAibXOI9oi9XHzl6H8vnf0zMCBgxfh/ykoqApcdqMUIiZ3Pj3wKwOUPpSzLBXMu5zOY2xSaS1BCcHj4sEKyoe0CySr3WIQtTJ4hA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(19092799006)(376014)(23010399003)(7416014)(22082099003)(18002099003)(261022105027099003)(10067099003)(261028144727099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261102123227099003)(261102130727099003)(921020)(56012099006)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FY6PIqL3OX7jEXrRrmH7DttPy+/q/6U0jorSMUTAjbhaO0MQsj4RCyBRaaQY?=
 =?us-ascii?Q?/YeL3J0EsT6zs9WA4cNiGDnJLsD7I31Wq9N8Rey1f+8BB5v9lxmhsWViCB15?=
 =?us-ascii?Q?xhe1z7q216ns36sRIn9tpShA5icTekPoMP/MNFeH56NXE1qiAczbus5UFBiC?=
 =?us-ascii?Q?N96CmbDmuTZ9cjTMJCSNRvVj92F+pzS22G+s/8qXcMm1ys49kaRw+R3kug/g?=
 =?us-ascii?Q?LVG7NLltM3yEHDxD3E2IlbaRgNyy7ut45zoSgcau8P0BAWw1gmf5cuKlY/7X?=
 =?us-ascii?Q?3crAVN5vBNnEP1kL+aymf/5u9zj5up/OL/ZErIF3IfSABp7IDfOAOafZoJfc?=
 =?us-ascii?Q?iqrTIw6uXVpCr2Zq9bXbM1p71IaQAt7pJYB+sjOktvmjU08g1oTH+8/DOJio?=
 =?us-ascii?Q?J9mNa8hO2MQT727mI/w87GaCSH+NNq4/46LnIlni1zvO9r1DmmGW+hQRBJXG?=
 =?us-ascii?Q?4R8/VFGQB4772INs7sP7FtxAUjbFdzgAZyoImz8eXPmluBSX9ABsCBihVJud?=
 =?us-ascii?Q?KIgZu3I82TCKJX71wlbbOHJrh80GGIxx3Tso8avVeod8SYjK5lphmn8zKcST?=
 =?us-ascii?Q?MA/Ag/PcyWPLE/4fADj2fzsX7o68Qgc3EsHELTk7hNNW2N0fu2YEtdt1j/8Z?=
 =?us-ascii?Q?0eSEx24ro252Xq3UYYTRu07r2YmqV8zVLkkZRFpIOlbGQ2gxxM9GyzWmblWC?=
 =?us-ascii?Q?lFuJM/bKUriHYMjEIN/yhA6a+8jXwkbJD+PL7xE8NT/rY4KhkjjNbpBtzJRs?=
 =?us-ascii?Q?aYwa87bT1i5PlrEmJY7J4nnZFX2ZAPK+XCMTIUUyLWWn5MRCfwFUPewWEKVw?=
 =?us-ascii?Q?kzQyCnfa51+mOzHZeXcb8XCIfEzICvC24lhHqJuCWPOtiVTYe55HJ8teLVsx?=
 =?us-ascii?Q?XRgLkVrD7NRD3BNzIHTQ7JXx/G6BerNgJZjdtq9qPPTRASFPjVCfUNXFap/5?=
 =?us-ascii?Q?iAqQWXIwRpKVzMHLOg9T1vfl1RjqoQbm2bH/TMZEUFXLZUSZd8hNvHMRTcIS?=
 =?us-ascii?Q?pmyVOwkfEhBn13QsGU7pHpmKTFSX5q1Gg2U0LeO5+LRQ6Kne2ltAQREVPksZ?=
 =?us-ascii?Q?pqIP9PRtcvn4Zni7WTJTkMKh8+Wu6TClm1HumwoWrAvqSE1PjC4DLz/y9yTr?=
 =?us-ascii?Q?ADZtG0zoi4hSFp06o5N8AP+4BCB9MJjWK62zIlPxkTwEkoKKnfyl/XzNyABn?=
 =?us-ascii?Q?BuMigi+M4UpV3wcnGIWzrg3y6pEJ4nY4yG0ePa7ccPYHdHM+0/HH4dUyyb37?=
 =?us-ascii?Q?/8WBMdg6eRltqkqdthuA3Lp+yBSbfTXMyyZzbHz/C3WsDQQmK/Wi43DjyveU?=
 =?us-ascii?Q?K7IRhtO80v/ieBevJLbhLfavBA0pKl2jHFTD8bD/tPOAnPb/kkNi6gSWo0Q3?=
 =?us-ascii?Q?O9Q3gYXHQN7u+j/csR6NApXrUUOskA7+10wqd3gctQpsool3zSxpVowx1cRs?=
 =?us-ascii?Q?rSyXk7tgkF3WylSoi0XJBT3KKJ01EwDGzwMTu6PHvb27oSTTLqvsWDNbBRAH?=
 =?us-ascii?Q?Su19WYuhmDhchZwl6P/4GmqMite/1ruT6jN0TPj7D6cVGb4JwqV/7YhJMNPN?=
 =?us-ascii?Q?VdeaJOdZCtxw62iWsjZeO+x43z2HQXr7Cmnu+JELM3RwDtVSkYKL/NypY0b8?=
 =?us-ascii?Q?X/iIoQlcFkoFygrizLneBsTGcqtG7MPcMJbA+CN2HM04pu6/7UkgFhrn0Ypd?=
 =?us-ascii?Q?oW55gbgcNywXf2cM1TkLyUwEuvJEyNvPrsxkweiP/p/bOHWUX+vFLJYnidcQ?=
 =?us-ascii?Q?W4X9DtyYwebGCbUcWOaNYuhXFfhRdIA0DA7M8EBpwT8TKEXktOC0?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e0a2975-37b7-4562-e9ee-08df5cb3a62d
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:04:36.9555
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pt678KqtqsBUy/67N3btYS90LzTemg9UHUQDuRu1XJG5wwSYA9y2hYttXj9FzFzMePeTYmFV1D0xVHkrSdEDrcNtm0cF9ob7d36MV1LgDtt0YMw3HMyf4u5G3mcxgI0H
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8976
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Most NTMP tables can query an entry by its entry ID, and they follow
the same logic. The current ntmp_query_entry_by_id() still leaves the
table ops lookup, buffer allocation, request filling, CBDR locking and
response unpacking to each caller, so every query wrapper duplicates
that boilerplate.

Move this common handling into ntmp_query_entry_by_id() and take the
user, table ID, entry ID and entry data directly, so a caller only
needs a single call. The response entry ID is now read from the first
field of the response buffer, which lets the one-field struct
ntmp_cmn_resp_query be dropped.

Convert the MAFT query path to the reworked helper. More tables will
reuse it later.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 107 ++++++++++--------
 .../ethernet/freescale/enetc/ntmp_private.h   |   4 -
 2 files changed, 57 insertions(+), 54 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index ddb97f6009e51..0f539ce5136b5 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -740,48 +740,82 @@ static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
-static int ntmp_query_entry_by_id(struct netc_cbdr *cbdr, int tbl_id,
-				  struct ntmp_req_by_eid *req,
-				  struct netc_swcbd *swcbd,
+/**
+ * ntmp_query_entry_by_id - query an entry of a table by its entry ID
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry_id: the entry ID to query
+ * @entry: used to store the queried entry data
+ * @ua: update actions, some tables support resetting the statistics
+ * after the query, in which case the caller passes the update actions,
+ * otherwise 0
+ * @compare_eid: whether to compare the queried entry ID against the
+ * entry ID returned by the hardware. Only a table whose response data
+ * starts with the entry_id field can set this.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+static int ntmp_query_entry_by_id(struct ntmp_user *user, int tbl_id,
+				  u32 entry_id, void *entry, u16 ua,
 				  bool compare_eid)
 {
-	u32 len = NTMP_LEN(sizeof(*req), swcbd->size);
-	struct ntmp_cmn_resp_query *resp;
-	int cmd = NTMP_CMD_QUERY;
+	u32 req_len = sizeof(struct ntmp_req_by_eid);
+	int cmd = ua ? NTMP_CMD_QU : NTMP_CMD_QUERY;
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
-	u32 entry_id;
+	__le32 *resp_eid;
+	void *buf;
+	u32 len;
 	int err;
 
-	entry_id = le32_to_cpu(req->entry_id);
-	if (le16_to_cpu(req->crd.update_act))
-		cmd = NTMP_CMD_QU;
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(req_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
 
-	/* Request header */
-	ntmp_fill_request_hdr(&cbd, swcbd->dma, len, tbl_id, cmd,
+	len = NTMP_LEN(req_len, ops->resp_query_len);
+	ntmp_fill_crd_eid(buf, version, 0, ua, entry_id);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, tbl_id, cmd,
 			      NTMP_AM_ENTRY_ID);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, swcbd);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
 	if (err) {
 		dev_err(cbdr->dev,
 			"Failed to query entry 0x%x of %s, err: %pe\n",
 			entry_id, ntmp_table_name(tbl_id), ERR_PTR(err));
-		return err;
+		goto unlock_cbdr;
 	}
 
 	/* For a few tables, the first field of their response data is not
-	 * entry_id, so directly return success.
+	 * entry_id, so skip the entry ID check.
 	 */
 	if (!compare_eid)
-		return 0;
+		goto unpack_resp_data;
 
-	resp = (struct ntmp_cmn_resp_query *)req;
-	if (unlikely(le32_to_cpu(resp->entry_id) != entry_id)) {
+	resp_eid = buf;
+	if (unlikely(le32_to_cpu(*resp_eid) != entry_id)) {
 		dev_err(cbdr->dev,
 			"%s: query EID 0x%x doesn't match response EID 0x%x\n",
-			ntmp_table_name(tbl_id), entry_id, le32_to_cpu(resp->entry_id));
-		return -EIO;
+			ntmp_table_name(tbl_id), entry_id,
+			le32_to_cpu(*resp_eid));
+		err = -EIO;
+		goto unlock_cbdr;
 	}
 
-	return 0;
+unpack_resp_data:
+	ops->unpack(buf, entry, false);
+unlock_cbdr:
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
 }
 
 int ntmp_maft_add_entry(struct ntmp_user *user,
@@ -795,35 +829,8 @@ EXPORT_SYMBOL_GPL(ntmp_maft_add_entry);
 int ntmp_maft_query_entry(struct ntmp_user *user,
 			  struct maft_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_MAFT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	void *buf;
-	int err;
-
-	ops = ntmp_get_maft_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->resp_query_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	ntmp_fill_crd_eid(buf, version, 0, 0, entry->entry_id);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = ntmp_query_entry_by_id(cbdr, NTMP_MAFT_ID, buf, &swcbd, true);
-	if (err)
-		goto unlock_cbdr;
-
-	ops->unpack(buf, entry, false);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_query_entry_by_id(user, NTMP_MAFT_ID, entry->entry_id,
+				      (void *)entry, 0, true);
 }
 EXPORT_SYMBOL_GPL(ntmp_maft_query_entry);
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index c356060a17bb9..3b16429708653 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -69,10 +69,6 @@ struct ntmp_cmn_req_data {
 				 ((a) & NTMP_QUERY_ACT))
 };
 
-struct ntmp_cmn_resp_query {
-	__le32 entry_id;
-};
-
 /* Generic structure for request data by entry ID  */
 struct ntmp_req_by_eid {
 	struct ntmp_cmn_req_data crd;
-- 
2.34.1


