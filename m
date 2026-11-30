Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C571606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 10:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GbZZUUSJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdKsJ0jYqz2xyB;
	Mon, 30 Nov 2026 21:25:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796034308;
	cv=pass; b=VE7hq7+qI811ujBWBQZQ9x6fJiayvtZQF2XJjGS6+Hw6SZQ3vqUNf6PVlLmN/BvN7ejF4hlz/Tu1ro/+1Z15msGZyCr286Q3hi1nHG7XSHQ7uxA46Mj6JyI2n+b8ZQnBgPJpXNxwAnDNgO1H2OJz7J/1CGDqKVDELLID16Kq4L0mZIlZb+DsQetCYSkJgxh3bOZpZrqzhANfSaPrUiRImATmlOvY+aVCONmFMw03WdaNS/3ZbRHw8eQNJcS9zHUQ1EtLjT85xNS53BwondgT4a/FhP3DuVjD1KtFnZ0SE3zvZMdEYtTdX8W1AP3K6gjmBYjhu6+BVObhEKgjZ7II0Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796034308; c=relaxed/relaxed;
	bh=iNCaZv+43aW1o01MkwxfED2atB/yp7Ic9/XFAwDGbHs=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=hdLVlxZPBuCNtDJ87rP60wRzlmGboYEnGkr+pFFo6RDxxuZ5N+7U0USiCuifJoTpxG9oICoQgcjnpTg1N1Qgfz1wMyvG/S7gsp0Eyzl0f756o9A7iCerHQhFJBXi7Y0IMQatkDhR8VUdeNJWj9EWfubohKu6ddu288ZPryw71IHd0jrxq8RB16J2g5zEjcQ8pDbxJbS3b+q9Od1JPXxLcPQL/WXPTmEB7uv0rpj5oYqxZjnrBvbODpKICO1vaDvAbquN8ulNg06pZPsjeCVjrwibOXIjHQGvHli46RMcdZQB8f8zxO3ECltQkwMMKQRoP2iWQvVWhPgBD/yTlQB4sw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GbZZUUSJ; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GbZZUUSJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdKsH2jGpz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 21:25:07 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sAAHkUFBUl3C48u6LAKNhjPmTWykU/6zmOdBEobbmsigGO/ROAUZOfurYp2bWfL1FSJFYsXGu2qiNDKBFl/cTrcCGzKFjMs2O2vMtybPVFa0CxPU/AECc4zZSPcmzAdcjOxmdkT3sNzvB1PWPlJwVhK47DJTO6VZKyHHsUfUf5T8zaICZw84MOSQGH6ouodlus1R4I2A/x6qbq1ENyVEwcxprEACszBTpd1cefW2CnkKHkQy20zw+Wom1kRybEzM97BIrjDBScUXjHf05hYGPlaxxt7dTEnq8ID6lHU83Yo553cwKkHSE0AkFzz2iNn/FFSGF4qlSsMD9v7aeHUu5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iNCaZv+43aW1o01MkwxfED2atB/yp7Ic9/XFAwDGbHs=;
 b=mvEFnmYJgx3v5+mZbSo/XA5hsGK5jJ5YE62gDkA8AzYvuIEjlqITwcIdOqEBPfhVxRSJxLYOeOzcE8wOPD8LUulIb+JG2wOkUvwG3wGjghCfyerjyGibcmBJjEbjVQRELBbxHIwmDxsfT8J07pi4c22Cm0PQnCoHxNo/kOi/KPgs5cBQKp+gKJhU7BBIlIAzLP/wWnItaSC5JHEiB6AXXv7hGEkdpMtdVPfiStXHzKZpf/vjsq+u85TLnTGwL9tZ3XDdGpzQxkB0CkED1wj83xQ8zfkiND5IVPkCrEVDbBeTBbR8P6ZubN6DggCtGVCiLJrM7DsTGogoMLWhgiMAgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iNCaZv+43aW1o01MkwxfED2atB/yp7Ic9/XFAwDGbHs=;
 b=GbZZUUSJIelViWbJHQG/V/Qn6f5ZdO9DTXxn7UnGFK4p4jXSK320Ug/ASVUiUTBwcLNdHcYSStQ8WJAzf9mndizjmhCel/FlFF333P5Y9oG3NvZNobmLM8el5JPE0WEoXrETZU9Aqn8rwlRofP4QvONBSoDGMWsbLJch0GxlQgKKy/ur95amYnWv4g1xIPMMoqDCvLI6V6nsgd4vMCjoBeJ/1j5GUj+pzYeYwFQ8Ri2rtjUYoS1nJCADhkFGbrvCUOGapIh59Zf6+/NZXskSiMP+qhVNsKdr8DqQamp4Qke8Li83EEa+uxCERhjX7g61UwHQ9zgpvTwn7kl64kz6bQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com (2603:10a6:20b:4e7::9)
 by PAWPR04MB10029.eurprd04.prod.outlook.com (2603:10a6:102:380::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:24:50 +0000
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0]) by AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:24:50 +0000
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
Subject: [PATCH] ASoC: fsl_easrc: select prefilter stage when restoring coefficients
Date: Mon, 30 Nov 2026 18:27:11 +0800
Message-Id: <20261130102711.1855818-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SIAPR04CA0001.apcprd04.prod.outlook.com
 (2603:1096:4:28a::30) To AS4PR04MB9362.eurprd04.prod.outlook.com
 (2603:10a6:20b:4e7::9)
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
X-MS-TrafficTypeDiagnostic: AS4PR04MB9362:EE_|PAWPR04MB10029:EE_
X-MS-Office365-Filtering-Correlation-Id: e254dd4b-c651-4fec-3c0d-08df4ecc2a02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|376014|7416014|6133799003|18002099003|921020|11063799006|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	usDO6vB18hSODJwniAlrpeeHz8Dqkz1Pq6bnG2JLBJhhD+I1w7lrRWPQ0j+UqeE1npVtfNhhrqJv2WnYrxul6HPFPeWuwRXEtBd4b630PDKjOKErgeSKnRXY0sniRyeSH+FrLOjx6gSevUX8Sp59oSHZvjDXZpEEAgrYjkRqyGPsnmRnR13JSBerhLKjhhK4lRZ8RkH+136gI7NnwrXwostDEFofWd5M9JpeFaFRtj3/AULk0c4eWSKpYPEXcp7io8kCDGZ4Hd4cYHNiyzTiFteCP81CiaWgIxo9prm8ZZTSyHfVGnHPRDn7hhjgVbiPJZi+zqLDVkEWxtxvfZNU3y9xjGyyq7mQ4pE8US0ZoS/Gr0IVyGyAgdckNS7kMvZJbJrh7/BKQsCv9aQFk04hSrdDsIEL9UiFTY8MvTtiShAfQ2lxOQSfo8gcHd+6+nB4v0Lzwf5Jm/zX/ABp0prVvtyeX0lhpHsfvWPUE0bc6uefbxSMOJWfPk74D+mpCP01n8z160aAaSYBrliwOr/KQoBSNVrOYbA+Vot4Udkm6B9KNu+HCwKLJzMuJeH1TBm1Ffi2lOyeD2YtTHM+CRrsSRNHdc9Jgf4gLbeACzm1gQPRyhw0OJQ9FrIoePQMH/4G1SLoyp5swNwN2Jma6z/0hwaLdCe0uQY972T1knwZsnBhqb++t1a2Vwnx6/M7qsnjDJjRrPERxM/mFF9c5Q0yzg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS4PR04MB9362.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(376014)(7416014)(6133799003)(18002099003)(921020)(11063799006)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Kv42E2m7gO3UYYJYo6YNeEZbjaV6qqrdzzbLzqYu9N3gJw9oyUE9IVvxNJSp?=
 =?us-ascii?Q?WVmCJBNldkTyluK638jtL7DC+FD+S6RYOwSt5eTuW7tR2jUSVBCN3ANnEUQB?=
 =?us-ascii?Q?+WbXFiSOwzG9h1cVgy5eLCEXNBKHIdAZoi1fRP35I2zTJxmCU1JaGDNrzu+7?=
 =?us-ascii?Q?PfjnmYKZSGgQ4rgf9dMLE0OZ085ocxWVdX3Wi55f16AoqGnXl/6GjGqYvI3l?=
 =?us-ascii?Q?aDAnIcmbYFpV1o06VYK8wstaoFo8psBGvcyN9MRX5nRqob93MJQ0ThVTl9r2?=
 =?us-ascii?Q?MTBkEBA3HI1rY1MLWF8B2GvDPHp9HkjsajBnLWUhT5PcZM3915lUXuIg9nXJ?=
 =?us-ascii?Q?rsVBo+9USnZYy8K7l+XeQcAzp/1TbWb8/vx1UvbphxDeiI5S1X5fSpKde20X?=
 =?us-ascii?Q?ZMb6lCjHud0rxXbAN0zQbuGoVqwDQMHjWsIiK92UiT0xlwYuTVsAoELPDFlQ?=
 =?us-ascii?Q?TuQ4Lce5CXFUtXw6ZCxyt69h7EwNKmxhxYJtR4mUG9BixDVn9qsplpmjX8iA?=
 =?us-ascii?Q?uAWIeFQLpQmtVryaE1koiUjPbFfxbrOraLFw4wkZIR0ZpfmiqNIEG135v2bz?=
 =?us-ascii?Q?NbzhkcyoFRHLh0qlCl/bobrl3k9APJFhbQYZPULHFqFERhJC0XeWMwrYunci?=
 =?us-ascii?Q?GJmmlU//Qw6O1fjtB8t62vQiyp7YV6giDRSkzZ6/GF8kcBrWzGg/nb7SC1cw?=
 =?us-ascii?Q?NBDi8sMNLeAL8tearGVYbWzmEhTzqRKYXBt/hkxJBUMKytyyHnqQF9p6y+nH?=
 =?us-ascii?Q?MsPcHx0iwqUdS+IlRA1DKzEtuBfCceVsMnH7KTa6zc7lccc4Ku+0x2RuXJKu?=
 =?us-ascii?Q?CG7wyaxS+JcoAfjK2CqPJq5Hgra/05l+FBEHv8JsD1FXPGduwMP1NIql2qJv?=
 =?us-ascii?Q?S5VdHhvlNvrBWaGRStZ+pzV4jEb78Jt+qZnfFjYSZ6qCMSKpj2glUOiGMfdl?=
 =?us-ascii?Q?CEsVSiw0UaRKXskzIu87l9E80zJCaHHMuSHhNs2tA0t4R6yQbV1QJNyuW/+m?=
 =?us-ascii?Q?UVEJA9zdfkI0NQH7OuHX9ZeVZwpXw7F3j+sjgzWomc54KY+IWNNbTidKeALJ?=
 =?us-ascii?Q?V0SRlT6OjFio6CcAZaYsTMO5MB0dn514axMJlwFrLa7B6/ZY1o+nWMZezzUq?=
 =?us-ascii?Q?XOUGSC1x36mkz5bPwVnyBve6Snh6DpOf9XURVfjx577t3UWQiDnpgnnAKgP8?=
 =?us-ascii?Q?eIJoBDVF1DzWa8x4qvLMuJ/2wY2bV8kFOlsyE2zU6x/kKRUBqWHvGxr06I53?=
 =?us-ascii?Q?x6AaL8Fb7qb2fq03YaFQt3y9cfvMcYtLq9FxQ5p3UarmZEzO7Ktzi/vCCFko?=
 =?us-ascii?Q?IM/roxEvZz8C2s7pRqnIYK7ko/EvUZOtfnRRAz7nUBSWdUSYh0nGOhj+kjF5?=
 =?us-ascii?Q?IxkF/9Kkmz+85qGd87QgiZTeUEW4BLdgxAdnGKAN2y9mdmT/8G6HvxFBBqrr?=
 =?us-ascii?Q?MmTIKWlwcKhlMqxNSuVisr+057Sm8tKhw8WYdiWSEkdLFF5HoF3z7ZXjugOF?=
 =?us-ascii?Q?VOEQ/hAqFb/BrVOgmXjul7V7Gff+AUrKTVEH9cim6oPtAn4i5sWnr8EzDtyu?=
 =?us-ascii?Q?FlGgQiP4LLX2SSxzLat6ZZ9whY6Jq37DMsqAT/TwSPpgLahYJbXquHZlexk4?=
 =?us-ascii?Q?btK5p0vIyk0qIbBrm/ljJ998b/WdxEQWxDtnSI2Xah8X/J/PTrPnYp1pdl4Y?=
 =?us-ascii?Q?llKp/OzHATVGoJn7Ui0pX/L71Ky5GVRYXithzgx02p9x4jfvf9sWrGMbpOqS?=
 =?us-ascii?Q?D9UMUBPGUQ52BQHUrDBXVU41sRFx6BLK2WxwvqS7SsXayzL16R+/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e254dd4b-c651-4fec-3c0d-08df4ecc2a02
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9362.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:24:50.0099
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O+rjRxp7ZQPZVr68a1GaQk3iIgxCOnYJ/VpzPuJ61yNp7wOYOkmmkXwdSDGS+hRTWvClVxEQ/ICTbsUHWfou1oaohbcJMXx/ChYJzO9YFXy3qZF9C0tbuME8uHoaiZ+p
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB10029
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shengjiu Wang <shengjiu.wang@nxp.com>

