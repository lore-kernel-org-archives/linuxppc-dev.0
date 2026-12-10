Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3187606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 06:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jqz5SJx9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlMgz2c69z2xnW;
	Thu, 10 Dec 2026 17:07:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796882879;
	cv=pass; b=fxnFmm9uvRAXYMklxNRKMonGRkoPsBpC+Ev2I5pCgEoQ1T6DO3RwLJXA2NBluFjOSC+I96+9Kjz+7dPKKz7DMbc5UPhZ30M3UZTz9Ac4mDAx+dKgR+F5xdJsErw2Es/2zbvKm37IJkE3m9SmNX0XR5dLPo5c+XaTs5kK+ySPdWmHg7RZv9tr1bi4gDduDDFLsfpHwlEvKvHKdyokddoCghpb2G1MCii6SdEM1e9Wgx5ZntpLR75DpgttVdKoZpRY3BCDfJscZYricevF1TiwYGKTQaa5SRwoP/ah3mEf6+/bxqPtQOGS9JS6nPlAt6UMADgyeRVtZ82Ze5RoSB7gkg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796882879; c=relaxed/relaxed;
	bh=GqHqv4n7miYuvIGdEekxbOrbuH/4C3GKey316UsQfOY=;
	h=From:Date:Subject:Content-Type:Message-Id:To:Cc:MIME-Version; b=oV1D9AR/OlaL8fx88ejuVzUiNDhTvy8xp2dirG6lDELYy3+7bskhZJ6VJ4N41zaSVcV18gtB/tqq0Q9KDGZ82V5TYQnBuutCe3Ani/M6+LEkoGS0fMCUWE6gw924Pg0HJAxpFr1HQEGxntBLxMjQdKupzpfpfjshqpr/FNGJquzHHsaLjRjq6TRDWtK5uROoDTDqeQ0ntZRDSCTuQK852/t28R3M7ld4noG5MiW1trDr1fhT98IvmlntHxCXi0LZqkqvRjKItH8QueCAZP3G3xZKmnlXgy+QTa0dczO3qLdbizOG3XbR/kY4tmncbS9no2vTsXzO/EjRnQ0BMRKHFA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jqz5SJx9; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Jqz5SJx9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::3; helo=du2pr03cu002.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlMgx4DDzz2xlq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 17:07:57 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JvKWQLhY5mlxH+ucXMZm38U9pKiLxng7GTPayuGcypwHFV0WZfTpiSOcrdtgcJ6os6ihlyqmrelInnfvajJJixTyYEW2GHt/92mZfsfEraYx6mmJ+WkE2p9cYuWPtBck0GSSFpdtFGU8u9fMOpbSLXhAg4pU5dbxLcUWUECaHwthE58AXHB4urE/OGK/tj9QB8ZRB9zjr6WMpN0L+HEn7JH1TZgigeEvc4IYduHZsijmQNvTd1QoBvEPVbidRgW+JSLfrGsSQxXKyCZfnS7PO9pBwEsORhXTQ+iMR+ngNDxaVqPgE/onoUgeLYEHsFPfSj5F/lO5ICDK02AhYi7Wug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GqHqv4n7miYuvIGdEekxbOrbuH/4C3GKey316UsQfOY=;
 b=AZuKDjImSMAzSUZtuO4/aGecD3hHMmnf5PIOmsQDxQ/7l7A0qdX+tnv8323T+9GUX78J0Al4XX8FwnHvCZHoxBn4IOQAnvOXcOIS9Tcof5afe0dzO7dCi+KwJgNcsIRyKx9VlslRW56i846OYZNyTvuc60T3TtFpeBSIgJvhF8ThYnWcthEuEGF4SSZn5ReidMq4mXkw7p43qBiUHrCegchxEISoiu/A8qdeoewLBcs4lcdg+vfyTSwIyVlfYguCn8whRvbXAdsKMmqewSjI7gaenKcK2LT9oX20dJuUgu9Zy39eTieKENxlDad90LaPk+xcoWTsq+pX5aKlFbIkuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GqHqv4n7miYuvIGdEekxbOrbuH/4C3GKey316UsQfOY=;
 b=Jqz5SJx9TJTur4JDkdmMn8YyuUJmS2Hn1wniQheTnKXJKM+jvr+CdiU7l+86Dkl223zKab4AZaPkU8Jhfs8vPOlefRnHPm/Z8TZeikY07HkxHn6xCycCORm9BTtcfbMKkcKErNNMJsIRq5v0hXsQZH/NcvD6KiCv7X6jYEMdiljsHv6eANG88dot+FtcZvNmotVpJXJ/4p3bWjyGt8XQTZGYvy3JwTFeIPmPLm3i7XIFAY8TTE9zQFvRxwUYmZ1EO+8v2zdICtXjUSvJeLNq4XW0f9OrP3GLmib7OnT0A9Tvkj3Z2ygAuJZ2GHwjK1h6qhrX7R2IJMQXI/ZFfBXq/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by VI2PR04MB11001.eurprd04.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 06:07:39 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 06:07:39 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Thu, 10 Dec 2026 15:07:28 +0900
