Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC5B606A69B
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=yHawkUWa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlznP03r4z30fh;
	Fri, 11 Dec 2026 17:14:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969688;
	cv=pass; b=ngPp76qYr2ZMhFBoy3RJ2c6clgsE2pTe0UA+iuhxrO0R9YtQ15QpYsItzka8UZxt9rMlExy8+mp/AUbchzO3Uv9Nn15NnYkPbs46cUz+I3Bfr6qOHqtSSzVqIV/BcKlMY5Nu/UQeol4W9HI1HAdrjtcBeUGk9ogT3nccB6/gnOVPOpl3ePiqQQiHXT3eyQFlOsN59TQ65fuAPWK+T/QMUXuDC4fE9zIApr804TYHvPn9yoVOGD9l8bh2EQx2DZeIkRwY3v51tn5HGgkJraN2pdEMtrLX8NZ8B3tOB9x4lWKp0aqpOpxrjfgwuspImFbFC+vFy3A0hRMT6edx14iPVg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969688; c=relaxed/relaxed;
	bh=JpOOtXYPHOF+3YMGJXNgO9/G1LM8T/KhXARtOhzMnRI=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=RriYbKowFDYAlKexL+r3SoYt/sj9oztyUBY/A2lidK8VDn8Z7XlfBlY7m145xTqokw5oCHzsVKKMW8guvuUw7RcU6EgkthT0YEuh4nFgw2fHJiqBd9N6EdmDuBLpyG9uCYxKIFtyzbGv3Dxpe4I2CJEiD4O41ewVFbBSP0aovHNBpAU9NwNEDB5mdfiVTzNpCD8/tYMNfcvCwTpO1Q1M7rZKH7jlQlVdMmBjnOsk5r7U7V1ZM2F1mdY7X8uR3rQPCFc3qrJn7QgzpocopwrREArQbdpfc9LAjbbZ5Lp6NdToyXulEwolZS+5soH1W1a2Tktj6YOVwNBXVw0sMPeeog==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=yHawkUWa; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=yHawkUWa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlznN2FXtz2yVF
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:14:48 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rjqODFE74wLXQk//4/KduRR9pPMsEq13DlTnsKc6KAjJAAZDdKZu4+ViB66/uB2Mw05ztVFh/TRIVMO6yUkP7d/YCFf9BGD6XOTbUHFUHOSTGlH99fOT6VdbcOJT0uLx8m9fdCoolx62lIt1a1hX/7kpV5YyaHS6ELXqbxCg1hIuYjH7v1hAed2ZLg6nuvGVpGlnYQBTgVxNM5BFQhrZRUyDEr7i9wY+Q5Quwt06Qyx3n4d92xsEi1zZWm/zeFtCAfv7IC9Fmggw92eoNKWMp/mlVDupz28rLH4fT0DjU7MBF3/Oybfij1nYwKe9JeWVlBBtunSr/7EmR/k2KkvOrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JpOOtXYPHOF+3YMGJXNgO9/G1LM8T/KhXARtOhzMnRI=;
 b=w3nhTgdq5C4x/ZWZzKiWsgGIpoH+nlRZPXyvktw9+XEWfxxbdMgsSytSFKwh0vvKaHTKOpFLNr3YLosFD4jyDJlWExwZKGhkv2cZWmtHiFWAIvMobc39hJ0JyX0+uIz8udzRrjrBHLo0RRQ4HUIwyGOqAKLIXbVXLjJ5ZCr9QqfiDXHfPhxJUkifvccl7zJi79UQwvWIUCIXbKBRDce4jmLI1G8ADfJG2E+LLW1X+OiTQWV0pplDlXuTRNqW883ac6geUsXFZZfLTUnx/be3HK4Pme6DUIyJVUkcnxAEoVb/p3TTJYmyBa3dHBEJhZZtrQwDMMVRfPWFkIQZQH3QLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JpOOtXYPHOF+3YMGJXNgO9/G1LM8T/KhXARtOhzMnRI=;
 b=yHawkUWaRghTjDtn0tp5aZ1ffug0100yA7nQqww3Gw/0CTmFxFZZb5CGzuX350F+BtHmJoBAqlCEynNwO06Z/NcxE15b9yHvZn/gZOg0UzTEU/Hs1Qj2TawMZ1m4XVoq4q4yTVwu8SQ3pVU9w3z/YbYKZJsZDFLZDaljUrFt6gol76VMEhPp6FR2TcP7x54CLv2j9jzGKAFS8kqBjbtZWQYmujgYRtxMWH0CPvP+UfzRs0ARMwTTr8noGb0p1tKSBDzRH7Po4OMT0t0Uoof87cxWAsCjWEiDCAzcfk4uNUDeZiepa4CcdOtmsfXKAU/Za1+jduBAvDb5MwitXKYpwg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMBPR04MB11788.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:14:33 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:14:33 +0000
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
Subject: [PATCH v3 net-next 14/14] net: enetc: convert the RSST to the generic NTMP entry helpers
Date: Fri, 11 Dec 2026 14:18:16 +0800
Message-Id: <20261211061817.597311-15-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0015.apcprd02.prod.outlook.com
 (2603:1096:4:194::16) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AMBPR04MB11788:EE_
