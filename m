Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE91E606A696
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RsbaAmnD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCDC312xz3blv;
	Fri, 18 Dec 2026 14:04:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20f::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797563051;
	cv=pass; b=Sdequ9nFeGuKOPN5kYMhpw83fl1LbFDb2gIz3ZR/kM1PERT7BMmMD5wksdNIQxUYoI1lr9Gsh94+IMCUxyAWGqZaQ8KRu/QmwfGsZYiN/ZJsvM68ks4pYdHsbBfBZjYq5TQAK+Z7Gf0j4Y9BpKgJJr62EDkb27C5egP8sQHY1JdPjB20pSY9QAVAAYY3BKzR7A+Np5AM/CzQSOCqWmE/V1m7Am+8255vQEzMKKqDbFyORNeWaF+WpY5pFV2LRd3+TlKQhIuB8b1fO+0l/lIEj92qXFiwlitAIwCvcmUenCNt/vFdZfl+1vhoTsvHcqCR9SZIKmvUwt3Skl6Xcjxg/Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797563051; c=relaxed/relaxed;
	bh=6lU+K8mz0ShvgaQGPlKoUeSf/bChlLgGsiPXppQsWkI=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Go0wMh87xNLPLGyh/dPDnxJus3DNYRFAV7QYo0r8CTe8vyM6p349op8XPoI/DDngWR3il1MPRTWe2x75phiGMkRA0CyYIcqh0LEMQINYpy+cZyucODaBcyRvcHFh/ne6uckMJFf0gLxlzF7X0vjHduUzPLKEhEzxOMmyUUaxOWI8peOSFGvGZkNpKANodu/hgIZFJNTLHwrbGVWvBMI6zsfxhAqPIemd7ZajhuVQtDPnVyHdC7HG2CFhpmh0PSquafknybEj6g8kuY08PlUFilt0EKTrULtT8rIDpXBMIrt7T6VLdG0Vgix0gsfo546RruWnJ11dgFKRyMPji86oZg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RsbaAmnD; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RsbaAmnD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20f::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCDB26dcz3bfV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:04:10 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=re9Al70u6pg7pTf3M3LMEn1HUvhIwYrTaS82m7pek80l2iortXHR5TNEGna/AmFlIi7GvQ+dsOBtLzaoM3k2snnLkEDz382uxDQCdSMAXNVYpGQd3AJQwHfG01r6DzKWCXNdK8sWuNCiSMizeSXaNQJ5mzR8UpkhtPfzcYnhNkkt0Rohqhc1I3cQPuoN6Qtk6mkGAVYgU2Pb7vEBrryhMxb03xrn4QTU8BXm6j71VeBAf+fGeRVRe8KUXnL/tGZ9xlFgYOekDklnB2n87G5Ur0zCzwmrs75mpyPtLf/lR0DB6jp59M9OJ1rbvbIfDWVedSD2efHRavh5BcyyrsIScg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6lU+K8mz0ShvgaQGPlKoUeSf/bChlLgGsiPXppQsWkI=;
 b=zTz48ir0n6TJE9iVMGfz4zpLbOQE2QzPnD3GjxrlrO/ey9EIJa5kln8oPQ7pmDd054jbr8X+mkHne+hBVzR12Hg3LDahE8YkWqvi71kXDTz52w4Piy5hR5VG4ida2w/CcnAK/I07N6eZkh9CAOjPTy+8OrTZehgH6bZJa7JfKQ9SW9fA/UsB40hnm9M1QHnivEK6tKTRMHP4waBNAlCpzPEPMOoUe8Uqkdc+W2eXCZbx9qM+nDGEVk1IIAwiOzO3OnVK4cVNlSryZJXpU0zHf+FAN5/Pj+oBkqpluK4dIHKlJzVC5fr+1MzjXuacevtC1UG2LaL6EpI6aE5BeOYOXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6lU+K8mz0ShvgaQGPlKoUeSf/bChlLgGsiPXppQsWkI=;
 b=RsbaAmnDcAdZzGsbwjSkz2XxDCuVXWapjgl7jex7xgakKrmfLtgwoE54s6ENvzMRJqBj8mNBacwNtjS7qws1o5XHfB7R904h7UxvqnSJq/+A9DWwVKA0pYmCxIDbI3q1qdkkDDsRyTInS+0v4MUqLTLdHmnXXGqSzc7ZMJ7UFM2i0ygc80/bis+mjYk4OEYYqiG4pK+zd3sFjRf62ayo12Xf2EbpMiq42AseqSNSFRzDipmnU5x5lG8Laf63SPOSEqwUMqGH70rJnnJNLOYokIMxyJk5+pobVsp0p+F8wDRBN+B2LK2WyT69CapUcBOBZT4JQel2S9HIKKjBB6lhnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by GV1PR04MB9070.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:03:53 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:03:52 +0000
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
Subject: [PATCH v5 net-next 02/14] net: enetc: decouple MAFT logical config from hardware wire format
Date: Fri, 18 Dec 2026 11:08:29 +0800
Message-Id: <20261218030841.2664848-3-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI6PR03CA0004.apcprd03.prod.outlook.com
 (2603:1096:4:285::16) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|GV1PR04MB9070:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8a8a612e-6ef3-4493-83f6-5458ac5d931d
