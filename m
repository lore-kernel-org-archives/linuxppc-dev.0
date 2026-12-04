Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEBD606A335
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JAwSvwca
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjKh65fRz2xmV;
	Fri, 04 Dec 2026 18:09:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::6" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796368168;
	cv=pass; b=gUKdlzmf2U3ZeLeqej10rNdluZHJVmkam+um1u90F1UOCPrgalqt2nhqxBZsqJNV9iyGzmlbALQmc9xtObRdBwYAtxg+xalHvBPTWhni0cPntlyXUf9Im6v9Evzy28frabksK+2KvWT8yzZVnWaqzyl0S98GRVDl4lemW8RJ/FgWzKiEb86qRU9IcT8yKNj27Tsywxr1Fbwq3AAQlAZ8O8WQoW5pt5yAZTmePJ/B/Sju+dMJX75LDZCodXheLG7E962CAfIjhbLS2s4s5uDHooKXjQbEZy7N+/bpu3jbm8VdgSp+o5U0UdDTpt+WtLEgjdwd88e3/yhVFD3b9GKVsA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796368168; c=relaxed/relaxed;
	bh=QjlkaIh0m0NobbqsRtKx4glZG5ahs8ogNob2HB6D91o=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=fw8qnIj5vCAhVYt/D/4e0U62834Mnys6hS9F6EJF0azMGj0OpqLuZrAYMkpzN4oSAHRqCk5IaJNG3n7o3F4d4Ab6Dg+tpJ728vKzr/sqxCntyQ2K9Kt7cgt75R2GZM6nwgjnvuwkLjEVE7r/JYFfATox3TbMCjrybw7f/GHduaOqQkuLvlg43Abmpnw9HpocBKIkOOqEHJMgRBg0+VJUdlJJz2yaKb4TyL5ywMrAV4AcUTcmiqcHyOKV2eEOXEJyFpXhbyJApZezSjp/jhA6ce0urBmG0o/IAwPk986V+cFKq0gP+jArrrDYNIFPpj2YU4e+pYLUXhgIYC+UfWhlLg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JAwSvwca; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JAwSvwca;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjKg3LYSz2yLH
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:09:27 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HIPiUOYI6h/Cb2R5L7mhA7KWIuNNh1THCkARdUcXNw/3dN4EUji/Frk45UgjpUCVIoHHY4WHccZcmcYncUYrPHc0d7XrLnAZcthralq+lYWawSccuhTotvKvd+mf9UF4wmtZ4EBCBo77099cgzElCftapObgPdyqpRzQ5TI6VZHsurpNY6uh3Ug+9if4kNcOxhjlTkt90hd/HOE0zBsUR8AHIkoLrGtxyGHFwpfh1sjN8UadOex2m0c8U4xgGjz/ZN4s0ZlUbG2oW55ffG4upVJZAq0uBkfrdP8rhayn7/FJuvHK6fD9goOGufvkeu2t7+WVxec0UNqJ5EEY0IdyYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QjlkaIh0m0NobbqsRtKx4glZG5ahs8ogNob2HB6D91o=;
 b=kYXKcYm+VpVhllwfy+NaAZFHONkyghRvJGivShfmfr6ymLj6Tsj6YzQ8fsVhI3F9HJzuH1YOIe65hZ36oe+P9oyqDuMsuP9/kwxLmXCvx/oUJYi4v4BzZP9ix7S27/nVTznOrVIJYdtSuiCjbDJr2L09ROtCPIlRv+Wd0nldkwtOrhBc4Ml1f9YqnCg7B3JoAYtQJHjDgEpaA90k7eHA8G5ZI5EH5fLWNp04ZG2taPjAx0UC0LJVKeANO0JDT6LyQRy+4KPFHCjvVwv3Ribfhdrq07NbdfBz+PiWIcUg0+XIV8yXoZ43TO5Sy4j6G93pDxGsk/cuNdTox8WTK8fqmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QjlkaIh0m0NobbqsRtKx4glZG5ahs8ogNob2HB6D91o=;
 b=JAwSvwcamyhtvQObQeG63sc7+mJlvNW5UTXVq+Fee+h5IW4c+RiUDiWAIyv8/X6abnVr2c1NRTEJqght2anIsC0AdebRa4ofxuDnrunX9wSOXoNXLuKFQYBJMJfgMtz9ENUmS4Mj8OcwJ9PIGZZq080n2FSw1gQpZXsIig+cwG4HHtj59pIIbBuVgwk38AS3dMOTnk1XsuP26wd02m1E6IwHpUJkO2OBTdYtx5v7lnnz+HTaeGx4X8YS+VhrsMzxhAL9lVb2Oyzrz8pyTaPzI1sCntilAG1t2rmjkUg/uam8J/16dO9DzZw6Uq26hT4xpU04A0qqRE6Brp0VvYJcmw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMBPR04MB11763.eurprd04.prod.outlook.com (2603:10a6:20b:6f2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 07:09:08 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 07:09:08 +0000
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
Subject: [PATCH net-next 01/14] net: enetc: use an ID-indexed array to track NTMP table versions
Date: Fri,  4 Dec 2026 15:13:57 +0800
Message-Id: <20261204071410.692071-2-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204071410.692071-1-wei.fang@oss.nxp.com>
References: <20261204071410.692071-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0033.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::21) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 49f87a64-62b7-46c0-98de-08df51d57d8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|22082099003|18002099003|921020|10067099003|56012099006|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261102130727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	L7WCdTjdQCkxCImgKOwTitGHsXgX/tUrJjeCP3yVK1H5BGw3+VFgJgqfZI6u7EhGcrQz4PP6T+w9SmzA+ahsw75Ksk0FhtQRNmfeZtE7n5Rc0w6Ml+GIdqex8TL9wfQ4CVCHvnL2L2Kpms2gLCyEpeyLj3mE5ZLfScB05Mx5T82q3O1Qw5GPnXNZKMDwtUWW1kQVPX6wiDnmHavjiqofSMaWV+7QH1QyGDBN/tGfyjfiCg5xKUTxT+mRItCVBkNYL0kH23ifvDjcfUW+5uh3Tr6lQ3JrsjJzlm7Tle6K/6DhWNvFTJXceQVpVcc013mLGfYw7rpfuwk6Cpn46UY+aIHRoIBA/9XPDNy1E6Ibxz4e4Ww3PHzWucQLJBnJR0QZKHXgpzOaWB81n8WqbMhRP0xG+zVZK+3Xh/b6DMCucpM95gr0xvXGHroSaF4hwZUhpRZXviFY50EDCq35VHWLmZBe5YgXI+uH5I5IknuhdhfAB3Vl+WeMCYnZbRHgKTwRgELpHten+4bF4umCsPLIzfW+Od4VcbadJ2ziaBh56IkLtzUnfkUHkH01o/wqSkSibwli03FuEDFUFO1582Y2nkUbjIUhYWMFx42bVySJuAsnNM7yjFAAA0XYZ8WRGorUt9RS9tF2zCJAc+2ZaIq0XYpwwu9LB2MJwKteN1Ofwx/3fgBog2MYuLy32psHJPUc88N34rQicIisfAHDMku5Qg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR04MB7216.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261102130727099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f98t12w7Rsnk0j3XSXQqF0/3Lw8nA97f/ri9BvJP4poA6vpyTA/4/aBf7v7w?=
 =?us-ascii?Q?OsRice7mRomX7IwtlMKcvPW1nL5wrkhuWovPlUWVMYNFUqaOqP/wDcPEfhWV?=
 =?us-ascii?Q?/KcBW2kpmkKwoqaVyshv+yqPNQIiGnxFXZWQl/R/PGga7E1qqz6FQxFoeFq3?=
 =?us-ascii?Q?Droh2hhV1WpHdXIC72A4hlL50gGB8sLUUcIFOk7atYiTHBxmL3ihSKYnC9lW?=
 =?us-ascii?Q?3YVubFx4t9wmfHxO+HU/aq7p75arvs26Iz8aWjzxJW3efaW1+bp93ZTCMc8Z?=
 =?us-ascii?Q?7oizN5gG9zypa2IKqEqDaOhaEseW5GY5WnOt8lNrwpP7W7p0tndocrgff8WE?=
 =?us-ascii?Q?JGq69XqLrl/3IUnnFvbp/3BBHNno+K6LckIPNoyhDQVd3hwEFIB9HVQuWary?=
 =?us-ascii?Q?VthypTsBwB6hT7lj+vSxVt/zoVTC0JHzp4M8GYfo2wIB0LXbq+6jbomxQHKt?=
 =?us-ascii?Q?08TyyT/nxf8HUTUnArwRWPPGJAjOwRtibnVkK5UIN9WxG5/DgvWQCixRID7h?=
 =?us-ascii?Q?t8Ip+Nlh4nZJ/fKUPFZpXwcuMwuKNOzNHTeXjJc3N6DNDqh/OvxCIZEHFZGG?=
 =?us-ascii?Q?KYGvgVunWItHfIefLWs7g3ec3mc50r+pm5MzEtJdNW1p2blnpTCq1w2JBaVg?=
 =?us-ascii?Q?th6JnrAe+oGxA3D1X63UyXeKa7/yF4kHjYEPo/N6JuChkpaN83pmqi1RvXJv?=
 =?us-ascii?Q?t/+sFfNBfPHnpJP2uVJluuD8hXY6keH+Fp+/Lj/HLsgdxYyk/ltqf2B+e8mc?=
 =?us-ascii?Q?lv6rBitfuhD8eJH+xlJL2AMY6tZ2KCSLIGoF+qe4pfqaV/quATqvrgwagR4u?=
 =?us-ascii?Q?2aGYeah8gwDbKOPM2U00mJnP8Ms3g8BvSn3HynGVdoFxriQrW6eC9zhkeHKp?=
 =?us-ascii?Q?skNPRL3Nv20YBatKXaP8tWrFNoP2YNBhHyDKHfEvZyHtZSBINC6WNzbeiSYB?=
 =?us-ascii?Q?RGuPYh555fRZ2OWdFyb/2KsNWYIRVVoe2lme2rb2BMokkrsEgtVaMP1Xog9b?=
 =?us-ascii?Q?+kq+18JXfJ0BUISAt3alhPUwnpAHBSCFAsQ3+p/sgizRp7E5QDBKDATqDwgx?=
 =?us-ascii?Q?r2lJbq3nOgJYfQKEbTjuKps1n/3AdkOnozSjgE+sP0DCLMhNws//mC2qI45r?=
 =?us-ascii?Q?ibeEELdf2fUviujKmm0K5Y6e7Erauoqv5lTU0hz4rSg9fVthVa1L6LEpkKH7?=
 =?us-ascii?Q?IIz6wwyQoTMkAfD4FyhaR/pL6iiwoTYsGYFZys29TaSmsxQv/cVBk8ww0B3Q?=
 =?us-ascii?Q?TKhMfVK0onUL8SSwUHbtv/lxR/4REHCZqTUO/Ucro1XTdewnfzfRdkvgCVEk?=
 =?us-ascii?Q?nwFUeopFgtNC6Z0EPa74vnPKpCpekMm6aLg8V/FBw7ufpmtlfd4lABejHtcP?=
 =?us-ascii?Q?Oz5Dp2N+470oq56AEB/JtponnFIQ1xmmhpPbsS39ywA1ONOkFlPbvFDJsksu?=
 =?us-ascii?Q?lDVXjbXtUT3MoFQjFohauRFtWuBwfyBEC4EShCJAOSLZ/x8OcRbNkiaIhJrK?=
 =?us-ascii?Q?489j3Zw+vPMoWRJSJaL9FV62jAJ52iGRxR+m7WZtpl0u6PZhq0sj7cPDw0Im?=
 =?us-ascii?Q?hKE2FOBEC3HerYfbWTtNuKb/JBu0RfG0+6mYzE+VXIP34RjZ58cWSqulz87M?=
 =?us-ascii?Q?PgTnTlcSgPjISiBabbsQhQTzO/wnMrDZOFP9FuyEmJQ/BjA4kIl7XT7YipoU?=
 =?us-ascii?Q?S0ECqaSCbf+OOqZWgneR7NFQzKgyapvIgugnfWjKsKCt0Jq7G42agr1IgeHD?=
 =?us-ascii?Q?JGD1zK0LiCFlbyLlfpsS+MBSbvNa3FExFX4teBWljH8q9P3024u5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49f87a64-62b7-46c0-98de-08df51d57d8a
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:09:08.7855
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QVWggLNr3K1ns/lafKXATCPCnzrXunKNgEa7QGJVvXyCeO4/u4e80xGLPFqB+v0oTBZpDx7OVvdxUoI9OMqfjPZnJoXA7guC6LMypSoEn9osX7N3Gxkb6V/dzT5LgdcM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB11763
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

