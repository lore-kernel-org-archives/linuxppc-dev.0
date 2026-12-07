Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF2C606A326
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Lp+dp3/C
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZ160sjYz2yLY;
	Mon, 07 Dec 2026 18:46:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::6" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796629594;
	cv=pass; b=Odk7V+IQrEIYu2N3ZKl4xjqHKqQSE5yG31o9zenfNU/ZMeg//SzcQDHs18XhNyph+eH1HkUnUnwwTlpGo/AYBwNPTfK5/vcV2O7StTTZ0aJXhjSd6cBTlZZFD0CPSUxgW2R1HGlU977f1VKR4fSir8g5YO5Sa8iKhhC1G3gZENyg0Cc/SgFcZQPiwQ3NwC5nCwNzmMReX47+q3hcPca7iwLj0clH881k5MtsqtOrlv3vV1TNYMXjHQUY/H0ez6F3P9SRquGDWOQT1rx1KWYAnpbDpfyPlPxe08HeRDnoHEpb3nNzRcSExk7SBGdmMyLOsyIRO/TwzezxqisRfxa8GA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796629594; c=relaxed/relaxed;
	bh=obltR0vqlo5G5315xNeyGdvdN5i1WPmjiEW7KpVXkrQ=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=YuO/UhtzxSoCw7YFyg130EPlgX828m/UcmjVxePy6FAHfU7XSX7RQxCHUl/JHFs06gv5/C1PB1uBe7/WHXY/IVZql+bKEmwqGFjwa7VDMmrd6xIWy71ewwYXG1TU4vYDEioous+LAdAK4Yd6aIMMFI81X28iGzQrwhtgeYXR/EtEK0tc+4cIBUyQpNoNKnvy10ImeO6YwL35mnbhkoXsfTl7jQVCHIrUAS9IFe/RYBWVwHiJiaHYtfBkfcfUfXkf17X9m8G8tNSCjUlXL+uAxFcXObv+nrhZAob2KS4wgE9qeRMa9p7IAfI0q3BQvW2NC/nVABnwtPCbRwkL4V8oCg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Lp+dp3/C; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Lp+dp3/C;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZ145h9hz2yDm
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:46:32 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n4AtGyFPiv+nXZNuMEqkCevV4EgoLI8xjSWKQRKQ1GJ8rE5qX99Jr0+rw+LIXh1Gyojk1OpnUFT8UYZT0pU0quM83RiusJZRXy/aVfk3TCOCZWDyUzS/A7t7xfyFTSu1n0SaBKm8uS/5co88ocGk7qwcmhJO0RcjYdj3Xao4jbVXHWTppPbhkPvDwhOq4XFo3RLawA2QMHTWEiiFy6LEiSFE0Sgk3/yOJOEtmPHIfb4Ho3A+Z2RClEINZt+fPykH0CSkt2V8I5YoKah7Fcsf1Rcu6RhxGYKO1w/zruCB0qGIeFvnijflMm3u1ZhJRWzY1VxUmCduX/9bX1cYI6Ddfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=obltR0vqlo5G5315xNeyGdvdN5i1WPmjiEW7KpVXkrQ=;
 b=Z8cX9C6YzjzF8O0ynhO3WY4efTsAXnBWyGCBk2BG3CuUbbq9wJzi+LuJk+EE26deoEXWV1eQsYoUyGan+jEmLQTdc8YastIrn1G71dQk4Kwtz2q9XmR4Wgknr+akgcgFUKb/HwfwHmfdJMr3I0EWjNh7uwcvo1FSKJeYrmz3Mjkc4eO8Da27sulCH4htRoa2HIpNO2DoB1/rgu0wx7iEeRa653UucPF1SOHj+uiPW+jnGi+EUJwyoOd3r2Ai+M+Kr68e2CXGosHFwl8NDyb8IFvLLpdsD6tSFIK3EB+ISFa2YJ6I4Cc2EtnPiE8LoDEMNJkEYqUBhzwPOxbBgvoLMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=obltR0vqlo5G5315xNeyGdvdN5i1WPmjiEW7KpVXkrQ=;
 b=Lp+dp3/ChBEmmKYG2iVlQNJ4j91GWbBAjKYp8EuhfYXcWcurJQeW6tbNmEZ1rB7GIIrz4lEkwanyB5TiHTDT9WX/j/qmdsNFQpzpcI47fJGX/jNFNkrpwmZuOH732WRhx/Hnuu1fWshYERDY0AG89JU4b0OxgI4nRns4pqTqzvSyShAJR+8INk3C00lWXgK60sXP3UtB0ob8g0wm/FQMQ1L3SFst7IhpaXRb2OjrpYWHoIW8WBFhu0qz+7fOpvu1yQRhOZCDTZ6eNBACh7DjJO6SmUwWZIHRPOSn5N/EG9pJ1OBrwFK5qTcca752kth2RWDRjPUtkakN696Wc9VVYg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by MA6PR04MB669720.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 07:46:16 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:46:15 +0000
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
Subject: [PATCH v2 net-next 02/14] net: enetc: decouple MAFT logical config from hardware wire format
Date: Mon,  7 Dec 2026 15:50:55 +0800
Message-Id: <20261207075107.1711731-3-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR02CA0012.apcprd02.prod.outlook.com
 (2603:1096:4:295::11) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|MA6PR04MB669720:EE_
