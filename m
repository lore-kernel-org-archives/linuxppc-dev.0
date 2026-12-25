Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30257606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 08:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=e/vJSuTO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwdwX6Qctz2ySH;
	Fri, 25 Dec 2026 19:21:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798186860;
	cv=pass; b=P16H4M+wgr2q6j5jKvtJM8Ygj2mmWUjH3xJLsM7vNCJW3fkQEFViviOE4zMkpOS7rhKtbXU7gzZEsnVYwxIEgyg9ZzvBuCOthflhbqTMwYuY6siAlAaho8RfqCcXumeQjEWMVhmyXs2Scox7+8H0SsCApidsDh5dF3YbPFqJ/YjlVDYr7AL+mOioeXEKxyy+5o+PiMdDb+tdnT7ICxmDbAzGXmRyRJgFamVUzTzXCdyIrzvRhJMLt0aHxy8u1g42ao7T7ZjHZ+2wqmW/YLqGrKvSSXsbYz6jffo3jD97uROxrzVxwtZBCmHD1aDgtoCvZnXuB+twIk5n4XsTTVWy2Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798186860; c=relaxed/relaxed;
	bh=kjRsRGs4J5M18PBbr/Xsj9uItMjgRzVZKLXRpEOblIc=;
	h=From:Date:Subject:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:MIME-Version; b=gfRJmtwXkk1AxlJF4VwhVJ0cU75JyYXWkvc4SRcjgxdfcCdltlxoiVTDvXMmzomOhCRuuz2sJZ8wjRTGnfbOxxgvW2HPVJihsfbHoX+/yoZ3AcIj7Lm8KhatiM/7rBjZEwd+35xIF93/M1OSGR4XnbJoomZ29Ss76pcKeoXltuwJG/upgLwURyuCPEe1LbhVjfvB8IZo0/uITkUAYHYmf+RnqNmG9okc8NbaihHBIXPK7rn2B3CPpGpIBZWbEuUyO3qwySs9r75e9DOMRswxrJst95x7nSA8e+1dqtDpc0dP7Pklup4Vl71HAAgbnCTE+flBxWLgbDdIlyVkFa+R6g==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=e/vJSuTO; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=e/vJSuTO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwdwW4cLZz2y7p
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 19:20:59 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QlQ5jzafo2E6q6dCbmwRjKgDtp583Bt/Q2sWHGyIrzoxg9pGKMLEGHi6DB/2oguALT+G+FrXLbszm/ajS877eNllmM74qcK7sfXUHkdi0/7ujnExBi6VopiTzSrVxsfLTJa/9qYXVwgBZ+ThM+04s5pc2V9DyS/1PnwZ2MjWFJj0xMAd0YBeb2qatmblSkjp8+DZ89mRt/xax+ehXZRlmmZs5OjMVihbSPSiIr/p5s4imBvV3myxLCZWb4rfJj7NpgE+0CsTOnz9+uHteup653+K9SZZR7WUg0YjlSvZI2B/YKkMxsBd8wHqPZxvyrZxAeP3gjoERvhg2ooncrG1kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kjRsRGs4J5M18PBbr/Xsj9uItMjgRzVZKLXRpEOblIc=;
 b=Aeq2fDuuQHxIvyOGFgINGPQ7DZ8sgEL+svrb5DsgCnOxegcfhvAdcoq3Er0YyN932VnBheXNubZSM/8ACOrwJIw7kqNrPeNWO9EeWOwlb15lTj+UUCHRuMXBSMHi+AlnM5n4kqjZymO52rFQ58iiOEcmZZuQMgYz9bRUzazSBQfi4X7NG5Yz6qLpaC0KlETIsFyAYWunPXr6JzXLFxXPnPojqm9mZ/UgH7oxKAxpcSfJ4/tWADOkdoyyA5yW/1LdekmmPU0AC4aHpQLuOJGHtZXiX19WB1Ib5QsCDrF7CLY6EYq/rL0+ShS9/+v9eRxQ/HDuMXdMdjn24bpGEGxFjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kjRsRGs4J5M18PBbr/Xsj9uItMjgRzVZKLXRpEOblIc=;
 b=e/vJSuTOgD5qTlpvvpyRqb4iY91ZED9lZVsBC0xDeXMtnDrwJOZB2CW2ClCF+z3SkMutKkqup8sbDc0KUKMR01NSAlgFCA5JOpLUKETRsL7M5RA+AgXayYsSSqg3En1UFA3z+nryav30dhitCcqeu4aa3qhVBnle0upSmMVsTiO/Do+SC+MC48Qvz90Ykar1i9KbuER2e4HpY/rQYj8jF/FZY+eNz8dPENBQCh8CNMPlAAz41KPevaLfZ8JlqQGpWx6pQozdh0q4QjihyxoNZ2+I7igyUWgjhdhG1EAeelEelvjZuc+uJoTMXSNxqzxScuF4k9+OXKvqcbvsrjdniQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by VE1PR04MB7437.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 25 Dec 2026 08:20:42 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%3]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 08:20:42 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Fri, 25 Dec 2026 17:19:59 +0900
