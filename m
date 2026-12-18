Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F07606A6B0
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jggeOLAy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCDw32ypz3c47;
	Fri, 18 Dec 2026 14:04:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797563088;
	cv=pass; b=BlOSwyEW89l+JZL+boIli4OiDyrZAoYup0x5CfSj7kKfyolPLi4UAEXN2KXdw9HlllIy5DCsO/5P/qmdB05gJJwrLc/y4brIyLUcBjAYneEnDlhvTyOv0rSTKqwmr0n7xc2fqDvkOH86EdjFLHO6fDTwqPguy1hKyONjVFWREr06Y2HrtuO4NWFS6bqm3osWUmqp3fSIyrs79LCmxr3BIJsLljh3iJwX5a5xdJxBn5ZqkABl1r1B0AYRgl1k7TOEH5jtoO9Ar2MiAy7bVyT5GEnYUwzJYCseWrvRCaLg+TWi2VIHs1jov3EZfN64ncwMLh0o6oNpuk5pEHa7ttEYpQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797563088; c=relaxed/relaxed;
	bh=lewZX0W5fTfCnxoxfzXg2ReaJVVVVY2l8TrkOsQtv4s=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=ZNW+B1NqFgUMJPORyW2ZF/HzT41tULsYYPD7bd3QLu+JxEtNNfkCS1yNawWF3Hm4mqkZcKxXDezDswul01h8OTuiSXp/LZEGB5/hlSS5eHB+Nepo31n0r5LcqeatcM81G1pXdOhfuDD8TEnJ8hiwsDL3aiJ5y9J04/7DAEkBD9oB1Jo+TcNaGKxP3G+iyzvhcM6Ji2GMscPFGVVGEY2mo08I9mas4m16UNEe6irR0nX5a1J54xi2r9LPc7oRCUspNmmC8YdAYC3laCuu1rqM4OlXAO6kAdXecsR/Q/NFl/iLeJq4z4/cQJazJfZ+Az3IK8PiiZylorjWXVh4fFSQeQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jggeOLAy; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jggeOLAy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCDv3C3Qz3c2C
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:04:47 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wg6shYv7UtQj5QESIg66/GK1PNXZp0RbtscBMxaQMc8/sOCZ9i8FKR5COLGi0EX5eHdoXOtwbdi2C8Xfo6MNar2nuWgcP2p1yjZyQUCOxeXFs7qXCvoFZxLu0iR6bggRJvDB2cl2qW3ia1gs5Q6FBDvFFEXNNOL7fbsvYa2nJojO9lWAqUPkAyQxojHHAUBaLxgfio/+uogsRIex/BfknCYgWwjjJtlwYw0t+cqNQfTz8b4Kpqqfw8GOIEvovwTRTkOitSGsg9tC6qlZx4o9NX/icjAvPYyngZT5rzE6b2FINcXttU/hL7893S0w1BkZdDChswoamNX0/4J2inplrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lewZX0W5fTfCnxoxfzXg2ReaJVVVVY2l8TrkOsQtv4s=;
 b=QVw4wp6EfWmFx1S+RSMc8ESG5ab+CQixWm4qKfDU/1b2WsGcFAyRVf8/bgWeWZGgjQrDFlSSYf3vmtwxwVd+RKZIGanlNoZbUI37zGQ3lpdi7LavT78Xxqc9ROArNk5E1NIwI5DXjgMuaMKtDFg/jJvQpvbvUJCxjPdsaXosVAwmPCWiZvxwdB/5XXwN6zEMldOej0iI6msygiRq8VHmB5zKkf5gsiV0Jaz4CCZuR3urIkrWhUs57fiY9pRJu39XDau+hiM2EsKXL/3qqicE8YwoiQe9auEFEj6vjFFTLQ2L3enm4V/4Ydrc4Vz7DXK0sFp7KHf27M9Y+BsLkHzvoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lewZX0W5fTfCnxoxfzXg2ReaJVVVVY2l8TrkOsQtv4s=;
 b=jggeOLAydD+wG/uAqb49qbaMYV5AcT8HgtGg0RsaKAHQxIxQ5oPDr7MoOOsokPmraUDhhLV07ZoUDKDRZOdUfv3qk0kRls0U++jMLih446C08xq1dsP7O8hhwAONNW/BQbZ+5Yf3/Jz4Mm/Y4wTNE3JWhlbxFQaTNW6sc5cWgwWrGrOdVEnB8JUWSkxBwxHyfn5c6qMB++ZrcCfk734di+XRWz4mhf2NjIwHtJoZRIINlXlzK0LoP/5Q5lL18Ms41fEUmeWX0OShUU93sMDL28PeTc3lIDA1jxM4Lp1HNsDa57KujQiItR1cWyGmXILtCrdvmtOb9ZdDXGGv8V7bUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by BR0PR04MB494131.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:04:32 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:04:32 +0000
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
Subject: [PATCH v5 net-next 08/14] net: enetc: add generic ntmp_add_entry_by_id() helper
Date: Fri, 18 Dec 2026 11:08:35 +0800
Message-Id: <20261218030841.2664848-9-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SGAP274CA0009.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::21)
 To VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|BR0PR04MB494131:EE_
