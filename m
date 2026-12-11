Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFA2606A682
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ll8OiBdv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlzm22K6Hz2yVF;
	Fri, 11 Dec 2026 17:13:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969618;
	cv=pass; b=L8AFyCM8RrqvkEi/GTBiVI1CI0Nsvs/yJcMAXf3jUGnPB49zs5408ec3kukpYZZgegbnw72GTCX0T0Mqe4zhRTWNC38/oapuFrdvS3UdkgFfk9DJxMblh+D6uFcmAhugRhrsuENypwiZYZ5XLR9sQzbBNBq3taBzUaV3FDIQcKr406fSZZ9vG92Zmdm6aQO175kslF2+qoSmA80xBK/TQwB95vvyz3XD4pXVn6BjCgjl+dUKB5WMkiMN5b5clEAMBP9+qAZLpPipOWKgNg48q6aKdpFuZ25bEAc2KxwvsrXYvGExoJNuLo5vINEGvO6dGYxeY3xulXQfWdDHlG7gtQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969618; c=relaxed/relaxed;
	bh=obltR0vqlo5G5315xNeyGdvdN5i1WPmjiEW7KpVXkrQ=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=oUBPLVDXI2TnvjtyFwSB0AqI8UwzAvcoZigMK2E9zjq+wuF90et7FKzL7Hh85x2YJ9WuNl02x15Vo1yAWHeqTQtSh+ZvvbKAhdd1CARvlifPxMiDqXpTyBWSo/Q0Zh30UNlwVBsbcsDjaIvJRM7E40ajzVo5JJamvAF2/bj5c1OPPMTFgLGut+Rj97oSPsXZpw1ajPHtGieR//gRAO8Ls+2eG/mAN88kI33FOwDGFRK3jLlbZu7UwodrhxOmqCXkTeEZl4+k5EhRpvXRwbkMUpuIwORkWSQ9ErZnG8WhsC2u4LRdZ+s+D7/rHagJlJjETLAoZXURjplU0VULzYSAcA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ll8OiBdv; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ll8OiBdv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::1; helo=am0pr83cu005.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlzm112JJz2xfX
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:13:36 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WPE59GNAuJY617YmuUuBmHJXTws5jKiYUmpUCu487QZjjPCqZVoCSfzYwAiPtRaXzU1ew7C71RRlAp3x+pk1OZ+wp0pI5JXrwIAaJg37FKAR/0SWy8aORBedgnsVLqaYvT/8qv9GE/8Z8uxODjBMYxbEITEuM0IEHxuJ6d6ZYABZ8GmaG1a6bnXpmEU7PHevd8uDl/FMka7yIhig96sRKDU5tjBksP/7F8eZWHOTj8UjnkBwp7Z5xe+3Vxr9R0glOqkhmsYsdmHD6lDrbEZEQzKHY7+jaXVbCGRClZSKNL7RCxqSEGFQZDFfPEQzMbD1Ec4zl3PfBiUPTFu0Her6rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=obltR0vqlo5G5315xNeyGdvdN5i1WPmjiEW7KpVXkrQ=;
 b=KQifj+kZxl5n9fqXSqE9qKpO7QcGmMU9BqhV9tlT7qJq23H8rwXcrt0uSk7Ke/1o8sMelKayHsu7uFdYu2wNgKqhQwOkEMqBiHVVB5w4HXsHcqzURNxeIXmJ2tD0glEVmGeWWiE0dnfxy+FUa/jPlXZnyjTanb3iJnz42b6x8sNGALoryuIRBsYqpVQV6351zKhpmxyrc9VfjTlLTI6ol8sK7rQnJEXn8xMDn2s9OXsjhHVebMaBS+ozKqQNjUZ1GncGW6eXaBWENFI1Nz1aOP9flZH00A5a6D+qmMtv71hcfFNmD273FWDvqkz8++J4vwinxvWyMIuhY8TCY2QgKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=obltR0vqlo5G5315xNeyGdvdN5i1WPmjiEW7KpVXkrQ=;
 b=ll8OiBdvLTUawJsllyrpvL4wwgDzc905jQv5cnm4Wee2otmiB0nZZwvejf6v1TrJb/uaOUQvB7vSpPRRqOFyUrrziXYlchl4rpF3gfQHJxm2ZPGzDAt7z7EK2klJEZUWNVTl1bgmuQ8R7x1mJ3Rnl0u0IXggomix2OnJfV95dLy4JlzW7yCquGLHfMYbD3/oGo9c1HlY/1D3CAKjtGs39MIviMl4MnxOsGhnnS9qf/F+LGxrbmkV5qgqt53dPJipjp5Ojfkcx0bJxqxWColYfKxBsiN6iQCbSZYbCZHaAmw7+aUo1yAzGP3q81HHSnkTeA2Z3xLge91kI/odXyKkVA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by GVXPR04MB10780.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:13:19 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:13:19 +0000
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
Subject: [PATCH v3 net-next 02/14] net: enetc: decouple MAFT logical config from hardware wire format
Date: Fri, 11 Dec 2026 14:18:04 +0800
Message-Id: <20261211061817.597311-3-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR01CA0181.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::13) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|GVXPR04MB10780:EE_
X-MS-PublicTrafficType: Email
client-request-id: 163cc985-fc47-4abb-bb70-19ff7e97cc6d
request-id: 17c1b760-5ffd-476b-f240-08df574dd9c8
X-MS-Office365-Filtering-Correlation-Id: 17c1b760-5ffd-476b-f240-08df574dd9c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|19092799006|23010399003|366016|7416014|11063799006|6133799003|261009223027099003|10067099003|921020|22082099003|18002099003|261026130827099003|261022113327099003|261028144727099003|261021121427099003|261021123027099003|56012099006|261102123227099003|261021135927099003|261102130727099003|261026140227099003|261026135527099003|261022115727099003|261022105027099003|261026121527099003|261022075727099003|261021130227099003|261021133027099003;
X-Microsoft-Antispam-Message-Info:
	Qo+YOu8vVBZR6rB6Zyn4ogc85Vc6q3AXZ6iWpTbIrH2O6KOHCbq1H1Bp/rvWo+tP9T80TwZeiFvjLiHcGqchsu0ZF+/f9gBpkbanEWPDtSZNwso6GPIljkWGKJLyGW6rMV/7XQA6PsTzu0YlaORTII1D58qzlynEGVdbPjP0DtTUVe6ayqBYh8BCNa9+WdT8U/eMuJRrcGvF7H+r0UXtnQe8fGyyeHcU+9Jv1sAjz6KMe0pCnJGIbVGzlm8kKGXulkwGf0CUmkx0z5T24lPEv2a/JiR1ldpqjs6QcsObzGMy0v5+HCESgMbT+5+N8VCOy0iYE2UISB74YWpPy5GNxLYcT7befmTWdrX93qEPkuvamYnm3kjV4EQxUyP3PVFsGu+XsjTEC+vBix5ngnv8OhOkpA1M0YdGxIg4kGSjo0dWQK6QWfQpMLDTSfyNSM7zafW9Wze8r++vCRLgrl271kpq7oVKgZyHtWgKRil9LbenWPyLghquFp1G/ZQoX4qzQqMzO6EXe7AHo9Smu/Q/Ghs3IDz+q9aMAfszUeogj2m3b9mUU4dZpVLYypJzTBUvIw56Q5RzCIfOdcDSKp8bQxseCAofm7yosAm9dEJabHQ955OI7hFSF80rFmnMjQcbYvwKCkpLZ1qrpQGs34GUnZ2ArsRoiHyOXc81RAquJeRachExjBNvzq7OwPNbsIO8aOl8M99f1xg7wJllprK2Nw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(19092799006)(23010399003)(366016)(7416014)(11063799006)(6133799003)(261009223027099003)(10067099003)(921020)(22082099003)(18002099003)(261026130827099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021123027099003)(56012099006)(261102123227099003)(261021135927099003)(261102130727099003)(261026140227099003)(261026135527099003)(261022115727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021130227099003)(261021133027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yEHIOA2x/3UtJug4/K6Xauwm9CtWV3OcCXG55VQ4fGjfmBF9eLCGhgCO+tzp?=
 =?us-ascii?Q?xCNFa57jNAgo6qN7t/eloAjPxYapyKlwmnhlYETW69UqG/cnMQkUZuvAoidv?=
 =?us-ascii?Q?gBzmv6ZBogNWAM6R5OHhHMVK89sIWtet5gSNT6GLX8/rH2V4641wfv0fwIYg?=
 =?us-ascii?Q?E1ise0kRsvmQToy0PWU+R9qLJNdgTz9l5i85W3tTgWea/ygNctE2DueshdU4?=
 =?us-ascii?Q?g+Bh30Z8UjWijrjSokVZcoQ7V9I2KIUpOm6owm9rd5eikhdQHDqEe40FRJUg?=
 =?us-ascii?Q?25TUrooqnGtuSOTP1O2P+bz8PrvWrY+15c17f70aOtOBo8HU9vwVKSbUANUg?=
 =?us-ascii?Q?ugWq9iJBuPpQgTY9n77XEClEDyhBVBiNxQ1NQi+ZzrsZYXbSCVPNAO4VBM4H?=
 =?us-ascii?Q?/oT0gkJxGn+iW7U2r+mV9/U6jnyNxwf58Awvp2UQWLDMW1utt9/S9tc2yiti?=
 =?us-ascii?Q?UTgCWJXXRBAfKJmlSgBLu/ZFrZE6+ePU9bIVk/+obt5MudjCF0gVA/+I4PgA?=
 =?us-ascii?Q?WoUL+mHcg0KSvvEOD2NLPLUf/8siMx0FfbYDdjNEBhit7KlHm66XqPIccKFS?=
 =?us-ascii?Q?QSjGb6MY8ou+UpKztEojX+gUpwpOY76GkUcMXGa1WmMi/bh7vpeKrJtOPPnI?=
 =?us-ascii?Q?ZcNFyRT3kgbxjhgWuBo4jLcbLZ+oi52IjnDIzm1I3r+1MJ70/r5ZYvnIn1QW?=
 =?us-ascii?Q?aPe/DA8o95/lItbC0msRjNg7m9GZDA81KiDEsPTGoYpjdR63FATkgU9Xfe+7?=
 =?us-ascii?Q?+iJTTrBuscalBzXdhwEx++NDMlVz0Dq7+a8AqIzatYpRXm59QWqFZAN1u7Xw?=
 =?us-ascii?Q?0R0FAOEL74/9XJY50Nc/hAVZzk5qCJGAkgSXv0APULVGiWuSn/E0MBrKZ4pM?=
 =?us-ascii?Q?KwmneN+CSyQS7rwJ+CkHhrPobNMT4uPUWZDSKAog0MqUsho/mGBo4gBTO8aO?=
 =?us-ascii?Q?oveV7NNp5waV2JzX4/zSYDGd9pcqXw5lgbQsJj0urHYrpg0NOcSVx6/beHJb?=
 =?us-ascii?Q?dOfaoHZeE5fV0PH510bka9itCszmerBXrGtLxJxPROcmDIu1qrJG6jmwGvg6?=
 =?us-ascii?Q?3eN3YCrcW28+tbzfL8UFBjpVxYz1kDiHVS3nEYmXieTlsIsoB4VeUqnfj8yZ?=
 =?us-ascii?Q?JjlmzHYNVtrrPC9TNXfekF7VdyPqG9zRQ+9Qr3JJAG8qP2AhH+gPchBPM+1l?=
 =?us-ascii?Q?8kIcpiqRwsJ+bxf6b2RhinjgZkjYVB2iaYelL4csnISIO5hmKf7+h0t9i48l?=
 =?us-ascii?Q?7nmCf92GhY5IApA+S9nx5SIrjIYrz9S4erp3wjZiwMJlPR2MLpMaR0HS+vYZ?=
 =?us-ascii?Q?JfHzmIkAMS4QpU6xilF0pjFWr5awbzfZBykr71IAMq41d1IM823i+yeK7Q3p?=
 =?us-ascii?Q?6ubYz4PdyTy10zTqK80wwwIP1Nm7FzpG24YfQ8IAt1BwrkoUxSEZykzQM2Jh?=
 =?us-ascii?Q?oavWQuLJBaqorW80ZRpqdypPsYDotzCyjeVFrf6BLX7gqARLyXV9VQOvWzbu?=
 =?us-ascii?Q?lJd+Ik0w7PIdIsbEg8kiJmxsA73jehcP54uadK+hmxffuQ96CRQf7hVpFF6K?=
 =?us-ascii?Q?qmEJHjxdMHMhuYwFZsMAiratNm8sb4gMXMiwxGc2h1YCbWKiK+jw1lLlxESW?=
 =?us-ascii?Q?/MsSKd+QYgMD++w6ZTgIk9tpAFY2elVaPqhNsKLl198qWBob6MnjVbqpNQFR?=
 =?us-ascii?Q?kurZRb7tkXkCRjNaaQBD7pYZmIwNoj//KXrt9fmhTA72Nh+16eoCmLuComQ0?=
 =?us-ascii?Q?0h3l3lwg48f/EambV8DFfVoxiwvHQvIBENtTjbiRgaXfOJl75ug1?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17c1b760-5ffd-476b-f240-08df574dd9c8
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:13:18.9733
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Lml936mDJUmJ/zT2nY3OBXpuNGXznJmTTNpqjjvaf5VvzK+K8KX51COYaC1b+sLGdG9fg6xzDg0PxDNLNrxQyJ9CUruW/XJDiAxxfcaaRGtnPaHqut4j68oUlghLOf3X
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10780
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement MAFT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
maft_entry_data embeds the version 0 hardware KEYE/CFGE structures
directly, so callers must know the wire format and open-code endianness
conversions. This interface is hard to extend: once a new version
changes the buffer layout or size, updating the callers becomes
cumbersome.

Turn struct maft_entry_data into a version-agnostic config using native
CPU types, and move the wire structures into ntmp_private.h to keep them
internal to the NTMP layer. Add a generic struct ntmp_tbl_ops holding
the buffer sizes and pack()/unpack() callbacks, and select the MAFT
version instance via ntmp_get_maft_ops(). ntmp_maft_add_entry() and
ntmp_maft_query_entry() now marshal through the ops, so callers work
with the logical config and no longer touch the hardware format.

A future version can then be added within the NTMP layer by providing
its wire structure, pack/unpack helpers and ops instance. Callers may
still need small adjustments, but they no longer deal with the wire
format or endianness.

It's worth noting that some inline functions were removed from ntmp.h
because these functions are only used in the nxp-enetc4 driver, which
selects NXP_NTMP and FSL_ENETC_CORE, so ultimately NXP_NETC_LIB will
also be selected. Therefore, these inline functions have no purpose.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 .../ethernet/freescale/enetc/enetc4_debugfs.c | 10 +-
 .../net/ethernet/freescale/enetc/enetc4_pf.c  | 17 ++--
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 92 +++++++++++++------
 .../ethernet/freescale/enetc/ntmp_private.h   | 42 +++++++++
 include/linux/fsl/ntmp.h                      | 44 +++------
 5 files changed, 133 insertions(+), 72 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/enetc4_debugfs.c b/drivers/net/ethernet/freescale/enetc/enetc4_debugfs.c
index c73722e2285f5..dd8689ad1696d 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc4_debugfs.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc4_debugfs.c
@@ -55,7 +55,7 @@ static int enetc_mac_filter_show(struct seq_file *s, void *data)
 	struct enetc_pf *pf = enetc_si_priv(s->private);
 	struct enetc_hw *hw = &pf->si->hw;
 	int num_si = pf->total_vfs + 1;
-	struct maft_entry_data maft;
+	struct maft_entry_data entry;
 	struct ntmp_user *user;
 	u32 val, entry_id;
 	int err = 0;
@@ -86,14 +86,14 @@ static int enetc_mac_filter_show(struct seq_file *s, void *data)
 	seq_puts(s, "MAC address filter table\n");
 	for_each_set_bit(entry_id, user->maft_eid_bitmap,
 			 user->maft_num_entries) {
-		memset(&maft, 0, sizeof(maft));
-		err = ntmp_maft_query_entry(user, entry_id, &maft);
+		memset(&entry, 0, sizeof(entry));
+		entry.entry_id = entry_id;
+		err = ntmp_maft_query_entry(user, &entry);
 		if (err)
 			goto unlock_rtnl;
 
 		seq_printf(s, "Entry %d, MAC: %pM, SI bitmap: 0x%04x\n",
-			   entry_id, maft.keye.mac_addr,
-			   le16_to_cpu(maft.cfge.si_bitmap));
+			   entry_id, entry.mac_addr, entry.si_bitmap);
 	}
 
 unlock_rtnl:
