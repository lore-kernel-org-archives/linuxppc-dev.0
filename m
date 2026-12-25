Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2770E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 08:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UgxvRphZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwdx56Dxkz3bwX;
	Fri, 25 Dec 2026 19:21:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20a::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798186889;
	cv=pass; b=Exsrq5W8rfHjg4JO146SEGNF0YgaK4CeCi1hATL5hJwWmvEHOBaSboLKW5RTbSU0cOcqtFwc5dxha5Ag7oaFDQ/dsHTiQ7nI22PkevR6qg8mik3GZch/79Qxw2QOSBTza94kTUxW9bTAJ/ycw2YYsY3pL+pTisf+itR0E3FijoCQgpMk/BH4wzVc3m4YAD+nSexKjguvwRJhNwnzw/uKOmkBW7vJa/3CIY3oQqHktAYEu9k5lD+E3+rEkK0pZ2J1ZkxsBJXlicYEqOP+S4Y3BuMZSsNCH3+3WXP4tXLhZMHCR8O6ar0dMjx3VdVFJ8ZoTbV3pZeppo/atLxv9Jo+Dg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798186889; c=relaxed/relaxed;
	bh=rE9DMLQ1uYqQcKIhQk7OiLQgNhDoM1FsZgb/jBr8jLU=;
	h=From:Date:Subject:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:MIME-Version; b=WBquJ1FGVhSr6Ebj/VXFXGK++en2RdhfH3tm4mPe15cQGjNnGHCX05bq3IeRGOaPE0tLmrYvyKkW9Uj5G4Whu/bHDvjpTzVECuV1Kh0Yj+RKOs659hHDUc5slav7xeh8j8d/Gu+rMH6b+vohU1P4dDHcnZzi+vH/FGKjZgAwrOfUzkfJ7zArDyFghzpWCJlMzs8R7jK4SJpvkLZXmOqJhm/ii/+3zLtDfZqPT2ronYcpMQ5+dld2vIQQSpfXaqpnq4I46E3JWjQvtXhBQPkCcch7517eJyg07xGZwqo1y4pgG+cVzNkpctigu/uCdNJ1SEZnMNXZzasYu18GVgMerQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UgxvRphZ; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UgxvRphZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20a::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwdx46fz4z3bb2
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 19:21:28 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dJUFxvDpVr1bCOuLNtLKmAjADgbZ7IBfDrpvXIpH82N0KNbyzucDkrH+04iPHxQtQAhHxnAByFxu0whd4Ejt+ZUHjZlk5GvbJ3F+7ht/tDEQzl3HIHNnxs8EQKoil4xAHollusnnbsrzXTZxQtZBA1K2fM+YsTCP6NKrfDDTqWo2PsK/N5ks2mWCKOkF6xqExtgWorKFcwAg9qfRqbKzqupp5xwxydqgChLIRu7PPwlmIAwOzR/XmK3wMfzXm9PbYi4G3pUi+xE0fFH/RpT6jT+i2uNstqjZoQC6EAZx3pQduSX7upwB8WRfqXZbp1mQiW6bPAYiDs0X5tpg4Uc/KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rE9DMLQ1uYqQcKIhQk7OiLQgNhDoM1FsZgb/jBr8jLU=;
 b=btgkvqTc3PdjuFA71IiVSMuZIBhAO8kYQBb8C9+ej19kScD+DbqAbDnypYxOihb4D71ltKAu/oltje8B22d/QfN/NyJFZuOXFs4vPSG9ihvd8baHtTnDk9hBaE1kQ42rWRBhuvGZJpiprbsOAtChVGfMqgPSV5Wj860XZzOsYm5AehqZo8h6wXngFnEt8Fb9+MnRd4uF/U4DLXDuPRaQ2pHSu133RUgovdQ6Q1T0SxVxJC9dW8brS0XzsZHBCIXZyAQ1vMha62Kye7iJRcEOBDif/gFZN5RFhMuHkcLCL4Pt9ryBygkX0Sc/0Z4G/3dNm1eMHcLGA1oUxPNA1tI4QA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rE9DMLQ1uYqQcKIhQk7OiLQgNhDoM1FsZgb/jBr8jLU=;
 b=UgxvRphZesaMeV7tpIqrBMqMy1PyzvmAV1EAGpFqLyDXd+vBxQ5E2lnl3bQqJOrR2Y4bjD6Nvb3V0tpUMqnl1ij1uad8EwHLEPFbQp3rnx68t9Y7FXuB5KoBHnk2JYC57g+M5iSMEe6qZ60S46kb0V/+TMIgjQS01tUg777qgeMrZheUSm3vjOt3kUU3/+o7SIzE03LuMS+Dqxbh1EdaihPooi9nN20/eI1FhWOOGMPAH+xWxuWuqSaGR3VktVsUj+Z5UFJzWwJgjI1J6g644OwRNyEuygxkP99P9gI7GtrjgwI556soU/7eezJEj2At6fKVEDQB1cNSs2mKtOKJTA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by DBAPR04MB7448.eurprd04.prod.outlook.com with HTTP
 via P2P; Fri, 25 Dec 2026 08:21:12 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%3]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 08:21:12 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Fri, 25 Dec 2026 17:20:03 +0900
