Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B376606A68D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c31gmjyO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCDX6Zgsz3bwJ;
	Fri, 18 Dec 2026 14:04:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797563068;
	cv=pass; b=h/Xzk7wfVwy75uYjrBWllHvr0cS/lk+mdKJHtkfCzZFAhqh1tAocLhr1xm5ZkNRsW+YNWwG8IWQfNl6ixsKNtlDZ7RFY0SxojJT5BDl8Gak1tBnPevme825xJ1kvbocTRF5NHJr4hmUFyAGdQsLURA/7kuFucQV69P8ERYgl+OURXe+4KkadkPKbmXg2dL7MUabzHh2jKwmW3hRdnW0eJhKWykhMtokJ7OiSEgI6wXHsSECc+SLE7zkdKMX6Mj4PGseWXuDlUtUhVPQGB+iW1G+9SAVWi3FRwohnHN8RPoMUoQQut4ARpiZOzAxk/mI4I+LpvBTKERdAMkieGtl3ug==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797563068; c=relaxed/relaxed;
	bh=E4gkYzMMQC+S0US7DMqaRyEQ+5t5rMbCK8VamY8jIf8=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=QDh3yIA+uLU3DwPX5zYjdiEU2TAOqsgJTYUJfuuPme4QRRWrvx/6k0dyYydIzchdlM1ExEbxiSDJWQwP6V7wUn6b3hBBYPmqyhQ0Klb5jAU7I0fZFgcidgQTfnO1jjySuzwfkboBN1h3SBYhX4CPPIIp6d41m3EOLGW4iq/NufPicAnjdI9yMN7852qVJNOuYnthPxft4kBNeTNeaG8edHxHko/yctE/wgwcbdJFSd/qnh5I+x2eVmL1VWPRT8CBmQ+Z+kQkl6/vRhwF5M3qBed8WWwmsGBCl377ci1CJkrt156Q+C/xQAPLb6SHIGJlZujdoQvQFHL5+EnOYerbNw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c31gmjyO; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=c31gmjyO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCDW4pmzz3bvX
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:04:27 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GxEKdnjKkNKtgoHWxMTDNqM4GTdZ+HIdyqoiihpI/bC5HKoopqHLnS1L8rey7pUJS3CW3pa0tG1bwJby6WQAVbnLRETemgmBxnui5igfLS2ZTj4741Gce+dO5tT57VvpRzQI5BzNEgSRDtFEmHsgnYNaMp0hH+vCQqH9CInXPV40id73nQzm7tc0b2GWQZgpwln8kFd7/erQLtH+uFJceAZYHGqmsoZvjKeKNTQdMdi2balLLfzmR7nLEc3lDsD7bj0Vyhyy1yVAL+RykpM2X8WYDq4Tr7Vkt23ajmuP5Q8zxIyzuJNt5LI9RFQ9suzSvPbMLFw9SeTM2NFAG7fIiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E4gkYzMMQC+S0US7DMqaRyEQ+5t5rMbCK8VamY8jIf8=;
 b=vmtqcZNAWdxd5i9KMkTf8z2OPXmF3CQZQjmdlj3y0uj9PctNXg3lJ0FqHbpgrJTfKA5y/GygJgtIHnFCr2qYFFKe2TonUfAaLYqJ5EeeWF/aWWWIY4Zs5QHKsaCinNkP7+o6iN2tTGfpJzuzPFPsbZlvVPierL/G96JsSOmsdjjWd1m20+qYOdUCHue+5oIr0632CtCP/COKSutkexMlzOikawt4QdifNh3TWad4tWwTj4WoRvKYcTXVJPZrT8EG2mQcfeZhDIhQqxOZCh19xb4bCExMZeVvzyoS8vbrxWsrGJHTHykipKQ6ceNRO/CbBWjCcM/dvAqdU7Ih3mJiew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E4gkYzMMQC+S0US7DMqaRyEQ+5t5rMbCK8VamY8jIf8=;
 b=c31gmjyOIIWjj6XbsMhoLRrCtQn8Ik2ThIBtYHnJh4rXShpJhu78bj3RBVsQHYtneDiC/A/qHedIGS3Quidr3XCenNjRG9XCDwBjZpynjaQCnFmgKCZU9smaH70tJqXxlMJ4Kt8q6FHg+FXjV2IIxrhVfvF3OpDo0jq3u2fjoU1QIvF4bXfxYEHkeBJ68/3sS/1zrTZEGKeWtijgFO6Z2TcLl0RxwII3TFBl0KlR/8g4OupyQoM8SF0xMGveIunjuVsAAuS6FaR/TwAp5EDMnjMxl6/aY5Spb6eFfYwJ7FrC2foepfZwdSmA5x6r/YgnUxEF4W3Jc4Cdev9/cOOa5w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by PAXPR04MB8160.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:04:11 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:04:11 +0000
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
Subject: [PATCH v5 net-next 05/14] net: enetc: decouple VFT logical config from hardware wire format
Date: Fri, 18 Dec 2026 11:08:32 +0800
Message-Id: <20261218030841.2664848-6-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0144.apcprd02.prod.outlook.com
 (2603:1096:4:c9::24) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|PAXPR04MB8160:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8b74397e-ebc3-4493-8448-1f87981bb044
