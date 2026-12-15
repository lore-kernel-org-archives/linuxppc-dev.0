Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8438A606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ef/f5b6A
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWbX1fm3z3dB7;
	Tue, 15 Dec 2026 20:15:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20a::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326104;
	cv=pass; b=Z9504E0mjeiQIn/QP32+ythFhK0wclDJrGGpThsNZr7OWUCQ89yQldpKTyNqrUpLAL41TCHpLGwr+mUcigk3HCQ+AmthJLxDaCktqq0sCIKSVIpAvOw43CB9SrQ8da/jfUC0QakRE/7q5ezMXUN2B/uTbBjjbd6dV0T3r+h6h3VDE0NCEw/bUUa6ulyirlcZmNiFjECXZlNitsWee7kzVaB/eGn/Qyk/FWaPe0n9uMlaOERSz1OA+xevH7z9Cp8UawIP/b1JdhySbu0rtjbMXKxZb7DeAkhoUL5SbWWnIcYQt7jqfq3lV1DjLMfbO1tTGsoJP/pQ42mF5MnS4FIuhA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326104; c=relaxed/relaxed;
	bh=JpOOtXYPHOF+3YMGJXNgO9/G1LM8T/KhXARtOhzMnRI=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=XAVQkorJFdUzpJCs2EnAmcOYUzfHdNZgBhPebjJpUWxwDnUsSGRQLfU1S87b3rhKb79D4Ea/U6IzB5slBfrg6rXNRpAaKut4JMryJB7rgrg8pZn6U5ZQYv/6v2BNoo61/TeauqjaZ9Ut2WCVozfRU4hZmrATi5PZtV7ScvIhxPPcS4viRghAFhs+vm85uIvtO+2q9UY8b9QX+hdk/iCSFg8fr5nLNO/4yiJACpt1101Go8uBQZ3WwUirroTUj1Ij885l6REnbwkOQDhRdMdM2fZqLdn0dBf/1n2JFQaja6xhYWS2Erw96WxDw4SkaZbnPh+/Hj6QeF/tGpVP7iyOQw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ef/f5b6A; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ef/f5b6A;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c20a::7; helo=pa4pr04cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20a::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWbT5pJWz3dJ5
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:15:01 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cEti8MSCjkFMpDKIm88JvSTJ2r1MxkJWhzOPzAXaDiGffF1e96JTGpUj5R1MIHbIuLuOSOaZqro7OrHFbZw5kftqBc5E7Uejogz1dgBdyHjlsVVxiMPirJ0G5v1/QpGORJctL1Jxik+7Cq3F4Mtrao/a/AynJY8g00OWvnRkLyHR5ovNYTyEKdLCdrZlAUUY1sEz3CFlApZztNihnzT+xQO+Do9mJUFkVYRQe+yn/RGRiNdM07clft/YZyzxpQuk1M+fX4HnxcsI0qeijR1pRoE/OqB0j+Dqxs5Kbw1cvMSju2LP5d2jQmppTRhF99G1cZ0wer5MJQycUr+a/QmLEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JpOOtXYPHOF+3YMGJXNgO9/G1LM8T/KhXARtOhzMnRI=;
 b=fxn6MNtg1HXPaCLddXk9tEdUS8aYDeGh0d1yoUeFURm4czKCWATK4rn7aKMnc+s1w2zivrzbrd5OwuUOOyPci4e0CLbZEJhrifZDUFlw3n3TPhYMm1DF9vFvNim+k1kSj9EtKYc+B+bnuq56N48fgmvk9/rhX41JtPoq99fHdAz09se4yHw37OSwm6n4KFkKk6/Ftpzbm91Dvk5nA+mxKm2U9XmJuri5ABCtPFHKU/qnTB74sizbt/7FUhpTBtd5GQS3YBnexYR1I/feoxaGmRwp1vFLn7bVkSmLU0QAvzI9bxLXG2Xfm9byHV5NV+J7cetZtt8ql3SBOIrbZqtXIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JpOOtXYPHOF+3YMGJXNgO9/G1LM8T/KhXARtOhzMnRI=;
 b=Ef/f5b6A/0rk5QvXLjm0oDZCbrTMJD1JtrnHGoL54HaghwhhgCTJS9hk3nqstikdwtqRfGhfD5dJ7C9o8t3GiKpKCefcZBLoxEiQ1pEdCrgRA+Dc86cUThaZwqhX7KfJIZVa/lXsm2qzxQt268AlPegVB7wy9AqAmqDuOT+k4ju+UJQCGcNH74WsyfViuoglhe5Zaqq0cGi2avMKlc763rLrjvGalrkQMH9PZxxcohNayxthEo2LBCH95xs1JNbEXUP0nOcjnMO9P9JPAgSW1E0eSlzSrfUXG53D7qpY192c4P7GNTD1Fv2MeOLncE3g+Rxvgn6YmgvEH0wWjotJ7g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by PA4PR04MB7918.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:14:45 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:14:45 +0000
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
Subject: [PATCH v4 net-next 14/14] net: enetc: convert the RSST to the generic NTMP entry helpers
Date: Tue, 15 Dec 2026 17:18:31 +0800
Message-Id: <20261215091831.3522881-15-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
References: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0001.apcprd03.prod.outlook.com
 (2603:1096:4:297::16) To VE1PR04MB7216.eurprd04.prod.outlook.com
 (2603:10a6:800:1b0::22)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|PA4PR04MB7918:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8743fcbd-b518-4839-854c-2f3310c83251
