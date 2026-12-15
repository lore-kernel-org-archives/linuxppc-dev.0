Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747BD606A331
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=V5dVjriE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWZb67SBz3cQx;
	Tue, 15 Dec 2026 20:14:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326055;
	cv=pass; b=OXJ4KtAROxtQi5Gbm52Xv7+ScW+IUZEBiqurTqH4YRSsdjqRWDctBicyYRDnHjrwWdx1LFOKntzAm+0GswaC4rT/uwey0pyKe5gbnOU3dLIFAqXdb6cHIjmwDsWSAVkVVBM3MYMOkXs4ndThEpeZyCaDfxC8GCKIuxaND42axnUGa6nlm170IX0DUipaiCTqxzurhw1DSYLjmeakGH0HWK0h4ya2yM5SdWWHNqvS2+uUkaUae26BsC0LZ8Z7erWRKGaA9kIoNSHw67sUeggiEp/U4XVlLmm9CJohoBpuTtlGMLoh5XdsvPfa2i6DRDO8cZCIEieQLa/N522PIN/lwA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326055; c=relaxed/relaxed;
	bh=sTxJRvWJ3PtGIEE+XijLFuqNSZjNIjzaIyvSO+PHJvc=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=lTSILTMWSg+IywQj//Xo0YznzhwSr38gVToZHse2Z2LzAad6RU4Bj6F5pPxQhbtjH6hGgu9GEt9Ua8sriOoR3KjpgSl4jp1au00L2KY3j2qSQ+dnvx6t/HKiQadDakLVZaZGuu5b5kt5ogjCMvehdrLq2b9ifJPc1Xtz88EnTykOItT2wExalKHsSQ0nM+0IWPjSbd69WxBBCnS9LKbMRvZscyz0+xyqUyIJboxAqMjRBMzBmIWf8dfaRkhLmJSYwEZrR6EDeySLz5PdhrjC3hdyt18uMwk9lItTkngGUgo/eoaGhjUo61VdDYuLhUg+YWop/IEzUFT+9jX0TSMjrw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=V5dVjriE; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=V5dVjriE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWZZ4PmSz3c8D
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:14:14 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XHyu9GaKS3ra731TjiEDEw94y/8I8kz2xfDWpTmubaHLUhP9hkEbST0BH9Doj4Kec1ZYv2Bh82FpH5VJ8sGBlJKlHY6n4va7W1U9xE81/0Wb0+oG1wFvXLf+EHsE5SH+tO7L6zEdx2ZHy/Hsb+DqXX0kpQL79I19VkoleARFypnHmAj9RtA6C3PREAtmZHEC0dpyG+jA5ygBMLeQKcIHasoQebezZ+z0kO2qMm6jTMLFPNzQldodLzXat0p6EgB59tMPpCzOXUldLyf7Cpt5TG5hMSoJbiGDQnyq1imVApxoWhtR39i9Hcu8YhZkthErYQbGjjKUKvjmJbrBBAJrRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sTxJRvWJ3PtGIEE+XijLFuqNSZjNIjzaIyvSO+PHJvc=;
 b=KP/iX74DgeiEAAbEN342lls6e1M5ae9DaumN0cq/gUPv6JpM/ByPPiiI56XFRi3T6kPGXb+vVT3ttWiRFZ8XT/Lz5aF96Ufb4DM8kRu1G0Ix5zKHa63DExaAVYUcgLkCp4uu7kst5wnoccr7RGCCl5CehWgCWlDOARZ35hun2dGG1xNuM7DiwbdVt4Zag7wPaaFVGxEabkPS8CdOUKfvlDbsmtT/n+NamBGkCT0mYPJbHJ7BNl2K7s6P6DzSQthYe6fWO1DGwYtyYkhYud3Z84H5xpuUu72dcfatkGEAQvQy14OFnuTPEe4jrXk4xcR6VpcUQ19jjds9hUKeopFG3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sTxJRvWJ3PtGIEE+XijLFuqNSZjNIjzaIyvSO+PHJvc=;
 b=V5dVjriEJzpp4suOfgH5T19183v0hKuKDjzX8ObQu00mpkAbID5OoBkFOcMPxTS/uLUvhHAJlYbCv2n5iqG9zHJlG9NYhmDbZ12djWhtBJgm3pa1GCy15kAhqoO6Er1g3F1pylXGUyXT8RE0ZlrFtjkik0QBpAwG+jKzb4rWdJ3jh9CUjgRDmcbiymqeolXX6xhkAkw0ZWdFKls2YA29uc4kMWHsJ1/vTv/wvj9Da6OPiPlCLd4sDOArWl+CrslTqwvHL1fRPXagaqrdbFasKc+RKjmQL6QUnpF+jAE9CfN82IWmXukoHQV+uKf/Y1BGbEQjvAvs5/fSzDRY/gv5/g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DU2PR04MB8775.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:13:59 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:13:59 +0000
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
Subject: [PATCH v4 net-next 07/14] net: enetc: decouple BPT logical config from hardware wire format
Date: Tue, 15 Dec 2026 17:18:24 +0800
Message-Id: <20261215091831.3522881-8-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
References: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0006.apcprd06.prod.outlook.com
 (2603:1096:4:186::19) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DU2PR04MB8775:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3ced3818-f215-4b4c-8636-4df8c174191d
