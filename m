Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D245606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 08:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=H+gevq7Z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwdwD1cG0z2yNj;
	Fri, 25 Dec 2026 19:20:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20f::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798186844;
	cv=pass; b=bZ7ivIvKQlnotukIt/TeNj7U60PDkyQt1AANu+zMk2DQmKWGOT2M0p3DDOBSnBpJVF5DfWBaINpxXqRWloZ0leiesd1P4hxfmq858byzSGgIJuc+Is3qxLSn1Bh9l79B/DvQI9cUY/5sw2qh+YMKTDm0UCKEc9lllmvw3nfee5IimKaTwH1oUYfxyPn3l8SUvlmWWFuiYdDQ1jPWdN6H/tkuWnxeKmn2c1YMsNULm/RW/M68OQ2HRQQjH62wSN1NGgB42EYy3TdJZqs10zU70s01jGUfnxfpzkpdy5gS/yLfO/WbafEHF9xBAR5EZuGqKwH6uw+2zGYZwaVLRNylXQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798186844; c=relaxed/relaxed;
	bh=ubvP6X6BfvgsjBkygVQhBRiprSX2EStm4PpwYlGxAJY=;
	h=From:Date:Subject:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:MIME-Version; b=Sy/XQgH7BbY95Gx9JBCNAx7D1c8UPyAcDybB/7mjIWMHnQzTQo12x/05vH3fwZkc6Isd52MznlbqPHgPxRQ5ugCyI9PB+md65rfLuJLLrBbuZWWS5Y5jmusGXcJGsC9NnB7JcG1FjmLvNV3QgS1PICvdGBqummm9HeIJmUzjz2yua5StW5I0V5MPrTrensvvmzmNGvyt9Wx912zdrZY5Jit7iKuQC/g0Z9nLuHNcuJcAMqFruvJvjD1KLxNiJEBSIsb0RbCKGINymMsNKa3zULLtsPxbLxHUMNZpyBdCJIw3wqRRKOmrLDAYknwx7wr6V7xbvxVvYyii88UodK01jg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=H+gevq7Z; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=H+gevq7Z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20f::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwdwC2ysPz2y7p
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 19:20:43 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hz8oi8QcJuQHpeZs5qQli0XdTfOJOqsYFYOS6n6pEVx3lgx3M2tmFNf4cFbzpsq/rmS9qjfSid4C4ZuHMHuuF1/0lpcyVRnV9Y4Soh8zqDcpWtYLI2PqvpDRCkoZUa+47YIedEWW/ihRGAH4H6jNl1z6CZ2au6cU6p45QfC2kBawRZsNCA5v1HX2UKqNBMsk9DMODrrf7/HX47x2Ig3e5O2Cfy1mk+o/0FK3J+p0K20q7fhGXDH+qfUH6J7SqQKh2C+xmc7A/e+IX9CBzbotp+T69DM8xUMR6EyA3kY994UFkJB029O4737GFFDWNOmAKygg9I9l2YL4C6P9aW2jkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ubvP6X6BfvgsjBkygVQhBRiprSX2EStm4PpwYlGxAJY=;
 b=Avs/E6Lt4DbPUwZyajvrDtH5586fUSwf6b32nzD/a1BBIlGv19/N5EZVFYtcRGtYpTEdUrTU9TYyzpKUJ/W/R0cHNLPyVTO+xggYygZ9QENBtUIZ0RAnNQzQzIOgYLRdyNMLDWiHB1kcAqTlRbg+K9M/iCO1LKeSGpRgivYwLb1D7bIige3/wcu7KIp501+joZ4wZ5wh+5X2FsWS4JwsDUIPrYLrurIgTNZXQdIM/Qb//QTmfgoTdbEoTSwS2dZW8orv7UG5nVHcPaTG6tCFZ5bpxuwBZTYb5k4aW5KoLyIdoFHsTRBn6LU2qKqOPA2ivu1x/wCC/p6gGpu5W0gRAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ubvP6X6BfvgsjBkygVQhBRiprSX2EStm4PpwYlGxAJY=;
 b=H+gevq7ZdtDKjxzMOx5766q4tJaYngQ2AzLSsMzx9KS4sCGzLs0zGCFXvXvUq5wu+KroERKocMeumkJytebet2Y2ACqQunAZZOOP2WaZj2RBfGCOi65gmUT/LW+V7IU3VH0RtOT5mh5CzLA+CcMh3iwLg52bw30lz70Gna7PJDVMVbHtri4rwMNw9cvoZqE2FCNyHza0BzkB76K/38QSYxAOx3m1SuNa4Hhsz1NgHuFsZaVpzm2VvB94RnlYrfIA4ltNXFfQ+iNvdQF/nLJqqqGTjp7Suw+wyQDpMLvsYb2QkwxTAi0qYGne7Xh/4J7exJse/UuPJE9gCdWbAF7VIw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by VI0PR04MB10710.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 25 Dec 2026 08:20:26 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%3]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 08:20:26 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Fri, 25 Dec 2026 17:19:57 +0900
