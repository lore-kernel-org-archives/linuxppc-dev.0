Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15C6606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 02:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WGNIgmjm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdkzx0Jyjz2yD3;
	Tue, 01 Dec 2026 13:17:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20a::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796091436;
	cv=pass; b=AWRBNnbRzwSy+rv/pfU2BK+vRDuP007kYkFnb9gsmBwjgOnM9jwQFX5UKnQsmd+6Jz5NggPdAO4451RmDH6FHSIeyDZTuD2+xQie+ffDXd22KYXS8RzY9GFCwmPq9QnImhONCKkCChjLIoz09BaTpL4bB4cf+UKN3CzHlDtpC6l2a8ZblV+98rf3GMOXsqcAYu2zCgsF8+t9BQmnf8ppZakTRP2A2bYVahM5AcHm4EryE5rg0GBIoxpLdh0sVNT8Juw5ONyTY9CoQfjYiyJwW/zA8dJax8LurkUvglyLGWPf/X2yY0JktmISK3RlzdCs/h0FQNuCxNRsBUIyiD+wlA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796091436; c=relaxed/relaxed;
	bh=6bTwvFyz03AE+MX8ii8cVa2mdJ/7BxlL8BhoWCFT97A=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=nMrS6XXh8r6HEnOCH/oIFMXYZcthkNcsJKay3lc9YzksQu+bxja4PV8DB+bcTlfOtLj0owz9MoHT0HVeJPMVNFBu/ghKgMgm2PcrJ5ZGsHs727be9UCEk9hXRBV8CxT3tveNMrIV2eodNXmTr4AawcLgLO/eUsJLak/36MJs04cjhEVHW+hNW7/JStvqoiiwGALRTlsiW8IP93tWu3ZrC/Ehct14Z+nOqKe3LEGh06KjL9VLKuu54L+VGPeCdFT5N7zZOn1ITkXYg4I7MXBIUnhV7FTN2ZMPvD4RS17tj5yGS1NwBjAypuka9K6Qtq1dapI2Lj1CQHjeDjrEHr9p/w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WGNIgmjm; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WGNIgmjm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20a::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdkzv5b00z2yCP
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 13:17:15 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mckYW8XLL8nyR46z1OZc94RO+VtvIKaBuhsKek9co61OvYqvEkRP78wjz6kNG7zXU9gNv5u7472UHnEJjrLZE/sezHi8siz/dkpKdw+I0G7b/fz1kTiyfbTzn8f85RuI4oVqCmHbe5U6sNB+r/4wwh25ImDxsc8MnPKBrq7THndF+5IKXM7j4UJoQDF6W5w0W+mAUKlj/GT8ft5WSYAmO7PMqnY4pjgAPXxYuEwItwTjML2iUtxnI74G9hzxYL2GwDBNNn00QVhvhgBi3q+sQjhIMEjHtEF3hAvpL+FZcf5wAe/a7l8mkFxjvaiEn+1RemhGFjS2IKJUQz22lzGRVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6bTwvFyz03AE+MX8ii8cVa2mdJ/7BxlL8BhoWCFT97A=;
 b=S2ESmblerz5nrCLiyfUO5EhKc6yfrSMPS0KbXZf6KBzAdyP9VIqFu3zgLDaJyZSVgnV+T8Jw1UfI8r50qrTXrggvY/gWQHdz5Qu3oCjB+p98qCKKwa+pN4YtLhdnzuucld7Njhj54JH6FS3El1efHpwoEK3xVaHB1rN2LMe7TZVhdPNMcaxn+mC4yYO3DoIkiZZ0nKOMty1My77LvxeDTHAV82UV8wuic+yrDuqHd0EPl+bzliHcfy0BofUz+P+XZf+ORNPJEqNmXt3sbZw8hdA+w7dDILaayPpmihPVW4bQxmi9+uHLKN+34iCRucieJ1zZ6Tq73sFEc94l2C9jpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6bTwvFyz03AE+MX8ii8cVa2mdJ/7BxlL8BhoWCFT97A=;
 b=WGNIgmjmUbVKQDBW/K5cM7iFtGtzxYaSN48EBuhJ3NSs616QL3+NARR7EtWTnTtgBR4nCoOsNoTuxP0kTNk6aZdm20PGXhjqBjtb6+XHMrUI/9Ia7vOMdqcpxRyW1tiIZnmxGLIs4R2afq3G4CnluV6pZjqhczIzF9K5RUUvEfgE3DQ4yLGS+TAkrR42qS74EZAb8szWObVubzGG2xv7rNcaLBZ59SJSwNlcFqzpMLnFd4sgLs8w3c9ng4ivWI8kOIxhCTsINWogg41amoTFfwGKcSSoJoTddWjK4djf0+7EhFc8rGfgfpxmMcUBhYJtRJNZ5DqPQHmeZJh/4UiK/Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by AM9PR04MB8939.eurprd04.prod.outlook.com (2603:10a6:20b:40a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 02:16:57 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 02:16:57 +0000
From: shengjiu.wang@oss.nxp.com
To: Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cosmin-Gabriel Samoila <cosmin.samoila@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH] ASoC: fsl_easrc: reset prefilter exponent adjustments
Date: Tue,  1 Dec 2026 10:16:32 +0800
Message-Id: <20261201021633.1869880-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0012.apcprd03.prod.outlook.com
 (2603:1096:4:297::12) To PAXPR04MB9351.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|AM9PR04MB8939:EE_
