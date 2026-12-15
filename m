Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04995606A321
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HHordfzj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWZT374Lz3cPb;
	Tue, 15 Dec 2026 20:14:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326049;
	cv=pass; b=i1zatmXpjLZoK6rENJ99EPAupsIOL/P0thMJrA76Y9eLe1oPbn6hnumDKSex0kLky5IkIYXpp9DxjCZxPoQtYTeEBORIBkZJC4LU7SELkeJAEQBrfc/T4DCyg5rnUoIuYuR8IR17mFRjS6fiZefg5st0k0amZgpTJFaLLj0MZ1hTz+dGlBFc1ACcIKzSHmCRMbNmaJvlPU5fJWT3sdrar8jz4oVsDl1e3QDkbTMpB6YuXpGYNGD5RKPJLM0DdKGoqfAxYy5qW+4Mg8cLwEcYk1bKF9wAeKwzOzZ0vWjpV32qwBSgu2UDd4p7slsanrsEAwnxj86WhBGfSou+lf2mfQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326049; c=relaxed/relaxed;
	bh=FqIeRLCM6U0DTUPTp9yeAVnI+o8R/nA32xRUghh8Vu0=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=TEwjqnzqRL9+MbofaSi2SpZLuZqK0DJBaGs+XR6fg/CjDx0dwHzfeF/P3z7M+hh9Xq/0dXMs1q1zVqEERcWyB7ZMoI03qOiHK1+fjpZoWuUcTLiPzuDs07p1yAifp7Jg/ByhkfRD4fLXwR0vC+QYxjTOp8G/4B9Drrth1BIW2B9ajVLlV2ZhsNASKsPQRUpPuzKnULM+P9mB9tYa6wJ6aQKxzq/yWSZnberg0Itx+eBeqiq4/UnA1rsNY0jnaxS/l52YVIxy0RzF1XJZ7GqSa/R31mcIcl8P0N8UPAj/a//hiOfgDC+tnnRbBbUsrbspcu5H5wzR4XS8DtNHCcHNbg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HHordfzj; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HHordfzj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazlp170120005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWZR6QvKz3cLj
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:14:07 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wTMdoBlqvhlOE9xNz9G62A7XQGiFlFawZC+zwqCOhPyedEYpcZ1jsHyeEaxtlfVHeciovo4JKqoDDRdIlcAcnNXmr3AU/D/nlk9OAju+g6r9va5+MzQwUQgQK0TVvrDtD+HaaOTXxk03dmPAOddkLtEiGJmY5aIoJei79+rNCJ0pUfVdVC1VFrT9xL7Xwd14rd9ddiP6+EbnSLBVFDeQx6RqrjpxYmQSt5XofITliFLddyWqhJtaItC2yDdYTdrnGpAoY2xzyOKuFdWQ+OCj+BDtg+VPlq0NZsxNHplk4n+lO0az4gBeVEJD8Vp380OgV2S0svGfVxpM6uqXNTHSIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FqIeRLCM6U0DTUPTp9yeAVnI+o8R/nA32xRUghh8Vu0=;
 b=oyF6fho9o9EbJZjItY6IL9hh6goxiAMgotdiowflk2peym8sluVePuQx95dKzJ8/Sb29xGYU9GbQQIF6/LH0vSIMhQ1ViVz5xaIgpNCVHmf5dPCsqp5gfkoCzX6lZzUpK6U/jZfYilEx/M3lj9o+fmjEWc3l2E9c5kx8pJmlm/ZhX390khKhOpmToCbXC2y811ivXk8/MHEpPOSXCYDhKjUa+m1GgHX23eUimqiXPUXB1F++m0HqWjuqWygZCz6bZvw0jrRjlwbkKL/yP7ZtJGXNufRy7PEvicF4Wyx9Co75XZuCaPICv7f/hbz58ZqytBE/VRgVbwe5c+iHFfiiGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FqIeRLCM6U0DTUPTp9yeAVnI+o8R/nA32xRUghh8Vu0=;
 b=HHordfzjq9yzn9EgcO7JCp2NFF0mVQ1SZ3W40McJjK+j9rFZExnvUgfLqMpVFhJC9PAKPLv9o0/QxZesijrTBBvXj21xtFSDYXXhdATHFWA6oo5IUqfoOiiON0SN8FRg/0V6BtWvb2bWU/x4xa8ckUikx842lsxaFKpYHd/Og0nybL4GmarhU5jg3uVMTjocFERTst0m+op9RtBjBXc3BTtYswoMhOgc2gmQxCkxDV/CSXfISCBjhEjvHT7pjTsDLRvJKL/nE84KpHbC5RrL39pCAPh8KETg3RmgFZRDnG75tfFzdlKYHQhzZ8L9mkRNb/y6KnV0eBmfn7nnJpbfKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AM9PR04MB8921.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:13:52 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:13:52 +0000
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
Subject: [PATCH v4 net-next 06/14] net: enetc: decouple ETT logical config from hardware wire format
Date: Tue, 15 Dec 2026 17:18:23 +0800
Message-Id: <20261215091831.3522881-7-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
References: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0007.apcprd02.prod.outlook.com
 (2603:1096:4:194::23) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AM9PR04MB8921:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3189e7ea-f497-41d3-922f-9b7f9b446542
