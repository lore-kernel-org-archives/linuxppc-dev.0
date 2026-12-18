Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6207C606A683
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xNNr8ovL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCCy4qctz30Ng;
	Fri, 18 Dec 2026 14:03:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797563038;
	cv=pass; b=B2mGMgmq3L8VswU4GuIybMs2eFfi/VKdLTGrZ/kMTewMXBq9VblgZHE7vmWR/nOusDTxQHhKJj/Pe2pcY7ISg8XNs2WT93p10nc92fGXpuJqWqacCUIGeT6IpmQDg8Uu5LbKL4h7nyETnVGZNhKlKW9cpObVrIpT/bwHqnFKNu+gP9gWampxXR8mK628FcijPckWarEqyMrsElO1AZtU6XXkIGESGUunE5eEKjyWa3qgbU5s8DjsUWPRDJAU3bOHTXxS2e9KPvK3t8lYNY6MEB2NMFVhhr+EG5R0uIe54iCrT14H7nGIg06CwFXy8L2gHRQUc6nUZwPf0k6O02I3dA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797563038; c=relaxed/relaxed;
	bh=ALWglF1iDsagnRISn03rbIsfAN8TjF0BPu3rtjqzDHU=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=EdpQ3qfaPb7tu1W0T0CgFpgzpIHqCUw7OaRRDaK6G6UwpQVAGuvPH7HEKS29E19wmsZPhVK1PN2Ima0lc171Nb0hCNiM7rLe066kxslMWS/85RriGAzEWwMa+6SwritWpy1bNAfDqvT9XlsLERPPHCDAkAcms6weaWpB5+I/NNpgZszaAPRmguzNnlhK1rFxPU/QIpmz2RU+lRc2reRSbQiaX2dn1rAi92b04+aM6wsZ/6oLEHlauBb7vTXqC8zRhwWJgeRD1dsy9XeePFvftWm0kJcrrHDJk4Tn912zz/ePsC3kQJO2oyfgxvqtxpwUzsxncs+z3JUzsBLxqWzUwA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xNNr8ovL; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xNNr8ovL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCCx3rX4z30NF
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:03:56 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qXr+LqKq3BKYAdB3wOaEnwdUvN810MaLVRtji1OIJEdS+hQufZIgywRJayUlBzonKuLWdo91ertdz62D5DE+lM8qoI7AKZnL/+oeVceN36Bsx0p7aIlC07XasaPabtC7qXArxBFi6N51PttTn73wDXVTx+2U5iASSXvJQyXLihm5ln3Uh4dU397XA/AaX5cZWlctvaKOZDR0flTnTik5dJZqz28qdQn5wve6kavs/P/uLN2aICdUTj/KYD/zuvx7dnBDc0LCu31Gua1OIju/2DiNhJ6BXgqH2sKZg0j8Z1K2xSl0ReeJtmjjhbj1tXuDYUK0CPyfUs86VQDzBmoBwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ALWglF1iDsagnRISn03rbIsfAN8TjF0BPu3rtjqzDHU=;
 b=ApJlgbGhTOUhG1OBnFQvMC1P/dryy6Wjt2tAoDLDTGQil1uPeYDHxpDdZe82KTLGHnGLMBSVHtK2+vNXm9TOosCWTnbZrYgDZA75qYJ32HbbfW9wGRZ1UYTrkjHIuEfC7qPSTKm/I09GeWYAAAR4oTQZDTzkAyZQ6Le/tNOcjri2oivbGB9EmrsxRGAQtVeT2AiUAsXPniILmpCSWi44IuqZJCdlXGq/mK2RHAUC/RQkPU5wGftvTuJrN13+54eBviVec4KGqCPQ/mCrwyS3gGUd1d9mnyJ6NXvOfzQx2XQ3IrQ0dHMf/QmOh3A1hFRodXFMwCpyplBl2Yvl/OuPwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ALWglF1iDsagnRISn03rbIsfAN8TjF0BPu3rtjqzDHU=;
 b=xNNr8ovLlcD6+/nZIVCE++YAxiBEzEHW7cAGgyIfqerL+6XpD1j2lfkdGIYgbiFyXAeCvwrjhlzdMTGQZLiv//bA5maAQrgScA9E6twBRjcBqXa8NL8/gldw1vfcjE7d2GR19CGr34+NYaT52PKUVaN9qxHeMNKWYJkTWPPCMErnv37pDzqiJYxywHiobso/12jARGnGXloL6wItaMvgFF5ymdPYCDb3y5X2YZoxyJ9538EGBCKXRPWyS0/Rr/TybrneUtMgLR+Qy3fpl0iVJ13+FxEQKc3kAv66dBAAIDvr4otor+vW/c808QwXsevbwk3rXJjKTRQB8IdDcfZlUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by BR0PR04MB494131.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:03:40 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:03:40 +0000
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
Subject: [PATCH v5 net-next 00/14] net: enetc: refactor NTMP table handling and add generic helpers
Date: Fri, 18 Dec 2026 11:08:27 +0800
Message-Id: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0024.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::11)
 To VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|BR0PR04MB494131:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4626d4c7-115f-48d5-8e06-6f4f2a0fdc51
