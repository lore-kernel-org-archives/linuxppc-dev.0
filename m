Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F19B606A31F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 08:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ceRtDaL/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwdvz71gsz2y7p;
	Fri, 25 Dec 2026 19:20:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798186831;
	cv=pass; b=LxvxjlPJ5pqk6R19/LNsxS5Fta80ke88M94a9E7L0DKU3BSSgpD7ToYPEtaO2kNLXOcOiooyiJkTsV1+V/FB3rtRySIETPeUMHMnAaLAwwX96txwOcwawd5n3wq2kaX4SKQmVW/mwqfwT+6fP2XEHghD0hCIhr8HFgF76k+E4wTkK8JMLORslAyTlBbJXIrKSe7LLDLYBtNzRqOXicogdaRxrFFoo3R1TWJ7QkZvRbALLf+gtJ+FD012wv6VCyJ0S8S8fIDNy/P1txucDbHKZB5/qq6OFfTDfLsSF1TXOjnm9tDV+ct02v4+NAzNVNe1usmhkaaNVk7/bB11IrEoEg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798186831; c=relaxed/relaxed;
	bh=4/Q1qtAaeNj0MzmIDXdCwdyG225DPabeSam7D44HEfE=;
	h=From:Subject:Date:Message-Id:Content-Type:To:Cc:MIME-Version; b=YKCEDLDQo0567+nt2yZ3p9heY+t/FrRvpNoB95keUXwSGGqp11G0/kW0NHp7kPhzgalSSwFaiM6qlIzImsUu5T8NKqAjSYLRFU/XhLeTXgHveQTVCKglHJxFo8ysHrK8fm46atn/QSZZB+BzaLfQOkdq+TV/BandV52oHtuBaoXVJ/wwKc8ON/cMwZ2izKv6XG0nT0ernyRrVjdaqwg8TuX7KOSS7udPljyKW7THxpPzFP6TGhiFuCkKSdCE0KVB4hOHBDMTxUrThoyEzZfBQ/8po4m0VdSgnEYEHDCVo3Nefc2q/AuPzHS8/T3KCIEMU/lTYn8WNFrVpkpzAED4Ww==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ceRtDaL/; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ceRtDaL/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwdvy3ZyNz2y2B
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 19:20:30 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W1Hc9rDe20zTHaey88ZMBwwUr44jEp2YL4JqDAhEKTw5CBGMyI2hZTAhUAGCMXQwRBqYO5B5JtxfOPk8vgLIVVB8/hri+mgDpSCA3PVbw74oiAPDqmSs6cnR31di7dV7GAq84pb02/z7vVs1hD58KmYXRGL/slW8r6t3I+jRiOH/25iXuKZvbSqOysMgXWJYKfT6hoEx48LFfXbJPOniStQAeQqPc9Dw6R8Hp3cxFwevP08EP6Xela+vsYVqqMIjZmOwtZznXnY6AQEn1C9UtnUlqUsE8rGdyECO/6sOrQW9VVAszsLgl1GDJjYhzBxql5VFFZQoaBWUmy+PSA5ibg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4/Q1qtAaeNj0MzmIDXdCwdyG225DPabeSam7D44HEfE=;
 b=VYjxuJdiYo7J2HWZo8i0iwa81xOH4CWwADze9XmPyFRwt1aL8xYsdjW0DEj4kK0u2S3AUkFUoYoZWh/7ijnjhnracOjpzyLlkRPd8VUT/CcP6DptZqTrYjvjzks5MOIQ6otvuGDH67P/+Qo7/OXLqpyOtJQzDRkvaPKeIH7yk5/fbnk1KsQJeMSDbaxGmiGkgi8AagsKXkcPoikyF2vBEVLJvbQI3bllvpEhJWmHHSyRr9ZP0mkqmp27I33xp+yy1XcBwYlkcZXHiA2jKiZ5PWI01tyGYPIho+Vya+dCfIDpvXjXZ1g12ivq2dg5ctyJTMsvx9MpdBEh7woupn6kIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4/Q1qtAaeNj0MzmIDXdCwdyG225DPabeSam7D44HEfE=;
 b=ceRtDaL/JCoYh7W78ftPkN83HsRz4kHZR5xHRkDIaSdZD9SxQz4AShTUXZOs6RQmAWgRIAu95p1ZUISBEPChtuir6q6rbev8fRoudJ0JjxK/Idz2FSxVuboMSkO52WNDJlP8uUVGH1eeuvsLSzNkj9GTb8V2mnJaoQsCXl5S//ESIvP8QIV3fCSQI/8SRD2trO+SXvgvWgVsiKcHuKWtSY3Hoiv3t0TlKn2AJOfKL/XiHnT41dQzV95WWNcyzSO5CY7MxnyyhI0E15kNF7BwObXr1YliMja4wCn6hPA8Je/K0wzj6RZ95cE4TfsCrw0IlmCNpyt/BJLnbAMqvaj/qA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by AM0PR04MB6804.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 25 Dec 2026 08:20:13 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%3]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 08:20:13 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Subject: [PATCH 0/8] ASoC: Separate jack GPIO acquisition from card binding
