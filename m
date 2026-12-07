Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AF1606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=E4dQms34
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZ1r5mC6z30V6;
	Mon, 07 Dec 2026 18:47:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::6" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796629632;
	cv=pass; b=N59wMhidwwXtoh8lf5JJe/5iGWod0FnQ0tuyn+mUTiuUcWtshoL+JArFXRrIP7W/Sz30NYOiOroJeK0BydFQMtVRLdOC+yuzhndoVEz1kirANsKw+6lpls0vcAlUbOjlkS1Bm5cADhITcLDZgD6vJTpsp2DAwOgRPs5KU8nIJReymxMg2muLFXGGo/6gxGJeWuVU+xfDAbHHppKlLpSnb/13fI18Py8YH5Rbgq3nB90D4gZHY9Qo59gn1chf86w39jKKUQaETP3eGTkEZ4i9wLqjjejMFM29/1RLNrJ5Z2bIqk9ygSzfgnLg6hcDcsv3kItW9LFzWADGpg5fRl/TRw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796629632; c=relaxed/relaxed;
	bh=oq2ozWJUQfCAzIM6j2yNyVEHyPeJ9oRR36BvQzxiNe8=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Dn7RB6MuauD5/i1y59xDtg9SrxZXREP3kQ7WKkysAJ0UqNqisu6sAaYvmMGckWLdjt2h7x/LcbGdHn9n3haYR8517TUZ92uUPSgP5ntMPYkjAP73AFjWEWafE8IrIcXrNXiwdEnzmhTQ4btRXagneJAycd4lcOh1Vb0YLDrtIrzD0CUP0f8NLZjvBIJRdRgmkEf0F34RrwRqxDXdFtwdUX3tnDteKyWJAvmVEZRFTDoRglmO7wB87RVnmOhKYTVXEW70YBJAo0aJdhQ+biKoc/GHGwIDsEmCvfnddmrMuIbhx9R8MJXVNz66S2dWtO82LfhRlqMQrRLMfhljP01FOQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=E4dQms34; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=E4dQms34;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZ1q64Lbz2yDc
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:47:11 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=em9Ya34vfgb7bJ4i9rfsD6ibMslknHeNGD200F6wGOQrCFZ5NgfqxDgOxTGn/1978b5Lv3oFm4s1drIean4JYOrbKR+GBC9i37C1vHu4VmF+Z4iZ/53RgRu4TzJJp0LvsK+iIxDXKIxarbU3VfX8cuCg6EwHJEpQt9qQUvX7aSJ95sIE1deaThR9gwTc26csfaq209mWEpwwxHWvBFoSlN2Qd+n4KPxiNMQqN0pJMP0XoXkwghbSO5UkS1UwIujfBOOv17T0jopXSkSYpqIXqDkielYCRCIUNrs5LJ8BABZ1U9PUnu3Oy8EAdecZ9aP0mXdKy7XTx6nP+lUYI4womw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oq2ozWJUQfCAzIM6j2yNyVEHyPeJ9oRR36BvQzxiNe8=;
 b=rzg48Fa+lbQ/F+yO0Yf9YWJoHNQ2E534vAcB2Q66wc3EgQuNji99DMcq5/IqTYeCGc1oiLa6rLyvgR9t6MCAmSCmSdqTLXbMaQoiXkHfg4Q7utHCS0tB/4iCoP49CEIvvPuBt8RBhFvpXwiezPA+UwblHr2n3keVAOD0jruA/hWwuEJ1HAQ4rl1Db829JUPsyBq6ZjV/+eSCS0kbqWXvuAtQMwc+wxPOYC2zLjrAQI+RAVlC21Cg+KP3FVhgNZ+h4hU98xpvgal+PylVdNSw+8I55m7ImnFeBEw+xi2ONHN/9g8KZE/INWvr7s7oGk6KucOGPChk3JsNDenP+qLlaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oq2ozWJUQfCAzIM6j2yNyVEHyPeJ9oRR36BvQzxiNe8=;
 b=E4dQms340uzIctUfgBDw26Pfy9YV24b5skupgJ9hj5uWhgr3a1oU7fv4BZ49qn6bMKr99iVsueYOEKzo+LAXElwQMeyV9xHqhEos6AvOzDWevOQmW4MaV0Qjh41uYeAWpx6fGm6oI3aVG8PA0KJq1oddmaMIrMx/GQ+M4uqQIsqYkm6lF8x/ykO31jwcYCD2iPFgh5qC9i74LFSGI+suk4K6M1gLbifSjsicfBxVk5O1ErJa5pa1B4Rg7srfT0yOfpKDHwgIqhX2/aE6ClsMrM5DGfKV3X09IH00ePmvn6JrUTbhBHwYTo2BvhtmJaj9zvksRb3ltSjf/6YmpxeoFg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DB9PR04MB11597.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 07:46:54 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:46:54 +0000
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
Subject: [PATCH v2 net-next 09/14] net: enetc: simplify callers of ntmp_query_entry_by_id()
Date: Mon,  7 Dec 2026 15:51:02 +0800
Message-Id: <20261207075107.1711731-10-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0043.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::19) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DB9PR04MB11597:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7ca53796-b5f8-4611-af53-1789d70308d4
request-id: c4a96f4f-bfc2-4796-5638-08df54364307
X-MS-Office365-Filtering-Correlation-Id: c4a96f4f-bfc2-4796-5638-08df54364307
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|7416014|1800799024|376014|11063799006|18002099003|22082099003|921020|260925021311599003|260925022911599003|260925021911599003|56012099006|10067099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261022075727099003|261021121427099003|261009223027099003|261102130727099003|261102123227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	WUrrRpkbY7LgqeJ7Y3USk91QuGePCDAth+k38qr+4mPevT5pRd3oU64IBCChoXzkWs9YrpOO/jfs2qy4VF2+bkZtb3nKiJu6ZJm6N7u9ChDbwXTOeivnNbiucOdrPRxB8QbYGOGoDzJsFITRRWb3s60HZZ6mpYVADy2+QmiMyTvITAR5Mo2zLY3qzEVkydqXzPRzkFTXIaPN4ekPuDI/Jg+jGmxt1uOKshq2xwIEuyaWdqi0zSNqAzcaAochf2JEz70ChGIGhBhJme24McyLOpKoZ2pxJW0NOPf7VUh4Xxsno03UDrx6VtYVa01JMavDR/mrS0IW73cX8zTgw+lv2wR6tPt/wHNUckKnpEV9XgOfO52tauR23xi0ixYAFbaTaweB0Ddf6JTIBPngzWjHH7sjYxRFzFqIFHJCXQNliGssPJlY6Y22HsJW8sbzMx0oc6+16eEkdQx9ryFWZYmfyvxmpgjwvhIsF5PQcrm5NhcVBIAmUYJuwaOcNZD/NYOGG2xmoH3bfE2SRgM3lgf+E1++cwdeFjBySoteug3lMIpiHNbauramho5O/RlSy2o9Gk+kxmX2B6xSkSSidqZiBX84rFq4v6ypvw+ldEFR8ZNt4dvwdGcQhqy+Iebxz67p6kCS6bVavm8/H4x6FUr9NOrYv6FgjwB4ZznJGqE+cXxxZnYEDZHH33KuAdifr5QxzHlsIycpWjlPQQWUoZgZnw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(7416014)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(921020)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102130727099003)(261102123227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iiFj+QAovom8xUJYj00yBvAcly7Sxhj/V9sVrzVqFSlpx11P2HfMzPJ0kuEN?=
 =?us-ascii?Q?2VdTyB8W7amI4lMPscwNT/n257nwn8j8fPthdcm3x9GIerv9/vWM+5jtDktu?=
 =?us-ascii?Q?+/WZ2m47OQqxqeCdkAerCBpSOPnafQsZ6/3aGnYTL5jWfS2M21Z+l6Wm6x3F?=
 =?us-ascii?Q?eTSiFkv/frI1C5fBkx62arwpAj9/XQdEOYiKvDtsZDsBeuAsWszfwjf7Zb8l?=
 =?us-ascii?Q?2YHq+LdcqrFoOsZJwfBZ+PUrZxHJS2ofaYn+ydS7ZMh0EFfuRL/2Z2kkpam1?=
 =?us-ascii?Q?G7oDOMBaTcCT7lWFyHs4QbTyghQ7Om+xF3smiJdcVUlwNcfgsKzBbXwIl1uF?=
 =?us-ascii?Q?QY5viM+J2Gq6JA6itB7Ncl33SsnCROsfxmmg0FUnx8DzIOtZ1Pub0Epw/wbi?=
 =?us-ascii?Q?TL0xVCn8lF7IbvgC9mjZPtzxa40Ad5JkSOWRFa4ibJPAW46UeCCV98X2gJ9+?=
 =?us-ascii?Q?cJrKaW9uVYDnRT43ghF5uVpPUvnp07kA3V9jIwhPE7ke77EK81Z8SFSPMEor?=
 =?us-ascii?Q?0tmqjPmwsYkDwjRTDIEbzv8izwzKSKzY3XL9ciyzABqemyW5laa3W/mpXOlr?=
 =?us-ascii?Q?5iaZCjq/voydIMbp6E8B6V0rAgOirPxOMBm17grR/PW0k7LElvHaxpJQyXiu?=
 =?us-ascii?Q?rv7hfwVQmbgxM0OxNodtX+DLQ5QynY+ytE1V29SZud/qgMKfsROEH9EZkAKM?=
 =?us-ascii?Q?1cRv9grLqkxbKJsuwTJzf2bmjP4KzGFM3IjLGZhZL12zp6TI5H0hwSSIOTb2?=
 =?us-ascii?Q?HIOvWOwWtD6ybYvd0MbkKGnRLg6dF0UnIz313RS9Jk/8cwBzFhXXEEtO7zrx?=
 =?us-ascii?Q?K4XPSQfcOLVKog4zMNRc3D0DWUC66T3KDTtjpZn39gi6jy8UAE0ozd5YAK9i?=
 =?us-ascii?Q?t4VXNWPMuM4Q59zovcOZAJ0U5wpZaNtrzEJLs04ngUOSb5W+csiKdB3Y6YJE?=
 =?us-ascii?Q?/LyCj5OBaulfm8J49/vYcfN+rHIM/kfzduM7Z5bwB+pCyWEGtCuVJl0HdAKT?=
 =?us-ascii?Q?i1S0B8YS+45wnkpbVW/v5SsySpnXBTFF6qafDJQUuhGAG791EuMY2uQBpjfD?=
 =?us-ascii?Q?XQitiT2yxtJiCbyMp9DVWmnpr13jPEOkh8fd+oJ+DbJhXKUg85/DBsskl2rB?=
 =?us-ascii?Q?pn9g4e7Ccr6MuyLvPWBAwPxdWMuNk0G9m7A4HlqNaVoEi+XZSw9rWR0kEJMq?=
 =?us-ascii?Q?PljbAe/5ts+k/qzJbxWqWIqX99JIRWOgGkpML7UJT1Wghbtbw1OPwzDzbeD+?=
 =?us-ascii?Q?KcprQCnsg+5HRxb+3hNqJtxA0WMJg7FfhGVHtGHSJ0sKaKwi7XiImNngwul6?=
 =?us-ascii?Q?WEFqNboCBGABt/26LUjbnCp2DYytLdDmoRtP09Eyd0ruir43nFRBAcczSrXo?=
 =?us-ascii?Q?xy4xnmshdHLpsdnEczr2T0bFrZtmTSL243ijfrfaNS/QS2h3JzhmWtfFxX9P?=
 =?us-ascii?Q?5mALW3SRzWAFCYu+6XMObY3HbjYQl/Fm+RJnfZ8uTVQAqHsNqk4khPyAxxW4?=
 =?us-ascii?Q?gj31wU2KdLnHv9h6LFMhUysqkNYWDRm/x9O0X85Q5+2WjUtgovdhXRixYQEa?=
 =?us-ascii?Q?CCNmv0UgMblw4P4rYxfObfGY8Kn1Oca9x4bYDxj2S2UDY3hlg2ZzdE1kvROs?=
 =?us-ascii?Q?mnISrxm8jtOYJOzzmW9Pu7Zza3Jv3MAkoaYVl0+INLp43JFLLfUti7Y5e4nD?=
 =?us-ascii?Q?rOkU2iGAPnnFRLOvslu8nWhc7KyIMUBP/4s83gWYj/ToA5ufRYeg3HtibeqJ?=
 =?us-ascii?Q?/tCDmSBcqSKK0gnobQUOBQGeQFHpUH467aRRG42LiG6jb66R9p30?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4a96f4f-bfc2-4796-5638-08df54364307
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:46:54.2302
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l5KxGD8bsfyZgZGVjzsiiZ5qfHTZD0Rvb7rSr++1kbxMR5oi4yACzp/7/8/VcWMFuroPNreQtTFtO+Oz9mQj42VGnf5zJhufdu5jKNJ9iRdsSXYqT7i8iVkTDLTA9gKn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB11597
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
index 59f7830b72dc4..493380c51e40f 100644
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


