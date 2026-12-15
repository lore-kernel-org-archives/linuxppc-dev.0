Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F646606A6A0
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ggf9XAxq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWYv2RdZz3c98;
	Tue, 15 Dec 2026 20:13:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326019;
	cv=pass; b=HYRVhLIyXnP9SVOGj/VW16D7g/+p+x/hK7ZJw69DuNW7/R9yY/nP2MOxGPUjN+oJo73tENcwgscC6pQPJsyH2RWyAQl+roE0JUHXlM3RdR6/ZM7Pz9J5wiwF/nChp3iVeHqOI0vsagsFBShO2hvg0uwetCOqFqPUz/qJ1jWh25fS56TZk6LbGDSaxqiUV2yWMvkgvIeF+2QsSxB2Bn2I3BUsiS4iY5v7eaRQNonSB6x9DHIbnNs7sgqz0rwVfBRsmSDR2fbvw204oYKNTgtfuRhLZsczv8nmEnZpMW+mm19Bdj0k7Sz9tHwzaS77YuTVeIBporzjRZIROQ+nBYGiPQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326019; c=relaxed/relaxed;
	bh=QjlkaIh0m0NobbqsRtKx4glZG5ahs8ogNob2HB6D91o=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=B5BtdG+rr1vkhw1XZzUgT1GdleONBRMwlU93bcHQkt5ku9140nXaooRX8pJROoKRwtuypxLZXCEDgczUm1D0m4zUKa5PAX8PJBd9R6gInP5Zf6YG9d5tx/JYouteitxEW5trDSlxA6FxrYvsll5R/I3uJJ0Vxy3iStzZ3qFnx+qyE/El3bMPWcoKdPHJhTkgrVywlRPmFa0wjaiQLksWIrFsoikiyh8/omYbN9hAC8ekhAuHstmMqROkK5eV7fhrD1gNVEew+YXwA9fXQmQeFGZ/xqHYEmAI/AXfyT/K0U66EtXAHaLZMdfdF+G+vi7QmGoJQ/HrkgHk1Sajca1yBw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ggf9XAxq; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ggf9XAxq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWYt0vy7z3c90
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:13:38 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cgG8kPEHeI/l6coHuU97OEOQhfqCQ7Yl271iCBAG2uEJ7WsNtOjwWh8dFsDafY3yTY77WoVZZUoApojmYoMC76MjR+0maQV4P0c0LD7N2Z5LVgXpGXokoMWIVsGpcwA1stTqqu1J4tVkZmtpuiYlaqiIBjpz88QF8tDJgoXCz2RJDFZflMyYXmtcesl+KCAvmrReKSoIbIB9GmELqIq8VEK8HN21N0QmLT1cDJthqlyAzJxZQ36ZVdMyodLpZPHXj1c7nn/nyCjlX3OcbxEt3gRoatri9jz7KtSLvUDGZQ3RdbMeM1MI5Fwe5tuyoWAJwU1My8e+SJbw2+1EU+FO8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QjlkaIh0m0NobbqsRtKx4glZG5ahs8ogNob2HB6D91o=;
 b=tP1ufbDJINeBjlinCxLdkJCyK7IeKGlmu73EHVJ8Uymm6YBhs6cRMebP/LY+q65xvUe9fd/2odhPzj4ABa5xcwWqDvoQtaXnIgEQFXaB+PuxBESYhw7Agvd8PoWUU0UbtJnCM4pUfn3Q8U4QEsXnWb3cbgEs6C1n1IGJe7LmHJZIeEzHImcEx32qJRIPx9FMs/0vmyVFkZsL7dzaa57crq2Br5lnjy+jQFMUwsYL/jq6cz8JBDU+tT7DyJEuVWljo2TpUZd2I46Xb/DJvgC/YMbArmgsgYlHACDgd28phjGtADr7jfG1MdiDa7fgloaDyxtIN9UcGXng260d6ydl4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QjlkaIh0m0NobbqsRtKx4glZG5ahs8ogNob2HB6D91o=;
 b=Ggf9XAxqzDKfRTPKcn/i6wWNPlDBbKsOc1veloHWK4LohkC3F8/7Yt3oVqTeC1QKNUDxPnnA5MekzBcWiTZ4rOVxm5fDiRjZvu6aUGVoSDodTnhoIe/Jy4Jfjd0Trrri/PvaoDfbBjzzXoL2bBfYI5+u8guVrJVtU98+UWCe41xS9nM3FJTY0SEZrs5tQccvV8Xu0/gR1PxW6rhEhybhW0jb0xlJFQIJS4c68ArIBaoShWu4ag/dU8lZ7nxuhcPo4ERf+cCGKxTwQPhwADBSONYnjWjHOrAyc9SABw56lhk6xTwOv40ADqQNyqWgsJ1edz+Thj6t0MSGJbnGNKtZJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AM8PR04MB7444.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:13:20 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:13:20 +0000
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
Subject: [PATCH v4 net-next 01/14] net: enetc: use an ID-indexed array to track NTMP table versions
Date: Tue, 15 Dec 2026 17:18:18 +0800
Message-Id: <20261215091831.3522881-2-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
References: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0005.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::13) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AM8PR04MB7444:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8b9b1f79-2c8b-4c98-b8ad-04bce6481d6d
request-id: d87e2584-ff9e-4fe4-980d-08df5a8ba99e
X-MS-Office365-Filtering-Correlation-Id: d87e2584-ff9e-4fe4-980d-08df5a8ba99e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|1800799024|23010399003|366016|11063799006|56012099006|261009223027099003|921020|22082099003|18002099003|261102123227099003|261028144727099003|261102130727099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	22ziiPPZoBJkiXQ2SOZwEIM71cIZKdsb/z6RexvwR/mchYoM3gT1zE0zHcCOTMYl0AwX9SGN5gIRsYh0qnmzNIXe1rwjOviEGDAxRYW2z3oTWrWeMsssPdQwMcvOk/1xFLRtOms3ZI8aGltRbwN7zIxQWMtAxv2XSVYolk9kS9iEDJXZsAS+wjyNgmHMirt+rSj9egG65HzO9FgXvJNTGC1hSvoC6TSKsngVfOXtqyOihkI4zk8Q2nuz/B4af7U4LNbl1eLG3xt8dNJYLnieZoGimwjJf8VEdnWCERjIPXBJbugS+KF4sItVhCPm1ETKJNYB/TnD71X/HDzs704ZJf7iBPaNzbslZ4yykn0nflsHWa5/UFFcqApKVLPBrL0gHKEaYOnEr1YIZKANROjBGNDm1Vf8d74at7kr1ECrbTr6ooY8m6w7g3VanJZG4C1VY0rb6nf4wXDdGqdM4sxlOtmHLreAXpqPDk2kVej1VsmMEbshGYhnZWKLGazoEpDhfGfQcE3iRx0TA35ibTb1VWxEieqG17bSniLSMs08Ibvy6yKwBxxAx927ga3RWpxCACtjpi/VyfyAI83bvtp8dm7Yjx/BCsS5LQWgsfI38cDbsXxJlB0WXk9e7q5lcPS2hwl6tQ0/OvdKMty6oaSm/Pu2NR0N80PnDvMFJwIyWBoh3s9/e7jUA58/7TEBh4ZPISdbbu1QO9UPPb0rzyi5Pg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(261009223027099003)(921020)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261102130727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f1D2YszTbGvzRLVwCL7di/JAPkonrNZPQFZPXHPRbeiAyoekrKq1P+RhgTje?=
 =?us-ascii?Q?OkVC+XQV6IzcwmIHRY31Ws8gWfGxoEdBvviH9KuzGqClUG0buQJHokHqguCL?=
 =?us-ascii?Q?HPt7O62ndSixvODyjiGcT0zUJ9obnBsPvrefs87zfAbaXhfJ5zCylXKzk/iQ?=
 =?us-ascii?Q?jAf4hTQgPrWOB3nn4V5tqLpAx601M8qoVGLlhaIBgt2XPEU48cEpfccoQulD?=
 =?us-ascii?Q?Zp03o1uJNZe+9XDneRRGqAw3E7+0McX59qAc03AzIKZOIkWknO1mrV8azNYj?=
 =?us-ascii?Q?FCW7qvh4R3NYLJYcofgsKsTEkT3+Qg+157oiDcUR1hnp5vi9fskn10pWorWi?=
 =?us-ascii?Q?2jjLKmnDJHSFsc7a0rURgax8LOGOQPJURgX3o47ZQGV3dTCL7+9ECmz2Z1Ny?=
 =?us-ascii?Q?AseK9nDg/vNm6vYvYBA4ZqLH3nG9ro3YffIA07vzf2CDCSFcVlVPtgfiWkP5?=
 =?us-ascii?Q?ni9nodUI/D+MV0EO97wQTGryGCXosoe3Td0MvDYGwu9CGs2oDFJ/GkHBsaEC?=
 =?us-ascii?Q?C1mcgqThul++7DgawkBByZpmPdGQDJnbcCeIZ4uVsduh/sNklMGxgxMACh04?=
 =?us-ascii?Q?4x2BYWk1q8397j7ksXJdmIGbuUxCzwW0fRShxje0BHzTSeg+SvtQBezueahy?=
 =?us-ascii?Q?DrlPguHfcdvqykraM5N6pOivsBuyGvQ0h6s7q4Ly7Zt5LNHDZsz7f8hNjo3+?=
 =?us-ascii?Q?5B110/flE0au+BlqGdUgb4N4PzfbgbNPAUpcbpK9vxMxcQm2CkjSkKt4RLV6?=
 =?us-ascii?Q?JnjUWGOMB8+PwMEA48tCdWsyOg7trGoEi8uzjB4fwHpigDrBLXyDn71RQQe1?=
 =?us-ascii?Q?olWXeMqpkFNVDNH6MCbHlgkVohuqCkCq85NCQyPDREzEk9TtXXJLlbrgGCpv?=
 =?us-ascii?Q?VbSK/kBesaT4z/B30S0YnxqgVoZ7qrKskJ+QCkAgOsTHObBZu8G0BLOtMEJo?=
 =?us-ascii?Q?6Y7kdZaAlUIqtfLzS9Za+N3Bls2rcP+BKjbjqgEGQrVSKobtR94vayaaONZT?=
 =?us-ascii?Q?5z8Th3+e4p3LPryjrnwPVgJxTqJ8v74xSIHgd2rFKCA0YGt01dGDAjqST2FG?=
 =?us-ascii?Q?+unPDCi6Hq/WcyzrzqJuEiHdIaoj5GItI/EkiJ19ZmEd3mX3pw7yVh92c9YG?=
 =?us-ascii?Q?O+wiSbw84YU9C2jjgEUGwFj07PQ4BeWrMVgeUx6RutPnWhO6r57geYhpUqpu?=
 =?us-ascii?Q?K3ATckh/xqDHsVYerX8Kn4NKx8sxEx16d3xIbWG9qy+O+IyvDkra1+tiD5jW?=
 =?us-ascii?Q?yvrXBa/VSWf0Hjuf4R1KLHdbhN2/fcV3ga+/4oYqtkhfegHWfX6V7/0ez87A?=
 =?us-ascii?Q?Hsi0cQ7/EPMZgUez4fLKg1ARXTkWJ/4Wdfl18TZVD8uAR7JCGBycfglqQczV?=
 =?us-ascii?Q?I6Bk6Ag0yylvsy2eg1x3yMztLk/r8OcE4ELRT3VQaGkF0K7RiMHepeuVfDYw?=
 =?us-ascii?Q?2fA6OitpSk2rA9f/CkFdbdYlrW55iskxkf+PfVjssWerT9KPA1+L6f7XgNtG?=
 =?us-ascii?Q?GunKGUeoZVDMnKspQ+YRTHxdzrWwLL9d3WlkyV58zHKSDZcQJdA+xg7LsSfj?=
 =?us-ascii?Q?pjLJKH9hxZjYeXobZlATl11Twzkt1bJv1ngTk+cB4I5WNbvSBpLg/H5r5jgi?=
 =?us-ascii?Q?zYbXV+mIazBWGhcxBajyKBbtvGAoXQrrwk3O5GPFePC8oqWhqSefIMxt7aog?=
 =?us-ascii?Q?ls/qd6AzqE+dNrZiOxLKCuugPOH/M7oTRNpDDJwOwhN/3Llie/JOJAXXz/ao?=
 =?us-ascii?Q?RgSicC17Z4OUNjcLHtFl6ajAjQG0w6fPCjUgBshBLjTpyjyA0hSE?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d87e2584-ff9e-4fe4-980d-08df5a8ba99e
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:13:20.4744
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: omIEm/66TGAfwk9lcVrzotj2OwLk4entKcQD05Daz1XT1fHuGkpDGiWEfUC+gsQJphbygEmCfGuxyhCwX38rq+ULqX1yBO8mlwrneTwJVr0bje2aZ1Kv+1VPpLlEAUZC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7444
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


