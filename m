Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99486606A32D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hiOsEbXM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZ1Q0NJZz2yQn;
	Mon, 07 Dec 2026 18:46:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796629610;
	cv=pass; b=Jt1HQNnfRxJzztHfRSAT5b1WtOLIf75JHBV7UeIIjMJwaPmz9CX36SBnnxcAHKaUTA19MPbKkwISNEqfMY7k9ohnMP+c3r0w6WpzdN4fJpqf2A6EcwHqvs6uECZxb5jcUFVKD+PkxjJc1wcl2og0qwghReHqvFMXitlejNrYrEIGQTd3OcRjRJgjridBeMxiFBTqx39VzwpMbqEsMZl26S/H2CAXdHPf1lGub9tZ4WGcGes/FrZzSMTIujCWWf6CxdNiPpxy4GVskX+Ei7JrJql0LSOjW5k0SLkfBjIGqL7U0CKaGzgvtzDYGRhyqcmHQtdFzYClaB5tdc0Tb+9/rw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796629610; c=relaxed/relaxed;
	bh=WyGbiSMh4UziFxXjA86SI844xzZkgDAYstgVFXEfnYQ=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=jvY44Frju4BR6RWD80EXlrck0hwssYDawTa6BKVdcvuksBARAtMoRAoTESjRBtkm6UHfcjJhsN+oWoyA+HyXdrNRfrR2NvjEomskXLmYgOsrpBeQNRmAoINgQKWQNqc+fbgkhnsN7AOrfdJxKo0PyL5qEPzXvtqDkAANBJWHFkn44Vu1E6Ack/BfPSZ1dc98azLgeiPW1fRxE3TFifdXh3g8Vdc0qxPuwbjGGP/iipCCHw7o4oVGx4PyLjaGddccM8GU4wGndmOn5UGqonOrhq01uPHdt9bzCInabOSG0TQjdhd4aomugwXIfo33rng5GeBQ7h6rvpkV7PSx4GKZ9Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hiOsEbXM; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hiOsEbXM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZ1N4dhTz2yQl
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:46:48 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dTmIhKM8evEJMSIs5nVWFS+8PJUkE97o2i7bYNXbUG5JRC0Ne9QYYTumsV2j5HpKgBpR3uc7+YQLRjGtTbLWMOadvaMlgDKrae84e0hYUpoFABtY/s01dp4dO+xjYD4JMm4dCFk4BsNCRB0KDMU87uB96gni3dV05L+TMSvB2zpFvFRf4rr5mWicQjuOauIGjHM95882EucietM9abYuSQRV2RWwNOn8ELNS3wzAn49/KkAFEXfQ8vRJKiXWPskpbPZBfkWq40d1VFBEXRlAuLoUTF5L6c2uWHl8bqMl/f8LJwtVyrikWUBi9hdFPwkBrc5nHOhLwayC4itlb6et9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WyGbiSMh4UziFxXjA86SI844xzZkgDAYstgVFXEfnYQ=;
 b=U4Sf1BzcoWv20Un5TuxBYAjJifi9rqXtjx9Abbtxtvfh3Q8GWBXOGgxxqZOQyugLh5BOkPoyVetWlyAYxTuXzbib56OX0i0q8/NSa5AJR/ErrGJqJcGhHuvmSdQS7wO+IJ5/vZlCDPEh5XI4zpJgiajRWI0jlBdJDawpJI8Yr51/yyx1ZJkkJD/Lgh+/w1oJwRIOUQjw/1AK/TiCyqvfGjwBGHbgCSgQgcpeaKl0c2v5eAlg+KNcw5LtwEXFrA8gKD4EHQLUy7/7uHDgnk8q8R4A8pmVueOcRZUqFQwQT0CTJeXoZmWLDqro9m5oVoN5btyReaelVDfL8kWMN7wAag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WyGbiSMh4UziFxXjA86SI844xzZkgDAYstgVFXEfnYQ=;
 b=hiOsEbXM/o2F/xxOu4qOzEalR094Y8+ivK7v9PHAgxzLGujGKkQmvniNUKi+FdZq0auNAAf1JAv5E6gl77eag89Ax0tFhOXt6uH+iUnHg4sLsBHK122Sm14Xo7s1mJEYKY54na0dpxffj0ncJcgflscS/Qf/kXQztS7vVXSh/W18xsQSI9+vqxsb33xVVYF5lTbdxpBth4PAwxpEE3oIm7BzK8WGdrwXvZMdFdc7GWWWJ3J1q8YcqxpL8JN3XDfSjESRMpEOIU1XiXjVAQV/Jg9GQowmnyQMEN0tmkCpkIxDD+cuNXCTKIEVEVuhgc79vVDjsTwZ1lbHL8pLwHJFuw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by VI0PR04MB10662.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 07:46:32 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:46:32 +0000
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
Subject: [PATCH v2 net-next 05/14] net: enetc: decouple VFT logical config from hardware wire format
Date: Mon,  7 Dec 2026 15:50:58 +0800
Message-Id: <20261207075107.1711731-6-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0012.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::15) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|VI0PR04MB10662:EE_
X-MS-PublicTrafficType: Email
client-request-id: f0f12228-5dfc-4596-9a75-fdf3958f0494
request-id: 56b262c7-6c56-4502-f44a-08df543635fd
X-MS-Office365-Filtering-Correlation-Id: 56b262c7-6c56-4502-f44a-08df543635fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|7416014|18002099003|22082099003|921020|10067099003|56012099006|261028144727099003|261026121527099003|261102130727099003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261022113327099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	c5zvVF4RHns+4EihNZymfXI5dhyg9BkcoTR8UafGBfIBCcif2MBWpDZviYEjhYdN7SaiMPBr0htC5rUM//9Znn2WIdZ1zL/wowOczXLkkHjqRQt0nZfHYJDLQ6pxMft3SZ7M+4HWq51v7gESFUFFZLeU1KetFB7S5PUSs8/FRidi6bOKZThrg91ccZ8WHlMaHjhwnAIFYbMCEyh0IakCB5jiXsr2ONOSuY3W/NP5Wurc4sBWO4EUs60JDJQhUEGKsMGAgWAs7CvVTDQMTGYbdko3f0kAR7QTsNyLyZuu3RSqyDCxtfX/u5riyA4ZJCguSE1xgoeHo8RzoIKaISRi2U3fPFoQ9C+cZXc11IjZbRj2EqyviY6RsuvHAHGWO+gptCwGkMH7SXMKNu7QWI7oCaA7bFBGZzZLqfz5XUtSfCfpbZyt3nYfbJ1+mCTlR3V9KWWG4fRCB/dpFj7CGXLBPhMKs+XDh51rcmHhhBDqy9QtzZlwLLH7MNh6+gACohT3QVKZ1/rlt3jmAnwT6MG2Zk7TM1zUnvlarqM7Etuo6gjHjzZXUo6BJg8k9NfffmRJ8I0X1yMQ9Q5qlI+GNh3mp6tc+mo/8rRPysftRSZOqbTKyZTV+ze4HDEyYPqDHXrw3j8/zr9Z5uWmKj3UieVVhBWWDXBKDA8LkDg/EFkx5l4PYEPGFJOKGlKId99CBgRoolOCmOPBHNH8/vi47IzACA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(7416014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102130727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022113327099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?q7JJG1AyCN00LybVxsKxxY6pSdSpi0S8PGS924OMJbDUlh+r4FoRDzJh79sZ?=
 =?us-ascii?Q?3B9i0LkdMP48437AgLyL/chcVOhioA4uU0QcDvgx/YgS2DmcyQjDDpLd+50C?=
 =?us-ascii?Q?PIl1QnthtqMKnsgrR150l4Pd+fo1rG+HEM1c+5eMStBNvlLT9EWwxB7xarqp?=
 =?us-ascii?Q?8xLGuH6lFJADxiCJ75r8uZg05870uvTIa+Cyu4dQ0YLsKN7wspRvCN3roIyH?=
 =?us-ascii?Q?kO1ih75VNriebvIrKpOG0C/cAauE1L9ttNLTxxbdfjW2Aa980SkRgnpZ7CCD?=
 =?us-ascii?Q?zm/QumwycqrH4KcVu9oW0WV2DwdWUboqFRB8P95irN+iQ1bTJ/7SrrKMYJev?=
 =?us-ascii?Q?YI9OB/MQ7qju8cZfDkU9SSdsA6QiPBBm725dfzrPIWQXnL62FEMcAz29JAGQ?=
 =?us-ascii?Q?EuInFgG4uffgfh37dGCqW1Bt6KI3mq6z9imZ1WDMIV0b5puvVCaY6lRenBe6?=
 =?us-ascii?Q?9f/OxmASbi+AN9JZiA5O6ozQMyJ/z80hpDoFixv0E908iCx4kZU2X56z4zlX?=
 =?us-ascii?Q?sZF0WVuQ1+OvRt1EhpWR0a69VYzJxMk8wcZbHmM9yEXH4E7ydQdPsNl9E5Tr?=
 =?us-ascii?Q?GvT6LXYueqiLYqibw5hApnbd57XeFEvr+K6u9MwGvjbf4v1nSc3V7x/43CNw?=
 =?us-ascii?Q?sFXIFq1LBxHBfm/jwKCqM7hBhrC43L72JSBhBOeNvWmnFA3m6K8rjUHuE09V?=
 =?us-ascii?Q?oloAbkJxST/sSfMK2WpLNV68O2T9IIABBEQrDsYXps8tJFGyOUJripp6MW88?=
 =?us-ascii?Q?Fg2VmDU/VI7JudRDiHVFG6grlGC39DwHpaSsC3gm3r88zosiHzmH0b7cWl94?=
 =?us-ascii?Q?bUNxbZDy4XlrIoYCaOhMQeBSeb/QTDlllGLBYhyexmH1kW1+MRASwJ8W9bRI?=
 =?us-ascii?Q?rAMQFUtQsqFHtBhLmbB0cl6oXRBl9tSDSl2D3mqMOnrrJTMi3JXBh0ry7M9M?=
 =?us-ascii?Q?XJyIOYLjirtDpiJb41TLg8Vhn3rQ8FiKv3hcMAJ/BvmoX5hVWkv/8C4YJ/7W?=
 =?us-ascii?Q?lZwQ/PoADMuKZe8OtkwT+RQz42qNtviATrvPv/vHs8NoZZ7X3OrurbPmUb3s?=
 =?us-ascii?Q?wpRRhZjUVrGMPHHxxNvkTSMFFAYaFVosAI8fI2ET/OKk4Vlts67CzMQG5XDc?=
 =?us-ascii?Q?PQvLLXVkJJLhsAhJp1Bo7P8IJMuxgNMFDEmgdVaod9aiFnaHJzEDh7M1AOqQ?=
 =?us-ascii?Q?fddEUGzTqYmMfGMkK3x6LWuXbvUFUHlz+RuPVZRmYIiGQ090Tx2HG57ejPu7?=
 =?us-ascii?Q?ISZuenkoY0Vk8triExHdEWbhLTLq9uwYj42cemkDb2iP9hDTuOQ3Tj38wLOA?=
 =?us-ascii?Q?ssY2S7/Bs9OAm1dbfXLwTdOoODjYfQbL4/N2kouBzsDfuhvQmJW32kZtdDuy?=
 =?us-ascii?Q?//YbdB4XjVjB8QtpJ61pgv8K/+mU1kUrJa5NvJrW1WI+ctmETo9g+CH7ezQH?=
 =?us-ascii?Q?SzBtgJefkvOzs/J5WMpFmEUyE6CxL/1/9Z3THCa+J5UUoxXNlQMLIYBQE7xW?=
 =?us-ascii?Q?epzeZRu05IzY8sW75wls77+168k2PufLWboHPWIBQE2wkXUlwNTLCmuqqB9b?=
 =?us-ascii?Q?wHG17ZlWHyq1Pnok1p60BlK8WddC12RF6I9we0drfUcpW5IxIh/3tBJ3KDef?=
 =?us-ascii?Q?YTZoEnjBc+CCaaNGOojFFSkJQmZ/FpdoxLgY7dtIsjAk7HXyfvfuwxjX3TLr?=
 =?us-ascii?Q?Kval/tbSV/Ww4G/x9gkWEZTwXjXneW2iRxDRpSqrwwCNgXLFDh3F6cwk6vQi?=
 =?us-ascii?Q?QcLAkjvDytS2vYlrLEjm18JWnHoII7d7r7b4R+jjxWTYlMR+2HAU?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56b262c7-6c56-4502-f44a-08df543635fd
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:46:32.2315
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R77ZUEhYcgG6bMSQ1PZxI3BUFMSs7d2+WmZ6ZDf714Mzkh4mb4u9iNU63exxeFNaTBmQzWiySMXZZrBYGcpubDbZ1TRVE9G0PUUG4gy/gzB62ScOSSOkL7xixoeVPJLG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10662
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement VFT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
vft_cfge_data is the hardware CFGE structure, so callers must know the
wire format and open-code endianness conversions. This interface is
hard to extend: once a new version changes the buffer layout or size,
updating the callers becomes cumbersome.

