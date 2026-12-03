Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F95606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 16:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=jOiSwOq2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgL4574v4z2xLs;
	Fri, 04 Dec 2026 03:41:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796316085;
	cv=pass; b=FZc7bWd6aXbDGFbmEyw+9IJXkdpF8Cy7KmA1rhBK8D+6mb6Sg1NkIYWZA/fyHFaq0Zh6FTXsUX1NrC7uNRu5EUNcc1ahzoAriwxbKiLorKoEXfpKU22Vt+r9kNQX9Tg+JzzxHP5EtYui3YmZVRVmlzAKHkzguuTWBcsGrkeYw+GUn2CAVnFhqbBZk8jGfeWcIeYzC7cQBcn9LU2eIUJ0+xulspdjlgnFk+baF8Yr03ZNs/9qNUJqne/vUAiFElGVKrXrhHp/2EWcBvr1ODZscgeRTGcjFEq6t9RE2ipSJ2Cm0IrdmQ3YgGfLThC70FM5NUdzofKJ+Px+BAMxU4E1sA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796316085; c=relaxed/relaxed;
	bh=kEXePFDxSc9Ahfvq1T+1fFiqjmhah427id0/6N0TyQM=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=TT77YAADawWR3KBrxq4lWFm/faPhRCP11afrP31Qx7uJRJoX0gEbNAAjgE3RbfkSNN4mStnJwvE0R8pWLnXN4KYvPdjx8i7A/0ccUyPWtAbPrsEzuyRIB34Dy5DX6qQz34DO58h2h0ptzIzOR4OavainjvXx4mS+uiPohT4ZP62NGSvZ/izYm69O0T6mFptp9g6/swwecwEd3jcG3U1uEH+JtEDMy5F3owksgqXj0U9dfHNnls/vR+MVFnfqqF3XRYmJWBDxIRSOXP8MDhhceGCEjDqs7ZyDYJy86nYus2+48SZbZ71/2EntAMnmBHvMSFv+se8IhcKYDBYLBggchQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=jOiSwOq2; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=madalin.bucur@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=jOiSwOq2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=madalin.bucur@nxp.com; receiver=lists.ozlabs.org)
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgL440Dhwz2xL4
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 03:41:23 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YHgVHdP5wqBTQ8y6AnCwpzPFngiHl+7hnNDGXpOtHUB6hZSJZ+AelH4BujD0gUjmaaEjCC0trJvdOd8pBRsB1WoqwTbneJsvqBY+fL9xLFiwaS5195s14F2ErvU9zlT+OhMnsdJvdThj23EWq1uRcFBd/VPyrnwTwB4fs+l5tTRHimyAx2yzLlpsrXNSm5U+nZkHoddcVJ/S98euEO9mIJv9UvIl8DigVeSUoiQM/28X/1b3EtRQkL65N4OMB2cwEsgnUh+aZmaGAleKwREHvNs2I/WU/nVIw0RxVnNtZIONdJf0l0kc7AmAQ6x5fPgiIKNl+uZ8f6qsAA0g/Ifnrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kEXePFDxSc9Ahfvq1T+1fFiqjmhah427id0/6N0TyQM=;
 b=DvkgonYmLyNz723qatuR3+mMW/nqbxAD6iVOcFp97KqOvkGBaapIaL+Jh22wI0OjB1Dj25bhL2Lcgp1kNMSEpt8nG5tcbAii6yKJVyHuBR0PsFDwxOpk7H/kj23aT0EIOrifOZUIZZS5DYS1hqgAcXJAg/KueZ+zI11tttyLKUg+2iAy+KFKzPaMKU8IRa5FxyUbEqqhza8VyQ8U8TWOG5czEMPBiWpZbkMLgPODrwh2xb+KIb0kdFATmH1wDadSiPhX+RM9mSLC2qlctnuDk4Mdq/yzwnBfBNJBSI2wPb/ks3MX5OI3qOrl4vWMFQ46tQgYGOW1eTEDSjMbd/W0RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kEXePFDxSc9Ahfvq1T+1fFiqjmhah427id0/6N0TyQM=;
 b=jOiSwOq2y+eC2WFH9V2jn2FZSlv8ye5kkt1DzndmoBGj+B9tER9PIn8LfyrmxdBo8XwjYZwXdkAZjolun58mYCqjQ4cl1o2rl+lvbsGCEuxHBxMeXGoIThkKGpjc2A8dEG/D0+5BQv6FdpTFC0b892HgRJNzz/+6hbJkyX8jPnYxfF/ARUa8wZIaH6q6ph7eo0n4uPo5OjJoGvqVxqhOjzfTDSlH3s62T3KWQWcn6deZampz0ZkO8olZREAmzVf9MK3ufQoJxJG90EU4Pa4zkoPq5M9lSfEVJV4lw0x2QBMD11uEJJYLvcT1KPeL8DGDxEqIrBavSawdOJgiiFBSpQ==
