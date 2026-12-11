Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A657D606A6B0
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mmjCAzqI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlzmX5Mfwz30DZ;
	Fri, 11 Dec 2026 17:14:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20f::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969644;
	cv=pass; b=Z98LJFHHr449Ro9ZfLhP6sFlH+KoUPclK0LQQL5+Q6TbNAwCZo6kZ1PHW1gN/ARo1Yqh3pWBDvtuQUh+y8mKaX0eftOln1SCGjZZOh0YPFGSNWP0g+z9sPKGqiaIVW93MceAIw21MbSIimzj8xZnAyb+fkjWl4PZV/ztjbJ6PkD433M7JbTzE3sajEC7ujbB+YR/m+0OQmNoecYrvboHoSEnVMRN81dI9EVUIATmOvav2MhG+Qln/NDjQayV4NiVJBLIJNOo0tU98KVfs88nmtqsk+OAIIOSUouB8+64NFmxTFGzkH/eqsptQMm9+v5GtVQ0he5WYClCA+kJVJIvHg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969644; c=relaxed/relaxed;
	bh=Bb/nKMJA7JkdxxzNfvKOVtQewcYWgJB2a2myrSqqUfM=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=PvUjedCVBKWAKEZU+hSjGUFZkWwSnHlaEGJ2XxBWm0YiRbTnApN0kJbdYyyTxMPjM7H5YufBON7v9qX11RqnEBpC2Y3BFTcz4Crt8UZf4iXwwAy2jlUbb3xgTxpcQVuu3ydIVrXOQvRI7y14Dc9QpD19KYjeorgTXngdgmjchJoDUSQL72zTbCTHH7ouemSvig5IOqhDg6zdPK7KI4IsbisBB3hZpVnN1clcTJlXaZ7Qxy9TkH1vIf7aJDnDwVMQdKECIHM8OWMO9Ooy1CsqIMdh3RSDzL6YzgBMpVORE4uVc+1V+2KvGX3WjJ4Y47QoMV0LwVCTxHfiS4VnoNvkgA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mmjCAzqI; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mmjCAzqI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20f::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlzmW4Mc8z2yYs
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:14:03 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j29T0dHobPexywKU3GCkAUZ5DGRaY5cMe/VyCguKxj6KK8N73BFmlnbCBNouL5FOa6WdHsX/psMc52PKteamICcY+QzukHSg980AufC5XTyXMkuxVek4didZYTTW1bwfIwgzItrtq+YTgRpmb2OS51bDPBtUyrJUTjCQDCEOicVqzRJ9/tmmus/kFKpoXEJd4/i6VOa9WRp6WledgI6IUaT5OBP2Uj6Sj9VUR1ywNeyY+s+U9+fjMqYlzibGZGOKyoyKzP9pU4HMdy0tbsR6klEyA9wGJesJisGrFHCJWiGJq7bQ3GwKP1dxYb/irAMfE02A2n2AougLDTnhgXsPlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bb/nKMJA7JkdxxzNfvKOVtQewcYWgJB2a2myrSqqUfM=;
 b=HvSrHXbDBjs6DAI3SgIqnICQAdU/CQUVbYRzoffEDWaHeEkG2NnCCUqtZ22WBMr9YiNCGAFQJe71JnHIjQDtX/1p6ra9ynrmCo/CR2RGWYMA864Gl4MFkdMW54QQomEy7NzGXqFa4SGb2h2lB7rX7UgFAs0oFVvK8fT+/wGGlVZSeJRyNhrfgoCrg5T0n2OXnfGyUCXhZMa1qg2GW4Y4aC63D5b0cP7J91bKKB3hDEI7KOKpgHcKraoVmtlsyUtW/QWbeNKDu/CaONEN/GBBqSdlbmhtP0FggV3ss1VgtOGNIIpbWgwS38X0QnMOQ+tBDU/WJmIAzs4sCJeJ1D2UIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bb/nKMJA7JkdxxzNfvKOVtQewcYWgJB2a2myrSqqUfM=;
 b=mmjCAzqIN6nHiYwFDf0FJTke6ZFVPZ6ofsZK8XGHuBQtCHhiFwH1vWAOj7tjLycv/QBDH9oq1nk8AEXatwo+oliUjv731sw+Ew9e7orsTTvkmmWmocpIk59WQPTR4eleiS9iNSqlhfUGNlRzyyXbNlWHxO1a6W9UxeqwGIvhLlnPUsZbkjOOtUK92JTaH7Y7fOkYhnPoEAnevi3j1XDd89Vo8caFDSv1/bxyXMSGqktuLIR3NflFkDfnrgmG1ir2fEcuBe7OJmSVWRiAfIiXJbHhRJbD8rekGcej8v/qgMHoguTz5QStQkv0rhNnObsr6jyWO1XJOh7hRI4mV01JIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by MI7PR04MB409910.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:13:47 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:13:47 +0000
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
Subject: [PATCH v3 net-next 07/14] net: enetc: decouple BPT logical config from hardware wire format
Date: Fri, 11 Dec 2026 14:18:09 +0800
Message-Id: <20261211061817.597311-8-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI6PR03CA0012.apcprd03.prod.outlook.com
 (2603:1096:4:285::18) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|MI7PR04MB409910:EE_