request-id: 14205c2c-d094-4e90-43bf-08df5a8bbc69
X-MS-Office365-Filtering-Correlation-Id: 14205c2c-d094-4e90-43bf-08df5a8bbc69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|19092799006|22082099003|18002099003|921020|10067099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261102130727099003|261021123027099003|261026140227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	w29aV1bLldNldRf+2It59RN8gQgaXkNxVPk2oQy3aSGg1lwO1lGN3bhRn0CUmsDhUd0qh/TKQl2nwQOphrcr71VnVKG8zY9wDYV7B54NWfGOGtt7XTVZlJp3wpLUWWDHLLM+5GW7BFhMWzNf408ujTv86If3K4wEH5Emunqq9aWOC8doGNmq7ia681YBJTqCfQ8c1AuKTgg8T3kfAaQi+DRqpXYRW6DTKMOMUrfo+7GqQy886qWOR3C7bcva4HP/dl62q1rK9Tc3w28G5hnL1lW4KND3g2VpNqZVbwlc/HtD0RHNG+xV5yrO2qPCnXBPYtVZQc+ttFECkejrZ1d5i/seE0B4PDQMMaP2xOPV0JVQULO1MdWocAtJNMw3z4ydpS2bSFEAQ0wOfK5LW3fSjURgkpP+Snw3Gl1woVkvFm7McRNlxzKekj+gNSGToaIFuCn24Kp8c2FQe2P7QfwXIBLRC6MLURpBrW0KbFXRJRTa8uATdgVBqhLFrLUvUagII+bHhaWLDFy975RNUhaCYjSL1flrNzhQtLOdWOO9yUCR9DE9lhlkdBE2mRpEilp2poffnvcmeE4nSb3oQ/dIYh+NK8h+PkO2PRDTPWZ/ol/smqwF3PRF7SPkwwpZBNrn+FBVR+Rx7C1+fsAsQ3O006BJu5nwvvN1kRfj39JSfZswe8pYiA4h+FNIoX1NioX79wgbKGdUn+LOEREYV05X9Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102130727099003)(261021123027099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6IZNnt4AXJb7xwr+NfuVDgHV9gBYHF84R3KJw4/IgmKcuP/O0J/tI0nnNzWH?=
 =?us-ascii?Q?KbtFCjStxxr0diMSdKpf7KqkZuDzf9txzSkzI71m1aHB6brfo0R7N22XXf3Y?=
 =?us-ascii?Q?RlZ/hf7zLdGHy5izgLVO/gX7eNncbG44pL0O9wHB3o9Jr8ozzEgjV6SXIN9G?=
 =?us-ascii?Q?3JSPIekj00COtqNuNkfzA5PZE0YHJmJbtrG+vfdKlIIw98+F90/QhRgcNRda?=
 =?us-ascii?Q?GD4M1KpihiIZqq9P+wUjk3rsoY1iJP2TQkHYKx+b+qvwCxk4O0ZElbYcwXxm?=
 =?us-ascii?Q?cs7ppDgUFhRUs1OPocyuywBLUysB0CfS6By44w+Q03PtLQ66iXwvkfS2kZal?=
 =?us-ascii?Q?9B3tPi6L98MzZ4DV+dWCSOc4sNyxFC8Ndh/9DHHDvfwVFl8lH5fuX+DDCOSZ?=
 =?us-ascii?Q?a7fcRtCJtdDBSOQ2CWAQlYi/ms+BJDrfrxbZiv64nBi5q7xQYJfQCQVDYDQK?=
 =?us-ascii?Q?UHfcVCIhK1qlASYhJVHoxvfPSzMu2GERCBO79mUWE0udbcW5aIYzNQtmGZ2P?=
 =?us-ascii?Q?ScwHKQYQeWfrjNbvqQ9DpE18nsA0RMaDIHkqr6xY+f5mv5aFbgFYgkq2jqj0?=
 =?us-ascii?Q?6ndInETd4YJOufSXW43ZNxUZ3DUWYtxja9IbyvJvLJzxCd2jRHeJtUx+Kypq?=
 =?us-ascii?Q?qnwT94SkagH63h1doQEEJZLVp6NE92kYk0v+LxPC5/k+AMMbq+tu3V12Sre2?=
 =?us-ascii?Q?7cKmVMZIgx/JjS9gwac1BwSCEZ24QNyfA4/pKRKu5eaeaOffwYjQwH3s+1Gx?=
 =?us-ascii?Q?m0IvZFu326ESNlLbSKvCuv0iF2IMmA13yW/lMcvHT61z3pdw/0k5vVwXsDuk?=
 =?us-ascii?Q?dvzHxV5jOkbbq6Zb9UKzOWN75PNYFQVNXyv4uEngFrXnkQwgz8fg4t/r7yed?=
 =?us-ascii?Q?+WIFOux+GfbWDdgSC4n2B4zLNRmO6YrMF044IHqoTY2ScigyTTcsiMsQdoAB?=
 =?us-ascii?Q?trGe+DxYTS50qrfi814vuZHjMjxuTysHa7HXUigPuPtMXNqSWRrbDNTkeIAj?=
 =?us-ascii?Q?Mq0XFaDI2YU6CXBZM+WnSlgCvhZ6vwnhoLfFPBuXyTiRuBepzNvTU5cwV1+q?=
 =?us-ascii?Q?JhjP9PuWvoOOmohIc4TJwS5le+7J/Gwhc7reNaJ8FfK4PkIQQA2+p2NU/SSL?=
 =?us-ascii?Q?3HWG4gYvbwm3aLY7d6DiBEsSmRpI8MNWAuD+Nd2M8p2ttWxTM4IIaC2jX1Vo?=
 =?us-ascii?Q?M4UANNoH0MS9lqWXaXgDQysmKxB2PW+M3Vl1V+A6iEksL38IxO2uvleK/jC9?=
 =?us-ascii?Q?YsiGm8WPhDzRvpRaMdWrzzPGnF9bZDUw3lLi1YaX524as9CZrZy1r3htYfCL?=
 =?us-ascii?Q?elNyXz45XeFJS1mSj8RJVBWK6XMlFIERusYpCIuZj9EwIPoEsTCWUdfIL1cF?=
 =?us-ascii?Q?+NbnU5UxBeAjPAo3mRAW7UHGAjjLeKd6+fvlKFi66uW6HNm+qG3OsAKe2d3U?=
 =?us-ascii?Q?1Seqka39YqS1nfcSV9mh9bfkcjTAXglZB6RESo1tg3RqPdR7STresoSihUd0?=
 =?us-ascii?Q?fzWzTb4WmT0cPC8YVsDlGIpCWJD7pVEfHG3sYL1RYv2R0Rn7/FG+ApN8JEiW?=
 =?us-ascii?Q?UZzll8YmvdhY/PcF+PHj/b1oH7uaSzZtxLqDgWmT0KQtp3JIsigtiB/Kheb7?=
 =?us-ascii?Q?k/r4DoquxRTlIlwGdMf766p+PDRBwDlEHarVUWSCcIUpas+kzYjbetljKfhR?=
 =?us-ascii?Q?gOF76+gHYwyHn+g2pDNBt8m9NaLsdx9VuQ8xEd1vUEU0S2OF27TKleOl6KDf?=
 =?us-ascii?Q?4WWvIE0fH3UPwziigaY95P0VuqqcJM368enUsa6YY72VtOCjIGaG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14205c2c-d094-4e90-43bf-08df5a8bbc69
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:13:51.9731
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L7tUNKDlD0omC1Y/VDsphXRM2YWkdMFZ+yzsXtGnXHvhZomKfdolZ2aevaZUVBnpXBksozTtLXAuRL3N660/W42c/6fQMDmxwGvgje6F6ZiOj8zwl0fdYCrElTqq7NCb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8921
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement ETT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
ett_cfge_data is the hardware CFGE structure, so callers must know the
wire format and open-code endianness conversions. This interface is
hard to extend: once a new version changes the buffer layout or size,
updating the callers becomes cumbersome.

Add a version-agnostic struct ett_entry_data that uses native CPU types
and also carries the entry ID, and move the wire structure into
ntmp_private.h to keep it internal to the NTMP layer. Add a struct
ntmp_tbl_ops instance holding the buffer size and a pack() callback, and
select it via ntmp_get_ett_ops(), following the MAFT, IPFT, FDBT and VFT
tables.

Reshape the ETT interface around the logical config. ntmp_ett_add_entry()
and ntmp_ett_update_entry() now take a struct ett_entry_data pointer
instead of an entry ID and a separate cfge pointer.

A future version can then be added within the NTMP layer by providing
its wire structure, pack helper and ops instance. Callers may still need
small adjustments, but they no longer deal with the wire format or
endianness.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              | 23 +++---
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 80 ++++++++++++++-----
 .../ethernet/freescale/enetc/ntmp_private.h   |  9 +++
 include/linux/fsl/ntmp.h                      | 23 +++---
 4 files changed, 92 insertions(+), 43 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index ce29b586f3c13..1ac6ec0087aa0 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -1251,16 +1251,17 @@ static void netc_switch_get_ip_revision(struct netc_switch *priv)
 	priv->revision = FIELD_GET(IPBRR0_IP_REV, val);
 }
 