The NTMP table versions are kept in struct netc_tbl_vers, one named
u8 field per table, while the table IDs are duplicated as private
macros in ntmp.c. Callers must pick the right field by hand, and the
version has to be passed around even though the table ID is known.

Move the table IDs into a public enum ntmp_tbl_id with an
NTMP_TBL_MAX_ID sentinel, and replace the per-table fields with a
single u8 tbl_ver[NTMP_TBL_MAX_ID] indexed by table ID. Update the
call sites accordingly and drop the redundant tbl_ver argument from
ntmp_delete_entry_by_id().

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              |  2 +-
 .../net/ethernet/freescale/enetc/enetc4_pf.c  |  2 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 67 ++++++++-----------
 include/linux/fsl/ntmp.h                      | 23 ++++---
 4 files changed, 43 insertions(+), 51 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 6c19b3a811aa9..b071c0c1e46a5 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -397,7 +397,7 @@ static void netc_init_ntmp_tbl_versions(struct netc_switch *priv)
 	struct ntmp_user *ntmp = &priv->ntmp;
 
 	/* All tables default to version 0 */
-	memset(&ntmp->tbl, 0, sizeof(ntmp->tbl));
+	memset(ntmp->tbl_ver, 0, sizeof(ntmp->tbl_ver));
 }
 
 static int netc_init_all_cbdrs(struct netc_switch *priv)
