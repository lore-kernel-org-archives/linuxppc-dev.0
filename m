Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764EF606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=FC5/nlpx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkVfY5Xwrz2yk6;
	Wed, 09 Dec 2026 07:18:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796761125;
	cv=pass; b=ThIYREqK4C+TiGqKeCkqeY7IDjx0hLK0t89ejJ80z0fxizU1g3kzbRjG4Yjbum+QgfGww07YrCfDUfziStcwyBqWf3Nl+y8hoSX1GelELs58yysaVCCujHXMu9eIc3MNbrfxFgJW2yvDmeWOjGokbLk7of9IWDZdBYrJeCAxZEfpIWa0n0YjXLVOm5jDep0CmASxIrSZmKOw6eV8DwH8gvlAex6Bky1d+GliiPKvZRAJweNhjZrDcuQhlHoNgAPtPx6YSc2vpYTd7AnbGnLJo9yDiLXnPyaAhGoXduTvlw5+q6HRtAwu0W7DwZfGcbdgC1GCtGqB1pAoUtvEgBiD7A==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796761125; c=relaxed/relaxed;
	bh=RqF3kQwVHZhBD34x9gsI7NXFq64Z5m2k1yH6Jd4dYCM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=kuk3LdqKjRZSc6mlrL2eoxDU2LUWLtPqo56U9xUkt3uC0dMHiLy/bitLXBEPmwe8nPp9bfy0zRKfcLSF56NYHRtPq/4TljUmzkfPz7+rS1zs1JKQpCuTb0SqXBq758evT88r8Q3LTbhdrJr+91w+SzsaDZ3ZBSkRDlO+NzQzA11kVDwvWUL+v8v5NtNy9volZrc7AkWSL3/xa8QV+PKbYI//sDJz6V5qgU1H/v3Hd7Y4T1nqJUUHbVCN1pXiPVREVreYLhIOrZnui3A/o7AtKmaxyMZKJtczWFPjrrVkRba+V4KMVzt2N2XIrXaZYjibTdgnPDpurALMWBW4sY1Fqg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=FC5/nlpx; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=vladimir.oltean@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=FC5/nlpx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=vladimir.oltean@nxp.com; receiver=lists.ozlabs.org)
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkVfW2Rmbz2yVP
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 07:18:41 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JEHgSr5geFxUXnzi2++neLdlp3/9WsxeE6Cgetp9zUZcccea+Q/Ae3xchgyR+FU+qAMskO1cuLMGLSWZbe4KYlqrv3ohH5taqkLhj8v74toAO/64VojG3cj76Qy3591/HJbZzQ+pZQTLjJOwvQOH+r24VKJy3km90x3Gi+fgqOi84jVe9U2j+lX4+F2NnlXMso4GWt/Q2YrjXerFMrJn8Lg0XLYmhVWmVsE0yXsa9lGh8Uw2kS7eaehs/H/CMV9rLdKTc80roYL4Evn5Gd+2ddeTMTC6HXyeM2Ki0kCMGbi9y3Uf46zolRvJhG84hD8mvoVx5wv6Q72mcADssMxVIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RqF3kQwVHZhBD34x9gsI7NXFq64Z5m2k1yH6Jd4dYCM=;
 b=vOGRuN3NBdveoTa5kmIw2211mL0mUYQQmF6tm+AM/r/P0wSAKb3iyt5MnVOPGMwsUFqtmXiJ7HhLtJPakt8ifVqmg8aOLeEltSq/GnGJc0HcvSi8Sz1tEmDS2BMbIUPp2108Bdp+AfpumEmh1OZzS/1WClEIfKTeKv60sum2hnSrs4i2sGAX25NvTdjBuOGRpUpJ8M2SR2pyfen813CqX9e8yicq9Utm6YG0RO+Nn6lGaf11XJoPu3NyT3/VhXnGtmSZYgpUFu8xfnBvt/iFeXinDqU5CElge7yqxaoRQBsv8Yedkdt6ySZz4WRIxfOcU4sXuG9nnWJdwsJSnQHQxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RqF3kQwVHZhBD34x9gsI7NXFq64Z5m2k1yH6Jd4dYCM=;
 b=FC5/nlpxYddCREgb/hy25bkzn8RZ/x4OxYgLDNP/1nzX8xkR/KrYa0HKpiKwGKrwEiI8V9ygR+Rn5XGORNgjXxg1bYVD0jJtKYH+WIRThEIOjOnOxRqwB7ZLNJw7cY6ECbkDb26j5pEUrSIJrYdZTqLTJ9CFAliQTFuZlCdZ7imyHn8BGH0QiGMMr26TD23881xsP6PRyqhT0eC4Twd413dH91bNIDbN7DC4XV5w2AhG8qzoc1iF0M6OwUOqJUut2OTAuydoGxGNmj8VaZ78hhIWTkXDQbyZrILvWDP5L1anjalqrOCjF1vedUXGEPlFF2XnV80X8RZPporPKpC2jA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by AMBPR04MB245885.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 20:18:24 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 20:18:24 +0000
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Scott Wood <oss@buserror.net>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Anthony Pighin <anthony.pighin@nokia.com>,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] soc: fsl: qbman: fix race between finding and filling an RCR entry
Date: Tue,  8 Dec 2026 22:18:02 +0200
Message-ID: <20261208201803.645869-2-vladimir.oltean@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208201803.645869-1-vladimir.oltean@nxp.com>
References: <20261208201803.645869-1-vladimir.oltean@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P189CA0038.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dd::10) To AM0PR04MB6900.eurprd04.prod.outlook.com
 (2603:10a6:208:17d::10)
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
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|AMBPR04MB245885:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7cb3dc21-6e9f-4b2c-84a1-d30b2e60c667
request-id: be3761c0-8072-400c-1b0e-08df55686947
X-MS-Office365-Filtering-Correlation-Id: be3761c0-8072-400c-1b0e-08df55686947
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|10070799003|1800799024|23010399003|366016|376014|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261022075727099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	pnfnhhwGaO4IsWETpgJp9eyXFVQAdUQPGhnw+Is0LHM837G9lF4WXM/lJxVH8BglFvrBD7CVwKcDkc+u+Eu54DWaaH82tVyJVlR8eIPEwPITKmqJXhq0cZeHLVe7eQP9F7gKwVb5zE9kNu2ZhsV0gk5jXv0+gzfnxG+usNGzoxOjCfcTcH2kN4NQBO7BkQq0mXctyXbwtkSnHyr3Lq2/d+HvaHT1xuSpbu8Dc4y2lZLAn29s+wJ7Zmy06ih4xok/mVfUF1fCGowCbIgdSU/KO/D6qtPK/0261MnH53jlgiS869TfwaJCiF0e3MIvyvW39jftlicmKzPiGRmjA+iwXoIXcpZ+xy7NMdCKV94idbX5FIMGfi//s04ffVnavy7JlA8d6Ao6J3KGLJjvqmqgWe9SyzY3S52KwKkBR4w6n0ysdpalqMIgB/kWjp99AmGXBXxU1qIyvMpLg1eZvVAIQuVTrfBVBJ7cAVCrSfRePqhjTGwWdigXCnFE8I9oLDchdTt4wL3HXAc99Kbl3rOje1EZOCkG/wgly9mquDqKOXbGT2ZhtFUmWoqx89rzwi2MocL42DAypuEA6P0QvqmHX8WiB5Qrt/Hq75aU8Dd2NkCryNI/r3jljeTWQPffOFlj1xbGvXPk9mIgM585OnCKREqO0m1GHw7QMqAaJX952tI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(10070799003)(1800799024)(23010399003)(366016)(376014)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261022075727099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HCx9JDtRFykHVAxGnQyaHET3IK44wF2ummar0TIBXQGbxG9eqkat4lseR2n0?=
 =?us-ascii?Q?285ZY0GTrYJNUKEHce718XsB1duom51tvQXZ1Sa3eGYAhwJzoxy7Y/NhHSdi?=
 =?us-ascii?Q?oUDoRmiwuJygn4Ud8+XHqfqKFGRX3xzKatfCY+LCSxotvOfgn9QwU/Z4I+aO?=
 =?us-ascii?Q?dolPVN8ggsLXemEnoSjEQKGrWIKHC+F2DXceN6IvjK2IvbkbiiKjhCKzMrjz?=
 =?us-ascii?Q?PFcGq7ov9K4z4KhkU2JBECbjB9+CIrs0LAs9odvN5IrbdqG+wYfgDAB1pysn?=
 =?us-ascii?Q?SwvewtNFc58HbQJwBk7H7rTj23vId4F/VB0fUHNMpmCbjc7UeSxabOiNrzej?=
 =?us-ascii?Q?8uCPVJ075E8cfYxZ1yCZ52zFVSN6Zdl8H2Be7HWvnSSVtYKqUu7K9Tyztgza?=
 =?us-ascii?Q?VNCFj5q3n5bcHn1T4Ae9j6rqRP3EdCuHJfBjzGHKgprc8MWLL+2BWjWHKFwd?=
 =?us-ascii?Q?OlrVPmyCCP2a6nsWCe6cAfQ1fGewhQtnLq7ICvgL5US0YWsgd1zshf4ivfxl?=
 =?us-ascii?Q?dMlHAHpyvdOiL3RxnRLfDACWZuVfIAkEtf2wSGtxGGwSohH3PJ3+AB2BuSP7?=
 =?us-ascii?Q?O2gKNJg02sH64hna5RP+nqDkb7HnhuWpCfakj/cNG20/74r85k50ttChE/pb?=
 =?us-ascii?Q?AW+UYn+Oc4FIzHvPjBgVIdrlM3AGuc7VLgVqP1RdZp7nU46d30p3eeehdYtt?=
 =?us-ascii?Q?x9tOaHdXQ/Q73Hf27VUq2Odb+p2aVQZ20r4hJIWhlpE1z8eE2z1Y0TcmaE/x?=
 =?us-ascii?Q?xowW7FBZAP16NYwEUJ0AcHuV2gU8K3DDRSWq9FY4BX0HI3dYOfx1ozzM/lxB?=
 =?us-ascii?Q?tFz3f9HH65h5Q0pxZX1a7x5vRo2nbMVhKTReAXFMK8B78xC/BG6OWRUv8U96?=
 =?us-ascii?Q?LyoBUQWCt0fNTUoSL1GEbLd5Fy2yk1Ad3M9LF9Y4df5UoD7x/LUqX9KBaP1j?=
 =?us-ascii?Q?MTZxMgu2h8X9YpEoekrScraU9svPQRqHVPKrQCLfvHyrFI1AhsRmjbUya4Fg?=
 =?us-ascii?Q?kfOw0y19VoU0kSq+TGGfO2gBTU99Jjt1UfnLNgeKJKY7Ptjp1NGdiD+V3Rv0?=
 =?us-ascii?Q?KQPdA6yJvbcGtt0rONk5bW/putGZ5LetrPR9yEAVW8Zo3FJWBlQnpYCbYy5f?=
 =?us-ascii?Q?Q2BpDmJleVKM9/g25jtaY+/+BI9uj9J0bShaNvyq5S2BwKQXSJwInz1alaI2?=
 =?us-ascii?Q?baR5MDfURb7uCRT8PJ8iC7TMAG7aDxZqAf56mVPY0cowMBmHsJlJ90QQpSVs?=
 =?us-ascii?Q?2j0LuITh9XPLu14YQRH83dwcB1RQXsz4KhGvYkwDe7gpKr7KMTmK5MKcATyb?=
 =?us-ascii?Q?7myT51YOmnqz7XqyDrKzKRihiub3CPwO0W0riNWoX1kVFNlseDAjEGzpIUB5?=
 =?us-ascii?Q?tBECr0x30nNjEh2vz+3qBlw7n/onnyzovs4dEcN5OT0yP0UbeMFzyUJceUvj?=
 =?us-ascii?Q?eDTkZ7jKh/CAAhZKDGJBaCInt7/9yNqLTW9FUd/3BLpd4amhiOuLOHTGLMeQ?=
 =?us-ascii?Q?iuWiotvL9FzL2I+rDI9hEm8UtHJzLoqcCl//TMdHxKHljomM62neELaDEzs8?=
 =?us-ascii?Q?TAXDMyeXIeajo5K7+Yr1PFPVnu9w4Oc1sSh0gvzIdVDEy+T8JHF2uBy9Qhtu?=
 =?us-ascii?Q?wfhvSsNMEdrLx6/pqTEfZKc3CB1AkCWuMDzm1NVv6LHwJHAJkbLgfNJIg4WF?=
 =?us-ascii?Q?boHoPak5lXR+d/hAUPGJ2N3c+w6c3Z9TuLxGQoUkL8U2hvDQAUGKrJRzzKqj?=
 =?us-ascii?Q?br47gsLWH80xZZWR01cbMI3FhpsUY9Sf1jL6YaH75+GoV0Zoc8t6jfwzRIHA?=