diff --git a/drivers/net/ethernet/freescale/enetc/enetc4_pf.c b/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
index 3074b8aac556f..756ead4719ae3 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
@@ -96,11 +96,9 @@ static int enetc4_pf_add_maft_entries(struct enetc_pf *pf,
 {
 	struct ntmp_user *user = &pf->si->ntmp_user;
 	int mac_cnt = netdev_hw_addr_list_count(uc);
-	struct maft_entry_data maft = {};
+	struct maft_entry_data entry = {};
 	struct netdev_hw_addr *ha;
 	u32 available_entries;
-	u16 si_bit = BIT(0);
-	u32 entry_id;
 	int err;
 
 	available_entries = user->maft_num_entries -
@@ -110,14 +108,15 @@ static int enetc4_pf_add_maft_entries(struct enetc_pf *pf,
 	if (mac_cnt > available_entries)
 		return -ENOSPC;
 
-	maft.cfge.si_bitmap = cpu_to_le16(si_bit);
+	entry.si_bitmap = BIT(0);
 	netdev_hw_addr_list_for_each(ha, uc) {
-		entry_id = ntmp_lookup_free_eid(user->maft_eid_bitmap,
-						user->maft_num_entries);
-		ether_addr_copy(maft.keye.mac_addr, ha->addr);
-		err = ntmp_maft_add_entry(user, entry_id, &maft);
+		entry.entry_id = ntmp_lookup_free_eid(user->maft_eid_bitmap,
+						      user->maft_num_entries);
+		ether_addr_copy(entry.mac_addr, ha->addr);
+		err = ntmp_maft_add_entry(user, &entry);
 		if (unlikely(err)) {
-			ntmp_clear_eid_bitmap(user->maft_eid_bitmap, entry_id);
+			ntmp_clear_eid_bitmap(user->maft_eid_bitmap,
+					      entry.entry_id);
 			goto clear_maft_entries;
 		}
 	}
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 1fb7aa7a6e62e..21174bf2320a6 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -312,6 +312,41 @@ static const char *ntmp_table_name(int tbl_id)
 	}
 }
 
+static void ntmp_maft_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct maft_entry_data *e = entry;
+	struct maft_req_add *req = buf;
+
+	memcpy(req->keye.mac_addr, e->mac_addr, ETH_ALEN);
+	req->cfge.si_bitmap = cpu_to_le16(e->si_bitmap);
+}
+
+static void ntmp_maft_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const struct maft_resp_query *resp = buf;
+	struct maft_entry_data *e = entry;
+
+	memcpy(e->mac_addr, resp->keye.mac_addr, ETH_ALEN);
+	e->si_bitmap = le16_to_cpu(resp->cfge.si_bitmap);
+}
+
+static const struct ntmp_tbl_ops maft_ops_v0 = {
+	.req_ua_len = sizeof(struct maft_req_add),
+	.resp_query_len = sizeof(struct maft_resp_query),
+	.pack = ntmp_maft_pack_v0,
+	.unpack = ntmp_maft_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_maft_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &maft_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -386,26 +421,28 @@ static int ntmp_query_entry_by_id(struct netc_cbdr *cbdr, int tbl_id,
 	return 0;
 }
 
-int ntmp_maft_add_entry(struct ntmp_user *user, u32 entry_id,
-			struct maft_entry_data *maft)
+int ntmp_maft_add_entry(struct ntmp_user *user, struct maft_entry_data *entry)
 {
-	struct netc_swcbd swcbd = {
-		.size = sizeof(struct maft_req_add),
-	};
-	struct maft_req_add *req;
+	u8 version = user->tbl_ver[NTMP_MAFT_ID];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	int err;
 
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_maft_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Set mac address filter table request data buffer */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_MAFT_ID], 0, 0,
-			  entry_id);
-	req->keye = maft->keye;
-	req->cfge = maft->cfge;
+	ntmp_fill_crd_eid(buf, version, 0, 0, entry->entry_id);
+	ops->pack(entry, buf, 0);
 
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
 			      NTMP_MAFT_ID, NTMP_CMD_ADD, NTMP_AM_ENTRY_ID);
