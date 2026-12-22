Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA3A606A334
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 09:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aECE07Hb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtq9D2Wl6z2yMk;
	Tue, 22 Dec 2026 20:10:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797930640;
	cv=pass; b=X0IjLaSvz/LBynu61FznlHkZA1fZhN3vLzo51iJOH5skqL7tEqf0LmNe0T9bC+DuRHqU9/WkaQdfzBfAPWj63+6PAf48H4ore5LnNZcPR8Vqifei5V+ChR/u5E8q6NhTh4S2Yd/pevDeo6CWgMb/J8h5CiHcy6NjFUnI4aJpIk+i5GKnKMzMrJqTp9F7iKOXi1rjoo2DczYbFAnr8lVU/a02ZqiqBPN1PaLRF1Eh89SpV8jiNVyezai36OCwYRl0j8nXn6GSwY2ZJPg4lcHwC5UUlW/BBXaAXnsMbvyLVTYpGkbqcsOvdwVECszxvX9vvqnvKkKusvCYxgXuiIf/WQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797930640; c=relaxed/relaxed;
	bh=iPKypVkHhvcZC2BcuOrIkSR6SPTZibV0Ahe7Lj0iUrU=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=LZQo9e2qLu8948ksyvPmnW9558Ov0RcKfj5Kbe/V/D95rdWpAuhXBkFEvVlnH+qWMVZwjgnGFry5NOeAvpX70Thx5UhQNdlynkOra8VQryI/IY9TFhA8O7ms6Uxo0aCu20FMpZUMlW0D8MbXfGD7w8KMFFw/l398QlxyIAo5Y+cNaZMx3hYT3DJ7gJMAMDYIgxBiKPC8Ug6BkxHqKdtpL7uR8bjvH6HETcvL05l6FV0O2vzsDHfVtCzb5fScL/DIiwWv3rDeM1v210qetEQzapgoJZvuj/KFq1hBTxyhmOFQ+h/nBGGD7O5F6T+xhWcXYcXvtFVJVb0nDDXTqi13Lg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aECE07Hb; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aECE07Hb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazlp170120005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::5])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtq9B6zmVz2yHD
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 20:10:38 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wx/kipt1N0Tc4kMB5gQ+GrrWwYMp9PPFQUoWZwGoK97+fK9DsucAb35DNCG0RmO4aB8/6Y0ZtB5n3koU5WY7xohwED8IvbKFcudpC1nYM7a3rDLM+UgiNaYPxs/4/RR3FjArEb7u3LYoouoFGbSq6nwpznfIfJAHnIknI+NdTgfLFGofuD8n/4mWRaE/UC99in2RsLcEmtOuHftENNSUyNDanYw/y029/sHDgoL0d45vZphdaY85IOX/571ovV1BKut4ZqZVx7G9caTYthE1piT2lJd4mgPlSH3MEf6LKA+A1QeYFcNRwRvS5G61bhazugMeDLauSUG8rgfGSCpvlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iPKypVkHhvcZC2BcuOrIkSR6SPTZibV0Ahe7Lj0iUrU=;
 b=DLJUGhCdf4nIcX5aRjSO+G5891c8YtCILuadkPhoD3S0hDuI/QTXU2KDfKRbqHouzJxHgKe9TG77YNSG7mXhOw1WS0SJmMpXRxoEolAYnz7y7T+nzmXmHqyZI0bGGmf3AuUI0Fjztr76ptkC6zBIG7h9SKn2sjLBHkcT5Pk8sMLUO/9fSti2fQzBM1oeRzS7pIdTtyAFnaKGNwSDCfBz7jIuGja69LvMLMqBeQrCcsSIgeYhqiRZn2pqEXw7fAyB0Galhvz2/4l3Ff45XF9mATrbzKh+3OuS+tE5IhH3r40Vg+KCkANFR+dI0zM1JOuemQY3Osydfpm6hvw0ZbgLcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iPKypVkHhvcZC2BcuOrIkSR6SPTZibV0Ahe7Lj0iUrU=;
 b=aECE07HbFUphLi+Yp/N/6samKb9RmMikQ7XzX1q+HFnE8jJKpWg6bF19bzZvDNblvMw6EsFnTWgi/xcsfYZucms6v5bIeqVlWtrM8S+43jGAgoHrorza07Thpp/rwGlR0MhlhjyEwJWhoyy92FuvB7aATgs0boD8DnEmJnnzp3D9KX5dDnxrta6r/yZFeaGFlcyPyAejgjME22tZ2xsk/lw7tCsJzjMuG9OISWws4TBfVaIBL6WT33KnDlVR2CsFlVTLGnE5lwYpd/xHjoUtGnt4Z3ikdTM9/Mt8VjpUvxUel80J4ZHsoj4oDGw9cuNzdLde4/GUo/0b2OR3dLT6mg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by GV2PR04MB11636.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 09:10:18 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:10:18 +0000