X-MS-Exchange-AntiSpam-MessageData-1: hMxZHctWSgyNOQ==
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be3761c0-8072-400c-1b0e-08df55686947
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:18:24.2724
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tmB5sweFZ8BgzipoLRTR+AebdxYxiqDp262mGr/kDx6Ot/uI9yRtF1drvXTPd4GSSG8lwoi6YL7oT9EYjnPGfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB245885
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Software interacts with the BMan through a thing called Software Portal
(struct bm_portal). There are enough such portals that the driver keeps one
affine to each CPU, and the locking scheme is such that get_affine_portal()
calls get_cpu_var() (this disables task preemption and thus migration) and
local_irq_save() avoids hardirq/softirq context from trying to acquire
the same portal. The created context ensures nobody else may
concurrently interact with the portal as long as they keep using the
same affine scheme.

One of the things that the BMan software portal contains is the Release
Command Ring (RCR) with 8 entries, used by bman_release(). Software is
the producer and BMan the consumer, so bman_release() has logic to wait
for rcr->available to be updated, indicating that the ring may hold the
new RCR entry. If the RCR is not available, bman_release() relinquishes
the software portal before retrying. If available, bm_rcr_start() gives
the RCR entry that is available for writing.

The problem is that bman_release() relinquishes the software portal even if
an RCR entry is available, to quickly re-enter another atomic section which
actually performs the RCR write outside the "do {} while (--timeout)" loop.