X-MS-PublicTrafficType: Email
client-request-id: ff10fc1b-ea37-47d9-9c35-912410574c00
request-id: a85f60e8-e360-408e-9b06-08df54362bb9
X-MS-Office365-Filtering-Correlation-Id: a85f60e8-e360-408e-9b06-08df54362bb9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|921020|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026130827099003|261102130727099003|261102123227099003|261021133027099003|261021123027099003|261021121427099003|261021130227099003|261021135927099003|261026140227099003|261026135527099003|261026121527099003|261022115727099003|261022105027099003|261022075727099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	o1mZvx9vVfBZMsdNop8U5DLtTgEWFI6A4kzmLsrUFfa8JIy0+Z0jn9DjVWKS4i+dNnXQT5JgnDSUjoeD/t22P1FVc9NC6ObmIcZuzsmAds4cFeDBzlbRVtbgyVMk3HNj0Jxjxz7x5HxWpbMDlUppeh9DXWzSZteymvq2Pr6mhXF7FnQCuCAFjN8FBuZJ6drqCt2tohSqYZhgxrn9TmjLCUv+/XsEFPDO+pKSdQZAxxi9nT34qZtzRwtQmveQU9B/c3orAY1p1Ol1lKvwX7Iekw9UfEl7GcYrnzFdkQrnYA870GstL80PesaZX6gd0d21f9JEko1P98STkkPCkFy6tELyID1+8fAft5ftW6RAwDgcrRkK2QdA/pOEVg4v/f9dSkGg14Crn8U36a+nd1njBJEuoRf6jAi6JnDNJZS7dwGXolTtWZDVc844icLii4qb6fcXDI0t2Yxf1NH23uAZUcnU3z8UDHC8Jay+x2KIMD2zFMOjGaPfjGe+zjhbBuU4z2tubDC9KdfqjkYydZtEmk3i781XfZ/Vwleh48uuG6PFP9HzcpHzNfAXB/qWTuZ6+XlrGnzsiVo9spi4axc73TVAS3D2kHJR1tH+vgwB8BB4fz/OcQIzUHx5q1uFMt8H5J4sofKKQuWkqfSoXNSAbo3o2Fgkv7ebUErDpY/LunTx/m8RNDqmUUbfI2uBYwNNGeif7+efv4yNYyhGngcZsw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(921020)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026130827099003)(261102130727099003)(261102123227099003)(261021133027099003)(261021123027099003)(261021121427099003)(261021130227099003)(261021135927099003)(261026140227099003)(261026135527099003)(261026121527099003)(261022115727099003)(261022105027099003)(261022075727099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EzQaIAgpCGRTJIwwHqtw1/UduTBjNguz4gfa8E73QLErrrl0y/FvjfUOc2Mf?=
 =?us-ascii?Q?XvphCfYtgbLkORqLeinR6Yd3WrvZmZsUiRx2rYmqcBGvadI56CxVKMas+Bwa?=
 =?us-ascii?Q?AfXdbwIS8tH5yBUS88NAJ5rUlLKclNbnyDrCk40I0WLM1LyA0bQaQfItuEkA?=
 =?us-ascii?Q?r6cwhZUn4gYeL0qZ5NUQLp8/EnYKFWBjvCNIlCwBFxmvqtmbXYCqY4ekHZIb?=
 =?us-ascii?Q?+zgL0+OB8SRzLWGa0hoaoU/WRNwRzFrwRyHQA6SdJt/a69kvfNG9xzENEu2x?=
 =?us-ascii?Q?+dtkiI9LFIB4UrC6DJYXn+EPI65XFGxJFDRICx5uxV5W3B1932Cz0OgqlA1l?=
 =?us-ascii?Q?XYYb85W5Dox7dYaYUEJruimlzUAbB0BPFG5zcQ/0QIGulX1PMULoVACCpmFm?=
 =?us-ascii?Q?x9LFAY5a0IIjVBujpNwSggqcKKZZUDB3HXirKTVRZ8B8kF1wcl/c4vR5vqnv?=
 =?us-ascii?Q?4/gm/u1SSe1lBRjYaf2Smyu1vJ6IU747KA6JtfRZJF4aWjwl1409+qOXbU/c?=
 =?us-ascii?Q?kDuAekhkkBjov95eRW0llCzcHt6YYb9BupO7a2HnvmQxtpQZO7B2hwIBegGO?=
 =?us-ascii?Q?tH8uKmPHc4Qd+Ee/QCUQGiv7JCzqzUfUnYZwRtR88sw0OKhHbpqQdy/paIH/?=
 =?us-ascii?Q?tEQSLoL7w/opk3qDoKfVLUoeHri/snQ8gZ8WBFIDDrwwwlZwsf5kUbPE2dcy?=
 =?us-ascii?Q?Axi/o3qofHm/r9kboww7p4Bc42grkquIopQdEVYkIztDyH896jnU7BbRv/uo?=
 =?us-ascii?Q?Vs+bWigKNLzKPeivpvTa2WbsjjToqLJxe8ZutAtVDLZGN666UWxg85sIrqD6?=
 =?us-ascii?Q?Wox28/ZRwYcDC4lrDlHXME7Lmfrr9Hh9ac4clxKsxAtMOqXbPfpA4F7AUbCM?=
 =?us-ascii?Q?YUUtvcLV8Rev02Qm07AeMEFfFfU8I5mAbt+HN1X2u4Ta6JA6CBkxhy8mARkK?=
 =?us-ascii?Q?qoUuKsyGNN1/kl24GVfQ6RQEP1vaJ/sB6UFoxRWn7jXByVs3xN4i10pPA4n+?=
 =?us-ascii?Q?UXypbHKw7+Erd/9toSFBnRsqA1CTlBLxG/Zm3IZW9aTnDuR61ku5S49WayBr?=
 =?us-ascii?Q?OdrDhIWp3jiE3X/ahl64Oi7ZC8nB6WYRwC3EiHKmQ++4BerhUrVnTEzHe686?=
 =?us-ascii?Q?UWeOf7KBOqCyS6MqjM3OH1jMSQ89bVHvC/gPIbhQ79rCRplYrzRKT9QJu3NY?=
 =?us-ascii?Q?83Lusm1Qt3GMfWu0wBYJEtlYliYHs0vIb/hh00gO0W8ASCwKi5K20fEYwdT6?=
 =?us-ascii?Q?eNUdwPuw209ux8eJ8iON7g7DFNviQpqie9wMjO6KQ5vwtV1WyAdrxaX+olDx?=
 =?us-ascii?Q?Pp69667jacuWrZr+jpb/cgsiwh4fjnXw6hlhjAzsjWjsZ2JxD1h82GLoekyT?=
 =?us-ascii?Q?k6j1jEhysHpSssib8F4c31HBpZB4D4JY3JDvCvGctVSHepkfmku7Ue1UuvwS?=
 =?us-ascii?Q?re2EaR3SBbJHc6P4glsX5+JpeuENN+2bQwYn16feKgca3U7sabhCGoi6PpfB?=
 =?us-ascii?Q?BwKMmAjN20+wgJtrjl3hGth1iVXTHSripG4/LK6BZZd7aQAqjEOfrXBlb5JB?=
 =?us-ascii?Q?/nOU8pzCKsnkco2IZX8rKr8wGK3sH6PqSWrq2FJDoPAvAiOiQygqq2uMbZAK?=
 =?us-ascii?Q?sLBkJVZyMXOlEksMw6i01hEYr134no2SJXtf9ilp9SmF2myx49PzCuW1cFWh?=
 =?us-ascii?Q?c4eMJCaLd19O4SVT4Pagt6S0lBvI8rKl3llo6L4gZ4dOMeMpK3o+q9fVeJlK?=
 =?us-ascii?Q?gZGcUquL8l2OawvndQFYAccehxrauYcASTh/pfmg8McnE8YzBMrq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a85f60e8-e360-408e-9b06-08df54362bb9
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:46:15.1592
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k/6fiK+Mn5gJ7o3z94LzpCFzlncd/jUuIARk8BHYstGQ8Sp0jzfvimRNOKNv6s8/3DiRdl4My8byiHW5dtvqk0gdFE9XqWNRAOCZ2EI2a7W8zXjKud4DoYSAgpgOe7sU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA6PR04MB669720
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement MAFT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
maft_entry_data embeds the version 0 hardware KEYE/CFGE structures
directly, so callers must know the wire format and open-code endianness
conversions. This interface is hard to extend: once a new version
changes the buffer layout or size, updating the callers becomes
cumbersome.

Turn struct maft_entry_data into a version-agnostic config using native
CPU types, and move the wire structures into ntmp_private.h to keep them
internal to the NTMP layer. Add a generic struct ntmp_tbl_ops holding
the buffer sizes and pack()/unpack() callbacks, and select the MAFT
version instance via ntmp_get_maft_ops(). ntmp_maft_add_entry() and
ntmp_maft_query_entry() now marshal through the ops, so callers work
with the logical config and no longer touch the hardware format.

A future version can then be added within the NTMP layer by providing
its wire structure, pack/unpack helpers and ops instance. Callers may
still need small adjustments, but they no longer deal with the wire
format or endianness.

It's worth noting that some inline functions were removed from ntmp.h
because these functions are only used in the nxp-enetc4 driver, which
selects NXP_NTMP and FSL_ENETC_CORE, so ultimately NXP_NETC_LIB will
also be selected. Therefore, these inline functions have no purpose.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 .../ethernet/freescale/enetc/enetc4_debugfs.c | 10 +-
 .../net/ethernet/freescale/enetc/enetc4_pf.c  | 17 ++--
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 92 +++++++++++++------
 .../ethernet/freescale/enetc/ntmp_private.h   | 42 +++++++++
 include/linux/fsl/ntmp.h                      | 44 +++------
 5 files changed, 133 insertions(+), 72 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc4_debugfs.c b/drivers/net/ethernet/freescale/enetc/enetc4_debugfs.c
index c73722e2285f5..dd8689ad1696d 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc4_debugfs.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc4_debugfs.c
@@ -55,7 +55,7 @@ static int enetc_mac_filter_show(struct seq_file *s, void *data)
 	struct enetc_pf *pf = enetc_si_priv(s->private);
 	struct enetc_hw *hw = &pf->si->hw;
 	int num_si = pf->total_vfs + 1;
-	struct maft_entry_data maft;
+	struct maft_entry_data entry;
 	struct ntmp_user *user;
 	u32 val, entry_id;
 	int err = 0;
@@ -86,14 +86,14 @@ static int enetc_mac_filter_show(struct seq_file *s, void *data)
 	seq_puts(s, "MAC address filter table\n");
 	for_each_set_bit(entry_id, user->maft_eid_bitmap,
 			 user->maft_num_entries) {
-		memset(&maft, 0, sizeof(maft));
-		err = ntmp_maft_query_entry(user, entry_id, &maft);
+		memset(&entry, 0, sizeof(entry));
+		entry.entry_id = entry_id;
+		err = ntmp_maft_query_entry(user, &entry);
 		if (err)
 			goto unlock_rtnl;
 
 		seq_printf(s, "Entry %d, MAC: %pM, SI bitmap: 0x%04x\n",
-			   entry_id, maft.keye.mac_addr,
-			   le16_to_cpu(maft.cfge.si_bitmap));
+			   entry_id, entry.mac_addr, entry.si_bitmap);
 	}
 
 unlock_rtnl:
