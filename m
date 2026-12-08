Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766F1606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=dO227l7Y
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkVfZ2Ck6z2yll;
	Wed, 09 Dec 2026 07:18:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796761126;
	cv=pass; b=CZK3rPw63mow6vBqmLkoQ7NHeQzloQEI2fVDt66Z6isBjjDTc+dtuH77Ky1rOvz0Qn6YlHwtSFpV4Vrrlw5mYsHyjuYcwtKEYi4bA0f2yqbd2eFwM5CNjrJpcJfFr6BROclIyU3E5a5xySBrbRBQHfrEcZzwu6m3nHKzxDLA3FX+9FYO/hdHDGZxoC+yKR6HWrE8H8jetvG920/ExxvIWXxIpdHC+kIRfBq5HiyIs/SPp4SdIzCU5MWT4yOdRQbSPauQrbopuHvYIM95Q2+OSYe+9udMRtJRHTPgSDWSfCF/R/jo9RNAy7pTDWxIdozqPO2USCcXII6xhiILigHRmg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796761126; c=relaxed/relaxed;
	bh=lxP49hBDUdHtBfhGKHTLI3KPf4VtKN2rZxkHMkdesPo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=gicSuAzvX7zX/8+o/noOl8lYK2Y0IkOHCBOivKpcZIv6Md5mCslcPQR1PcBPi4pKn7o/GgG86R067GGJiIgFNHL8pUqSzSrekWHwUIuFe97gNAu6GZBFyatk6XZUgeKCx+BDJ+MclF7TvPPwmkRhBk1HGhnYdoiZ3yK4lM20zs7ezn9OQYviC9YT24uaNdYeS0+UtzKZfrp7/fMr16CiErYVFXhMK+wYNai0poqaCjDxm+4nAXmrd9VN8jxPEa5zVXiWkNUP/SkV10aUbLCy4CX3YRM+fIX17jIEsv2sksfz1sTbMnJwXanTHW9Sl3yd95PPVlmLglK2TdAf+N7l7w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=dO227l7Y; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=vladimir.oltean@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=dO227l7Y;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=vladimir.oltean@nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkVfW2dWzz2yhv
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 07:18:43 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uu2dYQ+Sdw8n75ZSz0zybIe431z0rQ/CGY4LDwfNNUL9Mlk4aztjit95z+ckJYO4NM+ze20NsdiVcqp9qeeRL5pKnXX67pj0Q7uNtk1lYuwyZGR7ElCdahbm/DdX/0GUWVqPjK4tIMqG774a08R8sOnt4AY/9i7KzxnA19eeevS7QE0wctHJ92Ufcbp/6Wz1xOjrNp9jMU1qKSdl9GIp9qvGpI8lEKqagxniAQaHk7CTqiKFT23YHWjSWxxxxSyogXGfVGZJXLqiNH2Y8lLaXMd7iYvufmTn1/Fa5k3/Sw/Le+H4Nh2e4uMBxT5BMY4uB/V1wFhM/T5BI6777mpJbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lxP49hBDUdHtBfhGKHTLI3KPf4VtKN2rZxkHMkdesPo=;
 b=DqFMtdeBUzlLpbfPQzMlUAsM89ulVZXL4ZuUnDmcVRzP5B6T0xgPL9IHt5zdVNl2hjHAHLRWHVgrr4Tlddmt4yyRZtH9AJjkgkOgmDfIYCG1MnUEJ+UgyT3oNZAEcuHOAT3W3vJSVefckh1kKoSgFYKDD97C8ihYoz8TphGLWS5hD6bKyFen1gvoJRKEUzu+6Pj8Lhd9j+UFKOV8DbnJ1faLWPBcnVWuJQ9a9o8KFCPPjjgoUGrWUfBlsTPMAOB7YwsOKybzJar88EN9v1TF5/o/oJpvCcOXhMrt7skJi7a2tVFMcyHurpsa3VUTKF1TZ6fmcfgHZHXB17VuqDl/Iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lxP49hBDUdHtBfhGKHTLI3KPf4VtKN2rZxkHMkdesPo=;
 b=dO227l7YbGKo8nhWamRqDhnjQjA6UrosPRJjmNd0hEJN0eto4n+S83qng4dyaEwIiEtbX4LUtN7Dy4yc6wOs0p0RXdSqZIDIM6QrErlPLu7A+zpVoef4M+D8ZQ0GDXM6Xi9GZQhmTQWm8PSysM2QMKMAixHrOv5kj+2ozhpgWCu0wHvryVBNZzwD5fq+O+7ewtIZUBYzuOIu8E8d+8qePOK401Q4GBplpjcS0dc+9IC9TIk8gbeYNlhtqfkLdw7Cl/oFJYoldFZH66wC3iSzTfmmW30zm/jUzskIgL53CRPS76wNgj9yB+i7/ydGXtfPS7qMiz2o7AWGeIf9ZBI4fg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by VI1PR04MB9955.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 20:18:26 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 20:18:26 +0000
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Scott Wood <oss@buserror.net>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Anthony Pighin <anthony.pighin@nokia.com>,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] soc: fsl: qbman: flush qm_set_memory() on Arm64 as well
Date: Tue,  8 Dec 2026 22:18:03 +0200
Message-ID: <20261208201803.645869-3-vladimir.oltean@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208201803.645869-1-vladimir.oltean@nxp.com>
References: <20261208201803.645869-1-vladimir.oltean@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM0P309CA0010.EURP309.PROD.OUTLOOK.COM
 (2603:10a6:20b:28f::17) To AM0PR04MB6900.eurprd04.prod.outlook.com
 (2603:10a6:208:17d::10)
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
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|VI1PR04MB9955:EE_
X-MS-PublicTrafficType: Email
client-request-id: a17b46d8-dc62-4f7f-91aa-2822189e8d42
request-id: c209f0dc-00ff-4abc-79a1-08df55686a55
X-MS-Office365-Filtering-Correlation-Id: c209f0dc-00ff-4abc-79a1-08df55686a55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|19092799006|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	vVRT8cq74h6YwVPtdIwEenmpS74lT/VqMYBMOxX0g8W/MkYvJX/Ex2/cenkBPJa46Y9GCsh9Bsq78JiE9bkyh6t3xUbrIRXEf1qNYJyizcZF1U8aV2jld6ZRH5iNNmC4ehh+qglcmcpvZntr8dfxCMvEb4HzW6GoWAXSGaoP0L15bRlZ0PUcota6O7X8+WfvJgmvzh/N6oQub5gMK6Ad1Bv4McLH2XSBKJHfdHA4jd8Vad+efpNYK79U29Rgd4PkZrA6vWo68qaCHgFGhMRWx6Z3WEAYBDseClyAGGLZoFTuyaSg8umn3Ox0vn2p81KLrQ/filu9mdYnMPeGGW8XEzc3+ZFpBOfW7J0Hk5vO4HyvN/yQLAmvsjKLLdVNWDXA3BoLU74gFDPAokRB3/7N6kmW6IK6TsFP9kmQcZYfuMKyitriBUG0hjq0TJYYM4vxWc4e/lTfkjNuuHaFrdTKiChjgZv391OqodjvbPtgRpUKS00rmYLu5g4D4tyvy8QF+r1pDUa0pMCLUZq46Q/7Q7zRriwSwcI600YXb/5j+HM37aMCo3R83961munRqa/R8eExVN0P/Fhm7eJGIGQVqDftG3v3BjysV9KJXx78n+1GJUbUa7iD4vZ018KLXIbwgHI6u2oMR6gZJUOubN0KPe9ns3OnesJZxu3+xibdlsE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Zj/B3LOo4mWbrEypCBAA0nHnAX3LgJLB6XpA2KQV5soX9ZeId6LRGiTRLZQt?=
 =?us-ascii?Q?95g+YHWyWJ1dY70vtl4L+v1uC2cUtLLc1o9H4YOzBQkA6I4aF1m/aq5a2U03?=
 =?us-ascii?Q?vUNqIA4ufnXvrMG4hCUR1xTJ4jyiUF1ae1O6O3FfweerTMg7N3AD59daZMBB?=
 =?us-ascii?Q?Cp7F88D6WY0wcxyhet+mrjLcktP7JEBJ+75bU2+MmS2x7mFwFUcgcSnOLve2?=
 =?us-ascii?Q?493YNCVYc7FuSoNzyxbMyDRjMtflkQjOXFKwBT4FnWJ7cUlFiOUpClWQ8gjP?=
 =?us-ascii?Q?Taa3SMlzBrk59SIF9VhfMQ2+yUTlY3Vg+zKnrO5/+yw7YakJgd1/+Iz1UlT/?=
 =?us-ascii?Q?nUmTOfUzbIXmNzuObyMqwq8ei/hSVJhHyYDdA/nrjU+aQbsgWqb6TykjOdR/?=
 =?us-ascii?Q?Bx/yDlaQtvKKCDJz1+wCgxmgpSeyTE32SQN7aIRVzqlBSS49W9NCBXbVmHtn?=
 =?us-ascii?Q?oztD3fy5KjRBr89i630b5hLYEDZVjomWAzlS3zeAnoPfO8CIX8I/kTrUOZpN?=
 =?us-ascii?Q?tfZQ/GkZqqiF3B5yq2FdUZOtP2DR4mk0EfO+CPUXd6DMxQHa5i2c60S+nr/Y?=
 =?us-ascii?Q?QeIhKp0R42TE4kiZfDGop8EsRDbXjR6KrFRiktq9sAGik+db7dKq4THQhodr?=
 =?us-ascii?Q?AKtoEIe0CgdR0IVjo03XbvIYvWgzjNRy0y1t0D6k5EDovvS3Ymv1QxOt1OZX?=
 =?us-ascii?Q?I8uIyCAT8383oXHEOTc0Gc4uZC466iiVa29nmvOvbQt1baw5ayzMS0ypWo+a?=
 =?us-ascii?Q?+7lDYsIz8JwN+yW8zuA1gOoEjnFFX5tuQOkHdx6U+Hgi6vJzM9+BinVziyNr?=
 =?us-ascii?Q?OPzODym9nch9pDgTCs1frMum0JnVtvJyjb7vmwBVWV6C67fX8QWKbwP712r3?=
 =?us-ascii?Q?aPWGqaz7U6eQ8LAOwsTX/iGvsV2PvKAPBzhLE33g43QGh0JVYhyRKe5thUpx?=
 =?us-ascii?Q?WRzvB5w1FopBdsrRAkUNIy+7YDPynml6m886DxfuoYpnxn7dw+rqNEIwYAV8?=
 =?us-ascii?Q?6g99dWwFJ0yNQEMnQVs6DretMpWZ+GhK+FcAsZYSm1p8OJXVdM34mj9mb/uY?=
 =?us-ascii?Q?+aAdJJOAJDh3V/uxCAZJTP2SqPEpCJfJf5J0MJacaijxPMWPdxUhoR9ipgU7?=
 =?us-ascii?Q?ECefH6lHRd0aADkX2xljuxfRPpXIiPtN028491OuuH3y096SOS5e0ivWfRxv?=
 =?us-ascii?Q?rTabyo+nwo1CJN8zM6xGyD6K+Ga1+GloxSkfolNuMOJahq+dtjxI0g6/pxPd?=
 =?us-ascii?Q?AiU4fM2CplZtfJw3hAbfWpeR1yfNqn0sgXUK0T63Tz/c+Cbkc2HosCe7yGey?=
 =?us-ascii?Q?SxJCtYBcFAiiUn03RbhVDCwGu8NXdJbvpTaGMUSyWkKQJgchG3vzEF3a0krz?=
 =?us-ascii?Q?dsaotz1AJTGlEzxrNUGpLUI8xvG+GFxf5jCpsmx5O/LmFY7Y5EPLhekuMP2c?=
 =?us-ascii?Q?PC/JdYH3gVBKiSNpJpnr2S7Km6kmDCq34CVwX8SILXka4WryuJRqi1DtBXuR?=
 =?us-ascii?Q?4ZNjPxkAoI7bG+jv2CQT6OBMftF4L4UHeE7K1HXJg/AYcRra8YLd8A8m3fqv?=
 =?us-ascii?Q?9IZTMHjgC6VemEVUxQJRWB/7dxksS4ASlUvafNmPQ2+z7yuhGRmglhLOIALQ?=
 =?us-ascii?Q?xTniHR/zWLrlnGylEPhm2PH/FlRB0WuWekqpFs9hV5tDj3VFZIcU1qW1aP1t?=
 =?us-ascii?Q?1/wT/rDzVzUl5cAUd849ja70WDCxmUY7aUvMwYq/pIycJCtY86Sq4Jk6ilGu?=
 =?us-ascii?Q?S2LXquh/rj4ZiJT1iLUjx+YBoerH9S+fTAmzsC69/5TO/NN39LRgZ47Dg8MO?=