-static void netc_init_ett_cfge(struct ett_cfge_data *cfge,
-			       bool untagged, u32 ect_eid)
+static void netc_init_ett_entry(struct ett_entry_data *entry, bool untagged,
+				u32 ett_eid, u32 ect_eid)
 {
 	u32 vuda_sqta = FMTEID_VUDA_SQTA;
 	u16 efm_cfg = 0;
 
+	entry->entry_id = ett_eid;
 	if (ect_eid != NTMP_NULL_ENTRY_ID) {
 		/* Increase egress frame counter */
 		efm_cfg |= FIELD_PREP(ETT_ECA, ETT_ECA_INC);
-		cfge->ec_eid = cpu_to_le32(ect_eid);
+		entry->ec_eid = ect_eid;
 	}
 
 	/* If egress rule is VLAN untagged */
@@ -1272,30 +1273,30 @@ static void netc_init_ett_cfge(struct ett_cfge_data *cfge,
 				      ETT_FRM_LEN_DEL_VLAN);
 	}
 
-	cfge->efm_eid = cpu_to_le32(vuda_sqta);
-	cfge->efm_cfg = cpu_to_le16(efm_cfg);
+	entry->efm_eid = vuda_sqta;
+	entry->efm_cfg = efm_cfg;
 }
 
 static int netc_add_ett_entry(struct netc_switch *priv, bool untagged,
 			      u32 ett_eid, u32 ect_eid)
 {
 	struct ntmp_user *ntmp = &priv->ntmp;
-	struct ett_cfge_data cfge = {};
+	struct ett_entry_data entry = {};
 
-	netc_init_ett_cfge(&cfge, untagged, ect_eid);
+	netc_init_ett_entry(&entry, untagged, ett_eid, ect_eid);
 
-	return ntmp_ett_add_entry(ntmp, ett_eid, &cfge);
+	return ntmp_ett_add_entry(ntmp, &entry);
 }
 
 static int netc_update_ett_entry(struct netc_switch *priv, bool untagged,
 				 u32 ett_eid, u32 ect_eid)
 {
 	struct ntmp_user *ntmp = &priv->ntmp;
-	struct ett_cfge_data cfge = {};
+	struct ett_entry_data entry = {};
 
-	netc_init_ett_cfge(&cfge, untagged, ect_eid);
+	netc_init_ett_entry(&entry, untagged, ett_eid, ect_eid);
 
-	return ntmp_ett_update_entry(ntmp, ett_eid, &cfge);
+	return ntmp_ett_update_entry(ntmp, &entry);
 }
 
 static int netc_add_ett_group_entries(struct netc_switch *priv,
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 69998b744035a..5ecd47f54511d 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -580,6 +580,34 @@ static const struct ntmp_tbl_ops *ntmp_get_vft_ops(u8 version)
 	}
 }
 