Subject: [PATCH] ASoC: fsl_rpmsg: Add sample rate constraints
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-for-next-v1-1-b084a86ce982@nxp.com>
X-B4-Tracking: v=1; b=H4sIAJ9BGmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3bT8It281IoS3UQTc+MkkyRz05TENCWg8oKi1LTMCrBR0bG1tQD
 MMRBFWgAAAA==
X-Change-ID: 20261210-for-next-a473b4b75daf
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chancel Liu <chancel.liu@nxp.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: SE2P216CA0073.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:118::16) To GVXPR04MB10021.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|VI2PR04MB11001:EE_
X-MS-PublicTrafficType: Email
client-request-id: ee1b5d23-322a-4bb1-a05b-81b8883854c5
request-id: 8d2a332f-b184-43f7-d423-08df5683e47d
X-MS-Office365-Filtering-Correlation-Id: 8d2a332f-b184-43f7-d423-08df5683e47d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|19092799006|261026140227099003|10067099003|261028144727099003|260925022911599003|260925021311599003|260925021911599003|261022105027099003|261009223027099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003|18002099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	vJWfda7rbkRowBhsnuhCHXu0+61RhlTQJWNvXfYOrghVYnbzx/TFNhmM+hWfxhPBQ49IwKbborU4xHGmjT51ZP9o7cbrhaS35Fb3fzpIwlFRetg/Kmc/p3UkmR+rB9sWge12YIdqTDkQ0QKKrd3GRia4z7PxpDpOoJwi4yOSppXw3tgm5iT+JIuDPf6RNfP0BlQWIPj5CHoIRe779jys4Tuqo69lAxA9T85kcnOuyyD/28c0RckLXHrMlaNx1PWKPnd5jPs4rtnuurNxfctLQ77Z65OaUQD+rjhDLev0d8vt4TFI+A9ib9hTO1I7mUDgF84ok3rYE1ZFlBO5rNywhD+mgrHyrPNij9SZBrwBrShTI1YYPHLzNgHb73PbhpYbMuNmU19wm05crXmxZEaCmBD5W5jt3pYd/SaTMijhMqdL47iDUEyQR3nPXUvUAJ3fFri6W5Z0C7iCwt0/5EnBeFWms55J1wBHwxsnaC4FjKZHHnhqOybh1tTpS+m1hhONJWfXa0lVXp7cA9+jIBTSVuYuB7NSLadLpszs1GJUvqbqVO8R/cm9UdHHYCldPSdsts/gSZENxnWyCi53cIeQig2g9gw7yuAyQA28Mk8AfpgasKtWK+B6TNlvcfn2nMYIgVJ2PIUh3B/HQ8aVVG6RIPQq2uWDgzYEohc5IAUUqkc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(19092799006)(261026140227099003)(10067099003)(261028144727099003)(260925022911599003)(260925021311599003)(260925021911599003)(261022105027099003)(261009223027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003)(18002099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U1BoSzZ3QTNxUlp3VGxRZE9relBNdzM4NDF6TlNMckhsT1hZV0NMV1RFVElz?=
 =?utf-8?B?ZUVsUzF1amVqc1Ztd1N3OUYxNHdJSnM3RXM0dzhpeUJwcGFmcitJYkp6bFhK?=
 =?utf-8?B?c1hKdFJrYnpVWEFycTdCR1VuVTJvZUk2MjBicFBnNUNHUUhQVlE0NFgyd2l3?=
 =?utf-8?B?M0hwbEpRTUs0MmV5cGZTMlJHSzhBanpielNxaDhmSjQvbEpPUjMvdnFPQjRC?=
 =?utf-8?B?OWM1Q3RIcU96MUZZWkZlTTVYREQrWW9rUmRjbVQ3cVUxNWJrbFVLUHhONFlp?=
 =?utf-8?B?MTNIbWZMd3ZTekxESE5SMGtCbWVYditwRUg4QzlQYUlONi9GMnJIeWJYOFF2?=
 =?utf-8?B?b05Cak5PZHNyYlgxWTN2a0pGa2xKalRtVUgrVC9KSFIvZFF6eGtLMW5YeG92?=
 =?utf-8?B?Y25SN0d3SytBUmE5Z2k0aWF6VUJ2c25OYzU4K2xXcTFBcUNTOFplUEJaZHhV?=
 =?utf-8?B?a3NUUG5hckJ0WjB5ZGM3WEltajg5ZDlaQlZSdHp2eTE0K3VlejBHMjYwMkVi?=
 =?utf-8?B?YXZaRmk2aGgrOWRaSDVDYmNXeGlOeTltbGFGYlMxVFl4QVhDaEoyK0JBTGJL?=
 =?utf-8?B?dENEMS90aGZVaG9XbmVpWFpUTU9CNWNGQUNFb0JBTnJzYnNtTkhhNTRLdE44?=
 =?utf-8?B?Vk1xbGE4cXpVMk9ZSHdVTVU0MnV6TmRad08vUzk5ZUd2cEY3VVRDVWpleEZ5?=
 =?utf-8?B?ckYvbjRSNFAwOGg0TVFsd2gva2c4bTFYK0dkRTYzcDZPOGZ3NHFmVk5YUTZx?=
 =?utf-8?B?ZWFackM5K0UwQmNTcUpDdUx3V0c4Y2pQR0c4bktnRE9Pcmt3YmZxVUE4YW5G?=
 =?utf-8?B?ajFCWmM0NUFoTUJtMHVXL1FTY0tFeFp3MkVpUlhxeFI1RHRQTG1iWTU4ZFZN?=
 =?utf-8?B?a29FMXVZN3FIcCtGY3c3a21RZkZ5bHl5bEFhdHBMTlJoQW5JUmNDbThXNGx3?=
 =?utf-8?B?dU9DdzcxT1B1WmdyN2NjSCs4MDA5RUx6U0VVUkNWaU9BNGVQVkZmZkk2UzFq?=
 =?utf-8?B?WXBUQ3lGWWtxU3REMEVoYkR1aUtPT1Bhc3VxRzkzdnBXOGxGRTdMVElHNDdL?=
 =?utf-8?B?Yy83ZmkxZkVCQWZDNEloZ1l3cGFQMmhyRi95eDVFM2E0VWdtWHJWNEtrMjVl?=
 =?utf-8?B?KzhJODlWam55bnNPYW5KMG8rT0ZUUk1XdHJ5bHUwRVIyZklydHNXNlM3Z3Bs?=
 =?utf-8?B?MkY3WXB6dXpGSENTUEZjWVNORHJRa3JSSTJUY0N1aUFIQnNDNk9EVVZKZjZk?=
 =?utf-8?B?ZkFOU1Jwb0JqNjFJTHhDTnN0b0NRTEJtR2lSZkNrRi9vQWVGSWlNc3J3L29z?=
 =?utf-8?B?NHJ5L0FYaHZWdUIwM29sb3hRSW9NNHY3VVltS1IxLzZKNE1icUFnMk45Q0o0?=
 =?utf-8?B?Um8rY3grSDRYKzNoWVRRTkdHekIxMENZYlRwRzl4SnlVK2VNK2w1OG11M0lh?=
 =?utf-8?B?Z3NzcVdzdjE2ZEFFUHBRVEJBRmpPcGVVMXo2YmtDUldkVmFFQ1BnTlFGL0dV?=
 =?utf-8?B?eEUwbm45YmhVV0dHOC9PYmZtVzVndXJhTy96Rm1EaHcvcS9YTmtGbjgzRFYz?=
 =?utf-8?B?Z1N0TWlpWjJTc3l0Yy94alpqRDhSQmwvb2VmdHlKUXh0VWxHaERwQy9BN2JT?=
 =?utf-8?B?d1RnZnNCZlZ6blR0R1cxbWVnMTUxNTNHcWNTUHFrVlcvTlFab1h6N0daRkFs?=
 =?utf-8?B?dlNUaGJMN0E5SHRBQkNVTSszcVM0V1plUkdqbjRTbXF4OHpMRS80MEwvOWJl?=
 =?utf-8?B?Z1FHUHUvd2pCOTJjWkJWL2drYUcyOVRWMzMwNzVRUXJXNkhDMG1SZmg1QXRC?=
 =?utf-8?B?RVRpZjh4YVNsWVRoSGt0YmVaalkzNE5iSjBKMFJKT0tlNmVuQzI4SkZnU1Js?=
 =?utf-8?B?L0lHQWdsYkwvcFpGVy9ib2tqVzN2em9RRDN0SExkVDF5bzZtdnpOeGdSTWZm?=
 =?utf-8?B?bXRaL1AweHZEUzN3K0RSdWRMZDM3MTlqaTVCYXZpNEJRdHZzbzR5QklzZUlV?=
 =?utf-8?B?U3ZCVm9KUmlSWVo4UStUSk5BWHhLMnM2cmhEbUtDaXFmeCtaT29vS3dkbitz?=
 =?utf-8?B?MjdmTkVkdkhlSUxQbWpDNXQwNU5RYjZDa3grUElZSzAvaUpxdytKM2RGVDI5?=
 =?utf-8?B?amNmN0lMMGNaeXUvUWtCdVhsUmlxQWJiWStpcFBSQ3pRL3c0d3F1LzlGaDhx?=
 =?utf-8?B?eUdDQzRsSEVlNHNiM1JNcFIwZjBCSlZhdllEZjBmMHk0a0lsRkZ6WmhvVDZr?=
 =?utf-8?B?c2dUSDU5Vk84YTUxZkZqVnNiTHhtV3dlU0xGYjNPSUpIQkRCa2htR29iVk5M?=
 =?utf-8?B?WlJDQ1FmUnVsSmJrUXJUUlgrWG5WZjdWRU1ydThiM1U2Ujd0d3lqcTVuL2F0?=
 =?utf-8?Q?he3KJvjM10BH94jJAtoKwszLNiyosHZL0VtWK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d2a332f-b184-43f7-d423-08df5683e47d
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 06:07:38.8822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Uk4QkhTAE4co4y6lWSxzJbA6z9MaSjGEW3s7iY3I7a0jBxJd8S8MTNndmUyaxrVAeINM2zBFHAHTKBeF537X3lSHYf9OjE7mpxmR1Lrx7QgX1KY5WGROJZIuFJFLabK1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB11001
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chancel Liu <chancel.liu@nxp.com>

Some platforms support only a subset of audio sample rates depending on
the available audio PLL sources.

Use fsl_asoc_constrain_rates() to build rate constraints from the
available PLL8K and PLL11K clock sources and apply them during PCM
startup.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 sound/soc/fsl/Kconfig     |  1 +
 sound/soc/fsl/fsl_rpmsg.c | 10 +++++++++-
 sound/soc/fsl/fsl_rpmsg.h |  4 ++++
 3 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/sound/soc/fsl/Kconfig b/sound/soc/fsl/Kconfig
index 72feb0ca427a..b6fdb57084d3 100644
--- a/sound/soc/fsl/Kconfig
+++ b/sound/soc/fsl/Kconfig
@@ -133,6 +133,7 @@ config SND_SOC_FSL_RPMSG
 	depends on RPMSG
 	depends on SND_IMX_SOC || SND_IMX_SOC = n
 	select SND_SOC_IMX_RPMSG if SND_IMX_SOC != n
+	select SND_SOC_FSL_UTILS
 	help
 	  Say Y if you want to add rpmsg audio support for the Freescale CPUs.
 	  This option is only useful for out-of-tree drivers since
diff --git a/sound/soc/fsl/fsl_rpmsg.c b/sound/soc/fsl/fsl_rpmsg.c
index 7782c1e5d4e8..f71da1ed9c2f 100644
--- a/sound/soc/fsl/fsl_rpmsg.c
+++ b/sound/soc/fsl/fsl_rpmsg.c
@@ -15,6 +15,7 @@
 #include <sound/pcm_params.h>
 
 #include "fsl_rpmsg.h"
+#include "fsl_utils.h"
 #include "imx-pcm.h"
 
 #define FSL_RPMSG_RATES        (SNDRV_PCM_RATE_8000 | \
@@ -99,9 +100,11 @@ static int fsl_rpmsg_hw_free(struct snd_pcm_substream *substream,
 static int fsl_rpmsg_startup(struct snd_pcm_substream *substream,
 			     struct snd_soc_dai *cpu_dai)
 {
+	struct fsl_rpmsg *rpmsg = snd_soc_dai_get_drvdata(cpu_dai);
+
 	return snd_pcm_hw_constraint_list(substream->runtime, 0,
 					  SNDRV_PCM_HW_PARAM_RATE,
-					  &fsl_rpmsg_rate_constraints);
+					  &rpmsg->constraint_rates);
 }
 
 static const struct snd_soc_dai_ops fsl_rpmsg_dai_ops = {
@@ -271,6 +274,11 @@ static int fsl_rpmsg_probe(struct platform_device *pdev)
 	if (IS_ERR(rpmsg->pll11k))
 		return PTR_ERR(rpmsg->pll11k);
 
+	fsl_asoc_constrain_rates(&rpmsg->constraint_rates,
+				 &fsl_rpmsg_rate_constraints,
+				 rpmsg->pll8k, rpmsg->pll11k, NULL,
+				 rpmsg->constraint_rates_list);
+
 	platform_set_drvdata(pdev, rpmsg);
 	pm_runtime_enable(&pdev->dev);
 
diff --git a/sound/soc/fsl/fsl_rpmsg.h b/sound/soc/fsl/fsl_rpmsg.h
index 1b1683808507..48cd9466a882 100644
--- a/sound/soc/fsl/fsl_rpmsg.h
+++ b/sound/soc/fsl/fsl_rpmsg.h
@@ -6,6 +6,8 @@
 #ifndef __FSL_RPMSG_H
 #define __FSL_RPMSG_H
 
+#define FSL_RPMSG_NUM_RATES 17
+
 /*
  * struct fsl_rpmsg_soc_data
  * @rates: supported rates
@@ -43,5 +45,7 @@ struct fsl_rpmsg {
 	int force_lpa;
 	int enable_lpa;
 	int buffer_size[2];
+	struct snd_pcm_hw_constraint_list constraint_rates;
+	unsigned int constraint_rates_list[FSL_RPMSG_NUM_RATES];
 };
 #endif /* __FSL_RPMSG_H */

---
base-commit: 7cd3ebc8adb0183986725d8ac04dc2694eb2cc57
change-id: 20261210-for-next-a473b4b75daf

Best regards,
-- 
Chancel Liu <chancel.liu@nxp.com>