request-id: df467f7f-ee12-483d-e944-08df5cb39731
X-MS-Office365-Filtering-Correlation-Id: df467f7f-ee12-483d-e944-08df5cb39731
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|921020|10067099003|56012099006|261102130727099003|261028144727099003|261022075727099003|261102123227099003|261026121527099003|261022105027099003|261022113327099003|261026140227099003|261021123027099003|6133799003|261009223027099003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	uOMoLvN2ekEMNnKg2lJ6rB8x9Ujy5PwqJO1/wJbHljKvXz9H6miPcBh+rHTZ9UDG0rUEYd+MD8Lj0ZJYtlt+9OiwRePF/HD9CU6tQw4uoADzDODCQCPXC1qqQciFJDAfEqFc7mHYc4dUm1BGQ0N0F1IUzNZXbJwG205EbVRtM0CojvTfEUO3tQ/oRhe0m3UYYS7Zm9/F5AozT4PHURVCyyrOJdi5qmoxtuxO9p936V8nHfMZkUXGqvNAjpMX3ahxRW05ZGucLrAmz6+tQhdlu6yLp59ZhZ2mfFJKI4NmPcgfVmwSgd+OeqNvde+4keUUISqIvByyuI32ktuul16gY858q7cHbq+kbRd0LG9Whw7WYm1ry14bswoTahfyUhUvS/cloF5BOMyWr9YQP0wFc3wQdhodu0RYAlTmErRQIEqL0zF4NFgtIRa8qvsrAbUEuRsBzBBVux0xKVowpV1Z2Wcki1xgqjZC7Y8iNAXc5CNroukOsmaQ24QQLpq1Zc0hQaUDLvsAZ/qoExpVN+6UvEBQd5G37qBIS5FjNyht3HOnEzb0OwKW0W9FAIPdZJHMoYbjErHefVxtBPhYPU49dOmZdC1lf+zxxS0OljGvsjVtGWdc1Sggat7O/2+sSIWWXRj3CPBykIJ+tmB0kVYqb4YHtIoi0I0nLkdoVOTMm1FEnTgu14OsY6iAemV2o9G3JbcmEAevcP+Iv1z150G0+A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261102130727099003)(261028144727099003)(261022075727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261022113327099003)(261026140227099003)(261021123027099003)(6133799003)(261009223027099003)(11063799006)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vsAQ521pKEM5s+qiLXXE38yQQ8VpmSn43Njvmh22T/jZuj4emf4LHtQSxO15?=
 =?us-ascii?Q?I48EutYfwxiEa1n8mQgAXpQH/Sx21qVl5yBrQu4Juj/frEe/IuBP6zrXoiED?=
 =?us-ascii?Q?vbqZMSY/BhWw4AxPK5NKQxtzvI76ggUdqn962bFJulpXbpDV5wf3tPCCkxW2?=
 =?us-ascii?Q?GM5yBqOyAyXX+c4pMcZySlb8iOiB7LYL6Tzqcl23QLks2O7itLJyYU4C2P/a?=
 =?us-ascii?Q?s3lbft5h5EMgnCD9/DYdpZtrelZIAxtJnISZK0QtO68k8lgZigA9hz5D27iv?=
 =?us-ascii?Q?EhI8HGYfZWTpOntXSk/BDNavTbwkEexoZDBcJvtA4sAwXs4dqiHcpMkeskvw?=
 =?us-ascii?Q?4N7fhqNL3DPmew+joEtb4ye2sNBKZS800F8HLoeyujV7FLXMR4sCM8QAW8VV?=
 =?us-ascii?Q?38eRo2SdIbqv5iOXbJGbxzOFyzKNvzPNmv6Fpjt0vRQyc1L07BgvntctQzIT?=
 =?us-ascii?Q?fszcxt14aDeYWla5u/lUhXBMh/DQcNpxFhMWeNbelqncDz4imk8SxdclqEbx?=
 =?us-ascii?Q?vUGy4lepuYKOb3XCjolJombzl6VSLN1B/nXTEzsK4GPxcHJmM3OLJAQx1EKP?=
 =?us-ascii?Q?H2+pVmUpYGDGVfpurIwZBptvATorCbTe5xxkALmNDT/VGuq40YyjpnaIAcLP?=
 =?us-ascii?Q?ltIMHF8rBkkoIp1dpRZMu309o+QWWGTmOvQs5bKl7VHYUHOymUFOcxOQkk30?=
 =?us-ascii?Q?vBHLg2UYZvyfF/HGOELiLYcdkUk8nuAtu/XAT6cgknMDYc/wceFrZSnQObkw?=
 =?us-ascii?Q?chP1Qdq8ZtQIeeAAjCqtuDFUl0HHb/LRae3fJkOFu5cLXxnu7KwjsAepi8R3?=
 =?us-ascii?Q?yDVS4tIkUShfw8cog4HlvtxXBSDGWy8Xp7YcNQSll5cY1U5IQLFLOOk0QfjJ?=
 =?us-ascii?Q?3b740IgWfjwtj9rqKX+Q0PEy3GOdQiWyisWlV+nRYD5Oi19OArVodXI8pf5W?=
 =?us-ascii?Q?FjoTRumSau4G0BsXuqqPKiJIY6jI8V8G5vhRE0/Ku6dOjEPEp2ln4JFoTQi3?=
 =?us-ascii?Q?GHdUwQ2zClHKAga9PG1tZJXT+B5uNnJ2lRuYDbHviho+3RpeGO+yOIRaFpIw?=
 =?us-ascii?Q?pkyr/OiiAOj0CJkVJCzF5PFM5AziJznvjIQcHGxZDs5RX5oFZA3JgThvk7sr?=
 =?us-ascii?Q?Omu1JOBqCkzAKCDGXWYI6BdIAA347y8IHdWUVv+h1W1/DXutun0rHhGzTbvG?=
 =?us-ascii?Q?Zfz7OWM1f0cPSyzv/MmxCtxsLVAd5QbRZDKHlBaxHgn5ewgHpP32I86lVZBw?=
 =?us-ascii?Q?sfuwjBJ3pQNSH+HDs8d+JDnWcCWi4DRM2mFsSjNwdbNQIixq3tJ86mtM6Rdw?=
 =?us-ascii?Q?kPM75xtMY57/IG0fkWCnvDz66kzBaKDp2IKhhG5QQmZpEK28dRtc8wZk+ZI2?=
 =?us-ascii?Q?Gfr/B6RUBjnlNPB0q3rqVAbQkN7TIRgwDauMvuSpTvys2gzYlsecM6VLxjd4?=
 =?us-ascii?Q?FzgVKg8RoRoZOMR17T2rqtvZFrGT/ykpjPGGcgRMvbQB2R6jjdkMn7Q/0NAk?=
 =?us-ascii?Q?k8RA1OIINCczmuSBbWTcGNDrB04BJ4NWspt2Ls01CNYdL41bNCYK5PcSBwoZ?=
 =?us-ascii?Q?pxaX+TlVXTwq49EDUZ1L4Uy69qdz68ky480ZHyeylDRnRiYPt8nKxoAvd1GC?=
 =?us-ascii?Q?7eihzEoyWw1wMe9qK4BaaF864iHWE1KJzZTwaYKuP7L0o/P8a2D+A0EJFuP/?=
 =?us-ascii?Q?iurAXF3f/TKCrdUHnX/poh43T4B5FMBTOxtEK39gMNaMEGGpVRHvamAQkJ7d?=
 =?us-ascii?Q?jkMnPA09CGSeqS4wOFp4VpoPO9g0OP/g5Pn4i9vUx4MCGfuYuENy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df467f7f-ee12-483d-e944-08df5cb39731
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:04:11.7007
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fyXC2ffORVDJOxqGri0viA5/AX0WhaKFJd4vlFubC/ChauQxJoggzHa8DWcaEYZm/HZ5LfZuhkpj0pE+uRz6s1np4bF6EaRNNgibXb5rbXJ3FSqp78mIr+gSa0cOjV5U
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8160
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement VFT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
vft_cfge_data is the hardware CFGE structure, so callers must know the
wire format and open-code endianness conversions. This interface is
hard to extend: once a new version changes the buffer layout or size,
updating the callers becomes cumbersome.