diff --git a/drivers/net/ethernet/freescale/enetc/enetc4_pf.c b/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
index 3074b8aac556f..756ead4719ae3 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
@@ -96,11 +96,9 @@ static int enetc4_pf_add_maft_entries(struct enetc_pf *pf,
 {
 	struct ntmp_user *user = &pf->si->ntmp_user;
 	int mac_cnt = netdev_hw_addr_list_count(uc);
-	struct maft_entry_data maft = {};
+	struct maft_entry_data entry = {};
 	struct netdev_hw_addr *ha;
 	u32 available_entries;
-	u16 si_bit = BIT(0);
-	u32 entry_id;
 	int err;
 
 	available_entries = user->maft_num_entries -
@@ -110,14 +108,15 @@ static int enetc4_pf_add_maft_entries(struct enetc_pf *pf,
 	if (mac_cnt > available_entries)
 		return -ENOSPC;
 
-	maft.cfge.si_bitmap = cpu_to_le16(si_bit);
+	entry.si_bitmap = BIT(0);
 	netdev_hw_addr_list_for_each(ha, uc) {
-		entry_id = ntmp_lookup_free_eid(user->maft_eid_bitmap,
-						user->maft_num_entries);
-		ether_addr_copy(maft.keye.mac_addr, ha->addr);
-		err = ntmp_maft_add_entry(user, entry_id, &maft);
+		entry.entry_id = ntmp_lookup_free_eid(user->maft_eid_bitmap,
+						      user->maft_num_entries);
+		ether_addr_copy(entry.mac_addr, ha->addr);
+		err = ntmp_maft_add_entry(user, &entry);
 		if (unlikely(err)) {
-			ntmp_clear_eid_bitmap(user->maft_eid_bitmap, entry_id);
+			ntmp_clear_eid_bitmap(user->maft_eid_bitmap,
+					      entry.entry_id);
 			goto clear_maft_entries;
 		}
 	}
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 1fb7aa7a6e62e..21174bf2320a6 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -312,6 +312,41 @@ static const char *ntmp_table_name(int tbl_id)
 	}
 }
 
+static void ntmp_maft_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct maft_entry_data *e = entry;
+	struct maft_req_add *req = buf;
+
+	memcpy(req->keye.mac_addr, e->mac_addr, ETH_ALEN);
+	req->cfge.si_bitmap = cpu_to_le16(e->si_bitmap);
+}
+
+static void ntmp_maft_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const struct maft_resp_query *resp = buf;
+	struct maft_entry_data *e = entry;
+
+	memcpy(e->mac_addr, resp->keye.mac_addr, ETH_ALEN);
+	e->si_bitmap = le16_to_cpu(resp->cfge.si_bitmap);
+}
+
+static const struct ntmp_tbl_ops maft_ops_v0 = {
+	.req_ua_len = sizeof(struct maft_req_add),
+	.resp_query_len = sizeof(struct maft_resp_query),
+	.pack = ntmp_maft_pack_v0,
+	.unpack = ntmp_maft_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_maft_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &maft_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -386,26 +421,28 @@ static int ntmp_query_entry_by_id(struct netc_cbdr *cbdr, int tbl_id,
 	return 0;
 }
 
-int ntmp_maft_add_entry(struct ntmp_user *user, u32 entry_id,
-			struct maft_entry_data *maft)
+int ntmp_maft_add_entry(struct ntmp_user *user, struct maft_entry_data *entry)
 {
-	struct netc_swcbd swcbd = {
-		.size = sizeof(struct maft_req_add),
-	};
-	struct maft_req_add *req;
+	u8 version = user->tbl_ver[NTMP_MAFT_ID];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	int err;
 
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_maft_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Set mac address filter table request data buffer */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_MAFT_ID], 0, 0,
-			  entry_id);
-	req->keye = maft->keye;
-	req->cfge = maft->cfge;
+	ntmp_fill_crd_eid(buf, version, 0, 0, entry->entry_id);
+	ops->pack(entry, buf, 0);
 
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
 			      NTMP_MAFT_ID, NTMP_CMD_ADD, NTMP_AM_ENTRY_ID);