The prefilter coefficient write stage selector is restored from the
register cache during runtime resume. For a two-stage prefilter, its
cached value selects stage 2, as left by fsl_easrc_prefilter_config().

The resume path reloads both stages without updating the selector, so
the stage 1 coefficients are written to stage 2 and stage 1 is not
restored correctly. Resetting the coefficient write pointer does not
change the selected stage.

Explicitly select the destination stage before each coefficient reload,
matching the initial prefilter configuration sequence. Check the selector
write errors through the existing resume error path.

Fixes: 955ac624058f ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/fsl/fsl_easrc.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index b7a429170794..f8da492beb82 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -2420,6 +2420,13 @@ static int fsl_easrc_runtime_resume(struct device *dev)
 		    % ctx_priv->in_params.sample_rate != 0)
 			ctx_priv->out_missed_sample += 1;
 
+		ret = regmap_update_bits(easrc->regmap, REG_EASRC_CCE1(i),
+					 EASRC_CCE1_COEF_WS_MASK,
+					 EASRC_PF_ST1_COEFF_WR <<
+					 EASRC_CCE1_COEF_WS_SHIFT);
+		if (ret)
+			goto disable_mem_clk;
+
 		ret = fsl_easrc_write_pf_coeff_mem(easrc, i,
 						   ctx_priv->st1_coeff,
 						   ctx_priv->st1_num_taps,
@@ -2427,6 +2434,13 @@ static int fsl_easrc_runtime_resume(struct device *dev)
 		if (ret)
 			goto disable_mem_clk;
 
+		ret = regmap_update_bits(easrc->regmap, REG_EASRC_CCE1(i),
+					 EASRC_CCE1_COEF_WS_MASK,
+					 EASRC_PF_ST2_COEFF_WR <<
+					 EASRC_CCE1_COEF_WS_SHIFT);
+		if (ret)
+			goto disable_mem_clk;
+
 		ret = fsl_easrc_write_pf_coeff_mem(easrc, i,
 						   ctx_priv->st2_coeff,
 						   ctx_priv->st2_num_taps,
-- 
2.34.1