Add a version-agnostic struct vft_entry_data that uses native CPU types
and also carries the VLAN ID, and move the wire structure into
ntmp_private.h to keep it internal to the NTMP layer. Add a struct
ntmp_tbl_ops instance holding the buffer size, pack() and unpack()
callbacks, and select it via ntmp_get_vft_ops(), following the MAFT,
IPFT and FDBT tables.

Reshape the VFT interface around the logical config. ntmp_vft_add_entry()
and ntmp_vft_update_entry() now take a struct vft_entry_data pointer
instead of a VLAN ID and a separate cfge pointer. Note that the command
in ntmp_vft_add_entry() has been changed to NTMP_CMD_AQ. This allows the
NETC switch driver to track the ID of each entry and access those entries
using the entry ID match method for future expansion. In addition, for
VFT update command, the response size in ntmp_vft_set_entry() is changed
to sizeof(struct vft_resp_query). This change is harmless, according to
the RM documentation, it is sufficient for the response buffer size to
be greater than or equal to the size of the actual response data.

A future version can then be added within the NTMP layer by providing
its wire structure, pack helper and ops instance. Callers may still need
small adjustments, but they no longer deal with the wire format or
endianness.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              |  83 +++++-------
 drivers/net/dsa/netc/netc_switch.h            |   3 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 120 ++++++++++++++----
 .../ethernet/freescale/enetc/ntmp_private.h   |  17 +++
 include/linux/fsl/ntmp.h                      |  25 ++--
 5 files changed, 161 insertions(+), 87 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index eaf8335f7d291..1931f1284754e 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -43,7 +43,7 @@ netc_lookup_vlan_entry(struct netc_switch *priv, u16 vid)
 	struct netc_vlan_entry *entry;
 
 	hlist_for_each_entry(entry, &priv->vlan_list, node)