Subject: [PATCH 4/8] ASoC: generic: Separate jack GPIO acquisition from
 card binding
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-for-next-v1-4-2fb051092f4e@nxp.com>
References: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
In-Reply-To: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Chancel Liu <chancel.liu@nxp.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: SE2P216CA0098.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c2::11) To GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20)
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
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|VE1PR04MB7437:EE_
X-MS-PublicTrafficType: Email
client-request-id: e4f74167-2c57-4ba9-b714-dc03b31cddbf
request-id: 74bbdc5e-7f70-4c0c-902f-08df625ff759
X-MS-Office365-Filtering-Correlation-Id: 74bbdc5e-7f70-4c0c-902f-08df625ff759
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|261223233116899003|23010399003|366016|7416014|376014|18002099003|22082099003|921020|10067099003|261026140227099003|261021123027099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261102130727099003|261102123227099003|261026121527099003|261028144727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	TQZDUnPVJSVY9Rw/KVDmwgNYvIvGos5SwJguzYKioO3xO304W8RjClGJeyQv9Q8K+3wG/Q6sOooukF3ibCGU6dkfHWYVZFN6C+18FwAYgvluDYt29aRzDfn4fi8Fmi9LP8WEZDNMjjMbhKBkbcjvBT7bITWr+cYysGmAimiBNaboWX1sHn4BrSp5WVzQmc8xtAm7f6Z5XPYB2MRhLApLN6Uo2FtDth/5GcTk9PQWs7VcJq3J1MjJ/qlwfkK9O5M6LBDMzKFERgXOpub6vpIHwnSaaHsj6EqaLmxnBlWYHlRXc36uDSWT6wR1KbsZqchiN8tdeHOqyorfbiEyZk8TJcpQ2sIrlTEDBs8ceUx5eqvq9uYiqbF678ruXxGQ/NqqbuOWXYcxLBp8jXD2Gg1FJUCpAqx11reu9gU/cRcOHvslFpsRAVgmfM7hcN3BNLJ8RNjnPwUpFGCK8F+oF0IuY2jPNhg+EZjqPqWDH3jcomjto1GTErBetKp2MupBBDFM0rnH2jgD/CNw0eZDeC/kMUL3NZxsfEBz7dnKrioN3NkGXHiMqJy4MVoZnw5Cw0+9eE9BqDqmSBrCC60N5yxBpgKYVl97ZnowD1hE0FDOxbKXjvAiteT8tuUDFEinEhXs0JjDrPam1dXRjYgqSwzHSmiNF/Xm3TeGRjhuFioUovC4cxP9sWjkL40vrUqc7sXa5tvthADQxmnM2lq+80uyVQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(261223233116899003)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(921020)(10067099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102130727099003)(261102123227099003)(261026121527099003)(261028144727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UkI5V1czSEN2cis3R3V5MzFJaXVITXBWY2E3YkQzSWoyVVBWeTkvN3hxZFZL?=
 =?utf-8?B?cDU2TlAyT0NQWGNabldpdldUM0xFWkMxU1FOb2hPcTliVFFUY1gzSjM3RVhx?=
 =?utf-8?B?NkhLSFNKWVhTY1pTQjdCb3labjd6NmZhcWJSdDhjdWhkVjUrb1ZEUS9UdHhU?=
 =?utf-8?B?YzVqdVl5OUdISmc1cnFHUWZTNVFZTW1WY2RVQWxUV2taTHlyUnVBSnhURWNJ?=
 =?utf-8?B?VEJVcExqdllBMzFrUWJra1V0UDJWL0o2dkxScVdWVHdXZUVNelI4MHpDRnhY?=
 =?utf-8?B?amk0dzBBbHNlOFhwSHd4SFMxQWdxbHpRTkEvRHhodGZiWWlnZ2h2bDdoZTdk?=
 =?utf-8?B?by9IczRPcHplKzAzOURRNWV1b09XYUlOQmZaNytlL2l2TWpRNWRwRFMvZ0pP?=
 =?utf-8?B?azdOOTdRNG1QRTRhQ1hrSS9JazhBeFdsTEUzYjNVbTQ3T0UrQzR0WGNsdUlj?=
 =?utf-8?B?bzE4RlJySHNqNEM1eE0yQVMvYmhNMURXYTM5UWNVTHVObzFPL1VNVjF3eVVo?=
 =?utf-8?B?VTg5amJ0VGRuQ0ZGQWdCRm51WS8rbHoxbENTVEdsSUs4STJHZFZYZ01rTFFJ?=
 =?utf-8?B?MkEzZmNpVG96S1pmM0RiVEo5azAzS2VScFpLd3VuTk15dHRCcUhGd2wwYjN1?=
 =?utf-8?B?ZE9BUDljR1RaaHF2aE12cWlOQ0NveVQrTUZuQ0hPNkg4c2VPYzhxSWVjYVFw?=
 =?utf-8?B?eThQNTN5cTlHRTQ0V3cvcFpWcjhhRXhvZ2J2Tk9sVk5vd2ZnR2FMZWc2VDFW?=
 =?utf-8?B?TEUzMGlEcU9OSjhVTGY2UmVLV0g1NzZEeldGRldKTEh3ZE5RRFZsSGp5b1ls?=
 =?utf-8?B?ekF0bmg2UG4wbXJnY1o3RndhRkplOVpxZmNBNzZwMkN1Tnh4eDB6bGhkcEZY?=
 =?utf-8?B?WFNjWFVwbGkwR3Bjb29sdExKb3Q1ZS9MYjArcXptaTJRWDFsYjlvWU5wWGxU?=
 =?utf-8?B?SkJ0dVNJRXBrMWc2TjNTTzlpbk83QndJRHAxdEl1VFhtbEdvTE0zNDltZUdC?=
 =?utf-8?B?Yk9ySEdDREpvK3B0RWhieVBoVzg4YTBkMzdqSkp5cU1TQ1VCbGRtS2JxK1hQ?=
 =?utf-8?B?dVp5NEZBQ01wTDVxaHY3dlF1VENEK1JjQnpWT2ZvTmhCYldaUGNORFZlcWtD?=
 =?utf-8?B?Y0JUREdTSUlEMnBMT0tsS1FzaklSRmhqNjI3Z1lJSUpNV1pBWGVmM1J1Snh6?=
 =?utf-8?B?eDUxclVRMTZ2Z0RwYW02bFo0WXpldVk5REJSTWlxMEhQYVJ3Tjd2TXdIc3E4?=
 =?utf-8?B?SUNlMWIvcWZTMDdjaGtiS2xVcEgvQndhQkMvems0ZXQ4VzB3ekZyTEVDa3Bs?=
 =?utf-8?B?YXhkd2lrN0FXcUk3UjZXNVMzOWlxOXB3K1gxTEVJU3FlZXQ0UExHQXJCRDRl?=
 =?utf-8?B?eTNYY3RQMHVsQlNZczdIRWJzN2x2OHd6YS9INm9icXZMVFdaQ1FRUC81SmRY?=
 =?utf-8?B?cCsxb2xqYnlNcEpjVHVtVElwYjBqVDduZG8zMTlqemhpSE0xeTREV0ptTFBo?=
 =?utf-8?B?MStVeVZRSWhEdElUcmN5NFRiNWh6MFBhRm5RV3VKWGcrZVhGRW14UTY0Y0VD?=
 =?utf-8?B?QnBsNmMrTEJGQWRLMDdnUEpOeWQ0SDMxSE5RVkVCckI4S1JKUzRhNkdLY3gy?=
 =?utf-8?B?ZkZnSjZqbW9VMVhQVm16b3BReHltZkEvbGRsWFJjSWNDRXRXMU5ydm9zaTQx?=
 =?utf-8?B?L3NLanArejlTZ1ZEMk9FK2xmMEtXdEUwUDFvYWRFT1BjVkh1RllIaldzQjdM?=
 =?utf-8?B?L2dWZ01ZaHFrdTJqRklYK0pJOHpkUHQvUjNkZFFjbjFIUE96cU54aGczbkx0?=
 =?utf-8?B?NzlSOTRQRkY2TGIzczJySzlJN29DZ3orRWZEcUhmOUtReVZOZlZWN2hjdzdM?=
 =?utf-8?B?NmEvaHVuSngxMXVNVG85T1FGd3piZm1VSVZjQVgra2RCQWRPL3pHYUNCMmIx?=
 =?utf-8?B?TjBPb2NaQXF3Uk5hZUZsbUx1bVJjM1VKMU1EenRMWUJLZ3BhQlhscmRPcVVo?=
 =?utf-8?B?cFVBWnZ0QkI0UkVHdjJ0ZGl5QSs2NEtLdTFYN1BXOG8yUEZJUmhZODdtS29v?=
 =?utf-8?B?Y0plaVc0ajNFQkd3Yy9QWlNyb1BnQytMVHVFVit0Q3BaUXlhcldFbE53OTlw?=
 =?utf-8?B?Q1R0WW1IN2pLVkYxYXFzREdOSkxCRHhYdVB4M2tqVUMyK0llbWJ2V0p3YWtV?=
 =?utf-8?B?MEx5aTMrU292cG5oY1dJRC9tcENlRmpkVWt2YThFRUVJMG9lNERua01QQTdK?=
 =?utf-8?B?OHNub21paFdrazBzVVZBTGw0bE96ZWxBQlhkVXlNaWFqenIxWFdmL3hnazRE?=
 =?utf-8?B?Q1dYaEZNYWZHWFlyaUlRaDFSRDFiTmpDTHNmNEJkeFZnMFlrclVZT2xMeW91?=
 =?utf-8?Q?6LMYje6BjepJEvUnO61bDEYuL+QA0KzGJ+DPA?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74bbdc5e-7f70-4c0c-902f-08df625ff759
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 08:20:42.2848
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H64r2RClIdtdRMyp8CIwn1hIByMA1kLes5INvgwZZu2xVo9xp3f8+SY5W0ANZWQDwLhAVo2959nah+CEsWS+Xen1sfEl1332Xnhm10QL4ngMUvlr1sHFmjWNjBTQDV+B
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR04MB7437
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chancel Liu <chancel.liu@nxp.com>

simple_util_init_jack() acquires the GPIO and starts jack detection
during card binding. GPIO probe deferral is therefore handled by
ASoC rather than the driver core. Binding the GPIO provider does
not, by itself, trigger an ASoC card bind retry. If card binding
fails after GPIO setup, the GPIO can also remain claimed while
the machine device stays bound, causing -EBUSY on a later retry.

Acquire the optional GPIOs in machine probe so -EPROBE_DEFER
reaches the driver core. Start detection during card binding and
stop it before DAPM teardown, including on bind rollback. Keep
the GPIO descriptors owned by the machine device across rebinds.

Install the cleanup hook in the shared graph parsers so it also covers
Tegra audio-graph and the graph-card2 custom sample.

Propagate -EPROBE_DEFER from GPIO-to-IRQ mapping. For other mapping
errors, warn, release the descriptor and skip optional jack detection
rather than fail card probe.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 include/sound/simple_card_utils.h     |  7 ++-
 sound/soc/generic/audio-graph-card.c  | 10 ++++-
 sound/soc/generic/audio-graph-card2.c | 10 ++++-
 sound/soc/generic/simple-card-utils.c | 82 +++++++++++++++++++++++++++++++----
 sound/soc/generic/simple-card.c       | 24 +++++-----
 5 files changed, 109 insertions(+), 24 deletions(-)

diff --git a/include/sound/simple_card_utils.h b/include/sound/simple_card_utils.h
index 68faec56970e..49696b0507a0 100644
--- a/include/sound/simple_card_utils.h
+++ b/include/sound/simple_card_utils.h
@@ -219,6 +219,11 @@ static inline int simple_util_parse_aux_devs(struct simple_util_priv *priv, char
 int simple_util_init_jack(struct snd_soc_card *card,
 			       struct simple_util_jack *sjack,
 			       int is_hp, char *prefix, char *pin);
+int simple_util_get_jack_gpio(struct device *dev, struct simple_util_jack *sjack,
+			      bool is_hp, const char *prefix);
+int simple_util_attach_jack_gpio(struct snd_soc_card *card,
+				 struct simple_util_jack *sjack, bool is_hp,
+				 const char *pin);
 void simple_util_remove_jack(struct simple_util_jack *sjack);
 int simple_util_init_aux_jacks(struct snd_soc_card *card, char *prefix);
 int simple_util_init_priv(struct simple_util_priv *priv,
@@ -226,7 +231,7 @@ int simple_util_init_priv(struct simple_util_priv *priv,
 void simple_util_remove(struct platform_device *pdev);
 
 int graph_util_card_probe(struct snd_soc_card *card);
-int graph_util_card_remove(struct snd_soc_card *card);
+int graph_util_card_remove_pre(struct snd_soc_card *card);
 int graph_util_is_ports0(struct device_node *port);
 int graph_util_parse_dai(struct simple_util_priv *priv, struct device_node *ep,
 			 struct snd_soc_dai_link_component *dlc, int *is_single_link);
diff --git a/sound/soc/generic/audio-graph-card.c b/sound/soc/generic/audio-graph-card.c
index 1362f895cc61..1bae313dd77d 100644
--- a/sound/soc/generic/audio-graph-card.c
+++ b/sound/soc/generic/audio-graph-card.c
@@ -599,10 +599,19 @@ int audio_graph_parse_of(struct simple_util_priv *priv, struct device *dev)
 	if (ret < 0)
 		goto err;
 
+	card->remove_pre = graph_util_card_remove_pre;
 	snd_soc_card_set_drvdata(card, priv);
 
 	simple_util_debug_info(priv);
 
+	ret = simple_util_get_jack_gpio(dev, &priv->hp_jack, true, NULL);
+	if (ret)
+		goto err;
+
+	ret = simple_util_get_jack_gpio(dev, &priv->mic_jack, false, NULL);
+	if (ret)
+		goto err;
+
 	ret = devm_snd_soc_register_card(dev, card);
 err:
 	if (ret < 0) {
@@ -629,7 +638,6 @@ static int graph_probe(struct platform_device *pdev)
 	card->dapm_widgets	= graph_dapm_widgets;
 	card->num_dapm_widgets	= ARRAY_SIZE(graph_dapm_widgets);
 	card->probe		= graph_util_card_probe;
-	card->remove		= graph_util_card_remove;
 
 	if (of_device_get_match_data(dev))
 		priv->dpcm_selectable = 1;
diff --git a/sound/soc/generic/audio-graph-card2.c b/sound/soc/generic/audio-graph-card2.c
index 245a822c3358..9f19796fb77d 100644
--- a/sound/soc/generic/audio-graph-card2.c
+++ b/sound/soc/generic/audio-graph-card2.c
@@ -1314,7 +1314,7 @@ int audio_graph2_parse_of(struct simple_util_priv *priv, struct device *dev,
 		goto end;
 
 	card->probe	= graph_util_card_probe;
-	card->remove	= graph_util_card_remove;
+	card->remove_pre = graph_util_card_remove_pre;
 	card->owner	= THIS_MODULE;
 	card->dev	= dev;
 
@@ -1373,6 +1373,14 @@ int audio_graph2_parse_of(struct simple_util_priv *priv, struct device *dev,
 
 	simple_util_debug_info(priv);
 
+	ret = simple_util_get_jack_gpio(dev, &priv->hp_jack, true, NULL);
+	if (ret)
+		goto err;
+
+	ret = simple_util_get_jack_gpio(dev, &priv->mic_jack, false, NULL);
+	if (ret)
+		goto err;
+
 	ret = devm_snd_soc_register_card(dev, card);
 err:
 	if (ret < 0) {
diff --git a/sound/soc/generic/simple-card-utils.c b/sound/soc/generic/simple-card-utils.c
index 17ef467039a7..2235bf05f7a5 100644
--- a/sound/soc/generic/simple-card-utils.c
+++ b/sound/soc/generic/simple-card-utils.c
@@ -833,13 +833,79 @@ int simple_util_init_jack(struct snd_soc_card *card,
 }
 EXPORT_SYMBOL_GPL(simple_util_init_jack);
 
-void simple_util_remove_jack(struct simple_util_jack *sjack)
+int simple_util_get_jack_gpio(struct device *dev, struct simple_util_jack *sjack,
+			      bool is_hp, const char *prefix)
 {
+	const char *name = is_hp ? "Headphone detection" : "Mic detection";
+	struct gpio_desc *desc;
+	char prop[128];
+	int ret;
+
+	if (sjack->gpio.desc)
+		return 0;
+
+	snprintf(prop, sizeof(prop), "%s%s", prefix ?: "",
+		 is_hp ? "hp-det" : "mic-det");
+	desc = devm_gpiod_get_optional(dev, prop, GPIOD_IN);
+	if (IS_ERR(desc))
+		return dev_err_probe(dev, PTR_ERR(desc), "Failed to get %s GPIO\n", prop);
+	if (!desc)
+		return 0;
+
+	ret = gpiod_to_irq(desc);
+	if (ret < 0) {
+		if (ret == -EPROBE_DEFER) {
+			ret = dev_err_probe(dev, ret, "Failed to map %s GPIO to IRQ\n", prop);
+		} else {
+			dev_warn(dev, "Disabling %s jack detection: GPIO IRQ unavailable (%pe)\n",
+				 prop, ERR_PTR(ret));
+			ret = 0;
+		}
+		goto put_gpio;
+	}
+
+	ret = gpiod_set_consumer_name(desc, name);
+	if (ret)
+		goto put_gpio;
+
+	sjack->gpio.name = name;
+	sjack->gpio.desc = desc;
+	return 0;
+
+put_gpio:
+	devm_gpiod_put(dev, desc);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(simple_util_get_jack_gpio);
+
+int simple_util_attach_jack_gpio(struct snd_soc_card *card,
+				 struct simple_util_jack *sjack, bool is_hp,
+				 const char *pin)
+{
+	int mask = is_hp ? SND_JACK_HEADPHONE : SND_JACK_MICROPHONE;
+	int ret;
+
 	if (!sjack->gpio.desc)
-		return;
+		return 0;
 
-	snd_soc_jack_free_gpios(&sjack->jack, 1, &sjack->gpio);
-	sjack->gpio.desc = NULL;
+	sjack->pin.pin = pin ?: (is_hp ? "Headphones" : "Mic Jack");
+	sjack->pin.mask = mask;
+	sjack->gpio.report = mask;
+	sjack->gpio.debounce_time = 150;
+	sjack->jack.status = 0;
+
+	ret = snd_soc_card_jack_new_pins(card, sjack->pin.pin, mask,
+					 &sjack->jack, &sjack->pin, 1);
+	if (ret)
+		return ret;
+
+	return snd_soc_jack_attach_gpio(&sjack->jack, &sjack->gpio);
+}
+EXPORT_SYMBOL_GPL(simple_util_attach_jack_gpio);
+
+void simple_util_remove_jack(struct simple_util_jack *sjack)
+{
+	snd_soc_jack_detach_gpio(&sjack->gpio);
 }
 EXPORT_SYMBOL_GPL(simple_util_remove_jack);
 
@@ -1025,17 +1091,17 @@ int graph_util_card_probe(struct snd_soc_card *card)
 	struct simple_util_priv *priv = snd_soc_card_get_drvdata(card);
 	int ret;
 
-	ret = simple_util_init_hp(card, &priv->hp_jack, NULL);
+	ret = simple_util_attach_jack_gpio(card, &priv->hp_jack, true, NULL);
 	if (ret < 0)
 		goto end;
 
-	ret = simple_util_init_mic(card, &priv->mic_jack, NULL);
+	ret = simple_util_attach_jack_gpio(card, &priv->mic_jack, false, NULL);
 end:
 	return simple_ret(priv, ret);
 }
 EXPORT_SYMBOL_GPL(graph_util_card_probe);
 
-int graph_util_card_remove(struct snd_soc_card *card)
+int graph_util_card_remove_pre(struct snd_soc_card *card)
 {
 	struct simple_util_priv *priv = snd_soc_card_get_drvdata(card);
 
@@ -1044,7 +1110,7 @@ int graph_util_card_remove(struct snd_soc_card *card)
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(graph_util_card_remove);
+EXPORT_SYMBOL_GPL(graph_util_card_remove_pre);
 
 int graph_util_is_ports0(struct device_node *np)
 {
diff --git a/sound/soc/generic/simple-card.c b/sound/soc/generic/simple-card.c
index cb3f09e27881..5420afbee240 100644
--- a/sound/soc/generic/simple-card.c
+++ b/sound/soc/generic/simple-card.c
@@ -653,11 +653,11 @@ static int simple_soc_probe(struct snd_soc_card *card)
 	struct simple_util_priv *priv = snd_soc_card_get_drvdata(card);
 	int ret;
 
-	ret = simple_util_init_hp(card, &priv->hp_jack, PREFIX);
+	ret = simple_util_attach_jack_gpio(card, &priv->hp_jack, true, NULL);
 	if (ret < 0)
 		goto end;
 
-	ret = simple_util_init_mic(card, &priv->mic_jack, PREFIX);
+	ret = simple_util_attach_jack_gpio(card, &priv->mic_jack, false, NULL);
 	if (ret < 0)
 		goto end;
 
@@ -666,16 +666,6 @@ static int simple_soc_probe(struct snd_soc_card *card)
 	return simple_ret(priv, ret);
 }
 
-static int simple_soc_remove(struct snd_soc_card *card)
-{
-	struct simple_util_priv *priv = snd_soc_card_get_drvdata(card);
-
-	simple_util_remove_jack(&priv->hp_jack);
-	simple_util_remove_jack(&priv->mic_jack);
-
-	return 0;
-}
-
 static int simple_parse_of(struct simple_util_priv *priv)
 {
 	struct snd_soc_card *card = simple_priv_to_card(priv);
@@ -739,6 +729,14 @@ static int simple_parse_of(struct simple_util_priv *priv)
 
 	simple_util_debug_info(priv);
 
+	ret = simple_util_get_jack_gpio(dev, &priv->hp_jack, true, PREFIX);
+	if (ret)
+		goto err;
+
+	ret = simple_util_get_jack_gpio(dev, &priv->mic_jack, false, PREFIX);
+	if (ret)
+		goto err;
+
 	ret = devm_snd_soc_register_card(dev, card);
 err:
 	if (ret < 0) {
@@ -764,7 +762,7 @@ static int simple_probe(struct platform_device *pdev)
 	card->owner		= THIS_MODULE;
 	card->dev		= dev;
 	card->probe		= simple_soc_probe;
-	card->remove		= simple_soc_remove;
+	card->remove_pre	= graph_util_card_remove_pre;
 	card->driver_name       = "simple-card";
 
 	return simple_parse_of(priv);

-- 
2.50.1


