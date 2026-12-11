Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EF6606A684
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LO11hdF9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlzlt3mV6z30TP;
	Fri, 11 Dec 2026 17:13:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20a::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969610;
	cv=pass; b=jFOKPbpA+TCyV6xWpSgHin6XQD6FaZUfaoY0SVfwG2aubbybbcNgeE/hIRwAhM9eYg4Dza+PYr3NgyWJtC35BIVJFkzFFtTYC8wyDPp165qDOSoCJ0LQsXLgj84Nok45vF0dgsdGr8QHaIfWl4cNw6yzRA8l6oJNcV0hlBHfSJPC+lFmBeaVdQSjdrhuCFs71+2zmlb/G6KoMqlsfjD5TutSzQdSxM4bRDOLyfCbE73p86pOpDLBvaOeaOvr2+Vv8M5B1Xo66giMDRqMKMdqK26CsTDxT98EAG9g98faDmlLVn167UVbW9AfbVTsx5jtmz1mb/XM2d8/0MngDB9sGg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969610; c=relaxed/relaxed;
	bh=QjlkaIh0m0NobbqsRtKx4glZG5ahs8ogNob2HB6D91o=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=ThkSre6UCa3Kt+yXbujgvPlMvHBcoa1t6ilNsmRAAqgJ6oRjdI+xQFXqJxcv43CVp60P60/33mI847+z0SWKvr1Y2qpbl5zUHJr85c9mTFL6Uw+MM4GhgA2bYj9ZwW1LfJze8j57xFfrW/n9GvagqX5TjGzOXHg8zT1gTO+buiyVxqxfMN1AQXH5sUxSw2fcAdTTwNKIB6kWfYj5N20c8BVjmZuh86CPCY6Ba2oclVUw7eNgxEw8CmROt/FQR+YDeAtbHalFp3sXtgrGko6xyzgSdfN7QtoI2PwV/mKySuyyI1mPrL1qdbw6NEWOlREczLtxH6eVMab4malcOfGfBw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LO11hdF9; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LO11hdF9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20a::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlzls34xmz2xfX
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:13:29 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kr+SPpbxEzy9M+x/qGiTQjAgSLzxKUGI2gbjVpX8uBxr+OIsvxx4KtpvipHLrzTwnEYg7ORlZnXqvMKRA4+jl6xo8oW+fqOFMsNlOFCxmqUkQPOn5SYXcEFgIZ4MToIBxQKthagTEJR7dnnABId825Cx39waCuX+hGfFJY6KkoRcgqLUocMWLySyX8hQ9qld1F+vOMMagcpojFiMDTq5kXWOVWWOOwZkNReUMuJO1IZL/LdUTyi5/BZzTshxAsxhO5BUnVzOU9O0M3QWOQQldW/F+XBcr/YFLYCDWxNwi/ERgQlxvgnkb+sgVujx8e5+pxtMsFGqAN47awWHiYpLEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QjlkaIh0m0NobbqsRtKx4glZG5ahs8ogNob2HB6D91o=;
 b=bEN3ryPNAjWzD81juSDeEK9p72iUjjRRZ2aO1I4M+myJD18RFu3YsdZdu7K+iYjfwBMdfgDFeu+HKKXGT0t6zMO0nYq66X52LgBZ5Cr3+DsrHGm4E37plS/3JVv4rHMAV3p4iAPfh91/0vD+KgpJupLSF80/4yYol9REFN94aIPyNNsF8ORMKqsc7V/67lmWwUzSDnjC93N7XUkFnDY8RzwaPkYEZQUJESGwt52fZYMdSxZ5c9XRA/2Q6+Swtt489naRorhiNcNt7qWDmw5sCFgekcCVeCNZgZmndFoevu/uxSTvGRn/D3kyNCIndCn2E9eopw43Xr8k35ngIepLcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QjlkaIh0m0NobbqsRtKx4glZG5ahs8ogNob2HB6D91o=;
 b=LO11hdF9WXpxPHD+bon1BGDj7eB3eTXBZhYKCnub8a66yN+ePPY4HDMqsD+0q/Y/5H5yMW7oFAFJX918iZqji3GNQFUOM8sczyuV1azz/CkgtNcRgNWAHlQtSxrChDf8ApGLejBgE0fFxFrVGNFY/pYkqId3J8PzdFA6bjA+cS+WIC0Kz81CaoSAUl6K7J+xpB0jLW1gCwaJoI5HiwQ5v9wLnyNsGSIrdOdzJABd0SkKtlGwE2m2jmi82z/OsWMf2tzPmrRs88NxMBJhJslyg4zduOZntNoMv8WJaPV/sUfITmUiBhDQl3xeS1fGf+GG3YvzgILl/PQt5uPnhIbxpg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AM8PR04MB7202.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:13:12 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:13:12 +0000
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
Subject: [PATCH v3 net-next 01/14] net: enetc: use an ID-indexed array to track NTMP table versions
Date: Fri, 11 Dec 2026 14:18:03 +0800
Message-Id: <20261211061817.597311-2-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0003.APCP153.PROD.OUTLOOK.COM (2603:1096::13) To
 VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AM8PR04MB7202:EE_
