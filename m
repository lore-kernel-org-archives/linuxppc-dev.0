Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A9D606A690
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cAAp5I0C
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZ1J526gz2yqx;
	Mon, 07 Dec 2026 18:46:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796629604;
	cv=pass; b=BAyMMW/EpvczNFzz7QR+L1olwnC2jIe8XhQbw1zH9GjM5Rq3TLZN7v2z5BiV/kAsSAIivnufvE+/CaSNRmTVw5gmjtPBPfGpovqM3y+QEAgIrtjcAZ5bym9M9lY+rTCD5mbh+VIsFclEGd50PF/sWlPu5pZWeSMUy8Flat+OpNhNv7OYp1RX194RTAUSGjlDLOW9/oXZ6GfrmrMR4o9/B/bCY9M8wBK9wlulUFUwrun6rJipIvYBxPkFvMUBbeGJZqMj7DnEbSS82bcW1a0+t7oKTNnf9+ErudEJOgpOErq97rVWfAeL9kGdx13Q7VA/OwdAd6cN9XvJR0ZdohQqPQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796629604; c=relaxed/relaxed;
	bh=2stJUxYS95lqB7RvA00Oh/CHOhFOUepaeJPU+50UHPg=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=N0+PnLrsbUpy/yTv9dRlnEjToxoNwTfK7yynMz4eNFFU98ror9br34YgCwy6K1O0JYHStBVoyW5C375w5ykgPAOQ1syAocighca/lfAbjNbYdksAlTKSjEUrdW4nXpqXQd1qAZ/Buig6iZicsxiAR1aM6tNzZIwx6KYVB1S5he79weH49jEpuzK4AgaC8p/iqo0LqBOOCykbqOrhq01japMCrRxlaMNRDuWjgHrPcW8DXgsgSWPapdKG39YMaETi/wqdOVUGZuNtkSOCUwHuo9kwictSUeB4/fvVTF9fiJE1Umm7+xXat0eJgjt2OUIwscc1RJYGXtMyMYR4h3TOAQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cAAp5I0C; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cAAp5I0C;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZ1H1M3Cz2yQl
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:46:43 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s7xFR1f9o1A3EU1tW15PrQAPBoLq8gqIimdvZCXheXLbOZEDGhJaawB6UTCPx1nTuzRIH8PvotRATZR1azVkpZm2pc+c93eMclB0mVrm9Li1r4/owrf3NkWiWQfsqrpFzUps44fhvwmeeTFYEWYHluAYC6f/hfrHp4oymR9QpyKtJEXnomxtn7DbMoTD1tSt7l84rrlCvd9gaP6vbmKmQMY4hk0sCT+9iDEQSjahsEtfDLePs3KH1DegytLUaDHlKu/zda9S6cDVnP5B5e6LIRu6ZIDTrj+2uzYbL2dqJv/nMvRJrcHlFZPMLhwuvHrUmHfzt2UKLu0qmJ6aqFAqUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2stJUxYS95lqB7RvA00Oh/CHOhFOUepaeJPU+50UHPg=;
 b=tBduG8QJnK5svPQk+pSNy9hsdSsHBlp5hblm0Xdv8BZx5EVJrQwfYDc0t+guDfPcmDNTocTMsh1XmR+xTgja1rpjrtdY6GxRdrenIPsVDLn6rhBSfsjHMhpc40rUVN9qaGTLnmW8sN5FxYZg8QxSfqV54Sa+HsO1LGW5VhTXvpLoMguL1tcMNxNtyyLDrElHnIUN50VOhuApFfXOoqoaV15FCc4LEUtcACndB9uovDULybJmGkZwD1eKQ+bh5tsFx4tJglXzez+MCfbcAezcgzGwgRZvcwFRvy08nB8mKXKcKAUWtt6rwOTR3oHo00I8a+dFZjHSk0SwCK4jOmczFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2stJUxYS95lqB7RvA00Oh/CHOhFOUepaeJPU+50UHPg=;
 b=cAAp5I0CCK/3jH2HXUychlNvVJNUT13Wi0PbLaOS/MvqR66qayj8Ak+v4iW478Rupcx/w17q4bdICeZXtIviBitDDwgLKqvl+8+kgsFvey4vRZ/shhPPcUL2RKFjfKH81HQgDXQVBtrVKHkJLrdE9aQQ/kg7iykAKwmPJIxyll/vBJbybmTInzC08QPurF+BEHT6syN5rnbdapbDvKoN7jdiHgcqwBtRb8mt8uX7npjcmj+VmXo47GzF6CxhIGRR6KHFg5t/M7PxIJXK6Uz1lQa3mbQBJj/7gfHUrA8xJAHeEbp7U9rSnJ2697JrqwjRoQcSoQUoQRHl7/XU9d/9Gg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AS1PR04MB9335.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 07:46:26 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:46:26 +0000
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
Subject: [PATCH v2 net-next 04/14] net: enetc: decouple FDBT logical config from hardware wire format
Date: Mon,  7 Dec 2026 15:50:57 +0800
Message-Id: <20261207075107.1711731-5-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0017.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::10) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AS1PR04MB9335:EE_
X-MS-PublicTrafficType: Email
client-request-id: 06404981-dd7e-44d9-a912-ef5bfc9bb9a8
request-id: 4aad7882-3a85-433f-8404-08df543632a3
X-MS-Office365-Filtering-Correlation-Id: 4aad7882-3a85-433f-8404-08df543632a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|7416014|23010399003|19092799006|921020|10067099003|56012099006|261022075727099003|261022115727099003|261021133027099003|261022105027099003|261021135927099003|261021123027099003|261021121427099003|261022113327099003|261021130227099003|261009223027099003|261102130727099003|261102123227099003|261026140227099003|261026135527099003|261026121527099003|261026130827099003|261028144727099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	D1rt8QmrbuDtpIvoWZI0OXWTKHMfofFmugls0WiO+9quIE6JPDDFPs8T6v1Cq5kNHjlY0UJeZ72uK6erKkCQlVe85RDtC5nB7WwxUr7BRu+dipMAgkqL3AWb8SBO9AEsj8dbJS4819gVW6OnBBN5+Cha3WXN1QUjdFiY1cBWnYgfdygIJAmmbvEUsOQlpBZBrSXRo5V3FvunzQrxe5bVGoI1o7Stc4e+TZbmWqAsnXFycNK8cimBiZAkpX6V8uCbCWK0kA40AKDj1AYP8Y4AoTyiVrgv8k5uaBE0ls3F9U+Fu5QFtn+UGl0fOvsd6Zl345ZQCWArCoPvbWIycsLl7HqHoD4XegCqmOIahK1zq6AIPupr/LyS2uSbq2VRxO/XTWScSkl5oJ7RW4GPzAmNS2+UrNAOZIgKQNIVS7uJmH4E2KENQbpyHW7AiECg5i+ahjYzqdXRZD1Wl5ZD96aZeB9ZqNKF2ob2w7CkhR5i5fGlBnKU2c56oQsKR/1QsqynQplnm99WWhgeMdAZyGjABibjIa3GcXiovZsC7w8tGuJccYu2ka42jbW7VwmFyb2RxjWrNJMgRoDlwuqMuB2FVVS0PHGleRgZLvqDELpdA0F6w4i+YiONH9j4ilMw5dzeaUSfJuCCBxX9bRVS0I2gS9aWyS5YfbQMLxkkL+HJinGtrCbraij18lqashxBPpaW/MVA9qTO8dXVnXWkF+uJqA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(7416014)(23010399003)(19092799006)(921020)(10067099003)(56012099006)(261022075727099003)(261022115727099003)(261021133027099003)(261022105027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022113327099003)(261021130227099003)(261009223027099003)(261102130727099003)(261102123227099003)(261026140227099003)(261026135527099003)(261026121527099003)(261026130827099003)(261028144727099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?x4qRv9IzYNSs11EoHCe1nXkd5wAy9kCP07uJcAjzV03FMjabycsFSxmNs+bH?=
 =?us-ascii?Q?5G/gK7is7ZHcmPe0ZjgCkLo9nkoSNoh58D7c/YG5KUKVwmvzp8edACygtlI1?=
 =?us-ascii?Q?g4KFSpVp2sG7X2Nk7ySqAZluGUVKyT0qfGILZCNauHA6OdVOaCUjwVyOLxoH?=
 =?us-ascii?Q?Kjii46yqj5nx+ztucPHV/azX/TWjriH31tlu4pxBZFT5OKheQiJnpw13KydW?=
 =?us-ascii?Q?k7C0Dn6VDuqXq4+x+iTGOorHGwpqsUalD+IsZaRRcz2A11Groz7su4YMSyWu?=
 =?us-ascii?Q?8Rsmi/T35cr0MeOYa8bYM6Hp/6QPZnikL5sby6TECb5/t6v0sN6wUq4dk1xx?=
 =?us-ascii?Q?jw5FuNn08G3U41VGjDVfAosykcsC084laLyRHn2pRxL36CkXg6uHJ5mleswZ?=
 =?us-ascii?Q?t+DmhgNc3phDVHrh0nddUg8F40XLnS5H5+ZCAKMUVpeGF5r63BSpdQLIs8/s?=
 =?us-ascii?Q?Z2ax6zsrTnDUmsZHIHGZmKXjEN0N+7QXR5TaZ9dMfoMvMF54GYY9ElT7nnVL?=
 =?us-ascii?Q?HWwvWhvOLN734OB8BfSvk4W7F/Voil0E6tG7UlAY/Hfxd06m9PUQ0cKMql5+?=
 =?us-ascii?Q?f57iCs3wd8H4I2NxcO83i+zZCPndYQYJbwYgZ/dcbWnU7N/c8nWdQd4i1aOq?=
 =?us-ascii?Q?dym9KQDowDjH1wBnUkWWBsa/ZS7KdsOzTHAxAJVxV/8HHVkxx1OVN/8iVT54?=
 =?us-ascii?Q?MNK3Ft6ssF18oWvjkYAZCX1iAXSfqlA+lPCuWD9HXE06FQ7BmcQ+Gh1oY9OR?=
 =?us-ascii?Q?mxFnjfnZyfTEXGsxyt+3rhIqyczI67nIV7C63WM0PsZlgWX+JhbalDkd+qaR?=
 =?us-ascii?Q?hwkw3t/HZxWETR8gAxm75TTGWv4LIIRR00szq6FcLneVsMS+zAOnU7z+8Syr?=
 =?us-ascii?Q?mNHU7acldsN8Z649itaMiApkpcJrNhyHelwq48o+lEwJwevVyneX1ibxYdEB?=
 =?us-ascii?Q?jshgku87imwo5OD5zuL9dV4CiZKIq0EzJfFGSglKoA7ExGag2nXNVyKbQisk?=
 =?us-ascii?Q?sOT5UQAiL1zdmP6eIUdSvyO+zRIjUF2wfO6qx7hDtG4DSTcuQQR79sZBbGIE?=
 =?us-ascii?Q?NHhlEwZhlA5sH3pi5xNHib+H2GpxLfQhstp11rBjG5ZCQHn8oe4c4uE/q8bi?=
 =?us-ascii?Q?YM11Bm+rM9jbtNNoN9DrU151GUsY1Qt/qTOYArfPWmzn4DdLVwiG9lxjD7+1?=
 =?us-ascii?Q?TxlCWLa3HGuwG7u48dkhJyLWgp77mtXndJjqrhVMxk31dkt8TkFqQi3WdKqD?=
 =?us-ascii?Q?dFkss72cSlX5o58qOE5j9WFj7prATxschPOmI3be45sH+ZSa1KOAZnkFwZz5?=
 =?us-ascii?Q?IzPZOinp2iKF/noUvu+hAHkkzwWsfVyIAM+qukkvhHv43MfW/d5Q1kBHXHxG?=
 =?us-ascii?Q?m1a+BjFFPyVAmioKifKblyx3f/8119c2bvlDDO/4qOahmJMIA8pjC37kBoIH?=
 =?us-ascii?Q?MNEWkpfBNqj4FrAb8Kx4A0JTUvOULzpXMWRj1M6bh76dmns5AjTn+Xqqcp1Y?=
 =?us-ascii?Q?cWeZo21v4RkDG6KI/hmeGwPpMvApNPDuCmfwHxmA1IH5hXH4HtfISrHbiSag?=
 =?us-ascii?Q?hP7d3FBOo5dn9igQuThcHxGg8QSqCkoZeN9yXhw8PC4GDAyGaCWtP/7PV00J?=
 =?us-ascii?Q?o4wbkykOe2LY+aLoxAaZVZ0octboZt5GetVReXyaXQI4ZUE+G+yY8AJW/uyz?=
 =?us-ascii?Q?1ONsEGDBnIWMhrY/wfZjYwJyW2O3gshLjdHrno0ug8JAzLBynoAhYTePGOMa?=
 =?us-ascii?Q?Qx3WBUUYlyU8hBorHWx1byKJpyAWqy3UgsMbMgIykzUDjkNOY3OK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4aad7882-3a85-433f-8404-08df543632a3
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:46:26.6553
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZblVRtwK8qJRPIEXTLZTovq+PvsQ37L+8cbf2kbbwj+yxI9m9tuFCwGZ1kzLlekQnETtocSkVHWEVrA2vI/wlxJpQhF+DltO5Ifp98xi3eQ0ic59WMOJ9aKBLhoBR6wi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9335
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement FDBT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
fdbt_entry_data embeds the version 0 hardware KEYE/CFGE structures
directly, so callers must know the wire format and open-code endianness
conversions. This interface is hard to extend: once a new version
changes the buffer layout or size, updating the callers becomes
cumbersome.

Turn struct fdbt_entry_data into a version-agnostic config using native
CPU types, and move the wire structures into ntmp_private.h to keep them
internal to the NTMP layer. Add a struct ntmp_tbl_ops instance holding
the buffer sizes and pack()/unpack() callbacks, and select it via
ntmp_get_fdbt_ops(), following the MAFT and IPFT tables.

Reshape the FDBT interface around the logical config. ntmp_fdbt_add_entry()
and ntmp_fdbt_update_entry() now take a struct fdbt_entry_data pointer
instead of separate keye/cfge pointers and an entry ID. Add a status
field to the logical config to carry the RESUME_ENTRY_ID of a search, so
ntmp_fdbt_search_port_entry() no longer needs a separate resume_entry_id
argument and its caller resumes from entry->status.

Note that some other FDBT commands still use the v0 layout directly,
such as ntmp_fdbt_search_port_entry(), ntmp_fdbt_delete_entry(),
ntmp_fdbt_update_activity_element(), ntmp_fdbt_delete_ageing_entries()
and ntmp_fdbt_delete_port_dynamic_entries(). So refactor these helpers
will be necessary if a future version that changes the hardware layouts.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              |  71 ++++----
 drivers/net/dsa/netc/netc_switch.h            |   4 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 155 ++++++++++++------
 .../ethernet/freescale/enetc/ntmp_private.h   |  15 ++
 include/linux/fsl/ntmp.h                      |  35 ++--
 5 files changed, 167 insertions(+), 113 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 9529eb66571c2..9573672d65a3f 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -21,8 +21,8 @@ netc_lookup_fdb_entry(struct netc_switch *priv,
 	struct netc_fdb_entry *entry;
 
 	hlist_for_each_entry(entry, &priv->fdb_list, node)
-		if (ether_addr_equal(entry->keye.mac_addr, addr) &&
-		    le16_to_cpu(entry->keye.fid) == vid)
+		if (ether_addr_equal(entry->data.mac_addr, addr) &&
+		    entry->data.fid == vid)
 			return entry;
 
 	return NULL;
@@ -739,26 +739,19 @@ static int netc_port_add_fdb_entry(struct netc_port *np,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_fdb_entry *entry;
-	struct fdbt_keye_data *keye;
-	struct fdbt_cfge_data *cfge;
 	int port = np->dp->index;
-	u32 cfg = 0;
 	int err;
 
 	entry = kzalloc_obj(*entry);
 	if (!entry)
 		return -ENOMEM;
 
-	keye = &entry->keye;
-	cfge = &entry->cfge;
-	ether_addr_copy(keye->mac_addr, addr);
-	keye->fid = cpu_to_le16(vid);
-
-	cfge->port_bitmap = cpu_to_le32(BIT(port));
-	cfge->cfg = cpu_to_le32(cfg);
-	cfge->et_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
+	ether_addr_copy(entry->data.mac_addr, addr);
+	entry->data.fid = vid;
+	entry->data.port_bitmap = BIT(port);
+	entry->data.et_eid = NTMP_NULL_ENTRY_ID;
 
-	err = ntmp_fdbt_add_entry(&priv->ntmp, &entry->entry_id, keye, cfge);
+	err = ntmp_fdbt_add_entry(&priv->ntmp, &entry->data);
 	if (err) {
 		kfree(entry);
 
@@ -775,9 +768,8 @@ static int netc_port_set_fdb_entry(struct netc_port *np,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_fdb_entry *entry;
-	struct fdbt_cfge_data *cfge;
 	int port = np->dp->index;
-	__le32 old_port_bitmap;
+	u32 old_port_bitmap;
 	int err = 0;
 
 	mutex_lock(&priv->fdbt_lock);
@@ -793,24 +785,23 @@ static int netc_port_set_fdb_entry(struct netc_port *np,
 		goto unlock_fdbt;
 	}
 
-	cfge = &entry->cfge;
 	/* If the entry already exists on the port, return 0 directly */
-	if (unlikely(cfge->port_bitmap & cpu_to_le32(BIT(port))))
+	if (unlikely(entry->data.port_bitmap & BIT(port)))
 		goto unlock_fdbt;
 
 	/* If the entry already exists, but not on this port, we need to
 	 * update the port bitmap. In general, it should only be valid
 	 * for multicast or broadcast address.
 	 */
-	old_port_bitmap = cfge->port_bitmap;
+	old_port_bitmap = entry->data.port_bitmap;
 	if (is_multicast_ether_addr(addr))
-		cfge->port_bitmap |= cpu_to_le32(BIT(port));
+		entry->data.port_bitmap |= BIT(port);
 	else
-		cfge->port_bitmap = cpu_to_le32(BIT(port));
+		entry->data.port_bitmap = BIT(port);
 
-	err = ntmp_fdbt_update_entry(&priv->ntmp, entry->entry_id, cfge);
+	err = ntmp_fdbt_update_entry(&priv->ntmp, &entry->data);
 	if (err) {
-		cfge->port_bitmap = old_port_bitmap;
+		entry->data.port_bitmap = old_port_bitmap;
 		dev_err(priv->dev, "Failed to set FDB entry on port %d\n",
 			port);
 	}
@@ -827,7 +818,6 @@ static int netc_port_del_fdb_entry(struct netc_port *np,
 	struct netc_switch *priv = np->switch_priv;
 	struct ntmp_user *ntmp = &priv->ntmp;
 	struct netc_fdb_entry *entry;
-	struct fdbt_cfge_data *cfge;
 	int port = np->dp->index;
 	int err = 0;
 
@@ -848,25 +838,24 @@ static int netc_port_del_fdb_entry(struct netc_port *np,
 		 */
 		goto unlock_fdbt;
 
-	cfge = &entry->cfge;
-	if (unlikely(!(cfge->port_bitmap & cpu_to_le32(BIT(port)))))
+	if (unlikely(!(entry->data.port_bitmap & BIT(port))))
 		goto unlock_fdbt;
 
-	if (cfge->port_bitmap != cpu_to_le32(BIT(port))) {
+	if (entry->data.port_bitmap != BIT(port)) {
 		/* If the entry also exists on other ports, we need to
 		 * update the entry in the FDB table.
 		 */
-		cfge->port_bitmap &= cpu_to_le32(~BIT(port));
-		err = ntmp_fdbt_update_entry(ntmp, entry->entry_id, cfge);
+		entry->data.port_bitmap &= ~BIT(port);
+		err = ntmp_fdbt_update_entry(ntmp, &entry->data);
 		if (err) {
-			cfge->port_bitmap |= cpu_to_le32(BIT(port));
+			entry->data.port_bitmap |= BIT(port);
 			goto unlock_fdbt;
 		}
 	} else {
 		/* If the entry only exists on this port, just delete
 		 * it from the FDB table.
 		 */
-		err = ntmp_fdbt_delete_entry(ntmp, entry->entry_id);
+		err = ntmp_fdbt_delete_entry(ntmp, entry->data.entry_id);
 		if (err)
 			goto unlock_fdbt;
 
@@ -1818,10 +1807,8 @@ static int netc_port_fdb_dump(struct dsa_switch *ds, int port,
 	struct netc_switch *priv = ds->priv;
 	u32 resume_eid = NTMP_NULL_ENTRY_ID;
 	struct fdbt_entry_data *entry;
-	struct fdbt_keye_data *keye;
-	struct fdbt_cfge_data *cfge;
-	u32 cfg, cnt = 0;
 	bool is_static;
+	u32 cnt = 0;
 	int err;
 	u16 vid;
 
@@ -1829,24 +1816,22 @@ static int netc_port_fdb_dump(struct dsa_switch *ds, int port,
 	if (!entry)
 		return -ENOMEM;
 
-	keye = &entry->keye;
-	cfge = &entry->cfge;
 	mutex_lock(&priv->fdbt_lock);
 
 	do {
 		memset(entry, 0, sizeof(*entry));
-		err = ntmp_fdbt_search_port_entry(&priv->ntmp, port,
-						  &resume_eid, entry);
+		entry->status = resume_eid;
+
+		err = ntmp_fdbt_search_port_entry(&priv->ntmp, port, entry);
 		if (err || entry->entry_id == NTMP_NULL_ENTRY_ID)
 			break;
 
-		cfg = le32_to_cpu(cfge->cfg);
-		is_static = (cfg & FDBT_DYNAMIC) ? false : true;
-		vid = le16_to_cpu(keye->fid);
+		is_static = (entry->cfg & FDBT_DYNAMIC) ? false : true;
+		vid = entry->fid;
 		if (vid >= NETC_VLAN_UNAWARE_PVID(ds->max_num_bridges))
 			vid = 0;
 
-		err = cb(keye->mac_addr, vid, is_static, data);
+		err = cb(entry->mac_addr, vid, is_static, data);
 		if (err)
 			break;
 
@@ -1855,6 +1840,8 @@ static int netc_port_fdb_dump(struct dsa_switch *ds, int port,
 		 */
 		if (++cnt >= priv->htmcapr_num_words)
 			break;
+
+		resume_eid = entry->status;
 	} while (resume_eid != NTMP_NULL_ENTRY_ID);
 
 	mutex_unlock(&priv->fdbt_lock);
diff --git a/drivers/net/dsa/netc/netc_switch.h b/drivers/net/dsa/netc/netc_switch.h
index ae5e24c91f1cb..3c8dd539ed830 100644
--- a/drivers/net/dsa/netc/netc_switch.h
+++ b/drivers/net/dsa/netc/netc_switch.h
@@ -136,9 +136,7 @@ struct netc_switch_regs {
 };
 
 struct netc_fdb_entry {
-	u32 entry_id;
-	struct fdbt_cfge_data cfge;
-	struct fdbt_keye_data keye;
+	struct fdbt_entry_data data;
 	struct hlist_node node;
 };
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 6143e8b5c6b1f..dd5d72dcf10f2 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -468,6 +468,62 @@ static const struct ntmp_tbl_ops *ntmp_get_ipft_ops(u8 version)
 	}
 }
 
+static void ntmp_fdbt_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct fdbt_entry_data *e = entry;
+	struct fdbt_req_ua *req = buf;
+	struct fdbt_cfge_data *cfge;
+
+	if (access_method == NTMP_AM_EXACT_KEY) {
+		struct fdbt_keye_data *keye = &req->ak.exact.keye;
+
+		memcpy(keye->mac_addr, e->mac_addr, ETH_ALEN);
+		keye->fid = cpu_to_le16(e->fid);
+	} else { /* NTMP_AM_ENTRY_ID */
+		req->ak.eid.entry_id = cpu_to_le32(e->entry_id);
+	}
+
+	cfge = &req->cfge;
+	cfge->port_bitmap = cpu_to_le32(e->port_bitmap);
+	cfge->cfg = cpu_to_le32(e->cfg);
+	cfge->et_eid = cpu_to_le32(e->et_eid);
+}
+
+static void ntmp_fdbt_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const struct fdbt_resp_query *resp = buf;
+	struct fdbt_entry_data *e = entry;
+
+	e->entry_id = le32_to_cpu(resp->entry_id);
+	if (only_eid)
+		return;
+
+	e->status = le32_to_cpu(resp->status);
+	memcpy(e->mac_addr, resp->keye.mac_addr, ETH_ALEN);
+	e->fid = le16_to_cpu(resp->keye.fid);
+	e->port_bitmap = le32_to_cpu(resp->cfge.port_bitmap);
+	e->cfg = le32_to_cpu(resp->cfge.cfg);
+	e->et_eid = le32_to_cpu(resp->cfge.et_eid);
+	e->acte = resp->acte;
+}
+
+static const struct ntmp_tbl_ops fdbt_ops_v0 = {
+	.req_ua_len = sizeof(struct fdbt_req_ua),
+	.resp_query_len = sizeof(struct fdbt_resp_query),
+	.pack = ntmp_fdbt_pack_v0,
+	.unpack = ntmp_fdbt_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_fdbt_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &fdbt_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -785,36 +841,38 @@ EXPORT_SYMBOL_GPL(ntmp_ipft_delete_entry);
 /**
  * ntmp_fdbt_add_entry - add an entry into the FDB table
  * @user: target ntmp_user struct
- * @entry_id: returned value, the entry ID of the new added entry
- * @keye: key element data
- * @cfge: configuration element data
+ * @entry: the entry data, the key element data and configuration element
+ * data are used as input. Since the entry ID is assigned by the hardware,
+ * entry->entry_id is a returned value for the driver to use.
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_fdbt_add_entry(struct ntmp_user *user, u32 *entry_id,
-			const struct fdbt_keye_data *keye,
-			const struct fdbt_cfge_data *cfge)
+int ntmp_fdbt_add_entry(struct ntmp_user *user,
+			struct fdbt_entry_data *entry)
 {
-	struct fdbt_resp_query *resp;
-	struct fdbt_req_ua *req;
+	u8 version = user->tbl_ver[NTMP_FDBT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	u32 len;
 	int err;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_fdbt_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], NTMP_QA_ENTRY_ID,
-		      NTMP_GEN_UA_CFGEU);
-	req->ak.exact.keye = *keye;
-	req->cfge = *cfge;
+	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID, NTMP_GEN_UA_CFGEU);
+	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
 
-	len = NTMP_LEN(swcbd.size, sizeof(*resp));
+	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
 	/* The entry ID is allotted by hardware, so we need to perform
 	 * a query action after the add action to get the entry ID from
 	 * hardware.
@@ -830,10 +888,7 @@ int ntmp_fdbt_add_entry(struct ntmp_user *user, u32 *entry_id,
 		goto unlock_cbdr;
 	}
 
-	if (entry_id) {
-		resp = (struct fdbt_resp_query *)req;
-		*entry_id = le32_to_cpu(resp->entry_id);
-	}
+	ops->unpack(buf, entry, true);
 
 unlock_cbdr:
 	ntmp_unlock_cbdr(cbdr);
@@ -846,33 +901,38 @@ EXPORT_SYMBOL_GPL(ntmp_fdbt_add_entry);
  * ntmp_fdbt_update_entry - update the configuration element data of the
  * specified FDB entry
  * @user: target ntmp_user struct
- * @entry_id: the specified entry ID of the FDB table
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id selects the FDB entry to update
+ * and the configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_fdbt_update_entry(struct ntmp_user *user, u32 entry_id,
-			   const struct fdbt_cfge_data *cfge)
+int ntmp_fdbt_update_entry(struct ntmp_user *user,
+			   const struct fdbt_entry_data *entry)
 {
-	struct fdbt_req_ua *req;
+	u8 version = user->tbl_ver[NTMP_FDBT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	u32 len;
 	int err;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_fdbt_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, NTMP_GEN_UA_CFGEU);
-	req->ak.eid.entry_id = cpu_to_le32(entry_id);
-	req->cfge = *cfge;
+	ntmp_fill_crd(buf, version, 0, NTMP_GEN_UA_CFGEU);
+	ops->pack(entry, buf, NTMP_AM_ENTRY_ID);
 
 	/* Request header */
-	len = NTMP_LEN(swcbd.size, NTMP_STATUS_RESP_LEN);
+	len = NTMP_LEN(ops->req_ua_len, NTMP_STATUS_RESP_LEN);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_FDBT_ID,
 			      NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
 
@@ -909,19 +969,19 @@ EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_entry);
  * port based on RESUME_ENTRY_ID
  * @user: target ntmp_user struct
  * @port: the specified switch port ID
- * @resume_entry_id: it is both an input and an output. As an input, it
- * represents the FDB entry ID to be searched. If it is a NULL entry ID,
- * it indicates that the first FDB entry for that port is being searched.
- * As an output, it represents the next FDB entry ID to be searched.
- * @entry: returned value, the response data of the searched FDB entry
+ * @entry: both an input and an output. On input, entry->status is the
+ * FDB entry ID to resume the search from; a NULL entry ID means searching
+ * from the first FDB entry of that port. On output, entry holds the
+ * response data of the searched FDB entry, and entry->status is the next
+ * FDB entry ID to resume from.
  *
  * Return: 0 on success, otherwise a negative error code
  */
 int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
-				u32 *resume_entry_id,
 				struct fdbt_entry_data *entry)
 {
-	struct fdbt_resp_query *resp;
+	u8 version = user->tbl_ver[NTMP_FDBT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct fdbt_req_qd *req;
 	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
@@ -929,20 +989,24 @@ int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
 	u32 len;
 	int err;
 
-	swcbd.size = sizeof(*req);
+	ops = ntmp_get_fdbt_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max_t(u32, sizeof(*req), ops->resp_query_len);
 	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, 0);
-	req->ak.search.resume_eid = cpu_to_le32(*resume_entry_id);
+	ntmp_fill_crd(&req->crd, version, 0, 0);
+	req->ak.search.resume_eid = cpu_to_le32(entry->status);
 	req->ak.search.cfge.port_bitmap = cpu_to_le32(BIT(port));
 	/* Match CFGE_DATA[PORT_BITMAP] field */
 	req->ak.search.cfge_mc = FDBT_CFGE_MC_PORT_BITMAP;
 
 	/* Request header */
-	len = NTMP_LEN(swcbd.size, sizeof(*resp));
+	len = NTMP_LEN(sizeof(*req), ops->resp_query_len);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_FDBT_ID,
 			      NTMP_CMD_QUERY, NTMP_AM_SEARCH);
 
@@ -957,16 +1021,11 @@ int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
 
 	if (!cbd.resp_hdr.num_matched) {
 		entry->entry_id = NTMP_NULL_ENTRY_ID;
-		*resume_entry_id = NTMP_NULL_ENTRY_ID;
+		entry->status = NTMP_NULL_ENTRY_ID;
 		goto unlock_cbdr;
 	}
 
-	resp = (struct fdbt_resp_query *)req;
-	*resume_entry_id = le32_to_cpu(resp->status);
-	entry->entry_id = le32_to_cpu(resp->entry_id);
-	entry->keye = resp->keye;
-	entry->cfge = resp->cfge;
-	entry->acte = resp->acte;
+	ops->unpack(req, entry, false);
 
 unlock_cbdr:
 	ntmp_unlock_cbdr(cbdr);
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index 5dcfc98b51066..f75129af40606 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -219,6 +219,21 @@ struct ipft_req_qd {
 	__le32 resv[52];
 };
 
+/* FDB Table Key Element Data */
+struct fdbt_keye_data {
+	u8 mac_addr[ETH_ALEN]; /* big-endian */
+	__le16 resv0;
+	__le16 fid;
+	__le16 resv1;
+};
+
+/* FDB Table Configuration Element Data */
+struct fdbt_cfge_data {
+	__le32 port_bitmap;
+	__le32 cfg;
+	__le32 et_eid;
+};
+
 /* Access Key Format of FDB Table */
 struct fdbt_ak_eid {
 	__le32 entry_id;
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 226c672c845af..411a3f67c0268 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -169,31 +169,28 @@ struct ipft_entry_data {
 	u32 flta_tgt;
 };
 
-struct fdbt_keye_data {
+struct fdbt_entry_data {
+	u32 entry_id;
+	u32 status; /* RESUME_ENTRY_ID returned by a search operation */
+
+	/* KEYE_DATA */
 	u8 mac_addr[ETH_ALEN]; /* big-endian */
-	__le16 resv0;
-	__le16 fid;
+	u16 fid;
 #define FDBT_FID		GENMASK(11, 0)
-	__le16 resv1;
-};
 
-struct fdbt_cfge_data {
-	__le32 port_bitmap;
+	/* CFGE_DATA */
+	u32 port_bitmap;
 #define FDBT_PORT_BITMAP	GENMASK(23, 0)
-	__le32 cfg;
+	u32 cfg;
 #define FDBT_OETEID		GENMASK(1, 0)
 #define FDBT_EPORT		GENMASK(6, 2)
 #define FDBT_IMIRE		BIT(7)
 #define FDBT_CTD		GENMASK(10, 9)
 #define FDBT_DYNAMIC		BIT(11)
 #define FDBT_TIMECAPE		BIT(12)
-	__le32 et_eid;
-};
+	u32 et_eid;
 
-struct fdbt_entry_data {
-	u32 entry_id;
-	struct fdbt_keye_data keye;
-	struct fdbt_cfge_data cfge;
+	/* ACTE_DATA */
 	u8 acte;
 #define FDBT_ACT_CNT		GENMASK(6, 0)
 #define FDBT_ACT_FLAG		BIT(7)
@@ -293,14 +290,12 @@ int ntmp_rsst_query_entry(struct ntmp_user *user,
 int ntmp_ipft_add_entry(struct ntmp_user *user,
 			struct ipft_entry_data *entry);
 int ntmp_ipft_delete_entry(struct ntmp_user *user, u32 entry_id);
-int ntmp_fdbt_add_entry(struct ntmp_user *user, u32 *entry_id,
-			const struct fdbt_keye_data *keye,
-			const struct fdbt_cfge_data *cfge);
-int ntmp_fdbt_update_entry(struct ntmp_user *user, u32 entry_id,
-			   const struct fdbt_cfge_data *cfge);
+int ntmp_fdbt_add_entry(struct ntmp_user *user,
+			struct fdbt_entry_data *entry);
+int ntmp_fdbt_update_entry(struct ntmp_user *user,
+			   const struct fdbt_entry_data *entry);
 int ntmp_fdbt_delete_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
-				u32 *resume_entry_id,
 				struct fdbt_entry_data *entry);
 int ntmp_fdbt_update_activity_element(struct ntmp_user *user);
 int ntmp_fdbt_delete_ageing_entries(struct ntmp_user *user, u8 act_cnt);
-- 
2.34.1


