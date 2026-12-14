Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C83A606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 08:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EeBRVgxm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jntGQ5FCbz2ySS;
	Mon, 14 Dec 2026 19:13:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::6" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797235982;
	cv=pass; b=BzPKih1M7kNujpEygytM1C/DZObstqj8p2hw7JxRPoijvAbMB9KV0tSS8weJayrzlgZdjxFU17n6uIxFIIjFkJhVtgkNQA6uPlblIJjHnxo1zmRGkn62rNvSZPGncfdoy1p8FJSbTbdIp7F0imbOCC/JTxl5fVF0uQhs0IXlIeFGcXShirGpVNyy9oSv/zZLII9sn6MJhbleq07bGfU6yIhQaKaUDxnCxXRnBML93o3GGUEb7hej8EA47Hizx4fXPTIEWkXKEL3yWqXFEnBIC/jaRRfQJGZkv+MKWU4YEvC2H4U56qQs4xVYLwKhG5C9tEzkj2m0+hL/Q+jf1y12ag==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797235982; c=relaxed/relaxed;
	bh=+o23s+1DhjpbxXJ/afUJwe9hNH1uTbGUgCXzvqf21nY=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=Sn8mZK0zk8usoY3NAI2lluFbipNS5Flq/FYiliLgl7WXUBlQCCnS8l56Q8ahfbdCyfjQoKrQDSbSlrM+z9PXfPOJ48YeigZow1Zw7OLg5b5qcXt8J6VBbZloUgqCDMR7ZxSHypFHkRVGlRS4P+DaNINCcIHJd6O4AZZTd3/Ke8GVaqqC2TziTr2qt03B38kknfy4n3VQZsx1JOsr68PA8luCOiL06WD364ANMKQ/xtBVKYC1xq0KG1UGBDneAscZ7AJy+JSlmFcyfpB0+46AF2wcipet4OId9ZsIlNUQ+bvXAmKLH0/b2kC4NkWScdB+ZYZgVc5+Y2F2cbuJ+T5OKQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EeBRVgxm; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EeBRVgxm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jntGP36nqz2yMn
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 19:13:01 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vchmEC9g9BlwCKzomm8FAYBk96DxZMtZnMRhdw5bijz5GA4uESL0+5voFlmOS/o3wzQMj6yA+M8UPYZGLoHez0b+y7Sn3TBMczrXDj5u+LYXCV2D/lN5tEyljuMn1SEaqYSzElMSPihB5F/aU9eeN5ZsxgL8I5DTCR2nZtzbxOTvvt9oUL4YRX4852fs6f32UvF8nRbaPBERIMFLpJ4OBsYWXpFoHf0FIkLo8VNEmQpFSSu2MMoiX56uA/x3Fgac02EyvHRT/rVTF2RmcB0sFeKpwM9RfQf7hCcDhLVaWAAAbUb2t0YAjuKz1hEPX/sinkGKsBvLSV0NsS3UnP6mjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+o23s+1DhjpbxXJ/afUJwe9hNH1uTbGUgCXzvqf21nY=;
 b=oNl9doZaKLaAtMpi/0lrLUTed8DisogE1zPPt6mhqTY5oB+HZuU6g6qlbfeqo6e3Xf5VxwxReaujlPoVooCkcsOmYy4r9+1sAOfC1zfzpOX8L1ezdaGJI1IfnkJdJeiRhRrfCRNo7w51CREsbAr4U09huie73d2I+x6sHrx0tFBHQ25pf6TP7jna8/4F4hoMhM9yyb08/Nand3O8iMz0xMBhfzXJxAaiDWFCgRUc7jrgFlxrLEe/HWNAoCCOyAgGF0HVGf48pqTqblpACnkPKDqs/vcQZ/0BsRooWPgQV5MWSxqGn6UKk9oSaYrIeKYOVTDrO8KRoZTVpslZppnt3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+o23s+1DhjpbxXJ/afUJwe9hNH1uTbGUgCXzvqf21nY=;
 b=EeBRVgxmQYEO13CaVG/KFK+funCHrdImoQTnuaGlduCeh3zpCXuMUDlQiyES8fl9ZjBbhVV36JZRxq3Cje0ri7VfTVJrFpmfmKSBGQex8HcbuMRmGQUnRKjjGcPVDveUVn9I8mo1EswmSEbGGu6ASt19wNii3TSOXKLnm/ay/Iv8y7mo4goR1Zrv3ZjjW37dvrWACy8p7RlGFrgRVzg3aVPcGVZrHThOdD6VQzqKrSSg0/Ipvl/i5s3fhPj7O2JsgiK5Y7966RYQ97pmEz+3JtB10aYl2mKajbUm7PW9bgVnlgtWeCCcIgDwm+puFr6Spq1zX8Pt6dF/KnhZaRPAJA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by PAXPR04MB8392.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 08:12:39 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 08:12:39 +0000
