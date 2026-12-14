Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE33606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 21:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Hl9K1Gmy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpDTQ0mJ3z2ySm;
	Tue, 15 Dec 2026 08:53:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797285226;
	cv=pass; b=HrjChl0Rijy8cdjhEX0vIxe3B1T7lS0hWyqlTGXhdTZ1Bhh2R34MmLOtUd9E0KYCAtui+kw5VqISE0qIb+YFSLO9rOPgpMEFXZ1G3HI23VuMaHoU93wjF65LgjgXXLX+ol+UJ7Psl3IQyN8YbFGEBJVNaKfW3XW9/OdvALxhrJ7jeEifJc7Y/bCd4ErZC0hcqpjsZvmb6UrOTdt8FjTjzTLD5v/lY9Satu4p9IHLlCKWrNTx/j8Cro7jHoBHSJ6E6/6J4oH7EVWcrY84gUJbseiMw0HD4lcUg+1vJFgE3eYFaMtsan/hCE0uZf//oIvHaUqg7JZcM5FCyCmPRjFwPw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797285226; c=relaxed/relaxed;
	bh=l0nZfLi5VDtp8/jFkK+ngrwWeumw8xu4qg+QndF/xgc=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=TS2sTaZMNvn0QwKhsgrBSecK6dhxUOz8OGkWrftxA+OjO+0Ai3KPHa4hii1d3gQf+QVZaH2JBis7msVwQCateV13VW3eW7XVQri7Mye4JMv38PrPgqVdYF2QI2YTjA+2HhlFR7wn+T7b6fcpZfF4DqtjWVGJdM0ArHrDNmotlXUKkN7hs0sRwlZlyNX2zN04jDroI/ZbZ3tDitlTjxiK4ZdrPvSfBjNJ91Zjh9asImbycZna3RP+1pcNrhzVN+o/f8F/zn9GXpnBZvJr2Q8HwGE2qx6dVntFo8sy09W11w44LTSrScJ/gjP1sXQ8vf0DsyJTWSIdzJIq9p7QJyTv5Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Hl9K1Gmy; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::3; helo=as8pr04cu009.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Hl9K1Gmy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::3; helo=as8pr04cu009.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpDTN63Kyz2ySb
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 08:53:44 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wE9oqrgG4CCKo1HgAMFrpb4k2GXzpCXRquz2P84qaQ22fBtUDmJddfdEwnKVzIV4Em14gVS9eJSwguLUMFtwqxUEKSw7hxO9zeEi1FE7K0g7nu0MqoftWi88OQYDkodaFdzzoGE7hUCyIiijXsvjf2dQPXx4JYGwa6WjG6reQqAXktzZ497OlcIFD/+y/ZqFQmHlj8WX9EAhz+WyMaaaVt9y8Vj//kMENUdY0FR+hY1h987if/btFw0uOVEnVK5L8j/j3w1C2Z7avJi+fXm4aZa23OQZLppNLYPJoV4gBGhXh70eFg7dNJxpSU5ZwjF8+d53wEpdgVrItjdcp5BggA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l0nZfLi5VDtp8/jFkK+ngrwWeumw8xu4qg+QndF/xgc=;
 b=l+u5f4stqVdWb3kvqSKa7nvzVZmdpk2scplnMbzKdm0uj5KT1RbuIffii8yiEBa80YIA2dwFL3AzIHYoDk32pkFJHMe8UrTmJfIB+DR6f5kqWe7Yqeq0mGwnD8z9G8Eqc7MORmuYFT9+FrTgQaWjKw2h9TmKbxFumwobJbFNeOP4hlXX7gzW93PNzH6721pfaKlV2/Z3MTmxqQnV+fpnXrReYZKPTNm+OVWO0GXU6l609vmjnYf0Reo9c4qJdzxHqxeSThvZvVSVQASjZ2u3dXrMzheA9zO5CfuMW9HwY4bzMY5HTgWBaFVNMTsIKijyXW1o0C1Jf3gbsq+cgI+SHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l0nZfLi5VDtp8/jFkK+ngrwWeumw8xu4qg+QndF/xgc=;
 b=Hl9K1Gmy50cqFGc+aNGO4FPZqVb1h4+HZ3J/UYhZ4SVmMiEACdyUYypTdb/qgWcIv4WtTwoAm8+/I/EHvdDCawwn99ZjwJROt4ofOVCWb0doPXdLx2TkegrMdPj3vA3Uc8dCW54jz66p/GfedyG2nwOu+cQ8u1MTg9jIjIWMVNwbrIWgeHOIRBW/my/BeDDmxFhHAd0pcwWDymsDfwLbyhJVCskpUercOSTKNrjaQZwOwMMMhSEHTztOtkZhyRaZNg0oL76f77wnRn9jkjpMKBQgSg3pMXNpRVMefM1m/dn+r4YaH8Wjn9OiFCi2S9LY3MD2K1hUdh3cctU4m0IEAA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU2PR04MB8999.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 21:53:27 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 21:53:27 +0000
