Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751AE606A334
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=W6AOhfWc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZ1k42xYz30WT;
	Mon, 07 Dec 2026 18:47:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796629626;
	cv=pass; b=gYvavAblR8+kYSf2P9LIGbhn3bnaQ7Pkg9WGAzcev60kNbEuDjBbBxDEj7Od3YDBdrPqmTjCKw229Gl3Pc9EiBaeALrTZpJEJY+MEhZOE94dRP9s0juMRYFJdCf+mMrcc6XUloZ8M6P+hoPXcFq75ek5iq1BSe6TryAQOjNw2oLKBILdoXpvLuFQAv3qHNw7s5MnDnk6XsSP3tAypm2HnRr/fEykdW4QV6G1iFRZ0aoxpbMf1vOcuKLN/ixAD5vANR+Ir0SLuqBeQ6l36uRfGlH6ZoM9SN+mNfjQ8KqjMGUPBfKhiGzCxabw/uzO9XWu+opNxs6ZCLtsxVOOsbG7xQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796629626; c=relaxed/relaxed;
	bh=RaUlKocsKFq+fCcEh0uVxaSIolquo9z7G7EQwqAq2v8=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=SXGhvVCO+x7AwoXn/CmFxAi+Z6j1BEpTmxuSP21kX0hF+EJEA40zNgLuyYLz3HVEhmsRXcM+SzU3MPAbxT5NJLZhcKmUohV9IeSgQDyYI+tsROhTxKli3RfboWT+eAhqKLZR4IGwLDBjDGeaKwyPRD6ArpDjoBphWt3ENdEQbJgXMA+CjvG/XpVdsjJ4g9dXJfmrHrQeqPefIzhDN7FQH+p7LY6joYslikb7eUycSS6cV9aOwm9hYbkF88TuPKy+66gKx/plNY45A/zw7iBrZtJRq+DLX7OVPgBvABntjneuifRKsSvOz8TKgImNewGzJ/zT/bWTIsdcpkpcJ6VDDQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=W6AOhfWc; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=W6AOhfWc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZ1j28q3z30V6
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:47:05 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MOCkRLV0IKVD1dyRubtIIg+GXUd8fp1Pv6b5q4JCB+pigSHrIqK/IQZz80nGtvAf3/7gPefQGFi/UN/OU73Uwu0ePzip9Iynoo7L8e/9Ha8Xcjwbpq/Lskl2YOl+CcY7ok6XhVDwzqDpk27SPozhfxDllnF5eJeTUCfv1cXF0MOa2aiZ1eN3zqcHPYOi5HfrJVGq/jHgGHH5tfxlJ3KgfWs2iMM3eAcC57zNJ8fRii/TsRs7q4XXnvfxvSV30H9yzcVw9afmlsTgQDZw+xxvcxfbGmGEKo9qHtHNhiXils4Heru01tnurbqcf1THt5HtFLdMnkuKAn/ZvDNQi7vbWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RaUlKocsKFq+fCcEh0uVxaSIolquo9z7G7EQwqAq2v8=;
 b=iHFedUdfDz7fLAiaDBQo1w2DFC71awg0GagY4GIJLzDbh6nh8A+QxBDBurhBs81fxE4xZDcxJN8Q2kmFM09D+hGZfhIuqs8KUoBMg+EbDWB0A5zEc7Fo/Gp3HyAI70ssWFQkASeBene2m2TxTS3thXx4shx98K6VKFhWZUovHNmT4dYicFTNgmcqnZmrwBLYeiql/2+YqwkPyg626yvfgsUcjxUMXyt7xoB/Dm8hcSGEi6uHuz2sREA3ky8Xz1Ln3xnDP38bbuICxtVG/+vmUE57Qrogh4J4hQs9r/i2qsBC/B/GdQ3oiCMgtxXbi0Bs4P3exTtsqFnaSjMBqZ9j5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RaUlKocsKFq+fCcEh0uVxaSIolquo9z7G7EQwqAq2v8=;
 b=W6AOhfWc8xI0uIhrdv8+oTa0pKY/3Z6VrvmO/kXF6WCnhU4xkALVbFLwxo2Ku2ND+EVh5mIF7aczKx52rjaaoks6xZrBzRtVxK0elkqKNnJXcXeDPSJFHGpqnm3m/2B6rB7ZFzXWra3pfuRr8XJcg3LfsX+1OD2r9FAzNIO1BlR5u6ztsLA8QprQ8WIKGMvWTj1HBiTDV5XsUHVzjnlZatHSga1t7Sj0NwQH9vks0J/RalMQF2r8OsHYpU0ucna7Dk/fRn+F7bosL/MHWcEaWt+LnV9NLnMSqWLoOOtRNPouT+V4xAOaV1Jvzkp5cDZJq8lOJ4Ozh3kQ4zlfVr5uTA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by PAXPR04MB8895.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 07:46:48 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:46:48 +0000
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
Subject: [PATCH v2 net-next 08/14] net: enetc: add generic ntmp_add_entry_by_id() helper
Date: Mon,  7 Dec 2026 15:51:01 +0800
Message-Id: <20261207075107.1711731-9-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0042.apcprd02.prod.outlook.com
 (2603:1096:4:196::19) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|PAXPR04MB8895:EE_