From: shengjiu.wang@oss.nxp.com
To: Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH] ASoC: fsl_xcvr: Set the eARC RX PLL rate based on sample rate
Date: Mon, 14 Dec 2026 16:14:34 +0800
Message-Id: <20261214081435.2822997-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0018.apcprd04.prod.outlook.com
 (2603:1096:4:197::9) To PAXPR04MB9351.eurprd04.prod.outlook.com
 (2603:10a6:102:2b6::17)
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|PAXPR04MB8392:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5401342b-3e64-4dec-b649-169a55438d04
request-id: d2f91d64-bb77-47f4-52f0-08df59ba04e6
X-MS-Office365-Filtering-Correlation-Id: d2f91d64-bb77-47f4-52f0-08df59ba04e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|7416014|376014|1800799024|11063799006|56012099006|261009223027099003|921020|18002099003|260925021911599003|260925022911599003|260925021311599003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1DZ8qkpq/UxuEozdGUlcZiszRuv+z8G87HRpq/LenVt9fFfsa6of589ErsWvJ+MulCvF4W25CQQYASo4pL9Kcqiv5HglcfdADnpxAoIxARYrhTiKG5gWrpQLduhGKs8mtXLkydHUOxC9v1EIxPxR3+UBQSJj0+/8Wy+1VXHzbdrbQ9fh2FZ8X16CeABTbP7pkyMGaxGn+nHGH9aTRVOu6sfGs7/Mo3QiIfSG9HDb8J/wstz5SVrjtOu98G1xQDcYX47UwTxm1OeBuf2Uzhz09OxAzkIhP38ymvBX0CrX6eyNKkYna4t3Uom/bGwa4QkeHrQ+GdVhp1e8LNFoSJzhpcoJAw/S9AKCRWB3ad+nX3rZ+FbmFJkolWJKma5/xTk7Pw8CiMLrsGgZAptaQc0fIIW02YCE3VrDY0PNkHEcc/zp4gzCRtRMaeUMZUpmAfJOkszAajt77Hq2FbGyjHxtNNhl9AnNy5DBrVQ03N0G+M2SIqAQp/JKyY+gMPpcr6Gn8tgPUtE+6d0hgtVHQYxSYllAUxjJOhRmTFDs4TjGzuWVArhnyUOHY/KUpI76EtabnVUfc7YcZ29HP3UpVfvnTGFt1KoeTLnfMg5esS8rlF6wNjAa2Foc9YkItGzsvccVHpit+1aKYFxyrNq15zXbmMpebP0ocXBKIpAua9IDgsmSPMiWO2x2cNGQgOfcVc7yiDpWPKgTLq9FQ0l9Qi/KzQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(7416014)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(921020)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021123027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?C+M3+occQDbjWIFYMHQ5cnbt5qw+DAz9O4heamWo2Syu4GR8BV92pnPfOfTF?=
 =?us-ascii?Q?Ap1DaSTpt96LW5gPnxo/W+aF4DscahQ9Nft9uUJNpM4NsIJZ3s0Nx/2LtT5H?=
 =?us-ascii?Q?sRW12S0AZofqRO42UYwhASxbeuTQhSwi6/bN2fw7E9lCCvGgCai5CsEuouvA?=
 =?us-ascii?Q?WcCkDIdgfebjceGE21xeQa2e1wM+YeXQ2UxxSMk5oI3Mrn9yiQus8NHgfevQ?=
 =?us-ascii?Q?Pt3fnwgo6PJqh4GaV6ZbdA4FjW6qP0NbFwwz1wd4C4JK1olNZEC0TMIURyN6?=
 =?us-ascii?Q?Ue5T78i1oin+XOZVgxVW5VvNkQFPH26VGwl0kO/cPVLbF1jV86QdUHMbUvvZ?=
 =?us-ascii?Q?c+vwHhO3vex4DiK0G1UI79O2peZXiF/Z/prwEmEEhJi5cxIbudDBXdTe3TUQ?=
 =?us-ascii?Q?bBtxrgz6vK1My2S+4TPckTyfDItnWgNaKNdkhyAwRosg6e2dL2lP0fw6RlmT?=
 =?us-ascii?Q?OpkUzcu74sT3842sPEh8QX4zniB6ip11n93AnDHuiwr34vgSZWzKW5tYB/0z?=
 =?us-ascii?Q?o/n3x/av4ZNRjijmDw6gMgSfi8JsKw+B0MF5SpZz8oA006RX/HpsSqDFLZa8?=
 =?us-ascii?Q?1ABhG6AERztG8BPmVCi6czrNVgLjbRw7mBwDIoZx/UK/fMC5L/479EfV4BcL?=
 =?us-ascii?Q?r9TZaQJx3V+5XCmARkYsZkrun0i3ImYf5fz8ivihsALsjDHDfrT/o7v0MWAg?=
 =?us-ascii?Q?vDdDmPVSLkid+z8lqZDE3w5GX11i1NAXX+4c/0eUv9SCUzv5AS3+w2Z99VM5?=
 =?us-ascii?Q?0hqijlcVSJA5CzEHDtdfV5R5DBeFfwy2v0Iz++WopMLkxNFqpKFxUkjXosVu?=
 =?us-ascii?Q?Il4yDS20syA9Xafdx58a2WSLxQxWd4ui7Ls0spOC+lg7eXex16Aef47eGpty?=
 =?us-ascii?Q?Rh9ov7c97Wd31DyqYEOG0jhHuZhKVKdauiny4Oxojq5fXL3ld2Q8I6gHLh39?=
 =?us-ascii?Q?iyKYlas5sCRLCI4ehl/ulR35wBhlfcIrL1dtTirHyLm91DsGZIUH7lUPckOh?=
 =?us-ascii?Q?+OoyZC3wmD+4pHYgghodcXB298vsRAqlUHbgUTcgf1Zrk1uwubTu3Y8C4dQZ?=
 =?us-ascii?Q?4GurA3oU79pCGaWLy40A3Dwm9LenAN/S+q8GzmxOU2AeAHpp7gp/2EX6/NFD?=
 =?us-ascii?Q?GMldpKlSda4zTgGu/ksdF1r13jtBJzCCtwiD1wUdfTiBlZ5fAjL+0XEENBAf?=
 =?us-ascii?Q?SYsmaQ/tzEvz8wG6ObSKXwbWYAqcY8bORLvbip8MJVPEz21HW6VwD6zgwZLp?=
 =?us-ascii?Q?i8x4iS3Pc2Ni4MejWA3VvWx+OehXjNrwiiQ5M62iJUFPEq9mjR0m3/Fezr2y?=
 =?us-ascii?Q?TX98U1uGvF2Soo5FqBRSkiTDpZB+cvSzeM3LNu7PYtuPYnD2Je3TcDUkZpbq?=
 =?us-ascii?Q?ti+aVwGfjlAr1mNTjQ6enkxedhA2OTPEwc86JUV/3NjbU5FtHsuOD9dCFVlf?=
 =?us-ascii?Q?g1ZqpP/lJJMvkWpQqpWbqI3qOTaGudJDUPd0sprRuS9iTjuf8PJf61wO3GDT?=
 =?us-ascii?Q?Ymtrafv4JZuhKKx3tod8QEH9zAtGXq/bsbJwf5XStTaDCmKdzqamXHB8wFRR?=
 =?us-ascii?Q?IArN0mzwuMWhQOjNQL4rewkwEfqMc1/0w90MXCsMtqKL6nfZBvQMkBPFla8g?=
 =?us-ascii?Q?IyHE4SX7xqdCY989kkfRWJHmHZrvJmY4ZFGCKZ9kShSvfNpsnMSaW9CJZneG?=
 =?us-ascii?Q?AF/acaQ6AXBV/jqF29xn6dAe2kIgMI/jhgfHk9SQ7v0a34A1p9s2VFT0uC+E?=
 =?us-ascii?Q?I5H+sHAq/zKCs2NDdBicOwVCV9NIfu1GkdQWhrgXCTOz3UKLV8xf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2f91d64-bb77-47f4-52f0-08df59ba04e6
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:12:39.4198
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /kCAzzkGV/l7Dw10QBxbH/GwFJjoyZghcA0YJtfluuR2TVJaYzBG7/JzCaQCen90NFCctB+QHnPQuN0M4fBfTDHt1ohnHTFSp8P8ZmGJTQM9D5DNftoVmuk3f3FZ0nVp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8392
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shengjiu Wang <shengjiu.wang@nxp.com>