X-MS-Exchange-AntiSpam-MessageData-1: BE6dyBzBwelPaQ==
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c209f0dc-00ff-4abc-79a1-08df55686a55
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:18:25.9800
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hpcfQU57Oo8sLGOZzZPekrq/Od1sw6MzCNni/JH/YXRo/dEThVF9Y+puVcVSBZFF6wxE5ydE6uuSVRDqT1WPlA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB9955
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The QMan FQD and PFDR are regions of DRAM reserved-memory that the driver
hands out to the hardware at probe time, in qman_init_ccsr().

FQD needs to be zero-initialized, which the driver achieves with a
memset(), because, as the DPAARM explains:

| The correct operation of [ the Initialize Frame Queues ] command
| relies on software clearing the FQD memory area before first use, such
| that QMan will find all FQD to be in the Out Of Service state (State
| field = 0 in the FQD) the first time an Initialize FQ command is
| executed on each FQ.

The PFDR region does not need to be zero-initialized, but the driver
does it anyway - qm_set_memory() is designed as common code.

Because qm_set_memory() creates a mapping with MEMREMAP_WB, this is
cacheable, so the cache needs to be flushed before handing out the
memory to QMan.

This code exists for PowerPC, but the original code assumed that the
cache flush is somehow part of memunmap()'s contract. It isn't, and on
Arm64 (LS1043A, LS1046A) it is simply missing.