X-MS-PublicTrafficType: Email
client-request-id: e03683e5-5848-4b45-a905-9b8a9266e572
request-id: 97c4944d-e57d-4076-26af-08df54363fb2
X-MS-Office365-Filtering-Correlation-Id: 97c4944d-e57d-4076-26af-08df54363fb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|7416014|23010399003|366016|11063799006|6133799003|22082099003|18002099003|921020|261021135927099003|56012099006|10067099003|261021123027099003|261028144727099003|261102130727099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261022115727099003|261021121427099003|261021130227099003|261022113327099003|261026130827099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	SEZU9OQdPLJk241xwz6kuaV4/ZS2i9GvKr6YklH4TKArSsOKK3xSgwnyklyiJ2UOSkjrvAjaMJ4VSzRUUcDnnLKizoxJoK5g5aYwDZxdUQSwa3lO3kRhPUSuyTHinYHkxXlbvfPKqdCd+JJwpPOwKNVR3UFLmY01bPCXGgUWM1cMCSlmZrdDkSJKIeYObzzpII1Ok3q+xPKLfp4ZyUtlemye/F5Hhv70WsYlT6ZDamXHPP1AWRP5qB6iG22HMVKR8R6zEK1oqoeDAb00vEC4JTeGIkt5f1okUoE1OKV7utAajJStVqDW5LmoC3m2LINPFyV3Y5AY0UxfiuTqxqijNwGLn5MEhWMmBTT4CWYMSLsAcYKDVR50m7KSbGifMJ4gM+wBmeCtTDYIv+dXptj38KluDQct0AqgZwLbOeCpvWgY6zbv0MqI7UOCTHrnwhgxbyoPLi/rzTzMmy323oOIig5uJzXQpmn0oDNJsyVpAQuf2fBXkknH3y7Jxbmmc48rl7xNntQGhBcZQ0T5/D847n0ywMvSsQ0+m+yRTeWdG+Z0Vr9VwhmGaZeMaB3MqxN4rG2/FQHAPzcvjOewSfei8VTs74cF0fzFJQxSu8FgxfgJZi0xsqe1C7in7fTryHTICkFOHfVLMTxjHOEKP+/CqMAcMEeSa3Hlq1cvgTYCrmfTrrNCRvPFJaV6h3jZS8PP0IRhaYbApxomKshYC+ezTQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(7416014)(23010399003)(366016)(11063799006)(6133799003)(22082099003)(18002099003)(921020)(261021135927099003)(56012099006)(10067099003)(261021123027099003)(261028144727099003)(261102130727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022115727099003)(261021121427099003)(261021130227099003)(261022113327099003)(261026130827099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fr24vQrvjx4CkmvGLzcJuYVgxX3N/NK3asV49ep+sD2+Vgr7+h60pewERb5r?=
 =?us-ascii?Q?yk40I9fyxCsh6K4yk6XXFZY7vtOK69qYRLYsoK6ACsgUkYerBxBYkpgdFzpp?=
 =?us-ascii?Q?6sZ8X4FXxtyDfmTfGu7aYPe7d+6rqW/4/SIogoRGJLAOqHUHQDFxETyXD6dH?=
 =?us-ascii?Q?wDYi5k7yevV/15wom+MpdToKpBS3ISNPwO5I7BkC7cWXokt35beILzcp7M93?=
 =?us-ascii?Q?fwSs/zfhiunSx3mQstXyEAow39vYEbRebOJyNhkzewNu7FRLopgl3nbK+7wZ?=
 =?us-ascii?Q?uIaS/wGTFzf+Ron4Q4dehn7TYL1xyztKe+1jsqetKx6d2IFHxapLZgXaNvT6?=
 =?us-ascii?Q?7SskT9KGbP5QlOqG4tlkxdkEJ7pw0qg/lDZVpXyDXzo/ZcC8xMT3V1VjXTCz?=
 =?us-ascii?Q?LQefZHX6laNW2x/ROOrj4x6Pv8HDB6OP9A78B7et1K9iZBml0e/hUUi0YkvP?=
 =?us-ascii?Q?tq94k2mlSnrjHy42Is/WI+2s4g2EAc7GoPhRo/uBArRXwJ21whx76lWgbaVt?=
 =?us-ascii?Q?qvsom3teI+yIDmGz2ZmJdo/i9hO7/YYhy4VkEr8XqDbQIskqhhDhTjegE6BR?=
 =?us-ascii?Q?5iq3RKBSZz5aKU4yssBaMJ7Hj2cMHeFirMjYO+k87v6jgVDpnQrMTznE6MH/?=
 =?us-ascii?Q?tlc/qiVVQDhfRS7vA4NsJpRcIlNwKo3CyRROH9sfdid6TIQDMTo6cmeaUonD?=
 =?us-ascii?Q?1QYe4FFhkyeQYeI82JSTQsgr9VRofJAhGVSQst0W72FysfFXB5kvUYVa6SKe?=
 =?us-ascii?Q?/mBvQmwtuo8d42OgLYt7xvQAgF+L/s/+0LI+lrUj4t4GXeX6us/bh5rn+OOM?=
 =?us-ascii?Q?+1m5dJ5qXfCC1EtTX3DeJDqiOXM+Ca+KV4Mebo0outa95bq73AoJK+z/88u+?=
 =?us-ascii?Q?NWxxSFQxr+mlIRPbzUG8MEEB+1AyOBTCQZ4cfgkMssK00u1QtCHIK6sccHEy?=
 =?us-ascii?Q?ffnYRErz7OZxcjHMQitj4W6fsG25BdGMn0jZ1sS1cFKpN28LtQ9CIsBo0AL8?=
 =?us-ascii?Q?TPoSUXSqmvPnyreE5I7beLGCg6GLn/fLnUxRH7uWTkfsWd9vsqnP7lbuzPfb?=
 =?us-ascii?Q?PkigRblc7+YiuFPoXQAuGLIONRQE6/hSlGL1sGcwqUSPD9crU65xXDAE+Ngu?=
 =?us-ascii?Q?+mDxiKOQD+ymS3IXTc6q2nIpuBvKL3Q7S32VONv2mRO0bNff63ChBGSNvmbG?=
 =?us-ascii?Q?sRdDui5xT68ZvCdLtFgtbKU0LghzNmUKyg1v8gzSYM6GplnHHorHAzjTQj6n?=
 =?us-ascii?Q?KhOR/yQ8FvF/mV4y/qTJ1+LI5aBrl7/Nrd2DDxJXp0/WG/0dpBtLmMPzJJWh?=
 =?us-ascii?Q?vm3kPszlcK8MPAbwqFLcZwKq6xxPipjMSbqpKb6M6qPwfZmCAWQAl5pYvsvQ?=
 =?us-ascii?Q?17qCU1r+Br2LxckH5h1sgb+4d6TJRZJ6pkWqWErzR7hLGGxtMaHAGwhu7gEY?=
 =?us-ascii?Q?KAQdwZc3BbwlLg5yVBvpn7/n3TSIaBliFzKTFsCVPYNSgzc+xeYkjX8030BS?=
 =?us-ascii?Q?QO2kfDJEeFG7kSLl2yIwhHwxkciHrR+9u81JkTPe5O1sS81AMK7ifkVVKuzf?=
 =?us-ascii?Q?cci/UzmbTmhiGIpiff7Fe+Vve7w7eAZ6DWqwb9fRPZ56OJrksOjC9j2HbniD?=
 =?us-ascii?Q?1guOXYfZGl/P9FZ2XrVDVyun9ytr4QvqCQwvwlcSBc+0sMDOAcTXGJvqYaQy?=
 =?us-ascii?Q?uMSPPzaVYaq+o1Lxl0O8vHM7iibUzk+8i8qpxIVJ1gwik/RWRqlKPekQSRXn?=
 =?us-ascii?Q?FQfPBpucbZv+KBm+MtCpivbhqV4Bucg1EU3uaoxKoxKFoqwf3Ayx?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97c4944d-e57d-4076-26af-08df54363fb2
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:46:48.5598
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YQZ7OOPT8xWW2pvPrgcTUU2gj8J5v5ET0cPmvV4Sz0JlUL9MzfRCk08J5MQIbXf6w+2eeUnaevvlEffOPtaY9wzt3mZhU/EQSR33MoE82Tl1EFiLz5zNb0FPjb7R5M09
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8895
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Some NTMP tables have their entry IDs allocated by software, and adding
a new entry to them follows the same logic: look up the table ops,
allocate the request buffer, fill the common request data and header,
then issue the add command over a CBDR. Adding such a table today means
duplicating this boilerplate.

Introduce ntmp_add_entry_by_id() to factor out this common logic, along
with ntmp_table_ops() to select the table ops by table ID. The update
actions are passed in so callers can request the needed element updates.

Convert the MAFT and ETT add paths to use the new helper. More tables
will reuse it later.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 185 +++++++++++---------
 include/linux/fsl/ntmp.h                    |   3 +-
 2 files changed, 100 insertions(+), 88 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index bec2e3c0a2d50..59f7830b72dc4 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -640,6 +640,76 @@ static const struct ntmp_tbl_ops *ntmp_get_bpt_ops(u8 version)
 	}
 }
 