X-MS-PublicTrafficType: Email
client-request-id: 784cb39d-3cd2-484d-ad58-8c6c00a29e6a
request-id: a2979a43-a502-489d-a1d6-08df5cb3a344
X-MS-Office365-Filtering-Correlation-Id: a2979a43-a502-489d-a1d6-08df5cb3a344
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|376014|7416014|23010399003|1800799024|921020|10067099003|6133799003|11063799006|18002099003|22082099003|56012099006|261028144727099003|261021135927099003|261009223027099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261022115727099003|261102123227099003|261021130227099003|261026130827099003|261022113327099003|261102130727099003;
X-Microsoft-Antispam-Message-Info:
	i1yTT1JXs21adOQF2loUFVhEiSSIQzGsqOiBGLJk9HNVnXWl0WtYhD9I3HA24Hr9FwKW2pDLhHLrRLOB8G0wppDuYEvwWghS0MK53/UA4jqC4wR2SuL1bheT9bv/xNuzwu2Q9mChenSdgKSe543cF/SJbPSN+/xiAodjue3Z5eKRl1rTvsak4epmBonOQGxpmAa656XrTwFtrRXNwVoAETSbNaA/3NCPRs6PxA7CPOVaO+X+1/iRS1eSsK40awkeSk4vfbufocg/43K6ywEPkb+T1351GA0QV2CVndTXr5XQP0ZvfdHYbQiDnjBrdrX5NF3Lxoi2H4c70E3yDKmMCvmpzAk5tZxsJ2UTbzFlesOoHV7qqbqP31302pZ5d/cX/ZqKE2tWh/JDBtGjQUa58jsUWbmjnW8NwvmGcwzmNK/e+WVYyPGs1LBotQHo2NYG8UdJwj35SN4FjfQPu15Agr5Xw0v6EESH/eOBuvZyQUaD7NFXUFWdHJ7xajEIAgOQ6uHpHkBjVgQXcYND68dMkFts2DUoQPHNnbHgjRw5oRaJnm+9GKH4mqp6JtkZFNGHNvfk4A0YkrUUk4RKFj8VKUh+pKl9Gx+5g6K4Il8KGyg+CIES/IuNl8q8E6PPdeBvpArXuTa8f2Vi2bWxns7WLMpRgr01MxGwrmJuRnrKqy7IYgNuzm8IheZrQEozT5thwmrk+82IjpkHlRiFY29sEw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(376014)(7416014)(23010399003)(1800799024)(921020)(10067099003)(6133799003)(11063799006)(18002099003)(22082099003)(56012099006)(261028144727099003)(261021135927099003)(261009223027099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022115727099003)(261102123227099003)(261021130227099003)(261026130827099003)(261022113327099003)(261102130727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?TSvM8VQ6N8kzgnjtbWmF5zuXHcClB/I9HfhQD1955AZrRPSp6hBvq7X5mZvp?=
 =?us-ascii?Q?YBWR15SOU0Q/eaIYp6/4jLi0bWzbhSRVaBOSXHHOmQc2Pr8PBhXG8ffXaQgS?=
 =?us-ascii?Q?gQQE68DKfQFPIjOLkYfPHnNZV6ohWcRcaJjdptotgANkc/wTwji228yLnHw/?=
 =?us-ascii?Q?lYL1ZM/kz7It1cIcj6MzeqqZp4YOCB26i47Fdq7aappGGc7XeufSv+JXPbSk?=
 =?us-ascii?Q?PHO4GeYITqRbx+p41Bljjv4huFw6nCzrOwH3Be+2FW4QJbHJrbJsAJz3zmE2?=
 =?us-ascii?Q?903N40mqdXiuePPm8IE6AFNcp8wl00b1YqAP9mD+vwRcgNdWg+GlPY06fy4I?=
 =?us-ascii?Q?nKLqWhGmf5MDOq8NK8ANAemz18rYfMq6ThVhRx5g1NdaPYKvPq8DyyH3fp2J?=
 =?us-ascii?Q?XjDGFGkA8MT4q8eE7X4y3hXXlr/j6sWz58wnttpjqrTlMVQ3xh6JGxZK5Xox?=
 =?us-ascii?Q?gJF7nzOqgAeXXYhFrGCUSHHxn/lFMhiLAQq8V9CECcoALz3445Yx9d90J8rP?=
 =?us-ascii?Q?fxIWa5dTIzqoJgdsF8/4PWuPVaYTi4X64FSDXnmMN+l4CBIWxDk8wbw/MPo5?=
 =?us-ascii?Q?jjxejZ7NNYDDLuAdC2q8xQloJBlhFHrRWJdRHJAVY30kTvuLd8K13yUlTK/u?=
 =?us-ascii?Q?tFVgBS//NJYHZ8UWjAn0Zkph1mhHa8sQKqsqBUCyeXnqPqk8VARhi90o7K/j?=
 =?us-ascii?Q?gqKWUKawjoDX7hgWjV09WdGR/EK6MOmdsK9Rbwl42tjBl/HN2fv3GGNnXPXB?=
 =?us-ascii?Q?WlrFteuubtqfGb4sLbdBJihbR3niWQRnVZejtelIHfFatHt96OTQuqa7Fc0a?=
 =?us-ascii?Q?PPVxPlfie2w0ctgBgfRjghScjFxBpornJcqpK1Z6np+1D/7EwRVzZ7t1kspc?=
 =?us-ascii?Q?nXLwcDYBBGdhrKMWU6ifJAjX0vBlGf5WyZD78Gg6AA0DUfcmWEcXqxKcvPOg?=
 =?us-ascii?Q?7dxrS2tEK2I8HdL1X7xW57HYhQGvX3LqmqhHmwWnQzgU60POdlupZPYxZDr8?=
 =?us-ascii?Q?Bk2mW5TSCinm1gw6XWMSnUHQcQXCd0WHLfmvGudJluxEB6IfXjbF+G7YbCqe?=
 =?us-ascii?Q?1nh6kl4IfnLVhU+h+rmm2NHKSvXUTERKQCh6yL3cjT+xyIWTBCFz+Ata5cRO?=
 =?us-ascii?Q?coSdtnJnRGhqG4DhrsXM+H323clewtOezQ/ooFrENlH48iQihyHf/pqGmuKU?=
 =?us-ascii?Q?dVncI49UWJhhmhnVxmsyumRrdI22gcZD2DYjuiBCcC7L4bjIEyvzTGC1lrMN?=
 =?us-ascii?Q?9gqWB1a5d0sXZz6qdlgmOfi6QIxdeuV3uRVMrkMT86yY/ccYt3lt4Bb7L5jn?=
 =?us-ascii?Q?YVmDRnhTji9K3bdGXzQcpP44fUaa1mjNmBhVa9pmE/YrwDJVALAwTc1TEMtJ?=
 =?us-ascii?Q?bTWcaRCSwURgRPQUKgTgET87E1/cJooMU0m79Z0H3Iaz34Q/nv43mR4GbdJX?=
 =?us-ascii?Q?mC4ucmzlkoqK7zGOJ8UXZwlcWoQN2yjr075mlZG+AqAc1ccMSM2NFAFRDvpC?=
 =?us-ascii?Q?oXYxNBqudJ4mzZeBk0I+gp54aSuHR/eJpgT7BTmFgmuu7pPFy5b9v0roAt0B?=
 =?us-ascii?Q?Hja7w2v3NehemEld1tmzgjvO8Ue1xjuJt5XRkvx2NnLjuPxfTaNMObXPyCeN?=
 =?us-ascii?Q?z9pIFEC9QHUI6J8bVI3TMYOywLzxt3oEnWl6XSisi0bdBw4jtlG+qrLToyTj?=
 =?us-ascii?Q?LlX/prrMuHYQq8eG6ValOk8/8Z33ooSY4guUh1B9IRx+Li3VgkmC18mpNc4u?=
 =?us-ascii?Q?zqyOBbomNehOuqNkpJ/8HpDknso9vJsZLa9HWctujYHKLkNmMCRd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2979a43-a502-489d-a1d6-08df5cb3a344
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:04:31.9640
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DbbFuPG43jXUx3mZlqGx9cFTKUBwcZnMEM+7Ujhi4w1pit83Ij5Ick1gLRzlQyVA1QE72zeGa5yOg90MoWs++YPwkL5jCnbbDZWbWUbtUGK7qOGS9EhLlND9ShWs8G2G
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB494131
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Some NTMP tables have their entry IDs allocated by software, and adding
a new entry to them follows the same logic: look up the table ops,
allocate the request buffer, fill the common request data and header,
then issue the add command over a CBDR. Adding such a table today means
duplicating this boilerplate.

Introduce ntmp_add_entry_by_id() to factor out this common logic, along
with ntmp_table_ops() to select the table ops by table ID. The update
actions are passed in so callers can request the needed element updates.

Convert the MAFT and ETT add paths to use the new helper. More tables
will reuse it later.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 185 +++++++++++---------
 include/linux/fsl/ntmp.h                    |   3 +-
 2 files changed, 100 insertions(+), 88 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 1a33d88a94876..ddb97f6009e51 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -640,6 +640,76 @@ static const struct ntmp_tbl_ops *ntmp_get_bpt_ops(u8 version)
 	}
 }
 
