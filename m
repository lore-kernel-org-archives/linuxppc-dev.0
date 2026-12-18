Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799A6606A689
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=t7RFLwJY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCFc2P3Bz3cH4;
	Fri, 18 Dec 2026 14:05:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797563124;
	cv=pass; b=btZsRZb2HLdkgzVhsdt9CCX/Xb6l+Hi+xbZbrLBEeUGEPhEl/50awMLCofueucrIeIvLsOgZyN5jESul+xnP7wWkN29iShdWMnwDQrX2QT5F1dFzTVYxne0jj8SHRNjssTTW6y7x970RP/aoCiZAbNvAQeKmda9j3JNRdXwKoJfKvvJ9nEu+pPrsxg0y9KfYimOWqSar0XkQa7+JjSvGco7FtGfya5m8XF0wemG/5hUhpJguHVZKY7TkVt7L7yzMMLSvkMHtcHeNaD32K9vEFIyNCZRXCRLLqXcaMzOCLJnBXiFGty6Lan28XlxUVHEROL7JcohXGH9HFr9+ufj5mQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797563124; c=relaxed/relaxed;
	bh=c6uvB+Y1kQF7wa14NO2x0f5wDoaievSTZmfgC/sBWlc=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=BGLKcKaI7Mw4IxrS9gUwfirKSbFzjEqgZBMIRfCtYXvqIP2LT2rn+VQGBhcfBOJN5e0XIXBdU+E/QyshYC2pQXsC4B6IPgCDqU2yWcQhKGJw0sT0SIzi64NUtJX5D+RiQVPXQJ76HOM/GfwMzc7yctabfoPCgTXfLRc0nbvhDM9/SmPzPByt0O7uC07jX8olPZ9rIwx2HS5UL5MSssXwzl8Pr7iOlJQHYu3E4qEDa6yKK2xFMW6q+9YAlMFas3fLJbG9lQfH+1bsbgx2UFKjHCzoZVj1R06jggvj82k7BuXP7K/i/YwEky4647kt12JoAGte3x9hrk5G8Uvo4gdWAA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=t7RFLwJY; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=t7RFLwJY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCFZ6chfz3bdQ
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:05:22 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gIiQK1OQkHJ4wsWeccHsux+Q6XiU5R/ANvJSVHRH9wfy8amM7yKm4pjJFvf2oZhc0Hnsx7qhK++2xy497ub2nCX7lDqO0KbGKxEJ4NSz3r5VXnsvbR769ep5D9LLUzul1YCIO+Jpl+HBSrxz7ZXQ1uXNrUpCfByQcDY45TsJsvRtWjrAgyj7sHwc7R/8yy0CegMTfAzu1SPP0ShPmSbvbNk52xV6Ic3GhD4tYYnbRA8tH2tLKVl0YzQSydcMJ2NsGIn+NnYvq7eKG58M7M8vki4SfghznpFbldIl1jR6X8RFLSHCk8SirqW8qZQAu5WIHJxHU/IYRBhjrMlzWYimtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c6uvB+Y1kQF7wa14NO2x0f5wDoaievSTZmfgC/sBWlc=;
 b=j2ClTMogl/cIcM2L/SPc0JxaiWFcPV5j5gbSeySJGlOCB2Ngx5Him3XMRu5r0mDlacXF5wgULo7FUPKTBVzfhIAXgRhiytVNYVEN8Imk+CRGEGJeIHFZpSqKhqIDE1C31JMOxXYVrG1qxcZXJrn+tqrZbVFhCA43/+O2DyWJxG/EiH6GyFVmolt+r0W1bvhrfk3r89m3eB/fQvFoZg2Rcm95ZCailgDyH2M6Xow76KUgu6MxgUICPASzPqPnLms+I1nGZgvSkOy8JBNm1s8AvwWzHhRfZYUgAhew+DSXR56CmGeqU6oWGbX+DFJNyp0gUPJj0MUKI+2kCwfmIfP/sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c6uvB+Y1kQF7wa14NO2x0f5wDoaievSTZmfgC/sBWlc=;
 b=t7RFLwJYxuxqKAlZ1WExRbD3ojxD1JlpXeUPvRv9GNJ96HKJxGUZZ2vUeSpc+AFI9yx4SuKLtEMmrNb6YEgfoGf6OCU6ZIOhdipXCpmrObr2wjTuYB+BW7ez7NHPqIy0jLgfApJgrsT9wX79+NgC0isNZWOU2HHV3d16RgwVSJ+WmwesJghTFCSfNPjvO8foNxNrLQDs6qBT+Y+K6sWOlVaZk5JAYDiwu3ogE1Y4LZmH/sqQX0beb4QRYZjbvch2LCZghEG1/Dg6UEXPgF42HRWVxQI578aWc427Z9jHM+Et9eVcZBzeScH9R9qrRmzqeZazKhr/dZHIdJc2l+rGxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AM8PR04MB7955.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:05:06 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:05:06 +0000