X-MS-PublicTrafficType: Email
client-request-id: 546adec4-5d9d-435a-b95d-304785855834
request-id: 8e1ea90d-beea-4156-a5dc-08df574dd60c
X-MS-Office365-Filtering-Correlation-Id: 8e1ea90d-beea-4156-a5dc-08df574dd60c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|23010399003|366016|11063799006|261009223027099003|921020|18002099003|22082099003|56012099006|261028144727099003|261102130727099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JTLFJd6/oMZQFthATBpB/uNkMbTMhJPAY41LYC6Qmdwy3m/wh9lrO50NWxQH22L+Q/y+lleUh8RNdBEX2cuxlZTfsZItT3xiom1ifzf+6yY72ZDuCCRu3TdaR2qiNPQTa4AFK/J/P/qUvntk8S5nxksChoWLbvxyT61nI3+PF+O4ZpdS8FIwcs1ZtZ4o+g11yqcU0rN2C6QqB1jXRsoFbVrL1RvbIC05Ec2GmOnNliFmFNHOkQPLwWB97hSK+FK5WBmUfYMSsqDJjF/u+D61VIKDWiGl+IUUaDv2iy4bODsZNKuVGi9FtFiqMNz9WNc51qqFrSr3hIKp8oyiIAlNeE0g8SvO+VK7ORgo/4m3yqg/pvVRMSOw2vSEqISKiy6rPDEIiIgXod3qPYotsG+xPeKi2I2Z1WouxWeH3Ay2ULNcgDKB+j5BMTFvDwG98NDxkV6LWgZnFo2pxXy7Cxft3OU+F53c+bfnPzHvgobseOnPiCvcZCUczb+jdBT/jXSrpAi6VDq7N/N8y1o/yLXc+cRe2XaNVX6717REwyyUD++sSqUmwUbD6xL9hPs0Fpg5rnRWFmap3Zk+ZWs760FGgFXqqEfbZxFgfQuMEKNNU9PSJh7sVxT38Ee3A7qnBMJvuFt7l8lpSbfkrTbA1MNAUycEyH+3aoMjQzKrTYPg4MlBiw9/v40qa59W/q/I+/uq85RapJc88SwOdtilP1FiQw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(261009223027099003)(921020)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102130727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hJjkq60eHaNjy3OSslp+4MkLejnD9Tv+v3ncuT2YVpyR+rCTfkr4XJ1oa9oB?=
 =?us-ascii?Q?1rY/CWud822Gsx0LNMCRkMBbS21RG5awGXnF1jjseFzR9ftsqf1yy7xqfsLr?=
 =?us-ascii?Q?bMUDU7vjJ1aHHv1qvmRNM39cZgT5YfYAak4OxNWvLypXhnBFpdSurgIbf1rI?=
 =?us-ascii?Q?4FuYlGNMWid2x45mHiWaWNrIlIQYWzjHvGp0Iv7oRXoKDjuIzx2iW3hxT4mb?=
 =?us-ascii?Q?TPPAAC+45b9DqsoVVQJxFUscG2Xj+GnCS6ij9xcmRbjrs3usSuS2+jL4nbXn?=
 =?us-ascii?Q?/brkL4Ol+jWYSnp9o/yfwH97jpGlqyzLzVceVboBbUAOU4cDFBgQqnvuMznJ?=
 =?us-ascii?Q?vIWgr49l69tiDYuMx4ULnqdgxyD4R/FuGNUt07v9vH7ef397njQZpOyiNc8h?=
 =?us-ascii?Q?xuxSikOfwJpoBvk23Rtff3GWtsLM4pvYRJjBVsTPiTdM/7wmrXqQdtE27sLl?=
 =?us-ascii?Q?1vRQuEjW5uVtotaOKsEjI/jNvK2z5xrIhspbUtzxWYDZwoO0c9MpfavgxjPx?=
 =?us-ascii?Q?EQMVqdQkr3AbNWbkqiwS7oD/DUau7j9iLTImY6XC8o/OmJ0lBDRFbfCn5EX9?=
 =?us-ascii?Q?ygWHj/pXh3wRV3FX27lnWlP/pOsM+r+7bjkXMRlAn+gigWFxDfTcSaVzzFyA?=
 =?us-ascii?Q?03hLjQHq/1g49Bc4QgiwhnJrSeNDirJnB3hkRSZTgqfm+exVg5C0Y2Og5EYx?=
 =?us-ascii?Q?tDVqoUGgfQoGcuip2Ze7Bn24rC6qVltaLY5IDSwuBmS7sXtzXjyFCsEILuQT?=
 =?us-ascii?Q?fRppmTF6YkMjutaN/xBaD435XfivLbkWlNbTfHbBtXw9J6ulNOkljqM+sr8M?=
 =?us-ascii?Q?abZN26A5+65mFWSp5pD3vqx5wr0GsY4zaTVQOV88aF0zquK8+2MkNb1cmuWD?=
 =?us-ascii?Q?ehPDc42bDZ2N5xMjyY2QZFuAK8fmLo/IQ2zI1U0BqPim9EAg6uAlu4oYCA2Y?=
 =?us-ascii?Q?8fKBo+KObbvErvgzOh0AGp4KOeyeWbLhW76filX55Mk4sVsx3YoYm3FsfhU7?=
 =?us-ascii?Q?Nwosy+7lm+bRo43VOlWOrJsVbLR7eXm040Q2dp0kYScsNjXTGero7msOU4i7?=
 =?us-ascii?Q?tI++/AfYY/0sD8RqnfJyWm5wDncP5wlEoiP3zT93S2OhlRMrJyYru2KKDQOW?=
 =?us-ascii?Q?80D9FsdqiGVV4DWTFFlt1GmUGM3MwhaYvti8eOQJhkiD4ADYqqleME+I3hcb?=
 =?us-ascii?Q?jQXtbOLe98UWMiZUHypWdP2QnbfQHSiOB0kK/UwtmzBs0oktktH410AXxRK0?=
 =?us-ascii?Q?89O5He6aPe6kutE+ZayBm/TZd1ATZVXBPcNqm8WMsBiJggcNr/dvHLk55rKP?=
 =?us-ascii?Q?PjFAedD8QGmApHr7EOsC3nZ5tqzBGnuxhr5zImKIIjKmNV+FEIYCJu0nei+t?=
 =?us-ascii?Q?Rg3WHwYsc/VvebILEcrYZOhllaXBHERt01yk7fvSHRxBqaqDVAhGTmKICEvb?=
 =?us-ascii?Q?h+qlikcQgVqHO30HKA29kV2kPGAZmfLSIjoxps46HCDCPl7Tg+wM4HGLQKkG?=
 =?us-ascii?Q?oH2MB5gUPZAvbODYrcBc2cuYvwPHlQEdaUU16HcRomUgySynwyCG7VUlRLTU?=
 =?us-ascii?Q?jHy+iktvywb9jNAk5QkKx1+JQoKlvXD3RybqzlhPQoC2K+eGhovRx7C5P07V?=
 =?us-ascii?Q?a6k8JuSPKarDOXqOrYJlZYoLwwvT1DbFlCnCKTTAbs49sJvOKX3HsFPQEBXM?=
 =?us-ascii?Q?+Vk0I5WfcNQJOo2v9V6hw/dXjR+mnh1qalbq6PKjL5U4ZP6sC8TE0y1kVOPF?=
 =?us-ascii?Q?oQY4cu5xDFc6wySFKZHrRI0+kuLmCRByXh7iZysgSBxn31nq6Tro?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e1ea90d-beea-4156-a5dc-08df574dd60c
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:13:12.7171
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G5Ea8odydFK2GNyJnvULcaC0uLx3YPzIgd4529A4lse+PCj6Ue02wpw8nqb1GdPWaqR1w6ck9Yswh5yQhN7GlyXKGnUkzzZ8I2EenHVFuYijvwYQwwwwJ0c1dxT732cP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7202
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