request-id: df6101d0-bc19-4aa9-9e0e-08df5a8bdc03
X-MS-Office365-Filtering-Correlation-Id: df6101d0-bc19-4aa9-9e0e-08df5a8bdc03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|921020|22082099003|18002099003|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102130727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dcLJrTNK5eHCwV6f4Qfg3XZmLV/4ekYdTnaJTw6bAF47ge8WMJ4ffAG57Re6r4OVEwpkPKtTSNgFKVBwl+KYgDGGRTTtSIykNzJBw1vPDAZT/K0FQTg2Rl5Tnm0kZaLScRt8BihPTXPPag2OcJvHIAleffwGFSdmOBlbC2HEIkk3wmJH9lZFRmt5OgFPBe8Z30R0dyOsXDk+LdlCUHL9ck+dQ84mgkL2s/0MlZkxGmFRdaDW2xFgpg6rdarTEb4gT3VQF4WxZ82NQbhYgGJ470a1R8rJUyyOgOQ9aoAHKHrqKm0uUUfXPt1F9BbHTQhPuhCLxkJm1WYasTHnaSHsS/RdHU1jE2YydQ4gBR1rfjMoO/0cKjDZGbP5ZimE78ArHPXcKZ2I9ir0WmmSyWsEtLiiwtmF08lDm9EZ7l6/yppTHSbAtyWUsWor36sTJa/YnfM1QdJzLVUlK6BWPJXEixAwl//4l/A6cbHFsQeBkjD97AMPTeCVgXpU85V5mC9L8RtdFdSciIxEGBIsfuEa7YsRuG7rYCA8Xae2gpVxSyjVEKOo5iu8lFQjeUOx/yNtjTOTW3o9/Qn9ugqfvbOA9y0yx1QfQRTzW9eqtcAF2kWwJqlz0Sn3Ki0PNqw/KijdiMxJtNXfQQMT1attcsEhJCb3tLT3B174VuaO/SneCtfcaVTvDu7bsn2E7vkdFiLwD9WlWZQw/US3y+1N/E6aqg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102130727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5a8m6kZNo+dbi/I2Z9H00WeUrrQO8HglPcVHqum30hV0VHSgQltlT6YSp2fo?=
 =?us-ascii?Q?0yWqvs4Ay+PWX4gp3BPBlx1RG3abxBLnVN1hCk9Q3wbpPwRSX0H8YoCGtGcF?=
 =?us-ascii?Q?fG1m15BjIhZrbgjf51GFGqmsG4iKAhFzJ+JrMnnN+t4HDQgnmCGpGxNEQbyp?=
 =?us-ascii?Q?J6k1qK7WYugdmW1b5mcIUzObO6GHK+VYyEFX3MddvyZbJjh0kw45XXXbT1+A?=
 =?us-ascii?Q?j0MlzQDaymTo7gr5faqjfEweHVEJPf2IvmYU+x9HLuYGGmIV9rDnMjGfpHTu?=
 =?us-ascii?Q?Z+tLGBTrdlq2Gx5stkUhUUBB/zgyFDpc5r7/W4W/NikPI4vCqQfDOgybvyQM?=
 =?us-ascii?Q?LEtuArOc7t386iFcqAdKkFvtLmw9TK1/363BaFfArOAbnGElbFWAv+FSG+V5?=
 =?us-ascii?Q?LxGCrelC5MzYGu8uZ+xjlS7Zctjqd+CpMA1M65wfPUjFn4CSIJk0bxzNoWOs?=
 =?us-ascii?Q?hSwC4SW/p/9e+R8beui+TPDyX+gZJpBobTUfBU7XubGsRYCa+yaYIjAiue6u?=
 =?us-ascii?Q?YZtnj/k21PhOvXfw8Zh1eknnKNdI9sm4j/2ac0fhSF8KiQliL6ZeQWTbhtmx?=
 =?us-ascii?Q?qmmZcap+iu/RVbz3Onpzs/aU0DJCFqUgk40v9FaGYnGUf/Rk/aOw11B/oFkb?=
 =?us-ascii?Q?Osj9QoojLeth+t5gnccgt1gsZ6fs89ZY9oQFi2B7pIJVGWmdlds+BetAlShh?=
 =?us-ascii?Q?vDt87ZanNBeOOi/W2jRYj9WTAM+2JvcBIb9cH4repGSeFIPLnzfljo44s6q2?=
 =?us-ascii?Q?b5aA125R9Ce9iCMS/j7NqMxitXMn+0I2NGcKB9/oro68MxPBLIPJMap02MlY?=
 =?us-ascii?Q?b3998qA9uEJqzojO2BiuyAD4HC6W1AOdcr0HLARxeOh/aTfcRSJw94bA+rTT?=
 =?us-ascii?Q?KEggD8I3zwtRxP9fzaLVr3vF5i62/IAkpDDNxqioohq1Y6N7DSwvjy5z4GYv?=
 =?us-ascii?Q?Q1z6EAg8+WcRXplxgFWnwSj0iO5ba21baJg5IKmWFrXa98oom1Qk95pPHOuF?=
 =?us-ascii?Q?ea0PGJmnj9bI+jUroywva9G+eGc+dKv68GcJ9t2v/OKVVPmbrZDckxYCeXOo?=
 =?us-ascii?Q?FCFVDRkjfcbrL+1uiiPCK8Pd70L30cNh7X01XMgk9+w5BgRHhOmdx18fd34g?=
 =?us-ascii?Q?rzKneZOcrqwqkIxrnFEW7IfxGwNOdEwIwOIz/YCwlRHvGcoO8HrsTT1FVn5P?=
 =?us-ascii?Q?LiZKntqS9NJuh9xGf3CU2nIsMTWyqJp/EAEtm+7qi7ZErKdedrEVzci+wXqp?=
 =?us-ascii?Q?MlLBP+k2EVVVHeMevW3hmlu4L0BEdzjHpYs7kcspy8gK3ZenOY5iyeO4jRsP?=
 =?us-ascii?Q?d1CRZkD85q4JoQeM4Su1wPStF/5g3VqedvLd4yX1cm7+QLHnkHJYNRWZgrup?=
 =?us-ascii?Q?E54qPE3+7zjgbNTM982M0a4AREy5hIDGPw2XsaAoVFNozdd4uPgdAK6t1InJ?=
 =?us-ascii?Q?ozBDv/v7UAIf4EyQ1cYucP8hm9Vwq27MGFqqhPRKT/WvD23me/X5y7vsOYnG?=
 =?us-ascii?Q?2ISd/I/xpS+z8LMcxslBcY+tXdr7lowAImGRZu4C/Zyy9b023e8ajb+tWdrC?=
 =?us-ascii?Q?CPfyFnBxaZzVbmKiBXprVHttijNMovEb8/6nWJEq12tGfxw6Pqh0QmkVVXMD?=
 =?us-ascii?Q?7aXE/0b5L6rH9kk7mRMosY2vq9GOyHhUSk5L/aB5lj55tW8xbHa2s7PqfVaw?=
 =?us-ascii?Q?RUr37GxDE+zzPWWX1z/fx+95nX+sB5EYUFpHYEBbcDplVMdmSlU+7wP7d4Mg?=
 =?us-ascii?Q?OINXxD9g7q2Y8F2J7B1+U5Genfzq9bwFTZ0ybVmkFU/XTla8Iidh?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df6101d0-bc19-4aa9-9e0e-08df5a8bdc03
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:14:44.9270
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nSNeWYKAeCoM3fkvg9934aDRf5UjOh1H5WvIZP3/gyJql9oj6zJ8P0BGIoqAVG6D5A08effsN9zpzBBDC8cV1K3euJaEUgZFVDw4qHapm7y5ys135nDSWdNBVw+JGwzh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7918
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