From: wei.fang@oss.nxp.com
To: xiaoning.wang@nxp.com,
	claudiu.manoil@nxp.com,
	vladimir.oltean@nxp.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	chleroy@kernel.org,
	richardcochran@gmail.com,
	andrew+netdev@lunn.ch
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 net-next 13/14] net: enetc: add a generic helper to add an NTMP entry by key
Date: Fri, 18 Dec 2026 11:08:40 +0800
Message-Id: <20261218030841.2664848-14-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0030.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::17)
 To VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AM8PR04MB7955:EE_
X-MS-PublicTrafficType: Email
client-request-id: e0b818eb-bc60-4ee3-9cec-6fb1d54b9a18
request-id: 7158f41a-da85-40a2-86d1-08df5cb3b77d
X-MS-Office365-Filtering-Correlation-Id: 7158f41a-da85-40a2-86d1-08df5cb3b77d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|23010399003|1800799024|7416014|366016|11063799006|56012099006|261009223027099003|6133799003|3023799007|921020|22082099003|18002099003|261102130727099003|261026140227099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1BHuRzpo8tsOG0J3lDGqtOS5ylo2v81IuVesr4qXOdJRrP7QyNW7dHnMoK3HQJWJAT7lBCZ1XZKKz4vh0VjUYKw9s0oH/HV0QpRkS36JSv33gc9gy7Rh4g+Va2iHrIdvGXczogJOd+h3yPXvC/ri0BKpBHtWxyYFVK38L/J/FTnOhJIMW/+aK2un2wbmFogNmZICZzBpLmlosEgYFhZ+yea7xEJ3VBCcZ/TsCLb1D0v8FlDeaA4UWJ5UfHXosfIdDGN9g0g6ySgMB/NkwN//zYIePC2K3vweKxCsWgoVpf6KTgZnYpe7P0o5ftZaNjFyOpa3ZNdiMg8mlXEXcWTcdTuQAgLyclnbsgU+k5U5ZJPaEQgV9RN7IPoLm/mXaMA7gxkNWCQHPXyHGqtoWEQ+ILQM1YoVcq3P8LE8xRqqvWr9exN7osgabpsO+v+jTDmeoTCHPvlX9NUbNn0cszXKqiGIB1/IhP8CXZo3dpFghgqp8DF9mzUUKrEjPqZJZ0VeLzg6i3mKBGf2bVfitm32sXfzHCS7U0PRUNUD9kL7JPCEl9Nj7vg57B2J/XQ07Xjx7vQuvKtWXqetZiV2uN+F6/y83Ts8kSahZx+JXAOE18H7Fei3c5rxypHyPqHaWBd6aFvocmmK/vUHSCkPlG0SPQSW57egWv3qkH2Zk8g4pUhhAqxMKcrSIkos++VfKSM80DZ/NoAFI/MGnWFKQsMT8Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(1800799024)(7416014)(366016)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(261102130727099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0as1SJKl0grEJbAw2y9TNxaTaVwBecW5MBIWqn+/0Qx8xmgRocFi3EYJb3KV?=
 =?us-ascii?Q?Z3s7YJsu7/gy4kH9wBEDEDJJEjcR83XChCajFLB446NeYV4G3D/7hIgzbHdj?=
 =?us-ascii?Q?4B1TWYWnsTMRdFYPRjL1EnNRsapjJucOKdg9t9XjV03kBR4OPLOOvnsh3B+m?=
 =?us-ascii?Q?VLehPdzJGfcJE69TfHlG+hV+H/R3EsdUGedQkg8fPN1ZPNON7MRH2XfZp2p+?=
 =?us-ascii?Q?5rtAyL0N3W3RYiGqdTLOdI+IkKtyWfsj/lE5iUHUvBVg5yDL758U0+pPCfh6?=
 =?us-ascii?Q?/iuSTE2PorRSalWHKTdAaEI7sWAIh+O+yhLRZF/xP700mJGBupdJoTFhGAPr?=
 =?us-ascii?Q?dlTLa4AaF+dTpf0kxSo3/AbTQKmvUnGzxytNt9oPEay0cWB7pxoTrifnPO23?=
 =?us-ascii?Q?M1Pn2i8mZMic2S9Y5H3uFj+9hJAbIEl92gSvzeCNk0oZdMlqXjngDyZtavJC?=
 =?us-ascii?Q?tr7j65tBGFBudBhhMZkU4XQqKceTsF0CvGV2nKAMvuZfTReXAY7dVRp/ASrX?=
 =?us-ascii?Q?7VMd9AnfRAcgipsnemt1pHMnpWCb0SqPDv3zP3sRWyvpbEA16tAxTOuBy8jF?=
 =?us-ascii?Q?JR1LytUZ9UPaRkNOj1mziEybQte/f6oKSMFqOsoCIOS5OEqSmz8S4/dwO+Dv?=
 =?us-ascii?Q?8jTa1PJE+q/NjpvMnSDd6vk2kkYaMmUIXog3xmF3HYKOAmeHZXlYc4rh0gGX?=
 =?us-ascii?Q?t2fLsvDxWMzroUAy+x5Rv9R92z7xYMWapfrs8MRebKjcfKSKH/elVm4R6R1n?=
 =?us-ascii?Q?LZV2HPoJxRbIdWwZ6ha+7Jsg3ECuS7+uF12tQr0Whqwi3Uh3+F5GbEIUKBM8?=
 =?us-ascii?Q?rcVRxPlj9TgnVGHvXjrhNDkBb5WGv7rWW9Pdb0Nqabbm9fzEpuDkUWAzOGXr?=
 =?us-ascii?Q?tvEBkbCfE/0gCM/EGR5sH7oO+QX3R1bHevCxGUPMjUM2SRbsfoZT6r9p5vuH?=
 =?us-ascii?Q?gVxdBxC5yfXn57sk91Ju/J7ATFsq8pEbAJqb9R3vluRJf2fLuUFDAqPatipk?=
 =?us-ascii?Q?YEenfE4PiVxuHk+TwVLfdBXDlGOaT1Y0qoc7rDbJ0ScWd9NeAw+x5ZxOgmI5?=
 =?us-ascii?Q?Mn4T9sfW+IqpSJX0n/j0OUbWYo/GE69IGJqGvQT52pz9OL/7sWnZlMb8KhPx?=
 =?us-ascii?Q?SExOfiniXyaJezBvLAKp2WRRzTr8aV5w8VPS88YRvQGSoYM5hDGlFe0c3+ro?=
 =?us-ascii?Q?neBkovpcwJSnHhX7kB0bth7T788B/4KRJNqEKhbEH2bzAs7/Ly+KxHDoxZuK?=
 =?us-ascii?Q?83OW25Q7BXxrl13B+RYMKx3O1ypImewqoaCTFahc7HHVzbtH1EPhD9IMvxbz?=
 =?us-ascii?Q?iWyefMdCwJVyRUNsaLJZpgHnFhJC+objml3KBrsKiQZzSmOfeBapFt6QehR2?=
 =?us-ascii?Q?fjVvuT12onNbA2QmDfQ5z+aggYfMjGT6Tk/I7HtwkP5ViNjK7ZDczDBmQm4d?=
 =?us-ascii?Q?KmJ0nqqLwjy1M0DdKm4pwKICeSufn+Bb6MepvYWFXeZ8ejlKra4pZSiiQuOe?=
 =?us-ascii?Q?DM3xHCjvty23bHi14E1zuw1J57HyC26QqCLA4QpKN+/qFAis3ZSr9xj00zJe?=
 =?us-ascii?Q?dt/OzfNTVhzWcI30AH43/Dm0UdLF1lGfg0nyioRp3Wis6xl0DtvogYu5VTrh?=
 =?us-ascii?Q?TEqonO6EwpsSLkCNFvDYHI2gaZZuHdy81qhG1IxfvZeHq5OEK3b7nT2mVvbz?=
 =?us-ascii?Q?oSjft/dk5TksuiF2S54GZabwkHMrO6t3CSCf5iQlxi98Il/h51vI12Z8XfcM?=
 =?us-ascii?Q?1xRYXn/BI+gooLhU0mYjWt2ikar5M06wVmMywGBnPcX62NyO0L2n?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7158f41a-da85-40a2-86d1-08df5cb3b77d
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:05:05.9872
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BQ/wx3hiea6p9tbnuo5FIJv2chMIvQWOKMZLENcU+v7+ryko7CVgD+EjC4oqdZXZR2wiAG4Uo4mx38b2h54GHVbVvPsDQqqDiXq1nUE0ume6j5d9+YpLXk+fy/T46qKy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7955
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Previously, ntmp_vft_add_entry() set the query action to 0, which meant
querying all information about the entry. However, this is unnecessary
because we only need to get the hardware-assigned entry ID. So the query
action is changed to NTMP_QA_ENTRY_ID.

