Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385D0606A683
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 01:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lixiklvJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd6YD73R7z2yQJ;
	Mon, 30 Nov 2026 12:55:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796003728;
	cv=pass; b=fQstptn5GtVnheZUYMX7tH0UNdZpIvXMQCkzheEYbj0ZSX12tFFHuPRrO1bgfQDVw0Gq/GHxQkMP52gn15MtXWKSikalJ3kzQIfAGeKMHm/3QzQt8sHWdNlcgejxu8tDm7aN0Gkj7VuaSfr+f849+5pCqGWHSA8uPkkaAMBXcZciyEn7H5QF0o2JBF4tvHBSZQzdGbl1xgtkjaStum/dd2N4DZBSatFPqdPXc9GAgs2PnMxZ4muD00TC19/DojTFD21s/W1XAvjwv58LT1HqrkLD638BDMyIZHLUk4A5NRfij4p5e3PYSLmqKXrBxSV5eLFxCaiXbZdPMKPBKpGvnA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796003728; c=relaxed/relaxed;
	bh=F5FXO13kGlJgu94k3dO3uZkoy6BQ4COiq+ZlEfd0H+M=;
	h=From:Date:Subject:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:MIME-Version; b=MBGplQ8YBdHYw853KIiNTjKXrc6bbJTGKG+GYgwao66GFVHr4llvpWfAW8lDenx1/1G89gDcgnrHLf4qpRXbKkuM/XroUXvvMlP4peTxgl8EOrGqmrlk3tZEvzzNZ/nKzZoSyDfEquKKjmYZibwMwhHAeBLr+k8XuN12zffpMDjDj2kpowXYqy9pBJAZ1UQ0zmEiDky8mKGCAYmRJca1uc6Pp8k/mLddXUH0Ok4bVaqDMoCCSh8hn0NLnIjAu7w7Byq7B6H0fRVuB0xosxrxKV0+o5Xz5B420ONmxH9tejhql16JaiDQ1oxjVSePVLkvp3Y9P6gAnxGnqHi2g7kJkA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lixiklvJ; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lixiklvJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jd6YD1pf0z2yLY
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 12:55:28 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h58/p1D5dCNRsa4LqrTC7pCo0nRir3n09mUnJmNy7geSejWHKN+OEvDMIWUDD67VEcSQp0pNo6B2aixIUCo3U+GzESgZWJ1Kk7dRglGWfuBPV4FGB6No1ct9iN5Vq2hhq/EmomAdpi5ZihgvRuGOk79bKNpwcLfZ89DEzi0h2hXzXlV8VRUH7iGnz+xvXW+1y1XOzbMlPDkFb0lwmZIljQh7qhxviawZoKY2beWm4Wgkg6hLVx00pZhStP9KZ6huKdkKCIC4gt9lRQZyrHVK1j5zVQFgVKMJ1Q515BtjqCWdQJKvgx4YBMH71F3LnvcY4QwAkaJ798LcmVaJeo39wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F5FXO13kGlJgu94k3dO3uZkoy6BQ4COiq+ZlEfd0H+M=;
 b=TeIvFm7+BeqRooMRhVHvJRvZkW8WS5PTvhgEH0+F0AV/PSgS3YiDQTbi8HHiMonDDnytRDsP0iyoTY4gGLGtO5j5M6vpZJ3oLOuAF+wujDjakNPrj2PAUosuBNPMBHvaj10nL0cXUrCN0hD/FpO6FaGorG2JSM3PW0+O7VFL7ym8Hj9z+9f3DdnJhDdeHpYbW5Y541+yirOhQNRGmTf/pnkraMHGiC/+CNwzicbGQJpWFfanJpEDWFgEA1S5BbfRq/mpCbUQYRVdMh+1PDx4VZFzntpj5Nq9YYAmpfIko4Vwhh/41/plskI73XQs/JW1dt0Zb3d4nUaKgNIa8+Z08Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F5FXO13kGlJgu94k3dO3uZkoy6BQ4COiq+ZlEfd0H+M=;
 b=lixiklvJv+BmFOMi12mHums++VnMM5dMSHkkauPeEnK8P5RzUMo7wH8nl+VpSBGD1LDCeZXuVzAMjjPRKMrTsNCy6BOr95K87OCR1C4A/kAoSxqG3fdeIfejCcYTW137irnyS82mU/aH11seyVii/F+8728J3c2U2rkeqGlPeNriA7OLbke1OQG6QN8J/IZNlOlIBummRnb6ICyZ0/+xoEJ6Uu/nouJHlj3Z37Ng4dUIaT5zTPzIZG9cpYpm3viFW0NQb26UmP1OfLls0dFoUYaPIFa86ex+WawbxdaIRFMXgVYmR+nvQFsqvEAI7X+HVP0I/MqI+hMZWXhJ+bPDnQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by VI0PR04MB11540.eurprd04.prod.outlook.com
 (2603:10a6:800:2c7::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:55:15 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 01:55:15 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Mon, 30 Nov 2026 10:54:44 +0900
Subject: [PATCH 1/2] ASoC: fsl_mqs: Remove unnecessary semicolons
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-for-next-v1-1-378732659693@nxp.com>
References: <20261130-for-next-v1-0-378732659693@nxp.com>
In-Reply-To: <20261130-for-next-v1-0-378732659693@nxp.com>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Chancel Liu <chancel.liu@nxp.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: SL2P216CA0229.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:18::21) To GVXPR04MB10021.eurprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 5ebd5c4e-2990-4018-406b-08df4e84fa1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|7416014|376014|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	Me39vf3QmJyGOcIuQm49Vsvgss4lFF6Ra/BC/7tNRjLfUrQjHXxtN2UOLAb+aF2VnbStpjSDkOcACfcExthB/LGmlRIEou8kGAyd68ztmxk28YxpuzqSOylJSCDhJMxeZ/IZfKq7RaS3pL7fT+kLbGd4A85BNVKdByfp38W/0nvzJoSk96oSkI2XrtpTFNuD5+GffZ+7xBYrVjpIaI5SNvSr3g/s0crs5SrerMz4VUilhC6EJujWE86LHd9L0txfywnE/DBlWc0/vSXCH66pPrLzuWsyPQdJIDKfsvU/3QQy9rKoVjnS/14Rz51m4hSrXCWyZokxfaKY5mb338XUp0ComiqPhXq8aB+w76NKfIgXyGZMoJA6yjF4jE6kHD525oZuJjJmt6aFP4Ock/GN73ZTC4uxJYyq4xg524Sc9zkozrnvhpenbwYeuSn1eXuLFGAVLWabPJwz5eKaX7wtXerMX5IJLSgF7wAA8itf7O1VDLZw/ISCEAOVUgZNBIrZ1eDmvqMVrsl520jiZg9Aakd5V1dR2Jkl4Mq03+NHmnimHH+y0SIVzcHy/lkKzc5YkdhXnedIKUOS8ZzgFbpxpfY5L+X8TZx+VdSaERFay6mU1oikGqE5xTQT+3HtwkOW7XOlJObF9fLYkKDhzQsmhqfFpsUvSLbnMFImitkv0VU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVXPR04MB10021.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bmdackxIa1Awb2tjSXhQOTJZRnVCNGlZUDFxb3NSb0IyS25rMHFDMjMzVjdN?=
 =?utf-8?B?WU5sU0tQazlDQUk5NFdZdzh5UkxCNnhYZ3lPVC82VC94bDQvTElDZDdmYXNP?=
 =?utf-8?B?SUhhWkxQN3NRVjY2UlU5VHdYRUFZdGNxMVptRkN2SThzZURWc0FqcXl6UzFi?=
 =?utf-8?B?T3lEN0llOE03WnFKdDM2dm5SSnpLOW5kc2I1aHNzZ1NCcW56NEtMTE9nTGhh?=
 =?utf-8?B?cFhWeExvUWR5RWtLNnZGS1JvRDJNTUZ1SU5GdWE1QzRQdVlZRVVoeTFSbHRp?=
 =?utf-8?B?QitBUDVKMGMwS1RMenhwTkMxMUh4R3pCTDl6VlhJY1k2cWZGZW1iRlBEMkQy?=
 =?utf-8?B?eGFIRXBJSkhQQVY4dnVTWVNGcWdOUTRzTFlTN2QxZTZjQmpZcCs5S0pocTl1?=
 =?utf-8?B?TUdLMWx5WVZMZEdzaHY0bkxJaGxRblozNUFHNDNjTGdkNlA3MzgvM1k5amth?=
 =?utf-8?B?Y0swS28yQ0t2S0p2VERzVlMrbHpkcjY4bXVCNUFjWkJaNzZ1V3FpZXhWakJK?=
 =?utf-8?B?am4vci80VkdZNmJMVXVOMEJKSkZXOERxS3JaWEg1dlRTSU5nSUFuQm00SzVO?=
 =?utf-8?B?OEZ2SWdFd0I3bXFUQzV1UkV2bGs1YW1pWkJzNDFTV0YxUmVKbHhhbmdIWndz?=
 =?utf-8?B?aTZpcUpkMExaRGNOMER5TmdQZmhncnQ5M1ZKREVrUnlQcWlSMG94aS9TUlBE?=
 =?utf-8?B?amlpcVJHSHMvSXo3TGg2KzJSWHprLzVZVGQyNFp4b3RkYy9VYzdRQnA3d2lt?=
 =?utf-8?B?L0F5Z2F1bHZlcFFmenJHdDRzQUc5LzM4alJMSS9ROEhwaFlnaUUvVW90ZXdh?=
 =?utf-8?B?WXZWQVVUL3JvVHdDTVJEREVIbGZGd3JSZzVIY1pLcUF4Y1BHQ0VEeGFKV3NQ?=
 =?utf-8?B?U1NYSk43emJCdFhrUzkwOGprRmduNzJmYS90OFV2ZGFJQ2RoTU1RMVUybDRz?=
 =?utf-8?B?MkhTbEpEdGIvMVZGelh2alB5aUNSaEp2emZCYWlMUmZlaS9TdDBTYnh1elZ0?=
 =?utf-8?B?RW1tRysxbEtQTHhmd3lraVdWWUJpR2ZuTkcyRVFBWkwrVitQbWJqYTZsWVJU?=
 =?utf-8?B?RXFMV0ZqUGRtaDhpRVJrNUc0aVVZZ3BVa2NsZFFxZkFhMk5MYlRnUTQ1aHNt?=
 =?utf-8?B?L3ZUUENDdE5Ceng2VHd0Si9HcitncG9GZTZ0bXQyTjNPTWVlazk1cGVpcDIw?=
 =?utf-8?B?VlQra2xrNXUzRlVpdkxZOU9EL29LZTg5VitCa1RKdi8zb0ZNVWdhY2lxVXBp?=
 =?utf-8?B?ZTBiMlZTbzQ4Q0Iyc0dNTWZFZTdPazFDb080bWJqcm9SK0hWTW4wNWNEVEFB?=
 =?utf-8?B?WTVjTXFHS1luRHdKRVhCWjNKb0paYkx0YnpHTm53UW9jUVkxWG9PcDJOS05k?=
 =?utf-8?B?dDFRUTI4RkJLWjd6VStncHRrRnJ5QWhRVW0rS01tWUU5bWhKQmJteWcrRUkw?=
 =?utf-8?B?MklYR1k3NEFTRU9oRUVJY082N3FNdnlhTUd2dmdlUkoxREwxNU1TWUJUbnlH?=
 =?utf-8?B?NjNuM3c1bk10OEcvcXRqTngwbWZQWGYzYk9SRElISExnY3QxeE9QT0JkUk9H?=
 =?utf-8?B?alBhYXN6SEZVSS9SaDZtc2cyWjIxM0JjWWZUVHNJWXRoSjNuNzh5TTFKaWZl?=
 =?utf-8?B?YlUrUnp4M3M5UXc0S2FUaXp2ZUw0c2NRWmYzaHlPSlFqSVkwb2pmKyttaFRj?=
 =?utf-8?B?cXB2SFdXUmlmdDFIa0R1ZFBWcm50eEM5RC9pVUY1dlZYbW5ydDg0OTJYbDJt?=
 =?utf-8?B?SnRjQjhkUWxpZ3NzMEFuUEc3dWVZNFZacFJ6eU54VVNRdmlXYUExN2Y2dm1U?=
 =?utf-8?B?T3pBcnZHY05xU1Y5b002VW5HZjA3US9NOVdQd0tudzY0em5maFpQRlBMZWE1?=
 =?utf-8?B?dW4vWFAvdXpNM0JWc2hUY05SdkhBOTFrdUFWZytEZHJBWW40TStDMjllRWhi?=
 =?utf-8?B?ckI3MDZYVGI5OUsvTVQwS1hleEtMSkUyZ09Fc0ZvMGg1RXc4TDdrU2dKSXdE?=
 =?utf-8?B?MnZFbDdWVDlITWlzeXR4aGN3N0lKQWZiSmdrcXc0UGtBbVpqRTVOVzNacjBV?=
 =?utf-8?B?Nmc4ZDVBam9wdGl3aTVpR2pTUnB1TW0xUDRSZDJHTDZJNTZaeFlEcExQa2Yw?=
 =?utf-8?B?NDBkTHB6SnFsL1ZPR3E2ZzM3NktHVGVhUHk2eXVvRmw0eHNjZkJJalJXNW9Z?=
 =?utf-8?B?dVBYUWI0SG1HZ0VJYXZ2WEo3TGN6YlBad1pPWVZYRFFuM2lyTmRNRUdoUWlX?=
 =?utf-8?B?dlBOeWZPd0k0NWMyeHM0bkxyYjRkRUl3c0puTW1DTm9aZmpqcFFHN0ZxbENU?=
 =?utf-8?B?MWdPdjJBRkJXZTJNZlBhVGlPbks3ZnE4NGc3OUcrL3Azc09zMVV1R1g0SExV?=
 =?utf-8?Q?VWUhO2aToWQ/LNMkwSrD0U1LoPQY+bVA6AzwO?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ebd5c4e-2990-4018-406b-08df4e84fa1c
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:55:15.0082
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LtOL7UHqzhuPg6solDqHX7OCAwNapMq4M7OO2dNAljhw9j/qFZEgrA6eYCovU4YJ4dvkaDO7sXXdAMrzoTPJkzKY5FGethQeYzd2PYJR7FzTr0yIQsHj5Lc6KK8Uc4AX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11540
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chancel Liu <chancel.liu@nxp.com>

Remove unnecessary semicolons after the fsl_mqs_sm_read() and
fsl_mqs_sm_write() function definitions.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 sound/soc/fsl/fsl_mqs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
index fd4a5f4a56be..ce12cc79b9c4 100644
--- a/sound/soc/fsl/fsl_mqs.c
+++ b/sound/soc/fsl/fsl_mqs.c
@@ -87,7 +87,7 @@ static int fsl_mqs_sm_read(void *context, unsigned int reg, unsigned int *val)
 		return scmi_imx_misc_ctrl_get(mqs_priv->soc->sm_index, &num, val);
 
 	return -EINVAL;
-};
+}
 
 static int fsl_mqs_sm_write(void *context, unsigned int reg, unsigned int val)
 {
@@ -98,7 +98,7 @@ static int fsl_mqs_sm_write(void *context, unsigned int reg, unsigned int val)
 		return scmi_imx_misc_ctrl_set(mqs_priv->soc->sm_index, val);
 
 	return -EINVAL;
-};
+}
 
 static int fsl_mqs_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,

-- 
2.50.1


