Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9074D606A33E
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 10:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=QGWW8hwQ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgnvl2KSqz2yLP;
	Fri, 04 Dec 2026 21:35:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796380547;
	cv=pass; b=IiTbuKGdcmWQLX3oKowstGRfzcWi4UkeOLDDaq/C9NXKlYkFMoHNXnUtV/7bNh0mQvhi1ckMW5dV/o18Nww9MUtz7buv29ggfZ0Q2BpI+/ekP/GW2YgP4GS49Sd6vLuBQzJEuc7bNWnfguewSnj0HnlbFl5lsvSGW5+gTErksK8+4f4nlh5D2vKJzdV8sV991auRQM5hzyulPyLP2ueNyRPCSjat5y+nvnemjdU7bZHXLu8M2//aZfi65TT+EZF0LnDGYLNvs/GnYM01KZq/E2A7T3JIsWIypNiHWsJUxU4bn4PQ32y+vBVfkGrflekjzVuwTfJgj0LGo4FzcBXm+A==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796380547; c=relaxed/relaxed;
	bh=OLXw1Du0gGIcRxt/thMa2JFby1JJwea6VROy6UKAHhU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=K1BwC9Y45IebEwYV4d782f9/TUFU9SFmwMcRpy8kcMUySxBAg0JAq9Oquo8VAqZEy77vTCCPcHk0ls+OruZWDuhMEPjIvt7CpvEWE8ZNcObhNrRUaUBtY6PfHeM7VF6jXeiYciNy8VmSbgDVc3l51NF9fV4QJAw0w3o/86K1WBELtMfX8kee40PiD0IGQMSjSL/GxfF1a9fluSaaIuMeIjriwaGQEkgGqPMepFnND7CPEM/InhSbrEimF8IFpJSqgjcvwpP08WcY9J9xrSyuUarJXSc1gIzWbXOmRR6cR3kstyFy2HSvwmG8DAC0vvOuxsDX3tT4b21cLZV0evF1Fg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=QGWW8hwQ; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=vladimir.oltean@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=QGWW8hwQ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=vladimir.oltean@nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgnvj4nsTz2yLH
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 21:35:45 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K7gt0lDUoHB6/wh9WnqfjZC5RfdszFhOVUxcn5G2AzhsC+4gChnu7PShIauU/K43Yo01WYrrT5LwSQyUbRNotdC7hPdxXSUriPcUB3f2cz9Qh1WWTHOEF5+0x7MhRL6qOCx2a2SkXS05sWGov03++GP9+FDPAIvWG5pzuWi6X0Vhp67mc/qUudud7qrnqWjiPl504eQJ9fZ7XcTkRygMwLTBW/c9+KY0gICj86ChwkIN1mPwnyOGJIPVcyIHhD9QngxsATrGFXeJ3nvdbcnTWlXhU9v8B1MUetXekyWq5hREw5DQIF3TMVHJBj7KQurW7cGTs3vYg5OASBcONsm1uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OLXw1Du0gGIcRxt/thMa2JFby1JJwea6VROy6UKAHhU=;
 b=hM1XtFi13be80t33IT97U51lB9ZQd1kI6iFwdD46FL4b72B9btgoqSJwU/lfBWJ1aoyUmWTL48K0CzgsIH/fYvfLTPi7NqRpNjE2OmJNapFeI+BGAT//m+/8po+h5ppjAXbCEU3RubB5195Au16PwoeendhFFI1ZIu6whgzj6UOnA9MEmaDlInBAclaPLA6o6q/P3deUy95BDrysUsVh54zzdy7CidDrECw+TkhAsK1BkRWl7nUOv4hj8m6RMvSgIfffPoZE+/huPsPUbHN4wFZkNNIMSiyMdk8r3228aZp9lpZ4ve1yjqj3ccH9N5cA7ShQeC71lEVKRUdllLE7IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OLXw1Du0gGIcRxt/thMa2JFby1JJwea6VROy6UKAHhU=;
 b=QGWW8hwQwg6EpViey+KyFYUwsJV23gSAk3+Bbq2VEKMNpUqJ7gyp5DLSs+85fUlyk+giDY3NuAjJE8bFa1GmCHHdjyzd+a9wPfY8njTbEyKWCOSvj6B/gl7QvJcoD+UEQIeC/7KSDfa25VJufgl8b6b6Zb6uLK4tGeYyEiP+Ev1k7yHOYK/96BYJyjrHYlSPfuaSrPC0Rf5k+wVSnOkd3suPVi7E9C6seK5t2DjKQmUz3RB0DWFKxFPWJh1glf+/w1x7uMRiEVR0nqldTzW/4UUQMwJYtsLGQI57OHYopX//b5RrpglJyg9vKUj+0+VrAIK2vpH0LUDo1OSpb5HoOw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by VI2PR04MB10288.eurprd04.prod.outlook.com (2603:10a6:800:220::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:35:27 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:35:27 +0000
