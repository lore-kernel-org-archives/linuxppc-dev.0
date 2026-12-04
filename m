Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7051606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=odC5OPYE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjKp12fKz2yqx;
	Fri, 04 Dec 2026 18:09:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::6" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796368174;
	cv=pass; b=XQP/cb6HAxqcUBolo+srio7i7du+zDZMrF9I16ngmh6aUYIoynwJsbq1z+TLwxc3OxPc1Pc9cnAqBOlpr30E6Gr5nXQgKMIpc+dT+suWYGKEZVsh7gmmJ25O8BkjPcl2RbgD8QXXrHaVFYTV5HDCLC29gCeVQtFta5YGUNyqNUIUdNQBgqO8b+PjWkieIEtD+sdIHQ7AYHFXQ7AInHRNoUrRWgPJus9Qfk2B8vBAeB+KOSk8aSaj6TBd+Lw3jBYM6pNLySLgaa8NA+KKicETxhhS8ThCY4LxhXZGOuZ2AGybDcWhIdk6O/IFd4nkYmoT0JKo9btLt7D103anIjDXqQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796368174; c=relaxed/relaxed;
	bh=LkHCHxAmE9RVsVF+rJZQ0OdyjYgdB7NfFyc7Jg3s/mc=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=fFSg75Xfx5d6RQSbbVn5PwSo//Jmj2aiX5XvuqaWqsJSBNTt5EG7FD/TakyKdm/sKnC5sy1AwhVe229gwYrEVqn+4h/YgM0zO4/bgL8Y6FxRXe4kYwEpDyBVza2LY25S+EUWyR3UctSQHkKa4IyBYtuSZBI35e6QUsQMfbAY8J5I84bBNK51iixv8owN0gon6wh21UHT3zh+eQMSb9VzMe0mGt29/0iGzzBwyXiYV8dgVeYQtAh2wCLpCwmHfVP4O8hzD9aeuxLNGZRL4ipaKKlpYo3YbcAQVrgzTnYaX0cqIvJzDcBylvyOyfP34MbVA9WY//XQkd2wYfFw+aRwGg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=odC5OPYE; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=odC5OPYE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjKm4LjCz30g6
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:09:32 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=csq2IY+PO7J2loiZ2F5s5D+BPY2/cJG8BdBOVlJsPxJTlfwUeTCNtkVAcm1bpznRLjxQP66+F20WvuZNoHHuLzslNwX+RHR0lY0wBJ8edRJrbEpVObfx0CSbIVErEDPrjG/iZ/cKovYdqu13HLl/K1PpUgwcMcUr5WKjElLqrKJEczpnTXNRHNFhe7qg3IBqQg5IJguYzG1wqYC7167U+hMqG0mO9TqCeuUbn2+NKlVG85DUwau0wcwkUmLFdyc+zcaQ7HCAJy5x6fQIUEuRYdvNTCYqRe09GcA0ZNKHywp2dZCUOKA7ARZiojSbMZOWLu9qz9kmTRSOUavILVDXTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LkHCHxAmE9RVsVF+rJZQ0OdyjYgdB7NfFyc7Jg3s/mc=;
 b=NUyaUBnpiJX0zNWYVy9qSywa97LtxyJcYSjwkGykeizdIanr2O9ZmjNE9Vn31uK/s9ey4M8fKjxdhAOUQgBvtQX6SyO5o+ZY67mhaCHf/36kWuKJid+KIDNsDUtJGfg4IAbUfLRArGif7S8MWD5f6hSdxe1Oo4Z1ZRLeBTYUhKmtOQdN/GJqYNODtAmpSW7D3V7fq4eSXEtIZYLe+b4ba6OSZhM5Srf7raQqq+Upm8unEvnFH8nigzOMO4QguvK+N44rFc3nRK5vPVRvVfOE4wM9ipa4lKUH4JrhP9LfBadZbnbBRQkoao4+3SZFyvuKLEL1wQr1EYCallGF7dmfhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LkHCHxAmE9RVsVF+rJZQ0OdyjYgdB7NfFyc7Jg3s/mc=;
 b=odC5OPYEjj+879+9bxM+l+AKg08ZmnXMrbFZrnjYaTjYOc23DmagSNu6YiLdmP1j7k/uDvNO35ESBBe4BbtktB7fqnBWKBeU/u2B1eb4DWs+SQqGrjJ3I9fnvzBbQPHTOCP/NvEmYnlOrHBfZU9i67C9a1ZDrpdX/wg5PxXvxS912n00L06C6ylBdmp7Y6HqSk3yLHFcBwwrTifkVJxw3NovwLNWuxkMh6lspZKKgcJWisp8Mt3IFTpGPXL5xtY7yh1gnjl7am6IMPao4lBmW3H1S+js1a5BoHZDlrvtc2i965r1D8kMWdcEGMg7O4+ezYyJsE5l/sWRQzOKLdheqQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMBPR04MB11763.eurprd04.prod.outlook.com (2603:10a6:20b:6f2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 07:09:27 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 07:09:26 +0000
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
Subject: [PATCH net-next 04/14] net: enetc: decouple FDBT logical config from hardware wire format
Date: Fri,  4 Dec 2026 15:14:00 +0800
Message-Id: <20261204071410.692071-5-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204071410.692071-1-wei.fang@oss.nxp.com>
References: <20261204071410.692071-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0023.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::17) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AMBPR04MB11763:EE_
X-MS-Office365-Filtering-Correlation-Id: 61458211-ff6e-4142-fdb2-08df51d5885c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|22082099003|18002099003|921020|10067099003|56012099006|261026135527099003|261026130827099003|261022115727099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261022113327099003|261026121527099003|261021130227099003|261021133027099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|261102130727099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	dja+/jjRWu+tDp0xpUJ964BrHx1cjqmv6fkeYv8ToOoD73FP8XcZFMpvY7xPnFrTWxlpUukhpL6lyIzdK2dZ52IiejamxjyccUKwK96Rm0p97Pno8nG+53iTCzEJ+Ejlx9nZtY7pcg2M2Wx664AKHtQ4D2k/Uujogmj09Zrg7JKnP2qSgY8aUOzIGZ1R/zcD86ArPubrso61Bl/VwfQMRK4QQ5c2D71K+NTYXbTPbvbS4wfU5nbTCQbGbYO3bOR+pj6aeKCJSmZAayISHflxDoLBBb8aS0cY7RkA9TojlezLpTUxnn9g+DmICows8NmApydGDtu6s2sKR/z53edFbgcAOYJb7IQA3khHFktSzP6hzgjrk4AojZGRHSYVOE7CqpvUxoqrHe71UD6pl7LexpFHonSq4W38WS3VBOVtNAJzlfhsEcPEc7YdQEWA/eUYckGZybFXvT4Skb3+2PkK5FoUEBpkCFr4ObME16mqbQlSOc77mNKuxCzlMWE3disio0gDwpFw6tAehBbD3k2bXN2kNdg9FAoLfeGbDXCJ50HBFPUow4Aq33u9JlSVI505IMQe75H7rnnu0vtT8Mo2IQJRVG5tlVByGrc1px9LWlokdl/94vaJMIL/w+vl7b80uDtrkWI8hiTHLFW/i54YarPVB7aLCAWAmaiTtdYkbVUdrbBLQKnIMW931FOy5E0R+SY9MgjtX8pm8UmCbuac9Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR04MB7216.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261026135527099003)(261026130827099003)(261022115727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261022113327099003)(261026121527099003)(261021130227099003)(261021133027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261102130727099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Hyg8rVl1PUtaSIgMv5Vm/8LP4/EYh2b7XPmZgxKVuloccX8ZU78rM/Eu/qKA?=
 =?us-ascii?Q?F1Xkh3XKjSABypk5PEoOyx3+SbwhrP/dbivuVY6wirFF/dYsUTjtCpU1ngtj?=
 =?us-ascii?Q?V/PbF4zsceQTebGesIZtcKqBvrLGTRCvgAhw7Sx4RBc407GZo/8qzeOSkloZ?=
 =?us-ascii?Q?Evlwq/nzA5V/Xn1yzeG795IlzMGrIm36XapWknMnGvN6054WICcU2Cd23Alg?=
 =?us-ascii?Q?Ggnh2JKk6JPeluOgdqu97I/RhLTfQYn5rso3eEhhAIEEaseHsqAQqE+z/Kw3?=
 =?us-ascii?Q?2zJHc+s6PfckKp8ddtmCQ8Sm2fEVNA9Wgq+/op1pOADqhV+5ayBu1t0ojuYi?=
 =?us-ascii?Q?WRgsZorH/10qIp369RRHIlslzMguoTymMuj0QND9Ljr+PTyf1u3ODNEyI2m6?=
 =?us-ascii?Q?x2DRhOVLRzofTOs+WGVAnQuBi35/TgQagXuMwV4mKahIveDJOkWyRHdHULDf?=
 =?us-ascii?Q?s2fvTZlajI2PM3NaZ95KBeRs0t5cooGo+OOMm6fZ+Faaqn+6/lpbmeYdNw9C?=
 =?us-ascii?Q?9k3u/8sJPz9b2IfUz5c5TYO3USWX218Of+NvGwFerGVtsA5KsuGB7PTkYTs6?=
 =?us-ascii?Q?7ZbGauW308DQWcg+2bHBIApZFJk93q9hCUrZH7f6woLpDt0X+k7rg1zDglPc?=
 =?us-ascii?Q?e/DInZFn+gnxVe+yTlfQBZEW4sXiCVr8t144PAMjSu64sdYY3yfHp+GcRptZ?=
 =?us-ascii?Q?33wKFYJWpZOPOKXROxXv74+tZ+uF7DthNWXfoV0p05dMdmSb5iHhZcwjm1IJ?=
 =?us-ascii?Q?RDv7xqNCDJhT04jqFEzvMrZy3eLtSY8qUKb+RILtDuxmNRsqNQC/bXrt5D3N?=
 =?us-ascii?Q?l1c7lUXWdTfC9Zo462mkCBxNQ5ybuvhRwON2iWB89KeQF07CI7w2ilEfoVae?=
 =?us-ascii?Q?Dyr9hOw//CqQoNuQHJXzucZJtIrejyTklqDYIUbWlwClb+t+KB+kwE3ZgQm0?=
 =?us-ascii?Q?DFqlnyedzn3yrUMlvCVK//zBQ9d1t7lAEBwMmr241DitjrG/hQkNpsbxLtff?=
 =?us-ascii?Q?sV8f79hiaR74avo8yl/J/EYjrQLMjLKitaUQw8Vzm6ldFdsLIy5tzAqA2HXp?=
 =?us-ascii?Q?Y4VG7jghIsujTMZylXNAibpCLJ0cL8WEbLcX5l/SIBSvEZueBhx7NMFNesjD?=
 =?us-ascii?Q?WVAqNQFSoOtXq1bwppXUvqXAwIpMkC/rQ1af6PUKyFdey/inG+TeUNF0tH0M?=
 =?us-ascii?Q?/Pxn5s0tyz/cCR2ZVj74upPa1Q+MDIE5RefVYq4Tzw9PmyAaSOi9+9c67EcN?=
 =?us-ascii?Q?QresjN2oEcbWSX9+PavQF9k/yvxFNmozZ+49fthwcm0+GyJV4dJW1FexUbk3?=
 =?us-ascii?Q?Z8ZwljvAbvM+uZplsE2NoUA6jBbDuzGCXwNPcpvCMzwvgSjRLXb7ToysmcTG?=
 =?us-ascii?Q?P5mrHEi6xtmOm4/9u07URvkgF7GfeQveSt06+c09OWQE0t5Y8icjaHPdECLF?=
 =?us-ascii?Q?LD/y9OrOnLH8VqRuWtxUBSn2IuEl3LsHlckITs7tDn97EZ9ErHdbFPPjxmqf?=
 =?us-ascii?Q?cr56ye2r4nrn9+e/QUZme3lYuKu/IiFqczy5z3R7xA+8yeEX5ZpBee/hoNSp?=
 =?us-ascii?Q?d5NudCP7G8Y2RpiVtnTP0dAR8mbN8RQPDdwr8tkksfAJna+hkgF7IaDLHBqw?=
 =?us-ascii?Q?SCxqGsVlRURiwtvXBp1vkE7NrAP6sa+4yzOUy0b/Qo8CFFg6WdQTZzEr4fEv?=
 =?us-ascii?Q?Tarbw3gdGRLuDgghy61dE2ki18guveOYHjMbSSKPKoeLt0e2CqbEIo3kh8Ng?=
 =?us-ascii?Q?s8dkDt/y8Yu5dHZqphFSjn+BCOA1hqYQkwYpDPlikwUKZoL2mMV3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61458211-ff6e-4142-fdb2-08df51d5885c
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:09:26.9027
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DbkzzjJWFaNXbQ7gyImZsfggR6iUMwy4KDBqfLUfP8svNKwSjBXDkIKt69F6ZUa2lhnja0wWoqz10jLRsYSxXG3IuFx9yrkpU7C+waprd5WRtSuptxz2PfdJMZQSLX8C
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB11763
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

A future version can then be added within the NTMP layer by providing
its wire structure, pack/unpack helpers and ops instance. Callers may
still need small adjustments, but they no longer deal with the wire
format or endianness.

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
index 6143e8b5c6b1f..801e4e7bb8314 100644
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
+	len = NTMP_LEN(swcbd.size, ops->resp_query_len);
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