Program the i.MX8MP eARC RX PLL during stream preparation. Select
652 MHz for 32 kHz capture and 1.3 GHz for all other sample rates.
The 652 MHz setting uses a 24 MHz reference clock and a multiplier
of 27 + 1/6.

Enable the differential receiver and common-mode circuitry for eARC RX
when configuring the PHY PLL. Use M0+ firmware that leaves eARC RX PLL
rate programming to the driver.

Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/fsl/fsl_xcvr.c | 24 +++++++++++++++++++++++-
 sound/soc/fsl/fsl_xcvr.h |  1 +
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/sound/soc/fsl/fsl_xcvr.c b/sound/soc/fsl/fsl_xcvr.c
index a65ce9b87495..7fc166ae2212 100644
--- a/sound/soc/fsl/fsl_xcvr.c
+++ b/sound/soc/fsl/fsl_xcvr.c
@@ -123,6 +123,7 @@ static const struct fsl_xcvr_pll_conf {
 	u32 fout; /* Fout = Fref*(MFI + MFN/MFD), Fref is 24MHz */
 } fsl_xcvr_pll_cfg[] = {
 	{ .mfi = 54, .mfn = 1,  .mfd = 6,   .fout = 1300000000, }, /* 1.3 GHz */
+	{ .mfi = 27, .mfn = 1,  .mfd = 6,   .fout = 652000000, },   /* eARC RX low sample rate */
 	{ .mfi = 32, .mfn = 96, .mfd = 125, .fout = 786432000, },  /* 8000 Hz */
 	{ .mfi = 30, .mfn = 66, .mfd = 625, .fout = 722534400, },  /* 11025 Hz */
 	{ .mfi = 29, .mfn = 1,  .mfd = 6,   .fout = 700000000, },  /* 700 MHz */
@@ -488,7 +489,7 @@ static int fsl_xcvr_en_phy_pll(struct fsl_xcvr *xcvr, u32 freq, bool tx)
 		return -EINVAL;
 	}
 