From: shengjiu.wang@oss.nxp.com
To: Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Varka Bhadram <varkabhadram@gmail.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH] ASoC: fsl_asrc_dma: Unwind partial cyclic DMA setup
Date: Tue, 22 Dec 2026 17:11:35 +0800
Message-Id: <20261222091136.3683034-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0174.apcprd02.prod.outlook.com
 (2603:1096:4:181::14) To PAXPR04MB9351.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|GV2PR04MB11636:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3cb4f7bf-58e1-45d5-bc0b-5e060407423b
request-id: 16e69797-34ad-473b-207f-08df600b65d5
X-MS-Office365-Filtering-Correlation-Id: 16e69797-34ad-473b-207f-08df600b65d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|19092799006|56012099006|11063799006|6133799003|3023799007|921020|18002099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	I1koWl2JKvE2RHxB69AgsRGAvhah7CH0w3lYUNcvNbdha3666iYnFcjB3e6jYaMrIEVs3oWikQB4Jqvb0p40eaaQEejWSfUQe2sC+GSEQpQDjGGiD2yLuQr/uUjMwWXA0ydDDkLLrIM7kko3g9uzfPRsWLwa+20Tq16FbwA2gRMg3AxgZwj209NIcAOEvsbOO8WODfjEYpJrSUIwyKgBA+f4CeYKBhSHCxgvXrqXcu/NyK3klGiNERUu1lohU085YDXY9Srnz6K7che7lA1iLrv/yWHy2jQI6Z9zMfx+Q9VLfMElpTqyNjBqllXC6pB3abGJlebYC0M2v2M4HW2iv/DLyNSba1Sa9sZHWjKTL3DD/webcmAb9482Ra2VKZumLHREXhqGpx/o6VxBGlghE0RRPDnO49AZFTQJrzJCqYuktAneGvYXIsPWTd1QkjqdPYwl9NsoX5YX3JhUZvgb3+z5o3Ou86ZgtnCYwMpoJTdum0ZXWXjWyRNc2fqICMa2osps201YnrLU2ZFrYhc2t8QzjTd9X9q6ilsLH+yNpomWt6DomFZm6n+SR4i//qfzVdLpONQuJ9J8nzzSxKlvEIaICxOx57uVBRZ4pS9CBp98ME3cjefpgYp8mwHTVKPMf1ppaYRT4OehNfQsXSpwsiawqo88i8Jaf4+jAVM6sHDLufxZoOOnwuV0Jut+uoo4iPoz2YchkJFor1fwH2FVbw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(19092799006)(56012099006)(11063799006)(6133799003)(3023799007)(921020)(18002099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mH599+isAd3ExnhpfNFvz1U9B+F/n48Xyodbu4ozGlYARxy0vw/qRaChOVTY?=
 =?us-ascii?Q?p2+NWmSiNjYrTT7H9QDKYnvfXm6V6fXI2ldTfMqOOGXqSAJo+7t98D4QQFoy?=
 =?us-ascii?Q?InnncSh9vRyurRtqROKlPiVmR34wXszqJJQI2WHBc2sYn3nYUgH1v2HWn+cP?=
 =?us-ascii?Q?p3JRtK99nmPvucO0Sb1hSLc+yOKxEEDDw1+qKRtKl808EmN986LwWp00idi+?=
 =?us-ascii?Q?eX0wfGXhw5hAZ18sgy7i9kiatx3kZLUinwGxyH94GAfJlGGj8taO36Go7pDZ?=
 =?us-ascii?Q?CLy3dSkftLdwQtdwx9GBnuvbxXg5V1sqKpcedJKNrmJPG/TLHKJ9DctcXMuK?=
 =?us-ascii?Q?aWuy7u8tvIJ4Mb0Sz4LVE/ghMlRff25AY+xw3dLP8SoRjAmLsWT/jwTu4BgW?=
 =?us-ascii?Q?h/5TZ1GCiEO9VW6JKrICsKYEqtEenCKZCkSn5Rbtd9B5MedESljWSuvm9wX8?=
 =?us-ascii?Q?W3UZZKFqxnY+RerZW7IEqIrIwH6rWmrQsV+IiEgvwzgPGeg1O10wXrTd+pgW?=
 =?us-ascii?Q?FKKlRgh2l/HUSfAP2c61s9+VetHIcf3BJNHI7bxGrNqepIp/IrVOAxpeyOX7?=
 =?us-ascii?Q?p5y1HyO0wD1DhrwWTc+uiwybD2Ka1FxHwDB+3T1Ns+ieLFv0Kualesw+80ft?=
 =?us-ascii?Q?LsEzm+FRL5AHpnS7zuQLmbV+z898o5dyfWxfqeuhBcIlY3zkWAgGTLSaQ6/9?=
 =?us-ascii?Q?6F5Ve0YTTfuU4tCQ8WZooLJp7nyDswWZA2/lfLlyyRkTSse7RfeFfyFfGstI?=
 =?us-ascii?Q?zlH2Ye8FPKhx7ip4bffbGDvZ/9gfJ2ySBUPo6oih2ZyIrqU+ZDTNfa+VXvFZ?=
 =?us-ascii?Q?F+BeSJLoNKU+KuO1WvEUrgO/eIpkxYLMo8tfjo2dIpFsQlo2N8T/GFEWBQPO?=
 =?us-ascii?Q?nJwtltlQv0v3JthxChrTcnhSIlPdNpw1skOG8vwfwAmK221ZRcy60zGDwZJ1?=
 =?us-ascii?Q?uLvmqIV/quqGw3z5cO15uGssuLK+D9WQ1dZTLsevn6+6+twLgHeVEXdPQmKC?=
 =?us-ascii?Q?9eaIigsnU4zaysH1TcQe3F6m5WSSA6Hpg+6MXHMIPGKJ2jRieA6L/XdlL4et?=
 =?us-ascii?Q?qgABSkXqBvhGRMmDAXvTPqENVFfZN5ATMoIy0GZfzTPR2HzR0Slc9wBFktgQ?=
 =?us-ascii?Q?M1ZzT8TJpoWefcaD6uA1QHtbudcoGdQMBwoz/bjIVg1BLjw3TRh+Fy5G3L5T?=
 =?us-ascii?Q?LqjooeOtshTaqf84rQSnz6l7Y2uiOjO3ObyI7agbUNxuaGQ20F6Y3uVHcMI/?=
 =?us-ascii?Q?RUhaOHMmrveEz2qh9CnpOJ+lVhDRJJLqQCxGDNJfL6dgeq/GDbj/+lTXG4X3?=
 =?us-ascii?Q?lVtQrdeWXWCuK4hnUNhg1pbsPqDHHTHYSpy8u1FmBSQStejQ5ll2jYhTh4dB?=
 =?us-ascii?Q?fKr34L7z0T9I1+rI6fkWfxFH2o2J8wHxMtdeH8eBz7xVTZbD0YNzdlsF5Wie?=
 =?us-ascii?Q?dGVR29Op7PXVYQz7B4VHJ+gccnvXSJoMH+f4Fhl2y2dgUrEIC4OupxVVlxRS?=
 =?us-ascii?Q?bWPucX/BbzMKus7n0lL4DoLuVonRpo7KdYyOgaaa9BjoAPee6deBWYdQtfYX?=
 =?us-ascii?Q?jkXDE1ZVL5/jl4KzCHWedCpykh3ADGtyxpH0ek9FN0Xy1BFMTalOtoKMVsnN?=
 =?us-ascii?Q?8+ikoYH1HczvP3emFJJ5AoKUdF305Z6Zab02Iq42JSkZxnu77bCnAMT8Jbaa?=
 =?us-ascii?Q?orGUsBocPMyPUq53LAkYinCJmtVQ/VyALReFsqDEMPTzXN7F7bMwd4JqM6RQ?=
 =?us-ascii?Q?n0sWbA/arynYSbBql+7vY2fhA12Xl4oHtLx1b+eJxPtjDDS8Ka+2?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16e69797-34ad-473b-207f-08df600b65d5
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:10:18.0918
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iRW9qY6ovGW5/d5poqStqvkM7hyt1SDbepFDGb2g7vvzyCmbG7gPM3bNX+bwf1hqxvF6OH06ah1ZW449KAoPHxxDm9hhtBXJOTB2htom+vT6D1Iy0qDU91E/F8TXxRVC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11636
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shengjiu Wang <shengjiu.wang@nxp.com>