There are two kinds of consequences if the data produced by the two
memset() calls gets cast out of the data cache with a delay.

First, the FQD memset() can be cast out after qman_init_fq(). Say the
memory already contained zeroes (so qman_init_fq() succeeds) and QMan
manages to move the FQ state from Out Of Service to Parked. But then the
cache lines covering the FQD get cast out, and this overwrites all FQD
fields again with zeroes (STATE becomes Out Of Service again,
unbeknownst to software; as well as all FQ attributes). The list of
possible symptoms is so long that it's difficult to even enumerate.

Second, the PFDR memset() may end up being cast out after the
qm_init_pfdr() call (or even indefinitely later). Here, QMan builds the
free pool, i.e. it chains all PFDR entries in a linked list. When the
cache gets flushed, that linked list gets corrupted, and it will contain
an invalid next PFDR element of 0. That will silently hang all QMan
enqueues and dequeues whenever it will reach that PFDR entry, with no
other way to see it except dumping PFDR_FP_TAIL and PFDR_FP_HEAD.

The memset() was not always there, it was added during kexec
preparation, in an unrelated change. Originally, the code was using
dma_alloc_coherent() to get zero-initialized memory.

The minimal fix is to add a cache flush operation on Arm64 as well.
Removing the unnecessary memset() for PFDR wouldn't fix the FQD;
whereas changing the mapping to bypass the cache would unnecessarily
alter PowerPC behaviour as well.

