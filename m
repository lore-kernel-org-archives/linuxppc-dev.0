Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972A8606A68E
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 01:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UFezEWg3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd6YC6d2dz2y1Y;
	Mon, 30 Nov 2026 12:55:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796003727;
	cv=pass; b=RJ/GMZifLF3KdXbFMYCNVlAIOohAGBQjC+M5xiQw3/ahZtVvV14xz/+ZftKQwhKKXMYOWZwsTJ0lFZU+jEJnFzhfeEEu0s6BfaV3cA1Vta1SdOK9YO7xbqpVzYRoKh6/D719r3F+Y4py+8I3Vt90QEit9rqNvNhLjVkAbMm936+xKw25cOdqhFdeJKiRO5vGTSIXxkVcD16qDMukJEJLDZkGpLOqFUJ0XGzuM+XchxU7U0y9EIeJM1DHHyYbumUc2vyrazJlPtEk6dayO05npFSq34pvwQOVmeT9xVwj3vy7VzzteXaN8M26cpmgZ7eR/qZng76zJYS8G/6CaN606Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796003727; c=relaxed/relaxed;
	bh=Y1hZynjT05Sgm0SJ09B+FkwGN1KvxvT+OiYk5bY2XQg=;
	h=From:Subject:Date:Message-Id:Content-Type:To:Cc:MIME-Version; b=Zfl1wFqpwM6P67HXprMmgTcTFRFgT0C2QYYlC25uPGlBQxJf3FotuZOfcqNYvSzVsP+AOAfMRA4D1LhmCWBcaHr2n/oCiqmOFgbzBAyybLImIoMEKH1g0uuzFluEjaBn/e/84uO84eo+1cn3VrtIb6HzpxBsUAMa1f6jEV3VNZnj1tX0D8r3bJFs7mmPc05b5oORKbzMpho6qr4wYFuDYPfCupQJ+GAkB8YQuuH5L86SowHUEhI4Bu0WKjzcpjd19iNRNWOHry4hjNi3MXvwGquTyVTipdO9RMoJnQLgRhk/t2Dj/kquozvh8mHKZsLigoZOGL6vTbTcmPrUW6or+A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UFezEWg3; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UFezEWg3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jd6YB6RvJz2xdb
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 12:55:26 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yw2mFxWRuf+5/MMWMzEMj1nYCSd5mhVhhLypfVFPlreM5U2oxzlkvmIGPzGRr4WDYbYnXCGyJvkULqe9zaUSiJ2kLOHw0gWjYTEVY+c+Yan76wH/CRv6itnD1LeWJ0gtsJdfPpFp9l5ZiNSzh3rVlK/8aQfNpuk4oZxh7sY6S9zxmjHNpoXFdTQbOeatALJBxRQYBI4PMzwq63grtSTbOudfm6avLVub/0kQbELdyoxzG1+BQ9NqPpzhpR23/vKwuiIXorQ8jHRuljPkPvLrq7e9YMWBC6CFOA38h6x4FnpohScct2iwG0OpZvrHenDbnh9a7H5P1+HXWmS2W0k8cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y1hZynjT05Sgm0SJ09B+FkwGN1KvxvT+OiYk5bY2XQg=;
 b=XHRYRzVHhauOeaLrR5SkkmBnTfJ2NPTlqKbqBtan94Jwxc5CoqI8ZaM+dUq41UysvqGBTG/zZDGL9SztJT9lG6bV24i8rUpSnp4NMAB8XDGlq3miwDemWFYmMPPy1NBlhY2x4JRsSD5Wzif4+lgD+4l+2VhrgqffWhP7MrBx8Zqiqv1YIvnUualTEwdSC/DxNUuOX8jnT8tRwc43KOmjtKtiSB0fBL8KVv53W7/tdvZV2VOExDCxEBO7MjM1BdbzkOjxk76zAsTtF1q9jqDP612SoMZT7PTk16QYdSl+/KOGBT4/8t1pj7puPX06IuQPF+5RqVYeKrH7GwrG9kwnYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y1hZynjT05Sgm0SJ09B+FkwGN1KvxvT+OiYk5bY2XQg=;
 b=UFezEWg3ncEnfV6AWoqnN653tZgRldo08g62p38SshcsYSrZ8tgCe4V7EyKVR1T3p5+5pgLRopZF4vaq6cUENqOO/fgNE95GzRoBae1iZAQe1NKSDfGrJEu5IzBf4zqY/IqPcPXms+wGrLplXziasg+mrpxaaLBHsssJoKdajqQ1bEH0udkPE0NBXcXX4ZoEIuIYcYkKObDkyc66bN6v+aqqOTwp+6ziSORCGkKqzGrZlFD6i3+F6AhYvxNHu8OAbsXDAhfLHDWaamgaOYD+qr/w1+LRJImDbpaDOilOax38wbTipab/OoF6yhAmKQShI85DYuEed2OtQbCb279gfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by VI0PR04MB11540.eurprd04.prod.outlook.com
 (2603:10a6:800:2c7::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:55:07 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 01:55:07 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Subject: [PATCH 0/2] ASoC: fsl_mqs: Minor driver cleanups
Date: Mon, 30 Nov 2026 10:54:43 +0900
Message-Id: <20261130-for-next-v1-0-378732659693@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGPXDGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3bT8It281IoSXUvTpESjlGSDJGOTRCWg8oKi1LTMCrBR0bG1tQC
 eVeIPWgAAAA==
X-Change-ID: 20261130-for-next-95ba2dc0b34a
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Chancel Liu <chancel.liu@nxp.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: SL2P216CA0220.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:18::17) To GVXPR04MB10021.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|VI0PR04MB11540:EE_
X-MS-Office365-Filtering-Correlation-Id: f3fc94d7-5ff0-41b4-25b9-08df4e84f5a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|7416014|376014|18002099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Rc1SjLhx62UdXrfRbTuXP6p9zdbb6+QjMLNwGId8FPo/KCTHDHFdhKZkplmWAa/5YMtuWkqprJa8XBCCvb6rPmYzL3Gyd0sPFd8pHNf4r29yUhdswFCMrfrbkjDaojxK7sZNdxVprD7QaRisaJclF84FGM+NSriIN8LSdVCzWRRG6CZpoJwElXGeJBR1nzg0qMNvKTtsQUfhit3g4FYVz932CIhd6C3bbgnnm/mZi9rWmhZiM5p13ta9RJNnwuIyS/XPL4v6il/Y9SdkYjY2QkwJWDJNQBJriBYMxvl8uEjCYr6T/Cqy4jlTpQ05W69WFltf3gBwIISaOCWRINiO3UDcoPJyk4Rtz82k6KOduRwu+z9Cv1FIAE9ksGT3eckHlGPpoGZFpsBaiufjWoZl683YuFiTPpEtoQmu3jOapVwzrUXW/q5C9Jb+73ju/lOo7Ib81cFxsZKUXcOvznyHF4no9kKsFrG4r0n+KhupJ1kICTZh1rI5Pmof+2t8st0pdbDUD6WMs44dAWTvFwf0Qzf0n4MUVrxe5/II5j0DbCIgrUK2Tlrat8vAaOgs6IcM9pyfchoD/UAJGKyV4dZU3wFqgMPYD9cQCZpMvF+XtxvKVsSyX9kak25hysRWVzFMUBVDw8aC/FyKR8XCQk5P3/6ApZgZZGjg37lOTedr1n8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVXPR04MB10021.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(7416014)(376014)(18002099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aXU1emwxSWtUR2FZc3RyYllkamdkUERqK0ZKOUhoUGcvQ095bW5MOVlJTE1J?=
 =?utf-8?B?OFdESlduUDhXdEI4akxDT0FxODkzUm5sZytnOVRFQ1crWFp2bERTWnpLTHJv?=
 =?utf-8?B?T0gvY3NHU0F1clVjVW94Z21zQ3dHVkZYRmNaNGM1M1RZT1JwdmN0c3hwRENZ?=
 =?utf-8?B?VlRTY3Z3K1dWL05nN01UMTBISGk3VGU5dXI2MFZxeFJjbGkvL1BWZk1Qb0Ex?=
 =?utf-8?B?RnIvWGkrUlJ2Z2VJOGMyclVwTVl1Q1QwWFg0bWZzKzZTMnZacGRXOTFyMWdx?=
 =?utf-8?B?L1l3MHpZb3pua1d1OE5CQ2x2NmJVdGswTVU5VkFtYkZIRFlNODNFQU5HcjZv?=
 =?utf-8?B?OFdyeHdkNVgrdWJKVG9yV05VelNBWHN2YUo1TUNZNHlyU3hpOTJkSU0vS1FP?=
 =?utf-8?B?a1dINHZSSENsUkxoZm5wWlZMc1FyOUx4UDFYRm4wd3VmMnNkVDJZbi9DZ1BW?=
 =?utf-8?B?V2hCaElVNXRWMkIzNU83MmJCMURhekRpNGgwVXZscitab3h6cHlwcTdpVmZB?=
 =?utf-8?B?dGxQMVg2ZUpkRDFpa2QwbEJrL01IMFREVC9rWHRJZmU4ekYyWjlsbkxCTklF?=
 =?utf-8?B?OEZWdm5xSktlbWpkRGxLMzJJdE9EdHY4SjZVRXdEZWhkRmZVRTN6RVh0VXgy?=
 =?utf-8?B?eG1mMlYrUlJwNVhvR2IxSDR0RVJVZTN1b1dZRmE0STJPUGJidXF0ZmF2eWxh?=
 =?utf-8?B?dXdRQ2VnQW5MOTE2b0REdVc5MWRUTG13TE80VGdEckdmTitaU2NlSnQyekNo?=
 =?utf-8?B?aVhyVkpNN1RWTlhDNmd0NG1lMXhoNUlDUXE3Q29GVkxOZEZ4aGo5MUI0cDY0?=
 =?utf-8?B?R1NUWDF2L21KMTcwSGh6ZWRnTG15VGtucXlsQ1FPNzNYUGs2eTEwOHhIQTh1?=
 =?utf-8?B?clFnT2p2Z1psTGdMQzdJcE4yZktNTC80Ull2UjFVbDVMZTdIWkFMVTlycTBJ?=
 =?utf-8?B?VUdNaGIyaERCVHVZM0lWMTRYYk04R0J6Tm9XMTJ1Nzl3bzZZT0FrR0RHK3J4?=
 =?utf-8?B?RUw0YVlLYXNTcDdCNFRPSzlaeUVXVkJDbEdvOFNFSUNVakMrOEhYNVQxTURp?=
 =?utf-8?B?MldlamNFaW9zMHpUSlQrYUliQnhwRjJONDhlMmplT01RaHhGSGM2bFBHdW5C?=
 =?utf-8?B?ZUhjaGhaaWRqRnhHMHJYWnJCSUJ4RjFrcUtUSis5TGFKU1hEL2o0aEgyeUFW?=
 =?utf-8?B?QndEcjZpMXN1NnV3cEM3eWJDSER1UWNCREpOelVMSS9vSTRCaXd3YWE2YTlO?=
 =?utf-8?B?R2UvSDVFc1UrRFQrc2MrRDhEWEo4TS95Q3Nld1kvVXppREpZNVE5dTZOMUI5?=
 =?utf-8?B?cGxOSy84RWhlMDYwZEkxQUxSeGV6VTBQUVpRQVhudjlqQUhKc0xpZWhmZUxQ?=
 =?utf-8?B?SVV3L0lmK3JaTzgyaDN2N210cUt1eE1uS25wK3dnTzZ0TFBCZWczb3ljTXhx?=
 =?utf-8?B?RW1ITkUyU3F2bDd0aFBtaVluUHByTW1RUGZ4YWRyMmdaMFJpdnBwc1I5UHJH?=
 =?utf-8?B?NmROd0FVNUR5VGMrOU1pVm9MN1RDa3BhcmZ1eHViQ1lBOWJmTGNUWUNyUkhy?=
 =?utf-8?B?TEZmSThoUG5rdU8vNFgrZnYwZDdBdjhYVTFQVEd1K2V4UW5iVjJtSlBmQ2Vs?=
 =?utf-8?B?VzRCYmk1S1ZQeVk0SHVwWUx4SGJaR3RjSDJsOTlmbW9HdXFoR1hDM2ZqWjk3?=
 =?utf-8?B?Z2lPRlkrbHFLU09RdFJ0a3lmNWhKT3lteXJTMVM5ZkdhaGdVVzNzWTRYZFFT?=
 =?utf-8?B?dElPMDFKa0xSRUhMbENvcS9ML041UEZxNkZzekJ4RXBVOVNxWnRuK2xKWE9H?=
 =?utf-8?B?UEUvaThod3dQWExXNy95VUtMa2RzOGg1UkEvMjkrM2RhUW9LZ09IbXBKdE9z?=
 =?utf-8?B?bjBlemFlZUk5Y0FMdUl1bHJGM05TbFZURWw4KzdYV0xCSndaMW9wWmNJOTVk?=
 =?utf-8?B?S0E2blpkNEx1Q0NYSnhGbkxKQ0pHa2Z6Uml1RUdoS25mQWFvbGtSUzZoWkU3?=
 =?utf-8?B?OFVnOWlhUnhnakJpamZEc09OYm56QlJHNlJUcFR4NUFuRks3aHY1RW1Uc0NO?=
 =?utf-8?B?RTNDVFJKb1o2YUMyYm5jYWQ0Rmh0MStpUTZMSkdJalVOQ3Y2cTE2R1Viek96?=
 =?utf-8?B?UnZiUVRCa2QvWkJmd3Q4SHRnMXpFaTZzRTdqN1FpQlFqMDJ2SGJLd0tQcVdD?=
 =?utf-8?B?TWZWTU9ad3BHMXhKSExud1RkQ1BsMjZDZ29QWGNlcVloclBscTZKNG0rVWpo?=
 =?utf-8?B?MkJpN0t1eHVpbWhha2oxaFdHNWNhdzljQUd2QmlnTHA0ZHI4N0UyeW1JM2Zv?=
 =?utf-8?B?bmpOOVd0VVZ4VDFuZ24rTXFtNFdqWVc2dWJVNkp0WmwzZmtxTm1LaU9GWk9p?=
 =?utf-8?Q?Iku1scaWhnxBZ4q7nFldePeSC5kyWYA16mWvH?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3fc94d7-5ff0-41b4-25b9-08df4e84f5a1
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:55:07.5546
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fY1jnhdduiIBQ9jion3oF+i1VU/qSa/dMOCXgzRy3DtLJZnuSTXOig6Xf/SjBct6Smx+UlXbXmqoqMPvJtQpZ7YFQxnZTOR66ikJ/gK2SW3IgZ+6Gf1rPCO+wyln2t4x
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11540
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Clean up minor issues in the fsl_mqs driver. Remove unnecessary
semicolons after function definitions and disable runtime PM if
component registration fails.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
Chancel Liu (2):
      ASoC: fsl_mqs: Remove unnecessary semicolons
      ASoC: fsl_mqs: Disable runtime PM on probe failure

 sound/soc/fsl/fsl_mqs.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)
---
base-commit: 626d2233d48884f22c16011a6e44f905824bd8e0
change-id: 20261130-for-next-95ba2dc0b34a

Best regards,
-- 
Chancel Liu <chancel.liu@nxp.com>