X-MS-Office365-Filtering-Correlation-Id: c8ef6fa3-78b2-43c5-a05a-08df4f512c97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|18002099003|921020|56012099006|261026121527099003|10067099003|261028144727099003|261021121427099003|261022075727099003|261102123227099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	AQ+flf15janoWU8jl2qPpEvEAtAkFPnLiI1Fg35j9z2NQISKU8paAG82BWQTf9QraroXlQsiV3K2TajvhUhkqsB8pwmc8LDA+KRzaJ73Ype5VMTBJ0+34hD4ZFpvOXTtxzQrKfotCOKicY/ed20QPH1dns7kCA1d6WMa66SRBvcLjcWMl+M9YfHpdikgICeuQV2JhJM6ZiKgEkI2Zt6yx3wtRzEWrSXTPuuGhaUgZRy1jqMJs/QCkl71ptH5+H3cZfxKZkuNmqAv/l0DBOMMROWeiFT/D8moYVwMVMR50v3Sb9zzn/O/fJ3VN+8YOjquy+nX9nrfd/CQHNNUlK7uFi8yRBfqxXuVhxsklUk92qmosN2arToaqbzyABglfugHVGCxJbS48TIzhrbJl7759YCWTpzEtJSvwdWn04Y+sTYOfHKPFk6ybvsHOmssVxwiZ4R95I4MUgbfqzNmHFb+mLoJm8j0Y2EdIdtSOXcGefbU7U0GYimH28zKMYb4SU0PXulDpz+roArEVq2s8f5Ovc5RmszFN2Y5nHrCTdR0BOvoGRHrEN/PZuafa6r9OkHuw5KifP8Vbn1bOy4QqCWrs8nL2ZwmIENPbRcwWWvMzqPu1uEZMEW/pGa/pLatVsYaEMym2Nr3gnO9iVuiaCN7m0e3gL3PQBvIMjcstTaznQKQ5Kn8FY5DZyuo5Gp1d4j0DYkd9EkfKVasihlQksz8BQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR04MB9351.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(921020)(56012099006)(261026121527099003)(10067099003)(261028144727099003)(261021121427099003)(261022075727099003)(261102123227099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HTlzcsF0Gyzds2Yc2J3lMgMYJg709Pb2ngEe6J25PJva7IdNnNF7WIFu9Mz/?=
 =?us-ascii?Q?YxTtSzt5wMQGnlyqtabBGpn4ao3xSp8zaxzGl8kDokUxt2hsivTf8zPrEtPR?=
 =?us-ascii?Q?2+VEyHV7b/Km7vh/uX6DEv+1SZsAcOqRGlJ3RwMPPK2npD8EHtZWmkS6zF3b?=
 =?us-ascii?Q?5P5Km2fW0QSETsXFqUgwMTBqaIhEpEMN2UaPb/qKFwdEi89wFWqiRJr1BkX0?=
 =?us-ascii?Q?jqFshv4M85tVvkdlRNXGy/78eyVvDHmolzFPulFGkcuRfSXjovMlKej0zeSl?=
 =?us-ascii?Q?Gw9WrjkdXmgbvMkxbiIg32iqZYD60Hdpb86pw6v8mgI8dLBV/5uHxUDbFpzA?=
 =?us-ascii?Q?LSUy6NSY98I7a5efViHDjx64zTUhaapT0cOL1jGhSFR94Ev9CoXZPb3xIwlU?=
 =?us-ascii?Q?UV1NuujRWxsETGDkTYcm7a1gPuTXmIpeFrLU0OlQhyRnUaiKcZxeO94sAxoY?=
 =?us-ascii?Q?epFtEjeYmN6gZAZaUbzTzVLLAZ4Lgl2v+jJMz4YnUIbjPNym0RBuu9W300hw?=
 =?us-ascii?Q?AOvmAaXFwwo9XM/3BKXei4YhqB9J2olzOaKeP+vT/YMnvghq79UO//6RbvYt?=
 =?us-ascii?Q?m7xSjKxAmuN95AW2HnU6b0IrMRNVr6xW9qSRPI5G1uhCoEOpPK6cUi28eNOX?=
 =?us-ascii?Q?UFAUjG138wxp+uG9juRPmApSGWXneDkOtTiqbmdZUqPJhJtzkuIWNSpSG65T?=
 =?us-ascii?Q?C5ai3bpM2D09ooqUU2MMwisaOedOPtoTSluqQ6oJOw8wUbJ4KblGK+R0Bx6d?=
 =?us-ascii?Q?DK4JoG/YO1HTzt2f2cp52wKVYwg3y9lfGQtW9NkcFFSRZQhgNDM9FUpxW532?=
 =?us-ascii?Q?iM4tAqMfhGtE6b4F/1i5Eneto8JZbBSWtchn128aSUZ/LJ0+zYyp94QIr4PH?=
 =?us-ascii?Q?DoLPh+2LyckZXSeUN89KkPXzgYMeY1moolgtOZeKiNseeu7NUDEiBHKj4xJ2?=
 =?us-ascii?Q?2wXfY5602Hh6QwoHRvW/b3OHP39fzDwBqKo55hwp1a7lSpS/M8BA3m4fu76z?=
 =?us-ascii?Q?FPRcsER43fJ56iOVJEvZWjq+aml2EF+ry72tE1zIlsM1bjAtH5qeJ/f0sM5J?=
 =?us-ascii?Q?E+BkJXrD9e2Rg1V4P3DiBTZCUlVLucJrK0ETg5zxIkjfAJ/CPTTTwN86zvcl?=
 =?us-ascii?Q?RnK8NhPqyIcDwHiyIDTDkmIW5tt6EJVQfcJzyxnvD20RLeR2e24j/mWHZg2Q?=
 =?us-ascii?Q?258tOZ4UtpRpn9wCiE+4gmQQvuXh+XqdcOIBSSp5q7+6A7yzZlvduQ5tggAa?=
 =?us-ascii?Q?Ar34LnkDLQhwgfqfjwj0i1tBdFz4ycIOBgX8H/4Ht92URoAMOb6KSBMA6ppd?=
 =?us-ascii?Q?JwUCCsytDs2tllM3nIgQ9upPM7mRlCyTdVaBjPdnkTqYLbrXiVMNM1cNeW/b?=
 =?us-ascii?Q?o+QJulvwUV569Q/M/syqJqilMLzn0dzkRJP8FPWr3weHVCF0ftYOH1RgQNjO?=
 =?us-ascii?Q?MZqJssMWQ1YpMFFt6hYf7H1YXF3i+Er2BqSrpieWkWFlijM8/VkRXbx51hdj?=
 =?us-ascii?Q?Us52tIR6Hcppdva6nkwODSgJFqZp+9NWeEWXQF5jT624WXeFayz2RU97UuC6?=
 =?us-ascii?Q?N2ctpoxhBqapRoTTEgThrcgREM4jwx9bWZRBWCvReFWpog+SRnm0+C0C7oep?=
 =?us-ascii?Q?3fa0GhjBnqkmHrJLYCvptNL5+OaRxHxuKzDs3D4kAMDwiOc5OLwxcq158AVE?=
 =?us-ascii?Q?YEGktsSxoK3N9Fx37sMUxosRYVvssZdusziECtpMl12Sd2KBJNeJWidf1et3?=
 =?us-ascii?Q?tDM0BtQODx+pbzPmQeaa0p4zsQeDCNgTTapBmJvgmk6NBLbF3Iip?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8ef6fa3-78b2-43c5-a05a-08df4f512c97
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:16:57.2875
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /5KBFgoACcohcrM+5rFSdAUn3hiTk2oSZinNcm4jV0b9IfNts606HODaRjEHi1bFTraFjA3cYg+w//sM4lCkwjbQ+hIfVgbFWAuAdul7u4RBdcH7SUA+7qfefi8KUeAY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8939
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shengjiu Wang <shengjiu.wang@nxp.com>

The context private data persists for the lifetime of an open substream,
but fsl_easrc_prefilter_config() does not reset the prefilter exponent
adjustments when hw_params reconfigures it.

Repeated integer-to-float configurations therefore accumulate negative
adjustments, while configurations that no longer need format scaling
retain the previous adjustments. Changing between single-stage and
two-stage prefilters can also leave an adjustment on the wrong stage.
This incorrectly scales the prefilter coefficients and can eventually
cause coefficient normalization to fail with -EINVAL.

Reset both stage adjustments before deriving them from the current rates
and formats, so each configuration is independent of the previous one.

Fixes: 955ac624058f ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/fsl/fsl_easrc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index f8da492beb82..7aea67622314 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -564,6 +564,8 @@ static int fsl_easrc_prefilter_config(struct fsl_asrc *easrc,
 
 	ctx_priv->st1_num_taps = 0;
 	ctx_priv->st2_num_taps = 0;
+	ctx_priv->st1_addexp = 0;
+	ctx_priv->st2_addexp = 0;
 
 	regmap_write(easrc->regmap, REG_EASRC_CCE1(ctx_id), 0);
 	regmap_write(easrc->regmap, REG_EASRC_CCE2(ctx_id), 0);
-- 
2.34.1