Date: Mon, 14 Dec 2026 15:53:20 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Hans Zhang <18255117159@163.com>
Cc: bhelgaas@google.com, lpieralisi@kernel.org, kwilczynski@kernel.org,
	mani@kernel.org, minghuan.Lian@nxp.com, mingkai.hu@nxp.com,
	roy.zang@nxp.com, robh@kernel.org, linux-pci@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev,
	Liwen Gan <1006811761@qq.com>
Subject: Re: [PATCH] PCI: layerscape-ep: Use threaded IRQ for PME event
 handler
Message-ID: <ayBlUDIVHtEgzEPz@SMW015318>
References: <20261212104130.2574701-1-18255117159@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212104130.2574701-1-18255117159@163.com>
X-ClientProxiedBy: CPCP307CA0007.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::7)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU2PR04MB8999:EE_
X-MS-PublicTrafficType: Email
client-request-id: c6196a15-766b-425b-b2c9-465b711686c4
request-id: 6e298bed-3efb-4032-df84-08df5a2caf2d
X-MS-Office365-Filtering-Correlation-Id: 6e298bed-3efb-4032-df84-08df5a2caf2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|19092799006|7416014|18002099003|22082099003|260925021911599003|56012099006|260925022911599003|260925021311599003|11063799006|10067099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	185D4L/cMM8pkjmXDYZddoWGjgTrYIKDBzRyTFLLlNtBWh1uoMSM//O1J7cYlSY/t/YYKUUOm3W3ZnQlD332HsAsb4MEDYiM/ibsvF63dW35akkk06Cu36O5M3jT9TXV1dQtPFjCA7Ojp8pZNWVOr9LfdZ9YewI9dpRtp0KwLIQHWXPo7JhE8z5cHNqTklzeaF+nSkOn9d7poTJn0AnklY9CLptPJP4VO2lloE5Dx9sdwjUj6d6+bUadpPPqK2c9Lu0kCZl53vImBJVHypf2sQdMvJJSeh3OYBq99qbCLV7F6icMEbvVN6Xebvrbmordt62g7BQEFXaffVBrQkJHErcTrl8vwzDbZ1rfL761FyqT2t/lHFPS5VhZvev2OJSaPa4tCfrOpBoqsKOOzJkDTdQlUJefB5sZwTguUe6TQJXdLzsRiwHnFWTKTxJ09//ORQ7YkYk1dOkf/eXBENrJD0GngmJqtuwHcLPufBy6+BQgOb0672FE9BqmfHv7jlf1bgGj81rzcHaOarMsffyiiePL3kbQwi/A2cNW4y6dRe54MEyy0hH2CDqo+awZ2hfirwRcZaVP9iCjgl5LwTbGcUC98JByIOR0r+n7/R6qm2yCrf8rIdmPHWlf+vHryOil5XWX9cx/TedcQb+8KpSgg8l5y5Jqq6QfQp+kKTbyNsw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(19092799006)(7416014)(18002099003)(22082099003)(260925021911599003)(56012099006)(260925022911599003)(260925021311599003)(11063799006)(10067099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3qx0om2yKPwBW4yI8KOCRvA1eK3isb8pxy7ggLu6rYitU3/2ybTHt4uA5FeI?=
 =?us-ascii?Q?W4qs1vGHbSRJDZX1z53wJ7aT1nQdZ4/jvHr0SZ9iEHmiVtEY95gWwHy4SMTq?=
 =?us-ascii?Q?LeCbaqAY1mR6bPs4PC6R7egc96lvZ0rUcdAGc4BoN0h1XkskWbUQhbvqkxPw?=
 =?us-ascii?Q?6OiMti70ON6QX5393m6HW5QVqH8TtbR1J5lA0pDhFIOWjiDIVo5kwAhw17vf?=
 =?us-ascii?Q?jI9WNwxJINA/4iILjLn0dUS8X7tg0+4J0HBaEdpxDCo5RnEnn24LGhNkqFRz?=
 =?us-ascii?Q?lHMjhFPfuzcOCBmqFZlHco5TfPeFillgsa6E23f4i3TKQ3WjVwQ16yBCxHg4?=
 =?us-ascii?Q?cCxO0l+WgYYPlRd3m+Uy9TaNJob9VGRqkTvDGkj06kOHcD5SiLWuOIdpDnqA?=
 =?us-ascii?Q?+KZmqFAraHl6Erw9/6UzbMGNxHZPELt/4HMWx8oYPZznKHDA/8LxBJ7QKlSf?=
 =?us-ascii?Q?FORpqkkiZDoa/OAj5xQEQ79hKARESuwCnowcnCfOaki3a9Pb+9wxSpLJ6R4n?=
 =?us-ascii?Q?Y19g6jZ42CaxEzwXyGNaBBKJvVbVvNMfxAGga61DbIyJ1D2h65XMsQ+Vi7kW?=
 =?us-ascii?Q?XBDBj+yqnR6OagMdqCCzPWUAY4b+ZGp9e6u/rLmh8QK1fKkIuS9MBHm2b790?=
 =?us-ascii?Q?mTcn9y+kkZaViHlcBYohgk1p6xMs3wEm+btwbTlYqUZ4+pI7mhb4s/krGatM?=
 =?us-ascii?Q?p5+S7sCs6NH0m6OyYFS38gt5Q/4qTBMReMVwMgaZCUW3kYbXJn0ms8io/LGf?=
 =?us-ascii?Q?YQTnp5y0i7BKBKD7cybfsvWXpp3gaSUNUsV4rOlqnzhFsoQGUQ3zQCTrhC2U?=
 =?us-ascii?Q?JEJ/kNwcrFNOtsVVPiz4lY+Hgs1Lk8tlpRRNKDyGdZnThJY7x4+MwgusOhvp?=
 =?us-ascii?Q?s/SGzTYnM37ywahV5gmv3E72spT8nTj4ppDcPdiwj7vYIkkyZ0vyPSc++pkS?=
 =?us-ascii?Q?IgAMifDl7p/M6kwfjveMFTPr4lb5RT6aC77L2G19sQTFVapqSbFKQAypDHm1?=
 =?us-ascii?Q?+bG1+Ij3ZnBbimwB8K7TJqqyGtiXX0Tm0MkDzy8fDrIHe6hbGw/ZH0Ov+Qwl?=
 =?us-ascii?Q?586OtMwvR5f7uT6TqjRmcNwV7DsohIXoR2lUjOpSMvpCre2vjwme6sxL3WYk?=
 =?us-ascii?Q?Cb55i0C8y0aoA5WzZ7Qiudaot/s64hQXcHkqlW7dDwOLzUnyCoyfkWtOLEzK?=
 =?us-ascii?Q?DTmwEM/TaWeJ80dF8N+QGj3pQyXGE0IdNjof1PPCYOWl/izZ7QNbTee9dQ3w?=
 =?us-ascii?Q?ny2yLKfklj6L6t+XSdydiAJLswawSJnyWvCwukt8KBImKXb5IGoZUSmE9oJN?=
 =?us-ascii?Q?IGY6DYnp4ii4Y0dVEyaFAdIQNb+cOwyHQAXFj02gzZBBkYnX54DLDIwAXa2X?=
 =?us-ascii?Q?4ma3JTnJWKiHGmGRr2Px+6x2wNRsADkNNj8G+N8fy+Vh2IqH9sT62tcxZDr3?=
 =?us-ascii?Q?KJEMnkpq0kw8MKMtinOuI45nkHjpeT8rMasitexDvfMj8L/ewAPceS3iHLGE?=
 =?us-ascii?Q?5H+41UL0A3lH8M0/Qxotd0rtS4ZpvEVnR/3P8T5GgyJPW7GEcrcGjq4uGBpI?=
 =?us-ascii?Q?fGIsFbvDXpr7GdB4fMvuC1/Olndpn85Fx72d+Ind4liMEesXN8RkHzJWVm4t?=
 =?us-ascii?Q?PmqyhLRhNYk/kDM2uBpWtU0XpvPiel7DwvddllIiAviOCjccr3tv9k3jg3QF?=
 =?us-ascii?Q?Kmn8L+IVu86iGPqM/7ctpIAm4pxG9uv2WhbZSOqN0tFQVMn3+vNpm3vy3fIZ?=
 =?us-ascii?Q?+lW8J+XsTNB0PdY2wMWAtSXbRHnMQbQhw+1hLhNTKQreq6dXJTPo?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e298bed-3efb-4032-df84-08df5a2caf2d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 21:53:27.7147
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XseMUMlB/X5P6xK1TYSHEcbIon1068VGCSQD69zU5YeNlFK3LGbC42rDANi+/v5LSa9ORBE4CUGnCA3lMYALDzIMFXSwJVVtnX2WY8oTSBm/KRVgkFO4F4Rl6GjPVfmi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8999
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 06:41:30PM +0800, Hans Zhang wrote:
> ls_pcie_ep_event_handler() is registered with devm_request_irq() as a
> hard IRQ handler and calls dw_pcie_ep_linkup()/dw_pcie_ep_linkdown() on
> Link Up/Down events. Those call pci_epc_linkup()/pci_epc_linkdown(), which
> take the epc->list_lock mutex, so they must not run in atomic context.
>
> Register the handler with devm_request_threaded_irq() so it runs in
> process context.
>
> Fixes: 061cbfab09fb35 ("PCI: layerscape: Add the endpoint linkup notifier support")
> Co-developed-by: Liwen Gan <1006811761@qq.com>
> Signed-off-by: Liwen Gan <1006811761@qq.com>
> Signed-off-by: Hans Zhang <18255117159@163.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/pci/controller/dwc/pci-layerscape-ep.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/controller/dwc/pci-layerscape-ep.c b/drivers/pci/controller/dwc/pci-layerscape-ep.c
> index b69621a6513e..74613cee7dae 100644
> --- a/drivers/pci/controller/dwc/pci-layerscape-ep.c
> +++ b/drivers/pci/controller/dwc/pci-layerscape-ep.c
> @@ -122,8 +122,10 @@ static int ls_pcie_ep_interrupt_init(struct ls_pcie_ep *pcie,
>  	if (pcie->irq < 0)
>  		return pcie->irq;
>
> -	ret = devm_request_irq(&pdev->dev, pcie->irq, ls_pcie_ep_event_handler,
> -			       IRQF_SHARED, pdev->name, pcie);
> +	ret = devm_request_threaded_irq(&pdev->dev, pcie->irq, NULL,
> +					ls_pcie_ep_event_handler,
> +					IRQF_SHARED | IRQF_ONESHOT,
> +					pdev->name, pcie);
>  	if (ret) {
>  		dev_err(&pdev->dev, "Can't register PCIe IRQ\n");
>  		return ret;
> --
> 2.43.0
>
>

