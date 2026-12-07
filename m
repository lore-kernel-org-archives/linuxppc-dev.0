Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7038D606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dbHQf+F1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZ1V1hgWz3bmC;
	Mon, 07 Dec 2026 18:46:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796629614;
	cv=pass; b=XMRNBSviiXfb1KARoKijRhGuc+DYZ6mp5dPTq+4WmpfDsKB9e/d8pyq6wsTbvztwUmudZQzZuDmzadJNMKaxDJ2MO6yPJFPguKKAAk0tGIlhC1bh1hS5vGfjp3qG5HTcWCJl8W9BImONjy6tw/VrLgSjF3JjKnNH77bo6OnJFC6CXtnQMCt9EtiukV3HDb2x5USsAlYHeiGi7rWvgNyEs+SLkgObA7Z0SPx8+oQV4M3vNTwjLVJlftL/2ObPOISEmX0sPTIvu+UVwol63kLtNdF6bWkD56+jxMaBRYV6ywrOMtjeagyDzR5Lnw1L5w8cuS417v/WIKysLfH/fQARMg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796629614; c=relaxed/relaxed;
	bh=kQTkO+ImOeMjQfLCYlgmyPMy2Blt/bm7k/nWjFrJc1M=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=I1fFBemn06ts3yjhkREc1ZTFD4VsEthhndTjKyWCujkRWsapmBuNd+rtQh+QQzn4/4ghdb34iC8dMwR1UVlHFX6EEFfN+VBNlUoDxkkukpbaYMtRv1mg4ltvOrlmTqwnlhrKk9l5IfNcBOjJ5cQKWJUtL4qpi2Qr3/VmidR08RcdBCgggZEKee9ubbXNZc4ZBCT413XnaVqlu70kG5p8g0NqbY3xEe7attgOJacRnTlt122wSBQpAbta2BYjhz6xQvPl7LenQBMMj1A/jQKxY55Os4Yh6svlis4NQ4HeNKEyd/n+yGilipVhT7HDaklfjB6v+oqYjPoIJ5grV0yftw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dbHQf+F1; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dbHQf+F1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZ1T0cMdz3bjG
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:46:53 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=friDU5O1Li5Yg1KDeLBDKC5rxjpZrSJfI5E6D1h7P3u+/ELNBUuoM6m0RlsMRVZ1JUZV37SU87xH6L/SUsxDEFWRBFysIcJpjpf7VAYZbfn08UPUgnbF/+nbTCSjGLaaLjlw8AiVFXvjfiFKztteRpTEGAGxawbHcoWo2QN1KEZx03IAzmzWsvoJG1VLAzxJgvSHAaTQemybTJtImFR6Mk7f9jmxJTY7tC47MwIaxotF4KdZTG/Exp/GDanIfglQoeuKwmIiRyiIEH9dqKFAuZeQaRy6R9gVpds9dzm76KyxA/yMYEaN3+2/KWipmLjBrTZ/pNamEBGE02/TMQMTtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kQTkO+ImOeMjQfLCYlgmyPMy2Blt/bm7k/nWjFrJc1M=;
 b=dG8Zs+JyFmtNyePhQfAQG0SGC6VApYmeBfiueQTv72+rQhCFljalNwI8AXO4OiGTkvQ9s+1W7j+Rz9WPNXnRUFN1EuQldYkwQMLVdloG63tgoJks0iQg7la+2N0DisYGdCcwS8uUIVyo5p4EVNS/o25XeI3A2fu3wyB7K8kWrae7f9FfdhvwJqbyam03DWNZ9xcr0rpOhRzDBZPB7aWNsk2UFK6YWSpVnQkfhf8hO4B2PrnSckNwIMygYpGHySZ1GME4qDIsY8Pg953nJsHAk7cxzoxF+cpBbe7cnl0qvw8kyOefGp9NXUmmcztZIl6Q/Zx/PYVPdNcq7NuZKmTsDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kQTkO+ImOeMjQfLCYlgmyPMy2Blt/bm7k/nWjFrJc1M=;
 b=dbHQf+F1nKXBd0+8iVzHLEY08o/xdwr9+AqO5WRMyrvkcc/DsTPJHMH/xrB20ybKwY7WK4fn4MZV0NsOTPf9d99OYi1dUy/M8nME6drTP9/ZX4UmiT3BTQ2fjAcAfquwl10thaY8VoAY4A8g/rdxkAFTM5uGOho2/FWUIipgrzv9QFOJRhY2y8idRY+DQTR4cEFO7dNZbBbnuwKZErkHDl/exJ4v7AnQgVvBw/H+1bZq8fwZF7CSokJr/xcfDTaVmqGLU4h2bqb2JpelwmrjnhGk4YC07toa8P1bOAY8Tf6S2ed3KqB0rW28UiwuuFjE69qpQ2a8cSN/gAYCRddd2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMBPR04MB558119.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 07:46:38 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:46:38 +0000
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
Subject: [PATCH v2 net-next 06/14] net: enetc: decouple ETT logical config from hardware wire format
Date: Mon,  7 Dec 2026 15:50:59 +0800
Message-Id: <20261207075107.1711731-7-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0009.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::18) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AMBPR04MB558119:EE_
X-MS-PublicTrafficType: Email
client-request-id: 30335b65-8bca-4187-9cd8-274ae422308c
request-id: b05af9dc-6241-471d-c1b9-08df5436399d
X-MS-Office365-Filtering-Correlation-Id: b05af9dc-6241-471d-c1b9-08df5436399d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|23010399003|7416014|376014|366016|6133799003|22082099003|18002099003|921020|56012099006|261028144727099003|11063799006|10067099003|261026121527099003|261026140227099003|261022105027099003|261102130727099003|261021121427099003|261021123027099003|261102123227099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	uJQbsjPCrYI5fToCSD/nq7cB3wiRvbYjp4h+wucd4xIq6dRQ4mWQcFIs9LaV/tAAXSCFQSt55N6dAnA68PVcUX6mJjYgDPJF7mR6hW4fkj2k1fBEHa2ZO66Kna0RyTWQgn5tbaUZvWmiifIT+OXE4wCc/Yv7YVTXBR+jc1bU3dwtQPTv9pgnIuivshsOoFll5B6/IRdQ0sfWncGawwXoHgE2dEr27/WCHmNv/cWDMeQLYKslL3Vi8xl5Vgy8lFK80ws9sloe2VYlad83FeFt9aWZf+X+88qDNWUfV+NQvuhRfXEvu7F31piYgCGF8hvnwXjZh1Z+fDgDX+/MR3+OOI4k/83y7S13XaH1AI/05hIGQpE/Zj9rHbyZgSyjqySo30dFAkx1GDt78NGVVe7Wpcc5+5jtDdVRS5KGvExyrbNyvmBkXHl0G0EtsBdnzLnpc1EaO7BCaAZM1umFBTRNaRGkIlxB1TafBC9aUqG8lQq6bYRAlALsmtqyxfd6Bzxba27OijoSo2GhCmUw6ARDXpZaRWZnbG73pC4FarxhnbhTVoOGNLHUsECgohhaINHu00YS4jyjemEKldgsLEQknsG4sJAH8bStsjga+OTZ1rSX/3mpay21lZx6brhJFDsS2aPkzQSqdrzl7MOxbw82n+/Clupq2ILASeV7TeccsCv7egfwDag+t0PpbacYjk+Vt3ihPqnx4V5PN04KeKPywA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(7416014)(376014)(366016)(6133799003)(22082099003)(18002099003)(921020)(56012099006)(261028144727099003)(11063799006)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102130727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fo/NOe/JaWzBYJYPSuizz17esnipWML2oKKZEQKFKdB9YuW8vWVMqKZlj3LK?=
 =?us-ascii?Q?YiiSUu1ZElylOVKw9pGI5dCuVn+icyHTv8gpqRXQjHK0pk77avqxBeMou/xT?=
 =?us-ascii?Q?11vyJzXnou28wOGb4OVcitozDJqnU7sgKguHV4IvFIThFtoQzCQLZbQphWmh?=
 =?us-ascii?Q?LKl1W2YswizrA71ALf8MfILlz/dl7Yato2A3h1DoMWhS1r8inCPr1J0oJw9C?=
 =?us-ascii?Q?RBhjzMqIFJfpWP+IegAPZBs8ejn3P8MoSBJTSpgPVjl2JuMjwa7tBPqpreY/?=
 =?us-ascii?Q?eAKQ7z4j9jeWNj8pjIJWq0pVzYNKerDcZZYROcdjXRACcUK/QzLf/WFOYHKA?=
 =?us-ascii?Q?N/W3yQ/w2SMXpyZJECR8RbKhZbWM61k6Gs5ZPoKilUqcFirZoElPhx5DzvHs?=
 =?us-ascii?Q?zboMOduX+8B0RAF39w2IfyO21sIkrXghtIdPZGsLGXQb6COY8x+TK1Wu3BhM?=
 =?us-ascii?Q?caGOh+/zKGxAxEpgee9AXQx+SbiJk6/AY9Sy+nKIQy09IDBPMKpW6Np1OdHc?=
 =?us-ascii?Q?+WkcE8ZzD1+GJ6suOZwh6ueGCcdyOgqmcOTRUqhWnacA5xtKTeF0Kwz9oMXZ?=
 =?us-ascii?Q?yFT9BNeNyaMkhCATe4H5tM8JGbKjV9ESaoSr4BxLPRnDkyUlxe7Jnc3pRhYx?=
 =?us-ascii?Q?Q/H4jbeu3Zz4iuEc5gCCbBt3H/+KXfPqg9eOthfjcNhX3i+kX0CodZSwr+Jl?=
 =?us-ascii?Q?Ep1ASXAHBJ/rkDOv0npW6Mah+UJ79YzcM83xAE63DFSmlWJAwrKRrxFXpH6I?=
 =?us-ascii?Q?bESKKcAfslqzKYJ02ME5PfdLN1bIasNKhPRtuapIsBnrzEmVFYl5S5Ig4zQ2?=
 =?us-ascii?Q?YmbtdyvZA2K2h5uS1Yj/B5BUe+Rq6TZyHXb0NU97e9wsYtHpUtBGCN7dWGrh?=
 =?us-ascii?Q?Qq/VCf2vPgkcSJvV+JwfcvWl8AUPG3G3CZeb40LZVx+ldzYsmtgNyV4sbPBJ?=
 =?us-ascii?Q?GV7tkAdeK2fcbX/uAwpPMyvZJruyge8XZWabhc/iuW93kN/o2qbEZean8hY8?=
 =?us-ascii?Q?HF/xE0lXjZlq2WYw5RHPQdruaJ6skFjVqc5uEBFXDPJoZ4E5zAgYkFEebn4+?=
 =?us-ascii?Q?mK2bkxx4esbVKc895pDvAwGI+iqZCazbNfTh9BIgl+IsOX2dRpsCo5LXI1PN?=
 =?us-ascii?Q?dT3Sg1Vs50lSl6Vp7HoKDP+ZB8yWyFteSF+leInTyh8ZucvK9+lWghXJ97Kx?=
 =?us-ascii?Q?ejrLKSeqOVFonuu+3imSyj2bbHfKoJXx4IoHsw7qHm7jxNaZLOHfJh1uQd3t?=
 =?us-ascii?Q?nyjmRhmy6U4Rkuz59Cz3t5YTU1peeqvnkJiCtsUpLiuUaLqZT92syMv2Kmqk?=
 =?us-ascii?Q?D0ImCL6axyvIbawptdMdx7u+qSfOJXhk5vUp80Mluu/1v/ZNUjn324fDadnk?=
 =?us-ascii?Q?ephAy1GoAG4/cIFccZIzuHHC6hU+XVOTCE4H0UNHpSRuYmqQlhTIHCXvlTJ9?=
 =?us-ascii?Q?dpRgVSGCdTc+rJ8CW+fIai8vtBBb3JqxXj0u6Jq+ufWehJn1dQYqU6X/42AV?=
 =?us-ascii?Q?Q9J7TcmbDeL5XnpBGsoPCoCI4OIoh+t0zF5vlICWYaKw6tNYyBfTndT9Z1wq?=
 =?us-ascii?Q?nh3OpZ7terakw6tEMeU0VlhOXmkaKv118wunHFy6l3d362pHAJzZBPMe5OC7?=
 =?us-ascii?Q?ilZ51/nHjeruB/pJkEY7LyXWSU/FA1cT4BW+u7flWQNnpe0qzOpGTONdaVZn?=
 =?us-ascii?Q?xPrVsZRW2Opmi1+wPUUi7LXCSc/P6feHM+i8eSme/wofXtP0gawRxU8hgiB2?=
 =?us-ascii?Q?cXbxwhmUpF/UAsqPjeSwrUEWQ0YP/sdzgt4511cKQY4UJZ5Y7D3C?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b05af9dc-6241-471d-c1b9-08df5436399d
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:46:38.4646
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VnQSSgS1oYIoI0X572yCswzhAD+SrqeK2DtV8+wb7sEw+ehofmppgnbl/NTemU4CPhhD3L+OcagkFrD90JxQPGY2sgQJR0ZxiaoOm0p3ybpe1iIys7D4m+NJHSmlsmAH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB558119
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement ETT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
ett_cfge_data is the hardware CFGE structure, so callers must know the
wire format and open-code endianness conversions. This interface is
hard to extend: once a new version changes the buffer layout or size,
updating the callers becomes cumbersome.