diff --git a/drivers/net/ethernet/freescale/enetc/enetc4_pf.c b/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
index b7e7201e6a71a..3074b8aac556f 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
@@ -470,7 +470,7 @@ static int enetc4_init_ntmp_user(struct enetc_si *si)
 	int err;
 
 	/* For ENETC 4.1, all table versions are 0 */
-	memset(&user->tbl, 0, sizeof(user->tbl));
+	memset(user->tbl_ver, 0, sizeof(user->tbl_ver));
 
 	err = enetc4_setup_cbdr(si);
 	if (err)
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 0d83f0c9dc6ee..1fb7aa7a6e62e 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -18,16 +18,6 @@
 #define NTMP_BASE_ADDR_ALIGN		128
 #define NTMP_DATA_ADDR_ALIGN		32
 
-/* Define NTMP Table ID */
-#define NTMP_MAFT_ID			1
-#define NTMP_RSST_ID			3
-#define NTMP_IPFT_ID			13
-#define NTMP_FDBT_ID			15
-#define NTMP_VFT_ID			18
-#define NTMP_ETT_ID			33
-#define NTMP_ECT_ID			39
-#define NTMP_BPT_ID			41
-
 /* Generic Update Actions for most tables */
 #define NTMP_GEN_UA_CFGEU		BIT(0)
 #define NTMP_GEN_UA_STSEU		BIT(1)