+static const struct ntmp_tbl_ops *ntmp_table_ops(int tbl_id, u8 version)
+{
+	switch (tbl_id) {
+	case NTMP_MAFT_ID:
+		return ntmp_get_maft_ops(version);
+	case NTMP_IPFT_ID:
+		return ntmp_get_ipft_ops(version);
+	case NTMP_FDBT_ID:
+		return ntmp_get_fdbt_ops(version);
+	case NTMP_VFT_ID:
+		return ntmp_get_vft_ops(version);
+	case NTMP_ETT_ID:
+		return ntmp_get_ett_ops(version);
+	case NTMP_BPT_ID:
+		return ntmp_get_bpt_ops(version);
+	default:
+		return NULL;
+	}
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
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
+	union netc_cbd cbd;
+	void *buf;
+	int err;
+
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
+
+	ntmp_fill_crd_eid(buf, version, 0, ua, entry_id);
+	ops->pack(entry, buf, NTMP_AM_ENTRY_ID);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(ops->req_ua_len, 0),
+			      tbl_id, NTMP_CMD_ADD, NTMP_AM_ENTRY_ID);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err)
+		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
+			ntmp_table_name(tbl_id), entry_id, ERR_PTR(err));
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -714,41 +784,11 @@ static int ntmp_query_entry_by_id(struct netc_cbdr *cbdr, int tbl_id,
 	return 0;
 }
 
