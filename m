Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C23606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 07:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ob2dOEnD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jknGm3srLz2yjq;
	Wed, 09 Dec 2026 18:17:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796800656;
	cv=pass; b=nlu5eXQ41+l8P/QiimmTJATOrczKQdEAb+ZJlv9ymXRJg8lCw9WfrGrijczcfuIiLha1q3CQXnXpy10AOqTdiwrZMtHnov6/ckp4upaFY+w+FxsdqD8O8JMshEoHUx26qlpRBdcFFnPyet214a3R0P9d6xWtrEytb+y8zKm0aWd7c1FZcUBhqdaAY8XtozpB6W/S3Ni/tOBBLDb1t1TnmO374e6ExXdtLXszcjw26GP8OQP6DczSG1agx3/FSq4QZ0Qb0CkcKhfqNJsTRyCl6FvyyJLsQUvKcR+5q3dWF00CZNzQMMCEZ8g4PcjtUYFgFdefCiA2ZgZ13AhVt4H1lw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796800656; c=relaxed/relaxed;
	bh=Favy8xigv+XCMnndw/ub+unxAa1vwBZhRvROpUbcZ1U=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=gL+OStjMuZn9bmrHy+Q0Bq/8oaY7Tt1LqraaBcva/PA3rOYFfaBHL7G4b/497Deres3idZxZjXIvHKylhi5VHc3HXrt/tZwhmi7K7P0NwUXEhHiTiKsWcgKDIdqjVfXR1J21hn4Kbk40zVpVOwRktOTqZtBdwC3dKVE83IWAyLBJ752cdmhGvmj/neUSTNMdRXyFaboijti4hOg205iBpbDEdm3TupoYj/YN843K7uGp6HTe8dXVegAonp5u+guP3Etkaz33nerJTxDghINe2XxF67cdcZ7bh1zAj4jbpmKeN7LygT2C5Up2AtXT/RmHgpSI82gTux+Pa1rwbYVFeA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ob2dOEnD; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ob2dOEnD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jknGl2yYHz2yjV
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 18:17:35 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qqnFx85imJ6d0VDVKCMOJ3CkNl+4YzlBYL6skKWBJHlRG/aUPcFCsZvx6iOWbZKu8Xs+FrcnkVJYQdnQiIiIVVm3X2elxxEK8fkWwpvqzRT860MedltTTySZe5XqlV/ox0QYYwSVyP+W5iRLyzVWYtUxVD2GHfgMY2Dra+6MGnjvSIJMZk9rNd+VW0CvK9S6ufnXjrjsnzDeEluZS75zrs0t+EwbVx+WrKEKoD0weMiPePkuktKZRPok47VVkqEJwaKCvdOasVBClD8XgXbWYPgr0YWmFsSA5V2l5mn9DXrHuc1fNYRNW5fbGIKCFLBglMogiBUph3AxADDdrtcxDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Favy8xigv+XCMnndw/ub+unxAa1vwBZhRvROpUbcZ1U=;
 b=XGv1jQBZBg6E92GYn3TegyLXFNuzaBlhP6LXEtwzULKWjZZwNSD8++z/4V0lhT0241aQdOx+VHAKxtwyk83W8ipyh+HU72slbxz6a5Xy0tn2IroMLFMkyl/pjRfHLJdBRuO5H1vt0b9n90hlF80tr1tphJCLvdt7SrsdFjTLSkZpeazcFnYCi0VcG+MIWsGW21kdWVbLzG/rCbTTsBDOvi/XhBSLbjucw9rVx0hmiSSFAagfL6ggVjRgq4Kaqqn9jKshE1j7eQgGmeiSRDvepIFn8zRO4hlwuiJ5ebsdmG3b1KSdVy4MMRdBoENeg+4mUxyBh6moI+wnE8BCNKyxzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Favy8xigv+XCMnndw/ub+unxAa1vwBZhRvROpUbcZ1U=;
 b=ob2dOEnD0oqsLfZSDnDKMfvX6XS90DYCVAgy9/T8AZoEdCWWi9z4bWDAMFrh9XaQQtYuV756ej04MbYBFp6qJEDPEzrKk4tXdt8cDE1K+sRGiVWi43iGGLjmkJ8mDTL8InI2w6h6snpKPEGltWpEAgeV6tj1eTTh4Y5AU4bKTmpBzS6pn/2PLGu27roTwoZM2pyq8XQVWvMpoWCDL/Osj2dcbpiHvXpU+ZQDyQPtiKs/IUlAt/IepskRkOA0CF8uHqOemM5eYc/cbEXZ62UkwRh9umQ6Vlnmgr46rp3NCFacDohS984WVKIsy+nvv1EQ2Bl/nLBXKIGxSOgP3bpq8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by DB9PR04MB11660.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 07:17:17 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:17:17 +0000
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
Subject: [PATCH] ASoC: fsl_easrc: retain and release the firmware image
Date: Wed,  9 Dec 2026 15:18:53 +0800
Message-Id: <20261209071854.2456609-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SIAPR04CA0012.apcprd04.prod.outlook.com
 (2603:1096:4:28a::26) To PAXPR04MB9351.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|DB9PR04MB11660:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1c493fd9-ca61-4f84-96ed-f234a48b406f