Received: from AM0PR04MB11914.eurprd04.prod.outlook.com (2603:10a6:20b:6f9::5)
 by BR0PR04MB726429.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec
 2026 16:41:07 +0000
Received: from AM0PR04MB11914.eurprd04.prod.outlook.com
 ([fe80::cb39:cb44:cf8d:6525]) by AM0PR04MB11914.eurprd04.prod.outlook.com
 ([fe80::cb39:cb44:cf8d:6525%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 16:41:07 +0000
From: Madalin Bucur <madalin.bucur@nxp.com>
To: Anthony Pighin <anthony.pighin@nokia.com>, "Christophe Leroy (CS GROUP)"
	<chleroy@kernel.org>, Vladimir Oltean <vladimir.oltean@nxp.com>
CC: Claudiu Manoil <claudiu.manoil@nxp.com>, Camelia Alexandra Groza
	<camelia.groza@nxp.com>, "linuxppc-dev@lists.ozlabs.org"
	<linuxppc-dev@lists.ozlabs.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH] soc: fsl: qbman: flush the private memory before enabling
 QMan and BMan
Thread-Topic: [PATCH] soc: fsl: qbman: flush the private memory before
 enabling QMan and BMan
Thread-Index: AQHdgz+pbce/2b1WKEaMXRYPA87rt7dLgt9g
Date: Thu, 3 Dec 2026 16:41:07 +0000
Message-ID:
 <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
References: <20261203160158.766599-1-anthony.pighin@nokia.com>
In-Reply-To: <20261203160158.766599-1-anthony.pighin@nokia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-03T16:38:11.0000000Z;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AM0PR04MB11914:EE_|BR0PR04MB726429:EE_
x-ms-publictraffictype: Email
client-request-id: d3c77409-c397-4a55-a6bf-8152f69f7a09
request-id: 0da2619d-90c8-4738-d091-08df515c3af5
x-ms-office365-filtering-correlation-id: 0da2619d-90c8-4738-d091-08df515c3af5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|366016|23010399003|376014|1800799024|11063799006|6133799003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261022113327099003|261022075727099003|18002099003|38070700021;
x-microsoft-antispam-message-info:
 sopHmuJnZyVtHetbZJrv5fFIh7P2FwY3mX9NEger19EXxVioWVnlyZIqxdexcyNsv7Nu3zlJRHWuurYftB3BqAF2IuJbuQcDDGEXrDBT4g7J3wsezcCcp8nXV6xi9XuX8e+dnzn+9NPrWEE+Cv0wd6fv3BBuN3j5EuFZaSwPYMTp3Hpou2AIPDGIUpipZD/LFBf1yF+G6AtC4UoOElkTkYIBTGlC9SRVUcYwCZ2Je74MU6fiZ6AzpmHM2QgSkP1HZtHXfzsNDjHZXwrdrAeNmykCIjWCC3bhYArAj1m3iE7EJRj7dXMYw5e0ZMfqML/Cf7tBN3kPTNGfsvzuK8/3MfXGUZO8qhq2oIaVmJ7PD/b0+44qhTzXEkcyIXjrPJp0ucxYFLQbZOf8DfjdZuKOT54LOHx1LsIsiGVA3W4n72KkQX6CHh7OqjDqfaqAPFutcV1saJBIzdFYSSwnLROYG7x96kXZBlvNTZDCXFGVpc8gLvvbja3EoPeb1ZRV0ReOR6XjW88F2N7lIH3AgE94WhMbb6u76TZn3oqNLGXe8GPv6DdfZMu3M/DZ/HYkdP7wsWFSN59SzLyvkMGGZOrgA0Mcr27lPd8qI9qOxSRm8t5bZKAyrjKMoIWe2YmdaYALhn4JwMBwlE40w97g7F81G6IF4Rs8+tCnDfbPA+/WqyvuCL5hdZdcMC0ZQuXJbvZoqfPvitdbphI8aDN0N0EdhnoDZ86aBhLtYSohM1NwBoE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022113327099003)(261022075727099003)(18002099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?qMhsh0otq7qa0/0MhQXLzj+maexj2I408dR+tLa/4LXyE/rApyrIZUMp5VXD?=
 =?us-ascii?Q?md1MsCp6VWYgCDBq7Av3gF5G30z/0HJfdfU9gdpEhRMk5B+cMDTMSixr6daf?=
 =?us-ascii?Q?/JaHJ28zv7lzMbhBkd6RtQcNc5YWWfWjPaPyI90qRPXr8bCkvuGOk6U8VYGs?=
 =?us-ascii?Q?nGZppvL23mZPvd4oNwxxrytq6X9vrzCRZz9icWrKe7yVs3115qlimo9vqQjt?=
 =?us-ascii?Q?tb6P9YsLvK2z+lO/9SJ6IezWMiGXnpLpERqxh1T6V0uBDGB/hnskKMK9YOOV?=
 =?us-ascii?Q?Fuq2oGwGSnESynA9SQhSqwYSOuV+eN/3RpaEO6F6vCq0ppj8FilQlpXqixbH?=
 =?us-ascii?Q?nLxbOgQVt0z5aKEFRSJjjwyl+lxS0czZngGqg9fGH5DQrYD7XpoKlaAT8uci?=
 =?us-ascii?Q?tK58SnBO6F6+uG9zuFAdGkpsOFOMxhBAIpdTe8jfPwEs366VnvQlxCVhEzll?=
 =?us-ascii?Q?jnUQmt3seiujm6eksGEmZIM6LlGQ0Qoanr62v4u/ZFY9FEQKtn98aNFRQaSO?=
 =?us-ascii?Q?Nt2cyicve45rG/FTzMMSJuq9e8HOH8BYyUU0z0SazJPz677mQnsPfKdB25S/?=
 =?us-ascii?Q?EdJUFciU8ikjBszYSicFtXGkgmBO6xZWgVpl1pYxSpbpKApteX/Bs9gYVB9l?=
 =?us-ascii?Q?R7qq10Ndlr0QYdafIIAsU1wiDOz+eiP0H4qMbvES/PTet0U2NQwAmGRxd0VR?=
 =?us-ascii?Q?vLSZYXvp1Cjh3DAgAOv0ubhfwLFAINA7ird/Uv6Bauu5+QGuICYPSbLloNRc?=
 =?us-ascii?Q?rjWjqxcYb+QPkyLw6N3y4w6uDuyitaHsiAUJ9Egoi4OS2eFHAZmNaSeUBqO7?=
 =?us-ascii?Q?YRWaZE+T4C6cZ/xLru1zLkkkDnE0yE7RHCFaeSb94fEH5bU2/88VkqxBzjKd?=
 =?us-ascii?Q?I43tOA/H9+4MWJX7Dg+5aPo+0WZ5lKhmgclrk/qjjzwwFGMsUNknOUPD28Ip?=
 =?us-ascii?Q?KfHpFQnSgRab3xW8NwX4Ds73YnUcyGHbvkU0giaO0wk4roDWlbx2jZbl4NOZ?=
 =?us-ascii?Q?KiIzEPhRSY5jYwDloYQm0Slr4sdvkh+R2h2mkSBU52f+JGzNTsEwQuxI3vAa?=
 =?us-ascii?Q?7tk8x59s1PY6bzgZsWbUXt2JU1RTagV7BWSR7/dR/U9zP8lvPRgoEUyfd0lh?=
 =?us-ascii?Q?wT8NbwOR4E9ZVjFlQnnw8ykt2aGpDwaG6s1+81ENPAE8tSFA1e1Vi2TyPKEH?=
 =?us-ascii?Q?5Euxf8Nik82SYoFQL4U3kr4Y1ME4j5vo+bRuF2pcfbw9OYAIjEAOgCsGvj6m?=
 =?us-ascii?Q?Oa7eKBNjO1y2K0ERw2Vl5gS85RXZbO2yX5xCQu9CafoEMQoj15hXgdBP1C+4?=
 =?us-ascii?Q?kX1g0o8FLxzjth3/75DCjbC3PKLCAQReEofEvg0IN+uPAJnm3ae4XX60wPJ5?=
 =?us-ascii?Q?x1hUCp+MdSj5ARCuFhF8iAVzZgclxnwq35hClkIuwxE+JNfNCzN0HIbSb7w4?=
 =?us-ascii?Q?AwlU53mcyxN26JjY0MwHktUDwJwalpcl5RDGqO4P2FzAloMG2o9xYl9WQsXY?=
 =?us-ascii?Q?xqnbiFcygkEH3D/iwZhP+xCgkwRuQ4xEcwJaKDFOqXxWjOzzYbm4IGxpjgUF?=
 =?us-ascii?Q?mD2yfI4APBjK8bWnvX9KgR3DHWSWbffdwAVI6k/izXKfm+dbffYcjL9ReKRX?=
 =?us-ascii?Q?0R4xfGF6vlR4NZw4xn0GZSz7Etu6nrIZawKH4Nc09ZhUE7vF+hWNQSCR4NA3?=
 =?us-ascii?Q?JJFe4JXNjuHXy/hhNDSF7KgBiIor7GAAnNkqghVGpNP9GcaN1ilHePOaSQMR?=
 =?us-ascii?Q?n0IG4lfpvg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB11914.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0da2619d-90c8-4738-d091-08df515c3af5
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 16:41:07.7704
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KGcAsr1QmHuqFmVSn4YRii+LXJNwkeP6NwJ/DGOMKEyX0sb2YzgJaUhN72F5PEx0OqSheXx7aYPIU57BqAoDsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB726429
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> -----Original Message-----
> From: Anthony Pighin <anthony.pighin@nokia.com>
<snip>
> Subject: [PATCH] soc: fsl: qbman: flush the private memory before enablin=
g
> QMan and BMan
>
> QMan and BMan do not snoop the CPU caches when accessing their private
> memory (FQD, PFDR and FBPR). The LS1043A DPAA reference manual
> describes
> these as non-coherent regions owned by QMan and BMan, and says that
> BMan
> starts writing its free list as soon as FBPR_AR[SIZE] is set.
>
> On arm64 the driver never cleans the FBPR area from the CPU caches, so
> stale dirty lines remain there. A line written back after BMan has
> stored an FBPR at that address overwrites it. A zeroed FBPR yields eight
> zero-address buffers and loses the link to the next one, truncating the
> pool. A frame received into such a buffer crashes the DPAA Ethernet
> driver (x4 is phys_to_virt(0)):
>
>   Unable to handle kernel paging request at virtual address ffff4bcd80000=
0f8
>   Internal error: Oops: 96000005 [#1] PREEMPT SMP
>   pc : rx_default_dqrr+0x30c/0x530 [fsl_dpa]
>   lr : rx_default_dqrr+0x2fc/0x530 [fsl_dpa]
>   x5 : 0000000000000000 x4 : ffff4bcd80000000 x3 : ffffdec2e49fe008
>   Call trace:
>    rx_default_dqrr+0x30c/0x530 [fsl_dpa]
>    __poll_portal_fast+0x190/0x1b0
>    qman_p_poll_dqrr+0x1c/0x30
>    dpaa_eth_poll+0x30/0xc0 [fsl_dpa]
>   PHYS_OFFSET: 0xffffb43280000000
>
> Commit 97777078d695 ("soc/fsl/qbman: Rework QBMan private memory
> setup")
> started zeroing FQD and PFDR through a cacheable mapping and flushed it
> because QMan's accesses are non-coherent, but only on PPC. On arm64,
> memunmap() leaves the dirty lines in place, so QMan is also exposed.
>
> This was reproduced on an LS1043A by dirtying a line over a record that
> BMan had just written, letting it be written back and acquiring the
> buffers again. Groups of eight zero-address buffers came back and the
> pool chain was cut short.
>
> Clean and invalidate the private memory to the point of coherency before
> handing it to QMan or BMan, on arm64 as well as PPC.
>
> Fixes: e868adf21c0a ("soc/fsl/qbman: Enable FSL_LAYERSCAPE config on
> ARM")
> Fixes: 97777078d695 ("soc/fsl/qbman: Rework QBMan private memory
> setup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anthony Pighin <anthony.pighin@nokia.com>
> ---
>  drivers/soc/fsl/qbman/bman_ccsr.c | 10 ++++++++++
>  drivers/soc/fsl/qbman/dpaa_sys.h  | 14 ++++++++++++++
>  drivers/soc/fsl/qbman/qman_ccsr.c | 10 +---------
>  3 files changed, 25 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/soc/fsl/qbman/bman_ccsr.c
> b/drivers/soc/fsl/qbman/bman_ccsr.c
> index b0f26f6f731e..788e4dcfb6f2 100644
> --- a/drivers/soc/fsl/qbman/bman_ccsr.c
> +++ b/drivers/soc/fsl/qbman/bman_ccsr.c
> @@ -104,6 +104,7 @@ static int __bman_requires_cleanup;
>
>  static int bm_set_memory(u64 ba, u32 size)
>  {
> +     void *ptr;
>       u32 bar, bare;
>       u32 exp =3D ilog2(size);
>       /* choke if size isn't within range */
> @@ -127,6 +128,15 @@ static int bm_set_memory(u64 ba, u32 size)
>               return 1;
>       }
>
> +     /* BMan starts writing its free list as soon as FBPR_AR is set */
> +     ptr =3D memremap(ba, size, MEMREMAP_WB);
> +     if (ptr) {
> +             dpaa_flush_private_mem(ptr, size);
> +             memunmap(ptr);
> +     } else {
> +             pr_warn("BMan private memory not flushed, buffer pools
> may be corrupted\n");
> +     }
> +
>       bm_ccsr_out(REG_FBPR_BARE, upper_32_bits(ba));
>       bm_ccsr_out(REG_FBPR_BAR, lower_32_bits(ba));
>       bm_ccsr_out(REG_FBPR_AR, exp - 1);
> diff --git a/drivers/soc/fsl/qbman/dpaa_sys.h
> b/drivers/soc/fsl/qbman/dpaa_sys.h
> index 16485bde9636..be7517c31c35 100644
> --- a/drivers/soc/fsl/qbman/dpaa_sys.h
> +++ b/drivers/soc/fsl/qbman/dpaa_sys.h
> @@ -111,6 +111,20 @@ int qbman_init_private_mem(struct device *dev, int
> idx, const char *compat,
>  #define QBMAN_MEMREMAP_ATTR  MEMREMAP_WC
>  #endif
>
> +/*
> + * QMan and BMan access their private memory without snooping the CPU
> + * caches, so no line of it may be held in a cache once the hardware is
> + * given the region.
> + */
> +static inline void dpaa_flush_private_mem(void *ptr, size_t size)
> +{
> +#if defined(CONFIG_PPC)
> +     flush_dcache_range((unsigned long)ptr, (unsigned long)ptr + size);
> +#elif defined(CONFIG_ARM64)
> +     dcache_clean_inval_poc((unsigned long)ptr, (unsigned long)ptr +
> size);
> +#endif
> +}
> +
>  static inline int dpaa_set_portal_irq_affinity(struct device *dev,
>                                              int irq, int cpu)
>  {
> diff --git a/drivers/soc/fsl/qbman/qman_ccsr.c
> b/drivers/soc/fsl/qbman/qman_ccsr.c
> index aa5348f4902f..04b65c49fbe6 100644
> --- a/drivers/soc/fsl/qbman/qman_ccsr.c
> +++ b/drivers/soc/fsl/qbman/qman_ccsr.c
> @@ -375,15 +375,7 @@ static int qm_set_memory(enum qm_memory
> memory, u64 ba, u32 size)
>               return -ENOMEM;
>       }
>       memset(ptr, 0, size);
> -
> -#ifdef CONFIG_PPC
> -     /*
> -      * PPC doesn't appear to flush the cache on memunmap() but the
> -      * cache must be flushed since QMan does non coherent accesses
> -      * to this memory
> -      */
> -     flush_dcache_range((unsigned long) ptr, (unsigned long) ptr+size);
> -#endif
> +     dpaa_flush_private_mem(ptr, size);
>       memunmap(ptr);
>
>       qm_ccsr_out(offset, upper_32_bits(ba));
>
> base-commit: 0df89587a56e0f0392a9d5380334fb87ec4f2690
> --
> 2.43.0

Hello, Anthony,

adding Vladimir that was investigating something seemingly
close to the issue you are addressing here.

Best regards,
Madalin

NXP Confidential