request-id: 04d48aea-6970-4a96-a861-08df5a8bc09f
X-MS-Office365-Filtering-Correlation-Id: 04d48aea-6970-4a96-a861-08df5a8bc09f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|19092799006|22082099003|18002099003|921020|10067099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261102130727099003|261021123027099003|261026140227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	TwDy9USJpRZHjcfAsqfxb/yDlRLhrNaNlf0roQ8KRuRVuQnn6SILEdSVQr5z6IniK9DShADco41AUp8Ecowsevt+vOn2hZPlYvarhDpswNXAFELzGIBxRrOyoD0lLkymHa2/QTMOyfjcUHNunSBFFbRYWzH9Y1pAcon3PqE6utkwmhbNcCsUgaINFdYg5QGiU1PkajZYH7whjLIX6UqU4DtmjE2JS85sckIZOyhPEndUaHNB8FPZBTl+A8sIJFOSYORYtMt/UXzUp+W1rh/jZUT+4xQAZOTovoLLOYDU/ALcDp5fh8Upzm/iuNV5xRNpY/F7wSVvv8HCoPpPmi6t2i0YK9hzq7PAeuQ4d0RtQcJujKJ3KEC6OfCo7qmbuAtV6hD7P1oxgIaACetcrg7ZN0NgJXaXNVhKKVdVL+PC7+9oPG+PsXH9RvCJ4cR+wn0GbfkWaEbdPuCXsn8il+sGYO7X2q67Vz6IAFDHnRDzMR3S01FZxMndZz0D1ly7Ab+F10Un/ElrxwOcBhgEC7Xo6K3o2T4h7mhBVAZ1Pz9TxqSFfwkHE4U2nf20WIP9xe8908ziN3SrvVebhBDdrU8MwkAxYRek0DP68Z86sdPtWCqK/P925gWHHiE7kPdxjjX1xEwVpj1JzS89Z+0ndNGanxQR8VUoxGSARb9HyC/M8iCF2R780VBqsOSBjEaLLnsx+v7UJJQ1I+pxhZIgsOjXSA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102130727099003)(261021123027099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YNnKJb9YQIAbBYR/ayyBvNSsJY8ib9RJn33UkT6xCZHvUlKvA8Gy9uQIaKUs?=
 =?us-ascii?Q?H1TbtPc1s4ywZEOB1Q5lfXYN3IJbqGng92IHbJHfmh0EBelteXxP6FoP02MW?=
 =?us-ascii?Q?b5GRyDEB7NZ6EPPba1tqtASi5l0s2lo4kRqeFzeYLMPzpYQGjv6litatW5OF?=
 =?us-ascii?Q?Y9CJXAUqg0V1T+7AL1WF1ctPKj3z4N+jeRVzHzk/I4uj7u30w7B+PIMVMwNa?=
 =?us-ascii?Q?4BZKkc3loYivO3gtFb26zSBt1F3MNzdQSC3PCyY5ka1GASlNPPZGAH02v2NW?=
 =?us-ascii?Q?tZFuEmIjPjs7PBNfZJCVG+VMh3ONIlycBqUEMsdZkM36ym/sfw6VlloDE06V?=
 =?us-ascii?Q?VU3PM3fHwHMw3ptV80LS6Q6vtruY/UnmejM2Q84fqAQluzBg1VJJSscWWRci?=
 =?us-ascii?Q?+CAfVP57pyNS19QiZ8W5YX8rKwHhdmAFswYLRe80oI9z/awJaX3PTr9sUFqI?=
 =?us-ascii?Q?zUMvbwvUZmwCMUZwo9mw6iSFlOQti8b6owXsnob8wN+KACN/zvGuPP2CkNaJ?=
 =?us-ascii?Q?IFpk3E1QgUshsAbgQ3zviV+esCIkxwfNqxmUPVEBufAzSk8eaRka5gu/+nIY?=
 =?us-ascii?Q?07dxLp1v2fGwBBoLP++DKLwCjHbeD9wFVPWG0lZGzZMRDsiSQFO65oFTkr3q?=
 =?us-ascii?Q?TxnaMRLbShFoiw0zghW5m8bIplU68iQ0khR6Y97hNGfXWsXHYiMrl5S46EPi?=
 =?us-ascii?Q?MgSCjz3vUslIkASAz3pf0a7eJBZP2W1NBVOf+/eY+fjCiT57nYY8fwCe6X6i?=
 =?us-ascii?Q?l3ro7/oVXmLQsW75fDi8sXZKPbsrSJm+f6Y/Pj90SzLHO9qM6L9MktG0STjW?=
 =?us-ascii?Q?KfXzfFcYeYZVWu5INqEppXmB8VE5W4UeoprqGeYDM4VxPhNxsUORtu+fT0f9?=
 =?us-ascii?Q?0lm3vAymwcf0vRLl2kdgLXdsAOgHg/lLPu0mjy1meb63ehFbVJ9EgaQk3p+u?=
 =?us-ascii?Q?HDgPtg3HDHGbCOD1aD3RlutrNE6/gqZXxxaHbwTvAxZxuxsz5pKPBPpAFzpa?=
 =?us-ascii?Q?PFSjHM5KhTFaYqccvJhB77+OuscQaCtOcudCr+1CB1KhUECv1p564Scfe+cE?=
 =?us-ascii?Q?yjVa5MCK7tT+X4DJBdKlrhP4RBxqycUUWPUOT4IPkqsjPH5P47vpAbmBOep1?=
 =?us-ascii?Q?ouRt9dcftk7pOVBLEH7bNGo0hElW8i9ZuNnYTfl1UhV9xHe8ovY3+cLd606h?=
 =?us-ascii?Q?tQDkyu1Fi/08CV4oThJSgvpWayUlqoZYHOnDo3avb9ekybHlw/W4M7Qyo5YU?=
 =?us-ascii?Q?mlv4QuwUZe7m/v+DhzZxq1hqHHRki8zD6HxniqICZ667ktC/za7EplYMnuTa?=
 =?us-ascii?Q?vVf4G3eyMyvDVX+MdyaQUZTFwP/9v37J3kWSaYCypb/eyvOCrfQJepGaJuz0?=
 =?us-ascii?Q?UGs7KvPs7GtQslyhxV+bIrJ3m/I67c/NWbwKVIgX17c+qaRIlBXXBIylrKwm?=
 =?us-ascii?Q?dROHPvbKvYubrOvkMHDwQ2k432SEiNNMdvp40ldJ8RSXS1Rl+R/qMg5jfaqA?=
 =?us-ascii?Q?/0uKAIstmikw7M99lkpaQcDaGEWvJfCYJfpKdr3jN0ktoNoj+P/FccoCtu4V?=
 =?us-ascii?Q?WZftIhzuBrBSDejLkVjKwaS3moSumxFHgjrGAkFlZMq4glVG8/hlpsf3fkiK?=
 =?us-ascii?Q?x9X5D0o91if9IZnKYP979IUi5PFTlA9aw//mXOved/wVJq89E4vP4q43kNQH?=
 =?us-ascii?Q?ltwXhNVZQgJP+A+rL17Q6FEoO1c25ynjbxOWqhUIEoU7x6yWgcN7wIS7jlkr?=
 =?us-ascii?Q?nBBv9PC6kHmvrIM56OiWFOZXUXtoc564yyNwdB0gvMFKeWi2MSUC?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04d48aea-6970-4a96-a861-08df5a8bc09f
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:13:58.9893
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hS68WH+Fs0atFSkotDihhYr8zizJsGUZc/D0JA0Uj0Ed3KVmJkg9VXQAZXeCvExT7ULyMFOWkZtttJMdQsroDJG5nmiBac+e2rwjS798GYKAe+dh/zQBXLTZizzbn4VC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8775
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement BPT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
bpt_cfge_data and struct bpt_bpse_data are the hardware CFGE and BPSE
structures, so callers must know the wire format and open-code
endianness conversions. This interface is hard to extend: once a new
version changes the buffer layout or size, updating the callers becomes
cumbersome.

Add a version-agnostic struct bpt_entry_data that uses native CPU types
and also carries the entry ID, and move the wire structures into
ntmp_private.h to keep them internal to the NTMP layer. Add a struct
ntmp_tbl_ops instance holding the buffer size and a pack() callback, and
select it via ntmp_get_bpt_ops(), following the other NTMP tables.

Reshape the BPT interface around the logical config.
ntmp_bpt_update_entry() now takes a struct bpt_entry_data pointer instead
of an entry ID and a separate cfge pointer, and the driver caches struct
bpt_entry_data.

A future version can then be added within the NTMP layer by providing
its wire structures, pack helper and ops instance. Callers may still
need small adjustments, but they no longer deal with the wire format or
endianness.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              | 34 ++++++-----
 drivers/net/dsa/netc/netc_switch.h            |  2 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 59 +++++++++++++++----
 .../ethernet/freescale/enetc/ntmp_private.h   | 20 +++++++
 include/linux/fsl/ntmp.h                      | 30 ++++------
 5 files changed, 100 insertions(+), 45 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 1ac6ec0087aa0..c8c653b23d63e 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -958,10 +958,11 @@ static int netc_switch_bpt_default_config(struct netc_switch *priv)
 
 	/* Initialize the maximum threshold of each buffer pool entry */
 	for (int i = 0; i < priv->num_bp; i++) {
-		struct bpt_cfge_data *cfge = &priv->bpt_list[i];
+		struct bpt_entry_data *entry = &priv->bpt_list[i];
 
-		cfge->max_thresh = cpu_to_le16(NETC_BP_THRESH);
-		err = ntmp_bpt_update_entry(&priv->ntmp, i, cfge);
+		entry->entry_id = i;
+		entry->max_thresh = NETC_BP_THRESH;
+		err = ntmp_bpt_update_entry(&priv->ntmp, entry);
 		if (err)
 			goto free_bpt_list;
 	}
@@ -2395,24 +2396,25 @@ static void netc_port_set_tx_pause(struct netc_port *np, bool tx_pause)
 
 	num_bp = priv->num_bp / priv->info->num_ports;
 	for (i = 0, j = port * num_bp; i < num_bp; i++, j++) {
-		struct bpt_cfge_data *cfge = &priv->bpt_list[j];
-		struct bpt_cfge_data old_cfge = *cfge;
+		struct bpt_entry_data *entry = &priv->bpt_list[j];
+		struct bpt_entry_data old_entry = *entry;
 
 		if (tx_pause) {
-			cfge->fc_on_thresh = cpu_to_le16(NETC_FC_THRESH_ON);
-			cfge->fc_off_thresh = cpu_to_le16(NETC_FC_THRESH_OFF);
-			cfge->fccfg_sbpen = FIELD_PREP(BPT_FC_CFG,
-						       BPT_FC_CFG_EN_BPFC);
-			cfge->fc_ports = cpu_to_le32(BIT(port));
+			entry->fc_on_thresh = NETC_FC_THRESH_ON;
+			entry->fc_off_thresh = NETC_FC_THRESH_OFF;
+			entry->fccfg_sbpen = FIELD_PREP(BPT_FC_CFG,
+							BPT_FC_CFG_EN_BPFC);
+			entry->fc_ports = BIT(port);
 		} else {
-			cfge->fc_on_thresh = cpu_to_le16(0);
-			cfge->fc_off_thresh = cpu_to_le16(0);
-			cfge->fccfg_sbpen = 0;
-			cfge->fc_ports = cpu_to_le32(0);
+			entry->fc_on_thresh = 0;
+			entry->fc_off_thresh = 0;
+			entry->fccfg_sbpen = 0;
+			entry->fc_ports = 0;
 		}
 
-		if (ntmp_bpt_update_entry(&priv->ntmp, j, cfge)) {
-			*cfge = old_cfge;
+		entry->entry_id = j;
+		if (ntmp_bpt_update_entry(&priv->ntmp, entry)) {
+			*entry = old_entry;
 			dev_warn(priv->dev,
 				 "Failed to %s TX pause of buffer pool %d (swp%d)\n",
 				 tx_pause ? "enable" : "disable", j, port);
diff --git a/drivers/net/dsa/netc/netc_switch.h b/drivers/net/dsa/netc/netc_switch.h
index c61d3e3a366a0..f0a370dbcffca 100644
--- a/drivers/net/dsa/netc/netc_switch.h
+++ b/drivers/net/dsa/netc/netc_switch.h
@@ -178,7 +178,7 @@ struct netc_switch {
 	u32 htmcapr_num_words;
 	u32 num_bp;
 
-	struct bpt_cfge_data *bpt_list;
+	struct bpt_entry_data *bpt_list;
 	struct pci_dev *tmr_dev; /* The PTP Timer PCI device */
 };
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 5ecd47f54511d..1a33d88a94876 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -608,6 +608,38 @@ static const struct ntmp_tbl_ops *ntmp_get_ett_ops(u8 version)
 	}
 }
 
+static void ntmp_bpt_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct bpt_entry_data *_entry = entry;
+	struct bpt_req_update *req = buf;
+	struct bpt_cfge_data *cfge;
+
+	cfge = &req->cfge;
+	cfge->fccfg_sbpen = _entry->fccfg_sbpen;
+	cfge->pfc_vector = _entry->pfc_vector;
+	cfge->max_thresh = cpu_to_le16(_entry->max_thresh);
+	cfge->fc_on_thresh = cpu_to_le16(_entry->fc_on_thresh);
+	cfge->fc_off_thresh = cpu_to_le16(_entry->fc_off_thresh);
+	cfge->sbp_thresh = cpu_to_le16(_entry->sbp_thresh);
+	cfge->sbp_eid = cpu_to_le32(_entry->sbp_eid);
+	cfge->fc_ports = cpu_to_le32(_entry->fc_ports);
+}
+
+static const struct ntmp_tbl_ops bpt_ops_v0 = {
+	.req_ua_len = sizeof(struct bpt_req_update),
+	.pack = ntmp_bpt_pack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_bpt_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &bpt_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -1580,17 +1612,23 @@ int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id)
 }
 EXPORT_SYMBOL_GPL(ntmp_ect_update_entry);
 