X-MS-PublicTrafficType: Email
client-request-id: a3e863a4-257a-4d51-9368-23e81b72bf23
request-id: 1f982b68-446a-4283-ad6b-08df574deab4
X-MS-Office365-Filtering-Correlation-Id: 1f982b68-446a-4283-ad6b-08df574deab4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|366016|376014|19092799006|23010399003|10067099003|261102130727099003|261028144727099003|261026121527099003|56012099006|921020|261022075727099003|261021121427099003|261009223027099003|261022105027099003|261021123027099003|261026140227099003|261102123227099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	58pppgztEPVDWUWwFjGBQIV2qdMJZKoE5dUDV9aIOmRXZaUqDx7zlLFqiGNX3oFqhqOIQJVltMIsAevuz4yFTF9dpzZ/PUzMb5UD+sAsvlExSAsAoc5EicLUfobWYp0CXhm+Q+8NrSgoPLgSWbxj+yqkOBYehMx9YYXt0mtIgFSdsBOU5c3HVJTzqx9B4ECu4QsRgfnFCu4OoTfDUFQJduKhoNqKt3Rkq5TdyL76yUyyQcNgvmNCcO6w0igaEf1TOEB3P+aHDq2V+GxFDJGWC+0mZlG4kj/v0mghGcG83D0Fd/MtPXa6Dc5B36JOTfg7Iq6RkV8oKiL/1X+pLIQ6xwp76LmqhsK1MANEJgz5r7FjsR01CIuMT7hkQgcCv6by9vjQ/085Fdyx0LjNJ5Ewin6CYPlIB3vQW5S7hf/eyPvSnLL6pcBM9vh5LEKcaZ6M1sQSl/hbPG3tZJ7cNGh62mjrwpoRQXflRMh+kW/dPJ9bZWpPUdVAQ5Z2Q/OJlV2wHdJ8fP2WBExYljiQoi31hcUrm+BHs0GEsOttf2vnCOaxeC/mHUxmvM3ZZS/rwPusFpGZMKnjT20YVFEwbrvRW7pOlqVoprQ5A70nlpqX9M5W0mnciK4lfxas4FMo2dpM/KEUC+L1pO8pxkM0FhP2EYeluk+6MZfY21p2Hlb6B4smFmmyrRPvIQDHkrG8BUdo0h4pVtUTFYZz/Unc2pBWuQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(366016)(376014)(19092799006)(23010399003)(10067099003)(261102130727099003)(261028144727099003)(261026121527099003)(56012099006)(921020)(261022075727099003)(261021121427099003)(261009223027099003)(261022105027099003)(261021123027099003)(261026140227099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JYA/aHmDHPWyTIVs8k/7vALpePdfiQ3/zbbYYDH6H9Utywi9eWbdKb5ua5g7?=
 =?us-ascii?Q?mwtHuuFU9LIaIbv/BP8BJwAw9O/iC2Lb0VV3waTJ0GvFP9Q2DsNfLayz0zzd?=
 =?us-ascii?Q?XN8aOGsvCX+Fg3Vz2jnz5y+eqcWjUtkYH3ltY1xQri9RCDPAxTgiQ5VxQQv+?=
 =?us-ascii?Q?EmfuTwn38BG702m1dT2yjDD5R3aHVMTG5b+UoXD8chPX/6VlJJrEimjVAsyh?=
 =?us-ascii?Q?g81mxLzO/D7dKOwbmS5rMbHpWV8D50nIc0/13wpfftU5iwiGuGqHFyHKdocE?=
 =?us-ascii?Q?J8XegUKBoz5ZdnjrxoYvbSXfLoYbyVR84yUxMgpQlePJ2OjF8bW7AjsHxqZN?=
 =?us-ascii?Q?K9AZqk5xGTxT4za2ASDgOMR0ROzlZJ23zuVkLrBGO5TGAVFd0qf1zxrc8QUg?=
 =?us-ascii?Q?YV86pIIN+UYnchbq7IPJcyPnYzfOb/gkzWJHqi6Zyc+/fgB6A1Oik8m/j8ME?=
 =?us-ascii?Q?baBwn7OfTZ1TswZBR4pq0DH+hgzcFfvgOQdIP6Rkerov1kDkGtWgtTZ9oVIh?=
 =?us-ascii?Q?VKcuKdUOKr5QKLrIFZ/UvFHX1bxd2d5dDqCMTjycZw5Qwlx3cp+ON3MVdeUe?=
 =?us-ascii?Q?pEyElgEDKZ1zTUpdBEGGX2UL622uwDadzpH8jsC8DpeHmyJ4NVhEwq3Zx9Mv?=
 =?us-ascii?Q?JcmxkO9c75Cg4EJNx4SgqiuspL4Tx+tbVl9kXwiRVOG5z/emvda0pdq3AhRE?=
 =?us-ascii?Q?PWqQdh9yMdU+y/Hjb/VWZON/wpG1qLYKO957IaL9xbZXe2tV3CfSzSJ1DaSw?=
 =?us-ascii?Q?YnHN4Xwes0+QeBPnWM6eO79owj3NiAAc97JQfBYmPSMI2VVEXF7hv+PfjMw3?=
 =?us-ascii?Q?bij/OhbumP56yvZmkdxyxJsvUOxdNcRuh2ZMt7mJmTU3oRUf37Uk5gnG1oqn?=
 =?us-ascii?Q?CGbLA0weUJOmAWHNJPFjj1fnEmvgs8eTaIpkNPru84okUxdHeYH4awr6H2X4?=
 =?us-ascii?Q?jZzOL9MlM2xuNsBUaUnTFHgR+9r3dwWvRZvONOZKSqEYA3+QxaGRD+7IZioJ?=
 =?us-ascii?Q?nsx2DE3vqaxPb2DAH+4BPB/ZkuwAACqQMbiiU9Bzzhn8C8qi9yHcVzzzuiQH?=
 =?us-ascii?Q?wCoL0qtL3Cniu5Sa2Xj9GU1fpnY/PETNGSb/2S7JD8BKX1QAw5j7wgpWo5oX?=
 =?us-ascii?Q?RNkBB1W0aMhYaKOQf5Y1QpK1DkscwJOyA7fErTWtL+hMUFuEpHnxRWQ7NgGQ?=
 =?us-ascii?Q?fH9Ol+JRQfnGqOyJgwRGBKggjX1Wr5bodGPXPj+3nIDQxaZljC4j7Ri3VGjU?=
 =?us-ascii?Q?rhVVxee5QmTSGWSdf76GqwywRjpTwGmnOCMPTdnKJIsykRKd8YqVYP/Lquy5?=
 =?us-ascii?Q?rZk0z+K6so9wiV7VmMLlHIHjaYCAEbXxJTsCHprvEw/PYrOLU4PPAfsngRi5?=
 =?us-ascii?Q?RQNUL/2XeZHbCGZwHo2iGszWv4QQrS8ZMXYH7jhfP0uhlsnxepWrzH/rDvtq?=
 =?us-ascii?Q?Vk36oiaQjikPdCpCmdNZ50MytRkDtExAKr5S0Y2tg38moSlhUAhTxAvSTRQB?=
 =?us-ascii?Q?o5Egfx/bi7zNVmpdnW9bdS/Y4iOqwN85etPmnOtgxcw6ZxvjI71p72w0Ni+Z?=
 =?us-ascii?Q?7JYr3rEG2QdE29H05kG1epir5l64EhPR936/cd0DTuWtiF8W/aFYK/SvusMC?=
 =?us-ascii?Q?gkgjXO7SohHhufOxXj+plpKfc48Y4yPH66ix1TLrjdllNqCCs6/Wi8m6ToKJ?=
 =?us-ascii?Q?8n98wc8z8CpOuYfRjQw2fXB0PRvjGD/rM+VR2CmYvAUGAuQYqCnzLD0dbY+z?=
 =?us-ascii?Q?uhwEeOBbV+B61jFRuXobVxcD3+enTSDJ6LQNP+0NoXDXZokiqaCF?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f982b68-446a-4283-ad6b-08df574deab4
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:13:47.3586
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HHOwSgeOAJ/FFNtLqgej77n1NUpIUp+8yqPrsxvBD+YYx1vrTFMOCYzK2VNMV3N9SgwEVD/IzOYyYajOFQKyUptCdB3h9kP/pflbj9H7LBPi3571tySPT8rpEYgBbR/Z
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB409910
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement BPT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
bpt_cfge_data and struct bpt_bpse_data are the hardware CFGE and BPSE
structures, so callers must know the wire format and open-code
endianness conversions. This interface is hard to extend: once a new
version changes the buffer layout or size, updating the callers becomes
cumbersome.

Add a version-agnostic struct bpt_entry_data that uses native CPU types
and also carries the entry ID, and move the wire structures into
ntmp_private.h to keep them internal to the NTMP layer. Add a struct
ntmp_tbl_ops instance holding the buffer size and a pack() callback, and
select it via ntmp_get_bpt_ops(), following the other NTMP tables.

Reshape the BPT interface around the logical config.
ntmp_bpt_update_entry() now takes a struct bpt_entry_data pointer instead
of an entry ID and a separate cfge pointer, and the driver caches struct
bpt_entry_data.

A future version can then be added within the NTMP layer by providing
its wire structures, pack helper and ops instance. Callers may still
need small adjustments, but they no longer deal with the wire format or
endianness.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              | 34 ++++++-----
 drivers/net/dsa/netc/netc_switch.h            |  2 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 59 +++++++++++++++----
 .../ethernet/freescale/enetc/ntmp_private.h   | 20 +++++++
 include/linux/fsl/ntmp.h                      | 33 +++++------
 5 files changed, 104 insertions(+), 44 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 1ac6ec0087aa0..c8c653b23d63e 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -958,10 +958,11 @@ static int netc_switch_bpt_default_config(struct netc_switch *priv)
 
 	/* Initialize the maximum threshold of each buffer pool entry */
 	for (int i = 0; i < priv->num_bp; i++) {
-		struct bpt_cfge_data *cfge = &priv->bpt_list[i];
+		struct bpt_entry_data *entry = &priv->bpt_list[i];
 
-		cfge->max_thresh = cpu_to_le16(NETC_BP_THRESH);
-		err = ntmp_bpt_update_entry(&priv->ntmp, i, cfge);
+		entry->entry_id = i;
+		entry->max_thresh = NETC_BP_THRESH;
+		err = ntmp_bpt_update_entry(&priv->ntmp, entry);
 		if (err)
 			goto free_bpt_list;
 	}
@@ -2395,24 +2396,25 @@ static void netc_port_set_tx_pause(struct netc_port *np, bool tx_pause)
 
 	num_bp = priv->num_bp / priv->info->num_ports;
 	for (i = 0, j = port * num_bp; i < num_bp; i++, j++) {
-		struct bpt_cfge_data *cfge = &priv->bpt_list[j];
-		struct bpt_cfge_data old_cfge = *cfge;
+		struct bpt_entry_data *entry = &priv->bpt_list[j];
+		struct bpt_entry_data old_entry = *entry;
 
 		if (tx_pause) {
-			cfge->fc_on_thresh = cpu_to_le16(NETC_FC_THRESH_ON);
-			cfge->fc_off_thresh = cpu_to_le16(NETC_FC_THRESH_OFF);
-			cfge->fccfg_sbpen = FIELD_PREP(BPT_FC_CFG,
-						       BPT_FC_CFG_EN_BPFC);
-			cfge->fc_ports = cpu_to_le32(BIT(port));
+			entry->fc_on_thresh = NETC_FC_THRESH_ON;
+			entry->fc_off_thresh = NETC_FC_THRESH_OFF;
+			entry->fccfg_sbpen = FIELD_PREP(BPT_FC_CFG,
+							BPT_FC_CFG_EN_BPFC);
+			entry->fc_ports = BIT(port);
 		} else {
-			cfge->fc_on_thresh = cpu_to_le16(0);
-			cfge->fc_off_thresh = cpu_to_le16(0);
-			cfge->fccfg_sbpen = 0;
-			cfge->fc_ports = cpu_to_le32(0);
+			entry->fc_on_thresh = 0;
+			entry->fc_off_thresh = 0;
+			entry->fccfg_sbpen = 0;
+			entry->fc_ports = 0;
 		}
 
-		if (ntmp_bpt_update_entry(&priv->ntmp, j, cfge)) {
-			*cfge = old_cfge;
+		entry->entry_id = j;
+		if (ntmp_bpt_update_entry(&priv->ntmp, entry)) {
+			*entry = old_entry;
 			dev_warn(priv->dev,
 				 "Failed to %s TX pause of buffer pool %d (swp%d)\n",
 				 tx_pause ? "enable" : "disable", j, port);
diff --git a/drivers/net/dsa/netc/netc_switch.h b/drivers/net/dsa/netc/netc_switch.h
index c61d3e3a366a0..f0a370dbcffca 100644
--- a/drivers/net/dsa/netc/netc_switch.h
+++ b/drivers/net/dsa/netc/netc_switch.h
@@ -178,7 +178,7 @@ struct netc_switch {
 	u32 htmcapr_num_words;
 	u32 num_bp;
 
-	struct bpt_cfge_data *bpt_list;
+	struct bpt_entry_data *bpt_list;
 	struct pci_dev *tmr_dev; /* The PTP Timer PCI device */
 };
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 5ecd47f54511d..1a33d88a94876 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -608,6 +608,38 @@ static const struct ntmp_tbl_ops *ntmp_get_ett_ops(u8 version)
 	}
 }
 
+static void ntmp_bpt_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct bpt_entry_data *_entry = entry;
+	struct bpt_req_update *req = buf;
+	struct bpt_cfge_data *cfge;
+
+	cfge = &req->cfge;
+	cfge->fccfg_sbpen = _entry->fccfg_sbpen;
+	cfge->pfc_vector = _entry->pfc_vector;
+	cfge->max_thresh = cpu_to_le16(_entry->max_thresh);
+	cfge->fc_on_thresh = cpu_to_le16(_entry->fc_on_thresh);
+	cfge->fc_off_thresh = cpu_to_le16(_entry->fc_off_thresh);
+	cfge->sbp_thresh = cpu_to_le16(_entry->sbp_thresh);
+	cfge->sbp_eid = cpu_to_le32(_entry->sbp_eid);
+	cfge->fc_ports = cpu_to_le32(_entry->fc_ports);
+}
+
+static const struct ntmp_tbl_ops bpt_ops_v0 = {
+	.req_ua_len = sizeof(struct bpt_req_update),
+	.pack = ntmp_bpt_pack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_bpt_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &bpt_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -1580,17 +1612,23 @@ int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id)
 }
 EXPORT_SYMBOL_GPL(ntmp_ect_update_entry);
 