@@ -413,39 +450,42 @@ int ntmp_maft_add_entry(struct ntmp_user *user, u32 entry_id,
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
 	if (err)
-		dev_err(user->dev, "Failed to add MAFT entry 0x%x, err: %pe\n",
-			entry_id, ERR_PTR(err));
+		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
+			ntmp_table_name(NTMP_MAFT_ID), entry->entry_id,
+			ERR_PTR(err));
 	ntmp_unlock_cbdr(cbdr);
 
 	return err;
 }
 EXPORT_SYMBOL_GPL(ntmp_maft_add_entry);
 
-int ntmp_maft_query_entry(struct ntmp_user *user, u32 entry_id,
-			  struct maft_entry_data *maft)
+int ntmp_maft_query_entry(struct ntmp_user *user,
+			  struct maft_entry_data *entry)
 {
-	struct netc_swcbd swcbd = {
-		.size = sizeof(struct maft_resp_query),
-	};
-	struct maft_resp_query *resp;
-	struct ntmp_req_by_eid *req;
+	u8 version = user->tbl_ver[NTMP_MAFT_ID];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
+	void *buf;
 	int err;
 
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_maft_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->resp_query_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
-	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_MAFT_ID], 0, 0, entry_id);
+	ntmp_fill_crd_eid(buf, version, 0, 0, entry->entry_id);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = ntmp_query_entry_by_id(cbdr, NTMP_MAFT_ID, req, &swcbd, true);
+	err = ntmp_query_entry_by_id(cbdr, NTMP_MAFT_ID, buf, &swcbd, true);
 	if (err)
 		goto unlock_cbdr;
 
