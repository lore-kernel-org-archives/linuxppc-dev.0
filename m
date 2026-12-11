Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9881D606A6B0
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=f5wbfdQV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlzlq4W9Nz2yVF;
	Fri, 11 Dec 2026 17:13:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969607;
	cv=pass; b=jON8a9GdhTstIHektKBNRCuxyMuW8ibtMQK8m60keT1RGeG3mLi9rNSbAM/YsvMA0XiI+yOkmj78OukmMrQq/tRWC6V2mkP98bauV5o/rj92dx42LAZJhNZ6/mAgnrZEf/2RpOwevy5FX5/+eyh0hk5iYx89qQua45pPjvM77WIwDJZ4xlADa9nJSlTc9tw9yokOrieAgXajrYGW7lcD/Cu8nS27A6J95gBOwKW8I2V9h9Gnx+JTUWaKfVWPtg6t4k+zZPUF9VGgodoQSdqjRUDl3gl1uVBJW+WACkkWTlGHwckMBXHGTPVo3owanb5IsA1jGUqMZEj/z/eInkKO7A==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969607; c=relaxed/relaxed;
	bh=xZ35ZolrbKDwyzOQ48dMLMjeNncQEMNEEkC6Y1OFI+8=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=E4tPeazPt2LsS8ndfi1n0VxHEKrrFSL/ueUP7untO9qWhTKAysLslhfcGImKSz7+vXwkgzEV2G5rvTsyNO9U4nEmpRRfCEnw0LxhzBAWJVw7x7n1+3x27Yo6IaDu7y87jz/vB31wYxuRpafgVnCdM6CONWcDSMAJPi3lD8T77qDsqhCyyIUXXrkZNk9j/DZ9MRjDj5j7nqlTY5y6HGA6nyIuLXLYbYNXRRQOcWz8fVAZpYy9NY3Ur9RrTI4Ml6SqWlpG/CGXDsWr9CtewSIO+YkVon/jh4WryMhDjlMyczCWVEgNkJg/D3nkxlf88jB/iaU+d7ULLraTWMN2OpFpeg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=f5wbfdQV; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=f5wbfdQV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlzlp26DDz2xfX
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:13:25 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QcE8UQyeDVAZYfryKrqY2VGjKR7fcAtW5KgkS+83THBJpvGGMU/6m/v20Hxhoa58abQWI64mKEoYJxngHuB63qy9ILQwCG6mFzDmQ5h+xJZazeMihTY7nHMYTq+wJ437s+RDgcJ0ezDrjS7Wz3be9HCwEHr4NW81V96E9WVIw9IBuwPIYQMyzegbSFbIyWTjLFhqadHtgoWJ0ewAgxebOhYM0hCbeYu21O9D0tAoY49oKj+SoBJ7PaURS/ZIxv01jCAarRxT7Vhgaao3u7E+q3vzQo3PBgmhHaaz0fg/Acn+J8qGMdDYt29pWTuloJWx1GZ8h3BdIMWIVgnAlp2MbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xZ35ZolrbKDwyzOQ48dMLMjeNncQEMNEEkC6Y1OFI+8=;
 b=I9mHZ2+TqsqiBfu6RFMA+56eZwtFBE8RPC03aSqw+Hf36LcepDsm+LNbwAU0sHVqab4PM4Nr8LglF2DQ/ZgzMXnFzNmWrbHAqOJeWe9m6y9HfOuMRfXnNJl9Od6tfkNDhnm/47px5NVUnWt0APpl28j+3aGsJp39isP6ACO58Senw5J0Smcju6QpFVpM0MZ/C5bMarmTJWd2kVnJcAutkPxGFwMc1ugJ4cdvdXCfqYr5I/Zk/HnSnrlbiB9M+Ahzx7DYNvPusi4hA/xUnLHtw+TMpr/yn6yQLl3C82tLr5SOsXClrfCJQ8k7Ia8H+2NeXiCh0FtOzcAM5dcdKS+xXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xZ35ZolrbKDwyzOQ48dMLMjeNncQEMNEEkC6Y1OFI+8=;
 b=f5wbfdQVak7m8YdWkTMEW5yt2T2iKW4LauNAChBqAjjG1Uv28Xx42jJ2G3lGmeL7Ax7u7+9z+eW0BkC041A9AFQgWpCsav0d24LWfKuOZDubpQJfzksTr7BITyY5pZ1/da8uPKaqJhAUZXF5Rzbfz6OeFzhjktvraH9zApYUX7jAPZ6AcEpQcwiSIZDjLx6pbmlYjB6OVgyPfDpKv+28SY+O7yNaMilHWaWlttFPZOIJmvGmypvpWloOv7bwbBNIN25n3MFZaag/L1DkRIx3wEXjN4zfX3KBMjXdWb/kfD6HIYLCE0xlqMRqt084tL7UOEkCVwbT7hp6NJqZBbTyHQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by VI0PR04MB12324.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:13:06 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:13:06 +0000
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
Subject: [PATCH v3 net-next 00/14] net: enetc: refactor NTMP table handling and add generic helpers
Date: Fri, 11 Dec 2026 14:18:02 +0800
Message-Id: <20261211061817.597311-1-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0002.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::21) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|VI0PR04MB12324:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0b257f9d-88ad-466a-801f-02e841df68f7
request-id: 6275aad7-da49-428a-fb01-08df574dd1dc
X-MS-Office365-Filtering-Correlation-Id: 6275aad7-da49-428a-fb01-08df574dd1dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|7416014|376014|366016|23010399003|11063799006|6133799003|18002099003|3023799007|10067099003|921020|56012099006|261022075727099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261009223027099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	zaMi3fTwOZsTkQ27Qog/d6DhBTmSt18HUDTStMbTZ6vAB/5bFWPeAPbmzPty67bunHoIa3n87hMSpYe65q21OPdO5nyXH5WtH0MdTgxUrcBos4T4XdBh4VhZzXzcZ5feGOW/t1f13Iqs+ViChG+XC2bRRa9lSLW7V4zZ+bnd/XOPUC8YtVJIxPzxJfYz8SLTpH7Jkz0K97PZ/Qvkdh3bTX2E5ajEoqWr7WDfuvH19U0B8XXUcQgyMxCfIekKhqlzRvScK/TlVL4Jj9hIe7YlYx98vw/YddG+7oZ/Tf73LKMME+Rs73yw8fIz5p/hkHpjZBcitDvoqtlWLH+xVlsi1dViaue19wYtLxyq1kO2CaL1lopYvnF1rOfCxZamMBU35awd1nSlJ7Hry8UQV1P505hN0/k8qwmjdGPYBtORKzKOsCYIvd4b02Wqw29XpbFk1XbxLxkj3izU5UMfqKp+YKN7ckeWJ4BBsZBUZt2bIBOQx/ngFSVnK0gUxaWYvU+3mx8e8DFrWiHrAhOc/5lwFDtYEBJB15e2B80sUPhRJsQtMQlPDDof0+05/eSbQ0AdiH23EHrDgSrStuttIRhIeLwBCQAV+gxCYbSH4LN+89ImOWX5Qx2WmOKF9PV27P3pq+fvYpKoese+R7PeIDcTOeFOX7gnPn24bnRdKzEiSts=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(7416014)(376014)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(3023799007)(10067099003)(921020)(56012099006)(261022075727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261009223027099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6IMr155kbcZNMKoZldv3Ug7F8JtU1o8BMNWVbdLiTFpdkfMw2lRvV3XhUHH0?=
 =?us-ascii?Q?D/iHAYREVItj4f83CoTAJpfYwAeRMiHjf6WGsZ5Lb1jvbZvv620Zy6HF7lgv?=
 =?us-ascii?Q?j8sDjQsyQmxf2IanJlNQQbmWbU5t5eJprFfFpAAJErkKQaWQn3Wvl4idT8d8?=
 =?us-ascii?Q?QdHR2NIzOuFW09m6DEcM8OgtWp5Iu+ZmUrhzK75uAxgiQahLkYxb3+w0XtnP?=
 =?us-ascii?Q?wMI4Ia2RctHrBdamKWTE3HE+wNWxsu6Jrsg0RUzNZiT/YXVsTT7HauYYgYoO?=
 =?us-ascii?Q?nMjy1+F5SgruabPoFduO8FY73ExwbLxGwG4wxKXKgDx86f4A+26KxzzKpQi3?=
 =?us-ascii?Q?dlcUT0VIAg9n5ZgI8Q3js7oLfXZSqiMQSPV/haoNVKiFnuowLJ5FXgu1HlNp?=
 =?us-ascii?Q?MfI9HStH5AEwz8AfpI4JpXRWNJ7A9ktbAQaiftuNh63T4sPu3s9aHmmsKqDB?=
 =?us-ascii?Q?eNIONnFHXq9y8ZQvd/SkKWgyGnrrRALn+e1+ubTZUi6u2NOZwPpn6Cv+04/1?=
 =?us-ascii?Q?pUyp8n7a6VCS8domo52+f8F5zkkCKWEoPF8G8g3WB2u7PedwTyo5ByU/5SIk?=
 =?us-ascii?Q?9DoytIGX2cjrv3eMr7YHHZjBJ6HITzqlJ3pY9Gc3M52ZOOXBwzBixKsi6GnZ?=
 =?us-ascii?Q?Jkqwl9v74xJIMwB85HZHMgrYMRU2nix0puLXIf3TIzgVX22ZZ9QTzfTyLFqa?=
 =?us-ascii?Q?oA8cjo/sjTWItJlFlndZ0t3pEw5YWpNHxXEXXW5W89Ub2xFaj1LgsFtPzToZ?=
 =?us-ascii?Q?+/pTO6Qf+NdbtOXa7jYMSiN+b5nkht2lE6nQfKbaetH5Znz1uBfWURzxSXxC?=
 =?us-ascii?Q?6U3ni96XRQwbavf913ZTesygmtK6t2GfCLLzMso9kwfotNCM3wbaIz5LYHRv?=
 =?us-ascii?Q?xIuSeahb1n237C3Wwsp6LQer9tZcMlemGt+cgBzl1psa/pN+/M7B+I11/KK5?=
 =?us-ascii?Q?HiVAzkr9Znll1RCdSOsxPmmTHgpEskooj3xJZVlXLAACrKgVxTZmfX7pMz/K?=
 =?us-ascii?Q?/fwFIHk5fww3hiEgZpIpBb1QADjOdwbMuZewVh+PmARm+hR7a2HkXTYn/5gT?=
 =?us-ascii?Q?Z7X2zsS5l/HrF0KCz3hj6/nRaenxD82kdEtwKk00183YzxSWuIyVO8FlIocH?=
 =?us-ascii?Q?g9onWBufk+40U+sP5eR9oobXaZTGQ0wp2wrHbmq6AM9GHKpVy4cgcJowqUXP?=
 =?us-ascii?Q?J9SVH0TRJnYP5f6hiK84iOdaGIzizv/NVMgPWo1t4zvaR164Gf3HNpSOUvDp?=
 =?us-ascii?Q?Azv8PTJHCMzuMASS3PdU0W7wAg99fDNItIJbTYmUebVUvtzIWLaZJpkVceVb?=
 =?us-ascii?Q?XXwG1wQU9FYnt3m5MD2XdD/SLg15NWirM3BPoUMtZCRfYJ0cpC2cUt6Xfqyt?=
 =?us-ascii?Q?6p6T7E7ajOpEEvAouBiFU6XMd6Eo+eA161mjGhI9RaaSFAWGQKNAyUrV5NFx?=
 =?us-ascii?Q?fFaPHm28BueY7Kh0JABz3DFRHSrovOzyGMohMEQvML+tcXZqvXR6cdGrRPzD?=
 =?us-ascii?Q?glGSZwTljJAg5SnvZt7IGRN4ZshbSLRbT+54qiRY/uRdGOU5h0AwWRcM7Dh/?=
 =?us-ascii?Q?vrR8I0vWdLsUC8WMy73x1IakvZDMpEk28jTCNX+GEYkjU4n+MScOB16cf21s?=
 =?us-ascii?Q?LgvJlJ1U+9CbIXC4YwahyIL39gpNb8N3teEYW2z+Lcdj9VWTRd52Z8mTNrwf?=
 =?us-ascii?Q?8GwbjNYB+V//fyLPAVvrjsNHVMl89YEooPBNkypiTpFPPlFUIO9O7YmDxxz1?=
 =?us-ascii?Q?cBabsjNxMsEUPW6TjdE66+16MZedv+AtFGXZNDqBVSp2r6tYe7ck?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6275aad7-da49-428a-fb01-08df574dd1dc
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:13:06.0868
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0FEX+8si51gvFQUivkvE8ek+FOHUW/PD+4bwzBBRIdqWLKeFgipKQdfbzRJZ3/0qbj3F8q3axhnJv1tgNMWzC0xEHuQiH5F9sLfui3rNFQaWJWEywK6vS3gW+xLgOjfn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12324
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

This series refactors the NTMP infrastructure to improve maintainability
and future-proof the driver.

1. Introduce a public enum ntmp_tbl_id and an indexed tbl_ver array,
   removing per-table version fields and redundant arguments.
2. Add generic ntmp_add_entry_by_id() and ntmp_update_entry_by_id()
   helpers that encapsulate common add/update boilerplate.
3. Provide ntmp_add_entry_by_key() for tables that allocate IDs in
   hardware, reducing duplicated logic across IPFT, FDBT and VFT.
4. Implement ntmp_query_entry_by_id() as a unified query path,
   eliminating per-table query duplication.
5. Convert specific table update functions (ECT, FDBT, ETT, BPT) to use
   the generic update helper.
6. Decouple logical configuration structs from hardware wire format for
   MAFT, IPFT, FDBT, VFT, ETT and BPT tables. New version-agnostic
   *_entry_data structs use native CPU types; wire structures are moved
   to ntmp_private.h and accessed via ntmp_tbl_ops callbacks.
7. Add kernel-doc for ntmp_delete_entry_by_id() to keep documentation
   consistent.
8. Register table specific ops in ntmp_table_ops() and expose helper
   getters (ntmp_get_*_ops()).
9. Update callers throughout the driver to work with the logical config
   structs and generic helpers, simplifying code paths and reducing
   boilerplate.

These changes make NTMP table code easier to extend for future hardware
revisions, improve code reuse, and provide clearer documentation.

---
v3 changes:
1. Improve the kernel-doc of ntmp_vft_add_entry()
2. Remove the unused macros from struct bpt_entry_data
3. Refactor patch 13: Add a common helper ntmp_set_entry_by_id(); change
   the title and update the commit message.
4. Replace (void *) with (const void *) in ntmp_rsst_update_entry()
v2 link: https://lore.kernel.org/imx/20261207075107.1711731-1-wei.fang@oss.nxp.com/
vl link: https://lore.kernel.org/imx/20261204071410.692071-1-wei.fang@oss.nxp.com/
---

Wei Fang (14):
  net: enetc: use an ID-indexed array to track NTMP table versions
  net: enetc: decouple MAFT logical config from hardware wire format
  net: enetc: decouple IPFT logical config from hardware wire format
  net: enetc: decouple FDBT logical config from hardware wire format
  net: enetc: decouple VFT logical config from hardware wire format
  net: enetc: decouple ETT logical config from hardware wire format
  net: enetc: decouple BPT logical config from hardware wire format
  net: enetc: add generic ntmp_add_entry_by_id() helper
  net: enetc: simplify callers of ntmp_query_entry_by_id()
  net: enetc: add kernel-doc for ntmp_delete_entry_by_id()
  net: enetc: share NTMP add and update handling by entry ID
  net: enetc: convert ntmp_ect_update_entry() to the generic update
    helper
  net: enetc: add a generic helper to add an NTMP entry by key
  net: enetc: convert the RSST to the generic NTMP entry helpers

 drivers/net/dsa/netc/netc_main.c              |  231 ++-
 drivers/net/dsa/netc/netc_ptp.c               |   28 +-
 drivers/net/dsa/netc/netc_switch.h            |    9 +-
 .../ethernet/freescale/enetc/enetc4_debugfs.c |   10 +-
 .../net/ethernet/freescale/enetc/enetc4_pf.c  |   19 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 1256 ++++++++++-------
 .../ethernet/freescale/enetc/ntmp_private.h   |  149 +-
 include/linux/fsl/ntmp.h                      |  218 ++-
 8 files changed, 1139 insertions(+), 781 deletions(-)

-- 
2.34.1