-int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct bpt_cfge_data *cfge)
+int ntmp_bpt_update_entry(struct ntmp_user *user,
+			  const struct bpt_entry_data *entry)
 {
-	struct bpt_req_update *req;
+	u8 version = user->tbl_ver[NTMP_BPT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	int err;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_bpt_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
@@ -1598,10 +1636,10 @@ int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
 	 * which is maintained by the hardware. The BPSE_DATA is not present in
 	 * the request data for 'Update' operation.
 	 */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_BPT_ID], 0,
-			  NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU, entry_id);
-	req->cfge = *cfge;
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
+	ntmp_fill_crd_eid(buf, version, 0, NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU,
+			  entry->entry_id);
+	ops->pack(entry, buf, 0);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(ops->req_ua_len, 0),
 			      NTMP_BPT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
@@ -1609,7 +1647,8 @@ int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_BPT_ID), entry_id, ERR_PTR(err));
+			ntmp_table_name(NTMP_BPT_ID), entry->entry_id,
+			ERR_PTR(err));
 
 	ntmp_unlock_cbdr(cbdr);
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index 710ab88560c7d..c356060a17bb9 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -350,6 +350,26 @@ struct ett_req_ua {
 	struct ett_cfge_data cfge;
 };
 
+/* Buffer Pool Table Statistics Element Data */
+struct bpt_bpse_data {
+	__le32 amount_used;
+	__le32 amount_used_hwm;
+	u8 bpd_fc_state;
+} __packed;
+
+/* Buffer Pool Table Configuration Element Data */
+struct bpt_cfge_data {
+	u8 fccfg_sbpen;
+	u8 pfc_vector;
+	__le16 max_thresh;
+	__le16 fc_on_thresh;
+	__le16 fc_off_thresh;
+	__le16 sbp_thresh;
+	__le16 resv;
+	__le32 sbp_eid;
+	__le32 fc_ports;
+};
+
 /* Buffer Pool Table Request Data Buffer Format of Update action */
 struct bpt_req_update {
 	struct ntmp_req_by_eid rbe;
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 23a612ec0b969..267e29ec90336 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -242,26 +242,25 @@ struct ett_entry_data {
 	u32 esqa_tgt_eid;
 };
 
-struct bpt_bpse_data {
-	__le32 amount_used;
-	__le32 amount_used_hwm;
-	u8 bpd_fc_state;
-#define BPT_FC_STATE		BIT(0)
-#define BPT_BPD			BIT(1)
-} __packed;
+struct bpt_entry_data {
+	u32 entry_id;
 
-struct bpt_cfge_data {
+	/* CFGE_DATA */
 	u8 fccfg_sbpen;
 #define BPT_FC_CFG		GENMASK(2, 1)
 #define  BPT_FC_CFG_EN_BPFC	1
 	u8 pfc_vector;
-	__le16 max_thresh;
-	__le16 fc_on_thresh;
-	__le16 fc_off_thresh;
-	__le16 sbp_thresh;
-	__le16 resv;
-	__le32 sbp_eid;
-	__le32 fc_ports;
+	u16 max_thresh;
+	u16 fc_on_thresh;
+	u16 fc_off_thresh;
+	u16 sbp_thresh;
+	u32 sbp_eid;
+	u32 fc_ports;
+
+	/* BPSE_DATA */
+	u32 amount_used;
+	u32 amount_used_hwm;
+	u8 bpd_fc_state;
 };
 
 union ntmp_fmt_eid {
@@ -319,8 +318,8 @@ int ntmp_ett_update_entry(struct ntmp_user *user,
 			  const struct ett_entry_data *entry);
 int ntmp_ett_delete_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id);
-int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct bpt_cfge_data *cfge);
+int ntmp_bpt_update_entry(struct ntmp_user *user,
+			  const struct bpt_entry_data *entry);
 #else
 static inline int ntmp_init_cbdr(struct netc_cbdr *cbdr, struct device *dev,
 				 const struct netc_cbdr_regs *regs)
-- 
2.34.1


