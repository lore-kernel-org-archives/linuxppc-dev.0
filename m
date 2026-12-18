Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AF6606A32E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 15:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gskIyZDl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrWsJ116Gz3bsR;
	Sat, 19 Dec 2026 02:33:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797608036;
	cv=pass; b=kT0ZqZsegXeZhU84hFbO6N7WsoRt+9zTqR82s8htcf+ZtzyMPCvwEYMIv40+rQ8PLUIvZcoyZCOrqGN1/ZeV/WPjFzaHXUDijQX7z2NWg0dTwPG17D+FPh8/YtO88aD0LxcZAHzMPUIyY9VQEmZ9CRHXsNRVq4bng4mHBTgHhtU+UVSVqH/rslvE8HtTU7ejPyu8zmU3o7vKmje5KS7sr4qJWNQpURu6NIoBm0IXgLIJFmI++beZnIcqJx/jsEpo1kmKVuEqPSI1Zief9aErhO/dS2G6rqj8as3EzQ7nSxBOGZF9VX8YctliAPzSn0cGj6kP8YnVSCvWP4eS5t6FTQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797608036; c=relaxed/relaxed;
	bh=FDatZGu3nMfqQevNfteD4ySMf+83KBV4yGFqFNWI/tI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=UAmS2lgsncjqXrX2drspTx4KLmjXytCaq8Tg9z8uaSYgcrWf3b3Iy6sOFcz7vVTyMPUUgCeku1fpLw8uX/Lo2EKKAzaGqcRmibhhPXP36dRg7l+H+sN8IHLw+YVv6vqkpgQQfxyQdjZQ6v0rYjaGfwwBRfziLZIfUX8VwTsNddhnNRgbzrHk6qUSAjhrrdJQDVJhvu7CpAe2GE1oYwyCw4hc9Q/T65Ysko3T9bPZQojRoyruFO/RPZY248hae+x5NN4w0HRFizT8v3c5wYNfWXoFbScaQQBfX+ZI2vpKq4ijH7alyg4+gjBydbeOFyuZEeutJvcv2FviUlKENNu/sQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gskIyZDl; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gskIyZDl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazlp170120005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrWsH06lvz3bW7
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 02:33:54 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oH34SDratTqDzzaxK96W2hDZ3MSkFe40ubY10pTQp+iM0D9qcl1mm3+fqkuNo1wYfBIFjXyclyD7IfbADdNjhAUic3ImjnrvzvE/2lfLrSWNd4KpMAMAo2vsrSQEuPj8snQ2iO320gSxlMzAEJv02IGCWpkE/x4WJ29c06F8rLFFtvfU3UhAKGfXzmWJzYLOKr94CEj111Fa2X8RkLc4AT/kFzzh5Tq+0Ix9w9ykV3kcqaKI2JDHVaFQsv2MPN919zzGZ/T6u4/N20+j8AvR9VqBQN8P5M0QGVxi5k7s/smAAFhoJkc73qMpqDnJuX5fSxULw90RoIs0TpWEYuK1sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FDatZGu3nMfqQevNfteD4ySMf+83KBV4yGFqFNWI/tI=;
 b=x8nZyiRLy4D+j1E0BPOn9AFtNU3soYWschcFssj/qkvmGN3waS//kb0Psd1E2TNwbn6RjjDw9MYFBNFRvrt0FRET+kU3jq4FmXm4acSBunUD/isnLYeGy6N1FyjBFT9MbMwnJS0050fVxvHzJ4offNVN6bEAoeiEdtsoN3wlRoYkZ4wrsOS5pkH2kSJkFBlcBOBCU6/3JtUa/ClgrCcb4JIKBYmbGguhjAYEtnGIEOJCUHd60AI1r4Bp294yjvW1PvAjiby/iS6rnvG8zQjhTXDUR/de81CsQVHI5GTG5AWEXBXTK85aQ4reOUNkeEUsprBB3EJLaiAj/UKil2fPnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FDatZGu3nMfqQevNfteD4ySMf+83KBV4yGFqFNWI/tI=;
 b=gskIyZDlPxYVB3U1j9M1A1a19HEGM7+P1Jz5iT4JTPMoV0nkpG3LChbsgDgrKnVQY2LiPt/lrqZotuohxhUe+wXSAEYyw6Dq3Oa/H/qyE5Ez94JIOWLJcdbMLhlVtPCZ1MY0eUzBs1LqBim382PD2KHluT8hhqDHFmtqdGvzvhCcZeFMFhRZu/HqXnpa0tdONpTIbvxtSgq679D+e1W0x35MHlbEDZOaoPOp4dqLdoNok0Zcj/qBrTnmOm1JrtvDqw7bAy3xh2jcIYb+xNkVGYX25wmsBb7VkdNlp/z6jh1vYBsiq3xEJccgB3pqwwaS3Y9X+2Z/BOLNDxLmGWnd6Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB6976.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 15:33:34 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:33:32 +0000
