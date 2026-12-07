Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2D1606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A2O1ifxC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZ28147Cz3bsY;
	Mon, 07 Dec 2026 18:47:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796629648;
	cv=pass; b=gmUb3T43sgmJ5d4oodSTy5rHVILozS1RwR2jg6utqoTED1JX+n4ChytJUgL0cJ67BWIbQPHU2EFhUuD9iDZvlMWD5neMWnyARDk/H2cJRcFqf1zSw9hJN+n0BEmkhONbKjYTvjpZAi0SmW/xqAMp05USszZaWL3u+sqK3Gn4a8RSk3z6Lmyx1KpWmMJvLKB6B9WV9aFocJ8Xp8RtzgW1bLYckTGNIwWkcjAPGJ1XjjZDWLAikHOZk8DyhcY7zCg3GNZ6+a6YPajjDBYj/ikk75aN7GLSvvRwZocmouXGbK9eRvmY9AMI5ZG4vceECMQ9uKq5wVO8Jsunx6DK2xWAag==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796629648; c=relaxed/relaxed;
	bh=++VWerNCgjPHB8KbPDYgv/mvjmYUraCirRF6Z7qdAXw=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=NOOVSQdSwwqUdJvCa5HpP66Bd6OF+pOAyUJHJitbJxzuKARVjnpFhy3sL67dh7oQapbhDpotGWIfjUItLufioMoIpIGUfKzRneJmz+Bq2ynMiXb5NcyWEDor3QXyuvzzGyoDrQidPWG9BHnORNwgFd14VoUyCX+0d2FYOBhzzHeF85/UrH3uwMShbrEvviDozlhanaZ03X/dTxD3YvQHFK3i0tvHf8Yi+dyFXmuNld5EMnbuRWQYY4cnfAxK8hso11hN+s3O6nGaOEm7KO7xl2dfFIz/6FnASHTNk/VKPBPNAiY8WkhvdWT7YmTHMzzNRcjV+QDol2vuFsWvnNcdzA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A2O1ifxC; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A2O1ifxC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZ273CrPz3bQl
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:47:27 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BfWgQKCccFOvGa62wyI18Zsg6EqpCnXIeOTiDLnR90lKOweZTJZjIOOeBab4HvyFSOL8yTnpvNg/XGM7ZArFG8NtRAxCoaVjh1EMAod50E5Vr28b/ptTU+tyRYQ5XeIO/9UkGu0+jIBEMj6qJ8NuVYWh8LNHPNpZu+dbsNxOED7DRHnSVLKcs11sswaGDygduswT7ADgyL0DL5hANEZBEFreC3Z6gI6eUhW8ytpsjU/eQnfkLoXIiISw7uPsT03WXiGBkRnfb4ZyGNJGktEdk3e+360NQWt2ECmSwwcAjJTq9FYdTrxfOwwBOYzQd09jVigeP4tPEm6VZAvdbMRiig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=++VWerNCgjPHB8KbPDYgv/mvjmYUraCirRF6Z7qdAXw=;
 b=KvirTt4dzLX+VdmeULYVa2jC+Ht7Fsz2y88fbglvmd31MG1cAUkx6n8XO+ixQhC76xe18Uc0nJm/N94LTdVmOJeUFEkIpamViv5+vpQhJflsgJm4L0k5ivhuSLTYxzbZ1OZDqCzp5JBbRZ+SbSF8++9TcA3zcgEZbWGmQE1lLn2JNgDuCVnZk9yCgreX4KwBww5dOLHpne1yJ5gnz0aaz28MkaWSINuawa7U+A7+17whjR1/BADOEA/6qrOoIE9jG7ZpL9lcoZz/CdF/y63nHcb4Qo+WMvkEMTKbRcRlGV2QcjEjYkj/Uw2CnnUJJk12QUnKIVVSmEkmlWPJGAHtQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=++VWerNCgjPHB8KbPDYgv/mvjmYUraCirRF6Z7qdAXw=;
 b=A2O1ifxCtr4M0un2whKAM2jR21tRvgW7F2WHd0/KZM8De4xMUo2r2AR9iR734WEHSBglknB2Cj/+x06OOSht0AP/tpmYzu1MS3jcdmcLTj+clX/iFFPH1IXvvzuP2cxRIH99uRSzaGthB02s/Di+0D7PVBrY/jcWr/T0n2uhgvxbslqgYfPJ6nZaISFdiyUm+VGw48HW1KKrLuScgLabXThPWkN/gokz7Vchgk4bn6rSUd4MIkm0feBLqB2rZpWDsNJJUAdZQEqTCUVbnjRjRRzx88LKQ6WvPu8y5OHbxuV5xvZC/bGpH1Sl+iUZq/ddPlurDjdNNTMPezamO7x9pA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DB9PR04MB8331.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 07:47:11 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:47:11 +0000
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
Subject: [PATCH v2 net-next 12/14] net: enetc: convert ntmp_ect_update_entry() to the generic update helper
Date: Mon,  7 Dec 2026 15:51:05 +0800
Message-Id: <20261207075107.1711731-13-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0020.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::6) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DB9PR04MB8331:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3e1c621f-1706-4c63-94ae-287a1f88e547
request-id: 7f20262e-825c-4d55-76e3-08df54364d1f
X-MS-Office365-Filtering-Correlation-Id: 7f20262e-825c-4d55-76e3-08df54364d1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|23010399003|366016|1800799024|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261102123227099003|261102130727099003|261022075727099003|261021123027099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	z2wloRQJ7VHe60PFKqD0Ixk4JvUiBpZSwayZKE+Kd1B/KBVvC89l3iwYaPrS/YzsgFS9B8LNBc2dtgsd4P0dnojGq46UGfmk8LZg5kBuDvGCHHiy3t+IDYlSOrK8XCx96pPWhmv3BBefc/mDK1pQUG48CJRikVUyZKH21KOgOST0+FOsUPRfOQJxzzHFvIivu9U0UVvSRlAwO7mEpeFbZ0ailqQyoVo8OYQvJLnpOYT5inPwSEyG+DcjjXq6LFRowsZoYTx2frXXEIjTdYHNgtlk4m+32WMou+RFta6IlaOCl6QdAgfXLScqqEwKVf284Md7WhVdLZ96WjnUE/tPDjW56Oxf8TDQFvxkTmBSjUlxE7UCffQ2E+e1ZykBGoTCcQpSNIDvLWTZ0LFzi+/OVhg/WQytkHKVElZkI//UORtdMM5+4r/OnlVp5pkb/pv2nV4Qwpn40f65bewiW8J3iCC59xvpN5qkeC4eiJ14RMcCKj5AUzS74j3c7dgNjzZyPgluc8jCZjWDB6kssAat2gcpcEMys3sLUHtq8t+T9+lns0+kcxXQvCW7gHxMmAPCXkkumJmzYZK6igXDWYuM7oumZRuqXpVGGogdABehTds10F0IEKHoUN/VbcZjnG+pJcsZmdghk0/B9WN2vFkyl3U8U77i+rZEPMqmLW7aOeQyjmVkmk+GyG4ef6SWKTvmnCvfkkVMzHhT7Wj9kjFMSw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261102123227099003)(261102130727099003)(261022075727099003)(261021123027099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1fjDDTXu9+HJ97DWL0MQn7aUbc2LcBbzf17HiJctkNwllCQCX6lttC6QC/13?=
 =?us-ascii?Q?GN59z620VZeOTqyS3QcNAawlT6K4MGeMdbZTGgXl9M4OyUrFRvfDzKGpm5r6?=
 =?us-ascii?Q?Nzmu36NOAS0aZyvmh66Q7dmBMEhQbnwm/NQDhf/DXMvqhN1/A1jPI2EFVhQb?=
 =?us-ascii?Q?KQ2sOm+ndm0ULKY6MM1orMJvlYgXJnvhOaKu58ZMgI/vQkFRjET6Nb9i2G2C?=
 =?us-ascii?Q?4E3Y9Rpg98elbo9dQiaFVd87wra8nDFFrAOHkDQ1oCl4+4TWQ4Qqxv05VaMQ?=
 =?us-ascii?Q?rhub1bUBo1gLW3DVzWcV5C1ckM9puqwnFTbufyUP3P6c/ixK/a8b+A92X1GU?=
 =?us-ascii?Q?NqjiAAwBp+oVMNOeH54x7T/uWXMbkiauE/FihHSgk1LBlNqWGQ1r+FnZ+3Js?=
 =?us-ascii?Q?V5NiBpZf4AKShpUOHtiP+GfAubyecYlnAyzkmhqj5Xz9huPUMlcHQppBg45J?=
 =?us-ascii?Q?iuiPAwd7m36WEM1xW1TzXIFuODCpCPUnDJkVKVncEpogkE1nzrO2zFlWdl8/?=
 =?us-ascii?Q?/mH37om8MgtR5jS/hkxFDO6oMb9REndmKAPZj9fnEl5nVbuZyULbZFEz9SxS?=
 =?us-ascii?Q?eqBmogWIr57wX6zj6Kg5JZ08ixqKm924lUHNso6ULkl2WukEig6c0DZYrFgO?=
 =?us-ascii?Q?9AfNPXE1Jdty3w04gvSPX8atTVQjv6qDhoiYGnmE/bAGU7II2wAzBdT8QMbx?=
 =?us-ascii?Q?PRPRCHTdgoCqqMY49iASMM8ttbOYrOZLBadnXmP6qFnSgZ9qyH9ZoE8r7jyq?=
 =?us-ascii?Q?bKQp9X2aqKNscEfY72tuxNlLPSjQAhBV4lCbcqm6nCXm6zSoJ5+h0j1YjzAs?=
 =?us-ascii?Q?ScjfdNrS2WYuDYW3NxW5qG8wiP4FIXxCoOwZDgQ/042EihhN4G+dcvwxmo4I?=
 =?us-ascii?Q?JsALrzhXIxbeUwCshnx2TEPJfOXGHW0kKg9buz7vA22QlcCERUcQJrbptA/+?=
 =?us-ascii?Q?8ea4N/ikJYTGLKA+0MUexxPMbH7+bHjvvKVNZk7xNdTfrSSfJR1uKoS8DCa/?=
 =?us-ascii?Q?VZ5TIqKBJFLl6+B36i238CDH1orLwlqiS5BrSal6jgFviVqpxrpJXhj7A86R?=
 =?us-ascii?Q?IiB+yq0EAOi1Ahb+tFHbT0xfBw/NcoZgePo4uMZ921lYH9d8lUzBBAt222cL?=
 =?us-ascii?Q?9KPm9+5NhSwFwB0b57KNBMsg3jKEbus8jDx8XJp2IEf255gsCnrlledR1NXw?=
 =?us-ascii?Q?JaT9tQoD4WecplhTRvbuTtndNxFRZNePNNnGKn7Nary6y09ZMuzSx3RUJMQ9?=
 =?us-ascii?Q?smaHlnm/7Waf8/g7BYTYUlKqC6OJiBoMBC2Xjk3e2aEtVOAzrVIi2wNYWmLe?=
 =?us-ascii?Q?V+ZYIB+mm7HYVdsTe+b8ZSIfABOYpa+p93TNXX/Nx/FVGSkAToMlIHM3Xij+?=
 =?us-ascii?Q?/4WqhVu3OSWT4r1ZuHsQQYq5y17HwUF05VHwPH7QTbxByEVOy3YbzARiWWd7?=
 =?us-ascii?Q?DF4+XUG0fLLzCievhYIKTTzb+4w8dpUJYH7rKVzBaoMtwmV9qskVW7QFelsc?=
 =?us-ascii?Q?t76B8sKYDIad2gtQIfMQaK5J4SCB/uLSLv78lXV5bjQQix9giUBxuHkbQHAg?=
 =?us-ascii?Q?YP5klJkbLHXyxHLX+3VF52SbZuNqOZC5SZPweRvpxbBYUUvvc8aRUWuR+s6p?=
 =?us-ascii?Q?hds18T//0y+ZZA7XG/oenKnAzet9Ia/8ig3lhzO+iCTMhURwjs+epo96yG96?=
 =?us-ascii?Q?07H+N8YL0GIVmjhzQZuVpR7xJDuYjPt4YELJgWhxWEsQv8USNQJOBIJ6C66i?=
 =?us-ascii?Q?ZYPMKBDIAUw586xRPCkeYJLqmjvUe9Xf6vR25gPnObwFlrZZCcH6?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f20262e-825c-4d55-76e3-08df54364d1f
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:47:11.1930
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1NCXy+JAgpuwoyQDEpz3q/uo0qseeF4APw17E5TH/UozOLHhI5d66ey7vwIA7eU9sPy3hxkHTTZAY7ZiW2h0cLjt0tszdlblQuAzzX6pjEnxEZOpB4mzkgFvQMUwMplb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8331
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