-int ntmp_maft_add_entry(struct ntmp_user *user, struct maft_entry_data *entry)
+int ntmp_maft_add_entry(struct ntmp_user *user,
+			const struct maft_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_MAFT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	int err;
-
-	ops = ntmp_get_maft_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->req_ua_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Set mac address filter table request data buffer */
-	ntmp_fill_crd_eid(buf, version, 0, 0, entry->entry_id);
-	ops->pack(entry, buf, 0);
-
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_MAFT_ID, NTMP_CMD_ADD, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_MAFT_ID), entry->entry_id,
-			ERR_PTR(err));
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_add_entry_by_id(user, NTMP_MAFT_ID, entry->entry_id,
+				    (const void *)entry, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_maft_add_entry);
 
@@ -1462,17 +1502,32 @@ int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid)
 EXPORT_SYMBOL_GPL(ntmp_vft_delete_entry);
 
 /**
- * ntmp_ett_set_entry - add a new entry to the egress treatment table or
- * update the configuration element data of the specified entry
+ * ntmp_ett_add_entry - add a new entry to the egress treatment table
  * @user: target ntmp_user struct
- * @cmd: command type, NTMP_CMD_ADD or NTMP_CMD_UPDATE
- * @entry: the entry data, entry->entry_id selects the entry and the
+ * @entry: the entry data, entry->entry_id is the entry ID and the
  * configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
-			      const struct ett_entry_data *entry)
+int ntmp_ett_add_entry(struct ntmp_user *user,
+		       const struct ett_entry_data *entry)
+{
+	return ntmp_add_entry_by_id(user, NTMP_ETT_ID, entry->entry_id,
+				    (const void *)entry, NTMP_GEN_UA_CFGEU);
+}
+EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
+
+/**
+ * ntmp_ett_update_entry - update the configuration element data of the
+ * specified entry
+ * @user: target ntmp_user struct
+ * @entry: the entry data, entry->entry_id selects the entry and the
+ * configuration element data provides the new values
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+int ntmp_ett_update_entry(struct ntmp_user *user,
+			  const struct ett_entry_data *entry)
 {
 	u8 version = user->tbl_ver[NTMP_ETT_ID];
 	const struct ntmp_tbl_ops *ops;
@@ -1482,9 +1537,6 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
 	void *buf;
 	int err;
 
-	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
-		return -EINVAL;
-
 	ops = ntmp_get_ett_ops(version);
 	if (!ops)
 		return -EOPNOTSUPP;
@@ -1501,59 +1553,18 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
 
 	/* Request header */
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_ETT_ID, cmd, NTMP_AM_ENTRY_ID);
+			      NTMP_ETT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
-}
-
-/**
- * ntmp_ett_add_entry - add a new entry to the egress treatment table
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->entry_id is the entry ID and the
- * configuration element data provides the values
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_ett_add_entry(struct ntmp_user *user,
-		       const struct ett_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_ett_set_entry(user, NTMP_CMD_ADD, entry);
-	if (err)
-		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
-			ERR_PTR(err));
-
-	return err;
-}
-EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
-
-/**
- * ntmp_ett_update_entry - update the configuration element data of the
- * specified entry
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->entry_id selects the entry and the
- * configuration element data provides the new values
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_ett_update_entry(struct ntmp_user *user,
-			  const struct ett_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_ett_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry 0x%x, err: %pe\n",
 			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
 			ERR_PTR(err));
 
+	ntmp_unlock_cbdr(cbdr);
+
 	return err;
 }
 EXPORT_SYMBOL_GPL(ntmp_ett_update_entry);
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 2d09210b2b345..0a8f8c9afb3e4 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -288,7 +288,8 @@ u32 ntmp_lookup_free_eid(unsigned long *bitmap, u32 size);
 void ntmp_clear_eid_bitmap(unsigned long *bitmap, u32 entry_id);
 
 /* NTMP APIs */
-int ntmp_maft_add_entry(struct ntmp_user *user, struct maft_entry_data *entry);
+int ntmp_maft_add_entry(struct ntmp_user *user,
+			const struct maft_entry_data *entry);
 int ntmp_maft_query_entry(struct ntmp_user *user,
 			  struct maft_entry_data *entry);
 int ntmp_maft_delete_entry(struct ntmp_user *user, u32 entry_id);
-- 
2.34.1