Date: Fri, 18 Dec 2026 09:33:22 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Lee Jones <lee@kernel.org>, Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>, Roy Zang <roy.zang@nxp.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?B?V2lsY3p5xIY/c2tp?= <kwilczynski@kernel.org>,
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
Message-ID: <ayVSQtew8tCf8rGS@SMW015318>
References: <20261211162734.32596-1-lee@kernel.org>
 <20261211162734.32596-8-lee@kernel.org>
 <axw5eu4o-nfuhqfp@SMW015318>
 <bfmuns2vxe3k4iyv7lpvjz2grw3qhouxt2c5eh3wyakz5udeia@zvf4lji4qvmi>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bfmuns2vxe3k4iyv7lpvjz2grw3qhouxt2c5eh3wyakz5udeia@zvf4lji4qvmi>
X-ClientProxiedBy: PH7PR17CA0013.namprd17.prod.outlook.com
 (2603:10b6:510:324::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB6976:EE_
X-MS-PublicTrafficType: Email
client-request-id: 26f9fd6d-5f00-400a-9c69-0c8ed91c1f3a
request-id: c2e10068-36f9-4be3-b1f1-08df5d1c45de
X-MS-Office365-Filtering-Correlation-Id: c2e10068-36f9-4be3-b1f1-08df5d1c45de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|376014|7416014|261102123227099003|261026121527099003|261021121427099003|261009223027099003|10067099003|4143699003|11063799006|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	V/8d+Z8c/rCp4J0Ce6nIWjKl/yCmtHHqlLWPueNITIIuiEoTZSk3Ep2aQFIX/DZ9hWDyStDW2cne1ZRWN7SRi66strChKascl4xOMv1iGEe6QWuGA6+khSFaXRhTXDFms1gxCmXIo75bonirKJEnqFS3Vv4soBMaHmGza17WofXeWM/T4NwK2s2LvgmFanj1kAzSrF2dl1sMi90af5cDUcDb076POQFwzTpj4ypYx+xDkBJi/ZBgM77e8qHq6A0qJdH0CvXXhFbZEqzXfIG+DPdyXyGAGp9eHBLlydL42vhBGTUwGvp5+UwXaK4BmWXkmQuHgYdj/pNM/p+Wrxhgh5VyCSqeol3Zr7QIwcmZOw3mD51GAt+PWWwP8O6Pu3adfGJYmO5Ikbfsd5TZlSMIWN1DYH6vmIebWDVfu5whEoOtNVEpkY8nTBlfCo+kypJUn7rRP5j93wWOfzRsycx84h+dWp2CMArrmMgTgpfLR0JRg+MdlveMK+Ple7Zl/+aQh+LedGrqBBRRAama4ux4+3wAuAaCFN6Fl07CxOUEwkxLkSGG69na95kvOmiB5kU30nz8ksXSRtuwqDZGlrh0x5MxdBm306I9sZs93t7vtP6S9OX13NyQlUUUjLA6pKbq2YA1UdpoHxPOlSMwJeQeiIF1QlXfO/xfI3++R7Gj/9Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(376014)(7416014)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(10067099003)(4143699003)(11063799006)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JUqgUzqDib2DCIhPat+8jD6Auvdp3VwXv8E+Gvktud4ZYT3DR5M23K72RGIR?=
 =?us-ascii?Q?y/iS7Rryidb9laGkVsd+VXWbFwrar2Avsfqr0eQbSEIdn5tq+xrYoZ4JgLxL?=
 =?us-ascii?Q?giL/rEx9CYumpk03dDta+eRqWdx0/OyxuJKEth/YDo4qz3Mp5peXGRRHFLhR?=
 =?us-ascii?Q?xnkYVuqtVx3sNu5OtjFIjMoPBR5pU0uYixW3fpaDiieY6/oxheZjjvtpbSHV?=
 =?us-ascii?Q?i5j5Ciz5n6vpGkEfqX744+SXZ3+IoSxSTf5zIS8bqhZGqzWDagJOyah1s1gX?=
 =?us-ascii?Q?//sOd0rgFY04cODAIGAvpO4gWmoZuid7ryhnUpURNg8ZB1bPfB+6y23ZhmDA?=
 =?us-ascii?Q?QHMeL9DHOdpYBwGY224UAS2036EoicOjH26QjXjVIx0HxY873sqrGZED27Lz?=
 =?us-ascii?Q?/mbkU5dRWJ0M0hoh+Ejjb+oktA+KazFTU0ahDC4YamhsQ/RkGJUERq0zrUVQ?=
 =?us-ascii?Q?umgwoD3bd6HK95rcVIYxbMcW8ic0D4RT/x+65/JrVzkh2VNnb3YkT3DEV87c?=
 =?us-ascii?Q?pqnfpr+/WXN5nJWP9j/Vpss368IFMGNsMsML/WBHw5sEZSE2G5QVcHbwaH80?=
 =?us-ascii?Q?CHEIxZUROhK0xSdANiVFUaZkNbBXtnTlUA8jFt4PA48lDJrHruoqKa4ii6fT?=
 =?us-ascii?Q?U1BnT/mGuM2wMM7AperqJKBQXrLj8rZDtapRAnYEbTrAwboTxcdUEhKrZiWa?=
 =?us-ascii?Q?+wSPz97no6vVTR/AZHK+vHmhQxKRQbX6+A8dA/wcdZB3D5SvZgslgrQ2zcmq?=
 =?us-ascii?Q?mPbbRJVULYh+/HFCYccctHDGBMfq6JCsur6IufTpTCGuNMrlBW/CG//goGjc?=
 =?us-ascii?Q?AKNpSKFdIwNpUnC0oVv0F8MabV2+gfPY79lWzRWl0QLokqBQale18oGRa27G?=
 =?us-ascii?Q?xfRAZtIaHOIAlBqAuWVN6RiI+vsUumnUBRoMvUogTg5C50H2CxpP3MNAupSI?=
 =?us-ascii?Q?kuEYxQfS8Juw9+RvjKcUa0oBwYsXt5CTHwYAFvrC8XGfHtTM6SgLbe/jNMGX?=
 =?us-ascii?Q?5D5+f0Grp0WD7Dv7X7Ll2Yi+lP3WoQh4WZ0MdnR+wdmo0maHIE52ZNseHcE+?=
 =?us-ascii?Q?NoDvQUu8++OGkRHXceGqu7xi/PX+bBGbN6l51zDiwOvRlTLhq2IRhIHTXWOe?=
 =?us-ascii?Q?Rb3TypKv101+ZvAbOQNf8sjI1nQVR0nPMNPjELDwWwzDymxb8g9DCxDkZiuJ?=
 =?us-ascii?Q?tnseDqZAdaacVJcO6fD+rrVUIoJdEiCk7cXv8mmEfAtw9nRxZxdDhJr7zutL?=
 =?us-ascii?Q?odRDvlcwt9j1UFvBK8JJu6vCe9MC/jiAztviLE2ywjJvmzxr7AOjUeNSLvzI?=
 =?us-ascii?Q?jpfTuwvhZrdZJhoEREigSv81YXpUS0Z7PtggYQpahKH1TsZ/hrKtl6/RqeMs?=
 =?us-ascii?Q?rTa3IOPA6bULXx4+StLvm13PWSADTwpUGuUR3VLmRUtExSmvusKsxjWmzHHi?=
 =?us-ascii?Q?fcFKWMvW6LXbrxEAFyuHhiPGWbCWw+LTG3YQtuWsCR7LWxCIDWP0dBit/d8b?=
 =?us-ascii?Q?BzIdu4v/ykj7B6rgO4aYvswQrG/5d5P8MQwwO4JNo9BrT8jBl/Fib52nwC+t?=
 =?us-ascii?Q?++V5ExvsDTzFLevMzdx1MQFZ3PzI7DRCDg8x6Q8fE3VPfoA/U7+wH0CbO2KT?=
 =?us-ascii?Q?KuyQEnGvVcdPi8KYaKkzJmi6Bb027dlNrg2lgNkPJxKzav+odEA6Hiv4u+Tw?=
 =?us-ascii?Q?Q98TbUX4nekZnmBigeHYrEYoPKSGNDM6Lm+CflhHEZLNLU+NEz0UPVAq9GIC?=
 =?us-ascii?Q?NZgp+Tm/f6cr15jbqnYAElRmcZhEuhq3MHSREWF3ZCbjCTdk4ItJ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2e10068-36f9-4be3-b1f1-08df5d1c45de
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:33:32.4859
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4rIKskjSuBc7bFtvFuiXYNoxeI9HtujbjpstQ9FCNN3XT+XQbxZk7w0LxxrfTaPWDRZ2o9uXgqxiZMR1Qf3oY8q7M1k0a0qzUKaQmXLktmvQ99GC3rH3j2YqHXoUG+vf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB6976
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 04:50:05PM +0200, Ioana Ciornei wrote:
> On Fri, Dec 11, 2026 at 11:57:14AM -0600, Frank Li wrote:
> > On Fri, Dec 11, 2026 at 04:26:16PM +0000, Lee Jones wrote:
> > > ls_pcie_probe() passes arg_count == 1 to
> > > syscon_regmap_lookup_by_phandle_args(), which populates only index[0],
> > > and then assigns pcie->index from the uninitialised stack element
> > > index[1].
> > >
> > > Replace u32 index[2] with a single u32 index and assign pcie->index
> > > from it.
> >
> > Add Ioana, who do
> >
> > commit 4c8c0ffd41d16cf08ccb0d3626beb54adfe5450a
> > Author: Ioana Ciornei <ioana.ciornei@nxp.com>
> > Date:   Thu Mar 27 17:19:49 2025 +0200
> >
> >     PCI: layerscape: Fix arg_count to syscon_regmap_lookup_by_phandle_args()
> >
> >
> > Ioana:
> > 	Do we lock use random value can work?
> >
>
> Frank, the patch that you are referring to only partially fixed the
> issue, it seems. The problem as I was seeing it was that on LS1043A the
> driver didn't even probe successfully. Unfortunately, I didn't see the
> index issue that this patch is fixing since I didn't run any suspend
> scenarios (the only place it's being used).
>
> And I don't think that there is a way in which a random stack value
> could work.

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> Ioana

