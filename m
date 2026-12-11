Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D6D606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bwVWS4UL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmHNQ2XYVz2ygJ;
	Sat, 12 Dec 2026 04:57:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797011862;
	cv=pass; b=lIaLUD5kkYwR1WrfCPnECXdAmOkyJEEl5PzAwJpgTHEkQOkYRFD5agIruLe5Kqw88MTYo9piO138ATQOIntVGrv7446RtLx87CJ+dM7j6h1+9arnb7FmSTwKl9vh/aADFnVIrEvho5OHzkOnXSpR+S0TGG5161p71zUfvd38LnFFHXz9CgWtwJ00mXesUnbYkzyGrjThzkpoAOn+C9UK9sGFSydKq23KiMN+vA5BhU786HPlF2MbVn4JKgFjNMGlwS/V/Ug3/3I1+4mmulDxdGffBghte44ybV36SmLPsxXEpTdfWpznzvY+MHV2xX8BnunEubiJUmM+xnlgn9yUrA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797011862; c=relaxed/relaxed;
	bh=63uf8TmPan4ru7ltTPwwjXuyC7u7xgOc+Ho9nB1R8bE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=Y11aMv/+OVFib2S0+AG/mdZpi+lSILXaJ5vZS5bRbEKbgR3AjU3RiVmVRPy9RIBckbKpAtr34HFnqi55BvJ5ra2DTRsSn460GgQ1HkOef2MZvuoGa5T0ZzrbWwZB3jNu5joGAYAJOow6VmNpdsQj461ITOxXehUs5LExGCL2znt7GEyHYiH8nq37LWeaoquA7HIJ4Cm2IFKNFXZ+rBW3AL62HVLmxzlOktb900e1e9pOY9XonThlI8X+YSudBfwf6JK+mYLhSAB5dF06+N30os8r54XbhSLOgaLVPIgGxD0rCTjlMRKFCkXAQW1GTDzaWDzfQ/PCegZ2U2zLJ/c0rw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bwVWS4UL; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bwVWS4UL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::1; helo=db3pr0202cu003.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmHNN5qcxz2yVF
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 04:57:40 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f6GbtyAFzcO2Smxz/e15CAShxXPj/KuzAz3VaY0Ue/db6uPPpYyGYvLX3qIG/3Qk+5n3ZofucLfT6EKuGrcuniJu/zFZ8wg7dQKHVzW9LMzXCZ+FWVGUIA37d54paEmvj0ZjXEKAujTyWtuBo9cmvZqq1gO/TL/Q9YK7WaBUOxgsDBT4myhqNZBZbENMcJawX+6yqwog+CmP948W8qoLg+NHrzoE1n1ytFj0ZV3Ty1z+RN6Pmee16KBiqlxbL31OFYG9RH6/lnCpzBjrn7xMvnlD4ckbJN0F4e6AmrtbuMA63toO2r+Wt8dkmtZL3+TkdQmZvPbokIg6RzX8b2lneA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=63uf8TmPan4ru7ltTPwwjXuyC7u7xgOc+Ho9nB1R8bE=;
 b=woN/YrPKJd6VNPeI2uBaD6fF65Adk8DL7xrL1ZyhwX0GEPg2Wmqn9Jx6uZcyM/UZ1sIAZOCCWtkqbse0zm8Bkg7tEeDSgCABAmQ6W/7XOVfuDkXmDrqKCclFywGM5cOZITsUtSYc0ltFG10p2IUcxaQsiZpr9Dcy+JPpBtJN2VdvixjxIQ8IN0lMWlwqH457BDdMnwLnQobNg7N2PO+tksMY5AfPxrOsP9LTnmsgfclM/HHwsNgH5hhjK0inaRKSyYJBjUWzvlgV1mJLXg0UFyHozSKxQHt1tkMuUBc4IbxL2StG3Km0gVidcbB9blsAEGUCQzPbNtbZSmo0ycXCuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=63uf8TmPan4ru7ltTPwwjXuyC7u7xgOc+Ho9nB1R8bE=;
 b=bwVWS4ULs+kl8UNv2pEr/Vlixa1JcyWv6MOKg1MWnx/Vym+N/gpKfxSASXUPexwUgtfb35ihXQyeXYNzuzHsdD9CdbkK49fsJlQojr2AsWFWmcPwh0f/1QuQvRJeXafqaKkNrcJD4e+kNnXocFAPI1EajmhuQQzaHMkj2ZwjJaFxABDjaDML1Ri33mkeaK6haZp1ZnZhfFhu6nNkt/Oc15aERKJNQBWdiZLpxitrb0im0mILvjIFAHHQmBSEJLspqid93ipQMjtGFek2ZYBUKmsMdUOxqB5u8ufmXCHVHM+x4g/ZXpjAyBG3hxPhzF3CgQQSATbZ/v6CPzNd1gmyWw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU4PR04MB11790.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 17:57:24 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:57:24 +0000