+static void ntmp_ett_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct ett_entry_data *_entry = entry;
+	struct ett_req_ua *req = buf;
+	struct ett_cfge_data *cfge = &req->cfge;
+
+	cfge->efm_cfg = cpu_to_le16(_entry->efm_cfg);
+	cfge->efm_data_len = cpu_to_le16(_entry->efm_data_len);
+	cfge->efm_eid = cpu_to_le32(_entry->efm_eid);
+	cfge->ec_eid = cpu_to_le32(_entry->ec_eid);
+	cfge->esqa_tgt_eid = cpu_to_le32(_entry->esqa_tgt_eid);
+}
+
+static const struct ntmp_tbl_ops ett_ops_v0 = {
+	.req_ua_len = sizeof(struct ett_req_ua),
+	.pack = ntmp_ett_pack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_ett_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &ett_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -1403,33 +1431,39 @@ EXPORT_SYMBOL_GPL(ntmp_vft_delete_entry);
  * ntmp_ett_set_entry - add a new entry to the egress treatment table or
  * update the configuration element data of the specified entry
  * @user: target ntmp_user struct
- * @entry_id: entry ID
  * @cmd: command type, NTMP_CMD_ADD or NTMP_CMD_UPDATE
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id selects the entry and the
+ * configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_ett_set_entry(struct ntmp_user *user, u32 entry_id,
-			      int cmd, const struct ett_cfge_data *cfge)
+static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
+			      const struct ett_entry_data *entry)
 {
+	u8 version = user->tbl_ver[NTMP_ETT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
-	struct ett_req_ua *req;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	int err;
 
 	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
 		return -EINVAL;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_ett_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_ETT_ID], 0,
-			  NTMP_GEN_UA_CFGEU, entry_id);
-	req->cfge = *cfge;
+	ntmp_fill_crd_eid(buf, version, 0, NTMP_GEN_UA_CFGEU,
+			  entry->entry_id);
+	ops->pack(entry, buf, 0);
 
 	/* Request header */
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
@@ -1445,20 +1479,21 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, u32 entry_id,
 /**
  * ntmp_ett_add_entry - add a new entry to the egress treatment table
  * @user: target ntmp_user struct
- * @entry_id: entry ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id is the entry ID and the
+ * configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_ett_add_entry(struct ntmp_user *user, u32 entry_id,
-		       const struct ett_cfge_data *cfge)
+int ntmp_ett_add_entry(struct ntmp_user *user,
+		       const struct ett_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_ett_set_entry(user, entry_id, NTMP_CMD_ADD, cfge);
+	err = ntmp_ett_set_entry(user, NTMP_CMD_ADD, entry);
 	if (err)
 		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry_id, ERR_PTR(err));
+			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
+			ERR_PTR(err));
 
 	return err;
 }
@@ -1468,21 +1503,22 @@ EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
  * ntmp_ett_update_entry - update the configuration element data of the
  * specified entry
  * @user: target ntmp_user struct
- * @entry_id: entry ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id selects the entry and the
+ * configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_ett_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct ett_cfge_data *cfge)
+int ntmp_ett_update_entry(struct ntmp_user *user,
+			  const struct ett_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_ett_set_entry(user, entry_id, NTMP_CMD_UPDATE, cfge);
+	err = ntmp_ett_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry_id, ERR_PTR(err));
+			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
+			ERR_PTR(err));
 
 	return err;
 }
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index d75cde81f81cf..710ab88560c7d 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -333,6 +333,15 @@ struct vft_resp_query {
 	struct vft_cfge_data cfge;
 };
 
+/* Egress Treatment Table Configuration Element Data */
+struct ett_cfge_data {
+	__le16 efm_cfg;
+	__le16 efm_data_len;
+	__le32 efm_eid;
+	__le32 ec_eid;
+	__le32 esqa_tgt_eid;
+};
+
 /* Egress Treatment Table Request Data Buffer Format of Update and Add
  * actions
  */
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 202fd49ac8933..23a612ec0b969 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -222,8 +222,11 @@ struct vft_entry_data {
 	u32 et_eid;
 };
 
