Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5621606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 16:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=INqRTZDr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpjPt60gYz3c1C;
	Wed, 16 Dec 2026 03:37:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797352642;
	cv=pass; b=IRvwugrvxucWhV47lT5DMGQKBjzxFCHGP90xzDTmtzKK4oLTn7ctK8IRP68uzAlcxJ4JFFqFqSvTvP4mcddiKW9Wkrp7yzN2nHvvh5BkKH35rKIkyQcGf43R3c31KrtAbN8u2tyxaNV6AEGmd7qhWfCfS5WACNH9+RK5Ks5ZkHoJvvWMTDI9Mk1Z58BVlLkGKU1XXFBfUvejgKl8osw6kBT3b1jlsIqpNOEQ4RzyUl3N71oGa3fByyEyt4BBBKXbg1Lg4FYgpZ3YNT/fF53fAO9VCY7WbFGMYCRiQ4sc/qYPgDiMHOTWxVzUWw2GT6z/cY3xg2SMcagUevUlkWRkuQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797352642; c=relaxed/relaxed;
	bh=3O2eBMUKndwc/fojsykN5o9lYlU3ieuHEHzeJmTDum4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=YRyQrxQ0XESrUtgnMFEwJ40+vqWsMMBu90ETEiyBpSA0F018FTPHJINUXRsByrIhMNuFOMawbTuvgGC3dllmrxFweocFVVvvf1M6rBV54JsUgrKL0uszRVMlNY9QYdhPPCyzp/wDJNl5GDNYbRfSrw98pA/8lF+5yv7xFgFQWo0GNTYscZ1RnnIzEH8kHSELkZzInEumzvbzXsbfURo4iQ/jsWFUhDyZhfalIsWR6dlPctiJ1A5qddkKbTA3ne2BkR+nZ0isOROwgEiUFC15nxY1mdQDmomzJvwa2cD/eZswZy73KYGbnwkiFhB1eFVDGBSKLiMG8aauEBL4gYr8EA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=INqRTZDr; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=ioana.ciornei@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=INqRTZDr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=ioana.ciornei@nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpjPs3hSJz30hq
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 03:37:20 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bm7Lqh0utSwVGo9iKFEHxzbCRr6E0RHr8sUUuE+AIqALtmt0KabfJR2/Pn4Z2w6KQucTQVgfIb/zJXAJ1krou6N9RA5tudxYxRAgw8gZDk82Z3Q7OtseHu2R+CsGslil5AAHa0T3wq1/RpxkflalqZ9k0n0pFulTSjgZ47xtwgrNgG2LB1EPNX5KWDVhINkwRdeFMAlcv3L17BI84yqdrWAXkhYNG/hV+vxXTS2qNZO9isz19/LNY4M0nMhoUXDsAVv0Noto/YORtmrhezZD3sxZK5Aw72NNzftZva4uKzrEBQwOLEjZCAgiSLNWuZu4wiC3oueC9Dv9+WsqReiKEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3O2eBMUKndwc/fojsykN5o9lYlU3ieuHEHzeJmTDum4=;
 b=sAxIB1cEtEodszBhk2d3oghIsXGOB3gw2bDdo4BBwN7nUtwU4eMI2QAGm5wPdD4tpsqrP0sNOsF7kRIw3zkj1tmqMqDsPpKweFrjfcn2xo9poFNCpL8fvKykUTZ2X1JG7z3BDk32kWF+nCzwFAQ0FVAsSVxP1vOSZ5SdmNUeMCq9+CzgbEi6ST9WTUpFTxzKtuxdo6D98SyEQdFifMMucidcf0vCK8euY9Ld/PfKdU97B+sRESPzT/9T8lpWFCWDwL6DFmAxiYjxbrayVoIW+kakwJmDY7bVWmfJm7pw6lM5EndXk4dj3hYKYacVctQBVgVC1s0andDoViKrY84pDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3O2eBMUKndwc/fojsykN5o9lYlU3ieuHEHzeJmTDum4=;
 b=INqRTZDrtC7qDO7RnXLHSPe4RddV3HCM2P2e8SLyukC1asL6hZGKwPaYymNgsSEoMX3nSAnZl9WRd47xy8QgvpWiZl4hnhkH/ctmzd2LJanEUvXc0K+ndQcJr/D18pLehpc41FH+lApZNHynjEjZz3JbflnO7EnCf225gr9AaTc+gUsZgLpuvCWQvU+fshuVynrnxW0AuIp8NOuFe3SySLvO2dWd0Tmq0aOIkTJbRdcfU3GVj29ysTcvUwAxtihhwehx4ZVchaxhYmkxh8ckx21EKLcM5HEP3hig6juwCcaIpTiKD9UYQKrnXC6j1ancJHEiRePKPvGaFxHRb1cq9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from BR0PR04MB755739.eurprd04.prod.outlook.com (2603:10a6:2c8:5c::9)
 by GV4PR04MB206982.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 16:37:01 +0000