Add a version-agnostic struct ett_entry_data that uses native CPU types
and also carries the entry ID, and move the wire structure into
ntmp_private.h to keep it internal to the NTMP layer. Add a struct
ntmp_tbl_ops instance holding the buffer size and a pack() callback, and
select it via ntmp_get_ett_ops(), following the MAFT, IPFT, FDBT and VFT
tables.

Reshape the ETT interface around the logical config. ntmp_ett_add_entry()
and ntmp_ett_update_entry() now take a struct ett_entry_data pointer
instead of an entry ID and a separate cfge pointer.

A future version can then be added within the NTMP layer by providing
its wire structure, pack helper and ops instance. Callers may still need
small adjustments, but they no longer deal with the wire format or
endianness.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              | 23 +++---
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 80 ++++++++++++++-----
 .../ethernet/freescale/enetc/ntmp_private.h   |  9 +++
 include/linux/fsl/ntmp.h                      | 23 +++---
 4 files changed, 92 insertions(+), 43 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index ce29b586f3c13..1ac6ec0087aa0 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -1251,16 +1251,17 @@ static void netc_switch_get_ip_revision(struct netc_switch *priv)
 	priv->revision = FIELD_GET(IPBRR0_IP_REV, val);
 }
 
-static void netc_init_ett_cfge(struct ett_cfge_data *cfge,
-			       bool untagged, u32 ect_eid)
+static void netc_init_ett_entry(struct ett_entry_data *entry, bool untagged,
+				u32 ett_eid, u32 ect_eid)
 {
 	u32 vuda_sqta = FMTEID_VUDA_SQTA;
 	u16 efm_cfg = 0;
 
+	entry->entry_id = ett_eid;
 	if (ect_eid != NTMP_NULL_ENTRY_ID) {
 		/* Increase egress frame counter */
 		efm_cfg |= FIELD_PREP(ETT_ECA, ETT_ECA_INC);
-		cfge->ec_eid = cpu_to_le32(ect_eid);
+		entry->ec_eid = ect_eid;
 	}
 
 	/* If egress rule is VLAN untagged */
@@ -1272,30 +1273,30 @@ static void netc_init_ett_cfge(struct ett_cfge_data *cfge,
 				      ETT_FRM_LEN_DEL_VLAN);
 	}
 