-struct ett_cfge_data {
-	__le16 efm_cfg;
+struct ett_entry_data {
+	u32 entry_id;
+
+	/* CFGE_DATA */
+	u16 efm_cfg;
 #define ETT_EFM_MODE		GENMASK(1, 0)
 #define ETT_ESQA		GENMASK(5, 4)
 #define ETT_ECA			GENMASK(8, 6)
@@ -232,11 +235,11 @@ struct ett_cfge_data {
 #define ETT_FRM_LEN_DEL_VLAN	0x7c
 #define ETT_FRM_LEN_DEL_RTAG	0x7a
 #define ETT_FRM_LEN_DEL_VLAN_RTAG	0x76
-	__le16 efm_data_len;
+	u16 efm_data_len;
 #define ETT_EFM_DATA_LEN	GENMASK(10, 0)
-	__le32 efm_eid;
-	__le32 ec_eid;
-	__le32 esqa_tgt_eid;
+	u32 efm_eid;
+	u32 ec_eid;
+	u32 esqa_tgt_eid;
 };
 
 struct bpt_bpse_data {
@@ -310,10 +313,10 @@ int ntmp_vft_add_entry(struct ntmp_user *user,
 int ntmp_vft_update_entry(struct ntmp_user *user,
 			  struct vft_entry_data *entry);
 int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid);
-int ntmp_ett_add_entry(struct ntmp_user *user, u32 entry_id,
-		       const struct ett_cfge_data *cfge);
-int ntmp_ett_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct ett_cfge_data *cfge);
+int ntmp_ett_add_entry(struct ntmp_user *user,
+		       const struct ett_entry_data *entry);
+int ntmp_ett_update_entry(struct ntmp_user *user,
+			  const struct ett_entry_data *entry);
 int ntmp_ett_delete_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
-- 
2.34.1