-		if (entry->vid == vid)
+		if (entry->data.vid == vid)
 			return entry;
 
 	return NULL;
@@ -699,18 +699,17 @@ static u32 netc_available_port_bitmap(struct netc_switch *priv)
 
 static int netc_add_standalone_vlan_entry(struct netc_switch *priv)
 {
-	u32 bitmap_stg = VFT_STG_ID(0) | netc_available_port_bitmap(priv);
-	struct vft_cfge_data *cfge;
-	u16 cfg;
+	struct vft_entry_data *entry;
 	int err;
 
-	cfge = kzalloc_obj(*cfge);
-	if (!cfge)
+	entry = kzalloc_obj(*entry);
+	if (!entry)
 		return -ENOMEM;
 
-	cfge->bitmap_stg = cpu_to_le32(bitmap_stg);
-	cfge->et_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
-	cfge->fid = cpu_to_le16(NETC_STANDALONE_PVID);
+	entry->vid = NETC_STANDALONE_PVID;
+	entry->bitmap_stg = VFT_STG_ID(0) | netc_available_port_bitmap(priv);
+	entry->et_eid = NTMP_NULL_ENTRY_ID;
+	entry->fid = NETC_STANDALONE_PVID;
 
 	/* For standalone ports, MAC learning needs to be disabled, so frames
 	 * from other user ports will not be forwarded to the standalone ports,
@@ -720,16 +719,15 @@ static int netc_add_standalone_vlan_entry(struct netc_switch *priv)
 	 * MFO_NO_MATCH_DISCARD, so the frames will be discarded rather than
 	 * flooding to other ports.
 	 */
-	cfg = FIELD_PREP(VFT_MLO, MLO_DISABLE) |
-	      FIELD_PREP(VFT_MFO, MFO_NO_MATCH_DISCARD);
-	cfge->cfg = cpu_to_le16(cfg);
+	entry->cfg = FIELD_PREP(VFT_MLO, MLO_DISABLE) |
+		     FIELD_PREP(VFT_MFO, MFO_NO_MATCH_DISCARD);
 
-	err = ntmp_vft_add_entry(&priv->ntmp, NETC_STANDALONE_PVID, cfge);
+	err = ntmp_vft_add_entry(&priv->ntmp, entry);
 	if (err)
 		dev_err(priv->dev,
 			"Failed to add standalone VLAN entry\n");
 
-	kfree(cfge);
+	kfree(entry);
 
 	return err;
 }