request-id: ea2aea49-8bd7-4bd0-c6d9-08df5cb38bf4
X-MS-Office365-Filtering-Correlation-Id: ea2aea49-8bd7-4bd0-c6d9-08df5cb38bf4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|19092799006|23010399003|366016|11063799006|56012099006|6133799003|261009223027099003|921020|22082099003|18002099003|261022113327099003|261022115727099003|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|261102123227099003|261021135927099003|261026135527099003|261026130827099003|261028144727099003|261021133027099003|261021130227099003|261102130727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xAYJngXDnU1yI0KMisTpGdpjfWhTn24K+uJtJovE+uzCsxAeeo2VKigeK1rRQ3EB8NV+HDdCs+a+m3MV7um+EB+RnmWk3AW2thI9IaPmRoIcwLGUd9QMC/YgmY9ivXQ7PLkht/A57R+7cG+8hd4z240MWWDUEnp3RXeZVPxUC2Le5Q278yhJjpt9Sw2ezm2oVwE8Aeqj/+sWwkYf5rqoKlUV/5vou9Be1AHdAUSeBTDKJ8HpvT2pPQAyjUuSNMVWOE9fiU0sIuR1geg/433XJysuCnEzUytB6n/wKMUC1ktqTlrg8JuHZLW7l4m+A/e02VVV7jvD3fnVfGAqCxzRk+OIVIQC7Gi0NI0Pu22gutQD7fA0PWTvHs2GxVov/1iJG5DRWSffUBA+Vm7wzoRLl21dJxVEp5eOlujdWtkGR8IgOXHJEgIFdYl7gIVHc1F83yLzDZ64rPFJ4nDp3naga43CJeFU0nZ9mxWEQQXVfgew/zCj18tCBriT3J8jza5AeR0bEx6VVG3jd+EF9g1xemvFWlJumeli1FCOSH20taG60W49lwJavi+uico4Z+majM/wllhbPMf1duV1PKwVuVF5pAzLXLsvtTMeAObEhS+aJJ5lj6PzgwNsR+otQCIt/nR/lBX086Z/QL5YbTZTEQYBux5gyt76lIJdafFw4CIy2vdxMvm1L11QRXCysNYqkQHKlvh6drVYaamIDcktQg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(19092799006)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(261009223027099003)(921020)(22082099003)(18002099003)(261022113327099003)(261022115727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021135927099003)(261026135527099003)(261026130827099003)(261028144727099003)(261021133027099003)(261021130227099003)(261102130727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/MUO5i0wfAdZZzzw3HQEJ7ouXnG3lve09kqcCLZVtIkz+3vyV7lqVfg4ZMaz?=
 =?us-ascii?Q?HicmolKrvQT/N1pY6n96WBqr4V8Frm3oOa6kn3Np0fY18FhItDzqDei8jyie?=
 =?us-ascii?Q?WKHRtB+pKNpMWFQ7KPPUjTk5zHUimQcVaSrbuv4OtBvwObpXTXZempJt/8TD?=
 =?us-ascii?Q?eCwftXmZ2AS85CJoQJeD3zOfXc9Uj4IUuWqk0wAqHahNHNMbX7sXm90jl0TH?=
 =?us-ascii?Q?o3L9d6lZaSuuKvnnqLcHYtFyexphQazHPljnG3Nh78LiwHpESre7C25dmDeh?=
 =?us-ascii?Q?AF9pEWNv1bux21VG5bazKJWIplNc68oy4hXNstq1WkzxfP6zUrnEM1Ny714w?=
 =?us-ascii?Q?Q70xUguQJAEL6qN7fgbc2f/el0YUz1mLigsnvreWObtshkIjCnOcSgP+vUC1?=
 =?us-ascii?Q?0sv1dGIVVJNYcd+OMhJdyLgAEjrjDcAdFM8ENe1AUUNxglLIqBiESsaY88fS?=
 =?us-ascii?Q?oju06XPw99BruhLCbKirTYB10pxdTLfOEr7Rog5KWFg4aKUq7YoKGAi3p9ia?=
 =?us-ascii?Q?FxJ+biznrV50bM/CESSfdj2ICr8G+yDoCcUl6JL0bo+BS+8s2XZ6KTANYzKn?=
 =?us-ascii?Q?kDhJYxaWDJFwP1FZwhT4y/nvspIRPliHOn2J4/97bFhcSbBtZDoPWODl1/Nd?=
 =?us-ascii?Q?tS0nkcCuTUgXSFLAPXqwr8GZZHMSlwmVl82Pk8zuRQ+0b+BbmMyIStthXs4e?=
 =?us-ascii?Q?jkAyFpLLsUz+92xwLL9iyIgKzFLfaxfPNJKsDdQVBBO3nsRW0FCEf2MK0d+k?=
 =?us-ascii?Q?lPoU2PVtdOj9qFq4hAkEMKEmsOCTPZlOmWeqIpLPJDu6WqZKfkCj5i+tVxpS?=
 =?us-ascii?Q?LEU2QzQaqbqtJ+khRxkz0lL/mNjnJJUzrmqD6+NDCS/ISNQzz5ltRT36MxVZ?=
 =?us-ascii?Q?/rns3SEKS7/vH8tJba1Mnm/5YBhmitrRmVv3C0sq8LnKJhcpzi2OP8SyLjxg?=
 =?us-ascii?Q?/9NuEExf3gKGpxRounEZ5m5H9PDwWqsuKvtS7zGJdOu2TjIO4+4Zby5TMLiG?=
 =?us-ascii?Q?CKXoiywBF7vU9ZH/RBWqzwUXpBOK6OLpmtKdVoAktENXhNfzAL+9ozT9KL+/?=
 =?us-ascii?Q?Ir5ivXjcCr/6HcVAM2364ifPN9RGXpSuht1bSFDWt4OHWc9yhCJJa5VQHAkt?=
 =?us-ascii?Q?DC1TUEYB89gWxat5shiPvKGNfvStb3k7RurmRTw9l0hL+WrXWs9GgOSV1bnK?=
 =?us-ascii?Q?mNyosWgefuT8b1KdRRnbQdoGiO1JI7xogfOBv0pWhHBAPPYAY2kgmc479S1A?=
 =?us-ascii?Q?/MREjAC/Wa8TE69AcWU03SFjXPlpL6FLXA+av9PXgqAAfWyr7cspU8cdhj4A?=
 =?us-ascii?Q?fQH6M+vUgF1nbDNSpjFYQHxEYRPqXDxVTFAVTJmd0LmYMQlheB6M5rJCgu0a?=
 =?us-ascii?Q?48jljRkxXv+/qi4oqWDREEbz6PAm+whfDNRkgxE06HT+CNMxepeLnuP8PYin?=
 =?us-ascii?Q?zQFcz1NjGl6Ssbdhm/2PZaxeQXQ6kzNpHXGncg9NoSb56ZZswHdQbv44GqRZ?=
 =?us-ascii?Q?ezeDcmtLfzV8w9W8991nGlooaWal6cRRTtrDM0MUPw8n9hK05D6H87HNz8E9?=
 =?us-ascii?Q?X+sq8/skLJ3c2UmZAMRmOOU0gg4CIQ2byxDSYqIa1Jc7PCpjWiunUsHK9BRO?=
 =?us-ascii?Q?rXjW6K/iRMwzxcrFPC8+JYsTw+qv2Og+TvlDVW5tGDmdCB9CiU5zR9f2NgDK?=
 =?us-ascii?Q?ycKlZiuAaSaIX73jv/DpONx8YgaJ1WxaTjC+7W0Yrm/4gulK/rJfDKqKhcnn?=
 =?us-ascii?Q?LxOmBiWkJkGNPrprzLp0CGXWIUjBpI4Ecs9C+E7bN4B4eN6zNwjS?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea2aea49-8bd7-4bd0-c6d9-08df5cb38bf4
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:03:52.8096
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k4xbStIhuLlnw5rZhUf+aC3WqpOZOSWxX+oH5FeWvMJYKIBrVp+5q4yNG6zW5diveQyHstJh0OpYSlMkJjoVQS5Rakoc0TcUjZB+Fkppf6u5aANuXt+g/ocHMsX9A57l
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9070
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
index 2a9675e898ace..a3b349fb6791f 100644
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
index 57c4016c98fa0..d851fe5f9bac7 100644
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
@@ -87,8 +80,13 @@ struct ntmp_user {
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
@@ -292,10 +290,9 @@ u32 ntmp_lookup_free_eid(unsigned long *bitmap, u32 size);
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
@@ -340,23 +337,6 @@ static inline void ntmp_free_cbdr(struct netc_cbdr *cbdr)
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