-	cfge->efm_eid = cpu_to_le32(vuda_sqta);
-	cfge->efm_cfg = cpu_to_le16(efm_cfg);
+	entry->efm_eid = vuda_sqta;
+	entry->efm_cfg = efm_cfg;
 }
 
 static int netc_add_ett_entry(struct netc_switch *priv, bool untagged,
 			      u32 ett_eid, u32 ect_eid)
 {
 	struct ntmp_user *ntmp = &priv->ntmp;
-	struct ett_cfge_data cfge = {};
+	struct ett_entry_data entry = {};
 
-	netc_init_ett_cfge(&cfge, untagged, ect_eid);
+	netc_init_ett_entry(&entry, untagged, ett_eid, ect_eid);
 
-	return ntmp_ett_add_entry(ntmp, ett_eid, &cfge);
+	return ntmp_ett_add_entry(ntmp, &entry);
 }
 
 static int netc_update_ett_entry(struct netc_switch *priv, bool untagged,
 				 u32 ett_eid, u32 ect_eid)
 {
 	struct ntmp_user *ntmp = &priv->ntmp;
-	struct ett_cfge_data cfge = {};
+	struct ett_entry_data entry = {};
 
-	netc_init_ett_cfge(&cfge, untagged, ect_eid);
+	netc_init_ett_entry(&entry, untagged, ett_eid, ect_eid);
 
-	return ntmp_ett_update_entry(ntmp, ett_eid, &cfge);
+	return ntmp_ett_update_entry(ntmp, &entry);
 }
 
 static int netc_add_ett_group_entries(struct netc_switch *priv,
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 6082c2c31c1e4..743d165cad0a1 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -580,6 +580,34 @@ static const struct ntmp_tbl_ops *ntmp_get_vft_ops(u8 version)
 	}
 }
 