In the window between the first and the second atomic sections, another
bman_release() call on the same software portal can run concurrently (the
calling context may be from the task that runs dpaa_eth_probe() -> ... ->
dpaa_bp_seed(), so both preemptible and interruptible). This second
bman_release() will find the same RCR entry "r" to be available, as
returned by bm_rcr_start().

The preempt/interrupt train could continue, but let's assume the second
bman_release() call, which interrupted the first, manages to enter the
second critical section, populate and commit the RCR entry.
bm_rcr_pvb_commit() increments rcr->cursor by calling rcr_inc().

Execution resumes in the first bman_release() context, and this still
has a hold on the 'r' local variable (representing an RCR entry already
committed). What's really problematic is that bm_rcr_pvb_commit() does
not take this 'r' local variable, but it re-reads rcr->cursor, which was
already advanced earlier by rcr_inc()!!

So an RCR entry that nobody wrote anything valid to got committed to BMan.

Not to mention that by writing to 'r', the interrupted bman_release()
zeroes the verb byte (including the valid bit) of an entry that was
already committed, so if BMan hasn't consumed it yet, it no longer looks
produced and the portal may stall.

If the race condition happens quickly after boot (like, during the first 8
dpaa_bp_add_8_bufs() calls), the rcr->cursor committed by the preempted
bman_release() call will be undefined (probably all zeroes, so this will
release 8 buffers with address zero to BMan pool 0; but can also contain
stale entries from a previous boot). These will come back to the FMan
which will DMA received frames on the interface that uses BPID 0 to this
physical address and will then hand over the invalid buffer addresses
into receive FDs, crashing rx_default_dqrr().

