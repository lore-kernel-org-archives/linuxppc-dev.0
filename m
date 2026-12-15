Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F0B606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=M2u26+jX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWl61MzFz3c2v;
	Tue, 15 Dec 2026 20:21:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326498;
	cv=pass; b=lXHUHNbhPRU1tyWBhgLPN1AFuFJ0OGimYdmPXEJvV7mvB9p+IlcvrBWdU4gdkZ1d94WK5lU00Dvm1V4rfXU2XONVupNvFOIHxCh3M6EF+HRCQfo9H0x3RA5oep0Kep9uOww3gLpWFmDowcMByi4WKjYfU8HiXzOv4BcSTAM/WJXo82R0/bF/7qNyz6wLPlfWq1/6drHMO9XFRCuVIo27B50iTOamLbOYVaa+Ks2vgOtz8lFDhqJLBktCc8kD5HxARjyn+1nxOXBcvDo2zCiL/JZJNtpnnfwZm7QnJRqO+YEsRwxybvvLISXSzNiyRzPt9xKV8ak76lukKzIwIB1JYg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326498; c=relaxed/relaxed;
	bh=mRkok0Of83GK3SsGU897IWGimiwceKvxY11KW0KRuy0=;
	h=From:To:Cc:Subject:Date:Message-Id:Content-Type:MIME-Version; b=DnK/TNyiwR75Sf9IkjVhwRc737sbyIaZ/czqA3G1i386HTnk3IAwSYeaMU2yMU+D7rhOiJSm9MKSwpL5/VHNgsJHdIQ214t9eKqDwjmOgQJsDM08w+nu/st5/v6+ULJU1r3g8fQ0Ha9o8Om/kMdU9y7n2KYZcXTblBuMp/bqQa9fc0jgGjdx6drO+p9/gudbfIVkqxZ2/qe4cW362tTGRjq+bbz5v35upZKF15Eghf3mF28IUHfsySDS6AQTFTULFqHbX/OzZ5KxJYL5b6TVQeSZLsEgxyCET/TdUNLPO3kU53wH9AQPqCA4DWuK/RX8fPBMHDOuvF9cTf+3jyh2Sg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=M2u26+jX; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=M2u26+jX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=shengjiu.wang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWl529djz3c9G
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:21:37 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bezQCAvMgQN2pg/qtN/vP27Jr1d7XVEmUndjm2W3DT6ZBwUY5B//PVYUXF/iR33miq+Qaei0MQNsZ8V88O2ljUog+MREYBS70qQF4SSE2vZASwvr6UMMwuM1q1B+PCJj4VII7zQ+Ri8tVEaOkU4fKuaos1o4kHzn2gvSFC1bsKCyk83kidL6kg2zg1SStiVX3Xp2jog7US5gF3fWE4PoCVXwutKdl7GyXaDZQ1doELWNf+ISdRto2rVc7zfnxNQ2vIE5EGzd5UaZxFQlSn8KwCEapr2hdl5RRQuYj+f9x/JOAbibgnetj2KfRQifPOXZjLH1b9GA5ySZR67T0zu0qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mRkok0Of83GK3SsGU897IWGimiwceKvxY11KW0KRuy0=;
 b=rgbVovwVLOQcMIJFu+ZnCWMtQLxfxc9exROugPrZnqE0OFM1N5h7WxEqLGxOLEIHxZn+MjCgFRVwTJqiVJ9YVZQrUWIor0BVQ1fPhSJXC5S42WKMFazHcQ8I5gaZ1r0ONeVAL2hq//FB/Ju0VCrCURmuLrnZp6hJ7exMOg/aLRARmWo5mfxi6NMW50923epiWMjhALKHpy6if/zRbGg0aoF8lESR4r23w6ScxGWrTUH8OGlTJ1azYBROs2F86KUq2DR5rl+J0VZSWmMuBu+HpQi//dtPgBJytprtJJ44Wa7BGlb/RPQb4RI4GiWdbCbWLHFyR73MgxyHIDIMC+2m3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mRkok0Of83GK3SsGU897IWGimiwceKvxY11KW0KRuy0=;
 b=M2u26+jX39zgh8l1fC2W8yWCQPcP3qCXAZVKED6me+2QMPd8CJAtE6lc8T9BelBlzdABLrb7P9mIBplXt3O0ZA1Wk3u/KdYGAVuzPCu78xCv1HEFBMzVyHHBZrB7rA+HioCh23bKkzH141AP4cVNK4Y46iR0fUMVIhuLIE8DWFgqeuDQsGhM6jxelr8t1z1X+67khrWB4GRuRDt2VLzzIAKC9TLP0i4K0NfhL6IWVdAXKl5oj2KZ0Sf2izRVAwRWuLbwesPJmcf5F5ICUM3SZB0o5If0huup6hb+XKT3QH32kaGnoCaMEmM6C5SXkcniSMn1zz0f3a24XC1pyAZ39w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by AMBPR04MB057846.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:21:21 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:21:21 +0000
