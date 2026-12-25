Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DBC606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 08:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=p9ftw6zB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwdw071VFz30M6;
	Fri, 25 Dec 2026 19:20:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798186832;
	cv=pass; b=XQbvGxaVzmoW1Xg2q0Vr+eK33o60Pa7G0muCdex6v4f54hDARacle2WEsBa62m9hjasr15yNlDQD+lxrnZXeRXnJSg2hrL2nGBgRT2YzKpNebyDVS2/ogv+wA7BBb5qyuWp5Y52hByvgQI0K1ba6gY0FdxnhcYMOHXkKeVccsN4OkIhSHDlg1op4x91dwJBVHxVn3j/5e72EsYCLmkOHVRAGZxMGruaAVB60cUt96Mk0uj1UPapeWgw49b1ZCUC2A0/+105vIl2C9pMmRpwAV8AH8ULaLTaNUP/T35qvVGkrn3kQDCWOkeinOZuHQSrtXYytft1s2pm2xA5yTzx6bg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798186832; c=relaxed/relaxed;
	bh=esGorbt1gEjxsSlvV+SmwRkWuO/v3h3Al/e9qh6dAoI=;
	h=From:Date:Subject:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:MIME-Version; b=jHGWK/sU7Nn9c1EYUQkhGxf3MharVbiZRj7McM6cymQ7xmULObbM30doXKd/63nx0O93dsjB8GRZMuCXNN+WuFJTa7X9nhBca3/CnmiGO9x5tdzfn/zuy9u8Vc8V8m3npCW/oKQp6fOgukjvsKqFelDv/ogHA8gHQWbVkERnoSqf37FILSsL9duw4timE61nK42Z1rGaIV7lmj4/k8nv27nsdssI6Dn6uh56dCfHzAwnAVGTJHtPhaTZ/zY8aWSJAJNP8Z/dWQHMO3Vuztn6Zbpeq33ExRuSs/EtlSYL/Yb7f8v5Xz0fulOrx5+w92+mSK6QXvHCMmOp+cEm5terIg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=p9ftw6zB; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=p9ftw6zB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwdw01qPRz2ySJ
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 19:20:32 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b6mS+/bTFz9HfwcQ8ELLxVltTIU+g0jwOxwpoxDiUtpWAELxQrHJlp9tKGV1PCJbUlQ3JvyTzg+rdomQHXgKkR8SQLSmvNAWeBWNn0gug+DdJ2qbYMETk1E1L4pB3KrdNPcvgxprxfoNQWLynUJNxxe+uY1bMV6hiaUAL7x9cnK2ocwa5xIF8xByYBlwQM1Z26S0AGrVYsPBs4DRI0itLNlxIwDg8FWkL9al+fLW2TPI9OF9nlsi+Vv6Id11Vj5xmj7LqBFh22K7WCNcewlKZLjEbMFk4AVJNQ0F3vjKipaTBb50rPFTTDCkCzV/mnooDUNPVBDMbgoZgU24lDeEeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=esGorbt1gEjxsSlvV+SmwRkWuO/v3h3Al/e9qh6dAoI=;
 b=UGH40dwj9G6ENlxAidpF3jgB/1YxdtUJ/NgfqXpk+Jm+OlTnEW3WHZsFvc/X7if3ezK7g7UCftmq5OZj9YhAdGpP3xYOhRRo3ylNRaLjNLzyfyAl7YifDUxzODI1yPNmOxtamtWN8OTlWDLozdv6okTmddXJLvu2b9sPEHrGzIAnvFoGScS+UAXETOMD1RRPq+DYV9kooffpVDcjiX0wxgFLr+H8nRgapS5nGnnyjGd2FSmZ45c1k6t5yyPQ/YB6MNw+jV4TCcA7/YzntQDNLE6Wgu8k3irzZF2HN82UoUsbsxXV2FGqrHzLUtkH59+RQSlOIh96SKgZv6US5kHpaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=esGorbt1gEjxsSlvV+SmwRkWuO/v3h3Al/e9qh6dAoI=;
 b=p9ftw6zBsU/5xScGLjS69DaExh5h9oyFJr+t+eASVccOPtO539LZfdNZ4SD6jN6LQpe4Ux73TdeVV04SXNZvw48+ikBrs3z9075vBYQvp+6E6AOC6x6BTZb108oJERq0a99zgTemf6W5EmWElbbn6OUQgapWmcDisfrEG4TJCHm+CXujccVAaCL/QRxYwrD4g+awm0GO/vMKeoZ2yKN12Mxg6PLGiLHN/jzKZE6960p6EIWSQFLnJz39DxePwwudPx1X7iycbGxgtmh7yvkAPx/d89OTXp3SQMMhSIBW7kxURI2yM8mt2Nw1B0FQjKM8AigI+O0upydBftjcGRo7jw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by AM0PR04MB6804.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 25 Dec 2026 08:20:21 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%3]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 08:20:20 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Fri, 25 Dec 2026 17:19:56 +0900