The Front-End cyclic descriptor is submitted before the Back-End
descriptor is prepared. If Back-End preparation fails, the Front-End
descriptor remains queued and a later retry can issue it. ASoC does
not call STOP on the component whose START failed, so the component
must unwind its own partial setup.

Check both submission results and clear the stored descriptor pointers
after submission. Cancel queued work with dmaengine_terminate_async()
because trigger callbacks may run in atomic context.

A direct START retry can bypass both prepare and sync_stop. Mark DMA
cleanup pending when unwinding partial setup and reject restart triggers
with -EBUSY until prepare or sync_stop synchronizes the channels.
Preserve the original setup error on the failed trigger.

Fixes: 3117bb3109dc ("ASoC: fsl_asrc: Add ASRC ASoC CPU DAI and platform drivers")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/fsl/fsl_asrc_common.h |  2 ++
 sound/soc/fsl/fsl_asrc_dma.c    | 43 ++++++++++++++++++++++++++++++---
 2 files changed, 42 insertions(+), 3 deletions(-)

diff --git a/sound/soc/fsl/fsl_asrc_common.h b/sound/soc/fsl/fsl_asrc_common.h
index 4e6b00cb5d63..d2be859c1ef0 100644
--- a/sound/soc/fsl/fsl_asrc_common.h
+++ b/sound/soc/fsl/fsl_asrc_common.h
@@ -53,6 +53,7 @@ struct fsl_asrc_m2m_cap {
  * @dma_data: private dma data
  * @pos: hardware pointer position
  * @req_dma_chan: flag to release dev_to_dev chan
+ * @dma_cleanup_pending: partial cyclic setup needs DMA synchronization
  * @dma_params: DMA parameters for transmit/receive channel
  * @private: pair private area
  * @complete: dma task complete
@@ -76,6 +77,7 @@ struct fsl_asrc_pair {
 	struct imx_dma_data dma_data;
 	unsigned int pos;
 	bool req_dma_chan;
+	bool dma_cleanup_pending;
 
 	struct snd_dmaengine_dai_dma_data dma_params;
 
diff --git a/sound/soc/fsl/fsl_asrc_dma.c b/sound/soc/fsl/fsl_asrc_dma.c
index 6e53f4c5af28..d01a6d195625 100644
--- a/sound/soc/fsl/fsl_asrc_dma.c
+++ b/sound/soc/fsl/fsl_asrc_dma.c
@@ -60,6 +60,7 @@ static int fsl_asrc_dma_prepare_and_submit(struct snd_pcm_substream *substream,
 	struct fsl_asrc_pair *pair = runtime->private_data;
 	struct device *dev = component->dev;
 	unsigned long flags = DMA_CTRL_ACK;
+	int ret;
 
 	/* Prepare and submit Front-End DMA channel */
 	if (!substream->runtime->no_period_wakeup)
@@ -78,19 +79,34 @@ static int fsl_asrc_dma_prepare_and_submit(struct snd_pcm_substream *substream,
 
 	dmaengine_desc_set_callback(pair->desc[!dir], fsl_asrc_dma_complete, NULL, substream);
 
-	dmaengine_submit(pair->desc[!dir]);
+	ret = dma_submit_error(dmaengine_submit(pair->desc[!dir]));
+	pair->desc[!dir] = NULL;
+	if (ret)
+		goto terminate_fe;
 
 	/* Prepare and submit Back-End DMA channel */
 	pair->desc[dir] = dmaengine_prep_dma_cyclic(
 			pair->dma_chan[dir], 0xffff, 64, 64, DMA_DEV_TO_DEV, 0);
 	if (!pair->desc[dir]) {
 		dev_err(dev, "failed to prepare slave DMA for Back-End\n");
-		return -ENOMEM;
+		ret = -ENOMEM;
+		goto terminate_fe;
 	}
 
-	dmaengine_submit(pair->desc[dir]);
+	ret = dma_submit_error(dmaengine_submit(pair->desc[dir]));
+	pair->desc[dir] = NULL;
+	if (ret) {
+		dmaengine_terminate_async(pair->dma_chan[dir]);
+		goto terminate_fe;
+	}
 
 	return 0;
+
+terminate_fe:
+	/* Trigger callbacks may run in atomic context. */
+	dmaengine_terminate_async(pair->dma_chan[!dir]);
+	WRITE_ONCE(pair->dma_cleanup_pending, true);
+	return ret;
 }
 
 static int fsl_asrc_dma_trigger(struct snd_soc_component *component,
@@ -104,6 +120,9 @@ static int fsl_asrc_dma_trigger(struct snd_soc_component *component,
 	case SNDRV_PCM_TRIGGER_START:
 	case SNDRV_PCM_TRIGGER_RESUME:
 	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
+		if (READ_ONCE(pair->dma_cleanup_pending))
+			return -EBUSY;
+
 		ret = fsl_asrc_dma_prepare_and_submit(substream, component);
 		if (ret)
 			return ret;
@@ -123,6 +142,21 @@ static int fsl_asrc_dma_trigger(struct snd_soc_component *component,
 	return 0;
 }
 
+static int fsl_asrc_dma_sync_stop(struct snd_soc_component *component,
+				  struct snd_pcm_substream *substream)
+{
+	struct fsl_asrc_pair *pair = substream->runtime->private_data;
+
+	if (pair->dma_chan[IN])
+		dmaengine_synchronize(pair->dma_chan[IN]);
+	if (pair->dma_chan[OUT])
+		dmaengine_synchronize(pair->dma_chan[OUT]);
+
+	WRITE_ONCE(pair->dma_cleanup_pending, false);
+
+	return 0;
+}
+
 static void fsl_asrc_dma_release_chans(struct fsl_asrc_pair *pair, u8 dir)
 {
 	if (pair->dma_chan[!dir])
@@ -554,6 +588,9 @@ struct snd_soc_component_driver fsl_asrc_component = {
 	.hw_params	= fsl_asrc_dma_hw_params,
 	.hw_free	= fsl_asrc_dma_hw_free,
 	.trigger	= fsl_asrc_dma_trigger,
+	/* Also synchronize partial setup after a failed trigger. */
+	.prepare	= fsl_asrc_dma_sync_stop,
+	.sync_stop	= fsl_asrc_dma_sync_stop,
 	.open		= fsl_asrc_dma_startup,
 	.close		= fsl_asrc_dma_shutdown,
 	.pointer	= fsl_asrc_dma_pcm_pointer,
-- 
2.34.1