X-MS-PublicTrafficType: Email
client-request-id: bac28787-f0e3-4caf-99d0-d33485cc50c3
request-id: c9d822a7-99e1-4253-7b6c-08df574e0613
X-MS-Office365-Filtering-Correlation-Id: c9d822a7-99e1-4253-7b6c-08df574e0613
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|366016|19092799006|1800799024|11063799006|261009223027099003|921020|22082099003|18002099003|261021121427099003|261026140227099003|261102130727099003|56012099006|261102123227099003|261021123027099003|261022075727099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rtuWxR8lZswI7gPpaRtJVC9iymnDBwQ4riDmDjWPuQj070+12CUoKkowEGaS2YL1Y5NXOohtIWLRRhAnvIgeiI0HqS/eYd9I+ReIaB3skl+ae5PqVUPkyZUcykoriygN/I7SJ/XprxWunjN1K5S2REVixZzDGsysa7GrT1+ZttM0GBsd5BIOOY/+CiXrfP6GOZjcYrb/tbUwiBHwrPkfPbuocLUQgFQTMXJyGQJEy3hUFnr4BIGvpPAIDpxbRQlNQyq4xcpD/zOZTddw2jBfGE1O68F2aeG+i8pjuPWo7lw6XolUAHRh6IVCjHtDLIOoPEZSGQls31+tCCSf+QURvz7s2mztRk3WxOO4c0LDB+Kiysp1xiVhdkB1yq2ywzH5ZPPUUU46GDzguer8xgfJLdJE1iFZe56HnbNVjqePtPs1M5e8N3HWV1b+x4K0u5H1GXz+uxMgH8QJGT0xX/U1HUY2o/N/RZzw4nEV+6t5+K11A+YmOq5KryXRkqyRPF+mFgOgNKs7/ZAGSbZVA4RwJhvZ2ozY8mKDiuHO8Kif/XA6GODDsrlmp1KhU2QshAcWwiz7wumPEncp4nQPvKVVZ8uAfVBXuglnSF4DzkPoIl5MIFH53k6bfigQA8LlF0xe7r/32F5iEf9UWM62+FzTFpoC081NjDQu/1+0SVbw2WqavcJBs7pU/tFcV+deyvZjfv9AnVMjVNfUQDo6EWp/yA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(366016)(19092799006)(1800799024)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261102130727099003)(56012099006)(261102123227099003)(261021123027099003)(261022075727099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?64zwbHtoJw/FsMpwSpAiK6dWzUBYNlDYcKA57RJn9+ETfLguzbPVDVggHJuN?=
 =?us-ascii?Q?KPRCHEArWXCUx067nb1U/VKQ2XKyeUAelIt7zRrjTTgEiz60cvaBCA8VdWEg?=
 =?us-ascii?Q?ocPrE3B0oS9LLdBNXgFpQ3CEsWw7RRLfCHX6CXV3F1wG7NWILrSRM4nqSa0I?=
 =?us-ascii?Q?4FVBtti+jIS+BQN9bLjKxjBVpPn8iZYtPzitUfc0L9LaArbMv1w9BuF7f7yW?=
 =?us-ascii?Q?rAQbhPNyUstLqBl1ppFcpf+kCXMC4SAI/FmZC15dpLeBniphr8tjximoTgok?=
 =?us-ascii?Q?A6Ls5HlMo41xTPlAPi8rB62AH+GPnbPHASY5DRR1UMPwZsxNwNlE73hem4ha?=
 =?us-ascii?Q?kdvHtyOqNiQ4VXR9jFvortxm9QC4MmiLJ7Dg5Zm8QXJZY9UJpVx96XHHwRCX?=
 =?us-ascii?Q?RD/05CyA2kvRaoK/PHdm3nkxMeo7LxZ6HaOvO9bKk1m2BoRcgE/1jRzC0B/s?=
 =?us-ascii?Q?//l8T6FF+YuaVUThs9WxH9BkMhcfKIoQq/Cw27PJ/Vu99JpW1QHQyMvtgjMX?=
 =?us-ascii?Q?ej0nvU4kt1XkcCpucQ/LeB2OTJ7WCwJmJiHarjBn48VgAM+cA3OFeZQ8geX+?=
 =?us-ascii?Q?cxsC3o8619PueM8BTrq7cGAgBwZg8WwIZDASWzvx5ZwCgnm0SOVzk9R0huVV?=
 =?us-ascii?Q?lhH6TI+JsN/ygn5614Cy9fT2RSLLNYO9z93ZmOmKrfGf9YP/DfnzwI3iXBnV?=
 =?us-ascii?Q?wm3uBgjTWwq5BoJnOx7LAo+vLAdBEGcTeIX7CRaApaPOZtohLxAZUh7KU+EL?=
 =?us-ascii?Q?6O+gNia1knFBC17KiB1f8Aev6YRYhxqvUYi857+FdNfUdT+xahqVxl4xGpwh?=
 =?us-ascii?Q?nHA6WfrB/6uS0xCublUTIa1XJ3DYtqcWgEp2ILAwEQ7yDni3+KfKUcsPNVbZ?=
 =?us-ascii?Q?2m8JrTkCghv6Vyptk9T/QJbFrvqbgehEbyj2rf/tiTyFCumJ5YPkbB4JMWIz?=
 =?us-ascii?Q?NMhn6YBVfZFCq510xJRDXOhhUwWT6sWDLdWfRCseGtmtElh6sShNpVUTtxHq?=
 =?us-ascii?Q?vAFTH9DyMtb22Fvt+t0vJMTpk3kjQUTGyFeONsLhyiSS2nx8jfFDPBG6TU6L?=
 =?us-ascii?Q?Hi/rdj0v5IXd7gS3pCLZkHp7s132NZ6jyf36s3PgiCYDnBqLJxckMee7ORBi?=
 =?us-ascii?Q?CvEp82Qe3lqvCRaarRPgGFpTh+NFLYt7l7N5Rc89H0lA6UQuHDoV/oPplQij?=
 =?us-ascii?Q?G4KA7unPSw0OXzGygkXH1od0hXNCpyZZcXmsB0twG9NXUcUz+ea1Xvq0kBCv?=
 =?us-ascii?Q?VecO3SGGugmTkJzNuHC/RouPe9YEsLpsdTe2ySWBQKn3C9J3V3rYw6VapOn6?=
 =?us-ascii?Q?0PfRPxG2H6+0SbQJs6rh0ulcNM7yhPIaPLQN2Ra0f39FgfraPoqnnohlolOe?=
 =?us-ascii?Q?+n+E87ceJGbX66JiaPzYKfbHA/RkMZASkQBGFhJe8WIeVF8jfI9FU6zyA6ZY?=
 =?us-ascii?Q?miwEDi8y4QD4XT47rdjU/MHP3IDkFJg5YWZtoGE0YvKpzNwARsN0Wexr7P/a?=
 =?us-ascii?Q?tAXh+pBZLGrm4FxFGv2l+RfKLfPp4X83LplmzHWNfjSNLm23k4GB7yb2SPLJ?=
 =?us-ascii?Q?9oktiO8wT9SuRqkXZ+fZpYpJp3Q8X41CkDN0bCF0k/Zn9uFGz2i+2263m61i?=
 =?us-ascii?Q?vs1NojKLlYQFLn9yAmnHRMMupBEZbchQrR6RWwRJ2Pab49EKE2aaQ2EEA+os?=
 =?us-ascii?Q?U4NzPPQNplibal+mNsIdqkQ8HfItgefSdEqp1Ga85dXb597LIiNTFa+1EE8a?=
 =?us-ascii?Q?psUkz19shDXMhHKI10d6/09MZ7aB60ZVQ+IhDiyyf2q6p3c6vfTt?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9d822a7-99e1-4253-7b6c-08df574e0613
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:14:33.2118
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9fGJVuRZ6uhCRvJ3W5iWkHwRb11MqNyUMOgyoJ9fgf7d+iJgnQVP92qAgd+sVnY3PAv1FE2EF9Bad1eDBAoTJAMqE67NJhXmWdNzroGXdlGBRTlpV+Ha91gZYusNswJ6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB11788
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

The RSS table (RSST) still open-codes its own CBDR sequences for the
update and query operations, duplicating the logic that is now
provided by the generic ntmp_update_entry_by_id() and
ntmp_query_entry_by_id() helpers.

Add a set of table ops for the RSST, moving the packing of the group
values into the request buffer and the unpacking of the queried
groups into ntmp_rsst_pack_v0() and ntmp_rsst_unpack_v0(), and
register them in ntmp_table_ops(). With the ops in place, convert
ntmp_rsst_update_entry() and ntmp_rsst_query_entry() into thin
wrappers around the generic helpers.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 114 +++++++++-----------
 1 file changed, 51 insertions(+), 63 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 5d45de0f32550..6fc86c98eaf1d 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -347,6 +347,45 @@ static const struct ntmp_tbl_ops *ntmp_get_maft_ops(u8 version)
 	}
 }
 