@@ -413,39 +450,42 @@ int ntmp_maft_add_entry(struct ntmp_user *user, u32 entry_id,
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
 	if (err)
-		dev_err(user->dev, "Failed to add MAFT entry 0x%x, err: %pe\n",
-			entry_id, ERR_PTR(err));
+		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
+			ntmp_table_name(NTMP_MAFT_ID), entry->entry_id,
+			ERR_PTR(err));
 	ntmp_unlock_cbdr(cbdr);
 
 	return err;
 }
 EXPORT_SYMBOL_GPL(ntmp_maft_add_entry);
 
-int ntmp_maft_query_entry(struct ntmp_user *user, u32 entry_id,
-			  struct maft_entry_data *maft)
+int ntmp_maft_query_entry(struct ntmp_user *user,
+			  struct maft_entry_data *entry)
 {
-	struct netc_swcbd swcbd = {
-		.size = sizeof(struct maft_resp_query),
-	};
-	struct maft_resp_query *resp;
-	struct ntmp_req_by_eid *req;
+	u8 version = user->tbl_ver[NTMP_MAFT_ID];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
+	void *buf;
 	int err;
 
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_maft_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->resp_query_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
-	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_MAFT_ID], 0, 0, entry_id);
+	ntmp_fill_crd_eid(buf, version, 0, 0, entry->entry_id);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = ntmp_query_entry_by_id(cbdr, NTMP_MAFT_ID, req, &swcbd, true);
+	err = ntmp_query_entry_by_id(cbdr, NTMP_MAFT_ID, buf, &swcbd, true);
 	if (err)
 		goto unlock_cbdr;
 
