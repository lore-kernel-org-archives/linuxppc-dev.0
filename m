Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4128606A681
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=XsGXYAMk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp5pn3JDtz2yjn;
	Tue, 15 Dec 2026 03:53:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797267201;
	cv=pass; b=Y0oqr/E08r9pKTKy9T00jYPIoCwdjbWfFq5la0XxXUlHVSk/VoNDk8ktq5Mep4K7qTA72sX7VfHdB6Sll8Zjx+WLpzC0own+gQEmaLUCk6nmupPDcwtHxXEv5ylejTFJeIx8zFzTklogDaUN/q5KIOAVBbYGnHgfPRK5q3Xl2s9h+vct8Af4HpbCdtmSFIIvC1JYyBa9yI2JhoWL7iQBKykHUn84uC/BCeCu8r05XxG2Ot1yfP1q1xVYFvhwn2BC0xseTG0ds2ePYYZ+kZK/K1AgDA5r3r9KHBsPeBYc2l00zPmbWgxxm39eXi5wgoCRbL+8W/BFeIlK3Dg98hYxEA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797267201; c=relaxed/relaxed;
	bh=5MrpzfRFQSqPVlMVcgQPatfwJs6SKZLW/2Mw3UiIKs0=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=Q4l0sjZxnd/lZ+MOZGsKd1INh3/crF5/Oo3+hvBdWKq8ytbOLOVTXrcegThVze/r4kckw0rgWm1JlL8bQVKCAmTLBRf1HX/eRWzxoeN7aR3aHvYL2zR8wz6TCaHzlHoZ7NSMcXKzNZaDCeUMZgdiadhycEPlr8XwLE9Sfi0Znr+QDBw2UACeB298V7cqQt4UwNu/u4g/CHE70FVinV4+Cai8Z6F2SuzJdlf9AHymyujI+qZ1s+z8HJZSiygIoS4EwWfD15jXc261e72ZKXvYOr/n7QrBVkEubRGg8FyF6Q4Z+YAVE9Mr7dH1Kh8Yj+5BswdHWwIXT7s/yX1DcTlZ0Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=XsGXYAMk; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=ioana.ciornei@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=XsGXYAMk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=ioana.ciornei@nxp.com; receiver=lists.ozlabs.org)
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp5pl5cLrz2yMK
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 03:53:19 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QZa2uyjqkI9g2MlJT2ARgxKWspiwC5Ojy7/Ln867GT/8cEP2rCRKl0JvLNxyJhX4gT8+xEYhJje5GB4YJgi4AFdfnO3Ova+IkrmVNLgx5y4+4snYsUpozD8d4/c2boSqm5oLtZDpNR4XLjopsbrFbiR7wkAIVEe4UPYAtTPjZO4p08f0IdxZijRPVnU1lqy8NTEuKPC1cbRvga8g89U0Da24T8Qe9nquKxkV+Wpx5y9+7FM16VkPjgm7jpMNyuR3a9GBXT6Da0wcPFft3wvlB2DEPRiLqfl1TsCE6nq0AIR89yCX9/VEO0U4TUINZiJ5wWu1mdTuYHQhp3mIN+hw+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5MrpzfRFQSqPVlMVcgQPatfwJs6SKZLW/2Mw3UiIKs0=;
 b=s5W/Ezb24pPUDG4PRCvhZoEzd8jj7kQ8wDWwT1Z3odSzgZOhR2ISqrAEqOe/QhHQlnCIgPpjWAWmNgrfdpm2h7nNdHlyCIXemZ51Vob0F+JLCDuRZbvmn9xPw9+uo1kReyFUFYDaQu0Rb1Khyj8j9TFnlci6bD4QvfZZ560nfYEdsaPUnCTkhU4UG4lv/wjUyKeJ0zECVblwxSlnl4bo4IJN4hrRbZJ+GUUQhjvfac5ejDC/ZM0+YyUW2wAZ7qYwPtPOZLkQ9XIzqdliwPDWyLrzsyeZCnEISVvz06qEMk0O885Q+w1VozJDYuc62j3gB3hfo9XUXui5mQphVEBFSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5MrpzfRFQSqPVlMVcgQPatfwJs6SKZLW/2Mw3UiIKs0=;
 b=XsGXYAMkQft9Od6Q8Z1zrrULYYRCyVMoaMM/kVnIYD6TRmlPrnJPFONBD1QiHKMP64lIVPLMriIGZDRvd/MMZPwvvKY4gUPRyfVarlGgMv6arnXRuRqDnzIe3l9WTN5tJlK7q9PMYd5WddLzPEszz6O+jK4U9Xfsc7mkmViMt7cyAkpfJsEDf3BHzLELOqt7q+EOEAniDWR6BCYw1yevG6/L/kb66G8F26DXa0R8JXpvNhWaWf8pFf8md4bKygFSBehNWUXkZVGWrTJfJMHfAk1RLxkm7QwSUux1XFL+lpY4yBaQ+w8ZOIzI6oskiBNxZ3Yh3d61cf5fMVpYwC2d0A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17) by PA2PR04MB10445.eurprd04.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 16:52:58 +0000
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8]) by MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 16:52:58 +0000
From: Ioana Ciornei <ioana.ciornei@nxp.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: chleroy@kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH net 0/3] dpaa2: assorted fixes
Date: Mon, 14 Dec 2026 18:52:43 +0200
Message-Id: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM9P193CA0002.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:20b:21e::7) To MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17)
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
X-MS-TrafficTypeDiagnostic: MI9PR04MB019273:EE_|PA2PR04MB10445:EE_
X-MS-PublicTrafficType: Email
client-request-id: dc1310ef-4a55-4da1-8f89-0c90b53b75d6
request-id: b31e0a0c-9e3a-4e2e-2b78-08df5a02b52b
X-MS-Office365-Filtering-Correlation-Id: b31e0a0c-9e3a-4e2e-2b78-08df5a02b52b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|19092799006|18002099003|261021121427099003|10067099003|261028144727099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	m4pdxMGNYVf4yE2y86O+ZHi9NWidl6HhUeCzKqweSYL9hvFT2emS1/uqOBjfqTdsrENEztmq3gAU3uWvupCsWI24Z75Wqelc8TuPFEp3W/oQrvzVPMHWah67PstHxUwq1M/8nH/P6fankUIVHEnNxk6mySgj19o8lzEm293vPlOEh4a/KK4lQIPbSfgGYhhrg7Qi7dZP8fWd5j5xQCK8UKdonmjM/fqzItNH5VdPWWSdiZv4Vikl6kqCaIhDL03HwDC8zFYWpD12hPBq6fJdWR5UPhwFovRnDoWBETpCtf6TLlW67htPXjvAB9FiXuxx2hVtsIr0s+pB+sGlBABbyZ1MWtzYdtbDl7qIvcK8d9iBSkMcKvgUVCuRJ1sZv2akS+pL9/2azbSo8DHL3uXFRLsztUQz/q+vJcwNWngWadxS21br5kOYp8BK7G0j+yeJZqzgCFdQqSQjGefhXkc3BcsuE5ToFrASCo82IJpxt+EZtP+NYvL+m688UcF4T96ROTcGEAKZqsGUfYIINgoceI3WIGybaMR0n7A1p5C26VfKTDqsCfZllsFqEq1MmyFnSDKDxjObx/p16+m4GloZZ4SqIOK2x6jduXGm/QW/2XP5K6uW+M2rnM8iK3sH7Z/2Y4/XYSMD56ac5YlDTFuVUWejnUk2YWTouAvKzgIfdrs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(19092799006)(18002099003)(261021121427099003)(10067099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ml9dVt1huYt1szRcYadXtZixdtKH3G6vxB4phiChA7NljMwDLZKmabJkH7kz?=
 =?us-ascii?Q?Wg1zcQlMyRRp5eCAZrJd4EXzBck8HLZc4rlakRsHo+6IbG4CkPZJdVxAKFG2?=
 =?us-ascii?Q?lV7M+dieCgbr9RwBdw4uRLkxgR+Y2xM59Y+QEgzgUUpxYHMg+X0Dt08MCntL?=
 =?us-ascii?Q?lf5wW8ryh7b72jtN7NfqRfIEyh2qhRLdKWDcxsarhI+73PHyuc3vjrJBKwPG?=
 =?us-ascii?Q?hq53z8gZ24PMyY4pK0kqbG03JSBTELby4Oha9DhXch4lQ7Nt6INBQnhnzImy?=
 =?us-ascii?Q?KCoX39wKqhYUQopcUKXAj3hdIU2NlmiDQAEOsE+46hfAvxmk9VmN1LVnyTLH?=
 =?us-ascii?Q?H6m4NpS3TbRrZLAIZVwNnO15CyV172NH/rTQpP2d2TGIUwY3Q0xo581IWcsU?=
 =?us-ascii?Q?Z6/GtuebbIpF6ZKIor/Ha1OpOiWsXNl18GmVhXOsrjSP29Vtg0lmUQLDOjqv?=
 =?us-ascii?Q?sDP770G+AZxycRHp0mWBgwz7DWMzSLKBVH72Q5DLWL9AH5A8kytnEj1Ed7Sq?=
 =?us-ascii?Q?DSKz7aJSHRcAUn7kUDiRnoUMxdSKOTNQU9/QlMExLZCHn2gbKELY2eteuulx?=
 =?us-ascii?Q?x6I2ekgc5q82/DZhoHj8PW/Xq5lZxFnnBYeT3WHGE+W8396nuVK7l85bUJKI?=
 =?us-ascii?Q?ogCXqPvEqwPGf5XNXQIEAjOmyjkTL/I6Plap9H/ndHAGsXiTRd51C+pNfSRG?=
 =?us-ascii?Q?KKYGLTp2/GXlEJfWfUad0eMw1k7WqHaIKULg+JVbP8H04Gp7ZxA/FcFAg4ox?=
 =?us-ascii?Q?FPG9oPgo9cicBUn8NLWFIRGl0PIbH+2ETBmI7UZvr51abooHVKrMpTeyY/Qu?=
 =?us-ascii?Q?fBjUQsaU/yIHSR6B/TUbZli9Uc9oSO9BL57B+hwzBfkI3dzy2AHgh9ZuPg/M?=
 =?us-ascii?Q?CC3KJV7jSEL77LZyC7RFw7JBRJ6s9xTHc0L4YK0JQ6u0H+3yVRpRQN8mZpWS?=
 =?us-ascii?Q?fJzXhcN3t9lrNDvlyM3FC0sUFUJjcI+1BhC+P5b/BODJFctmsS04nZX4YPfl?=
 =?us-ascii?Q?kmW60WvlEgBneBsk6ES2T3ku8hGIt9m2Xil8vdNHuWx+tt9M+IcavquaoqL8?=
 =?us-ascii?Q?dU4WFPVmTbA9c++gKiR7gCTX4xWcFSc2PHqaGjXaH6WfF6r+snnlGIKLTp8r?=
 =?us-ascii?Q?8WybdZ30RdIdHcwwve1nfGLk4V1FyCpiOggZM095JlRAFX7mSDhOu5rSIMOl?=
 =?us-ascii?Q?nZPEa3pt8wQVnFbwkhSs7V7UMM9zBZx99vAWxL+O/3A/Bdr+Kmz+Z5AJQReV?=
 =?us-ascii?Q?QEAmdg04deOGD4sybk0enfdE3qjs+v2ImWMSl6Ntv8AUGccgVUaJN0FDSTnB?=
 =?us-ascii?Q?16KNC0T1QxoeJPjQutl5n5FrtNu+BtCDUAs6FirChsoVp/7UTyvCLxCEjjrz?=
 =?us-ascii?Q?9qwGR7kB6lrWdILFmKxawwCRQi/+3Pooz1KyJsU0D/6z/0bsl+UH3otlDVFn?=
 =?us-ascii?Q?b/37YJcSFrmpSE+V0xyFEMNcly/itlk2HiEaC1yCsdQ6LYseoaECZteUsZhC?=
 =?us-ascii?Q?vxIgSZGu1lFh56wx7cJrjPbc7siU8NcKQogWV9+cZgbkiBVr9XQaLG4bKLs1?=
 =?us-ascii?Q?yZfXYd6L025d54/OZd8F2qKrHPJmlTWJYWg1p8R0rfMpDpzpFtsbRqmyPoKX?=
 =?us-ascii?Q?eIXA35zDL96Fwwqr7voQ9IPG+jBcb58QIwyJ8D8uyc2ILb0bhLU6Ned3Tm+a?=
 =?us-ascii?Q?eyyMGOcNnv8Cz/LkvDomU10t8Zwwo1JNbc4I2vw6UD1Y272/NPUImjQUqTyZ?=
 =?us-ascii?Q?wMzjH6Ei6Q=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b31e0a0c-9e3a-4e2e-2b78-08df5a02b52b
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB019273.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:52:58.6429
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Dx28K3WhU0MsDWydbmz82uwkJl11PGxQDRmpzeNOiDxmpkObyRD+lFL7ywgOLHgWFT/cDyk5FsZYwsFZx+0LIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB10445
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series contains three unrelated fixes for the DPAA2 Ethernet and
switch drivers.

The first patch fixes the dpaa2-switch interrupt handler, which passed
an uninitialized stack variable to the dpsw_get_irq_status(). The value
is also used as input by the MC firmware, so the stack contents decided
which IRQ events were cleared.

The second patch fixes a Tx drop in the dpaa2-eth driver. The needed
headroom was computed before skb_unclone_full(), which can turn a cloned
non-linear skb into a linear one. Since the headroom requirements differ
between S/G and linear FDs, the S/G fallback was skipped and the frame
was eventually dropped. Fix this by moving the headroom check after
skb_unclone_full().

Finally, the third patch increases the QBMan software portal command
timeouts so that we avoid the rare occasion in which Linux network
traffic halts as a result of contention on an interconnect bus. I added
the dpio driver changes in the same patch so that we maintain the entire
fix in a single commit.

Ioana Ciornei (3):
  dpaa2-switch: initialize the status variable with zero
  dpaa2-eth: determine the needed headroom after skb_unclone_full()
  dpaa2-eth: increase the timeouts for QBMan software portal commands

 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c    | 4 ++--
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h    | 2 +-
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 2 +-
 drivers/soc/fsl/dpio/qbman-portal.h                 | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

-- 
2.25.1


