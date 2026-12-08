Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D74606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eThLWCuM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkH8k6wCWz2xSF;
	Tue, 08 Dec 2026 22:40:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20f::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796719994;
	cv=pass; b=C9UIFAENJUsX2k6i5Aj8IpzqIA81sgrU1i2T+pnb2Ufo8lCKOuOstEZm+fSbII1rUx+P8qRPKoafT+RE/bDcYq4ShD7yFsTaHuUQYUNRbjol4890HXncPSh4nHN58cuR0uFgn3sgdKZ+M1aMowP6p/G0BXG0EmaRHzv4H5oUfRoWOyDqPwdEjIYZDrlRZWY0exGG1OZa9MchuihlG/sJTaeLgk36SqhiS4SJ7BUl2F8otuOcGAejjjszr1uUSH3dj8yx/MfQMDVm5o8Gynikqnx6rChb+GXjuXzJh1/QsV6GxFbl/LNasYX/ABo1XGl69aDr+2zLilkCaQe3vs6seA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796719994; c=relaxed/relaxed;
	bh=CGdiSSk8RfhMq5cBoJdEmM1yTQG/D61yfPgY7h4b7/M=;
	h=Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Jnsn483C6L2JmItR0our8sdeOo37fipr4C72L4blTVmZTeQhNrsxTRgZ9b8FFAkFwF7lc+JRBUG4f3yj0MZPDKv/kq4l8Pdk1AKoJ2rsgP6b1FUAWFJBIdysYhgiNkr78NCJodWovIUC57AkaqRZdamxmf3VbVB7YKP06LDucCRPlFP7hqQ1MGDh2WSCgQZgvIEOd8s0Elqw3DVPYiWmjBll2XJx9o+03B9+6MLQTzPdpYJy4i+WYWXTxlj0CdCmTefoPKdvPqV7DZ7eUp3ApJg+L6SDtAdhaaZdPiw97oDyUW5J/3nS+zYkv5R+zVBYQ/bs1l0wB74k8jmE8+UGzg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=foss.st.com; dkim=pass (2048-bit key; unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eThLWCuM; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=alain.volmat@foss.st.com; receiver=lists.ozlabs.org) smtp.mailfrom=foss.st.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=eThLWCuM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=foss.st.com (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=alain.volmat@foss.st.com; receiver=lists.ozlabs.org)
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20f::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkCRW3jqSz2xGr;
	Tue, 08 Dec 2026 19:53:10 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wN4HdcLO0YDUEyOsrv4ii3JHvvcRhMO7wZpTjWL3AmsBTqBCgISH++BsRSBncTQGn1XL9+nTTwyHS1036gNkgsWlD47Lphxa2+XAvy1RP6Jv4d0VSHXW+w0p0OqQQQGrBRohg/4GCSgF80wkv7uXMSdlaChMNFBLgkHomsRPP2649zT3iU6FlBKG75DFjh5ahy6NpyO9w1T7fEVM9KVacYJKhNw+K/nrECPSWPzimc2tYpsMb2/VCxe6PS/yXhjlzHmbGDlg9sNRSKeVmJmEAwrrqLgDA3b5TvLm58G5WiEfk7fYSQoCJgs0mZYA6ubDKQ7TI8QPdKGt0cwt1nWOww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CGdiSSk8RfhMq5cBoJdEmM1yTQG/D61yfPgY7h4b7/M=;
 b=GTtkjFgnomyEo/SZOU/9InIza+7OEpixlyaZDwPlo5z+QCxYtsyOEWXKhCZTQrhNHyc1i0JYXl+iCiW+Fq5Cr480Vy+gPTOo55YaAwmn+1bKD+JzGaUL44yhZS6nQEbb1BSqMbbxfowh7ihKugIlSgbuVmlFInY5cvbDEnuOwyW15Y5dxNwcnmQEKGOXDhJSnr2/KlTUuOQSK6AkidMxpy94fzSaVFR6AR1lSTUWAyJK75wBaFthYf0c+eMjzv22QUksIo4eo4yzzqN1FBcIz/Lok+0tx7q4VqGcO0CGKj3IVxaBLSPrYPNjLDicm9fOaOULI6+fQ5hDZU68yM9bQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CGdiSSk8RfhMq5cBoJdEmM1yTQG/D61yfPgY7h4b7/M=;
 b=eThLWCuMnPimV6151IKGTsxo5oAajoj1ZR34yLaKSJBiUmau2o3JhzUIhGOZrvonZYfkSxY8gv/IIhJwgjV9BhNgckc68UuBApOBBo3heoPGnumDw3b3o+80Wc8ybJK7Fb68FlmXZw+PrJsK6kvfH806Vs62ieXB0AOrM+H2STHPEKnKrJxFhgwvj+A84jvICe7rezJ4zThnJ1iJ3h74a9NQVBynjWDC9NRZnSqBotbABVA6lKwW8kn9M6zsfMyGwy/CFBx14/hoO1o4QvR2inDS7MRo5rN5odljfa8Jn4frovFS96vjpXJ0PSBe8wrwxIBIojPA1/+X7rGVkHyQKw==