The RSS table (RSST) still open-codes its own CBDR sequences for the
update and query operations, duplicating the logic that is now
provided by the generic ntmp_update_entry_by_id() and
ntmp_query_entry_by_id() helpers.

Add a set of table ops for the RSST, moving the packing of the group
values into the request buffer and the unpacking of the queried
groups into ntmp_rsst_pack_v0() and ntmp_rsst_unpack_v0(), and
register them in ntmp_table_ops(). With the ops in place, convert
ntmp_rsst_update_entry() and ntmp_rsst_query_entry() into thin
wrappers around the generic helpers.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 114 +++++++++-----------
 1 file changed, 51 insertions(+), 63 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 5d45de0f32550..6fc86c98eaf1d 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -347,6 +347,45 @@ static const struct ntmp_tbl_ops *ntmp_get_maft_ops(u8 version)
 	}
 }
 
+static void ntmp_rsst_pack_v0(const void *entry, void *buf, int access_method)
+{
+	struct rsst_req_update *req = buf;
+	const u32 *table = entry;
+
+	for (int i = 0; i < RSST_ENTRY_NUM; i++)
+		req->groups[i] = (u8)(table[i]);
+}
+
+static void ntmp_rsst_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const u8 *group = buf;
+	u32 *table = entry;
+
+	group += NTMP_ENTRY_ID_SIZE + RSST_STSE_DATA_SIZE(RSST_ENTRY_NUM);
+	for (int i = 0; i < RSST_ENTRY_NUM; i++)
+		table[i] = group[i];
+}
+
+static const struct ntmp_tbl_ops rsst_ops_v0 = {
+	.req_ua_len = sizeof(struct ntmp_req_by_eid) +
+		      RSST_CFGE_DATA_SIZE(RSST_ENTRY_NUM),
+	.resp_query_len = NTMP_ENTRY_ID_SIZE +
+			  RSST_CFGE_DATA_SIZE(RSST_ENTRY_NUM) +
+			  RSST_STSE_DATA_SIZE(RSST_ENTRY_NUM),
+	.pack = ntmp_rsst_pack_v0,
+	.unpack = ntmp_rsst_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_rsst_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &rsst_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static void ntmp_ipft_pack_v0(const void *entry, void *buf, int access_method)
 {
 	const struct ipft_entry_data *e = entry;
@@ -670,6 +709,8 @@ static const struct ntmp_tbl_ops *ntmp_table_ops(int tbl_id, u8 version)
 	switch (tbl_id) {
 	case NTMP_MAFT_ID:
 		return ntmp_get_maft_ops(version);
+	case NTMP_RSST_ID:
+		return ntmp_get_rsst_ops(version);
 	case NTMP_IPFT_ID:
 		return ntmp_get_ipft_ops(version);
 	case NTMP_FDBT_ID:
@@ -881,7 +922,8 @@ static int ntmp_query_entry_by_id(struct ntmp_user *user, int tbl_id,
 	}
 
 	/* For a few tables, the first field of their response data is not
-	 * entry_id, so skip the entry ID check.
+	 * entry_id or the table only has one entry, so skip the entry ID
+	 * check.
 	 */
 	if (!compare_eid)
 		goto unpack_resp_data;
@@ -997,82 +1039,28 @@ EXPORT_SYMBOL_GPL(ntmp_maft_delete_entry);
 int ntmp_rsst_update_entry(struct ntmp_user *user, const u32 *table,
 			   int count)
 {
-	struct rsst_req_update *req;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	int err, i;
+	u16 ua = NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU;
 
 	if (count != RSST_ENTRY_NUM)
 		/* HW only takes in a full 64 entry table */
 		return -EINVAL;
 
-	swcbd.size = struct_size(req, groups, count);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
-	if (err)
-		return err;
-
-	/* Set the request data buffer */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_RSST_ID], 0,
-			  NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU, 0);
-	for (i = 0; i < count; i++)
-		req->groups[i] = (u8)(table[i]);
-
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_RSST_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev, "Failed to update RSST entry, err: %pe\n",
-			ERR_PTR(err));
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_update_entry_by_id(user, NTMP_RSST_ID, 0,
+				       (const void *)table, ua, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_rsst_update_entry);
 
 int ntmp_rsst_query_entry(struct ntmp_user *user, u32 *table, int count)
 {
-	struct ntmp_req_by_eid *req;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	int err, i;
-	u8 *group;
-
 	if (count != RSST_ENTRY_NUM)
 		/* HW only takes in a full 64 entry table */
 		return -EINVAL;
 
-	swcbd.size = NTMP_ENTRY_ID_SIZE + RSST_STSE_DATA_SIZE(count) +
-		     RSST_CFGE_DATA_SIZE(count);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
-	if (err)
-		return err;
-
-	/* Set the request data buffer */
-	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_RSST_ID], 0, 0, 0);
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(sizeof(*req), swcbd.size),
-			      NTMP_RSST_ID, NTMP_CMD_QUERY, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err) {
-		dev_err(user->dev, "Failed to query RSST entry, err: %pe\n",
-			ERR_PTR(err));
-		goto unlock_cbdr;
-	}
-
-	group = (u8 *)req;
-	group += NTMP_ENTRY_ID_SIZE + RSST_STSE_DATA_SIZE(count);
-	for (i = 0; i < count; i++)
-		table[i] = group[i];
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	/* RSS table only has one entry, so setting compare_eid to true is
+	 * meaningless, so set it to false.
+	 */
+	return ntmp_query_entry_by_id(user, NTMP_RSST_ID, 0, (void *)table,
+				      0, false);
 }
 EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 
-- 
2.34.1