@@ -323,8 +313,7 @@ static const char *ntmp_table_name(int tbl_id)
 }
 
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
-				   u8 tbl_ver, u32 entry_id, u32 req_len,
-				   u32 resp_len)
+				   u32 entry_id, u32 req_len, u32 resp_len)
 {
 	struct netc_swcbd swcbd = {
 		.size = max(req_len, resp_len),
@@ -338,7 +327,7 @@ static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 	if (err)
 		return err;
 
-	ntmp_fill_crd_eid(req, tbl_ver, 0, 0, entry_id);
+	ntmp_fill_crd_eid(req, user->tbl_ver[tbl_id], 0, 0, entry_id);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(req_len, resp_len),
 			      tbl_id, NTMP_CMD_DELETE, NTMP_AM_ENTRY_ID);
 
@@ -413,7 +402,8 @@ int ntmp_maft_add_entry(struct ntmp_user *user, u32 entry_id,
 		return err;
 
 	/* Set mac address filter table request data buffer */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl.maft_ver, 0, 0, entry_id);
+	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_MAFT_ID], 0, 0,
+			  entry_id);
 	req->keye = maft->keye;
 	req->cfge = maft->cfge;
 
@@ -446,7 +436,7 @@ int ntmp_maft_query_entry(struct ntmp_user *user, u32 entry_id,
 	if (err)
 		return err;
 
-	ntmp_fill_crd_eid(req, user->tbl.maft_ver, 0, 0, entry_id);
+	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_MAFT_ID], 0, 0, entry_id);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = ntmp_query_entry_by_id(cbdr, NTMP_MAFT_ID, req, &swcbd, true);
@@ -466,8 +456,8 @@ EXPORT_SYMBOL_GPL(ntmp_maft_query_entry);
 
 int ntmp_maft_delete_entry(struct ntmp_user *user, u32 entry_id)
 {
-	return ntmp_delete_entry_by_id(user, NTMP_MAFT_ID, user->tbl.maft_ver,
-				       entry_id, NTMP_EID_REQ_LEN, 0);
+	return ntmp_delete_entry_by_id(user, NTMP_MAFT_ID, entry_id,
+				       NTMP_EID_REQ_LEN, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_maft_delete_entry);
 
@@ -490,7 +480,7 @@ int ntmp_rsst_update_entry(struct ntmp_user *user, const u32 *table,
 		return err;
 
 	/* Set the request data buffer */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl.rsst_ver, 0,
+	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_RSST_ID], 0,
 			  NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU, 0);
 	for (i = 0; i < count; i++)
 		req->groups[i] = (u8)(table[i]);