Add a version-agnostic struct vft_entry_data that uses native CPU types
and also carries the VLAN ID, and move the wire structure into
ntmp_private.h to keep it internal to the NTMP layer. Add a struct
ntmp_tbl_ops instance holding the buffer size, pack() and unpack()
callbacks, and select it via ntmp_get_vft_ops(), following the MAFT,
IPFT and FDBT tables.

Reshape the VFT interface around the logical config. ntmp_vft_add_entry()
and ntmp_vft_update_entry() now take a struct vft_entry_data pointer
instead of a VLAN ID and a separate cfge pointer. Note that the command
in ntmp_vft_add_entry() has been changed NTMP_CMD_AQ. This allows the
NETC switch driver to track the ID of each entry and access thoes entries
using the entry ID match method for future expansion.

A future version can then be added within the NTMP layer by providing
its wire structure, pack helper and ops instance. Callers may still need
small adjustments, but they no longer deal with the wire format or
endianness.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              |  83 +++++-------
 drivers/net/dsa/netc/netc_switch.h            |   3 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 122 ++++++++++++++----
 .../ethernet/freescale/enetc/ntmp_private.h   |  17 +++
 include/linux/fsl/ntmp.h                      |  25 ++--
 5 files changed, 163 insertions(+), 87 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 9573672d65a3f..ce29b586f3c13 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -43,7 +43,7 @@ netc_lookup_vlan_entry(struct netc_switch *priv, u16 vid)
 	struct netc_vlan_entry *entry;
 
 	hlist_for_each_entry(entry, &priv->vlan_list, node)