From: shengjiu.wang@oss.nxp.com
To: Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Adrian Alonso <adrian.alonso@nxp.com>,
	Mihai Serban <mihai.serban@nxp.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
Subject: [PATCH linux-next] ASoC: imx-card: Release DAI link node references on teardown
Date: Tue, 15 Dec 2026 17:23:16 +0800
Message-Id: <20261215092317.3027652-1-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SGAP274CA0012.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::24)
 To PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|AMBPR04MB057846:EE_
X-MS-PublicTrafficType: Email
client-request-id: e098fcfa-0e96-4050-a448-420c80506c73
request-id: 04c2515d-a23c-4747-06ae-08df5a8cc852
X-MS-Office365-Filtering-Correlation-Id: 04c2515d-a23c-4747-06ae-08df5a8cc852
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|23010399003|1800799024|366016|56012099006|11063799006|921020|18002099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pQ3nlVG6YcbDYLV2VAbrD3K1xuC++Fv9+WspZQ9GbdEaf6RMkTO2rw5py7vwMpudQTJh6azMqnxQaRBIPpMQ5uQzoLiSBvwUODztNqyoNRUUd1FFiHpM/9fEkrSXlaME8SNbDdq0tUAvKvmNNQUBHVIB3Rw9y7Db4mFpihNIPdmwyrJUPSjAvHOS787SRATL+laeSOPgbKLn/ikdQi8GRHAWjE8hID04bcyu8/O0GXrAE+U+bx8q/3YbkgWOayL9I3A7bm7vTKUKDJTimX9upE2UUHBkevpkHFlpoWOtRnC2JucquHcaZGtAO1EEinNctzZKJLqSpCJ005cjC0S8Kw3LBh8bcW3PsYW5P8hOmz4JOY5HBwtg/czkxj2/6KqsPdPIUTnb3fy9U3LPtrWkukWfcutE3XyN9+iTd2QZR3M4ZH2Gw2DNuMWwMy8Miy9H5slsuqDiMg3qJ5169TQhFRD/qWY6Kxxjsl6g9SgSlfQzrSfrd1saMbb/bcC6jwJlIjbp9OCWJ5UNspyZjB70Ygt38O2BnGfaK8F+hcrA/ZJ1ImMJWAwIXTkxcZzk5mg3j6xtDsNvqlsj52sRiAcJZe4Q2zKUgvHnxK+vsja6uHu/eeG217KVuS8/igyXUhWT0jqJw02JHL8cFqLYggDyDSxhDgYuEc/n9R7456AjkfDIeQDp+22yfnHH9Hfoyrc4Wzbf1LuHBKBd49pujy0tIQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(23010399003)(1800799024)(366016)(56012099006)(11063799006)(921020)(18002099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Jf48uVVncokQT6UGNeuUE7hOKe71YrLTA0N6XFCV7Nn7x/0dlh8yKOclv41O?=
 =?us-ascii?Q?a21FQsKunV6Mv9I2vB74+eJE6cVThB45BydmQ1OxnQJuoGkGGFYEJ/xUbHcq?=
 =?us-ascii?Q?nz7aAEKMpBwvL2ID8IicneElwbtVjKV24/YpWROUygKRqSlbSdimFlH4LQKX?=
 =?us-ascii?Q?DOwOjTlm0Uh6KKUtEGyOybvFKdCQX1qSX42FQIgvfsGGigeii/oo97mXVOXI?=
 =?us-ascii?Q?pONCr+kY/wTQZ56wUQyajaJTzXDS69is1etvJlJBcJujGy3sqDedExYYWbKR?=
 =?us-ascii?Q?VS9fvtOs+OAgXBOgQHy2bJgo1FhaMGsIU/buqbAUGuTeNiVOeKzNVZ6Q1w/w?=
 =?us-ascii?Q?BQAXghjwbON/zI+xXU2e0QQgJfob4sbAq6PpS+tb4pS34hbA2ofSEilZCT2+?=
 =?us-ascii?Q?BC2zAM6SQX2MBoSbYXkA1wpak7A8A0nNRI8NqhuPiwcB65xef4LAVsk82OEu?=
 =?us-ascii?Q?ntqjWVaLGZgQ83NUKEgKYzSc9Xonsdz5uCAS5GwIZYtOMw9Z/DAPLMdLJImZ?=
 =?us-ascii?Q?dQIV8lIYN8ggePL1mSAB3GgGqMnigkomTWgIk6BrBSLNUFNuf3U/CjCoZff4?=
 =?us-ascii?Q?BCQdNz0L7Ihlb0Rw6z12Vm6qEoqy9YmVaTeLZlkf8fn4wN2JLkl5pMF9/1/C?=
 =?us-ascii?Q?bylKrbRxNvQmh0WouJSkLdsRA3wB6SZ7k/sw9DdMN7ZZyM89i+gfckWIy2Nc?=
 =?us-ascii?Q?E44ET6o86jGrsdNBbTbsUArqxt/BQEye1aIeQIEm03VZ7FjzJgUkqyefZ8T2?=
 =?us-ascii?Q?iRFAChvSc7K8AKdQEMOXLqjZ24Hb5uZK/KHO759UCiJHXxoI9LsmAtOtNDJ8?=
 =?us-ascii?Q?QED4lz2nlsCKR1G8lhOilUPnyAG7HCzDT8kL4S4W9kKlDoG3v6yoZRYLu5pR?=
 =?us-ascii?Q?IsvbzH5NhBkOWV3JTzv1ZsqbFdQhn6Doh9y676OMD2RDBWZQ+uwmzVSY/RXY?=
 =?us-ascii?Q?fKsUCniIvjvGHeMlXHiLOMRXkakWrBel6IKKKA75RizqCjdeT4FDPiNT3q6N?=
 =?us-ascii?Q?yipDsus9nKYTPv6KTz1v0dB+uX8pOZVSljB4iy6ak2GUM3YYSZNpcysgQiFv?=
 =?us-ascii?Q?lBZN45KRgK+n5Du+dHRVPAWl9Z6lxeQOnv3prBiUvFfQScnyqsmE/wUsXHU7?=
 =?us-ascii?Q?1hs4ZQaXUe4T9bhS8T6+M0b5sfzz6VUanKqbOEDkjd2mofYC/TLZrHsvGT+S?=
 =?us-ascii?Q?qMhOTQgzzmnZlqoPG4VN1a0JVn9lFTwPYGe0h77bmMMf67Jnc1o3riWHoZZA?=
 =?us-ascii?Q?6nBXwdFUmZSu874LPC0eaGULfeCnHV34ZYVRet4TeON+RdLbbDTMxXG17ukO?=
 =?us-ascii?Q?CvJrGyUaV/s1TwgGiL0oaj1wmNQ212V6rGCjSEGSGfNhHWY4Hj834OABDoRe?=
 =?us-ascii?Q?IQeriSuJcgTEdt8liMN6SHiHSzXUjJDAbgydXIzvfIybYlVrPpfPrswqUa/T?=
 =?us-ascii?Q?tK1x8GOl6GsUPDQGNAUx2m6GwVi3Rt0wXiyXKvipsn6NN3IVLBTVZlEAL2vx?=
 =?us-ascii?Q?UiTYCGgSyc+LG7GLtxsxTxsNukHo+OPSnvknv+Kk49OBrBTJKhd/Pf3eyOcF?=
 =?us-ascii?Q?AdyevtAWcOA0q+nG/2zAyS68/EmKGXqcP3UvwVB+ykFu8TwAN87FdltMNFhq?=
 =?us-ascii?Q?TyGKxONa2a7HEkJcaFHEcyrue6YYC3x7C266dEb6T8DTP9OoEC8QfwHUNM/r?=
 =?us-ascii?Q?5Pp6/zuwvrVQydCDzmdK681AgnBjaG2k5Vs950HR5RlL8wWt/som7+bPk5Mo?=
 =?us-ascii?Q?TEvu86OraAB2DsNrcs/Qvbs7fgFf5AlpUFYJEKCh/qPonUocYTNz?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04c2515d-a23c-4747-06ae-08df5a8cc852
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:21:21.4276
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kWatzj4o0uOQXVXkf2h3g+d+LzDlS8JjEGNJJgMAoHFQS2F35j+Fl+dVsh6SCVIXTG8DE38SeCrd450nRF/q/8Mvy5sETJxiTbkLhWwPAYfiwR7d6ddN3iF81WkszoCv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB057846
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shengjiu Wang <shengjiu.wang@nxp.com>

The link parser acquires CPU and codec DAI node references, but only
releases its temporary child node references. The link references leak
on parse failure, later probe failure, and normal unbind.

Register managed cleanup immediately after acquiring each CPU or codec
reference set. This covers partially parsed links and deferred probe,
and releases the nodes after card unregistration but before the
component arrays are freed. The platform entry borrows the CPU node
and does not need a separate put.

Fixes: aa736700f42f ("ASoC: imx-card: Add imx-card machine driver")
Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 sound/soc/fsl/imx-card.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/sound/soc/fsl/imx-card.c b/sound/soc/fsl/imx-card.c
index 1f59b7e8892a..6a97b3887d5e 100644
--- a/sound/soc/fsl/imx-card.c
+++ b/sound/soc/fsl/imx-card.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 // Copyright 2017-2021 NXP
 
+#include <linux/device/devres.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/slab.h>
@@ -536,6 +537,16 @@ static int be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 	return 0;
 }
 
+static void imx_card_put_cpus(void *data)
+{
+	snd_soc_of_put_dai_link_cpus(data);
+}
+
+static void imx_card_put_codecs(void *data)
+{
+	snd_soc_of_put_dai_link_codecs(data);
+}
+
 static int imx_card_parse_of(struct imx_card_data *data)
 {
 	struct imx_card_plat_data *plat_data = data->plat_data;
@@ -613,6 +624,10 @@ static int imx_card_parse_of(struct imx_card_data *data)
 				      "%s: error getting cpu dai info\n", link->name);
 			goto err;
 		}
+		/* Release the node after card unregistration, before freeing dlc. */
+		ret = devm_add_action_or_reset(dev, imx_card_put_cpus, link);
+		if (ret)
+			goto err;
 
 		if (of_node_name_eq(args.np, "sai")) {
 			/* sai sysclk id */
@@ -649,6 +664,9 @@ static int imx_card_parse_of(struct imx_card_data *data)
 						link->name);
 				goto err;
 			}
+			ret = devm_add_action_or_reset(dev, imx_card_put_codecs, link);
+			if (ret)
+				goto err;
 
 			plat_data->num_codecs = link->num_codecs;
 
-- 
2.34.1