Date: Fri, 4 Dec 2026 12:35:23 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: Anthony Pighin <anthony.pighin@nokia.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Claudiu Manoil <claudiu.manoil@nxp.com>, 
	Camelia Groza <camelia.groza@nxp.com>, linuxppc-dev@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before
 enabling QMan and BMan
Message-ID: <axKPkV_IfO9WGtU8@lxl00025.wbi.nxp.com>
References: <axHal0I1elB82tF_@lxl00025.wbi.nxp.com>
 <20261203230504.1870935-1-anthony.pighin@nokia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203230504.1870935-1-anthony.pighin@nokia.com>
X-ClientProxiedBy: AS4P190CA0064.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:656::16) To AM0PR04MB6900.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|VI2PR04MB10288:EE_
X-MS-Office365-Filtering-Correlation-Id: c6e09653-9a4d-48bb-7f05-08df51f24fc2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|1800799024|376014|19092799006|261102123227099003|22082099003|10067099003|261026140227099003|261022075727099003|56012099006|261022105027099003|261022113327099003|261028144727099003|261021121427099003|261102130727099003|261026121527099003|261009223027099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	6Oww1VMQehinuSYW/o1FLE+4O7F2UcUm/9CkOfIzGGNMsImCdKxLnDeuRWQrVGCUkmr4Ss4EzWzeffmCpJp8e8FvjB013gCGyEB+J/EONcX6U0DbZzBeoSwENRXJKIsU2xM5nE79Fwtcr2UPblfGXdu6vhpRQWiUl2i9cLP/p8ZskQH37XD9a7M9gDSItsq2a6CoeAqEhYc1xge78zI4zXdw3el93m/ca+5v2zRaMJh8O44Z613GLuJfvO+0VXZ2lromtwgSKqsxUKAOgnVo7FOktb5LT+Syh730IWdNim5iUrMfBjHhSxmzUz9sLJtrRGGJsZcM6J2HMkELvkUPlvHdYm+9pNCDb/7I6eX0bGKPiGSgETq2PGqRGRBbibO4BjXahl+6+iILum6dVNw/BkHr0w0KHa2rTmWbzt7cjA6Yo5NRKoeptRDGzh1MwDsSFB2g35XXIQ9M1kXjoq5pW1CK3qlH42GvKtLWnK5kHsB68KrZ/Lcj0AKGYOPScENimcOll5ZDK0XYbdEYlCXulz1U+XDArB01HLEBecxP/d5Oy+wddGSaK+4iDG4uC2dM0bIfcqHKtASE2w0ZT8j6dHDm37JQ7Ao9wa36sTN+nsnNOEzd3vkFYwxhvwgRFY4P0YxfYOP+76usjJ412lB143JeRZxvfa6CKNtb3VqhQUg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM0PR04MB6900.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(376014)(19092799006)(261102123227099003)(22082099003)(10067099003)(261026140227099003)(261022075727099003)(56012099006)(261022105027099003)(261022113327099003)(261028144727099003)(261021121427099003)(261102130727099003)(261026121527099003)(261009223027099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?aoEjbpz6CnTtHZsT2WUJkxhUUNXgIW3oYFJJpQqIg2b2mZ4CcaGD0125527C?=
 =?us-ascii?Q?uBjG4TGV7RRdNslcyU09H3IzqV1VGvKb2sce8a/Res8hYwCJ1cdZdjCS94ll?=
 =?us-ascii?Q?Krg/yygPOuC4tjYo97AV6b02J2x+b5+Ndouc3fnew/+Rl8o4e0PZn8sDNb1B?=
 =?us-ascii?Q?2rRdXEvYCRzI9WQ8BS77cXkoflCyYvSQ8eWylaAyp12FO3nrLprD972pfYyB?=
 =?us-ascii?Q?noPZEeSleuuVBb2ApZ1Yf7eCVK/ruiEH9q7wRBgHPNgdQVX6ZBsUykkPI+se?=
 =?us-ascii?Q?QA4Ceq5YymxhFCFGx3oGaKY2LYrXy+cVMnUihUzlTaVx0lWQO8mqdf17bR3I?=
 =?us-ascii?Q?dkBMEVG+tf5IDA0fCZynpoXtpyZuyBCl5PTrQcExb0zFPX1TixVYLVXh/Zf4?=
 =?us-ascii?Q?ygsPnclMNId0YArQ+6CfZNtqym2N5+QnGMGr0ofyQqCRg2iK25pABgUDxRFD?=
 =?us-ascii?Q?uPCI/lLWOtW2vxQbsEIf2m/5ce0mZ+ISLXLEVKqjdFXw7bYTru38XIBC/kRO?=
 =?us-ascii?Q?FOUiW4K9Or00mEgyynK/NvMhPI77y4yWb43tMpqb5Haoqw8LFtHhS6A1qpl9?=
 =?us-ascii?Q?AfkVQzyFTqNNfLIjGcszQ5PSNHgt5NvB3/d8qj7b7hP2eApcXaL4RMItJdKK?=
 =?us-ascii?Q?LMo0NLIPGo6W85Vvxhl3hJTPZLi+cWcZ6l+towY3DduBZjCJryBKhhGFJrjC?=
 =?us-ascii?Q?9DvXSQDLq1YTnxyxxmSlKiBatrgqh2P/xO0MFxci5S9wa2jooAs5pFmdOZMq?=
 =?us-ascii?Q?4BEn9ivy4zlNwrifRfRIK1aCcUNwpbQgjl9b4fS/ivorJuNOWavK8eCLPpbu?=
 =?us-ascii?Q?/+Y+LbxZtiI5Tm7bNhpkp3TBqGLV3cTpZQ83dAI0+A69Uk+6q9jJPK5boD69?=
 =?us-ascii?Q?dK3x0U4liTpT81ScwbtCOWGDIs03mtOtjf6WOSpv9PU9rp8fN1qKJKf9Dvbp?=
 =?us-ascii?Q?irCgEWJ1PPZbWTBnPBZeeuGVtKtjWFmCkZB7lUgnTWVJhSGTxMVebTsouvIX?=
 =?us-ascii?Q?1g2b3dy40IOoqHCa0cWGZzRlVE0ImE9q65+ycezbRNDm4sL6SUgXjFZyR055?=
 =?us-ascii?Q?a60hGMQs/53rDveuyltAH2XFxnnynH3HR6flidwK2tiVjEQKJShzQJLEAnXA?=
 =?us-ascii?Q?MOjJMaxEHC4QiBUY/ZHjMbrS5jcbA+zJmWCX86fFkpsibO/pSQj2mCivN3ZD?=
 =?us-ascii?Q?ut033yUJ2FHR/ZKfXi78fWBRXdiToprlmQKWyn7WzrnqfYGmbJ7fc0f+gbKH?=
 =?us-ascii?Q?/xus4tiAP4KgyW+iQu2b4gtEAa99WLGtnM+sHt+dz35rldtFQ7MfUgg7kZ0R?=
 =?us-ascii?Q?8cc5zwg1n5IQSY4Sgx2jSLT5FcaZf6tqgTGyhy62EnVO1Yp1r7f6o+TcmOI3?=
 =?us-ascii?Q?bD+T/Mf22FMfJ+zxG0ZRhCa608EHfyWK10B92oBBZbqc5cb7wRUD4aOiMZ4i?=
 =?us-ascii?Q?gUwvclVHBuoo+Q3KlKq5JGZV09vnQebVY24XjaISAfFMb1xn53a6ad+f1KY8?=
 =?us-ascii?Q?Y0UxKOOgewoTxLObi8B5C2kqZjiCieO8wWLY6g9nx1uN9/rSB4yu6rqtwhdh?=
 =?us-ascii?Q?K8AuoYnKFGkWi0aVzpZeoNnTV6MWzJ9h4p+Dn/KVH0UQDUAhhvJsxRlqorVL?=
 =?us-ascii?Q?XBxld6SP4gjbHagY+3+s+gVvf+t3QvBXfFRusqBS0DVVCaIsy8aSkQMI1FD4?=
 =?us-ascii?Q?EmGXgMAvozoRS4z1lyBhgEe4BD9qPaTeK5fNkAAGQPw4aUN6au9Qtw/y1+cm?=
 =?us-ascii?Q?9ck4POhRlerb+TGbT/B/oCFS8uWdb8HnSTyAO262cfEhtqevFisM+uyc8urH?=
X-MS-Exchange-AntiSpam-MessageData-1: 9TJBHxPb49IecJUjQ4Q7t4Of3GHvAsyhXYU=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6e09653-9a4d-48bb-7f05-08df51f24fc2
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:35:27.4259
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oPIKgBieKMx5zUH+2zjhyJPpRznGiboWB/5BaqkmBnafE1bEI3A7Nl0WmREfjB8iFgDItSeHz4SRRFrUKOhRkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10288
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 06:05:04PM -0500, Anthony Pighin wrote:
> Rare crashes in the DPAA Rx path during boot, on a buffer at physical
> address 0 (x4 is phys_to_virt(0)):
> 
>   [   20.202676] Unable to handle kernel paging request at virtual address ffff4bcd800000f8
>   [   20.258552] Internal error: Oops: 96000005 [#1] PREEMPT SMP
>   [   20.341545] pc : rx_default_dqrr+0x30c/0x530 [fsl_dpa]
>   [   20.346687] lr : rx_default_dqrr+0x2fc/0x530 [fsl_dpa]
>   [   20.412177] x5 : 0000000000000000 x4 : ffff4bcd80000000 x3 : ffffdec2e49fe008
>   [   20.430868] Call trace:
>   [   20.433305]  rx_default_dqrr+0x30c/0x530 [fsl_dpa]
>   [   20.438095]  __poll_portal_fast+0x190/0x1b0
>   [   20.442276]  qman_p_poll_dqrr+0x1c/0x30
>   [   20.446105]  dpaa_eth_poll+0x30/0xc0 [fsl_dpa]
> 
> After the fact, we added a check to rx_default_dqrr() that drops any
> frame whose buffer address is zero and logs the first five. One board
> then logged, at boot:
> 
>   rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=97, status=0x4
>   rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=342, status=0x4
>   rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=342, status=0x4
>   rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=342, status=0x4
>   rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=342, status=0x4
> 
> The address is zero but the offset, length and status are real, so FMan
> received into zero-address buffers acquired from BMan, rather than QMan
> handing out a zeroed FD. I found no software path that releases a zero
> address into the pool.
> 
> A zeroed FBPR fits that. It holds eight buffer addresses, so the five
> logged, all within 90 ms, fit one zeroed record. What I have not found
> is what zeroes it on the failing boots.

The fact is that I don't see how a zeroed FBPR could possibly fit your
symptoms. Did you ever reproduce this problem with the upstream driver
that you're patching?

DPAARM section 4.3.6.1 FBPR Format describes:

  Offset   Size   Field      Required value for your symptoms  Checked by BMan?
  0x00     6      BP0        0                                 no
  0x06     6      BP1        0                                 no
  0x0c     4      FBPR_BPA   X                                 yes: must match the address it was read from
  0x10     6      BP2        0                                 no
  0x16     6      BP3        0                                 no
  0x1c     4      reserved   X                                 not documented
  0x20     6      BP4        0                                 no
  0x26     6      BP5        0                                 no
  0x2c     4      BPID       X                                 yes: must match the list being walked
  0x30     6      BP6        0                                 no
  0x36     6      BP7        0                                 no
  0x3c     4      FBPR_IDX   X                                 indirectly (see below)

FBPR_IDX is the FBPR index to the next FBPR in the singly-linked list.
All-zero indicates the end of the list. So BMan would lose track of the
remaining buffers in this pool, while the driver would still think there
is no reason to refill.

BPID is this:
$ for eth in fm1-mac3 fm1-mac4 fm1-mac5 fm1-mac6 fm1-mac9 fm1-mac10; do cat /sys/class/net/$eth/bpids; done
0
1
2
3
4
5

So a corruption with an all-zero FBPR entry is only plausible for fm1-mac3,
since that's the only interface using BPID 0 with the upstream driver
(in downstream, they all use BPID 32).

But the manual also has these statements: "The BMan never uses FBPR index zero."
and:

| FBPR_BPA and BPID are intended as a crude debug check to test for memory scribbling by other entities
| or FBPR pool corruption but do not provide any guarantees that this behavior will be caught. When an
| FBPR belongs to the FBPR pool, the buffer pointer ID (BPID) is set to 0xff, and FBPR_BPA matches BP0.
| An EMCI error interrupt is raised and the linked list of the pool is dropped if, the FBPR_BPA and BPID
| on an FBPR read do not match their expected values. If BPID = 0xff (FBPR pool), then BP0 is also checked
| to confirm that it matches FBPR_BPA.

If you write an all-zero FBPR entry, it would not pass those crude debug
checks that BMan performs, and it would raise an EMCI interrupt (which I
see we don't process).

You would essentially need to craft FBPR entries with the FBPR_BPA field
written back with the exact value that BMan generated, and just the
BP0-BP7 fields zeroed out. To me, the more mundane explanation that
someone is handing buffers with address 0 to bman_release() seems
infinitely more likely than such an accidental corruption.

You also didn't mention which interface was receiving traffic, and what
BPID it was using?

Do you see the message below with the port under heavy traffic and the
patch attached? Heavy traffic is needed because the on-chip stockpile
must first be exhausted in order for BMan to reach out to FBPR in DRAM.

[   55.475284] bman_ccsr 1890000.bman: ErrInt: External Memory Corruption
[   55.475322] bman_ccsr 1890000.bman: ErrInt: CECR LID=0x02 CEAR FBPR index=0x003ff57

---
diff --git a/drivers/soc/fsl/qbman/bman_ccsr.c b/drivers/soc/fsl/qbman/bman_ccsr.c
index b0f26f6f731e..17046b528d8b 100644
--- a/drivers/soc/fsl/qbman/bman_ccsr.c
+++ b/drivers/soc/fsl/qbman/bman_ccsr.c
@@ -39,6 +39,10 @@ EXPORT_SYMBOL(bman_ip_rev);
 #define REG_ECIR		0x0a04
 #define REG_EADR		0x0a08
 #define REG_EDATA(n)		(0x0a10 + ((n) * 0x04))
+#define REG_CECR		0x0a34
+#define REG_CEAR		0x0a38
+#define REG_AECR		0x0a44
+#define REG_AEAR		0x0a48
 #define REG_SBEC(n)		(0x0a80 + ((n) * 0x04))
 #define REG_IP_REV_1		0x0bf8
 #define REG_IP_REV_2		0x0bfc
@@ -52,6 +56,8 @@ EXPORT_SYMBOL(bman_ip_rev);
 #define REG_ERR_ISDR		0x0e08
 
 /* Used by all error interrupt registers except 'inhibit' */
+#define BM_EIRQ_EMAI	0x00000040	/* External Memory Access */
+#define BM_EIRQ_EMCI	0x00000020	/* External Memory Corruption */
 #define BM_EIRQ_IVCI	0x00000010	/* Invalid Command Verb */
 #define BM_EIRQ_FLWI	0x00000008	/* FBPR Low Watermark */
 #define BM_EIRQ_MBEI	0x00000004	/* Multi-bit ECC Error */
@@ -64,6 +70,8 @@ struct bman_hwerr_txt {
 };
 
 static const struct bman_hwerr_txt bman_hwerr_txts[] = {
+	{ BM_EIRQ_EMAI, "External Memory Access" },
+	{ BM_EIRQ_EMCI, "External Memory Corruption" },
 	{ BM_EIRQ_IVCI, "Invalid Command Verb" },
 	{ BM_EIRQ_FLWI, "FBPR Low Watermark" },
 	{ BM_EIRQ_MBEI, "Multi-bit ECC Error" },
@@ -161,6 +169,14 @@ static irqreturn_t bman_isr(int irq, void *ptr)
 		if (bman_hwerr_txts[i].mask & isr_mask) {
 			dev_err_ratelimited(dev, "ErrInt: %s\n",
 					    bman_hwerr_txts[i].txt);
+			if (bman_hwerr_txts[i].mask & BM_EIRQ_EMCI)
+				dev_err_ratelimited(dev, "ErrInt: CECR LID=0x%02x CEAR FBPR index=0x%07x\n",
+						    bm_ccsr_in(REG_CECR) & 0xff,
+						    bm_ccsr_in(REG_CEAR) & 0x0fffffff);
+			if (bman_hwerr_txts[i].mask & BM_EIRQ_EMAI)
+				dev_err_ratelimited(dev, "ErrInt: AECR LID=0x%02x AEAR FBPR index=0x%07x\n",
+						    bm_ccsr_in(REG_AECR) & 0xff,
+						    bm_ccsr_in(REG_AEAR) & 0x0fffffff);
 			if (bman_hwerr_txts[i].mask & ecsr_val) {
 				/* Re-arm error capture registers */
 				bm_ccsr_out(REG_ECSR, ecsr_val);
---