Received: from PAYP264CA0033.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:11f::20)
 by DU6PR10MB275479.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:505::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 08:52:50 +0000
Received: from MI3PEPF00008557.eurprd05.prod.outlook.com
 (2603:10a6:102:11f:cafe::72) by PAYP264CA0033.outlook.office365.com
 (2603:10a6:102:11f::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 08:52:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008557.mail.protection.outlook.com (10.167.240.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 08:52:49 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 09:54:11 +0100
Received: from gnbcxd0016.gnb.st.com.gnb.st.com (10.130.77.119) by
 STKDAG1NODE2.st.com (10.75.128.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 09:52:47 +0100
Date: Tue, 8 Dec 2026 09:52:41 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
CC: Ajay Neeli <ajay.neeli@amd.com>, Uwe
 =?iso-8859-1?Q?Kleine-K=F6nig_=28The_Capable_Hub=29?=
	<u.kleine-koenig@baylibre.com>, Christian Marangi <ansuelsmth@gmail.com>,
	Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>, "Andi
 Shyti" <andi.shyti@kernel.org>, Abdurrahman Hussain <abdurrahman@nexthop.ai>,
	<linux-i2c@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-mips@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<imx@lists.linux.dev>, <openbmc@lists.ozlabs.org>,
	<linux-omap@vger.kernel.org>, <linux-rockchip@lists.infradead.org>,
	<linux-samsung-soc@vger.kernel.org>, <linux-renesas-soc@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, Codrin Ciubotariu
	<codrin.ciubotariu@microchip.com>, Nicolas Ferre
	<nicolas.ferre@microchip.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Michal Simek <michal.simek@amd.com>, Thomas Richard
	<thomas.richard@bootlin.com>, Jochen Friedrich <jochen@scram.de>, "Bartosz
 Golaszewski" <brgl@kernel.org>, Heikki Krogerus
	<heikki.krogerus@linux.intel.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>,
	Bin Du <bin.du@amd.com>, Paul Cercueil <paul@crapouillou.net>, Stefan Roese
	<sr@denx.de>, Matthias Brugger <matthias.bgg@gmail.com>, "AngeloGioacchino
 Del Regno" <angelogioacchino.delregno@collabora.com>, Frank Li
	<Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel
 Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, Andrew
 Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>,
	"Tomer Maimon" <tmaimon77@gmail.com>, Tali Perry <tali.perry1@gmail.com>,
	"Patrick Venture" <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>, Peter Korsgaard
	<peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>, Aaro Koskinen
	<aaro.koskinen@iki.fi>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony
 Lindgren <tony@atomide.com>, Andreas Kemnade <andreas@kemnade.info>, Kevin
 Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, Vignesh R
	<vigneshr@ti.com>, Heiko Stuebner <heiko@sntech.de>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
	Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
Message-ID: <axfFWf2EXPcgUnB6@gnbcxd0016.gnb.st.com.gnb.st.com>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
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
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
X-Disclaimer: ce message est personnel / this message is private
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008557:EE_|DU6PR10MB275479:EE_
X-MS-Office365-Filtering-Correlation-Id: d50895af-c9b7-4635-3673-08df5508a30a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|82310400026|36860700016|23010399003|11063799006|261009221227099003|261009223327099003|261009221727099003|261009223027099003|261009220027099003|22082099003|18002099003|56012099006|261022105027099003|261028144727099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tZhNDxANf+FWFZrY0DISIUXkM/nNZWbDxMb+7Es/gIvtexpl16/nSuWxLTWZQwla6IcR7EAS71nKTpKWR4G8Tr4LNKmfcgUtDgyebTqqGfrS1kfoGHx9ZHBqWgRXBaPmfWFEleYirOdMZzgmKZNTFvjMwdOB6ScVYsSmlqREFUl5jR5aOhVD581AJrVNMeyWXhKlZHLD+oPLDRDaa4nhELw3XD1KZMsBzrc+Oc4TBJ9QpFuzHpCcCNW1+x6GVkBkTeqalfTf9UMVYNoKoKTeaDeU6O85qJNRC8KwUZOKUhSnRGb0WnRR8vxWXh0UIrh/BlWzzCdPWObbxjLCRJsQZMsvkitKapxYRS251qedEuF94eheksadgrjtXY9dFcptbDSQjg7dzZykbTtXo4GCN2qNSiHV1q65FrKzifvJL2RdWVzFhro92HUWA1A8sgYCKth+WCVC2RQ/fbWAhlHWfGASRtpkLrfRWujcv1gQJJA41T4uuyQFGfUdozg/OGqjhwWSO3T9MowuEUZFor6FrazWHMIbt/rU65bEbB9/wvEAjG1/XZDh5DXT5idJUNR4xfGiQr1DcR7BiU3a37NIXCuzXtXUrstvGxZDEkfxGAq8NI7hrvkT24Ek7ON5RMP7M1ro7IltaI1ene55paXmDhfQS73ynMYFeQGuA+/2yEXz4DljaJpviszPt1yqJpeqqUDefWsf/SyX6hYgUfpzzQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(11063799006)(261009221227099003)(261009223327099003)(261009221727099003)(261009223027099003)(261009220027099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ALIhSgA2WoBXb/fkorJaMRmsxXGK+qOe4i28FuZPplwe/ZcI8m2e8zTF80iiTG1w5N1TJs7mf9Aljj+LDBPSrLqhwmiCKv2MmvZ6ihHf63VLNMkgU/ZevQX1qdSQOy1PQSqVRALfVbaIH6h3YREcadNDJ6qGTBe7q33JnwA7+IpwGG6nKKyQPmcM+lqthCvrRsPv67Mmq7M7mmrPyR/o/OWMYvuIVlv65HoTOcLmNuHnbQz6R0Nfln3t7v+wAkXVED9skMVIceuC8wrn8hItg3RBw+ngZcuB0ItzEeJrmTmR8j7q1UmDauKTLp8Oq+G7D8DgeIlzvV5sI+QQChee0T9K6cAOzVsX5A8fx++oz1hct6L6BxrC1TlCefwVIhbU+gajDGrkrYdR8sM5OvtS0J++QpCV0aFuiL5wYX6lzucc1YxtVzd0cvcWAeKnwwzP
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:52:49.2781
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d50895af-c9b7-4635-3673-08df5508a30a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008557.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU6PR10MB275479
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the fix.

On Mon, Dec 07, 2026 at 06:46:35PM +0100, Andy Shevchenko wrote:
> The drivers may use predefined constants where it is appropriate.
> Some of them are already using these under slightly different names.
> We will convert them later to use newly introduced defines.
> 
> While at it, replace the kernel.h with units.h.
> 
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> ---
>  drivers/i2c/busses/i2c-altera.c            |  4 ++--
>  drivers/i2c/busses/i2c-at91-master.c       |  5 +++--
>  drivers/i2c/busses/i2c-axxia.c             |  4 ++--
>  drivers/i2c/busses/i2c-cadence.c           |  5 +++--
>  drivers/i2c/busses/i2c-cgbc.c              | 21 ++++++++++----------
>  drivers/i2c/busses/i2c-cpm.c               |  4 ++--
>  drivers/i2c/busses/i2c-davinci.c           | 12 +++++------
>  drivers/i2c/busses/i2c-designware-amdisp.c |  5 +++--
>  drivers/i2c/busses/i2c-designware-pcidrv.c |  8 ++++----
>  drivers/i2c/busses/i2c-eg20t.c             |  6 +++---
>  drivers/i2c/busses/i2c-img-scb.c           | 14 ++++++-------
>  drivers/i2c/busses/i2c-jz4780.c            |  4 ++--
>  drivers/i2c/busses/i2c-mt7621.c            |  3 ++-
>  drivers/i2c/busses/i2c-mxs.c               | 23 +++++++++++-----------
>  drivers/i2c/busses/i2c-npcm7xx.c           |  6 +++---
>  drivers/i2c/busses/i2c-ocores.c            | 14 ++++++-------
>  drivers/i2c/busses/i2c-omap.c              |  3 ++-
>  drivers/i2c/busses/i2c-rk3x.c              | 18 ++++++++---------
>  drivers/i2c/busses/i2c-s3c2410.c           |  6 +++---
>  drivers/i2c/busses/i2c-sh7760.c            |  5 +++--
>  drivers/i2c/busses/i2c-sh_mobile.c         |  6 +++---
>  drivers/i2c/busses/i2c-stm32f4.c           |  6 +++---

Reviewed-by: Alain Volmat <alain.volmat@foss.st.com> #stm32f4

Regards,
Alain

