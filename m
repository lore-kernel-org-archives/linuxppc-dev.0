Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF2E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 08:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kwEtnEKM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwdwM5G9tz2y83;
	Fri, 25 Dec 2026 19:20:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798186851;
	cv=pass; b=j7UvwJghnYFwxeVRhsR99WMMnXWicc82rt02qyVoFeMed7FVVO75dvSLBOwT+gd44JBsyByrgh0iLzd8bkqtikXgYCL0GDJ7YZqk2AVXua8CzGwEV3Odf2FybHHxKFWR5YXth+OGQPuZUDJwh8MdwapP7ylUH6nKDezAlQAXyMZH61XnLinmLP+WGCG5CbOYdQ56lHmLwKNKIb6jsu8UYGaQvm9Fi4Lme30pg6jI6i8kZsDRQ89UcnwwHJVstWAChJfyYPOmyL1uDinRmh4heomkXJIY8uJW/I078RNKEVlAfpRma1+s8IH4dfKM6+a16FruI2QcSCJrR8g3RaPNtg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798186851; c=relaxed/relaxed;
	bh=AYMcNu1fkPxrt96UfC1Jiq/V82WZWUokwrcNmc8vEmI=;
	h=From:Date:Subject:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:MIME-Version; b=GLTJerJRXnbYS1BQmD0Mz+vf6I9wAkY106zpuL8eK+Bs19dv15YAjR76IvPgdMiMqegkPx3y06eU4YUS/4aZIHoBbvqWEQ9v1TfKVudGcp7QKAjTATU2OPVNN+vP+5KBCgazh2G9GALW+732/JGuwfb+7FpMmr6olpCu6a3sdD86CRwn71ah/b9r0zIhz0tjwhuMUdxj2k56QiNnC1HkXKhJwhaQOcbVhmfiGqzYu0As2LFI6m4EjZ6NSEO3nMst9PKfR5OICgMoQSABwZp2349zL4Yed/t9UFDKNFvnjEPUgbVTk1YyV53U/CtPw8jadCcdEY0I/4BCAyj84toaQw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kwEtnEKM; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kwEtnEKM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwdwL5sysz2y7p
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 19:20:50 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hzf/a6Kna0v///Eaqlw4qw2YSr/KMJFW012WXzkAgEKhHlsWre8UjQcescoJv96AcHpCe42egqVqT+IMeNX7fkx3K5gg/L08hBGsiREWE0bhso+HyHtLPGIJMFdL3aoz308+l9DkWQulYCJr5ptlIbclMAFD+S6paHm0m2ZbmLOiikE4ltLM3/ldToFQ/b3hL5/5191dlvLIlnKl5DfEwcTAuBecQiOa+UDGa8PkJX4ly5eV9/Q2cH3tp3UjKKDjm/PaQte+2rXEAdiXUbiWC3d0WyBfQqJ3/TxqOmkxEgDYEbGvXsl+wOw2DuldQqrTOPaH0K/MeMm+FHVZKacwgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AYMcNu1fkPxrt96UfC1Jiq/V82WZWUokwrcNmc8vEmI=;
 b=vcau2WSZ4lRjA+7fNpArdV+vICa/nYIQCMVWiwSXC3IHgOVLQAvCYhtvCC5Eu6W7grdg+7hLnj5eXnsjSfVe8k/PjnSH++DWJQ0Dt+Q9IwD/MLC+HoxHPFhckVPqZ/pbXjDRmpHI+olEPDemgK78c6Ii8yPUfFYxEUwtVvYOED27xSKiV0Ty4biZJPAjMtHy6joW90q9mms2mRfMnG/L8hV8tY8oXDqwnKmGc0xrFhJJ4/oEj2bcExrErtwoSGKa089ihEzwzh/30RC0fp1wuVBwk5eESz3oE9GuLpKvg+7cwAOQMP1CrNRFLgaxC+JbZouFQQ80rKnGcZFETN/Gag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AYMcNu1fkPxrt96UfC1Jiq/V82WZWUokwrcNmc8vEmI=;
 b=kwEtnEKMo6tdpd2gEk42TsOFDEoqymhSJqFTSfR/0NXmUXlw2s6dQVp7PXR6aqOkMC4Pmg2IiZJM05ktMsnM+i9UnpD9UytK5o816dgvb/wuq+aq7KfTJA7vpdcFoMBzZi64ZJ7P7MjrY/D5AcPFrWyJeKmiNS3i77G9FE5/yBPokXvNim27eVbULmzKcDYKo3qmIl2qKiQtR7/Q7pun3Q+NhIERt2r8bpCpMSBNQvclPh6KD8JJBwd0bzZ8oiF3OGKgg5cV4dYeapADbvWPnAw8Nz86Xfl60aQqewZIkfPrV8BqKdHSEdjrcDt1seFJd4Yp3HlaQbFyu8d5jb0q4A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by DUZPR04MB9823.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 25 Dec 2026 08:20:35 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%3]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 08:20:34 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Fri, 25 Dec 2026 17:19:58 +0900