ntmp_ect_update_entry() still open-codes the update sequence while the
other tables now route through ntmp_update_entry_by_id(). To let the
Egress Count Table (ECT) reuse the generic helper, it needs a table ops
instance.

Add ect_ops_v0 and register it in ntmp_table_ops(). The ECT is a static
bounded-index table whose entries are always present, so it has no "Add"
operation, and its "Update" only resets the counter with no CFGE_DATA to
carry, hence its pack() callback is empty. Convert ntmp_ect_update_entry()
to call ntmp_update_entry_by_id(), which removes the duplicated
boilerplate.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 58 ++++++++++-----------
 1 file changed, 29 insertions(+), 29 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index adae3bec98cb0..12045f8ac9de9 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -608,6 +608,31 @@ static const struct ntmp_tbl_ops *ntmp_get_ett_ops(u8 version)
 	}
 }
 
+static void ntmp_ect_pack_v0(const void *entry, void *buf, int access_method)
+{
+	/* Egress Count table is a static bounded index table, its entries
+	 * are always present, so it does not support "Add" operation. The
+	 * "Update" operation only resets the counter, so there is no
+	 * CFGE_DATA to be updated. Therefore, there's no need to pack any
+	 * data here.
+	 */
+}
+
+static const struct ntmp_tbl_ops ect_ops_v0 = {
+	.req_ua_len = sizeof(struct ntmp_req_by_eid),
+	.pack = ntmp_ect_pack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_ect_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &ect_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static void ntmp_bpt_pack_v0(const void *entry, void *buf, int access_method)
 {
 	const struct bpt_entry_data *_entry = entry;
@@ -653,6 +678,8 @@ static const struct ntmp_tbl_ops *ntmp_table_ops(int tbl_id, u8 version)
 		return ntmp_get_vft_ops(version);
 	case NTMP_ETT_ID:
 		return ntmp_get_ett_ops(version);
+	case NTMP_ECT_ID:
+		return ntmp_get_ect_ops(version);
 	case NTMP_BPT_ID:
 		return ntmp_get_bpt_ops(version);
 	default:
@@ -1598,35 +1625,8 @@ EXPORT_SYMBOL_GPL(ntmp_ett_delete_entry);
  */
 int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id)
 {
-	struct ntmp_req_by_eid *req;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	int err;
-
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
-	if (err)
-		return err;
-
-	/* Request data */
-	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_ECT_ID], 0,
-			  ECT_UA_STSEU, entry_id);
-
-	/* Request header */
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_ECT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev,
-			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ECT_ID), entry_id, ERR_PTR(err));
-
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_update_entry_by_id(user, NTMP_ECT_ID, entry_id, NULL,
+				       ECT_UA_STSEU, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_ect_update_entry);
 
-- 
2.34.1