+static void ntmp_rsst_pack_v0(const void *entry, void *buf, int access_method)
+{
+	struct rsst_req_update *req = buf;
+	const u32 *table = entry;
+
+	for (int i = 0; i < RSST_ENTRY_NUM; i++)
+		req->groups[i] = (u8)(table[i]);
+}
+
+static void ntmp_rsst_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const u8 *group = buf;
+	u32 *table = entry;
+
+	group += NTMP_ENTRY_ID_SIZE + RSST_STSE_DATA_SIZE(RSST_ENTRY_NUM);
+	for (int i = 0; i < RSST_ENTRY_NUM; i++)
+		table[i] = group[i];
+}
+
+static const struct ntmp_tbl_ops rsst_ops_v0 = {
+	.req_ua_len = sizeof(struct ntmp_req_by_eid) +
+		      RSST_CFGE_DATA_SIZE(RSST_ENTRY_NUM),
+	.resp_query_len = NTMP_ENTRY_ID_SIZE +
+			  RSST_CFGE_DATA_SIZE(RSST_ENTRY_NUM) +
+			  RSST_STSE_DATA_SIZE(RSST_ENTRY_NUM),
+	.pack = ntmp_rsst_pack_v0,
+	.unpack = ntmp_rsst_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_rsst_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &rsst_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static void ntmp_ipft_pack_v0(const void *entry, void *buf, int access_method)
 {
 	const struct ipft_entry_data *e = entry;
@@ -670,6 +709,8 @@ static const struct ntmp_tbl_ops *ntmp_table_ops(int tbl_id, u8 version)
 	switch (tbl_id) {
 	case NTMP_MAFT_ID:
 		return ntmp_get_maft_ops(version);
+	case NTMP_RSST_ID:
+		return ntmp_get_rsst_ops(version);
 	case NTMP_IPFT_ID:
 		return ntmp_get_ipft_ops(version);
 	case NTMP_FDBT_ID:
@@ -881,7 +922,8 @@ static int ntmp_query_entry_by_id(struct ntmp_user *user, int tbl_id,
 	}
 
 	/* For a few tables, the first field of their response data is not
-	 * entry_id, so skip the entry ID check.
+	 * entry_id or the table only has one entry, so skip the entry ID
+	 * check.
 	 */
 	if (!compare_eid)
 		goto unpack_resp_data;
@@ -997,82 +1039,28 @@ EXPORT_SYMBOL_GPL(ntmp_maft_delete_entry);
 int ntmp_rsst_update_entry(struct ntmp_user *user, const u32 *table,
 			   int count)
 {
-	struct rsst_req_update *req;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	int err, i;
+	u16 ua = NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU;
 
 	if (count != RSST_ENTRY_NUM)
 		/* HW only takes in a full 64 entry table */
 		return -EINVAL;
 
-	swcbd.size = struct_size(req, groups, count);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
-	if (err)
-		return err;
-
-	/* Set the request data buffer */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_RSST_ID], 0,
-			  NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU, 0);
-	for (i = 0; i < count; i++)
-		req->groups[i] = (u8)(table[i]);
-
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_RSST_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev, "Failed to update RSST entry, err: %pe\n",
-			ERR_PTR(err));
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_update_entry_by_id(user, NTMP_RSST_ID, 0,
+				       (const void *)table, ua, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_rsst_update_entry);
 
 int ntmp_rsst_query_entry(struct ntmp_user *user, u32 *table, int count)
 {
-	struct ntmp_req_by_eid *req;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	int err, i;
-	u8 *group;
-
 	if (count != RSST_ENTRY_NUM)
 		/* HW only takes in a full 64 entry table */
 		return -EINVAL;
 
-	swcbd.size = NTMP_ENTRY_ID_SIZE + RSST_STSE_DATA_SIZE(count) +
-		     RSST_CFGE_DATA_SIZE(count);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
-	if (err)
-		return err;
-
-	/* Set the request data buffer */
-	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_RSST_ID], 0, 0, 0);
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(sizeof(*req), swcbd.size),
-			      NTMP_RSST_ID, NTMP_CMD_QUERY, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err) {
-		dev_err(user->dev, "Failed to query RSST entry, err: %pe\n",
-			ERR_PTR(err));
-		goto unlock_cbdr;
-	}
-
-	group = (u8 *)req;
-	group += NTMP_ENTRY_ID_SIZE + RSST_STSE_DATA_SIZE(count);
-	for (i = 0; i < count; i++)
-		table[i] = group[i];
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	/* RSS table only has one entry, so setting compare_eid to true is
+	 * meaningless, so set it to false.
+	 */
+	return ntmp_query_entry_by_id(user, NTMP_RSST_ID, 0, (void *)table,
+				      0, false);
 }
 EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 
-- 
2.34.1