-	resp = (struct maft_resp_query *)req;
-	maft->keye = resp->keye;
-	maft->cfge = resp->cfge;
+	ops->unpack(buf, entry, false);
 
 unlock_cbdr:
 	ntmp_unlock_cbdr(cbdr);
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index 531ea7ddd1452..4d372dcc6ca31 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -79,6 +79,48 @@ struct ntmp_req_by_eid {
 	__le32 entry_id;
 };
 
+/**
+ * struct ntmp_tbl_ops - Generic per-table buffer pack/unpack operations
+ * @req_ua_len: The request data buffer length of add or update operation
+ * @resp_query_len: The response data buffer length of query operation
+ * @pack: Pack a logical *_entry_data into the hardware request data buffer.
+ *     Used by the add or update operation. access_method selects how the
+ *     entry is accessed. Besides entry_id, some tables also support other
+ *     access methods such as Exact key or Ternary key, and the format of
+ *     the ACCESS_KEY field in the request data differs per method. It has
+ *     no effect for tables that only support entry_id access.
+ * @unpack: Unpack the hardware response data buffer into a logical
+ *     *_entry_data. Used by the query operation. Note that some tables have
+ *     entry IDs assigned by the hardware, the "Add followed by a Query"
+ *     command is usually used to get the hardware-generated entry ID. So
+ *     only_eid means only unpacking the entry_id responded by the hardware.
+ *     It has no effect for tables whose entry IDs are assigned by software.
+ *
+ * This is a generic structure that most NTMP tables can reuse. The buffer
+ * layout of a table may differ between hardware versions, so each table
+ * provides one instance of these operations per supported version. @pack
+ * and @unpack take void pointers because the generic NTMP helpers are
+ * table-agnostic; type safety is enforced by each table's own wrappers,
+ * which cast to the concrete *_entry_data and *_req_add / *_req_ua /
+ * *_resp_query types.
+ */
+struct ntmp_tbl_ops {
+	u32 req_ua_len;
+	u32 resp_query_len;
+	void (*pack)(const void *entry, void *buf, int access_method);
+	void (*unpack)(const void *buf, void *entry, bool only_eid);
+};
+
+struct maft_keye_data {
+	u8 mac_addr[ETH_ALEN];
+	__le16 resv;
+};
+
+struct maft_cfge_data {
+	__le16 si_bitmap;
+	__le16 resv;
+};
+
 /* MAC Address Filter Table Request Data Buffer Format of Add action */
 struct maft_req_add {
 	struct ntmp_req_by_eid rbe;
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index d21218ad33395..558577c052e77 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -10,15 +10,8 @@
 #define NTMP_NULL_ENTRY_ID		0xffffffffU
 #define IPFT_MAX_PLD_LEN		24
 
-struct maft_keye_data {
-	u8 mac_addr[ETH_ALEN];
-	__le16 resv;
-};
-
-struct maft_cfge_data {
-	__le16 si_bitmap;
-	__le16 resv;
-};
+/* NTMP table version */
+#define NTMP_TBL_V(x)			(x)
 
 struct netc_cbdr_regs {
 	void __iomem *pir;
@@ -85,8 +78,13 @@ struct ntmp_user {
 };
 
 struct maft_entry_data {
-	struct maft_keye_data keye;
-	struct maft_cfge_data cfge;
+	u32 entry_id;
+
+	/* KEYE_DATA */
+	u8 mac_addr[ETH_ALEN];
+
+	/* CFGE_DATA */
+	u16 si_bitmap;
 };
 
 struct ipft_pld_byte {
@@ -290,10 +288,9 @@ u32 ntmp_lookup_free_eid(unsigned long *bitmap, u32 size);
 void ntmp_clear_eid_bitmap(unsigned long *bitmap, u32 entry_id);
 
 /* NTMP APIs */
-int ntmp_maft_add_entry(struct ntmp_user *user, u32 entry_id,
-			struct maft_entry_data *maft);
-int ntmp_maft_query_entry(struct ntmp_user *user, u32 entry_id,
-			  struct maft_entry_data *maft);
+int ntmp_maft_add_entry(struct ntmp_user *user, struct maft_entry_data *entry);
+int ntmp_maft_query_entry(struct ntmp_user *user,
+			  struct maft_entry_data *entry);
 int ntmp_maft_delete_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_rsst_update_entry(struct ntmp_user *user, const u32 *table,
 			   int count);
@@ -338,23 +335,6 @@ static inline void ntmp_free_cbdr(struct netc_cbdr *cbdr)
 {
 }
 
-static inline int ntmp_maft_add_entry(struct ntmp_user *user, u32 entry_id,
-				      struct maft_entry_data *maft)
-{
-	return 0;
-}
-
-static inline int ntmp_maft_query_entry(struct ntmp_user *user, u32 entry_id,
-					struct maft_entry_data *maft)
-{
-	return 0;
-}
-
-static inline int ntmp_maft_delete_entry(struct ntmp_user *user, u32 entry_id)
-{
-	return 0;
-}
-
 static inline int ntmp_rsst_update_entry(struct ntmp_user *user,
 					 const u32 *table, int count)
 {
-- 
2.34.1