+static void ntmp_ett_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct ett_entry_data *_entry = entry;
+	struct ett_req_ua *req = buf;
+	struct ett_cfge_data *cfge = &req->cfge;
+
+	cfge->efm_cfg = cpu_to_le16(_entry->efm_cfg);
+	cfge->efm_data_len = cpu_to_le16(_entry->efm_data_len);
+	cfge->efm_eid = cpu_to_le32(_entry->efm_eid);
+	cfge->ec_eid = cpu_to_le32(_entry->ec_eid);
+	cfge->esqa_tgt_eid = cpu_to_le32(_entry->esqa_tgt_eid);
+}
+
+static const struct ntmp_tbl_ops ett_ops_v0 = {
+	.req_ua_len = sizeof(struct ett_req_ua),
+	.pack = ntmp_ett_pack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_ett_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &ett_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -1405,33 +1433,39 @@ EXPORT_SYMBOL_GPL(ntmp_vft_delete_entry);
  * ntmp_ett_set_entry - add a new entry to the egress treatment table or
  * update the configuration element data of the specified entry
  * @user: target ntmp_user struct
- * @entry_id: entry ID
  * @cmd: command type, NTMP_CMD_ADD or NTMP_CMD_UPDATE
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id selects the entry and the
+ * configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_ett_set_entry(struct ntmp_user *user, u32 entry_id,
-			      int cmd, const struct ett_cfge_data *cfge)
+static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
+			      const struct ett_entry_data *entry)
 {
+	u8 version = user->tbl_ver[NTMP_ETT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
-	struct ett_req_ua *req;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	int err;
 
 	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
 		return -EINVAL;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_ett_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_ETT_ID], 0,
-			  NTMP_GEN_UA_CFGEU, entry_id);
-	req->cfge = *cfge;
+	ntmp_fill_crd_eid(buf, version, 0, NTMP_GEN_UA_CFGEU,
+			  entry->entry_id);
+	ops->pack(entry, buf, 0);
 
 	/* Request header */
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
@@ -1447,20 +1481,21 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, u32 entry_id,
 /**
  * ntmp_ett_add_entry - add a new entry to the egress treatment table
  * @user: target ntmp_user struct
- * @entry_id: entry ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id is the entry ID and the
+ * configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_ett_add_entry(struct ntmp_user *user, u32 entry_id,
-		       const struct ett_cfge_data *cfge)
+int ntmp_ett_add_entry(struct ntmp_user *user,
+		       const struct ett_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_ett_set_entry(user, entry_id, NTMP_CMD_ADD, cfge);
+	err = ntmp_ett_set_entry(user, NTMP_CMD_ADD, entry);
 	if (err)
 		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry_id, ERR_PTR(err));
+			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
+			ERR_PTR(err));
 
 	return err;
 }
@@ -1470,21 +1505,22 @@ EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
  * ntmp_ett_update_entry - update the configuration element data of the
  * specified entry
  * @user: target ntmp_user struct
- * @entry_id: entry ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id selects the entry and the
+ * configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_ett_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct ett_cfge_data *cfge)
+int ntmp_ett_update_entry(struct ntmp_user *user,
+			  const struct ett_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_ett_set_entry(user, entry_id, NTMP_CMD_UPDATE, cfge);
+	err = ntmp_ett_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry_id, ERR_PTR(err));
+			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
+			ERR_PTR(err));
 
 	return err;
 }
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index d75cde81f81cf..710ab88560c7d 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -333,6 +333,15 @@ struct vft_resp_query {
 	struct vft_cfge_data cfge;
 };
 
+/* Egress Treatment Table Configuration Element Data */
+struct ett_cfge_data {
+	__le16 efm_cfg;
+	__le16 efm_data_len;
+	__le32 efm_eid;
+	__le32 ec_eid;
+	__le32 esqa_tgt_eid;
+};
+
 /* Egress Treatment Table Request Data Buffer Format of Update and Add
  * actions
  */
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 202fd49ac8933..23a612ec0b969 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -222,8 +222,11 @@ struct vft_entry_data {
 	u32 et_eid;
 };
 