Therefore, the Add operations for the IPFT, FDBT and VLAN filter tables
share the same logic: pack the request, issue the "Add then Query"
command so the hardware-allotted entry ID can be read back, and unpack
the response. Three separate functions open-coded this identical flow.

Add a generic ntmp_add_entry_by_key() helper that takes the table ID,
the update-actions mask and the access method, and convert
ntmp_ipft_add_entry(), ntmp_fdbt_add_entry() and ntmp_vft_add_entry()
into thin wrappers around it.

With the Add path moved out, ntmp_vft_set_entry() no longer needs to
handle both commands. Turn it into a dedicated ntmp_vft_update_entry()
that always issues NTMP_CMD_UPDATE, and drop the now-redundant command
argument. Also the entry parameter in ntmp_vft_update_entry() is changed
to const.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 252 ++++++++------------
 include/linux/fsl/ntmp.h                    |   2 +-
 2 files changed, 105 insertions(+), 149 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index fcdbcdc2c5481..5d45de0f32550 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -904,6 +904,73 @@ static int ntmp_query_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
+/**
+ * ntmp_add_entry_by_key - add a new entry to a table by its key element
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry: the logical entry data to be packed into the request buffer, the
+ * hardware-allocated entry ID is read back into it on success
+ * @ua: update actions applied to the entry, 0 if none
+ * @access_method: how the key element is matched, either NTMP_AM_EXACT_KEY
+ * for tables matched by an exact key or NTMP_AM_TERNARY_KEY for tables
+ * matched by a masked (ternary) key
+ *
+ * A generic helper for tables that add a new entry by its key element. The
+ * entry ID of such tables is allocated by hardware, so it packs the entry
+ * data and issues an "Add and Query" command over a CBDR, so that the
+ * hardware-allocated entry ID can be read back and unpacked into @entry.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+static int ntmp_add_entry_by_key(struct ntmp_user *user, int tbl_id,
+				 void *entry, u16 ua, int access_method)
+{
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
+	union netc_cbd cbd;
+	void *buf;
+	u32 len;
+	int err;
+
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
+
+	/* Request data */
+	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID, ua);
+	ops->pack(entry, buf, access_method);
+
+	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
+	/* The entry ID is allocated by hardware, so an "Add, followed by a
+	 * Query" operation is required to retrieve the entry ID from the
+	 * hardware.
+	 */
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, tbl_id,
+			      NTMP_CMD_AQ, access_method);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err) {
+		dev_err(user->dev, "Failed to add %s entry, err: %pe\n",
+			ntmp_table_name(tbl_id), ERR_PTR(err));
+		goto unlock_cbdr;
+	}
+
+	ops->unpack(buf, entry, true);
+
+unlock_cbdr:
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
+}
+
 int ntmp_maft_add_entry(struct ntmp_user *user,
 			const struct maft_entry_data *entry)
 {
@@ -1023,51 +1090,9 @@ EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 int ntmp_ipft_add_entry(struct ntmp_user *user,
 			struct ipft_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_IPFT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	u32 len;
-	int err;
-
-	ops = ntmp_get_ipft_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Note that NTMP_GEN_UA_STSEU is used to reset the statistics of
-	 * the entry. The STSE_DATA is not present in the request data for
-	 * 'Add' operation.
-	 */
-	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID,
-		      NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU);
-	ops->pack(entry, buf, NTMP_AM_TERNARY_KEY);
-
-	len = NTMP_LEN(ops->req_ua_len, swcbd.size);
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_IPFT_ID,
-			      NTMP_CMD_AQ, NTMP_AM_TERNARY_KEY);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err) {
-		dev_err(user->dev, "Failed to add %s entry, err: %pe\n",
-			ntmp_table_name(NTMP_IPFT_ID), ERR_PTR(err));
-
-		goto unlock_cbdr;
-	}
-
-	ops->unpack(buf, entry, true);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_add_entry_by_key(user, NTMP_IPFT_ID, (void *)entry,
+				     NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU,
+				     NTMP_AM_TERNARY_KEY);
 }
 EXPORT_SYMBOL_GPL(ntmp_ipft_add_entry);
 