request-id: 6705b93b-6362-4dd2-7c3e-08df5cb3841a
X-MS-Office365-Filtering-Correlation-Id: 6705b93b-6362-4dd2-7c3e-08df5cb3841a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|376014|7416014|23010399003|1800799024|921020|10067099003|6133799003|11063799006|18002099003|56012099006|261028144727099003|261009223027099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	XmA5O8059JywTTVYa7YJHMTnJxTY5OLtxZB7wZrOyQ/2wtudj5rum72uecSHSJ2jYlDval8rv5Kmmf1AcWyVJpNsKoKGwPNzkeZ619KkJsAD9WP7Jzb1rz0pUgu4C34i1YcdLlQkEIrBuMDUN4UsYOWptVu0y9ffqGH3sDguPc6bkF7Mvxv6IdIYHDlhuVlsjF/Vs/YcZqrIqp3Y4FkrXQeREAeIl8bAlzknK3kz6hr5Lp4iNv1+TkSMhbBZfgJIyRZoNgYwg9/fz1+yfym6yH2pIB0wUNb+84+PctbhCYeRFkNG//VhWbbQOvG/h0y/0bQ9oWO7NqyGJv2AUgh3F2F06y+054R44Zv/jBp0x/ymQAfCfXv1FqY69ZXsyvjazR8jY8DYwVFRBTyNkK1fN1nxmM9tnKR0I/o7A+mo1dmofQrU9trE3lCizquJ54+nSjkvVkot+YwcRe7+Tip1D31QgvDm/gRBL8Dq3nOAwm2NPMMntigOQUxiF14PLnhYC6P0yDa1yWl3MQ6j5ggKQCgjJ0ppwyBBAjjBId3l39SZo2Xy9fChTihPikLK4JEqreh+fhKnRpUcTQ9UIBcEz1fZ4f1sHOS1oPic9oGY7rpmpPNxnqw//Wb/lqnyKy0U4m5sD+k5huKHk/9vWYoZmfd0sANNNB6jDLGbZ10/kis=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(376014)(7416014)(23010399003)(1800799024)(921020)(10067099003)(6133799003)(11063799006)(18002099003)(56012099006)(261028144727099003)(261009223027099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?S3XJYb5XGAyDmoUUwB4nhcNMaSVflrjlEAE4mUH9GkuNBqynP7/O0IZEZz9P?=
 =?us-ascii?Q?SO4Uw5s3rM7tgkd5RMUT60n3XVp0qOqOedKjM42XtBfAQGHEntE/xgCqvWkI?=
 =?us-ascii?Q?r0BUN5i5K+1WHamVz9Mk/eOM6mxLacBk52ofMV76iPKLtENZxotKArnuruah?=
 =?us-ascii?Q?VIIiUGt5N/yesB+OCmMmipcITMPuYBxJqcQobUXOrh2/q8zVWg4v3Z8qkiBm?=
 =?us-ascii?Q?XN1a2ehN56Bx8z6htfGKWsiUcjnVV3J/mdOC6VOAuNwp9TSbuYgR4EFSBFyO?=
 =?us-ascii?Q?94/PeVYNFQzDDEtOWU+Fu9mzUZ+jC8p1mnBReUh/ZCrFVGDu0hxlibvL8KY7?=
 =?us-ascii?Q?pVijbBIDQqRJ6QHEsFt3hulCmLCw8cfidWdY/TiG9o4uehozedQpisFG1GEm?=
 =?us-ascii?Q?gMoESjig3R5JJmR6oPG1iLVDVcbiU9ypgIry198xHqzZu3w0LT30gnk/wxo+?=
 =?us-ascii?Q?u3VGiKtwgL9nSq3yjH8KISdF5KNKPEJWdmwuEY9ADf0gc3VP7ppaR9h+Tw0V?=
 =?us-ascii?Q?1y4nSEPRf+bf5qsb8WACS5RJquahsh5Pw0K4dypXyWzEFd5zWQmyng+r5CKI?=
 =?us-ascii?Q?F7q/5fFxrEP6LwdZ8wgg1c9Q9oZ7QD6nQ6rF23033AejQkYXbfmz6F7Zi//u?=
 =?us-ascii?Q?z6YLlsI+k58xncFfIM0aBCJRcNp1wwGviZYc5ToHR1iVx+ih+VKYMcm4g0gL?=
 =?us-ascii?Q?wklaUWg3tAnN2ZvDD7Y7qGagqsngYc+pdAtKYeYkZ1LzReYZe1VSOHaJ8Olt?=
 =?us-ascii?Q?0OMtuCo4B41bXoxGjtWERLv8ughUQCrJ5lv/sbPzIgga1dAXwi90VdrAtNTT?=
 =?us-ascii?Q?TEApXAXVkjwNaAWTkFqHbzVdspqX/2NuAbgCxse70nPk62QlWHwAv6SzVlX+?=
 =?us-ascii?Q?yrkRr7qf3AD3BrZXLj8t7+M7O5G7d7HtBwDn7Anxao35W52FenuRd3jglYfI?=
 =?us-ascii?Q?GBVDtuI2lpbden+oiOJzCbWWIIKtyvCsrz0A6oOzQFYzt6OP33dSMcmA4PkF?=
 =?us-ascii?Q?wOQS6tIVlxt1KJOJ4e/rhjgoGjW0Beflbl9HBJIoA4uWPXCQwRd6Tj6r+qmX?=
 =?us-ascii?Q?R6QpPJf8TvG/bcc6tLee1uNH1Iq6Els3QocPTz0LCZfCTpT7CXwOT3k47fpk?=
 =?us-ascii?Q?dGlMbcOI9FoFqEPxDYCqHlALcG1V0orcBWeSEap0D8Th5xRRlsy6q+EnpiqY?=
 =?us-ascii?Q?gZ3ejxjicvmreIqYJDAQHskNNfWq+NNQs0TekWSnogBuobxLqkBxX6Nx9dkF?=
 =?us-ascii?Q?miewASPxbydytaj3kZxB1rB3EoaiFuF4EXiLUHfvkHTiQxuK4+OcOKQ6k7ON?=
 =?us-ascii?Q?5XtpDSurbAX+6vk242bolRFOSwaNW56xQnwryE00lPxC6uXbsnIb9EiPQBEM?=
 =?us-ascii?Q?0HKAeREBh+3F0rSJWn7T6wHJJxO6/i3iIf8LwnbND/j9iFe+q8m88WkCcEnQ?=
 =?us-ascii?Q?5r1QWAFx3zj3SMK8dL3PXPHhlxS953RTf0PrFA192wJlYzMoKldQVpaUrWav?=
 =?us-ascii?Q?h5i9f+8HRkdeKl5F9SqcD6NEHTtxKDa96W2x4acTGtTmopvBkzGi8Hbb3FQu?=
 =?us-ascii?Q?JSmMcCZLKzANcxR2CKP8DVCA2uJb6lysD4ILe7G4Vy0u5ZU11Ob4onNR5Uu3?=
 =?us-ascii?Q?mtd+YsnCT44ojxpWQtdAQR1kCovVCflbyk59ny8YeODJDaGB7ufavdPYW77n?=
 =?us-ascii?Q?VUEDQAff5J03Qp+jjuIlqo1SIO/22A1zfr6PZ0uVsmcyZvbbW3SBoLWb46tn?=
 =?us-ascii?Q?e90crA5zDqdaKOYMy4LOGsaaXLBH6WwkBtPkhFYLwwTVORh5rRnE?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6705b93b-6362-4dd2-7c3e-08df5cb3841a
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:03:39.9241
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2csEIXE90NyDlB/g2NvA26YMU94Z5za3ttXehELjvSwTFWyYXWWXV4nPpF/nUxYQbT7ayvY8Naf0ZdBcE+ego91ezS1So9f68Zp44DK79ulFD5FpuQ6MwJDnmwNJtcg2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB494131
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
v5 changes:
1. Rename NTMP_TBL_MAX_ID to NTMP_TBL_ID_NUM and improve its kernel-doc
2. Rebase patch 4 due to merge conflict
v4 link: https://lore.kernel.org/imx/20261215091831.3522881-1-wei.fang@oss.nxp.com/
v3 link: https://lore.kernel.org/imx/20261211061817.597311-1-wei.fang@oss.nxp.com/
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

 drivers/net/dsa/netc/netc_main.c              |  233 ++-
 drivers/net/dsa/netc/netc_ptp.c               |   28 +-
 drivers/net/dsa/netc/netc_switch.h            |    9 +-
 .../ethernet/freescale/enetc/enetc4_debugfs.c |   10 +-
 .../net/ethernet/freescale/enetc/enetc4_pf.c  |   19 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 1256 ++++++++++-------
 .../ethernet/freescale/enetc/ntmp_private.h   |  149 +-
 include/linux/fsl/ntmp.h                      |  215 ++-
 8 files changed, 1137 insertions(+), 782 deletions(-)

-- 
2.34.1