If the race happens later than that, the stale contents of rcr->cursor,
from 8 bman_release() calls ago, will be recommitted to BMan, resulting
in even more hard-to-debug chaos. The same buffer will be present twice
in BMan, so depending on timing of received traffic, it might happen that
FMan acquires the second buffer (to put data in it) while its first
reference was already freed by the network stack, or still in use.

Not to mention that in the second atomic section, the rcr->available
indication from the first section is meaningless now, so bman_release()
may end up overflowing the ring.

Then there's the angle that instead of nested bman_release() calls,
simple thread migration is a problem of its own, because one
bman_release() call ends up working on two portals. The second section
fills the RCR entry at the index taken from the old portal, but commits
whatever entry the new CPU's portal cursor points to. That entry was
never zeroed or filled by this call.

The fix seems to be rather simple: if bm_rcr_start() gave us a valid RCR
entry, keep a tight grip onto the atomic context until we commit it to
hardware. No two-step process. The vaguely-similar-in-principle
qman_enqueue() does the same thing when "eq" is non-NULL.

The issue was found through static code analysis, although the
underlying problem is grave and hard-to-debug enough to warrant treating
it as a 'stable' candidate, plus the risk of regressions is low.

Fixes: 1f9c0a77278b ("soc/fsl: Introduce DPAA 1.x BMan device driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
---
 drivers/soc/fsl/qbman/bman.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/soc/fsl/qbman/bman.c b/drivers/soc/fsl/qbman/bman.c
index f22eff294122..d929c2ce8a5e 100644
--- a/drivers/soc/fsl/qbman/bman.c
+++ b/drivers/soc/fsl/qbman/bman.c
@@ -752,19 +752,17 @@ int bman_release(struct bman_pool *pool, const struct bm_buffer *bufs, u8 num)
 		if (avail < 2)
 			update_rcr_ci(p, avail);
 		r = bm_rcr_start(&p->p);
-		local_irq_restore(irqflags);
-		put_affine_portal();
 		if (likely(r))
 			break;
 
+		local_irq_restore(irqflags);
+		put_affine_portal();
 		udelay(1);
 	} while (--timeout);
 
 	if (unlikely(!timeout))
 		return -ETIMEDOUT;
 
-	p = get_affine_portal();
-	local_irq_save(irqflags);
 	/*
 	 * we can copy all but the first entry, as this can trigger badness
 	 * with the valid-bit
-- 
2.53.0