Date: Fri, 25 Dec 2026 17:19:55 +0900
Message-Id: <20261225-for-next-v1-0-2fb051092f4e@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACsnLmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNT3bT8It281IoSXYNk07Qky6QUY4MUIyWg8oKi1LTMCrBR0bG1tQB
 zeoAcWgAAAA==
X-Change-ID: 20261225-for-next-0c5fb9bd30d2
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
X-ClientProxiedBy: SE2P216CA0104.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c4::8) To GVXPR04MB10021.eurprd04.prod.outlook.com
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
client-request-id: dad7e500-c299-4659-8f00-6dce4c198985
request-id: 22ce6551-e408-4150-e780-08df625fe5c5
X-MS-Office365-Filtering-Correlation-Id: 22ce6551-e408-4150-e780-08df625fe5c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|7416014|19092799006|23010399003|366016|1800799024|56012099006|11063799006|6133799003|921020|18002099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	VhINOWyJSXOGXZD6ON+f1WhH1HR5ldMHqPuwmt+kTVXxVDekCj5Xtc+PEiO0GtE/QJBYBC1bU3lnfpkgMFkREcdg05pRSv81RwhB2ImRaQvBFFvebUYwcI3ezEJXXjLDPGrZNHK3BuYQLKQYhpx44ZSg82c/+y8uQtE37V0B0eUXzbQdAqcHjC4rFFydU3zUGGnmUHD7nKFCPOjivgIdV1XKZMICP8pTJX6qPrqMdM9RezpVTBU5cYK7ZUXqOY0SlbmLy5Vcw48YzPGIWf3pCpkVQtt6FxntFR+LQW+4YxuxpaTYMnhevi0t2BmOP4PA7pq1p657sxGRhYyKPX+Jgq4Br6rGQV0cbEyO1NJZDj/bv0inFTgIRix38xqGDYq/yztN8YZS5fh+XPpQ2wVwCCi9j/2dsVa4LBq4KYqkj9mUIc7v+90/qkeciXLrI5Y/1AihMaQ+XaOK0B2cTjy2hs5MXiHoTITVKYxIQwIkoSXgSFkCJr1P2CIf8/U5CaoWQkN0k9jfduCpfWwiCJiFMUcdp0oUy4T2bglN9JzsEYBUwQi/gwItLV8p4huzRAP4SpsFWrK+Cdsr6NGLeaIS30+cBiYas+o9E20a4AifXYnTBb+hIOX30Lcz9MbR07VmTK+rUIAsOo0UQ9gvlkfyZ8w5D5ozeXu9B6Q5i97hNbHEYrOu4BQAchKGyioB9i5aVOE9Qk4caT8BoF2sXMa0Dg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(7416014)(19092799006)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(6133799003)(921020)(18002099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MTlpZnViRTlMZCthMVk5RmpqbEYyaUh2bzV2NVhtbUMwSHE2RUpUQkErQm9u?=
 =?utf-8?B?SWJJdnNzVk5uMHgxeW5tNGR3Z3hyWVV1ck9EV0YwVkUwMGVuNmQydjd2OHBy?=
 =?utf-8?B?eEt6NE1FcFBYM1dMN1pFYnpHczN3UFlyalp4ZDhZZnIvb0dLY0swVUw5Zk1Q?=
 =?utf-8?B?THZINEVNZSttZFNIek10WXFLOHIxL3JnU04zK0NoSGJvK1owT3liYVNXTWhy?=
 =?utf-8?B?S1lDbkgwUEtKTDU3UHpMRm9tM2pLMjNzcXJ0ZzJxM0ZMalZTcldleWNKNDJM?=
 =?utf-8?B?bjUwbCszRkdpZndING8xbjlxYzF5cnBTeFRrNTBRUWFHN28xanJ6VTAvdjFL?=
 =?utf-8?B?ZHNySU52WG1jczhlckJGTHhldVIrbElFY2k0WTZ2OWk0R21UWVpKSDZrOEs0?=
 =?utf-8?B?KzlVejd5cHorK2F5QldZcDBOYllBZDF5ZlIzRU5uZ1lQd2JXWmxlcVoyaGZD?=
 =?utf-8?B?N21qb0xURXhONUdEck5tMDZFTEZ3RzdYTldWM1FtalRBVVhYUlJQVlpEV3VM?=
 =?utf-8?B?MjVSTFo1ZytiWEZPT1ZxTVpVaWhvUzEzcUZlQTNhT3J2cXZ0ZWp6VmRZTWJ3?=
 =?utf-8?B?NkdsR3hnWE9neFhSaitmSHlOS25KMUVlcXNhTk44cmFybXZ2NTJVUlpRZWtC?=
 =?utf-8?B?bTVKT0VVMjlhMXpiVkdnT3kvRXlCNDI4UHlJbnRkMUtrY01XR1d1ZlhHWURj?=
 =?utf-8?B?cG1TZjk3TTJGTDI5ZUdUaVgrWWRWTVVGZjUrL0NYZFN0YlN5NFBWeXdlTHRW?=
 =?utf-8?B?NXNLNkhiclUvdEF1SWE0K2xlMG1sSUEvbzdVTmZsU0wrN0htd3VvTEVCV0ZQ?=
 =?utf-8?B?ZTFodU5OYndBL2dTc0pOenJZVGEwYURPOThCN2I1US9PdDlWdG12SHplT0c3?=
 =?utf-8?B?QjY0QnMvWmJKRkM4Q0VEMHhnRFFTN0piRUdvNFZXM2NtMFpoWWkzL0l1RHZ4?=
 =?utf-8?B?ckJZZVdNSlNNY0FwZzV2M3ZYaG1RUmNlN3hQR3plc09vTUZGSHNjcTV0clIr?=
 =?utf-8?B?alBYSlFnN1dPZW5WaTAzNllyTkpoRktIckVEaWV3bzIvMW5uLzZYcEZaN2M0?=
 =?utf-8?B?ZlBKclBGUXhuY0ZCUkw1U1A0Q0JaUE8zKzFocHJnME9mTVB0ZWd0SjdxeTBT?=
 =?utf-8?B?K2lMOVVHL0tNc1RzbmtYV2J6U3l2bWtMRk53Y0owc3F3SGl4YUUreXZUdG5s?=
 =?utf-8?B?NXJkNGZqeDJVUWFvV2IzdzE1anovNUkzVldacmNEYVNidUdQMFFaVE5YQmJK?=
 =?utf-8?B?cGpsWmxHcGJjbkErSTFkdnZ3WmlhU0phZHozaXMrVzdDQzU2NTc5VnRDSFZS?=
 =?utf-8?B?Y2IrL3RTOVc0dlJBRE5pN2V5d1dxTGJjdi9nMmtxa3MvWUhjdzVSbVUwSFdI?=
 =?utf-8?B?OWdwenNkdEtCTnYxUXk0TTRLcnJuNFZtS0tTRUpDekFwOGgySVQ3aHVlTG4v?=
 =?utf-8?B?S3RsdCtIbGNtTG43Q1kxNjhWR1RBaFg5UERvdWk3ZmhmYlRZTmxhT2tRWEZi?=
 =?utf-8?B?QWp5OE9uRGNEWFZvSXlQYTJMamJKOURZZVdZSUNjbDZieDdXdTl5aVpWUWlV?=
 =?utf-8?B?TW1rRVhudFFCMXVtY0NYZGhBL0g0c1J6QkE0TWJUSHdVamtjUEhPT1NaZXIv?=
 =?utf-8?B?RlVpeGRkTERxRVNhVVlUMW5LZmloVzRGUXk0OW43eEM0NnVpbldMdThUQ0k0?=
 =?utf-8?B?ZXY2czNzOUZpR3orcTFvNzd6UVIyQnhyS0ZGcFpNYUZGR0VjSW5OYmJIM2FY?=
 =?utf-8?B?ajkzS3pyQkVLM3hGLzNJUDhpbUJlYnNINmVIeXljN0M3QzRJdnNsa1lkaEtG?=
 =?utf-8?B?ZmdPbzkvK21xcm9KaFlPZ1lpenYxdUNBcmFvVFFNQVFLcC9xMW51d1QrdU5p?=
 =?utf-8?B?dFA3WDFObkg4UmRvRDdCRjVMcFljeVdvblNnNlVpRG9LRWEwUTZSQ0ZqUWlL?=
 =?utf-8?B?cmJRa3BvTUVtLzRBS3NCWHVzOG9UajBSSDNyaFFRdnFwUW9xNDlIejBBOGVj?=
 =?utf-8?B?aElLU1BtbWVCQjBCbDVNZkdCUW1QSFI4SEhyYzdNQmsxSjFhelE5QzhlQVpn?=
 =?utf-8?B?YU9teTFmZ3JzaWt4NVRuSXVJVFVVVUFKL1V5eC94YWJ6dGtxMVlGUGhxWVM3?=
 =?utf-8?B?cjYwUTBqeENzTGhmM09jQ0VNL0N5b0Q0Q3dvZnN6ZjNROVovaU1MdDRTVTZO?=
 =?utf-8?B?UFhvSkplK3RhTzRMYnVhUEVwOWVPRDVjQjVtVUN2QWphQldHWXpmVkhrVzh6?=
 =?utf-8?B?RERJdnFCc2hRaDV5eDdsTGU4V0RCNllpNHRLVnoxOXpmWVpGeUU0ZjF3Tm1F?=
 =?utf-8?B?ZEdBVERLR2xicmhFdHpQL3RRMUtuQStnektqb3U3TGtVRlppZXl2OGxoUnBQ?=
 =?utf-8?Q?9OGg6qaHPIePt98jpP1Jar3rhVmA3uwRhNs9B?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 22ce6551-e408-4150-e780-08df625fe5c5
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 08:20:12.9010
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UdRwAHaDmAE4dGTx6Z6qY3SA87WoJJMDhmg/+THRUfXfN60HiVp4YL0qXT0Bk902zC3vkGptWD6IViM1rSXNWRGwiPwnXqsR4f34zhXXAgPqAeatelURXY/ZMCJR2oaB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6804
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looking up a jack GPIO during ASoC card binding can defer the card
internally while the machine device remains bound. When the GPIO
provider becomes available, the driver core can retry deferred device
probes, but that does not trigger a retry of the ASoC card.

Acquire jack GPIOs before registering the card so provider deferral
reaches the driver core. Keep ALSA jack creation and detection in the
card bind callbacks, before ALSA card registration.

The card and the machine device also have different lifetimes. Keep
the GPIO descriptors until the machine device unbinds, but stop the
IRQ, PM notifier and delayed work before DAPM teardown, including
on partial bind failure. This lets the same descriptors be reused
when the card binds again, without touching the legacy jack GPIO
devres records.

Patch 1 adds an early card removal callback. Patch 2 balances GPIO IRQ
wake references in the existing jack code, and patch 3 factors out the
attach and detach helpers. Patches 4 and 5 convert the generic cards and
fsl-asoc-card. Patch 6 fixes RPMsg reserved DMA memory lifetime before
patch 7 converts the RPMsg jack. Patch 8 removes the unused simple-card
jack initialization API.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
Chancel Liu (8):
      ASoC: core: Add an early card removal callback
      ASoC: jack: Balance IRQ wake references on GPIO teardown
      ASoC: jack: Support detection on borrowed GPIO descriptors
      ASoC: generic: Separate jack GPIO acquisition from card binding
      ASoC: fsl-asoc-card: Defer machine probe for jack GPIO providers
      ASoC: imx-rpmsg: Manage reserved DMA memory with devres
      ASoC: imx-rpmsg: Acquire the headphone GPIO before card registration
      ASoC: generic: Remove the unused jack initialization helper

 include/sound/simple_card_utils.h     |  15 ++--
 include/sound/soc-jack.h              |  13 ++++
 include/sound/soc.h                   |   2 +
 sound/soc/fsl/fsl-asoc-card.c         | 106 +++++++++++++--------------
 sound/soc/fsl/imx-rpmsg.c             |  37 ++++++----
 sound/soc/generic/audio-graph-card.c  |  10 ++-
 sound/soc/generic/audio-graph-card2.c |  10 ++-
 sound/soc/generic/simple-card-utils.c | 110 +++++++++++++++-------------
 sound/soc/generic/simple-card.c       |  24 +++----
 sound/soc/soc-card.c                  |   7 ++
 sound/soc/soc-jack.c                  | 132 ++++++++++++++++++++++++----------
 11 files changed, 286 insertions(+), 180 deletions(-)
---
base-commit: eaaf7f79bea5c7341e435014631eea2bdba91ee1
change-id: 20261225-for-next-0c5fb9bd30d2

Best regards,
-- 
Chancel Liu <chancel.liu@nxp.com>