-		if (entry->vid == vid)
+		if (entry->data.vid == vid)
 			return entry;
 
 	return NULL;
@@ -699,18 +699,17 @@ static u32 netc_available_port_bitmap(struct netc_switch *priv)
 
 static int netc_add_standalone_vlan_entry(struct netc_switch *priv)
 {
-	u32 bitmap_stg = VFT_STG_ID(0) | netc_available_port_bitmap(priv);
-	struct vft_cfge_data *cfge;
-	u16 cfg;
+	struct vft_entry_data *entry;
 	int err;
 
-	cfge = kzalloc_obj(*cfge);
-	if (!cfge)
+	entry = kzalloc_obj(*entry);
+	if (!entry)
 		return -ENOMEM;
 
-	cfge->bitmap_stg = cpu_to_le32(bitmap_stg);
-	cfge->et_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
-	cfge->fid = cpu_to_le16(NETC_STANDALONE_PVID);
+	entry->vid = NETC_STANDALONE_PVID;
+	entry->bitmap_stg = VFT_STG_ID(0) | netc_available_port_bitmap(priv);
+	entry->et_eid = NTMP_NULL_ENTRY_ID;
+	entry->fid = NETC_STANDALONE_PVID;
 
 	/* For standalone ports, MAC learning needs to be disabled, so frames
 	 * from other user ports will not be forwarded to the standalone ports,
@@ -720,16 +719,15 @@ static int netc_add_standalone_vlan_entry(struct netc_switch *priv)
 	 * MFO_NO_MATCH_DISCARD, so the frames will be discarded rather than
 	 * flooding to other ports.
 	 */
-	cfg = FIELD_PREP(VFT_MLO, MLO_DISABLE) |
-	      FIELD_PREP(VFT_MFO, MFO_NO_MATCH_DISCARD);
-	cfge->cfg = cpu_to_le16(cfg);
+	entry->cfg = FIELD_PREP(VFT_MLO, MLO_DISABLE) |
+		     FIELD_PREP(VFT_MFO, MFO_NO_MATCH_DISCARD);
 
-	err = ntmp_vft_add_entry(&priv->ntmp, NETC_STANDALONE_PVID, cfge);
+	err = ntmp_vft_add_entry(&priv->ntmp, entry);
 	if (err)
 		dev_err(priv->dev,
 			"Failed to add standalone VLAN entry\n");
 
-	kfree(cfge);
+	kfree(entry);
 
 	return err;
 }
