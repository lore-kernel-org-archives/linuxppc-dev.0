Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09E7606A327
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=J385JG2y
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp5pq2K7wz3bsT;
	Tue, 15 Dec 2026 03:53:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797267203;
	cv=pass; b=oLEIgcZT6Sn4uLySrfkH6vFEmAR5bkSg210A9Uytcxm5LNIxVHxG6n1RgS6idol6Jhlqb95YV205Cvn9cFkpHOuD4UDNb8hdu1EzMYO4CIBIo686SIzQtiKoMXrRQfVb74A/aozQwQtC7f7HObyYzx2JnyBgaKbDyqRAmIdHj2xTpZbMy/TE41/3iDvty/HVNFNu0QGSmgoY5TUGKdO0N+WCag+7SC/Ydz8h9/+hbl82vIxcMhSJ599Gqu/veRjk4BiWpEUcEyQfPFgyGxRVP4ZgIPKQ3OqNLh8qeBguQodcDq+yn4rug9kayY2rjF6RrR69Gl7VDtGVan3hFxCFew==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797267203; c=relaxed/relaxed;
	bh=aLUy3Z/dLe+Sq7b2hpolaTAjbFV2KWaDJLFSr/RMh3I=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Z7yzRxbXYm6Vli0IZI8NSHEV1YtD8rExs7hbeSEqKJjDK5yfUCfS/F1HffBRdPqi1F5igPUZYosPTrTkwL51Eern9TS0ifa8x3QqgbfudSeMtejMBL+YtmZegG48BOAyz13DpflV/YeBSn55t+2g+e9F2rK7oPBKx4DRVKkeu210DxRAIkvUWNdUMOXYUlkcAYXvg4YN5ibWvPZz6RVAVvJqSSXmY/BQDaf8cwL1pJ2nj6uvaOjYXFw4KTSn0pKXY2QNOOpSP6I0oINQsrm9pNMr6f6Tv4Ln0AOcIZsZ7gS6RCHvVsqr/noaut8txh3rsk8fjzwwhxT8R8MCArU+mg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=J385JG2y; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=ioana.ciornei@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=J385JG2y;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=ioana.ciornei@nxp.com; receiver=lists.ozlabs.org)
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazlp170120005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp5pn5thgz30Ng
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 03:53:21 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G7DXWWetfujHrFMHlXmWvTiCvwH9Ps2W51B/dNgf7GPJ/sPxLGtJPUmPDRQGC58Vbvp7qtPC2/ecsvxOkyQ1gVu9152Gf0GVrm7dydmgt9XesnkNjmpKBncscnfz6T7sJ4mLl3bHgdAYG1t77K8oPb656heSl1W51KjihIP/GQXP1r4P/yn6TTrBR6ESFhNM4MkUWpSE+ZgrYER7NOeuWzRbcQ2m+7VIFZu02V7R1g3y5tnzEK60a9zzvd18W5SG/q7yvKmm+upBVwkBK1p240dO9ZNtzRT3ZAKTBxSGS4peM3XDVQ/FWJgRRaN2h+2b9MnlSqRUcZw8T27msQs4ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aLUy3Z/dLe+Sq7b2hpolaTAjbFV2KWaDJLFSr/RMh3I=;
 b=FW9S0+httREWgEziN/DeKeJiP6r20KqbiJ2NCWdR+8E/r+OY2xoBBzoFtPEf6HKxpzsKOQGLdMmQZVwLUFw14hU5V626zFmkhFwiW42yGmXqyO4vgoNydL0y8asL3L2kqKY4MBFGUjW4jtlM+jN6pn8eFVVGN+JajvSloe6SXPC2piOXwqxhkgDY+yZum1mPGw8+DOGZeKAjzl04nQQeiTsFirRINAHzo1KLGdFDh5vEB3a0fZHAkqWeX4EKYMykQlwhoHN0AqLqVyvTVk5+EzI6OZezpt55zuNSruKuULOP+oGRsgPpODp3hQO2UqONnlB+Api6RN7Rgeu0VUveWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aLUy3Z/dLe+Sq7b2hpolaTAjbFV2KWaDJLFSr/RMh3I=;
 b=J385JG2ymhfXhSgM4feaTBKL8ZZrmznBOwBgnpmXSTsrooBIFQxq1WPhE/o3cG+9EaU3pxtRmEMfjKUcAAlbJsiQltYyjmxmxuDxgJwDhCjPyU5xbI+5tTD97OZhxjG1xVrrKn2aSiUPxAtU5HZ4dcT5jI0/sz8m8IRBxjU01Kog8jp332OhVKNdBln6jDhiNPAFwUqMPlR0Drd/2XwGHY34e6dAvty4AHlA6vJipdT784xUbkLlkpSXccCH/R3sh2hSnZgw7M1Fm/DZ8EKowcfwF9clZFIAD5o+Rdeg8qC5ue15bnB03TaXY4UcovyPcz2f8y21rRldVese4RJmfw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17) by GV1PR04MB9135.eurprd04.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 16:53:05 +0000
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8]) by MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 16:53:05 +0000
From: Ioana Ciornei <ioana.ciornei@nxp.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: chleroy@kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH net 3/3] dpaa2-eth: increase the timeouts for QBMan software portal commands
Date: Mon, 14 Dec 2026 18:52:46 +0200
Message-Id: <20261214165246.4117056-4-ioana.ciornei@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
References: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM9P193CA0006.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:20b:21e::11) To MI9PR04MB019273.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI9PR04MB019273:EE_|GV1PR04MB9135:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3677b58a-d39d-4c3f-a6d8-dcdfa561918a
request-id: 16041106-98b6-4374-58e4-08df5a02b933
X-MS-Office365-Filtering-Correlation-Id: 16041106-98b6-4374-58e4-08df5a02b933
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|56012099006|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022075727099003|261022105027099003|261022113327099003|261028144727099003|261102123227099003|261021123027099003|261026130827099003|261026121527099003|261021130227099003|261021135927099003|261022115727099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kHJoPNP8BIhXAso33WCKV9rPRd7GZgLrajlZWmYiXYrHFAcN5/+RQ0aXWtBTKfakFAhYeRpU/JeJfluAxfv/lWkFHrzSJ5Q/LPAu0CHjXwJDIkXMFwAVH4a3gyWiAn7dz6bjtw2H82WqTQdNyruvLGEfZmO2qirhkcpNYJj1TjkOSiYvkcBTYGS8NGjhY7fX1Z1WwmqKDJItVFkeO1goM20pT8l/RlSfSAFiC7jkajZtBSu5lay3o4P1V4GOoP8nUe69YmKHMDmcK8QCKGXpcI9JuefhavsdsiFQuT0YIEiL7GFkJpSeqFt0dDN2G9U2gkucnd7axMH8G6m4/UCArjx2igA2Ku0qk9rqHL3XmljG8oktrod1pTPciEscoIel7ZcQ5eCzB1mwA+YGzpOLzIw0dMFAwF9xkvKDQWbY5LZn6KXl4LpaAMf19Dvq3ieLZucejFN2/4uPF+0BfZavqVsyd17zyXg9IpMw4KbRXPwLcDsD5mtbRH84DV+nZw+2UNX2m0IytubOus9hlbbWOQhi0krQltdAm0Jjk5EKFwTTZss4a/2AmZYc3pn9ziNY+5YSpKsd8AdMRspJWO3Pl5upyLeFqaLv1TqkNkWOh73IHjRbBxJQuiQBXY7VQ6pt4cPLNDbJ0njm+99feajBrgYJcz4FV+jlKbmBTPKnM84=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261022113327099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026130827099003)(261026121527099003)(261021130227099003)(261021135927099003)(261022115727099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iZJLT5XN3m5+miKYattDUprZcxPr0KsioTIj006hGmhZjXPssy2fq38bVhAa?=
 =?us-ascii?Q?3zVZoNtmIqZRBP9qBcoB1Ac/P7KF0rhV0+r9mimdjk08XZxvZik3UKoQI10Q?=
 =?us-ascii?Q?+9Sg6RCg3rYiqHRp5KACKP+3Y0vZH/7aYBTQFrwCJrlgGYaDVeGJrIOEpY1s?=
 =?us-ascii?Q?5RmztVIMiijYh9KFCTVokTLeqU2ASyyYgcVmphUlgfwtj/w6u2JMwDYciAZV?=
 =?us-ascii?Q?sRhnSWsiSwjtB+dUE2pPbgvvkMVVdRiCpPAMtrU+zMzACHGd+3mnKeNs88R0?=
 =?us-ascii?Q?fBLXDjq+ObLfWE9Ot92QZgVoAk6h0viA9Dmvkn7MmH+gOU+gYaJzEPlBRuAD?=
 =?us-ascii?Q?x0xb1gtuoZqEZjV3QqthBdq7BVGU0KcpojZRB/Tikyl6M2bGXaAOjRZDH5y0?=
 =?us-ascii?Q?mX//X2rQD3Q3MSUTjtFxnRRqlKbnqM3TNIyjEbX1P9fegkGMU+0HiP4RJbNI?=
 =?us-ascii?Q?kkmxdPvWaAqJCUePYyjxxfgLLxi/+MTrez3MKES4EnwB5fg/rtdqxr+wtatD?=
 =?us-ascii?Q?kO80aLvKKP6A98GNdSU1fwL1uqZ3lXAGTrIJeTOne6nXdxDZpzpJKlb3OHJq?=
 =?us-ascii?Q?+V8v7uOZsnP+ZbE3wG2onvMqqPki6INoJCkjQ8amW3QclxSpX+rcvxHUuMuO?=
 =?us-ascii?Q?RrGyfM530fPvXOh6JjpVxeflPKX3gUZ9AgS+hmHtwcNlBgt9/RwylkjtnjsQ?=
 =?us-ascii?Q?34vSZFHcBSvR49FETGtvC16EVz0Yj4uISKHEAYG0X8qo1YrONBxeN2nDqHFs?=
 =?us-ascii?Q?G2deza9wfgjY1cQEA9s+nP1E2z5Q/VOWuUNM0f01QkCk2Gj65HDEc9JmfV5V?=
 =?us-ascii?Q?BOl/u/0h44rfocphXwd+8u2IJJyiji5FuPC7E2NNg83juaHygRCZTmHYEKhS?=
 =?us-ascii?Q?BnZSPyLif7Lb+nudB+3uF2MK9dEJwRUIq/Q47oVcAXO7heOPQTAVadqWf5hO?=
 =?us-ascii?Q?jxY1h5ar4Xkm9T4Mpbl4lK8inH0gqjSeVpiWIvTqbdgQU87YUG8JxENFR/Sk?=
 =?us-ascii?Q?Y+g+2lBcFVNSVjt/7qu9p7mtr36jkyn5Nn053okjMnLxLQYvR/b+qziKRHoc?=
 =?us-ascii?Q?qOrMjNjSE8iG/r2lxvP7/MAVbIAdGHISBAp/uN3LWcVpiP0g0JcAtmPN+Qri?=
 =?us-ascii?Q?p9MYJFD/8n18zvCKergyRuIXDqoTzJYTJV5UDLLdZhnp0tqGoA09YMPmrmu+?=
 =?us-ascii?Q?ZpfT0zygYO2fqNeHqU47QyTE3qcTto7kUMAYPO1vGLWtpWC4NO76U4O7x6y9?=
 =?us-ascii?Q?49aewNKJQFAMuZPZ4z4lU2/u4I8C/G5zQ6R7hqlYkYALNLggODbDlepw82EA?=
 =?us-ascii?Q?wvT7gRoxnBMuvflJ9YtStKfxWdEHLxUI34O6lUqpq93cbQxe7QxPpGu4EGAt?=
 =?us-ascii?Q?s/KOZ+wVuXFk+E5FjlI/udN9hEDbfmBj9AzhoAJJuloqlbzxv/w/rvTyvxez?=
 =?us-ascii?Q?Qf2DxcrKzPKvPsOcf7psr/d8VQubrnIHOPewEYew3qMOh14qDz0JzU0cB6nO?=
 =?us-ascii?Q?4Uw6lJtzIQBAi5pYsv82dKCBacRAM97GxaPyBBlLf+NKnvKG7/UcKI+EYQP9?=
 =?us-ascii?Q?zrrPDN+EJwC+jGa1O+LjUNc627CUINDi9qdz8hnHTfIyaX9vraY9jPrTilWP?=
 =?us-ascii?Q?sE1uD7UsqTYARlrhA3J/t4XwqqsMzfwoOftbm7KuuKTLGWqa1QDaJUGENGjH?=
 =?us-ascii?Q?f6PL/POj1Ar6N586EAMpHeb6qQADpljyw8tBBSTHor1PRmjL7nydfRl2wJ6P?=
 =?us-ascii?Q?/nQQd/yWTg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16041106-98b6-4374-58e4-08df5a02b933
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB019273.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:53:05.4385
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i81xlIUn4pWsJbyqQXX3CjF/sz4apTUsBPi4lUqr5ji1FXjNcluU+r5/CmbeKczx4r3wnv1QQzpeXOKxsJ84bA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9135
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On LX2160A, the QBMan software portals are reached through the same
interconnect path as the FlexSPI memory-mapped region. FlexSPI accesses
are split into 8 byte transactions, so a wide read from the FlexSPI
region results in multiple transactions which can occupy the shared
path for long enough that accesses to the QBMan portals are stalled.

In rare cases, this leads to a complete stop of the network traffic
while a flash device connected to FlexSPI is being read. The QBMan
portal commands can time out in two places:

- qbman_swp_mc_complete() gives up polling for the command result
  after 2000 iterations and the command is reported as failed. For the
  command issued by dpaa2_io_service_rearm(), this means that the data
  availability notifications of the channel are not re-enabled and the
  dpaa2-eth driver never processes that channel again.

- The portal operations retried by the dpaa2-eth driver while -EBUSY
  is returned (re-arming the channel notifications, waiting for a valid
  dequeue response, releasing and acquiring buffers) can exceed the
  DPAA2_ETH_SWP_BUSY_RETRIES limit of 1000. The driver then gives up
  even though the portal would have become available shortly after.

Increase both limits to 10000, which was enough to avoid the issue in
our tests.

Fixes: 321eecb06bfb ("bus: fsl-mc: dpio: add QBMan portal APIs for DPAA2")
Fixes: ef17bd7cc0c8 ("dpaa2-eth: Avoid unbounded while loops")
Signed-off-by: Ioana Ciornei <ioana.ciornei@nxp.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h | 2 +-
 drivers/soc/fsl/dpio/qbman-portal.h              | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
index 3e0acd15549e..8f6db8f69d43 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.h
@@ -371,7 +371,7 @@ static inline struct dpaa2_faead *dpaa2_get_faead(void *buf_addr, bool swa)
  * hardware becomes unresponsive, but not give up too easily if
  * the portal really is busy for valid reasons
  */
-#define DPAA2_ETH_SWP_BUSY_RETRIES	1000
+#define DPAA2_ETH_SWP_BUSY_RETRIES	10000
 
 /* Driver statistics, other than those in struct rtnl_link_stats64.
  * These are usually collected per-CPU and aggregated by ethtool.
diff --git a/drivers/soc/fsl/dpio/qbman-portal.h b/drivers/soc/fsl/dpio/qbman-portal.h
index b23883dd2725..7af5bd00c2a4 100644
--- a/drivers/soc/fsl/dpio/qbman-portal.h
+++ b/drivers/soc/fsl/dpio/qbman-portal.h
@@ -539,7 +539,7 @@ static inline int qbman_swp_CDAN_set_context_enable(struct qbman_swp *s,
 static inline void *qbman_swp_mc_complete(struct qbman_swp *swp, void *cmd,
 					  u8 cmd_verb)
 {
-	int loopvar = 2000;
+	int loopvar = 10000;
 
 	qbman_swp_mc_submit(swp, cmd, cmd_verb);
 
-- 
2.25.1


