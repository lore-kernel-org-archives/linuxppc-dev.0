Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900DA606A327
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=upwioZzv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWZD5YSMz3c64;
	Tue, 15 Dec 2026 20:13:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326036;
	cv=pass; b=g/YXL99g5IoJ/BpOjMCa3qW4w0z/EgEQYFJN02yfFl36Q5IWM5RNf7kW/w5OBuQQtJJIr3WEbIFj2B2EoMrtQGdV5Uu1krrdxBpK2+d6iWsi1mDuJ0FFBNDjUNRCuK8G7BlheP4lzhixhizNbmppLMnWBI2KZr9uiLsuGM8hYs2ESMru9uU88KkLw0VjP5RtCUjf2m1D5Nja+/21mUe2i8MHxC1Azm+MBCKq4zeiGAJg4qNNYduiDWQ8MCrMH1Uufu6ke4JuWcA9s8W4MawoF/58zdsYOV32uIboWrwURapAepJhdEKoHRKVV9b33/N3OB18FYG4OBTQYUEDqgzByw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326036; c=relaxed/relaxed;
	bh=2stJUxYS95lqB7RvA00Oh/CHOhFOUepaeJPU+50UHPg=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=aW1gqjkjw/rssQylKwyvEzhjEd+o/h6mVH8uL4hS4XTUw7vAIJ+OwyNbIyrxplg8jEtbburKk7ngT8QaTT3nhll9qZNNXtbMyq7oppnC590tIbk3a5Yj+ceGpFdoAF8kv1mvvugI24Y86VClsoQ9Tnkq1H5Hu9rRjHXhegaJUJQj1Esh69u7WTlinVVKp7572JnoOe3LviOYe8hhzSZ67fQccoGvIsFN9Yv5mkZbkSKP3LN+CvUQA1RCMnrpRxEGCowvf22bnHn16eK4NKyfnb6nAk5QrlYs/ZANdUp6IGBhjjco5oh9qB2+P4bu2V1walcDZNQ+WsZp1gN/yFtm4w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=upwioZzv; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=upwioZzv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWZB2qLYz3cKX
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:13:54 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a7GR05YD0kVkxr1SCfHIIqJDCIl7kZbxwp/aQT6GnSlzSZdP3OZpxkjJdsPc4wh+kEh3EuI2yGjuoeoEWJpsSnFFDg2xtc/VKPFPCbH5+JuXsu6JiggYO0N0SF6H3OLWAAaibLS9IC5yq+f9wLH7G9RbCZalJ1sM7qpuXu1pxf4nrmoAK8JA3brZOz01xECwcQnnEQyAgvEP5nTy4X4w9vTLOKjuyqBzNTTcrBY+DawY1U6Loej8cu22CAc9DbQqJaFXOw3u3a5wyU3c8HCJyjm1O/sq+8K51uiqFfFxQ5xW5c6p4hdXdZRRW054Fqrg8M5fwIM+VVBdHJAG697Alw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2stJUxYS95lqB7RvA00Oh/CHOhFOUepaeJPU+50UHPg=;
 b=Dbg3LHafeb2Ej/lP7FbpjOW44UOtQOtdLLJe6dU6FzWcDS9gGru6WOVJYEr+QnOlgWaDkwyya8Eoh2JYdB+ixvuAnQShyhnXdmCOpd3xEmqXmhfmx0tjPr0l1B2FWQgHhvCwEDJNTAWox/0N22Ik+MEn3hl90udHZtXASB5T7O2AB+m+jNf7/72vZW/7r5Yktj+QqsOnSK4akwmpEnxZObpYlAiNCAxvK8B68j43AnvlecrelcoJErPlJkJiA7LC3zkK4HOy9z9eYPZjdA48F2ULFyD5yKEAXQa8e+1Cg7ePAtTzTCSxVwCrzY1Kot1/Pqln1sH9F3QDxhDiLmRsOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2stJUxYS95lqB7RvA00Oh/CHOhFOUepaeJPU+50UHPg=;
 b=upwioZzvmyDRjOz6ZSqYXhuUci8syruJFXkR3C1ZYahv0K71O4beZ4odWmI4pQlbEXIAlOt4l7RRXM2Jwqw7KT37lAX5gCIfKXqy/di/jr9h5uxnibV5Q3/32B5imbCMIx4B/E7dppC4UBSUTE+odUa0OYCDJbfbXX8O0+/vXqJjeCmP155egPrz7Ai6Qcg+HKZ30JvZ9BfCfWgqy8fA9FgBltzYrp0pgHM3ChxUa8PgAwr/Cl5j4se9EeyK9HDd/daE6VG/R9qopDZJKSYXrgi4cJJNE34Wn5LvSkiwkWI49yNBFKXcOexdPw+7nv/U7FLmeyRNsV29DgxuZdLWPg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMBPR04MB281941.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:13:38 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:13:38 +0000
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
Subject: [PATCH v4 net-next 04/14] net: enetc: decouple FDBT logical config from hardware wire format
Date: Tue, 15 Dec 2026 17:18:21 +0800
Message-Id: <20261215091831.3522881-5-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
References: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0027.apcprd02.prod.outlook.com
 (2603:1096:4:195::14) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AMBPR04MB281941:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8b498697-09f8-4b90-a318-fd302d0d9c89