@@ -529,7 +519,7 @@ int ntmp_rsst_query_entry(struct ntmp_user *user, u32 *table, int count)
 		return err;
 
 	/* Set the request data buffer */
-	ntmp_fill_crd_eid(req, user->tbl.rsst_ver, 0, 0, 0);
+	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_RSST_ID], 0, 0, 0);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(sizeof(*req), swcbd.size),
 			      NTMP_RSST_ID, NTMP_CMD_QUERY, NTMP_AM_ENTRY_ID);
 
@@ -584,7 +574,7 @@ int ntmp_ipft_add_entry(struct ntmp_user *user,
 	 * the entry. The STSE_DATA is not present in the request data for
 	 * 'Add' operation.
 	 */
-	ntmp_fill_crd(&req->crd, user->tbl.ipft_ver, NTMP_QA_ENTRY_ID,
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_IPFT_ID], NTMP_QA_ENTRY_ID,
 		      NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU);
 	req->ak.keye = entry->keye;
 	req->cfge = entry->cfge;
@@ -623,9 +613,7 @@ int ntmp_ipft_delete_entry(struct ntmp_user *user, u32 entry_id)
 {
 	u32 req_len = sizeof(struct ipft_req_qd);
 
-	return ntmp_delete_entry_by_id(user, NTMP_IPFT_ID,
-				       user->tbl.ipft_ver,
-				       entry_id, req_len,
+	return ntmp_delete_entry_by_id(user, NTMP_IPFT_ID, entry_id, req_len,
 				       NTMP_STATUS_RESP_LEN);
 }
 EXPORT_SYMBOL_GPL(ntmp_ipft_delete_entry);
@@ -657,7 +645,7 @@ int ntmp_fdbt_add_entry(struct ntmp_user *user, u32 *entry_id,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, NTMP_QA_ENTRY_ID,
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], NTMP_QA_ENTRY_ID,
 		      NTMP_GEN_UA_CFGEU);
 	req->ak.exact.keye = *keye;
 	req->cfge = *cfge;
@@ -715,7 +703,7 @@ int ntmp_fdbt_update_entry(struct ntmp_user *user, u32 entry_id,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, NTMP_GEN_UA_CFGEU);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, NTMP_GEN_UA_CFGEU);
 	req->ak.eid.entry_id = cpu_to_le32(entry_id);
 	req->cfge = *cfge;
 
@@ -747,9 +735,7 @@ int ntmp_fdbt_delete_entry(struct ntmp_user *user, u32 entry_id)
 {
 	u32 req_len = sizeof(struct fdbt_req_qd);
 
-	return ntmp_delete_entry_by_id(user, NTMP_FDBT_ID,
-				       user->tbl.fdbt_ver,
-				       entry_id, req_len,
+	return ntmp_delete_entry_by_id(user, NTMP_FDBT_ID, entry_id, req_len,
 				       NTMP_STATUS_RESP_LEN);
 }
 EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_entry);
@@ -785,7 +771,7 @@ int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, 0);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, 0);
 	req->ak.search.resume_eid = cpu_to_le32(*resume_entry_id);
 	req->ak.search.cfge.port_bitmap = cpu_to_le32(BIT(port));
 	/* Match CFGE_DATA[PORT_BITMAP] field */