-int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct bpt_cfge_data *cfge)
+int ntmp_bpt_update_entry(struct ntmp_user *user,
+			  const struct bpt_entry_data *entry)
 {
-	struct bpt_req_update *req;
+	u8 version = user->tbl_ver[NTMP_BPT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	int err;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_bpt_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
@@ -1598,10 +1636,10 @@ int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
 	 * which is maintained by the hardware. The BPSE_DATA is not present in
 	 * the request data for 'Update' operation.
 	 */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_BPT_ID], 0,
-			  NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU, entry_id);
-	req->cfge = *cfge;
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
+	ntmp_fill_crd_eid(buf, version, 0, NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU,
+			  entry->entry_id);
+	ops->pack(entry, buf, 0);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(ops->req_ua_len, 0),
 			      NTMP_BPT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
@@ -1609,7 +1647,8 @@ int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_BPT_ID), entry_id, ERR_PTR(err));
+			ntmp_table_name(NTMP_BPT_ID), entry->entry_id,
+			ERR_PTR(err));
 
 	ntmp_unlock_cbdr(cbdr);
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index 710ab88560c7d..c356060a17bb9 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -350,6 +350,26 @@ struct ett_req_ua {
 	struct ett_cfge_data cfge;
 };
 
+/* Buffer Pool Table Statistics Element Data */
+struct bpt_bpse_data {
+	__le32 amount_used;
+	__le32 amount_used_hwm;
+	u8 bpd_fc_state;
+} __packed;
+
+/* Buffer Pool Table Configuration Element Data */
+struct bpt_cfge_data {
+	u8 fccfg_sbpen;
+	u8 pfc_vector;
+	__le16 max_thresh;
+	__le16 fc_on_thresh;
+	__le16 fc_off_thresh;
+	__le16 sbp_thresh;
+	__le16 resv;
+	__le32 sbp_eid;
+	__le32 fc_ports;
+};
+
 /* Buffer Pool Table Request Data Buffer Format of Update action */
 struct bpt_req_update {
 	struct ntmp_req_by_eid rbe;
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 23a612ec0b969..8ed18d83b669b 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -242,26 +242,20 @@ struct ett_entry_data {
 	u32 esqa_tgt_eid;
 };
 
-struct bpt_bpse_data {
-	__le32 amount_used;
-	__le32 amount_used_hwm;
-	u8 bpd_fc_state;
-#define BPT_FC_STATE		BIT(0)
-#define BPT_BPD			BIT(1)
-} __packed;
-
-struct bpt_cfge_data {
+struct bpt_entry_data {
+	u32 entry_id;
+
+	/* CFGE_DATA */
 	u8 fccfg_sbpen;
 #define BPT_FC_CFG		GENMASK(2, 1)
 #define  BPT_FC_CFG_EN_BPFC	1
 	u8 pfc_vector;
-	__le16 max_thresh;
-	__le16 fc_on_thresh;
-	__le16 fc_off_thresh;
-	__le16 sbp_thresh;
-	__le16 resv;
-	__le32 sbp_eid;
-	__le32 fc_ports;
+	u16 max_thresh;
+	u16 fc_on_thresh;
+	u16 fc_off_thresh;
+	u16 sbp_thresh;
+	u32 sbp_eid;
+	u32 fc_ports;
 };
 
 union ntmp_fmt_eid {
@@ -319,8 +313,8 @@ int ntmp_ett_update_entry(struct ntmp_user *user,
 			  const struct ett_entry_data *entry);
 int ntmp_ett_delete_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id);
-int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct bpt_cfge_data *cfge);
+int ntmp_bpt_update_entry(struct ntmp_user *user,
+			  const struct bpt_entry_data *entry);
 #else
 static inline int ntmp_init_cbdr(struct netc_cbdr *cbdr, struct device *dev,
 				 const struct netc_cbdr_regs *regs)
-- 
2.34.1