-	resp = (struct maft_resp_query *)req;
-	maft->keye = resp->keye;
-	maft->cfge = resp->cfge;
+	ops->unpack(buf, entry, false);
 
 unlock_cbdr:
 	ntmp_unlock_cbdr(cbdr);
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index 531ea7ddd1452..4d372dcc6ca31 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -79,6 +79,48 @@ struct ntmp_req_by_eid {
 	__le32 entry_id;
 };
 
+/**
+ * struct ntmp_tbl_ops - Generic per-table buffer pack/unpack operations
+ * @req_ua_len: The request data buffer length of add or update operation
+ * @resp_query_len: The response data buffer length of query operation
+ * @pack: Pack a logical *_entry_data into the hardware request data buffer.
+ *     Used by the add or update operation. access_method selects how the
+ *     entry is accessed. Besides entry_id, some tables also support other
+ *     access methods such as Exact key or Ternary key, and the format of
+ *     the ACCESS_KEY field in the request data differs per method. It has
+ *     no effect for tables that only support entry_id access.
+ * @unpack: Unpack the hardware response data buffer into a logical
+ *     *_entry_data. Used by the query operation. Note that some tables have
+ *     entry IDs assigned by the hardware, the "Add followed by a Query"
+ *     command is usually used to get the hardware-generated entry ID. So
+ *     only_eid means only unpacking the entry_id responded by the hardware.
+ *     It has no effect for tables whose entry IDs are assigned by software.
+ *
+ * This is a generic structure that most NTMP tables can reuse. The buffer
+ * layout of a table may differ between hardware versions, so each table
+ * provides one instance of these operations per supported version. @pack
+ * and @unpack take void pointers because the generic NTMP helpers are
+ * table-agnostic; type safety is enforced by each table's own wrappers,
+ * which cast to the concrete *_entry_data and *_req_add / *_req_ua /
+ * *_resp_query types.
+ */
+struct ntmp_tbl_ops {
+	u32 req_ua_len;
+	u32 resp_query_len;
+	void (*pack)(const void *entry, void *buf, int access_method);
+	void (*unpack)(const void *buf, void *entry, bool only_eid);
+};
+
+struct maft_keye_data {
+	u8 mac_addr[ETH_ALEN];
+	__le16 resv;
+};
+
+struct maft_cfge_data {
+	__le16 si_bitmap;
+	__le16 resv;
+};
+
 /* MAC Address Filter Table Request Data Buffer Format of Add action */
 struct maft_req_add {
 	struct ntmp_req_by_eid rbe;
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index d21218ad33395..558577c052e77 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -10,15 +10,8 @@
 #define NTMP_NULL_ENTRY_ID		0xffffffffU
 #define IPFT_MAX_PLD_LEN		24
 
-struct maft_keye_data {
-	u8 mac_addr[ETH_ALEN];
-	__le16 resv;
-};
-
-struct maft_cfge_data {
-	__le16 si_bitmap;
-	__le16 resv;
-};
+/* NTMP table version */
+#define NTMP_TBL_V(x)			(x)
 
 struct netc_cbdr_regs {
 	void __iomem *pir;
@@ -85,8 +78,13 @@ struct ntmp_user {
 };
 
 struct maft_entry_data {
-	struct maft_keye_data keye;
-	struct maft_cfge_data cfge;
+	u32 entry_id;
+
+	/* KEYE_DATA */
+	u8 mac_addr[ETH_ALEN];
+
+	/* CFGE_DATA */
+	u16 si_bitmap;
 };
 
 struct ipft_pld_byte {
@@ -290,10 +288,9 @@ u32 ntmp_lookup_free_eid(unsigned long *bitmap, u32 size);
 void ntmp_clear_eid_bitmap(unsigned long *bitmap, u32 entry_id);
 
 /* NTMP APIs */
-int ntmp_maft_add_entry(struct ntmp_user *user, u32 entry_id,
-			struct maft_entry_data *maft);
-int ntmp_maft_query_entry(struct ntmp_user *user, u32 entry_id,
-			  struct maft_entry_data *maft);
+int ntmp_maft_add_entry(struct ntmp_user *user, struct maft_entry_data *entry);
+int ntmp_maft_query_entry(struct ntmp_user *user,
+			  struct maft_entry_data *entry);
 int ntmp_maft_delete_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_rsst_update_entry(struct ntmp_user *user, const u32 *table,
 			   int count);
@@ -338,23 +335,6 @@ static inline void ntmp_free_cbdr(struct netc_cbdr *cbdr)
 {
 }
 
-static inline int ntmp_maft_add_entry(struct ntmp_user *user, u32 entry_id,
-				      struct maft_entry_data *maft)
-{
-	return 0;
-}
-
-static inline int ntmp_maft_query_entry(struct ntmp_user *user, u32 entry_id,
-					struct maft_entry_data *maft)
-{
-	return 0;
-}
-
-static inline int ntmp_maft_delete_entry(struct ntmp_user *user, u32 entry_id)
-{
-	return 0;
-}
-
 static inline int ntmp_rsst_update_entry(struct ntmp_user *user,
 					 const u32 *table, int count)
 {
-- 
2.34.1