@@ -1385,7 +1383,7 @@ static int netc_add_vlan_egress_rule(struct netc_switch *priv,
 	if (err)
 		goto clear_ett_gid;
 
-	entry->cfge.et_eid = cpu_to_le32(ett_eid);
+	entry->data.et_eid = ett_eid;
 	entry->ect_gid = ect_gid;
 
 	return 0;
@@ -1407,7 +1405,7 @@ static void netc_delete_vlan_egress_rule(struct netc_switch *priv,
 	struct ntmp_user *ntmp = &priv->ntmp;
 	u32 ett_eid, ett_gid;
 
-	ett_eid = le32_to_cpu(entry->cfge.et_eid);
+	ett_eid = entry->data.et_eid;
 	if (ett_eid == NTMP_NULL_ENTRY_ID)
 		return;
 
@@ -1427,8 +1425,8 @@ static int netc_port_update_vlan_egress_rule(struct netc_port *np,
 {
 	bool untagged = !!(entry->untagged_port_bitmap & BIT(np->dp->index));
 	u32 num_ports = netc_num_available_ports(np->switch_priv);
-	u32 ett_eid = le32_to_cpu(entry->cfge.et_eid);
 	struct netc_switch *priv = np->switch_priv;
+	u32 ett_eid = entry->data.et_eid;
 	u32 ect_eid = NTMP_NULL_ENTRY_ID;
 	int err;
 
@@ -1447,7 +1445,7 @@ static int netc_port_update_vlan_egress_rule(struct netc_port *np,
 	if (err) {
 		dev_err(priv->dev,
 			"Failed to update VLAN %u egress rule on port %d\n",
-			entry->vid, np->dp->index);
+			entry->data.vid, np->dp->index);
 		return err;
 	}
 
@@ -1462,20 +1460,15 @@ static int netc_port_add_vlan_entry(struct netc_port *np, u16 vid,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_vlan_entry *entry;
-	struct vft_cfge_data *cfge;
 	u32 index = np->dp->index;
-	u32 bitmap_stg;
 	int err;
-	u16 cfg;
 
 	entry = kzalloc_obj(*entry);
 	if (!entry)
 		return -ENOMEM;
 
-	entry->vid = vid;
 	entry->ect_gid = NTMP_NULL_ENTRY_ID;
-
-	bitmap_stg = BIT(index) | VFT_STG_ID(0);
+	entry->data.bitmap_stg = BIT(index) | VFT_STG_ID(0);
 	/* If the VID is a VLAN-unaware PVID, the CPU port needs to be
 	 * a member of this VLAN.
 	 */
@@ -1483,18 +1476,15 @@ static int netc_port_add_vlan_entry(struct netc_port *np, u16 vid,
 	    vid >= NETC_VLAN_UNAWARE_PVID(priv->ds->max_num_bridges)) {
 		struct dsa_port *cpu_dp = np->dp->cpu_dp;
 
-		bitmap_stg |= BIT(cpu_dp->index);
+		entry->data.bitmap_stg |= BIT(cpu_dp->index);
 	}
 
-	cfg = FIELD_PREP(VFT_MLO, MLO_HW) |
-	      FIELD_PREP(VFT_MFO, MFO_NO_MATCH_FLOOD);
-
-	cfge = &entry->cfge;
-	cfge->et_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
-	cfge->bitmap_stg = cpu_to_le32(bitmap_stg);
-	cfge->fid = cpu_to_le16(vid);
-	cfge->cfg = cpu_to_le16(cfg);
-	cfge->eta_port_bitmap = cpu_to_le32(priv->port_bitmap);
+	entry->data.vid = vid;
+	entry->data.et_eid = NTMP_NULL_ENTRY_ID;
+	entry->data.fid = vid;
+	entry->data.cfg = FIELD_PREP(VFT_MLO, MLO_HW) |
+			  FIELD_PREP(VFT_MFO, MFO_NO_MATCH_FLOOD);
+	entry->data.eta_port_bitmap = priv->port_bitmap;
 
 	if (untagged)
 		entry->untagged_port_bitmap = BIT(index);
@@ -1503,7 +1493,7 @@ static int netc_port_add_vlan_entry(struct netc_port *np, u16 vid,
 	if (err)
 		goto free_vlan_entry;
 
-	err = ntmp_vft_add_entry(&priv->ntmp, vid, cfge);
+	err = ntmp_vft_add_entry(&priv->ntmp, &entry->data);
 	if (err) {
 		dev_err(priv->dev,
 			"Failed to add VLAN %u entry on port %d\n",
@@ -1528,9 +1518,10 @@ static bool netc_port_vlan_egress_rule_changed(struct netc_switch *priv,
 					       int port, bool untagged)
 {
 	bool old_untagged = !!(entry->untagged_port_bitmap & BIT(port));
+	u16 vid = entry->data.vid;
 
 	/* VLAN-unaware VIDs have no egress rules, so return 'false' */
-	if (entry->vid >= NETC_VLAN_UNAWARE_PVID(priv->ds->max_num_bridges))
+	if (vid >= NETC_VLAN_UNAWARE_PVID(priv->ds->max_num_bridges))
 		return false;
 
 	return old_untagged != untagged;
@@ -1541,7 +1532,6 @@ static int netc_port_set_vlan_entry(struct netc_port *np, u16 vid,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_vlan_entry *entry;
-	struct vft_cfge_data *cfge;
 	int port = np->dp->index;
 	bool changed;
 	int err = 0;
@@ -1566,12 +1556,11 @@ static int netc_port_set_vlan_entry(struct netc_port *np, u16 vid,
 		}
 	}
 
-	cfge = &entry->cfge;
-	if (cfge->bitmap_stg & cpu_to_le32(BIT(port)))
+	if (entry->data.bitmap_stg & BIT(port))
 		goto unlock_vft;
 
-	cfge->bitmap_stg |= cpu_to_le32(BIT(port));
-	err = ntmp_vft_update_entry(&priv->ntmp, vid, cfge);
+	entry->data.bitmap_stg |= BIT(port);
+	err = ntmp_vft_update_entry(&priv->ntmp, &entry->data);
 	if (err) {
 		dev_err(priv->dev,
 			"Failed to update VLAN %u entry on port %d\n",
@@ -1585,7 +1574,7 @@ static int netc_port_set_vlan_entry(struct netc_port *np, u16 vid,
 	return 0;
 
 restore_bitmap_stg:
-	cfge->bitmap_stg &= cpu_to_le32(~BIT(port));
+	entry->data.bitmap_stg &= ~BIT(port);
 	if (changed) {
 		entry->untagged_port_bitmap ^= BIT(port);
 		/* Recover the corresponding ETT entry. It doesn't matter
@@ -1606,7 +1595,6 @@ static int netc_port_del_vlan_entry(struct netc_port *np, u16 vid)
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_vlan_entry *entry;
-	struct vft_cfge_data *cfge;
 	int port = np->dp->index;
 	u32 vlan_port_bitmap;
 	int err = 0;
@@ -1617,9 +1605,8 @@ static int netc_port_del_vlan_entry(struct netc_port *np, u16 vid)
 	if (!entry)
 		goto unlock_vft;
 
-	cfge = &entry->cfge;
 	vlan_port_bitmap = FIELD_GET(VFT_PORT_MEMBERSHIP,
-				     le32_to_cpu(cfge->bitmap_stg));
+				     entry->data.bitmap_stg);
 	/* If the VID is a VLAN-unaware PVID, we need to clear the CPU
 	 * port bit of vlan_port_bitmap, so that the VLAN entry can be
 	 * deleted if no user ports use this VLAN.
@@ -1646,10 +1633,10 @@ static int netc_port_del_vlan_entry(struct netc_port *np, u16 vid)
 	if (!(vlan_port_bitmap & BIT(port)))
 		goto unlock_vft;
 
-	cfge->bitmap_stg &= cpu_to_le32(~BIT(port));
-	err = ntmp_vft_update_entry(&priv->ntmp, vid, cfge);
+	entry->data.bitmap_stg &= ~BIT(port);
+	err = ntmp_vft_update_entry(&priv->ntmp, &entry->data);
 	if (err) {
-		cfge->bitmap_stg |= cpu_to_le32(BIT(port));
+		entry->data.bitmap_stg |= BIT(port);
 		goto unlock_vft;
 	}
 
diff --git a/drivers/net/dsa/netc/netc_switch.h b/drivers/net/dsa/netc/netc_switch.h
index 3c8dd539ed830..c61d3e3a366a0 100644
--- a/drivers/net/dsa/netc/netc_switch.h
+++ b/drivers/net/dsa/netc/netc_switch.h
@@ -141,10 +141,9 @@ struct netc_fdb_entry {
 };
 
 struct netc_vlan_entry {
-	u16 vid;
 	u32 ect_gid;
 	u32 untagged_port_bitmap;
-	struct vft_cfge_data cfge;
+	struct vft_entry_data data;
 	struct hlist_node node;
 };
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index dd5d72dcf10f2..6082c2c31c1e4 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -524,6 +524,62 @@ static const struct ntmp_tbl_ops *ntmp_get_fdbt_ops(u8 version)
 	}
 }
 
+static void ntmp_vft_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct vft_entry_data *e = entry;
+	struct vft_req_ua *req = buf;
+	struct vft_cfge_data *cfge;
+
+	/* Currently, there is no need to support NTMP_AM_ENTRY_ID */
+	if (access_method == NTMP_AM_EXACT_KEY)
+		req->ak.exact.vid = cpu_to_le16(e->vid);
+
+	cfge = &req->cfge;
+	cfge->bitmap_stg = cpu_to_le32(e->bitmap_stg);
+	cfge->fid = cpu_to_le16(e->fid);
+	cfge->cfg = cpu_to_le16(e->cfg);
+	cfge->eta_port_bitmap = cpu_to_le32(e->eta_port_bitmap);
+	cfge->et_eid = cpu_to_le32(e->et_eid);
+}
+
+static void ntmp_vft_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const struct vft_resp_query *resp = buf;
+	const struct vft_cfge_data *cfge;
+	struct vft_entry_data *e = entry;
+
+	e->entry_id = le32_to_cpu(resp->entry_id);
+	if (only_eid)
+		return;
+
+	e->status = le32_to_cpu(resp->status);
+	e->vid = le16_to_cpu(resp->vid);
+
+	cfge = &resp->cfge;
+	e->bitmap_stg = le32_to_cpu(cfge->bitmap_stg);
+	e->fid = le16_to_cpu(cfge->fid);
+	e->cfg = le16_to_cpu(cfge->cfg);
+	e->eta_port_bitmap = le32_to_cpu(cfge->eta_port_bitmap);
+	e->et_eid = le32_to_cpu(cfge->et_eid);
+}
+
+static const struct ntmp_tbl_ops vft_ops_v0 = {
+	.req_ua_len = sizeof(struct vft_req_ua),
+	.resp_query_len = sizeof(struct vft_resp_query),
+	.pack = ntmp_vft_pack_v0,
+	.unpack = ntmp_vft_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_vft_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &vft_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -1200,43 +1256,51 @@ EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_port_dynamic_entries);
  * ntmp_vft_set_entry - add an entry into the VLAN filter table or update
  * the configuration element data of the specified VLAN filter entry
  * @user: target ntmp_user struct
- * @vid: VLAN ID
- * @cmd: command type, NTMP_CMD_ADD or NTMP_CMD_UPDATE
- * @cfge: configuration element data
+ * @cmd: command type, NTMP_CMD_AQ or NTMP_CMD_UPDATE
+ * @entry: the entry data, entry->vid selects the VLAN filter entry and
+ * the configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_vft_set_entry(struct ntmp_user *user, u16 vid, int cmd,
-			      const struct vft_cfge_data *cfge)
+static int ntmp_vft_set_entry(struct ntmp_user *user, int cmd,
+			      struct vft_entry_data *entry)
 {
+	u8 version = user->tbl_ver[NTMP_VFT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
-	struct vft_req_ua *req;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	u32 len;
 	int err;
 
-	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
-		return -EINVAL;
+	ops = ntmp_get_vft_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_VFT_ID],
-		      0, NTMP_GEN_UA_CFGEU);
-	req->ak.exact.vid = cpu_to_le16(vid);
-	req->cfge = *cfge;
+	ntmp_fill_crd(buf, version, 0, NTMP_GEN_UA_CFGEU);
+	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
 
 	/* Request header */
-	len = NTMP_LEN(swcbd.size, NTMP_STATUS_RESP_LEN);
+	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_VFT_ID,
 			      cmd, NTMP_AM_EXACT_KEY);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err)
+		goto unlock_cbdr;
+
+	if (cmd == NTMP_CMD_AQ)
+		ops->unpack(buf, (void *)entry, true);
+
+unlock_cbdr:
 	ntmp_unlock_cbdr(cbdr);
 
 	return err;
@@ -1245,21 +1309,24 @@ static int ntmp_vft_set_entry(struct ntmp_user *user, u16 vid, int cmd,
 /**
  * ntmp_vft_add_entry - add an entry into the VLAN filter table
  * @user: target ntmp_user struct
- * @vid: VLAN ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->vid is the VLAN ID and the configuration
+ * element data provides the values. Since the entry ID is assigned by the
+ * hardware, so entry->entry_id is a returned value for the driver to use,
+ * the driver can update/delete/query the entry based on the entry_id.
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_vft_add_entry(struct ntmp_user *user, u16 vid,
-		       const struct vft_cfge_data *cfge)
+int ntmp_vft_add_entry(struct ntmp_user *user,
+		       struct vft_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_vft_set_entry(user, vid, NTMP_CMD_ADD, cfge);
+	err = ntmp_vft_set_entry(user, NTMP_CMD_AQ, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to add %s entry, vid: %u, err: %pe\n",
-			ntmp_table_name(NTMP_VFT_ID), vid, ERR_PTR(err));
+			ntmp_table_name(NTMP_VFT_ID), entry->vid,
+			ERR_PTR(err));
 
 	return err;
 }
@@ -1269,21 +1336,22 @@ EXPORT_SYMBOL_GPL(ntmp_vft_add_entry);
  * ntmp_vft_update_entry - update the configuration element data of the
  * specified VLAN filter entry
  * @user: target ntmp_user struct
- * @vid: VLAN ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->vid selects the VLAN filter entry and
+ * the configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_vft_update_entry(struct ntmp_user *user, u16 vid,
-			  const struct vft_cfge_data *cfge)
+int ntmp_vft_update_entry(struct ntmp_user *user,
+			  struct vft_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_vft_set_entry(user, vid, NTMP_CMD_UPDATE, cfge);
+	err = ntmp_vft_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry, vid: %u, err: %pe\n",
-			ntmp_table_name(NTMP_VFT_ID), vid, ERR_PTR(err));
+			ntmp_table_name(NTMP_VFT_ID), entry->vid,
+			ERR_PTR(err));
 
 	return err;
 }
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index f75129af40606..d75cde81f81cf 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -291,6 +291,15 @@ struct fdbt_resp_query {
 	u8 resv[3];
 };
 
+/* VLAN Filter Table Configuration Element Data */
+struct vft_cfge_data {
+	__le32 bitmap_stg;
+	__le16 fid;
+	__le16 cfg;
+	__le32 eta_port_bitmap;
+	__le32 et_eid;
+};
+
 /* Access Key Format of VLAN Filter Table */
 struct vft_ak_exact {
 	__le16 vid; /* bit0~11: VLAN ID, other bits are reserved */
@@ -316,6 +325,14 @@ struct vft_req_qd {
 	union vft_access_key ak;
 };
 
+struct vft_resp_query {
+	__le32 status;
+	__le32 entry_id;
+	__le16 vid; /* KEYE_DATA */
+	__le16 resv;
+	struct vft_cfge_data cfge;
+};
+
 /* Egress Treatment Table Request Data Buffer Format of Update and Add
  * actions
  */
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 411a3f67c0268..202fd49ac8933 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -196,14 +196,19 @@ struct fdbt_entry_data {
 #define FDBT_ACT_FLAG		BIT(7)
 };
 
-struct vft_cfge_data {
-	__le32 bitmap_stg;
+struct vft_entry_data {
+	u16 vid;
+	u32 status; /* resume entry ID */
+	u32 entry_id; /* hardware assigns entry ID */
+
+	/* CFGE_DATA */
+	u32 bitmap_stg;
 #define VFT_PORT_MEMBERSHIP	GENMASK(23, 0)
 #define VFT_STG_ID_MASK		GENMASK(27, 24)
 #define VFT_STG_ID(g)		FIELD_PREP(VFT_STG_ID_MASK, (g))
-	__le16 fid;
+	u16 fid;
 #define VFT_FID			GENMASK(11, 0)
-	__le16 cfg;
+	u16 cfg;
 #define VFT_MLO			GENMASK(2, 0)
 #define VFT_MFO			GENMASK(4, 3)
 #define VFT_IPMFE		BIT(6)
@@ -212,9 +217,9 @@ struct vft_cfge_data {
 #define VFT_SFDA		BIT(10)
 #define VFT_OSFDA		BIT(11)
 #define VFT_FDBAFSS		BIT(12)
-	__le32 eta_port_bitmap;
+	u32 eta_port_bitmap;
 #define VFT_ETA_PORT_BITMAP	GENMASK(23, 0)
-	__le32 et_eid;
+	u32 et_eid;
 };
 
 struct ett_cfge_data {
@@ -300,10 +305,10 @@ int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
 int ntmp_fdbt_update_activity_element(struct ntmp_user *user);
 int ntmp_fdbt_delete_ageing_entries(struct ntmp_user *user, u8 act_cnt);
 int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port);
-int ntmp_vft_add_entry(struct ntmp_user *user, u16 vid,
-		       const struct vft_cfge_data *cfge);
-int ntmp_vft_update_entry(struct ntmp_user *user, u16 vid,
-			  const struct vft_cfge_data *cfge);
+int ntmp_vft_add_entry(struct ntmp_user *user,
+		       struct vft_entry_data *entry);
+int ntmp_vft_update_entry(struct ntmp_user *user,
+			  struct vft_entry_data *entry);
 int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid);
 int ntmp_ett_add_entry(struct ntmp_user *user, u32 entry_id,
 		       const struct ett_cfge_data *cfge);
-- 
2.34.1