Subject: [PATCH 2/8] ASoC: jack: Balance IRQ wake references on GPIO
 teardown
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-for-next-v1-2-2fb051092f4e@nxp.com>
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
X-ClientProxiedBy: SE2P216CA0101.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c4::15) To GVXPR04MB10021.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|VI0PR04MB10710:EE_
X-MS-PublicTrafficType: Email
client-request-id: f3bb8033-74c1-405a-9917-d8ad6ac191bf
request-id: 9c1d038e-e8d1-48bc-e485-08df625fee22
X-MS-Office365-Filtering-Correlation-Id: 9c1d038e-e8d1-48bc-e485-08df625fee22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|261223233116899003|366016|7416014|1800799024|376014|23010399003|22082099003|18002099003|921020|261009223027099003|261022105027099003|10067099003|261026140227099003|261009221727099003|261009221227099003|261009223327099003|261102130727099003|261102123227099003|261009220027099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	YVYa+RFSU6Fq6XCsiub4ByOMh4J3TK+hUF/CkzqIzfr/QMzHAcCoWd1Y98G0Wh5h1LG/1Toj6lwch5M47bE85ewkkFoBnGYbHb6HuP3bk1sMkC2DfMG6HoW2RqPRsH0NSyqrKKwkyWD4NpXw1Y2w6WFEXaImV8SntCmWl+iaM/+eABTDNKm3VJzcu0QC++w0ut2AnsgpqWk/eOyB7O6Avbdxg1KRJ3r/EOo3XrCjoHIihzVt8iy6DW8GZ2NsqeUGLGHnGwsuMD9En7jFvR45XR+Zw9WOVdjyE2qj3sSCBLOKALvWbiwC2DorpLsn8SS5IvXpCC+aSrO3QIB1m73hkp02KYe2psMrrk/wMcgoM9PWz9SgqIhiZ4z1oVFsh31fJASLHgg1C3SAHQmdjmioUQVQzkUzBqGG3ei+BLLX3KeLoi28E1ZXfUDVpQlYACSfcycb5B3OeNWQ62MrYBYoiaAfBuYfi25Bi0eoNOraNTCtT5HhHnoSmFCIo58OwLOHkr9axOtWhMbPz/pDQ1HKVzj9YHJ4X1Di1JjcbjgXuOZGCjOWhv3xi5kkmPMNn8TZr5OEQiUSUl9gsvwZQWo+PG1oXStddRDraRCbAJNgvxpBgCanvebX7GQJePAEVNIPKd9jUl8uFurD59peZPF1hoJZzDN6D+xMboMCQzPLmMcuU/mFKFoPyiBZwsV7RbDd/YW3hr3iYlDhTTruDCNtMg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(261223233116899003)(366016)(7416014)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(921020)(261009223027099003)(261022105027099003)(10067099003)(261026140227099003)(261009221727099003)(261009221227099003)(261009223327099003)(261102130727099003)(261102123227099003)(261009220027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bkNaNEJkY0tpbmNZUlVyMlYxaDV2YnNGOVZhWlViWXh1NjdFcHhFKzk0VE5x?=
 =?utf-8?B?WFdhM0V1c2t0eC9pa3BBaHo2dEE3cUtsWVdLWHR0ZGp1K1NpeEt2V1FYRTRs?=
 =?utf-8?B?blZFMzdjRE9tM1pGM1dmKzlCMG80RDBTZDBReXpMa1V1WUxxNDF5ZDc2MjVV?=
 =?utf-8?B?Q1pTaUJBOXA2QXBzN21JRnZlUEpPRmp1Qmk0WWRNYVhvMXFyR1ZuYVhVb2dE?=
 =?utf-8?B?QlJVMXhMZ1VBeGh2SDZuaFc2NjVVdkFjaTVNeHhkTkxwYUtNWmFCbnBDMnhu?=
 =?utf-8?B?Y0lURjZLZnhlZnVyOXZnY2oyVW0xT0Nzb0JKWENBc3JiUGZYWExYYTZwQ1ky?=
 =?utf-8?B?ckN6WHBDM25oNEVUeTM3SHJ4bFFYdUFqSkp1bFB5UnNONWJuZTUvMFFTK0ta?=
 =?utf-8?B?LzNVdWJMbDFhU3pCa0tRdjVjbjEzb2Y4a1Jjb2RiQnF2ZmtGSVlQOTJKcUxY?=
 =?utf-8?B?TjNXRmg2Rk1JRTl5UCtERWloR00yWGlkMTlzOS85eWZySHRINTlIZy96R1ZX?=
 =?utf-8?B?SVU5ZkVkNFp2K3hzaU8rMVN1U0J0UG5lSnZuMmRUT0FmdGdwOFBvOWlzeWlk?=
 =?utf-8?B?TFpqTXNmL01vQmkzeFl3VkJQaTZFK3pRL2RMZmp3NUg5SlFDVGNuNGNhNnRS?=
 =?utf-8?B?TDBUTGhiM2svbWxZa0ZrUnpGZGk4eXg1WnZ5QktVeWxHWmVWNkpYdXMrM0Ur?=
 =?utf-8?B?c0hvelkvaTB5UGIzVUZja1lFZ09SZHNPc2tFWHFhc0Y2eHJXVFZIWVg3VkNs?=
 =?utf-8?B?YVBoUGwrMUt3bVhpM3BFbGN4aTFLS0ZkcVpMSFBFZW82cEwzcWdIRkpYYVly?=
 =?utf-8?B?dHR0dEJ0cENDUUh5dlAzdjBrUzJRYUcySTUySmJXNFZzd3dMbFZpVlM2cXRI?=
 =?utf-8?B?LzlqdEdTSGx3UkVRaEh1c2lQYWFWbzFxS3lSeUJiem81aGtpQk1kUlVPYXha?=
 =?utf-8?B?NTVqTzNzRWJ0ZjdIQ01nK0FENnU1dlRHZ3NKUnhhZW14RjlkWStsTGMrbUpH?=
 =?utf-8?B?VXFvNG9UWXhPOWpSVTJYdmw2d1lxQzM4b0krNGFLdnNqOEZZZ2NSYWJobEdq?=
 =?utf-8?B?b2pYbHVwSTZnejBJUHpFSnZYemZ2K09VTHdHZ2EzaUNkVzQ5OTFqRTdwbDNM?=
 =?utf-8?B?R0JRK3dPUXdGWnVaSEUwbXNhMTRyak9qOXp0YVBZbEJBM05OR3FJS3U1Tkxv?=
 =?utf-8?B?cWQwdWgxOEtWWGd6U3FhTUV3aUR6S25rLzFxUzlFY2F3MUQ1NXJ6Z2VXNUlH?=
 =?utf-8?B?UEZnWDBYWmZzS29UVURFTXdYQkhVWFhuaTUvZDFJbm1qUnlubGtMS2tIem03?=
 =?utf-8?B?RWRFTWQvMi9Yb2twZDFrRERIQzBTRzlJMExveHpidm5SMDltV0w3ekhkTmF1?=
 =?utf-8?B?Wk45U0pJdXdCTGVlNHpOM2xtRm9BQzl2WmlhZW5FSTB2djJpTElId0l0dVVT?=
 =?utf-8?B?RHo3aHltM1MrUXF6M0xvcVkvU2ZDbVVNWWlsOGVDbFVDZFo4UHVWZFJ0eXRR?=
 =?utf-8?B?OEw5TjljTEszY1NlRDNFYWRMMGx2bDlZSkRJWWhxY2ZZdnNHeEhab0o5ZDc5?=
 =?utf-8?B?blpjQmFkR2RhSFRyYVRsMCtISXR4UUdXUVV2Sk1XaU5NQTRqT296SlJXU2t3?=
 =?utf-8?B?YmVFTEk1ZHgwbWdpamVRalJwUnhEbVZoS0RrNEZJS3FwL1cvdkREcmZzR1hv?=
 =?utf-8?B?dHA1WStZTHo4VHhVSUlHbEZTVmZQa0srU1NNdEJDUlV0cGZod29xSHVUalFw?=
 =?utf-8?B?czJuRHJ5THpBWXlzdEZ4RGVBTExqZldHWU1OUERJRlVaN0h3Y2tJeHgzc2Yx?=
 =?utf-8?B?Wk5BeWsyV1NFNTM1ZnNOOU4wc01TZlNpNHl6c1YvRU5XelJiKzNLWGtXRHVO?=
 =?utf-8?B?ZlJCMCtqREFWcG9yREkzOERsUlVpeVNxR3VmdEt2bDgzQ1dqWmc5eC9oQXF6?=
 =?utf-8?B?cjNTeTgxQXUraEdwUHFENlY1N2h4WlIzc0FpaDNmUC92NFhteHo3b1Boa3Vx?=
 =?utf-8?B?aHpFYTJsTlRCMjdRVWdQdEhqcFBaTEJNOStDbGF5WnE4Z0pVVDQ1YU0xdHNm?=
 =?utf-8?B?bVRIWUxqWXVGaXBsZ3BNTmRCZWk1VlQ0RXBMOFRYOGZVbldFNkNyWVpIVDEv?=
 =?utf-8?B?UmR2OXIxdTZXcWRYVkF0dnozYjdSVmZ3Qk9qRW5oR3NQZnAvcGVTTmJjbnZV?=
 =?utf-8?B?aU9WV05TT2VrNU9vVDJneEpSVkdDQTJLaTZDMWZxS0Q0OGY1YzFuNng2ZWlr?=
 =?utf-8?B?MEp1b1ppSjF4WDBvNldTSGRueUtPS0RuTGtDY0dQblRlUFpMQlJveXFTSzFB?=
 =?utf-8?B?MDlOVytXVThXZ1dxbytXajdPOE9RQ2lMQzY0Z1dqN0ZERzlWZzBESzQ4dk9j?=
 =?utf-8?Q?fsSYj2JzJJbWe5k+zI6WuSzLJtbZfYqpTuAcI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c1d038e-e8d1-48bc-e485-08df625fee22
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 08:20:26.7902
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cCuXTAeS5I3m1hf7EVDi7GLtIvf9HZcKHlmvRQ6hpz/yDFafgejWLmECToiCdF3etwBocLm09NIVqeeaNTqOa8pcJY+R921AkTyuPuhhJtrrbuZpKH54O9G9Lg3Ns9UB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10710
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chancel Liu <chancel.liu@nxp.com>

Freeing the IRQ does not drop the wake reference obtained when jack
GPIO detection starts. Repeated setup and teardown can accumulate
wake references on the IRQ.

Track whether enabling wake succeeded and drop that reference before
freeing the IRQ. Keep jack detection working if enabling wake fails.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 include/sound/soc-jack.h |  1 +
 sound/soc/soc-jack.c     | 12 +++++++++---
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/include/sound/soc-jack.h b/include/sound/soc-jack.h
index 3a81d4b8ca8a..5bbf49fa14a4 100644
--- a/include/sound/soc-jack.h
+++ b/include/sound/soc-jack.h
@@ -71,6 +71,7 @@ struct snd_soc_jack_gpio {
 	struct delayed_work work;
 	struct notifier_block pm_notifier;
 	struct gpio_desc *desc;
+	bool wake_enabled;
 
 	void *data;
 	/* public: */
diff --git a/sound/soc/soc-jack.c b/sound/soc/soc-jack.c
index 05985ccec571..dede41f7a119 100644
--- a/sound/soc/soc-jack.c
+++ b/sound/soc/soc-jack.c
@@ -278,12 +278,17 @@ static int snd_soc_jack_pm_notifier(struct notifier_block *nb,
 static void jack_free_gpios(struct snd_soc_jack *jack, int count,
 			    struct snd_soc_jack_gpio *gpios)
 {
-	int i;
+	int i, irq;
 
 	for (i = 0; i < count; i++) {
 		gpiod_unexport(gpios[i].desc);
 		unregister_pm_notifier(&gpios[i].pm_notifier);
-		free_irq(gpiod_to_irq(gpios[i].desc), &gpios[i]);
+		irq = gpiod_to_irq(gpios[i].desc);
+		if (gpios[i].wake_enabled) {
+			irq_set_irq_wake(irq, 0);
+			gpios[i].wake_enabled = false;
+		}
+		free_irq(irq, &gpios[i]);
 		cancel_delayed_work_sync(&gpios[i].work);
 		gpiod_put(gpios[i].desc);
 		gpios[i].jack = NULL;
@@ -364,7 +369,8 @@ int snd_soc_jack_add_gpios(struct snd_soc_jack *jack, int count,
 
 		if (gpios[i].wake) {
 			ret = irq_set_irq_wake(gpiod_to_irq(gpios[i].desc), 1);
-			if (ret != 0)
+			gpios[i].wake_enabled = !ret;
+			if (ret)
 				dev_err(jack->card->dev,
 					"ASoC: Failed to mark GPIO at index %d as wake source: %d\n",
 					i, ret);

-- 
2.50.1