-struct ett_cfge_data {
-	__le16 efm_cfg;
+struct ett_entry_data {
+	u32 entry_id;
+
+	/* CFGE_DATA */
+	u16 efm_cfg;
 #define ETT_EFM_MODE		GENMASK(1, 0)
 #define ETT_ESQA		GENMASK(5, 4)
 #define ETT_ECA			GENMASK(8, 6)
@@ -232,11 +235,11 @@ struct ett_cfge_data {
 #define ETT_FRM_LEN_DEL_VLAN	0x7c
 #define ETT_FRM_LEN_DEL_RTAG	0x7a
 #define ETT_FRM_LEN_DEL_VLAN_RTAG	0x76
-	__le16 efm_data_len;
+	u16 efm_data_len;
 #define ETT_EFM_DATA_LEN	GENMASK(10, 0)
-	__le32 efm_eid;
-	__le32 ec_eid;
-	__le32 esqa_tgt_eid;
+	u32 efm_eid;
+	u32 ec_eid;
+	u32 esqa_tgt_eid;
 };
 
 struct bpt_bpse_data {
@@ -310,10 +313,10 @@ int ntmp_vft_add_entry(struct ntmp_user *user,
 int ntmp_vft_update_entry(struct ntmp_user *user,
 			  struct vft_entry_data *entry);
 int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid);
-int ntmp_ett_add_entry(struct ntmp_user *user, u32 entry_id,
-		       const struct ett_cfge_data *cfge);
-int ntmp_ett_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct ett_cfge_data *cfge);
+int ntmp_ett_add_entry(struct ntmp_user *user,
+		       const struct ett_entry_data *entry);
+int ntmp_ett_update_entry(struct ntmp_user *user,
+			  const struct ett_entry_data *entry);
 int ntmp_ett_delete_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
-- 
2.34.1