@@ -1099,50 +1124,8 @@ EXPORT_SYMBOL_GPL(ntmp_ipft_delete_entry);
 int ntmp_fdbt_add_entry(struct ntmp_user *user,
 			struct fdbt_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_FDBT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	u32 len;
-	int err;
-
-	ops = ntmp_get_fdbt_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Request data */
-	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID, NTMP_GEN_UA_CFGEU);
-	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
-
-	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
-	/* The entry ID is allotted by hardware, so we need to perform
-	 * a query action after the add action to get the entry ID from
-	 * hardware.
-	 */
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_FDBT_ID,
-			      NTMP_CMD_AQ, NTMP_AM_EXACT_KEY);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err) {
-		dev_err(user->dev, "Failed to add %s entry, err: %pe\n",
-			ntmp_table_name(NTMP_FDBT_ID), ERR_PTR(err));
-		goto unlock_cbdr;
-	}
-
-	ops->unpack(buf, entry, true);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_add_entry_by_key(user, NTMP_FDBT_ID, (void *)entry,
+				     NTMP_GEN_UA_CFGEU, NTMP_AM_EXACT_KEY);
 }
 EXPORT_SYMBOL_GPL(ntmp_fdbt_add_entry);
 
@@ -1413,17 +1396,34 @@ int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port)
 EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_port_dynamic_entries);
 
 /**
- * ntmp_vft_set_entry - add an entry into the VLAN filter table or update
- * the configuration element data of the specified VLAN filter entry
+ * ntmp_vft_add_entry - add an entry into the VLAN filter table
+ * @user: target ntmp_user struct
+ * @entry: the entry data, entry->vid is the VLAN ID and the configuration
+ * element data provides the values. Since the entry ID is assigned by the
+ * hardware, so entry->entry_id is a returned value for the driver to use,
+ * the driver can update/delete/query the entry based on the entry_id.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+int ntmp_vft_add_entry(struct ntmp_user *user,
+		       struct vft_entry_data *entry)
+{
+	return ntmp_add_entry_by_key(user, NTMP_VFT_ID, (void *)entry,
+				     NTMP_GEN_UA_CFGEU, NTMP_AM_EXACT_KEY);
+}
+EXPORT_SYMBOL_GPL(ntmp_vft_add_entry);
+
+/**
+ * ntmp_vft_update_entry - update the configuration element data of the
+ * specified VLAN filter entry
  * @user: target ntmp_user struct
- * @cmd: command type, NTMP_CMD_AQ or NTMP_CMD_UPDATE
  * @entry: the entry data, entry->vid selects the VLAN filter entry and
- * the configuration element data provides the values
+ * the configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_vft_set_entry(struct ntmp_user *user, int cmd,
-			      struct vft_entry_data *entry)
+int ntmp_vft_update_entry(struct ntmp_user *user,
+			  const struct vft_entry_data *entry)
 {
 	u8 version = user->tbl_ver[NTMP_VFT_ID];
 	const struct ntmp_tbl_ops *ops;
@@ -1447,70 +1447,26 @@ static int ntmp_vft_set_entry(struct ntmp_user *user, int cmd,
 	ntmp_fill_crd(buf, version, 0, NTMP_GEN_UA_CFGEU);
 	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
 
-	/* Request header */
+	/* According to RM, the response data for the update command will
+	 * contain a STATUS field, even though it is a reserved field for
+	 * the update command. To accommodate future versions, the response
+	 * data length is directly set to resp_query_len, which is large
+	 * enough to store the STATUS field.
+	 */
 	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_VFT_ID,