Subject: [PATCH 8/8] ASoC: generic: Remove the unused jack initialization
 helper
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-for-next-v1-8-2fb051092f4e@nxp.com>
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
X-ClientProxiedBy: SL2P216CA0073.KORP216.PROD.OUTLOOK.COM (2603:1096:101:2::6)
 To GVXPR04MB10021.eurprd04.prod.outlook.com (2603:10a6:150:112::20)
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
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|DBAPR04MB7448:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9088df67-0319-4942-af88-f5654b4e242e
request-id: 96d7b74d-bafb-474d-0edd-08df62600926
X-MS-Office365-Filtering-Correlation-Id: 96d7b74d-bafb-474d-0edd-08df62600926
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|261223233116899003|19092799006|22082099003|18002099003|921020|10067099003|261021123027099003|261026121527099003|261102130727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	I7HKfWu7Gvz0137kMqUY4sw3zQsrtqSKXhwVVMkc9c8NRXHaLPSSxu9RRV3zZJiDAPMdPAXDO7TXTC58iJInHaOW7sRNzqqgYelF3PnW4cXy9vAGShsp/FK1rYazatsip9P8HmadLapoipVmZbt+y5B7QpneJj0vaj+ZMS2RWP4lA9f+GZzEinGbI7NeuBnXNCyhGuO57p9SJ5ebt9RclPfHX0cBEmVWf6f4gRLTq1Zp8p4vvbiH9MSga1LvlTgLjlHLp0qHmEMg0CuDvyPcjEIyz/B6i6Uukmnqi39NZuiswcNhgFdP9RZNRcAL7i50Vs7KZNGzGUzKQM42IvKwg+Koh5u5wst3kBYXEKOaNECy9O4b1/hQTUndk3u8aGm99DuFSLwjASicisg5O2pB0QlKoXcNq53b/GVXFrfXKPT2qpC9k+E/vhzJhIb0A54GpR2ovE64EXL0QKzzizy2JqQWi0aFcRJSD74w28bIW0jvLhasa8sYnc8Fp286EMLFq1kilOHAcL54sEcLX/x9+ffuLv1Gw+MVhjnAF2ZDRPEbyvF5Ku2KRFcO+xzA9I2cyY+ic7zj9UP9NbbGMPJtJT7YZgsnZ+QkoZLQxuE+0zU6lUQeEF6gNpaSt10whu+DAWRmYriDE7bEf5Q+noDN7Pq5MU6xhVyufTmrSOHat/HWpbFKJT79Dc/tPSUK3BFtZW+AuWTQ06yZGG3Tt3XU+Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(261223233116899003)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(261021123027099003)(261026121527099003)(261102130727099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cjFubk84VVNNUS9lUEpad1lwM1hjY2NzZjJIem5maXliSGZYOE1CQWcycUlD?=
 =?utf-8?B?TjRvL0xXOW5NYldYdmFiQlBxSUhuZFBXWFFOTDdESkkvQlNnVG9kL3RhZE1T?=
 =?utf-8?B?bGNJcUJjTVlYb2x0bzVTdTVEQUFxNmFKQUc2QTJNV0JmNS9hc3NwL3ErZEpC?=
 =?utf-8?B?MFlYMUVSM3FoUEhuTnRxMjdSVmNWcVRVZGdjS1gzbEF6UDV3UlZlTTc1ZXhR?=
 =?utf-8?B?cDcxMUg1bE5qRzF0K29NVGE0V3A1M3Nqdmk4YlZoNHpxdFBNNUVRZ3pEYmlL?=
 =?utf-8?B?ZnNDMTRmNEhNbWVVMlhrMi82aVN2aGkyNEx0c1YzMnRodFN5TzZMd2VtSm9r?=
 =?utf-8?B?djhWVDVlZ3l4WUJlZ0JDUzJhL21VV0NXRWFZbkpzMWVTY2VRaTl1blhJak1W?=
 =?utf-8?B?aU1tcE9FWldLMFVKZ0xGamE1WkZoOTRHQ1FVYkJmV25NWHNRTzJvb1Z0WlFv?=
 =?utf-8?B?cUdXcFlmTnN0MjBkb0o4VFJYS1JMcmRGb2pIY1oxaktKcGwvN0VRVVlHZWh0?=
 =?utf-8?B?QnlHTUlxaFNNZzVZcGVWQjNPeHpmTTZKNTFrUXRLWC9nWjBzejBpcy9uaFNE?=
 =?utf-8?B?YzhJWXhObU93UHJjeWpiR2gyb3ZLNTliNDVlTDFvaWZ1UFRDaVBENGVLVFl6?=
 =?utf-8?B?eER1WktOc0gwa0Q0N2kxVjBXZ1ZHdHdVWFVCZXhxZnV0a0QwZ0Jva3lTWmR3?=
 =?utf-8?B?WVlhNUh3eEJPMy9rUXVoYjRTU1l3WFRNT2NONXJ6ckMzRHFFbWZWTXg3dS9q?=
 =?utf-8?B?clZLQnFrUmlmNlVEcHZrdEUxOGhXYXNKZk8wczhJSFl5Qk45TzB2Rmo3TFdn?=
 =?utf-8?B?bm9KWnpDQ0x3MXM3L1BPWUpBTUsyZnN1UVdRZ05hYmYvOVc1dVNIN01rSVNo?=
 =?utf-8?B?WURycGIwK29lUUkzaktXYk5NYnp5MG55UVhiL3pQOVFnYjVHK3o4ckJNRFJt?=
 =?utf-8?B?QWJMaTZ6cTg0Q3JmYXdEbUR4ZzVmSlA2SFA5L1dvN1A5azhUQ3EyMUM0M1Rw?=
 =?utf-8?B?Qks0aDRaQnlLR2pDMjR6bFVvMjhOSmtlSHQzSC93N0FnNmVYT05MWnpPMlcx?=
 =?utf-8?B?V1pxQU01TUYyN09mV1RmNGVLNjdIQ01IeTNhRENlVzh1bE9kZ1JLSk9tWmNW?=
 =?utf-8?B?RGtySU5KemFoanpUU1J5dGZpTzJ6MUdETE5KeStQelBMV2M4dTRpUkRsZ3pN?=
 =?utf-8?B?LzZ5R0U3UjAzTGY2Y1Jmc2FZdlR2a2hUMDREbElOMFBud0ZqeTZqeENhK29i?=
 =?utf-8?B?cmlVT3h5QjA5Tm9acTNzWjVEbkpmOGN2cHNJUWp6MjNCVElXbWQ4K2hiVGJm?=
 =?utf-8?B?cUVIWmx1VVJhakhhWFNZRzFmNldwV2ZycU5QeHRjZElsa2NlZUhHRlloNjU4?=
 =?utf-8?B?Q2FqTFJSQlRTUm1aVDFuY2p3OWZZTllCM1hJZ1VZTjFZYzIzWk1uUlQxOGxN?=
 =?utf-8?B?U1dWT01yMmpHQkg1OU5QNmhRY0ZxWTZSaVZXdkdIWHBjRkdzTWVJUHUrYzNQ?=
 =?utf-8?B?cHAwOEcvZlhpS1dyMWxBWXYvZ3pobHNQTmcvcyt0Y0hvUGlJSzI1enYxK040?=
 =?utf-8?B?VzVnKzNZWWVrZkN3elFEeU1TbzVaSFdla2V3NUw5cVRuK0QwVTJtRUpueEJD?=
 =?utf-8?B?eUE2REdXSGRmMVVDWUJ0amtrQnVXN01TY2JBVlBsVGlWRWFiRnMzNUxBTE4y?=
 =?utf-8?B?OWFvTlJOODJJMkRXS1FXWGpFVlBuUFhnL2orc2RnUzYwc2psZ2FEM2I1VGZL?=
 =?utf-8?B?OVFGZmYwOFMyeXZ0YUxnU2IxOWNDWUlkVHl4bko1aVRpdEZKVmF4azNJbTR2?=
 =?utf-8?B?VU5RT1ZQRllhL1gramwyaDkwUDBGU2t1WGVEWUQwc0ptQUR0dzdYRExqekM5?=
 =?utf-8?B?aytCK1BpMmFhODJtYnNodlV4UXNVeE83NFFyQ0d4T0x5SzdnUk40VlY2UnZB?=
 =?utf-8?B?VjBSdUVHLzBpR09pNDNvZVozemdWN0JlM1ZEZlAvSG1DL2hhTWl6RFBwNElG?=
 =?utf-8?B?ak5YMWlhYzY4OXB4RWprQkYxMUd6aTQ2WEdISkMxckE5b0wzazMrcnc0SGQz?=
 =?utf-8?B?QXhUaXFyUHZXUklreXRmU0E0RG12VGt1S3lUQXBjeXg3NmswZllmV2lZbG9w?=
 =?utf-8?B?M0c2Z1BJREM0dEFXTW91eVF1bXhwT2xFMThxK3JWS2dVVmVjUTlnMlhhQmZR?=
 =?utf-8?B?N0hqeFFUZGcvU1FvMjJLN0VhWFc2UG1jUG5hanY2RUorcHpHUkNTMUVVb0o1?=
 =?utf-8?B?ZGhtN3R1dVZqZ1pRNGVWVUVZZ01XNjhtVFRzSkpkcGoyaSs4dkx0UkVnUUlr?=
 =?utf-8?B?UGhoY1NORzJQenBlblg1elVhdWZaVXR2TWVtOThyOXowUDVRNm0wcDh5T0Fa?=
 =?utf-8?Q?TqVlpXIKV0cQ9/P2ipTnd4x9l4Mw7lGxR04eq?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 96d7b74d-bafb-474d-0edd-08df62600926
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 08:21:12.1244
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z3lBO3qht78l43YtOfTBP/hXYocYxE7mnZ2SuOxrd/iRTbE/6CR6tsa65Aky39fQKgDolTvthcwoR6epBLFh6mriCigZYpnXJlvls3w/BuCizzcu3MOCjrjyHAseRjZT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR04MB7448
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chancel Liu <chancel.liu@nxp.com>

All callers now acquire jack GPIOs separately from card binding.
Remove the superseded helper and its headphone and microphone macros.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 include/sound/simple_card_utils.h     |  8 -----
 sound/soc/generic/simple-card-utils.c | 56 -----------------------------------
 2 files changed, 64 deletions(-)

diff --git a/include/sound/simple_card_utils.h b/include/sound/simple_card_utils.h
index 49696b0507a0..7157a296101a 100644
--- a/include/sound/simple_card_utils.h
+++ b/include/sound/simple_card_utils.h
@@ -11,11 +11,6 @@
 #include <linux/clk.h>
 #include <sound/soc.h>
 
-#define simple_util_init_hp(card, sjack, prefix)		\
-	simple_util_init_jack(card, sjack, 1, prefix, NULL)
-#define simple_util_init_mic(card, sjack, prefix)		\
-	simple_util_init_jack(card, sjack, 0, prefix, NULL)
-
 struct simple_util_tdm_width_map {
 	u8 sample_bits;
 	u8 slot_count;
@@ -216,9 +211,6 @@ static inline int simple_util_parse_aux_devs(struct simple_util_priv *priv, char
 					  prefix, "aux-devs");
 }
 
-int simple_util_init_jack(struct snd_soc_card *card,
-			       struct simple_util_jack *sjack,
-			       int is_hp, char *prefix, char *pin);
 int simple_util_get_jack_gpio(struct device *dev, struct simple_util_jack *sjack,
 			      bool is_hp, const char *prefix);
 int simple_util_attach_jack_gpio(struct snd_soc_card *card,
diff --git a/sound/soc/generic/simple-card-utils.c b/sound/soc/generic/simple-card-utils.c
index 2235bf05f7a5..d5254648c1e4 100644
--- a/sound/soc/generic/simple-card-utils.c
+++ b/sound/soc/generic/simple-card-utils.c
@@ -777,62 +777,6 @@ void simple_util_clean_reference(struct simple_util_priv *priv)
 }
 EXPORT_SYMBOL_GPL(simple_util_clean_reference);
 
-int simple_util_init_jack(struct snd_soc_card *card,
-			  struct simple_util_jack *sjack,
-			  int is_hp, char *prefix,
-			  char *pin)
-{
-	struct device *dev = card->dev;
-	struct gpio_desc *desc;
-	char prop[128];
-	char *pin_name;
-	char *gpio_name;
-	int mask;
-	int error;
-
-	if (!prefix)
-		prefix = "";
-
-	if (is_hp) {
-		snprintf(prop, sizeof(prop), "%shp-det", prefix);
-		pin_name	= pin ? pin : "Headphones";
-		gpio_name	= "Headphone detection";
-		mask		= SND_JACK_HEADPHONE;
-	} else {
-		snprintf(prop, sizeof(prop), "%smic-det", prefix);
-		pin_name	= pin ? pin : "Mic Jack";
-		gpio_name	= "Mic detection";
-		mask		= SND_JACK_MICROPHONE;
-	}
-
-	desc = gpiod_get_optional(dev, prop, GPIOD_IN);
-	error = PTR_ERR_OR_ZERO(desc);
-	if (error)
-		return error;
-
-	if (desc) {
-		error = gpiod_set_consumer_name(desc, gpio_name);
-		if (error)
-			return error;
-
-		sjack->pin.pin		= pin_name;
-		sjack->pin.mask		= mask;
-
-		sjack->gpio.name	= gpio_name;
-		sjack->gpio.report	= mask;
-		sjack->gpio.desc	= desc;
-		sjack->gpio.debounce_time = 150;
-
-		snd_soc_card_jack_new_pins(card, pin_name, mask, &sjack->jack,
-					   &sjack->pin, 1);
-
-		snd_soc_jack_add_gpios(&sjack->jack, 1, &sjack->gpio);
-	}
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(simple_util_init_jack);
-
 int simple_util_get_jack_gpio(struct device *dev, struct simple_util_jack *sjack,
 			      bool is_hp, const char *prefix)
 {

-- 
2.50.1