Subject: [PATCH 1/8] ASoC: core: Add an early card removal callback
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-for-next-v1-1-2fb051092f4e@nxp.com>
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
X-ClientProxiedBy: SE2P216CA0108.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c4::7) To GVXPR04MB10021.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|AM0PR04MB6804:EE_
X-MS-PublicTrafficType: Email
client-request-id: 426d2274-518b-4bb3-9280-5c79e1ec2306
request-id: bfaa94e3-35a3-451d-7503-08df625fea6d
X-MS-Office365-Filtering-Correlation-Id: bfaa94e3-35a3-451d-7503-08df625fea6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|7416014|19092799006|23010399003|366016|1800799024|56012099006|11063799006|6133799003|921020|18002099003|22082099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	iPv8Tncl3HtuvdFjPVCBMsWVWQwMYB0d1myCtXrnmvNAcK/FSOw7rD6mVYpQ2NeYk6q64yO45UJM/E2oahflRwnDypd3Z/fGMiMPWfqMMERTmswpqrtFcUa8lcsegc+wQTWDeRHjpQRPpvWUTCMRUXOkxTwPGyeb5StKT/7sJjdYr7yqebCMn/85a2/fQnTFB+GWi4s9f/odhs9Cc4qsQopkmAb9Bs64mAF8i68IDY+py4b0pMelCPyOfj4q2KobO/SLys+XNDAPPQfXmkslYmM48dOgaCVHF5a5VCcn+16/peiUunMwfno9JU4PJkChssA7FmUa4An3jLpBt1hl/JqMBduVxHP8j6Djp2cW1Gfn4y/Zmt+AWOkpR14whPuMY4ralX0rbow15LkzvaNmDqdq7Im4xnS4xlA1/5egC5ltIT51Vhn0X2FhS2xqa3HaY3QqCBK8qTkcR86xTRkvhGZdd58/fSVmWFCZhUwh3HM4UVaxZKBwSzj12sUrImY8Xlr9u4hPJvYaWYZZMLUEPjRGtgTOqzqqrOaUBK5ccMi6xYXtVn1jiSmpp9ufEvdGCxAeYN1p73L7/XVd5rauVS8Ni8x2YUwDQMZe6UhC7jOEMd4CqznJfndVCpwTB4YGmL4V1xjRUr6NRw5c2iS4ETgVOf9v7B2Mx1mPrEPQj6Vh2ydn2rBE10oZxyrjFSkujEwla61pQ0k7txAfSNKWXQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(7416014)(19092799006)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(6133799003)(921020)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a3lpbmgyaGxXNnBjekZqQnEvRlV2STdlWlhDL1N5NkI3aFFsYU9UeDJEUWp0?=
 =?utf-8?B?dVhSTFFweE1QMGcxRGc1aUJpa3hES080cHlvMXdMVU1weStWNHZUU1l5WGY3?=
 =?utf-8?B?NGxvcGtFQUwxRHBOeGQwZzhFVXIwWWM4Z0c2WHlQaElKM0Q3SWk4T01MZkNP?=
 =?utf-8?B?WVJmcXBrUDk4VmpudDhkQWhoZjdRRG50S3RvS0w0blRKM1dBR2NWMlBCUVMy?=
 =?utf-8?B?R29yWG1TeDNHMmpydURlS0YxTzlvVExoaEN2ajBXK0pKc0VEQldkV2w5UUZE?=
 =?utf-8?B?b0xJTmg0d1lHNlB1TWp0UnZuVnExdkNlblFiZTZXV1g2RmpXaHU4VE4yUEI2?=
 =?utf-8?B?amdESVE5Y3RIMUd3T093c2ZVdzZrWG93bXRiQ09xSUkxQkQwMTdERktteVli?=
 =?utf-8?B?WG04WWxMd0R1YStUaTJqMFpHQ1RaNXhNSG1qbG05TjhZVktlcWFWc3pNQXZB?=
 =?utf-8?B?TSttT2c1REVCOWZwSURtMFUwc3YwRDdtc1FqQUVTa3VXUCtzRVA4TGQ2VWN6?=
 =?utf-8?B?T1BrZE44TlZHOGdlWE9tc1ZRZzFCZDdKVHcyamhEY2NWOHMwTWpmdnZkNXlE?=
 =?utf-8?B?bFh4ZGl0KzFJRHE4R3pQWExKZjZFOHBZMy9tNkxSTEE4WU1xUDE1ZTNzYmNu?=
 =?utf-8?B?akJvTU9RRWtkZHd1OUtpckNvblVORzRuWU55aG0rVzUzU29PcHNOV2RCVUpw?=
 =?utf-8?B?MkVGSUZtN1ZETUY3d0owWmkyZTNLMldPNWlYcjE0SWZrSFNDV3ZnZHdBdFdZ?=
 =?utf-8?B?RXo3b1Uvdm45U3JhMFlHaEU3NFQyTXg1Qjhsd3lwamo5S0s1bU1yRVVLdHFr?=
 =?utf-8?B?cFdQU1A0bGx2bXV1TElsT2JTRWNqT3dWZzRmMmNrN1gwUWlXSmpYUHF1VzB2?=
 =?utf-8?B?V0FFbnFBQ0I2cEVhcnBoV1VDWHowVmowdkVvTEF3SWJ3TmlRcVcxNElqdE5S?=
 =?utf-8?B?cm9WbjlNUHVGUm50MWhuZmQybmo3SHE1TU1ITjRJVFZSSkRkQ3N1SUkvM2ds?=
 =?utf-8?B?OTZpdmM5bG16SkNnbW5qTkh0NE9CMk5rTHdQYStTeE1YZ1dJTGhYajVEN2RG?=
 =?utf-8?B?VFJ0ZDhzRWErWUczdlQyMGdVU1ZUaDk2RWdTTk9oU25DUmR6TVBkU25tWkZT?=
 =?utf-8?B?QmNnWitIcS90eENUQy9yTlhPYzd1UEp5Slg2VzBjZnJlV0g2QS9qMmJ3OFMr?=
 =?utf-8?B?a2VOK0RWM2swWXFoU21tL3AzYVlOc1NJcWFuN1cvOW5MM2x2bTZiZWdVdDN0?=
 =?utf-8?B?Tmwvam9OWFNoRlFKbkx4L0RqZUlSQTBXNmVLU3pDM016SFR2d1FNRW1oWTJw?=
 =?utf-8?B?cWN5UU5Yckl0WVN1MlpvRklPemIxMTBJQ2NLaWptUTZaS2JqbEF2cjhRaHBP?=
 =?utf-8?B?UzNZdHIwOXBJTWJhNHRqMkpIYmdIZFY2bjkyc1l6ZVllYTRSUW9vcEM3WkFS?=
 =?utf-8?B?RSttZnMvb3ZFK3VCTERVR1o3MnExL0Yrb3hWR0o4NDg4K0szZDlmWW5UUlRM?=
 =?utf-8?B?TzFvNFQ1SFlMemt1Mkt0UDg5UHM4UHZnQnpTTHdZWG03VEs1cUtKdEdEejNN?=
 =?utf-8?B?bXRSTTN6cHVZMGh6N2RZZisweERTR0pxZmV5N2VxekVtSWlSNVg3QjFkYS9q?=
 =?utf-8?B?R3Z5VTg0UzBMUmw4bnUxVTQ1aFBHZVl0WXk4NDdNbXUvSU9weXFpQUJqTHcr?=
 =?utf-8?B?VGNDR0U5ZFpVR1NSZy9qQlRCTklnekFnaU1oWXlrdnB1aVZGY3NJOUhFcFRV?=
 =?utf-8?B?L2dRbDhyYlhEcHJpQ3R5VjM4K3dyM0pUcjFEZHNpaUEzUTBEY0Z5eDdZbmxN?=
 =?utf-8?B?eGZ3aFhkZnU3VlZOZkJBRlhsYWNzelorNDJxWUd1MVNIZnlzcWhFVEVLNTE4?=
 =?utf-8?B?QzJKVVNtVHdicWFlM01DUzhzVzlnSVNrZGFyWDdab0VUd29tTlVPSzFVemc1?=
 =?utf-8?B?K1diaW5XUTE0NU8ydkF3b0w3clE1N1pUbVNvUzRvZWZWaVkwY1UvcUN5bkRp?=
 =?utf-8?B?cVpkNm45RENmdG9UandjbjBMOUliS3N4b0xWM3BEbHNHRHdlS0FPelA0UEx5?=
 =?utf-8?B?WEEySUVJSlNycTBmdUM5Z2toQWY3Rk1ObFluVGZNRGcraTB1M09xQXNWd1Vi?=
 =?utf-8?B?bXM0WWNHT2RPMjFFMTM3Qm82UnZybVNqZDhCVTZjS29Xc2RjS29ZN1VvcVF6?=
 =?utf-8?B?V2VwTkVyRFhDcTcvaVVtbFp6KzM1Z3lMUzNrYU1FczdlTkxRRDJRZUhmcGcv?=
 =?utf-8?B?MXVhVWR4UzdUejF4cnRxSDdtS1NWT1lNcVZvUFBzU1F6dlhwUWhya1h4K05o?=
 =?utf-8?B?MURLUW5Wd3FBZWZEUTFRbnplUFlPSXhnNlhVc3VXYmF4YjBwdG5yQjRnTWd3?=
 =?utf-8?Q?0gxUGiCQUcOoKJJK5oJMbynwfxFqyD1k5VGVz?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfaa94e3-35a3-451d-7503-08df625fea6d
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 08:20:20.5753
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Wo925qOjyZkl7cc75olEc/+0vL93O7NZEqvGBRPoACAM+c+UusEMOZbBK1ioE0Fkxg7q2Ns4KDhrjrMBkGOYteWNx/NMtUx16r7uiF3Vm5v8ZVMm/rgU3EOEkVucSjPG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6804
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chancel Liu <chancel.liu@nxp.com>