Date: Fri, 11 Dec 2026 11:57:14 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>, Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Minghuan Lian <minghuan.Lian@nxp.com>, Mingkai Hu <mingkai.hu@nxp.com>,
	Roy Zang <roy.zang@nxp.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Jeff Barnes <jeffbarnes@linux.microsoft.com>,
	Frank Li <Frank.Li@nxp.com>, Krzysztof Kozlowski <krzk@kernel.org>,
	linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 07/12] PCI: layerscape: Read populated phandle argument
 instead of uninitialised stack slot
Message-ID: <axw5eu4o-nfuhqfp@SMW015318>
References: <20261211162734.32596-1-lee@kernel.org>
 <20261211162734.32596-8-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211162734.32596-8-lee@kernel.org>
X-ClientProxiedBy: CPCP307CA0009.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::16)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU4PR04MB11790:EE_
X-MS-PublicTrafficType: Email
client-request-id: 69e1c5ea-dee6-4d83-95bf-8f84bff09de8
request-id: cb5876a4-04e0-4285-8862-08df57b035e5
X-MS-Office365-Filtering-Correlation-Id: cb5876a4-04e0-4285-8862-08df57b035e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|7416014|376014|1800799024|366016|11063799006|4143699003|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	v0Dv0jxbgdEb7z6PQoWUm52qJIbA4yaVA2kWx4dD4k8BcILPiEnDf0fkR1M8PvHbBlg1zLnS4oLXq/38ZHQeQ7QlHmti69iBQJYGzmtYhZZn20u2EuOfJpkfZayCeMFdN2YtXRVi0+4s9KZgR9W+wz77qTJQkPPvxrBZxBpqhZWO4fFtDjPC/5e/zrOYBjNaO6cREC3I7JQOvTBV/e/u5VQDyZutIruZP6bDtKna5R8maT5spuSXtwPCu0PEF6dG1TUT783IKNuPEu/NVDgXMI9HwXOGG02cwDo5QHeGORqZUmKEDz6Cn62kBBFrq3EliBDUk2FQNSFrDIL+1GUMAWV93ls6TFVkCVeqcENFMprby9Dtpzj7xhyIoRLfMhh4kfsb/hDJ/TEl2XZGoih5P2EYutNWB+vSVIyO5zG4s/dhC94YcGzQ0P3HTwFxEIXqgNSFIVVBzSIn4lUjSfkMnKyxj7Dj2sxfcu3f/SGaK4drcjofOUJIGm4h216lnTCSQQHCkRg4lQuxd3bx9bXEuSOwc46/qMcfkiSZQNLZ3uf1OgwtBIcEs3/OWqTO49yBlGkNbR182eZFE6zHdUIQgJNgUR0EDgsTHfXFTVYwGYY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(7416014)(376014)(1800799024)(366016)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+ovTKw+HuosqJRBN05we2W/N0P8pYhddlK9Hh1D/Vuh6E8fdUgGuXarWcxWe?=
 =?us-ascii?Q?giR4sNgH7mYuOmtRgBvMTuiOhkF1q2tWPm5VcZkmsTARcFsV/GZVH5AD/jOH?=
 =?us-ascii?Q?KkLiDIRjyC/g6MgZ1gPLJolkvgrrRDi+lQdfJaTmLzgpMZJLYeFzg1QBi2Im?=
 =?us-ascii?Q?xCMqQdtZr+QG185mlAZymrXf89SciJEZ5iNdVDW8jQXu5qS+pUrazyTCxvZg?=
 =?us-ascii?Q?cCS3i3VweZWtwIRiPPHf1lxxlNqzu/LwagwRJ/oNiEV4o8YgWRnlN9NO/Bsq?=
 =?us-ascii?Q?6e26hQ0Wm4JykeeNLg7sTQWFGjsM6zHQEFJFLWG/tqevoFoCaw7l3yFDpb/e?=
 =?us-ascii?Q?bo6zuAAxcp+Dp5Y+ahco2QHK0FK5UlLoGT1FI2TB9JCgiXxhrLzTKJ8O/uPj?=
 =?us-ascii?Q?OWmOfhrZDHOlDMAftvA//oL9Mqz19uutwzZ0c6oehlVymXosRbjuA1MCcolU?=
 =?us-ascii?Q?pPAhRXtJ6DD45CP8pCr+u/ATiOb79AQ3mqTPAjF2snltmrHJtpUAihcuLzWA?=
 =?us-ascii?Q?cK4D5JItfrAfd9mZELT3GAQlpKyBnqEb8x/lsQf5yi2zMTNs4mh16/By/WGU?=
 =?us-ascii?Q?aOM1cZGfg+wVBJogd7TCsDNlO54jG5qvqknRrcg1qrkKf+KG6mOa2oSQDucy?=
 =?us-ascii?Q?UDYsgG3xaibD49Fy+xO9OqjMdovu7xFzQPhU3woAwhjJTmMVffGzCDJGEsGB?=
 =?us-ascii?Q?l5wuCXMlfcuX6jhqY2aizwOJ66DI1bS/6FUUwKb2B/AvGtzTuLhfCSid9lQ8?=
 =?us-ascii?Q?nlI/UfhbWTKo5IhSrS1goyb747v7pGM/YAKft8AoQbrHOC1IZ6IR+l277SzH?=
 =?us-ascii?Q?IayXg0AogreYBzn6xvo/XLfJ2pAhsvFd52DMv1qIMzEZ3Wkh16ysGVm2i+gh?=
 =?us-ascii?Q?/2fJNALw5jCU98tRQ04JN8p0QEMpreWJFcdfeZD3iXjp7YfyrcEnEnC33ZAE?=
 =?us-ascii?Q?/JvWoXYEh5oWj2w1zV5Meib5I9WQGf6AACYBcrmmvUXb1CIbTJ4HhEEFkw9J?=
 =?us-ascii?Q?Zn4oMgyL0Uhadsp7IsLzoL2dwJ6L6K8In9shzaiNK8cVZdYVbwFIWuPvn03d?=
 =?us-ascii?Q?6cfJ5cWHWTK0mmJtW3xnax2kMPBkokoUD4q+glZrO14vJVXVBlBEw/6g3C8E?=
 =?us-ascii?Q?a6oqPMxJE6w/w7p81wTzY/Bl1nm6mt9Ioonpwu3tnNoGT0mxJTqaLlid0gUF?=
 =?us-ascii?Q?DCRkhLHIeJvKh6UJV8yEJs4d2dt//V4Wb/1nUcLsRJ6xbgZ+THgAJ0wKKFYh?=
 =?us-ascii?Q?K2nOvjIlAGXoYrnPfzTI44Nd1S6vHZvBFKbdqXcRVPPDQ9JWS8zKOkL/pTzj?=
 =?us-ascii?Q?doUZZjIktgQGtK3381Bil9x42oY3itjRk+IdAnpJEXFbGXh7cZAovafotweQ?=
 =?us-ascii?Q?m+guxPmQBKz7vcZPMpTAvD3GdJUTYb1xEhUgfSHvkYwtlAIYrGEwIaJ13TkA?=
 =?us-ascii?Q?O8H3tAe0GCVGYNbbBOV6/1N2xhEbWJb9afHJu4+qU8Czyz9cuhHd7Gocb4Kv?=
 =?us-ascii?Q?AH5oD2SupuMqGtxDxBDUKRPsTIeIhsB6XPTnz7QqHJbM0CIDtzV3ylS+VL+g?=
 =?us-ascii?Q?HDAaSOjmjovCh1TYqfmyPaxJ95byYK4r4cWPsa5bP7g0XJtKZFX0rNet5F4P?=
 =?us-ascii?Q?SjbdeE1FMS7ns+r59F0M4H2pUIGYdfRnN6vbuusBnBcC2Xcll4cyxyRqv7iG?=
 =?us-ascii?Q?lweiwkE7yrbnwIYGK8/WS8H/QYPeLFXmN9BatJzmDn0++nFxymYBNVlihdG3?=
 =?us-ascii?Q?hq0Ve1YQrCR7SRZ2W7vb16iD+U2Wc2b86QDhYVqF4D7Mltl0FvSs?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb5876a4-04e0-4285-8862-08df57b035e5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:57:24.2203
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F2Trn3ci6jOV8acrHSMhB7eBZXDbYx/KcSYYdicNy/8RzoqSNemEaZj4Rrdkjx2qnSPxvgzRHyQSyqatuck6NhoXNnI/Fg8XYVTDmOtvKL5jzc/m1eO6lFdjSgsG4ZeC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11790
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 04:26:16PM +0000, Lee Jones wrote:
> ls_pcie_probe() passes arg_count == 1 to
> syscon_regmap_lookup_by_phandle_args(), which populates only index[0],
> and then assigns pcie->index from the uninitialised stack element
> index[1].
>
> Replace u32 index[2] with a single u32 index and assign pcie->index
> from it.