request-id: 63bc79c0-db28-4e0d-824e-08df55c47458
X-MS-Office365-Filtering-Correlation-Id: 63bc79c0-db28-4e0d-824e-08df55c47458
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|23010399003|366016|376014|19092799006|921020|261026140227099003|56012099006|261022105027099003|261009223027099003|261021121427099003|261102123227099003|261022115727099003|261022075727099003|261028144727099003|18002099003|11063799006|6133799003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IeYxg2GI/EKupTKadkcR7kMX8gFVqlgxVqmba4x3f0wjUyhNTLh/i+UPt4RE/MHsB+Zf0XHKOj06K1F35vS4jIikPNygmq6kquNPuN2tgdhXvq8S6MBLT8ahflwRoRtzoJmAgkNoo2E6MA1n8jqcFFx0ByKS2ZNOM0T3NcSs2eHJ9+4WgkhFJk+BTip6vLwdR0cSxRZzPu5entoTUT2Kz0koLCyHvA5ADSiWafSjFEgcQUYc6QPEMwbyCboCPxXodV/0upigHjIyNlrhFKa1I8hhXWz78wN6ySiNNa+clPCqhQ6kJuuFi5K2wxUs4C7cH44RUFnoOoLi0L3szj5OqfTPiQ4PFCPZTINyyQbIcyA1mljPrW41QQqMQrKkYHIzB/Uwym1cWxQ6sMdnNnBD4SRSuUxGa6a6otkWJVU68RwSNNYG8nQ6FUYxYpbDSHlNj5ds0O+YQjXT8CEwEDTYllPzvPmMHcDNQ+cFizRiWGSox4arWE8i2/TkQkFWI5UHTTooHkpZRVvt+IpxD8Qn+4DJ8KlOCK7tV8PIjmHllo/c+ZmNh8l5E6KUDjurBQ/a96GPCU4g75YRCHmddB4gEsfOmgueU+9RiLSsbARgB8V7zuq+X4HKzgPF83kLNsMTcFRsSK/N4Li/kc1RlzfAG3QaxMD71rKujuvCl9NoCtAXlG5FP6t270jhYbIwWE9rEao3EVuf+NWtYpcF1DYeJA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(366016)(376014)(19092799006)(921020)(261026140227099003)(56012099006)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022115727099003)(261022075727099003)(261028144727099003)(18002099003)(11063799006)(6133799003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Sd0PhrPcTl92WAnOFXVPH2QxobShi6ZBzCc65xW5CrLXayZN78saO3uFv7Q1?=
 =?us-ascii?Q?QTRgeJI6vfzLJHhOixr0PGRv5QV3pFr/cn4T3+MG71Lyt5YPoC1AZyZcLo02?=
 =?us-ascii?Q?OqUM1nbqGa7vE5RK3zU/70hm4+LEpXMAA6AsKnz8mxEErave7kEUi+1wMaTm?=
 =?us-ascii?Q?/kI1jsp+wA8Tsg4p3fYN8knfzPnRFHn8oU55kxSjkTbXKw1IgIci1lOCDvsv?=
 =?us-ascii?Q?iewtA034bqBXWaOCWbeL/inr+BYmWa4L3mpCee4NAA+B8X2DrmpDwLHNSrVm?=
 =?us-ascii?Q?5oCEr2ZUpKjn18pCTu02ZHUq8EhBj3wxJqAw40jC1Nm9f9S2fbwFroPywdAD?=
 =?us-ascii?Q?r7qYPuBFdx+epPwKceS1cK63VhjteehcibAe551Ef9JFiTAksFg681AkGnbg?=
 =?us-ascii?Q?Xr8rT/RauWOHaPXwUU5xnXXKKJLA4yTqFyzh4vxb8dmHmS3LD+HaVmYHQ9Lg?=
 =?us-ascii?Q?VlgC+nWpmL6UyiVuDa/oV0+W4lEO4Yt9mGsgYbrZe/OdjC57Rml6Z1xCOTLQ?=
 =?us-ascii?Q?NWio8ECRt9aA0XJOBS8oyuaEB5irtGc29bCG+AeXd7WEiZc5Gu70Moc4zgXW?=
 =?us-ascii?Q?anBOAbIFgmP+OjfFvcYodXFhJuOajN8y15o47rzN2B9kyhwylcp9E+SCCdkc?=
 =?us-ascii?Q?F18OBrIKwedYRn4DOlYp/a1hPNs/ez5bGhwW4544J0TEJ7ouoPJeSxGiJpN0?=
 =?us-ascii?Q?88Y6DrS7Msc4E2KKe5PajRJ23HThVu6WIqKuZvjD3DpTjg8Wp+lPftSCGNoK?=
 =?us-ascii?Q?XGKDQEE+CufaNl7e6qm7uTSqCG8DKfVlp0gr8IlCZKKY309EApG0IT6C+zOQ?=
 =?us-ascii?Q?mPpEz1CZjysrYt0utifchNPG7VGcOn+uAYv0KDK4E8yEb2ZG1V9hQa2hiS1r?=
 =?us-ascii?Q?7GvTIrsHvC/b4VmZfOTUsbCtfKbjCkgdzPmK/6tuU0xC8X5G7eU16FJ/pQJS?=
 =?us-ascii?Q?+uabcJ6/XMpZ5YfGKJQGe427CeOrt9k9Zt4lsPz+k45ELfkoZIBguN9AGNEX?=
 =?us-ascii?Q?F+lAqlHK92d6rn1nUzT4ywxrummF6LEhFAoaQrkM11D4St9W2naTwFKaFGta?=
 =?us-ascii?Q?DcvZMtxFOHRR1QQJ+s1qf3Kry9SBIN/1a3G6c7tS3+R3igjyBXtez9X4UOVB?=
 =?us-ascii?Q?WBnq315fBS9T6FqL0j+9H8msLUG1/+EYUbhRBuhQTXdRIY2F+Se6he+AKXhX?=
 =?us-ascii?Q?ov5fjr0QfuR/1uDk/Lqbjn2877I9opGzYCB+RvYA6dd5mFB1VP0XWUwhNsiM?=
 =?us-ascii?Q?br6CXqrZaceWYejRj6p46n/tj0CgoIUm+iAycke4tcN/IkXdWhUJRDsDuAvi?=
 =?us-ascii?Q?+UEEATcfLZ4W+JwzJXHy0UmchQMA0f1VX0voGRJsE0Tzu2gnsKgD86k/r5VZ?=
 =?us-ascii?Q?0uaq0pXJwBXHWwDDFtge+jG88QLTqG7MW6y0NZUdWXrJ1OsI5BVg05XrvPV7?=
 =?us-ascii?Q?Gih523vfNz7DIbbwVuAr8ykKYzxCKOOwJ/unMiQ+p/1wVcQOPRWXFg8CsMIC?=
 =?us-ascii?Q?T2cwVKKca1HBObZQKwOFwWzW+liyFJEkpm8sXgC/EqSyfRj+o4MT8GB4yE6V?=
 =?us-ascii?Q?VMNr4H4tust6s8aBB/EErg59PKh9My0SNEb/5VTmOfl1iY9m21RApUmOZ2JJ?=
 =?us-ascii?Q?592GEdpnNVxgLdPON7jPEhJBAgpBGGfYmham8c4+HZKjqfcpnCbHWqKakPF6?=
 =?us-ascii?Q?A+LFwSD+MNI6iVC8Aut1WtHlVCMNOIIqI5UjREvFpCc1K7JiH7xROtT+L8G9?=
 =?us-ascii?Q?UWNJbYnKP8Cn96eRel3xcbWwWZTWat+NLpflL9XDDxd8si9BVlNr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63bc79c0-db28-4e0d-824e-08df55c47458
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:17:17.1319
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a5xkIHLHhpvvh5GTX1MMLQ8vApoDb9AYGNeGwOkqF0vwoR7hqydOmc/cruI/Hq6Fc9AVXG5WulGBs0xcy3VL3Kc84HkcSRtCQvKRFjlv2AhxGz+pWKi9YIbgPLgma3xq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB11660
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shengjiu Wang <shengjiu.wang@nxp.com>

Runtime suspend clears firmware_loaded, so each subsequent resume calls
fsl_easrc_get_firmware() and requests the firmware again. Overwriting
easrc_priv->fw leaks the previous firmware object and its reference to
the backing data. The driver also never releases the firmware on removal.

Request the firmware only if no image is retained, while continuing to
reload the hardware coefficients on resume. Keep the image alive across
suspend because the parsed tables and active contexts' coefficient
pointers refer into its data.

Register a devres action before component registration to release the
firmware on probe failure or removal, after the components have been
unregistered.

Fixes: 955ac624058f ("ASoC: fsl_easrc: Add EASRC ASoC CPU DAI drivers")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/fsl/fsl_easrc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index 36e519f384aa..5cd73d361996 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -1924,6 +1924,13 @@ static void fsl_easrc_dump_firmware(struct fsl_asrc *easrc)
 }
 #endif
 
+static void fsl_easrc_release_firmware(void *data)
+{
+	struct fsl_easrc_priv *easrc_priv = data;
+
+	release_firmware(easrc_priv->fw);
+}
+
 static int fsl_easrc_get_firmware(struct fsl_asrc *easrc)
 {
 	struct fsl_easrc_priv *easrc_priv;
@@ -1936,6 +1943,9 @@ static int fsl_easrc_get_firmware(struct fsl_asrc *easrc)
 		return -EINVAL;
 
 	easrc_priv = easrc->private;
+	if (easrc_priv->fw)
+		return 0;
+
 	fw_p = &easrc_priv->fw;
 
 	ret = request_firmware(fw_p, easrc_priv->fw_name, &easrc->pdev->dev);
@@ -2313,6 +2323,12 @@ static int fsl_easrc_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	/* Release firmware after the components have been unregistered. */
+	ret = devm_add_action_or_reset(dev, fsl_easrc_release_firmware,
+				       easrc_priv);
+	if (ret)
+		return ret;
+
 	platform_set_drvdata(pdev, easrc);
 	pm_runtime_enable(dev);
 
-- 
2.34.1