+static const struct ntmp_tbl_ops *ntmp_table_ops(int tbl_id, u8 version)
+{
+	switch (tbl_id) {
+	case NTMP_MAFT_ID:
+		return ntmp_get_maft_ops(version);
+	case NTMP_IPFT_ID:
+		return ntmp_get_ipft_ops(version);
+	case NTMP_FDBT_ID:
+		return ntmp_get_fdbt_ops(version);
+	case NTMP_VFT_ID:
+		return ntmp_get_vft_ops(version);
+	case NTMP_ETT_ID:
+		return ntmp_get_ett_ops(version);
+	case NTMP_BPT_ID:
+		return ntmp_get_bpt_ops(version);
+	default:
+		return NULL;
+	}
+}
+
+/**
+ * ntmp_add_entry_by_id - add a new entry to a table whose entry ID is
+ * allocated by software
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry_id: the software-allocated entry ID
+ * @entry: the logical entry data to be packed into the request buffer
+ * @ua: update actions applied to the entry, 0 if none
+ *
+ * A generic helper for tables that add a new entry with a software-allocated
+ * entry ID. It looks up the table ops for the current version, allocates the
+ * request buffer, packs the entry data and issues the add command over a CBDR.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+static int ntmp_add_entry_by_id(struct ntmp_user *user, int tbl_id,
+				u32 entry_id, const void *entry, u16 ua)
+{
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
+	union netc_cbd cbd;
+	void *buf;
+	int err;
+
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
+
+	ntmp_fill_crd_eid(buf, version, 0, ua, entry_id);
+	ops->pack(entry, buf, NTMP_AM_ENTRY_ID);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(ops->req_ua_len, 0),
+			      tbl_id, NTMP_CMD_ADD, NTMP_AM_ENTRY_ID);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err)
+		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
+			ntmp_table_name(tbl_id), entry_id, ERR_PTR(err));
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -714,41 +784,11 @@ static int ntmp_query_entry_by_id(struct netc_cbdr *cbdr, int tbl_id,
 	return 0;
 }
 
-int ntmp_maft_add_entry(struct ntmp_user *user, struct maft_entry_data *entry)
+int ntmp_maft_add_entry(struct ntmp_user *user,
+			const struct maft_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_MAFT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	int err;
-
-	ops = ntmp_get_maft_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->req_ua_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Set mac address filter table request data buffer */
-	ntmp_fill_crd_eid(buf, version, 0, 0, entry->entry_id);
-	ops->pack(entry, buf, 0);
-
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_MAFT_ID, NTMP_CMD_ADD, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_MAFT_ID), entry->entry_id,
-			ERR_PTR(err));
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_add_entry_by_id(user, NTMP_MAFT_ID, entry->entry_id,
+				    (const void *)entry, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_maft_add_entry);
 