-			      cmd, NTMP_AM_EXACT_KEY);
+			      NTMP_CMD_UPDATE, NTMP_AM_EXACT_KEY);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		goto unlock_cbdr;
-
-	if (cmd == NTMP_CMD_AQ)
-		ops->unpack(buf, (void *)entry, true);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
-}
-
-/**
- * ntmp_vft_add_entry - add an entry into the VLAN filter table
- * @user: target ntmp_user struct
- * @entry: entry data, the vid and the configuration element data are inputs.
- * On success, entry_id is set to the hardware-assigned entry ID.
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_vft_add_entry(struct ntmp_user *user,
-		       struct vft_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_vft_set_entry(user, NTMP_CMD_AQ, entry);
-	if (err)
-		dev_err(user->dev,
-			"Failed to add %s entry, vid: %u, err: %pe\n",
-			ntmp_table_name(NTMP_VFT_ID), entry->vid,
-			ERR_PTR(err));
-
-	return err;
-}
-EXPORT_SYMBOL_GPL(ntmp_vft_add_entry);
-
-/**
- * ntmp_vft_update_entry - update the configuration element data of the
- * specified VLAN filter entry
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->vid selects the VLAN filter entry and
- * the configuration element data provides the new values
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_vft_update_entry(struct ntmp_user *user,
-			  struct vft_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_vft_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry, vid: %u, err: %pe\n",
 			ntmp_table_name(NTMP_VFT_ID), entry->vid,
 			ERR_PTR(err));
 
+	ntmp_unlock_cbdr(cbdr);
+
 	return err;
 }
 EXPORT_SYMBOL_GPL(ntmp_vft_update_entry);
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index bf6ec01bd04b6..43b1dcdf1e3b2 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -308,7 +308,7 @@ int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port);
 int ntmp_vft_add_entry(struct ntmp_user *user,
 		       struct vft_entry_data *entry);
 int ntmp_vft_update_entry(struct ntmp_user *user,
-			  struct vft_entry_data *entry);
+			  const struct vft_entry_data *entry);
 int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid);
 int ntmp_ett_add_entry(struct ntmp_user *user,
 		       const struct ett_entry_data *entry);
-- 
2.34.1