Jack detection can still report events from IRQs and work items while
card teardown is in progress. The existing card removal callback runs
after DAPM teardown and is skipped if the card probe has not completed.

Add remove_pre() after ALSA disconnect and before DAPM shutdown. Run
it on bind failure as well as on unbind. Log errors without interrupting
cleanup or replacing the original bind error.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 include/sound/soc.h  | 2 ++
 sound/soc/soc-card.c | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/include/sound/soc.h b/include/sound/soc.h
index b8703e4ee66b..6ad333b9b6f6 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -969,6 +969,8 @@ struct snd_soc_card {
 	int (*probe)(struct snd_soc_card *card);
 	int (*late_probe)(struct snd_soc_card *card);
 	void (*fixup_controls)(struct snd_soc_card *card);
+	/* Before DAPM teardown, including after a failed bind. */
+	int (*remove_pre)(struct snd_soc_card *card);
 	int (*remove)(struct snd_soc_card *card);
 
 	/* the pre and post PM functions are used to do any PM work before and
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60c..4f2e8c30c885 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -621,6 +621,13 @@ static void snd_soc_card_cleanup_resources(struct snd_soc_card *card)
 	if (card->snd_card)
 		snd_card_disconnect_sync(card->snd_card);
 
+	if (card->remove_pre) {
+		int ret = card->remove_pre(card);
+
+		if (ret < 0)
+			dev_err(card->dev, "ASoC: remove_pre failed: %d\n", ret);
+	}
+
 	snd_soc_dapm_shutdown(card);
 
 	/* release machine specific resources */

-- 
2.50.1