request-id: 0fc6e488-fb68-4b77-4b7e-08df5a8bb41b
X-MS-Office365-Filtering-Correlation-Id: 0fc6e488-fb68-4b77-4b7e-08df5a8bb41b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|19092799006|7416014|22082099003|18002099003|921020|261022075727099003|10067099003|261102130727099003|261021130227099003|261021121427099003|261021123027099003|261026140227099003|261026130827099003|261026135527099003|261026121527099003|261021135927099003|261021133027099003|261022105027099003|261022115727099003|261022113327099003|261009223027099003|261028144727099003|261102123227099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	vK+cU+IELFViDF7LPmvWuf67UKIAVf7wOO3Gl5pmURFYq6Ij7BGlnIXEpDFUCrkyAU9/4mDww1suxXVbE9zeMbA8nb9quVW3gaq+pebb0etWYz5NmuLK+1NvX8IIzajQTYJITzGDDz25/FHPRKtIilPhfK30mkIGXgbQjzbrHkEjOy6CX1oQly54uV85IGh9aVDgZ9lCOzxMqS8EK6oT95h+f5A62dsKqkhtce8i1sxV3mniP13XYhss9MfAWldnaYdDIq7VunrGOFvbbL1TTYHInnWQZjJvLTVhII/NnTMO+1r+f4h3LSebhzN4O/2GzjaNhdgHesZ3cpPHN6/Z0PAaUE2kFaEznXQOe3LI6FC0yKsmMzxrbuUaB+Hb8lmWhztausN8A8MJc2QV5AXw9LPpeBb1c0cHRkA6+pyQLQjo7IH/OAA3qlKFIv3S3TGM55D6SvuVCkTqkpyNFXH3vOGNpumNkQvK9RvA7XcyfCLo76P3Yy8b3ITosT59mYK/iSwc5GWyL1+TXzNqSYw4Nfv7VdPbxQbx+u/dSZXPVZOUI5lvc2OshvmdJrgsE7WLJLi+yM8pOo/tJj25mY1Di0QzmCGV14DSExqQ6ZYPNL5ngiO4LYXYgNRxXHw7lv3+7aW0OWYan6Bsg+TO1NoRUXm0wvTax+n9Sn+Q0M/AewarsrSGAg1AEoysUePZuhj7y7QmhGNEgGwhVpSyCprsrg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(19092799006)(7416014)(22082099003)(18002099003)(921020)(261022075727099003)(10067099003)(261102130727099003)(261021130227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026130827099003)(261026135527099003)(261026121527099003)(261021135927099003)(261021133027099003)(261022105027099003)(261022115727099003)(261022113327099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?edgMqNH/q9I69R/yjGGnA96poh03k/z8aD1D7/soF5SxYtfkLFbtu/gm5LLB?=
 =?us-ascii?Q?+Rx+Uzt9zz0ipOBM7jsJdwFgrRwc/PDi4cXkZQtDcXAC1pQ1qGpZCAIkTI4/?=
 =?us-ascii?Q?J7zgWdjmXKSNbWw+1KO/X7/a1Z0SYgf4052IqI9HNe/E53sBjtXz6oaLXa8f?=
 =?us-ascii?Q?iRLEbgJOtPq0zJp5By4bE71+dr95VoPhhuSn3ysv+4KAQxhpI32wvPNRQQMC?=
 =?us-ascii?Q?VoSZ5NQ+giDW2ORUPdW/BmBHCSQQQTM3D2Fp/a9vTgm1ma4iHpAOxryZRKxi?=
 =?us-ascii?Q?Pt1CGSKKWK9nlss4VAkDY/6qjLQguW4FRfA2E9r7m/12KbmbswKT6R4d6yF+?=
 =?us-ascii?Q?QG3OdVZlo8HhxeLi2/IQ6As0lyNEO1TwC4iAmUqQ+og3YP9NJkkdQ1i8P+B8?=
 =?us-ascii?Q?kDVn0AZ2qv/ROLI+hdp59YF1lBmIN5FPhcJbnPO3GZcqnCLiMpDnILBLX1Q1?=
 =?us-ascii?Q?3b25dUGnRmd3YmJuPrHVNCMjcdbjGdVPtn5POC/3Q+RZeo33AmWp17rocRCN?=
 =?us-ascii?Q?j19A4Wee8wYU3E3HuQvwa4L8EdP8QyMMADupCe8bexqYN3E0XcMR1UHIEz68?=
 =?us-ascii?Q?UoPaggGG6togVGe4TFjiSUXTvTiFrWSBuLamq3oidzgDklb4LaABI0/SyyM5?=
 =?us-ascii?Q?ZHwkoETOQDHu4rp8/1IeXizjYFkpsXxZCB0Bw8Sevmpkalb2qCMm5m45rtJ+?=
 =?us-ascii?Q?tSp0ZW1KzlpV9yE8/x37ckrzHBrEt71iugJQDL4F90S1hc946AyJ10zSP5G8?=
 =?us-ascii?Q?TFFmnJLWGZQrgDAb3LGi5O1gjqEu2oyignFRiqkEmbc4rnokI55Smf/+PRqB?=
 =?us-ascii?Q?830c+pInIJSn1LIqAEqBzKzNT3J5Zavq/9m2sBBlxzQeDDRlPeJLn4RtmhfG?=
 =?us-ascii?Q?AQa4cJ6nsvKm0j1oRB8X3YY3aJcMmNiFYolM1PUpQy7jF/3dLWynWdeW9msu?=
 =?us-ascii?Q?axeeZiJsJLMqgZfckz1tKvTaJAde7LN73HzMlGrBmkM+TaLJ9kYwufhlRqm4?=
 =?us-ascii?Q?CP7CFyXV6FDIgO1VaAKzcj7fWiRZAkdJzmSj8n/51iOC8SZ/PK2uHL8wcauu?=
 =?us-ascii?Q?ImJTd4393IPcPTMUGELlt2okKoOP7pBN3s/BEnescan+6cEhZYEf6qJIJtt+?=
 =?us-ascii?Q?rg6p8YULvjUDm2oTh7bj4N9ZzYyf91doS9gTyFowTFrp2bURau173jzU5xXb?=
 =?us-ascii?Q?fF18fUlEJenToNXegbrao+FQHkTcl8UJBpRBlnAaneLArRu6LQJeMeFWlp4l?=
 =?us-ascii?Q?SDqDNHMMHdilk+Q8kTzE6KxRisUHLwCYf1sZbd5GlqNGRjTthGB0jztnygVC?=
 =?us-ascii?Q?MdHFeXD1p27L7ITeH29v7Xd3bbT/rKtH04rmdPjGGI7FXAI+kndf6o9KRdm8?=
 =?us-ascii?Q?BRt6lIsmrQhZ0jXCdUD8KVbt+EH1Hd59IJ8eiLDur551+Teyt+aZM8xYa92/?=
 =?us-ascii?Q?pvJ+qNpQ1oIhJCfF9JeWPqaTd/a3UGjJBGSyhBPB9wXaxZ/oTIx/yPH2u9Yw?=
 =?us-ascii?Q?1eNNb7DmgsHXZIJljNiodLccKLE5aI+60xVylF+By28w4GI8KPLk9ATkEfVt?=
 =?us-ascii?Q?+xsxxEzCPhPGjirBD7BSsjpm27HNZqSZEvytCbrYSFGT34MXxFt2usUrucHn?=
 =?us-ascii?Q?8YeQcxVF2IRqGimgWndAhFlHRq6fDPVuwl6/qhjL/Pqg5slSqgN08cc0UtB+?=
 =?us-ascii?Q?5yyJENB6XmhnrnGCR8EaudMpCAQRRQ7kntpyNCeyBdb17ZklDHqjxgU6p3tN?=
 =?us-ascii?Q?0d2R7kBh0Or97R0Dn95bzrCO5hkSWuez44TuVzSEjgCV0JYqzD14?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fc6e488-fb68-4b77-4b7e-08df5a8bb41b
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:13:38.0010
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JwX84exvUdJGk/7lQ5VptguvPR8ZgGqXFf9i4sA85g8ZrjD6bQ/AhnQL3r+IgN9Y6t6T+DdbCcOphKmsP0aZ5EU2a2kFer76JDdF7m1Cg7EIJuUI5/tTWATeIWFkf1vv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB281941
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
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