Subject: [PATCH 3/8] ASoC: jack: Support detection on borrowed GPIO
 descriptors
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-for-next-v1-3-2fb051092f4e@nxp.com>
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
X-ClientProxiedBy: SE2P216CA0093.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c2::14) To GVXPR04MB10021.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|DUZPR04MB9823:EE_
X-MS-PublicTrafficType: Email
client-request-id: 84ce54e8-eb24-4a1c-acf2-afbdeb242612
request-id: b581894d-e447-4759-3a13-08df625ff2ea
X-MS-Office365-Filtering-Correlation-Id: b581894d-e447-4759-3a13-08df625ff2ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|261223233116899003|19092799006|56012099006|11063799006|6133799003|921020|22082099003|18002099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261102130727099003|261009220027099003|261009221227099003|261009223327099003|261009221727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PMZFYx0zpX1M64TqPlxakc4wPeDE6UBW4SYpDGz6DMmFtGr4RreMTSTOTUyS43zZND134ucTctTYdHaIaORkj8THkR35vdJmjxkRpHnED7xDJNMcAXMt3U51D4a5iNRt7k6oHoBGllGQRbRKMA4b6blju4gvCQhmyzvxBrz8xURa9MJ1O/2D4Ggkd2YlLyZYmE1xrD1v6CJsVeaghKK9BPKoi3RQUXryVGLgGiLxvS3ZUl9pAcLI40sfYjrXS3gqoaVTL51evEdTx7uY+Wb2LotsxLo2eXJGD86RaiszQeVo8TFrsIZT6E8OhpIvCQgxMLsrO56SzEBXBson52Hh+vNUOukvNlD/lZYIGF3MbyiXQoIpld+dG4HNkePMelUnIYUo45pF0Jtj0pBERRrL8HpJqYFahVWqy0V6SQd1iwIyGsfLpFC5TMh3wT45n1rgwsY7jZ1Fd9jeZFmWzkxjft4NWy8wg4/PqJyO8tk+he+wpkeX3ijcot4uoXAvUJu+o2lv6GtzY/JIEvd3PNW0LP6N+3XZUcgf0nIw18BQhrnVr/dhGcx7yNuujaYoqlyS1sSqpcGwcZ/wphjjJTK59nS1I1HUj2AoRLzKYrwK/yw4M+lgyymvoQdl8RrHTYNmA9xRWnBJqWSXb878Yv/jJuJuhE9pxAVw6DoA0OXkNq/TWnyB4wHMFI6WEM+nmIPgsn2eTjNM0dDU9Pp4+u+UWw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(261223233116899003)(19092799006)(56012099006)(11063799006)(6133799003)(921020)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261102130727099003)(261009220027099003)(261009221227099003)(261009223327099003)(261009221727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZC9OSHk2NVdmdUV3V29rQmpHVWNCaE93TlRZb1d2di9lWXd1UzUrdXQ5cmR6?=
 =?utf-8?B?TDUvdmdYS2poZVZhUXA1TUpnMlQ3T21TaFRxSnJpUzl2SHFSZWR4QUs3MGho?=
 =?utf-8?B?bjNCNDZOSkR1WkFWa0lBNnU2M1p4eURBYy9TM1orVTV2RzVVUGNNUzhrclAr?=
 =?utf-8?B?bWJmN0tsMU9tSSsxSk40bE81MGVMb20wOTh4YzNQRXRlWS9xOHVyMDZqb0ZM?=
 =?utf-8?B?NklLeklTL1RDazlwVlRlNWRhZ21WS2RyMWZWZ2o2czJ1Vy9LY0JUQnNIdEpt?=
 =?utf-8?B?OERIMUxvV3J1dnBLcVpzQ2MxTXhDZXo2emo0aWNVdUNnMThpTWFmTDBuRUdk?=
 =?utf-8?B?empxbk1wckkzclpzbHpyai9abVY2Q3hCaXhtQjBYOTI4alNnUFdTbnErZGto?=
 =?utf-8?B?WTdERnNTT292d2w3YXdwTW52VVhKYkY1Q3dXT1piMm9kd1hXa09PcDBLdUh1?=
 =?utf-8?B?blllYU5sTUNzZWlTZXcwSU12ZThIM3lITG1QQ1lDQWt0bGloMFRZeStNVCtZ?=
 =?utf-8?B?OTlHblVxbDE1VXpxSFJqNjZKZ2pCZGVpUlUwZ3BmQ3g1SE96N0E4ZE9aSDg1?=
 =?utf-8?B?OUtqajlPa0grMlEvNEZaeFBSb0QvMnlKTTFsZ2xXUW5ZTDJ5NVhLc0tPZTlY?=
 =?utf-8?B?RENqeVYwejdkZDYvd281ME1VZmIybzg0VEZTUjRVMFRMc1NDdFFJWlY5NnlZ?=
 =?utf-8?B?dTBrQWk5YytYdng3eUhjSEI5T3FLZnZxNnk4a0hBcnpqWFdmYVVyMGVZdmlS?=
 =?utf-8?B?Sk5heUZNMGxOVHBqZHA4OG9wNDlkYUFzMEFmZkdxLzEzYlBMams0WFJ6VEJr?=
 =?utf-8?B?dkRSS1RRWXJFRDhFbzRUeUNTMnJ3NEhmb3VNekN5TGpMYXJaUUp5Rk9LeGNK?=
 =?utf-8?B?MTFJbzNKMS9GQ0lKOUhvbTNhc2Y1b2dWcUNJYWpNWXFnK1YwZDY3c08rRHdT?=
 =?utf-8?B?UzVmZVdZUE5Ed2NzYXdzdlMxUTM0cVMvNmhZQU5rQ250cnNFb1owMEw0dC85?=
 =?utf-8?B?QURlRzJGRWtPSk4xaUkwTzlwNDh0cWoxSXRSTC9oeUdWdXovSlh6TlUwWEt1?=
 =?utf-8?B?SEgzdExXVWIrVS9SdnE1dWlKVngzR0NhNXF0MnJRTUNWOE05MkRXWDUwcXFo?=
 =?utf-8?B?RlZlOFU4S0hIeWpacFliZVlmR25JL2FFaVg4V0xHTGtkbm9mbXVnK3lidFFE?=
 =?utf-8?B?d0FYMU1wNXZlMFNseHY3b2hwK0FaUDIwYjlsN1o0OXZRcWN2aWNYbElqVTFn?=
 =?utf-8?B?OVNGRmVvRHAwWkpoWXFUa3JndmJLWlN3L2lySHczWi9Ia1IyVTRmZndWNDRQ?=
 =?utf-8?B?WFBjY2hBS25HTHVPb2l2L1dlOGs4RXAxWGEvMFJmTkFPemNIQ2UyN0NyZ2JI?=
 =?utf-8?B?dDJveG9CWDRYdzFBR1pBTENvSzdHcGxieDlrbEpoaGxGNHBXS2c5UXdsT0pk?=
 =?utf-8?B?V2JleW4yaTFmTDB6V0hnUTF1S25YZXoremZQeXFYenhic2ZSMkk4NGNaZ3dD?=
 =?utf-8?B?T0hIRDVSdkE5dTlhTUhEOFY4THNPK1V2YUM3TXh3czR5TE5UODV0akhQSVBh?=
 =?utf-8?B?NE5BSURVSDNxaGxrc00rSlJDTUE5MU1kUDhmQ0kzeUFYT2RETjZzelh2Nkto?=
 =?utf-8?B?L3d3YlFnZTNWNVV0V0xibHQ5eWtzMHhUcURtU2JrV1NYWFlMYU1SdHZ1dGFp?=
 =?utf-8?B?SXFxSTN1M3BuM0ZVamdhZDlObzk2bEZXaVFJMnlOVjVlU0wyVDRBZzFOelkw?=
 =?utf-8?B?b3kzT0UvcXQrWTdCSUxTS2g2M0RHZWxMQTRDVVhIUTZuT0NiYmRocXR4TUpE?=
 =?utf-8?B?d2Roa01aT0hWaFltMzJGUG15NkJ5N2o0RysrbTRJSmtuZWRwUzRJRHhZZDBV?=
 =?utf-8?B?VFU0REtEY1BMbnhVNG4rZWVYRFl6YTJ5Smp4cjcwSVZiaVZkYVFScmczMXpG?=
 =?utf-8?B?RjVpSFJIbllZdHhIRERKNFZXZ1BJaWpqRlV2Y2lyV2M3Z0Y3QTJuT1plVnNs?=
 =?utf-8?B?aEhsL0QwbHFjb2JUQUQzc2ExaDBSQitoTW1DaXNvdUowWU1WYVhWY01FbkNt?=
 =?utf-8?B?Qk1XVEVoRnZQWm9LNllaeHlGYkw0RWRkZDd4a0FDeVhZQWZBcW9MSXlVc1RC?=
 =?utf-8?B?Z1BTUXp5Zm8wbkY2V1ViVmh0MDJwU1pFZHpRb2w3WDJ5UXM1MGZvQXVEaitU?=
 =?utf-8?B?WTRkZ3M4Y0tyRGI5NEQwYWcwS2tJdk10QXB3OC9IU1dTdGptbDB0NFlSM05M?=
 =?utf-8?B?VGFNTTFNVFZ6NEpWZTEvVjY1SEw3N1h6cDRKVEt3aDVoQmMwb1gyVkdGSzNh?=
 =?utf-8?B?Y25MeE9FQW9CUG1OT1FzcW04elpiMzF6WWgrZjV1aDNVaWEwQTQ3dGtIdEk4?=
 =?utf-8?Q?ZjmSQNcsodyOItTVVrpE17+8fg25k7Dcr4ETi?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b581894d-e447-4759-3a13-08df625ff2ea
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 08:20:34.8193
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pjOgvdWKi5r3mVbyFSXLC31BBjD+rRo1TopTSwUZSatCdKDxgCoCK/xIOhLUndHN2/xeDPC20LbLlBdLxDkRREorR+E25fiOCKfiHVTeJHeJ/5pctJedYs7uekOXAKmW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9823
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chancel Liu <chancel.liu@nxp.com>

A machine driver may need to hold a GPIO descriptor for the lifetime
of its device but enable jack detection only while the card is bound.
The GPIO-owning jack helpers tie those two lifetimes together.

Factor out attach and detach helpers that leave descriptor ownership
with the caller. Track successful IRQ setup so detach is safe after a
failed attach. Reuse the helpers in the existing GPIO-owning API.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 include/sound/soc-jack.h |  12 ++++
 sound/soc/soc-jack.c     | 140 ++++++++++++++++++++++++++++++++---------------
 2 files changed, 107 insertions(+), 45 deletions(-)

diff --git a/include/sound/soc-jack.h b/include/sound/soc-jack.h
index 5bbf49fa14a4..8e42536f90f5 100644
--- a/include/sound/soc-jack.h
+++ b/include/sound/soc-jack.h
@@ -100,6 +100,8 @@ int snd_soc_jack_add_zones(struct snd_soc_jack *jack, int count,
 			   struct snd_soc_jack_zone *zones);
 int snd_soc_jack_get_type(struct snd_soc_jack *jack, int micbias_voltage);
 #ifdef CONFIG_GPIOLIB
+int snd_soc_jack_attach_gpio(struct snd_soc_jack *jack, struct snd_soc_jack_gpio *gpio);
+void snd_soc_jack_detach_gpio(struct snd_soc_jack_gpio *gpio);
 int snd_soc_jack_add_gpios(struct snd_soc_jack *jack, int count,
 			   struct snd_soc_jack_gpio *gpios);
 int snd_soc_jack_add_gpiods(struct device *gpiod_dev,
@@ -108,6 +110,16 @@ int snd_soc_jack_add_gpiods(struct device *gpiod_dev,
 void snd_soc_jack_free_gpios(struct snd_soc_jack *jack, int count,
 			     struct snd_soc_jack_gpio *gpios);
 #else
+static inline int snd_soc_jack_attach_gpio(struct snd_soc_jack *jack,
+					   struct snd_soc_jack_gpio *gpio)
+{
+	return 0;
+}
+
+static inline void snd_soc_jack_detach_gpio(struct snd_soc_jack_gpio *gpio)
+{
+}
+
 static inline int snd_soc_jack_add_gpios(struct snd_soc_jack *jack, int count,
 					 struct snd_soc_jack_gpio *gpios)
 {
diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
index dede41f7a119..b307574cab6d 100644
--- a/sound/soc/soc-jack.c
+++ b/sound/soc/soc-jack.c
@@ -275,23 +275,41 @@ static int snd_soc_jack_pm_notifier(struct notifier_block *nb,
 	return NOTIFY_DONE;
 }
 
+/**
+ * snd_soc_jack_detach_gpio - Stop detection without releasing a borrowed GPIO
+ * @gpio: GPIO used for jack detection
+ *
+ * This function may sleep and must not run concurrently with attach
+ * or detach for the same @gpio.
+ */
+void snd_soc_jack_detach_gpio(struct snd_soc_jack_gpio *gpio)
+{
+	int irq;
+
+	if (!gpio->jack)
+		return;
+
+	gpiod_unexport(gpio->desc);
+	unregister_pm_notifier(&gpio->pm_notifier);
+	irq = gpiod_to_irq(gpio->desc);
+	if (gpio->wake_enabled) {
+		irq_set_irq_wake(irq, 0);
+		gpio->wake_enabled = false;
+	}
+	free_irq(irq, gpio);
+	cancel_delayed_work_sync(&gpio->work);
+	gpio->jack = NULL;
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_detach_gpio);
+
 static void jack_free_gpios(struct snd_soc_jack *jack, int count,
 			    struct snd_soc_jack_gpio *gpios)
 {
-	int i, irq;
+	int i;
 
 	for (i = 0; i < count; i++) {
-		gpiod_unexport(gpios[i].desc);
-		unregister_pm_notifier(&gpios[i].pm_notifier);
-		irq = gpiod_to_irq(gpios[i].desc);
-		if (gpios[i].wake_enabled) {
-			irq_set_irq_wake(irq, 0);
-			gpios[i].wake_enabled = false;
-		}
-		free_irq(irq, &gpios[i]);
-		cancel_delayed_work_sync(&gpios[i].work);
+		snd_soc_jack_detach_gpio(&gpios[i]);
 		gpiod_put(gpios[i].desc);
-		gpios[i].jack = NULL;
 	}
 }
 
@@ -302,6 +320,70 @@ static void jack_devres_free_gpios(struct device *dev, void *res)
 	jack_free_gpios(tbl->jack, tbl->count, tbl->gpios);
 }
 
+/**
+ * snd_soc_jack_attach_gpio - Start detection on a borrowed GPIO
+ * @jack: ASoC jack
+ * @gpio: GPIO with a descriptor already acquired by the caller
+ *
+ * The caller must zero-initialize @gpio before configuring it for the
+ * first attachment and set gpio->desc to an already acquired descriptor.
+ * The caller must serialize attach and detach calls for the same @gpio
+ * and call both from sleepable context.
+ *
+ * After a successful attach, the caller must detach the GPIO before
+ * tearing down the card's DAPM resources, including on bind failure.
+ * The descriptor remains owned by the caller. The descriptor, @gpio
+ * and @jack must remain valid until detach returns.
+ */
+int snd_soc_jack_attach_gpio(struct snd_soc_jack *jack, struct snd_soc_jack_gpio *gpio)
+{
+	int irq, ret;
+
+	if (gpio->jack)
+		return -EBUSY;
+
+	irq = gpiod_to_irq(gpio->desc);
+	if (irq < 0)
+		return irq;
+
+	INIT_DELAYED_WORK(&gpio->work, gpio_work);
+	gpio->jack = jack;
+
+	ret = request_any_context_irq(irq, gpio_handler,
+				      IRQF_SHARED | IRQF_TRIGGER_RISING |
+				      IRQF_TRIGGER_FALLING, gpio->name, gpio);
+	if (ret < 0) {
+		gpio->jack = NULL;
+		return ret;
+	}
+
+	if (gpio->wake) {
+		ret = irq_set_irq_wake(irq, 1);
+		gpio->wake_enabled = !ret;
+		if (ret)
+			dev_err(jack->card->dev,
+				"ASoC: Failed to mark %s as wake source: %d\n",
+				gpio->name, ret);
+	}
+
+	/*
+	 * Register PM notifier so we do not miss state transitions
+	 * happening while system is asleep.
+	 */
+	gpio->pm_notifier.notifier_call = snd_soc_jack_pm_notifier;
+	register_pm_notifier(&gpio->pm_notifier);
+
+	/* Expose GPIO value over sysfs for diagnostic purposes */
+	gpiod_export(gpio->desc, false);
+
+	/* Update initial jack status */
+	schedule_delayed_work(&gpio->work,
+			      msecs_to_jiffies(gpio->debounce_time));
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(snd_soc_jack_attach_gpio);
+
 /**
  * snd_soc_jack_add_gpios - Associate GPIO pins with an ASoC jack
  *
@@ -354,41 +436,9 @@ int snd_soc_jack_add_gpios(struct snd_soc_jack *jack, int count,
 		        goto undo;
 		}
 got_gpio:
-		INIT_DELAYED_WORK(&gpios[i].work, gpio_work);
-		gpios[i].jack = jack;
-
-		ret = request_any_context_irq(gpiod_to_irq(gpios[i].desc),
-					      gpio_handler,
-					      IRQF_SHARED |
-					      IRQF_TRIGGER_RISING |
-					      IRQF_TRIGGER_FALLING,
-					      gpios[i].name,
-					      &gpios[i]);
-		if (ret < 0)
+		ret = snd_soc_jack_attach_gpio(jack, &gpios[i]);
+		if (ret)
 			goto undo;
-
-		if (gpios[i].wake) {
-			ret = irq_set_irq_wake(gpiod_to_irq(gpios[i].desc), 1);
-			gpios[i].wake_enabled = !ret;
-			if (ret)
-				dev_err(jack->card->dev,
-					"ASoC: Failed to mark GPIO at index %d as wake source: %d\n",
-					i, ret);
-		}
-
-		/*
-		 * Register PM notifier so we do not miss state transitions
-		 * happening while system is asleep.
-		 */
-		gpios[i].pm_notifier.notifier_call = snd_soc_jack_pm_notifier;
-		register_pm_notifier(&gpios[i].pm_notifier);
-
-		/* Expose GPIO value over sysfs for diagnostic purposes */
-		gpiod_export(gpios[i].desc, false);
-
-		/* Update initial jack status */
-		schedule_delayed_work(&gpios[i].work,
-				      msecs_to_jiffies(gpios[i].debounce_time));
 	}
 
 	devres_add(jack->card->dev, tbl);

-- 
2.50.1