-	if (xcvr->mode == FSL_XCVR_MODE_EARC) { /* eARC mode */
+	if (xcvr->mode == FSL_XCVR_MODE_EARC && tx) { /* eARC TX */
 		/* PHY: CTRL_SET: TX_DIFF_OE, PHY_EN */
 		regmap_set_bits(xcvr->regmap_phy, FSL_XCVR_PHY_CTRL,
 				FSL_XCVR_PHY_CTRL_TSDIFF_OE |
@@ -496,6 +497,12 @@ static int fsl_xcvr_en_phy_pll(struct fsl_xcvr *xcvr, u32 freq, bool tx)
 		/* PHY: CTRL2_SET: EARC_TX_MODE */
 		regmap_set_bits(xcvr->regmap_phy, FSL_XCVR_PHY_CTRL2,
 				FSL_XCVR_PHY_CTRL2_EARC_TXMS);
+	} else if (xcvr->mode == FSL_XCVR_MODE_EARC) { /* eARC RX */
+		/* PHY: CTRL_SET: RX_DIFF_IE, RX_CM_EN, PHY_EN */
+		regmap_set_bits(xcvr->regmap_phy, FSL_XCVR_PHY_CTRL,
+				FSL_XCVR_PHY_CTRL_RX_DIFF_IE |
+				FSL_XCVR_PHY_CTRL_RX_CM_EN |
+				FSL_XCVR_PHY_CTRL_PHY_EN);
 	} else if (!tx) { /* SPDIF / ARC RX mode */
 		if (xcvr->mode == FSL_XCVR_MODE_SPDIF)
 			/* PHY: CTRL_SET: SPDIF_EN */
@@ -651,6 +658,21 @@ static int fsl_xcvr_prepare(struct snd_pcm_substream *substream,
 				dev_err(dai->dev, "Failed to clr TX_DPTH: %d\n", ret);
 				return ret;
 			}
+
+			/*
+			 * Program the eARC RX reference/CDR PLL from the
+			 * driver instead of relying on the M0+ firmware fixed 1.3 GHz.
+			 * A single fixed PLL mis-centers the CDR sampling window at
+			 * 32kHz sample rates and causes intermittent bit errors. Use a
+			 * lower PLL for 32kHz, 1.3 GHz otherwise.
+			 */
+			ret = fsl_xcvr_en_phy_pll(xcvr,
+						  (r == 32000) ? 652000000 : 1300000000,
+						  tx);
+			if (ret < 0) {
+				dev_err(dai->dev, "Failed to set eARC RX PLL: %d\n", ret);
+				return ret;
+			}
 		}
 
 		/* clear CMDC RESET */
diff --git a/sound/soc/fsl/fsl_xcvr.h b/sound/soc/fsl/fsl_xcvr.h
index 0cc7945b1d9f..ee95f8c1ef27 100644
--- a/sound/soc/fsl/fsl_xcvr.h
+++ b/sound/soc/fsl/fsl_xcvr.h
@@ -290,6 +290,7 @@
 
 #define FSL_XCVR_PHY_CTRL_PHY_EN		BIT(0)
 #define FSL_XCVR_PHY_CTRL_RX_CM_EN		BIT(1)
+#define FSL_XCVR_PHY_CTRL_RX_DIFF_IE		BIT(4)
 #define FSL_XCVR_PHY_CTRL_TSDIFF_OE		BIT(5)
 #define FSL_XCVR_PHY_CTRL_SPDIF_EN		BIT(8)
 #define FSL_XCVR_PHY_CTRL_ARC_MODE_SE_EN	BIT(9)
-- 
2.34.1