Add Ioana, who do

commit 4c8c0ffd41d16cf08ccb0d3626beb54adfe5450a
Author: Ioana Ciornei <ioana.ciornei@nxp.com>
Date:   Thu Mar 27 17:19:49 2025 +0200

    PCI: layerscape: Fix arg_count to syscon_regmap_lookup_by_phandle_args()


Ioana:
	Do we lock use random value can work?

Frank

>
> Fixes: 149fc35734e5 ("PCI: layerscape: Use syscon_regmap_lookup_by_phandle_args")
> Closes: https://sashiko.dev/#/bug/linux-8ffdafa5-5a21-45d2-be37-1b51f2bf47a8
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/pci/controller/dwc/pci-layerscape.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
> index b3ffd6a765d3..d1b905b10a00 100644
> --- a/drivers/pci/controller/dwc/pci-layerscape.c
> +++ b/drivers/pci/controller/dwc/pci-layerscape.c
> @@ -317,7 +317,7 @@ static int ls_pcie_probe(struct platform_device *pdev)
>  	struct dw_pcie *pci;
>  	struct ls_pcie *pcie;
>  	struct resource *dbi_base;
> -	u32 index[2];
> +	u32 index;
>
>  	pcie = devm_kzalloc_obj(dev, *pcie);
>  	if (!pcie)
> @@ -346,13 +346,13 @@ static int ls_pcie_probe(struct platform_device *pdev)
>  		pcie->scfg =
>  			syscon_regmap_lookup_by_phandle_args(dev->of_node,
>  							     "fsl,pcie-scfg", 1,
> -							     index);
> +							     &index);
>  		if (IS_ERR(pcie->scfg)) {
>  			dev_err(dev, "No syscfg phandle specified\n");
>  			return PTR_ERR(pcie->scfg);
>  		}
>
> -		pcie->index = index[1];
> +		pcie->index = index;
>  	}
>
>  	if (!ls_pcie_is_bridge(pcie))
> --
> 2.56.1.987.g2ec0ab4260-goog
>
>