Received: from BR0PR04MB755739.eurprd04.prod.outlook.com
 ([fe80::84cb:5d9b:dce:2492]) by BR0PR04MB755739.eurprd04.prod.outlook.com
 ([fe80::84cb:5d9b:dce:2492%4]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 16:37:01 +0000
Date: Tue, 15 Dec 2026 18:36:57 +0200
From: Ioana Ciornei <ioana.ciornei@nxp.com>
To: Josua Mayer <josua@solid-run.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Haiying Wang <haiying.wang@nxp.com>, 
	Stuart Yoder <stuart.yoder@nxp.com>, Roy Pledge <Roy.Pledge@nxp.com>, linux-kernel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] soc: fsl: dpio: Unlink the notification context on
 registration failure
Message-ID: <zkwxokeuu7ggjohospgavaq43lprnvcruzwmh5vyf6d2etca3a@xhrulmducwzc>
References: <20261214-dpio-notify-ctx-unlink-v1-1-7290298d033b@solid-run.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-dpio-notify-ctx-unlink-v1-1-7290298d033b@solid-run.com>
X-ClientProxiedBy: FR2P281CA0029.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::16) To BR0PR04MB755739.eurprd04.prod.outlook.com
 (2603:10a6:2c8:5c::9)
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
X-MS-TrafficTypeDiagnostic: BR0PR04MB755739:EE_|GV4PR04MB206982:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4ef744c7-aa40-464c-a85f-999265ff6e59
request-id: d4f11cf9-bf1a-4420-69b8-08df5ac9a4e1
X-MS-Office365-Filtering-Correlation-Id: d4f11cf9-bf1a-4420-69b8-08df5ac9a4e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|23010399003|1800799024|366016|11063799006|56012099006|7136999003|261009223027099003|18002099003|22082099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|10067099003|27256017;
X-Microsoft-Antispam-Message-Info:
	qsS6GqDeNA0l1i295DuKvBBT17PQTR1cHX+n6GxBA0Zgml649LyoqB2Ef8pmGy0U2n4aY86tfpvsHbYnFoBKegBb1dSmHDKCOA1GGo2Qe8+yz8VxLYxQYdx+zXSGbZN8meehGF1UWrr0uOjjxIEdLeJg3V2CM0S00FiKOTtV9m8dTgu7DHvbTjUM+tR3UiaINDSZq8s3j6BJv2FUy2fhOffYT6wj6VGWGgElvWKioxdd58bV+v2YU5R+emDzCUnMEjRTxkMUQRqO64wfvB28XDokTbMzTi8WgqqRNmffFcc7gzpV978uJpZ+KO7HF5P1rHoc8b58K0ZIzR3/h3Tdb53f6VnNwtZgn7Orku4RNCT1L0DOFfIYJKVl2iNfnH0xwaddNBBqQ0nkKnhsWEclujlbwtsnugifITpPEPsuUcR26ScyGABcTDnA1uPr0g7AW4vzL23F0cWw24u+J/qlyjcI1p2Gs7nt0mPEnDzENAb4AojaHkvG/mUVdRQjiCZ6nsXI2G2D96HkFtiL4MJAKbBP5HkZnDHINxDuB4XO1lBUncyacdOUxZsd33UBW4c93ny0iGPW9rurjnBCEhW4/bPpQypxj+PPKt/QH9cSowsXvvAls5/EF0vz0fkaRDTYTsNwiaBjReQEbP4izJgiTyY4iBlI2A49dtApz8PV1YQvjnZy6m9OnR+OddhncVBgjRsTJgOTld90Fnmp+7RJxXax51Xp+/vaewxrRGBiV4w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(7136999003)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003)(27256017);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NWodfIS+v8on4sRVVUcjrfu15mvFRRxPoBSTiMotCX3T3WvRfNdH5nF2Guku?=
 =?us-ascii?Q?1edfABzElQsAj5TUet9Re724voPx/gqAGDCfiffx3qx3McOFNewt/Ls8q+Zh?=
 =?us-ascii?Q?OeVLzy4hr29WPge/Hw16Y0gwK7FLNT48SL34PKKRfdlFkSo0SHb5CvJzHy00?=
 =?us-ascii?Q?6ZUQKOaNcO+uTLEJbOzdo8fm9P9JvhORT9CocGQRAyv+0W1+mI3rcJPiaRVS?=
 =?us-ascii?Q?AQwVhTJ4EyLDvG8jDQpL7Y1YktLKjPopDy753cZHLPULyjHbJaB1flck3q8x?=
 =?us-ascii?Q?FoRduWnyXeajgG44uIwnmQ4HqgDxIhgFpda7nsUd36NtUPybim0TUFgXLSNB?=
 =?us-ascii?Q?WlUacV0bY90ht7x8OrpQ2xtLNtbstU4o91ruIS5CQaRv4FtKQXv9ELX2s92O?=
 =?us-ascii?Q?d6QvaV5OrScFQDxHnVxFgPbE7GnDfrrp1Nim7bixpiXR0ogddbS9EoLsrjIa?=
 =?us-ascii?Q?nFsObsiyvVWh7Tyrid4QRAPB1bM67ilFAeRDQrxZdjz0EF7Cy591cuIsMSG2?=
 =?us-ascii?Q?OAIz/EtW9ELTPgDASQIjbHL8jp7eZ9v4Sk4SwVv/JWX3rTCGQVKLLp1F1SJb?=
 =?us-ascii?Q?WKtBu+zRCPwWurCAp/GxPADItPhSWy3EnafouYHfIWKZSJaNe37P5LOwEcmd?=
 =?us-ascii?Q?CCH2xH4lCYR8qFnOvu/+euuommLLJT98fpnK+HAM22G9xwL5qID8r2J6U9Aa?=
 =?us-ascii?Q?a1cx/l1+KDqrTmzSuAcq6eS4vriZzsu9Och0/uP8Cx2u7TnI4eV9Plcq8bDV?=
 =?us-ascii?Q?okAuNdP3mrwXocSK7M6fxCRlEYH02V41Mhk0Ebohikl1A7A83cynZHIKF+V7?=
 =?us-ascii?Q?ZFmd7YR9ME3pYJaomXR6FPLSvlv9PlF2Bt/6Gdtm3YucMR5ifPm8sbDT+1oE?=
 =?us-ascii?Q?DVW8xPqH1+sVfRS2xr1hW2uM4pQa8UTI3lrHUUEswqd0+LWJPk7/iwgxcxLA?=
 =?us-ascii?Q?ym8uHuOophN0NhN/3m08MlJgSEBIs4t4IFQ4TcwWcVLgLn4fLR//ek214y2e?=
 =?us-ascii?Q?yZdWVOTFU8cKkihF+ESYkrQnW+LK8zw84yeen/4dCBvfiHKn4BLELKAqSly0?=
 =?us-ascii?Q?PjZmaURIDU5wMYThYZLdsoQf7aUMrasFk/LZv8IvvZidktzJLZUlWSUgkZCy?=
 =?us-ascii?Q?1fumWdginEu2eOzO5ydHrUT5ysoX4lTKhh1LZ1iP/NrcPhVboBqYYIXDBzzd?=
 =?us-ascii?Q?OGcjetXAxpEg019at2RzEWBgLzlOCz4uNhw/xm+Uun3C+XNpEKcqUHmx9b2h?=
 =?us-ascii?Q?31ejdG1dvCS+6C4YwZHhDMiAdarT8WPopvdLdLIvHYXLJanjEWoYSMrBbHc5?=
 =?us-ascii?Q?WpziqnIcrYhm7107kkddFFbkEVwdGVgBEi1GzBNYuq85gX3UUey8sYEq3N+P?=
 =?us-ascii?Q?lPW4QXfOXYEvZppgFGU9atCt57XulJcGEg2Hs1TiELl9oifS2nmYAXSSUOya?=
 =?us-ascii?Q?itV0BricLkn4RnTWyHxOPEjG4sIIqN/T58sCVCz9qBUsbPVD+ia9Pn73gUA5?=
 =?us-ascii?Q?N6ONOv5iHNY/lEJTv4PT2ZGcK2EqCfUB0/kkZYtzDEmZLvdF7spoY2b3iY2+?=
 =?us-ascii?Q?v1CGxcxIU3dyrjV9Oz/teYiLEl0j3Dxv8LuS54WbY6C07nMf5pHyaiuGYRj/?=
 =?us-ascii?Q?rA2aMB01nLokWN+OH5fDNaX2n0RqTpdjDxlCZUOHYQxNJOWFY+rYf5i7P2lf?=
 =?us-ascii?Q?wbZ7ENQl3b4h4DN19NJw4yBQKSj+xNHDdfoqoDXKfmGCK0OHU+vre0vDXgoM?=
 =?us-ascii?Q?A5ijhskG2Q=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4f11cf9-bf1a-4420-69b8-08df5ac9a4e1
X-MS-Exchange-CrossTenant-AuthSource: BR0PR04MB755739.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:37:01.2549
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fFWQnxZNj0jXXeLysf0eX2j4oxKWziFGOkso53A44vVf8dJPR9MHZ4h1UbRJwS9ubmcwV+Z/Ahd/0B9eFD1VFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB206982
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:41:56PM +0100, Josua Mayer wrote:
> dpaa2_io_service_register() adds the notification context to the DPIO's
> list before enabling CDAN generation. If enabling fails, the error is
> returned with the context still on the list. Callers such as
> dpaa2_eth_setup_dpio() then free the channel that embeds the context,
> leaving a dangling list entry that later list operations write through.
> 
> Remove the context from the list when enabling CDAN generation fails.
> 
> Fixes: 780b626323d7 ("bus: fsl-mc: dpio: add the DPAA2 DPIO service interface")
> Assisted-by: LLM
> Signed-off-by: Josua Mayer <josua@solid-run.com>

Reviewed-by: Ioana Ciornei <ioana.ciornei@nxp.com>