Although the dpaa_flush() helper exists, it is intended for interacting
with the QMan and BMan cache-enabled region of the software portals, and
I will not use it. Because QBMAN_MEMREMAP_ATTR has different values for
PowerPC and Arm64 (cache-enabled area is mapped as cacheable on PowerPC
and non-cacheable on Arm64), the cache maintenance operations dpaa_flush()
and dpaa_invalidate() are not implemented on Arm64. Using dpaa_flush()
would mean implementing that operation, and it will have a functional
impact for the software portal interaction too.

The simplest primitive that flushes dirty cache lines on Arm64 is
'dc cvac', or dcache_clean_poc(). The instruction behind the PowerPC
primitive flush_dcache_range(), 'dcbf', does also invalidate the line
from cache, but strictly speaking, invalidating is unnecessary.

The issue was found through static code analysis, although the
underlying problem is grave and hard-to-debug enough to warrant treating
it as a 'stable' candidate, plus the risk of regressions is low.

Fixes: 97777078d695 ("soc/fsl/qbman: Rework QBMan private memory setup")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
---
 drivers/soc/fsl/qbman/qman_ccsr.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/soc/fsl/qbman/qman_ccsr.c b/drivers/soc/fsl/qbman/qman_ccsr.c
index aa5348f4902f..f220c3d7a491 100644
--- a/drivers/soc/fsl/qbman/qman_ccsr.c
+++ b/drivers/soc/fsl/qbman/qman_ccsr.c
@@ -340,6 +340,15 @@ static void qm_get_version(u16 *id, u8 *major, u8 *minor)
 	*minor = v & 0xff;
 }
 
+static void qm_flush_dcache(unsigned long start, unsigned long end)
+{
+#ifdef CONFIG_PPC
+	flush_dcache_range(start, end);
+#elif defined(CONFIG_ARM64)
+	dcache_clean_poc(start, end);
+#endif
+}
+
 #define PFDR_AR_EN		BIT(31)
 static int qm_set_memory(enum qm_memory memory, u64 ba, u32 size)
 {
@@ -376,14 +385,11 @@ static int qm_set_memory(enum qm_memory memory, u64 ba, u32 size)
 	}
 	memset(ptr, 0, size);
 
-#ifdef CONFIG_PPC
 	/*
-	 * PPC doesn't appear to flush the cache on memunmap() but the
-	 * cache must be flushed since QMan does non coherent accesses
-	 * to this memory
+	 * The cache must be flushed since QMan does non coherent accesses to
+	 * this memory
 	 */
-	flush_dcache_range((unsigned long) ptr, (unsigned long) ptr+size);
-#endif
+	qm_flush_dcache((unsigned long)ptr, (unsigned long)ptr + size);
 	memunmap(ptr);
 
 	qm_ccsr_out(offset, upper_32_bits(ba));
-- 
2.53.0