@@ -1385,7 +1383,7 @@ static int netc_add_vlan_egress_rule(struct netc_switch *priv,
 	if (err)
 		goto clear_ett_gid;
 
-	entry->cfge.et_eid = cpu_to_le32(ett_eid);
+	entry->data.et_eid = ett_eid;
 	entry->ect_gid = ect_gid;
 
 	return 0;
@@ -1407,7 +1405,7 @@ static void netc_delete_vlan_egress_rule(struct netc_switch *priv,
 	struct ntmp_user *ntmp = &priv->ntmp;
 	u32 ett_eid, ett_gid;
 
-	ett_eid = le32_to_cpu(entry->cfge.et_eid);
+	ett_eid = entry->data.et_eid;
 	if (ett_eid == NTMP_NULL_ENTRY_ID)
 		return;
 
@@ -1427,8 +1425,8 @@ static int netc_port_update_vlan_egress_rule(struct netc_port *np,
 {
 	bool untagged = !!(entry->untagged_port_bitmap & BIT(np->dp->index));
 	u32 num_ports = netc_num_available_ports(np->switch_priv);
-	u32 ett_eid = le32_to_cpu(entry->cfge.et_eid);
 	struct netc_switch *priv = np->switch_priv;
+	u32 ett_eid = entry->data.et_eid;
 	u32 ect_eid = NTMP_NULL_ENTRY_ID;
 	int err;
 
@@ -1447,7 +1445,7 @@ static int netc_port_update_vlan_egress_rule(struct netc_port *np,
 	if (err) {
 		dev_err(priv->dev,
 			"Failed to update VLAN %u egress rule on port %d\n",
-			entry->vid, np->dp->index);
+			entry->data.vid, np->dp->index);
 		return err;
 	}
 
@@ -1462,20 +1460,15 @@ static int netc_port_add_vlan_entry(struct netc_port *np, u16 vid,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_vlan_entry *entry;
-	struct vft_cfge_data *cfge;
 	u32 index = np->dp->index;
-	u32 bitmap_stg;
 	int err;
-	u16 cfg;
 
 	entry = kzalloc_obj(*entry);
 	if (!entry)
 		return -ENOMEM;
 
-	entry->vid = vid;
 	entry->ect_gid = NTMP_NULL_ENTRY_ID;
-
-	bitmap_stg = BIT(index) | VFT_STG_ID(0);
+	entry->data.bitmap_stg = BIT(index) | VFT_STG_ID(0);
 	/* If the VID is a VLAN-unaware PVID, the CPU port needs to be
 	 * a member of this VLAN.
 	 */
@@ -1483,18 +1476,15 @@ static int netc_port_add_vlan_entry(struct netc_port *np, u16 vid,
 	    vid >= NETC_VLAN_UNAWARE_PVID(priv->ds->max_num_bridges)) {
 		struct dsa_port *cpu_dp = np->dp->cpu_dp;
 
-		bitmap_stg |= BIT(cpu_dp->index);
+		entry->data.bitmap_stg |= BIT(cpu_dp->index);
 	}
 
-	cfg = FIELD_PREP(VFT_MLO, MLO_HW) |
-	      FIELD_PREP(VFT_MFO, MFO_NO_MATCH_FLOOD);
-
-	cfge = &entry->cfge;
-	cfge->et_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
-	cfge->bitmap_stg = cpu_to_le32(bitmap_stg);
-	cfge->fid = cpu_to_le16(vid);
-	cfge->cfg = cpu_to_le16(cfg);
-	cfge->eta_port_bitmap = cpu_to_le32(priv->port_bitmap);
+	entry->data.vid = vid;
+	entry->data.et_eid = NTMP_NULL_ENTRY_ID;
+	entry->data.fid = vid;
+	entry->data.cfg = FIELD_PREP(VFT_MLO, MLO_HW) |
+			  FIELD_PREP(VFT_MFO, MFO_NO_MATCH_FLOOD);
+	entry->data.eta_port_bitmap = priv->port_bitmap;
 
 	if (untagged)
 		entry->untagged_port_bitmap = BIT(index);
@@ -1503,7 +1493,7 @@ static int netc_port_add_vlan_entry(struct netc_port *np, u16 vid,
 	if (err)
 		goto free_vlan_entry;
 
-	err = ntmp_vft_add_entry(&priv->ntmp, vid, cfge);
+	err = ntmp_vft_add_entry(&priv->ntmp, &entry->data);
 	if (err) {
 		dev_err(priv->dev,
 			"Failed to add VLAN %u entry on port %d\n",
@@ -1528,9 +1518,10 @@ static bool netc_port_vlan_egress_rule_changed(struct netc_switch *priv,
 					       int port, bool untagged)
 {
 	bool old_untagged = !!(entry->untagged_port_bitmap & BIT(port));
+	u16 vid = entry->data.vid;
 
 	/* VLAN-unaware VIDs have no egress rules, so return 'false' */
-	if (entry->vid >= NETC_VLAN_UNAWARE_PVID(priv->ds->max_num_bridges))
+	if (vid >= NETC_VLAN_UNAWARE_PVID(priv->ds->max_num_bridges))
 		return false;
 
 	return old_untagged != untagged;
@@ -1541,7 +1532,6 @@ static int netc_port_set_vlan_entry(struct netc_port *np, u16 vid,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_vlan_entry *entry;
-	struct vft_cfge_data *cfge;
 	int port = np->dp->index;
 	bool changed;
 	int err = 0;
@@ -1566,12 +1556,11 @@ static int netc_port_set_vlan_entry(struct netc_port *np, u16 vid,
 		}
 	}
 
-	cfge = &entry->cfge;
-	if (cfge->bitmap_stg & cpu_to_le32(BIT(port)))
+	if (entry->data.bitmap_stg & BIT(port))
 		goto unlock_vft;
 
-	cfge->bitmap_stg |= cpu_to_le32(BIT(port));
-	err = ntmp_vft_update_entry(&priv->ntmp, vid, cfge);
+	entry->data.bitmap_stg |= BIT(port);
+	err = ntmp_vft_update_entry(&priv->ntmp, &entry->data);
 	if (err) {
 		dev_err(priv->dev,
 			"Failed to update VLAN %u entry on port %d\n",
@@ -1585,7 +1574,7 @@ static int netc_port_set_vlan_entry(struct netc_port *np, u16 vid,
 	return 0;
 
 restore_bitmap_stg:
-	cfge->bitmap_stg &= cpu_to_le32(~BIT(port));
+	entry->data.bitmap_stg &= ~BIT(port);
 	if (changed) {
 		entry->untagged_port_bitmap ^= BIT(port);
 		/* Recover the corresponding ETT entry. It doesn't matter
@@ -1606,7 +1595,6 @@ static int netc_port_del_vlan_entry(struct netc_port *np, u16 vid)
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_vlan_entry *entry;
-	struct vft_cfge_data *cfge;
 	int port = np->dp->index;
 	u32 vlan_port_bitmap;
 	int err = 0;
@@ -1617,9 +1605,8 @@ static int netc_port_del_vlan_entry(struct netc_port *np, u16 vid)
 	if (!entry)
 		goto unlock_vft;
 
-	cfge = &entry->cfge;
 	vlan_port_bitmap = FIELD_GET(VFT_PORT_MEMBERSHIP,
-				     le32_to_cpu(cfge->bitmap_stg));
+				     entry->data.bitmap_stg);
 	/* If the VID is a VLAN-unaware PVID, we need to clear the CPU
 	 * port bit of vlan_port_bitmap, so that the VLAN entry can be
 	 * deleted if no user ports use this VLAN.
@@ -1646,10 +1633,10 @@ static int netc_port_del_vlan_entry(struct netc_port *np, u16 vid)
 	if (!(vlan_port_bitmap & BIT(port)))
 		goto unlock_vft;
 
-	cfge->bitmap_stg &= cpu_to_le32(~BIT(port));
-	err = ntmp_vft_update_entry(&priv->ntmp, vid, cfge);
+	entry->data.bitmap_stg &= ~BIT(port);
+	err = ntmp_vft_update_entry(&priv->ntmp, &entry->data);
 	if (err) {
-		cfge->bitmap_stg |= cpu_to_le32(BIT(port));
+		entry->data.bitmap_stg |= BIT(port);
 		goto unlock_vft;
 	}
 
diff --git a/drivers/net/dsa/netc/netc_switch.h b/drivers/net/dsa/netc/netc_switch.h
index 3c8dd539ed830..c61d3e3a366a0 100644
--- a/drivers/net/dsa/netc/netc_switch.h
+++ b/drivers/net/dsa/netc/netc_switch.h
@@ -141,10 +141,9 @@ struct netc_fdb_entry {
 };
 
 struct netc_vlan_entry {
-	u16 vid;
 	u32 ect_gid;
 	u32 untagged_port_bitmap;
-	struct vft_cfge_data cfge;
+	struct vft_entry_data data;
 	struct hlist_node node;
 };
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index dd5d72dcf10f2..69998b744035a 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -524,6 +524,62 @@ static const struct ntmp_tbl_ops *ntmp_get_fdbt_ops(u8 version)
 	}
 }
 
+static void ntmp_vft_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct vft_entry_data *e = entry;
+	struct vft_req_ua *req = buf;
+	struct vft_cfge_data *cfge;
+
+	/* Currently, there is no need to support NTMP_AM_ENTRY_ID */
+	if (access_method == NTMP_AM_EXACT_KEY)
+		req->ak.exact.vid = cpu_to_le16(e->vid);
+
+	cfge = &req->cfge;
+	cfge->bitmap_stg = cpu_to_le32(e->bitmap_stg);
+	cfge->fid = cpu_to_le16(e->fid);
+	cfge->cfg = cpu_to_le16(e->cfg);
+	cfge->eta_port_bitmap = cpu_to_le32(e->eta_port_bitmap);
+	cfge->et_eid = cpu_to_le32(e->et_eid);
+}
+
+static void ntmp_vft_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const struct vft_resp_query *resp = buf;
+	const struct vft_cfge_data *cfge;
+	struct vft_entry_data *e = entry;
+
+	e->entry_id = le32_to_cpu(resp->entry_id);
+	if (only_eid)
+		return;
+
+	e->status = le32_to_cpu(resp->status);
+	e->vid = le16_to_cpu(resp->vid);
+
+	cfge = &resp->cfge;
+	e->bitmap_stg = le32_to_cpu(cfge->bitmap_stg);
+	e->fid = le16_to_cpu(cfge->fid);
+	e->cfg = le16_to_cpu(cfge->cfg);
+	e->eta_port_bitmap = le32_to_cpu(cfge->eta_port_bitmap);
+	e->et_eid = le32_to_cpu(cfge->et_eid);
+}
+
+static const struct ntmp_tbl_ops vft_ops_v0 = {
+	.req_ua_len = sizeof(struct vft_req_ua),
+	.resp_query_len = sizeof(struct vft_resp_query),
+	.pack = ntmp_vft_pack_v0,
+	.unpack = ntmp_vft_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_vft_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &vft_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -1200,43 +1256,51 @@ EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_port_dynamic_entries);
  * ntmp_vft_set_entry - add an entry into the VLAN filter table or update
  * the configuration element data of the specified VLAN filter entry
  * @user: target ntmp_user struct
- * @vid: VLAN ID
- * @cmd: command type, NTMP_CMD_ADD or NTMP_CMD_UPDATE
- * @cfge: configuration element data
+ * @cmd: command type, NTMP_CMD_AQ or NTMP_CMD_UPDATE
+ * @entry: the entry data, entry->vid selects the VLAN filter entry and
+ * the configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_vft_set_entry(struct ntmp_user *user, u16 vid, int cmd,
-			      const struct vft_cfge_data *cfge)
+static int ntmp_vft_set_entry(struct ntmp_user *user, int cmd,
+			      struct vft_entry_data *entry)
 {
+	u8 version = user->tbl_ver[NTMP_VFT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
-	struct vft_req_ua *req;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	u32 len;
 	int err;
 
-	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
-		return -EINVAL;
+	ops = ntmp_get_vft_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_VFT_ID],
-		      0, NTMP_GEN_UA_CFGEU);
-	req->ak.exact.vid = cpu_to_le16(vid);
-	req->cfge = *cfge;
+	ntmp_fill_crd(buf, version, 0, NTMP_GEN_UA_CFGEU);
+	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
 
 	/* Request header */
-	len = NTMP_LEN(swcbd.size, NTMP_STATUS_RESP_LEN);
+	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_VFT_ID,
 			      cmd, NTMP_AM_EXACT_KEY);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err)
+		goto unlock_cbdr;
+
+	if (cmd == NTMP_CMD_AQ)
+		ops->unpack(buf, (void *)entry, true);
+
+unlock_cbdr:
 	ntmp_unlock_cbdr(cbdr);
 
 	return err;
@@ -1245,21 +1309,22 @@ static int ntmp_vft_set_entry(struct ntmp_user *user, u16 vid, int cmd,
 /**
  * ntmp_vft_add_entry - add an entry into the VLAN filter table
  * @user: target ntmp_user struct
- * @vid: VLAN ID
- * @cfge: configuration element data
+ * @entry: entry data, the vid and the configuration element data are inputs.
+ * On success, entry_id is set to the hardware-assigned entry ID.
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_vft_add_entry(struct ntmp_user *user, u16 vid,
-		       const struct vft_cfge_data *cfge)
+int ntmp_vft_add_entry(struct ntmp_user *user,
+		       struct vft_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_vft_set_entry(user, vid, NTMP_CMD_ADD, cfge);
+	err = ntmp_vft_set_entry(user, NTMP_CMD_AQ, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to add %s entry, vid: %u, err: %pe\n",
-			ntmp_table_name(NTMP_VFT_ID), vid, ERR_PTR(err));
+			ntmp_table_name(NTMP_VFT_ID), entry->vid,
+			ERR_PTR(err));
 
 	return err;
 }
@@ -1269,21 +1334,22 @@ EXPORT_SYMBOL_GPL(ntmp_vft_add_entry);
  * ntmp_vft_update_entry - update the configuration element data of the
  * specified VLAN filter entry
  * @user: target ntmp_user struct
- * @vid: VLAN ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->vid selects the VLAN filter entry and
+ * the configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_vft_update_entry(struct ntmp_user *user, u16 vid,
-			  const struct vft_cfge_data *cfge)
+int ntmp_vft_update_entry(struct ntmp_user *user,
+			  struct vft_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_vft_set_entry(user, vid, NTMP_CMD_UPDATE, cfge);
+	err = ntmp_vft_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry, vid: %u, err: %pe\n",
-			ntmp_table_name(NTMP_VFT_ID), vid, ERR_PTR(err));
+			ntmp_table_name(NTMP_VFT_ID), entry->vid,
+			ERR_PTR(err));
 
 	return err;
 }
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index f75129af40606..d75cde81f81cf 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -291,6 +291,15 @@ struct fdbt_resp_query {
 	u8 resv[3];
 };
 
+/* VLAN Filter Table Configuration Element Data */
+struct vft_cfge_data {
+	__le32 bitmap_stg;
+	__le16 fid;
+	__le16 cfg;
+	__le32 eta_port_bitmap;
+	__le32 et_eid;
+};
+
 /* Access Key Format of VLAN Filter Table */
 struct vft_ak_exact {
 	__le16 vid; /* bit0~11: VLAN ID, other bits are reserved */
@@ -316,6 +325,14 @@ struct vft_req_qd {
 	union vft_access_key ak;
 };
 
+struct vft_resp_query {
+	__le32 status;
+	__le32 entry_id;
+	__le16 vid; /* KEYE_DATA */
+	__le16 resv;
+	struct vft_cfge_data cfge;
+};
+
 /* Egress Treatment Table Request Data Buffer Format of Update and Add
  * actions
  */
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index e928a8e575584..2f00c3b3d7a78 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -198,14 +198,19 @@ struct fdbt_entry_data {
 #define FDBT_ACT_FLAG		BIT(7)
 };
 
-struct vft_cfge_data {
-	__le32 bitmap_stg;
+struct vft_entry_data {
+	u16 vid;
+	u32 status; /* resume entry ID */
+	u32 entry_id; /* hardware assigns entry ID */
+
+	/* CFGE_DATA */
+	u32 bitmap_stg;
 #define VFT_PORT_MEMBERSHIP	GENMASK(23, 0)
 #define VFT_STG_ID_MASK		GENMASK(27, 24)
 #define VFT_STG_ID(g)		FIELD_PREP(VFT_STG_ID_MASK, (g))
-	__le16 fid;
+	u16 fid;
 #define VFT_FID			GENMASK(11, 0)
-	__le16 cfg;
+	u16 cfg;
 #define VFT_MLO			GENMASK(2, 0)
 #define VFT_MFO			GENMASK(4, 3)
 #define VFT_IPMFE		BIT(6)
@@ -214,9 +219,9 @@ struct vft_cfge_data {
 #define VFT_SFDA		BIT(10)
 #define VFT_OSFDA		BIT(11)
 #define VFT_FDBAFSS		BIT(12)
-	__le32 eta_port_bitmap;
+	u32 eta_port_bitmap;
 #define VFT_ETA_PORT_BITMAP	GENMASK(23, 0)
-	__le32 et_eid;
+	u32 et_eid;
 };
 
 struct ett_cfge_data {
@@ -302,10 +307,10 @@ int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
 int ntmp_fdbt_update_activity_element(struct ntmp_user *user);
 int ntmp_fdbt_delete_ageing_entries(struct ntmp_user *user, u8 act_cnt);
 int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port);
-int ntmp_vft_add_entry(struct ntmp_user *user, u16 vid,
-		       const struct vft_cfge_data *cfge);
-int ntmp_vft_update_entry(struct ntmp_user *user, u16 vid,
-			  const struct vft_cfge_data *cfge);
+int ntmp_vft_add_entry(struct ntmp_user *user,
+		       struct vft_entry_data *entry);
+int ntmp_vft_update_entry(struct ntmp_user *user,
+			  struct vft_entry_data *entry);
 int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid);
 int ntmp_ett_add_entry(struct ntmp_user *user, u32 entry_id,
 		       const struct ett_cfge_data *cfge);
-- 
2.34.1