@@ -857,7 +843,8 @@ int ntmp_fdbt_update_activity_element(struct ntmp_user *user)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, FDBT_UA_ACTEU);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID],
+		      0, FDBT_UA_ACTEU);
 	req->ak.search.resume_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
 	req->ak.search.cfge.cfg = cpu_to_le32(FDBT_DYNAMIC);
 	req->ak.search.cfge_mc = FDBT_CFGE_MC_DYNAMIC;
@@ -910,7 +897,7 @@ int ntmp_fdbt_delete_ageing_entries(struct ntmp_user *user, u8 act_cnt)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, 0);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, 0);
 	req->ak.search.resume_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
 	req->ak.search.cfge.cfg = cpu_to_le32(FDBT_DYNAMIC);
 	req->ak.search.acte = act_cnt;
@@ -961,7 +948,7 @@ int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, 0);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, 0);
 	req->ak.search.resume_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
 	req->ak.search.cfge.port_bitmap = cpu_to_le32(BIT(port));
 	req->ak.search.cfge.cfg = cpu_to_le32(FDBT_DYNAMIC);
@@ -1015,7 +1002,8 @@ static int ntmp_vft_set_entry(struct ntmp_user *user, u16 vid, int cmd,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.vft_ver, 0, NTMP_GEN_UA_CFGEU);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_VFT_ID],
+		      0, NTMP_GEN_UA_CFGEU);
 	req->ak.exact.vid = cpu_to_le16(vid);
 	req->cfge = *cfge;
 
@@ -1101,7 +1089,7 @@ int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.vft_ver, 0, 0);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_VFT_ID], 0, 0);
 	req->ak.exact.vid = cpu_to_le16(vid);
 
 	/* Request header */
@@ -1150,7 +1138,7 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, u32 entry_id,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl.ett_ver, 0,
+	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_ETT_ID], 0,
 			  NTMP_GEN_UA_CFGEU, entry_id);
 	req->cfge = *cfge;
 
@@ -1220,8 +1208,8 @@ EXPORT_SYMBOL_GPL(ntmp_ett_update_entry);
  */
 int ntmp_ett_delete_entry(struct ntmp_user *user, u32 entry_id)
 {
-	return ntmp_delete_entry_by_id(user, NTMP_ETT_ID, user->tbl.ett_ver,
-				       entry_id, NTMP_EID_REQ_LEN, 0);
+	return ntmp_delete_entry_by_id(user, NTMP_ETT_ID, entry_id,
+				       NTMP_EID_REQ_LEN, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_ett_delete_entry);
 
@@ -1247,7 +1235,8 @@ int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd_eid(req, user->tbl.ect_ver, 0, ECT_UA_STSEU, entry_id);
+	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_ECT_ID], 0,
+			  ECT_UA_STSEU, entry_id);
 
 	/* Request header */
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
@@ -1284,7 +1273,7 @@ int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
 	 * which is maintained by the hardware. The BPSE_DATA is not present in
 	 * the request data for 'Update' operation.
 	 */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl.bpt_ver, 0,
+	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_BPT_ID], 0,
 			  NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU, entry_id);
 	req->cfge = *cfge;
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 764ef28926085..d21218ad33395 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -30,15 +30,18 @@ struct netc_cbdr_regs {
 	void __iomem *lenr;
 };
 
-struct netc_tbl_vers {
-	u8 maft_ver;
-	u8 rsst_ver;
-	u8 fdbt_ver;
-	u8 vft_ver;
-	u8 bpt_ver;
-	u8 ipft_ver;
-	u8 ett_ver;
-	u8 ect_ver;
+enum ntmp_tbl_id {
+	NTMP_MAFT_ID		= 1,
+	NTMP_RSST_ID		= 3,
+	NTMP_IPFT_ID		= 13,
+	NTMP_FDBT_ID		= 15,
+	NTMP_VFT_ID		= 18,
+	NTMP_ETT_ID		= 33,
+	NTMP_ECT_ID		= 39,
+	NTMP_BPT_ID		= 41,
+
+	/* Add new table ID above here */
+	NTMP_TBL_MAX_ID,
 };
 
 struct netc_swcbd {
@@ -70,7 +73,7 @@ struct ntmp_user {
 	int cbdr_num;	/* number of control BD ring */
 	struct device *dev;
 	struct netc_cbdr *ring;
-	struct netc_tbl_vers tbl;
+	u8 tbl_ver[NTMP_TBL_MAX_ID];
 
 	/* NTMP table bitmaps for resource management */
 	u32 ett_bitmap_size;
-- 
2.34.1