@@ -1460,17 +1500,32 @@ int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid)
 EXPORT_SYMBOL_GPL(ntmp_vft_delete_entry);
 
 /**
- * ntmp_ett_set_entry - add a new entry to the egress treatment table or
- * update the configuration element data of the specified entry
+ * ntmp_ett_add_entry - add a new entry to the egress treatment table
  * @user: target ntmp_user struct
- * @cmd: command type, NTMP_CMD_ADD or NTMP_CMD_UPDATE
- * @entry: the entry data, entry->entry_id selects the entry and the
+ * @entry: the entry data, entry->entry_id is the entry ID and the
  * configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
-			      const struct ett_entry_data *entry)
+int ntmp_ett_add_entry(struct ntmp_user *user,
+		       const struct ett_entry_data *entry)
+{
+	return ntmp_add_entry_by_id(user, NTMP_ETT_ID, entry->entry_id,
+				    (const void *)entry, NTMP_GEN_UA_CFGEU);
+}
+EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
+
+/**
+ * ntmp_ett_update_entry - update the configuration element data of the
+ * specified entry
+ * @user: target ntmp_user struct
+ * @entry: the entry data, entry->entry_id selects the entry and the
+ * configuration element data provides the new values
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+int ntmp_ett_update_entry(struct ntmp_user *user,
+			  const struct ett_entry_data *entry)
 {
 	u8 version = user->tbl_ver[NTMP_ETT_ID];
 	const struct ntmp_tbl_ops *ops;
@@ -1480,9 +1535,6 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
 	void *buf;
 	int err;
 
-	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
-		return -EINVAL;
-
 	ops = ntmp_get_ett_ops(version);
 	if (!ops)
 		return -EOPNOTSUPP;
@@ -1499,59 +1551,18 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
 
 	/* Request header */
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_ETT_ID, cmd, NTMP_AM_ENTRY_ID);
+			      NTMP_ETT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
-}
-
-/**
- * ntmp_ett_add_entry - add a new entry to the egress treatment table
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->entry_id is the entry ID and the
- * configuration element data provides the values
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_ett_add_entry(struct ntmp_user *user,
-		       const struct ett_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_ett_set_entry(user, NTMP_CMD_ADD, entry);
-	if (err)
-		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
-			ERR_PTR(err));
-
-	return err;
-}
-EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
-
-/**
- * ntmp_ett_update_entry - update the configuration element data of the
- * specified entry
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->entry_id selects the entry and the
- * configuration element data provides the new values
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_ett_update_entry(struct ntmp_user *user,
-			  const struct ett_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_ett_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry 0x%x, err: %pe\n",
 			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
 			ERR_PTR(err));
 
+	ntmp_unlock_cbdr(cbdr);
+
 	return err;
 }
 EXPORT_SYMBOL_GPL(ntmp_ett_update_entry);
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index ee07e959ba21a..bf6ec01bd04b6 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -283,7 +283,8 @@ u32 ntmp_lookup_free_eid(unsigned long *bitmap, u32 size);
 void ntmp_clear_eid_bitmap(unsigned long *bitmap, u32 entry_id);
 
 /* NTMP APIs */
-int ntmp_maft_add_entry(struct ntmp_user *user, struct maft_entry_data *entry);
+int ntmp_maft_add_entry(struct ntmp_user *user,
+			const struct maft_entry_data *entry);
 int ntmp_maft_query_entry(struct ntmp_user *user,
 			  struct maft_entry_data *entry);
 int ntmp_maft_delete_entry(struct ntmp_user *user, u32 entry_id);
-- 
2.34.1


