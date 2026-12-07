Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7D3606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rtSXNk0M
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZ1C4Ytpz3bc6;
	Mon, 07 Dec 2026 18:46:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796629599;
	cv=pass; b=HGR/fwkPxTQsEDpn1rZ5kEAvFYtCBFJ9Zdwvu0ig3erkZVSR7c5CFZzBJ/s+a/jHGx/wmsbHjZhnLsntyFYlF23ztJy3KEOoO+YXlwOMp4PQf3deDvu0zGcWy2h+1P5EYEQ05Bc6SnDuP6wUquDH4TOgMbPSpnZrp4hV3G3IcwCfhnm4HLnwV7AZLA/je2bYWMJ4BpRf3hxTCt34IYVQpWi21pcVVjja+Df90VZ3NqnJJr5MdpyRD3Wun+gdaXBKMFYiZbHkvHB3Xo3lgAStihyIbLTHM9xtY+jV0aKz0dKpchLBMg556b4TGUMuahBoUih17O0S9smqNVfB18hutQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796629599; c=relaxed/relaxed;
	bh=Lyb2TTg7HOQ+jnPq1TSX3IgUmhI8SW6EzfXQI3V11Ec=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=eYrene7gwei03ssKq1XeJ7fRCAJX/8LnmlSTDduqayPk2WHLNHbzfwwtxJxp3qQM7K+228ZQugy3+lSmvHsmvtBL/ViNcorXsQcByLzYp7sNQasRc19irk4GKr0549/S1UObk9CyJ9XthOhUHYASB1yfGpkm7U2cmRfz1r+NTeTu79tPeaBLHzQtjk6W8mNOpm47abd0v/8Twr70g8OLYrpkoQVJrGgfTbMeNKhx4Xf1THr/rzQYkkKKWy+s1MMXCnOMY03Kw+igpimn7YuzENVVS/INN14BCQMzoZpYr2xI2UaSf8RzZzB1N2trZPnxNFLEnW7VIvq+P6fHAcNReQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rtSXNk0M; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rtSXNk0M;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZ1B0lF0z2yQl
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:46:38 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qmi9tCx8+fQ66Gixz9UJo8cNgiodxt+X3pOUgttuy76h4k5PoAWE981OoH66TQV3RJH3wZIyLyktMDofqLLXU3gGqjlR+k1G/kRowFdiw5H0Y9hNWNRW+BXQZsT5n8ZMEk7K8UdF/4LlPkCFhjtkdueaehchfJsUpxc+Gjsj6u1E+T1thVDoWTo93gJTIOpCjExdG0iE5lTCbJvEB67VKchXQ97QMO5us5gY8V2iRrrvxds3FsA/aAS2BfQ05JRRBkTcP3hTlnZ0KMjqBbO10CI17aBGxEQ1nmkZ7+EddV1ioPPWjPFBAgJjatFe9oKzLQPx18mgXcfVU0sC5+Nssw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lyb2TTg7HOQ+jnPq1TSX3IgUmhI8SW6EzfXQI3V11Ec=;
 b=c+h5m47Bobj1FXDWEYykBLMgFwz8vi64p40cYAv54/U5vfY6diKAUIMmKVGDNHe16YTCvKjnaCkjF7Eh16+9D1JJSCf6NbHumIswXU0wNihCIvKe0UcX1QWswlb8Pd8Dx7S1irn8PdNEXMBBvNx5fq/vaLTV0cHtqv7YjG/qRTpG66acXwKoHnYVpAcjf623a6ILff1dZyuv25v+c/AVY4oZ10Hj6rkRT8qP6qTGa6r7fzBbjDnmacBRKo0WpjWtd+lIfaxz0+b0njhCfT79qQp9W6vsgG3tB/j5kq58WvqJ4cmFytUQFPE0MtV6YE3k/xOGI2LbZ7aCoLdpQfDvBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lyb2TTg7HOQ+jnPq1TSX3IgUmhI8SW6EzfXQI3V11Ec=;
 b=rtSXNk0MgyGGqjJ3RYgXEsKSU7MO6uY3Wcynn9O3RvEgjmLFvESl1NBplA7+Kb+Cl84A/ZcJ6Tw1j2mNDVcmkS4f9JQBLSe2YpLGmflkJYbvTnDyGzuW6h+n1GZWxLI2388SKB6nYomuEpsq919xsi4KRaUAl0poPC6GWTF/akVCgq6uffwgj9i4xPW+kz5exIKQu93oeMFYHxuJZtUCiJL4SnltBnLSPexuDdtxNxEnHbTOY9447dOXp0X/jQI2Ml79Fu8pNbG9MKl30uR0kK6H4YYlvTP2v4Q4bkJSAHcngDgduQjVL2987NdctBsU1LTxYx92MUOadn7Rd1aEuA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by DU2PR04MB8774.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 07:46:21 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:46:21 +0000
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
Subject: [PATCH v2 net-next 03/14] net: enetc: decouple IPFT logical config from hardware wire format
Date: Mon,  7 Dec 2026 15:50:56 +0800
Message-Id: <20261207075107.1711731-4-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0016.apcprd04.prod.outlook.com
 (2603:1096:4:197::7) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|DU2PR04MB8774:EE_
X-MS-PublicTrafficType: Email
client-request-id: aeab97e8-cd65-44b3-8ae0-39036852298b
request-id: c35f1c1d-e72d-478f-ccfb-08df54362f46
X-MS-Office365-Filtering-Correlation-Id: c35f1c1d-e72d-478f-ccfb-08df54362f46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|7416014|23010399003|366016|11063799006|6133799003|22082099003|18002099003|3023799007|921020|10067099003|261021135927099003|56012099006|261021133027099003|261028144727099003|261021123027099003|261102130727099003|261102123227099003|261026135527099003|261026140227099003|261022105027099003|261026121527099003|261022115727099003|261021121427099003|261021130227099003|261022075727099003|261026130827099003|261022113327099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	ae6Vwm/XXHRz+5GrDN0rlP6ikCgsWJ+RoksE15MmR1VWiNX8MOWhmj7pFy9nPoFbzpLg8qlNxq6KMP4L6AJfr3sElsdYGrMNKes9QNojBLPlFI6jGFCpv4xVVHTGINnciQewAlF4CNJiNIez7VDM6tGSXY1qPj+qWRv7lwD4r1343j0BoB/uk+WU36/J2U7GxT/4pyOHuEaM599iCn8CGcKaJO9OKTiUaw8bTHgM0QGeNok8Ifi0DtlbpcqmGAQxvvcarx4O5J+zB6WDTPAKc8mitTfBhUWjyrfisslxhZU2S1TqBFMtCrc98Z3EPWWv6BxFtAElMG4zDPx9NAhtaaLKbimrKpm1quBY1IgBUDGSUGLA2Tl0iB/86259LI9xDUuo5bCQZp5EzoHqRonct+lW72mNVMdtyywpgW8aVir5xZ8HhM5SFFSBc2xKnSw6Nqb6oTSjawFdgpi8uLSaMDTvF24qPbjEOQUJNfFF2cSteLOAQGe663OjuOTPKrtUazr4hOprqufS3kSLE7YcSnYFduAawlMiM/6wp0H8KRwEb6xWspxd/EIs16DBn4yyGGckU9WuYDu+4P5wWpgUp4VJx/mOIqi8rIEb5vejFEWKRD0SOwixqTEpePAj/dudZL35d7+Ixoxs39Jrx+oThbmWXd8YP1RJIMTHniQhcPPC+hfikUDTSpTrwbyHKv/NirsGUk+PiV1HqHZOw+R2lg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(7416014)(23010399003)(366016)(11063799006)(6133799003)(22082099003)(18002099003)(3023799007)(921020)(10067099003)(261021135927099003)(56012099006)(261021133027099003)(261028144727099003)(261021123027099003)(261102130727099003)(261102123227099003)(261026135527099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022115727099003)(261021121427099003)(261021130227099003)(261022075727099003)(261026130827099003)(261022113327099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3pACUZQZLFvv+RlChbmq3yW1penttT7S/PGuYR6EMBfSnZ5QwTCiDsWTUzEd?=
 =?us-ascii?Q?fodX+eSmQsUuZeJ8jJFSLIvLaYklG1HM0HPLt0MwgOJv+1ITrBekGfmYA3/M?=
 =?us-ascii?Q?irh4XS0BnXUXokXYfQvvrtAPsVlOl4OZFYplL2XCe1iUf7VLxfgswTQh1Nia?=
 =?us-ascii?Q?MRbyFPOEngIEmO7VoHU5fS433/w0n45mnFjuawl+U4jm2MpYqfQM8+jg/5jP?=
 =?us-ascii?Q?a/P2oMArXmrnL1ipHVhcs8WrbCxLrTxY1KT7AVqkIqznZciTrKIhI37OFf7c?=
 =?us-ascii?Q?bxRw3aKydVL3ACk/pxOeCT33qV0F8JryvvijArK2d5ulskWyMqvK1HfzdLJ+?=
 =?us-ascii?Q?Bis18m8sA2gps0WjsNbkp1Aw7wVIaCFwm2akLTfESRueRaCMkm9xWnNw9/+V?=
 =?us-ascii?Q?u/QtFAWXZxyR0TXWpNr5i33TQVg1ZGoNZbZAZAw6wR68+lehdkUEp1CmLOg2?=
 =?us-ascii?Q?EP2P5ZQLvaglVJlS0EngJK0QPIQegDuZm/l12MM2OPr50QE3UjcNwEN/c9TQ?=
 =?us-ascii?Q?B2iA49j8TExeG37qisAUVovIDLXgwSQnLjrFjfcpA+gOdz3XZS7lRvQ8wn0u?=
 =?us-ascii?Q?dm1eeSCwt0R7rSse/bUHO30dlgbxRLGxsVbhkvB6cAiemq7yjtuWuBdeYHrV?=
 =?us-ascii?Q?AG/Ca4/vxOKbXYB7wsq8RHRi9tNis3LB4Z10JahnEo2ffC3StvrcluQ3Evww?=
 =?us-ascii?Q?QoNJmyoVX7BIG70shfPBMu5s6pCGznUyzTnhG55CqkMSHJGJFlNCwo6b5LGI?=
 =?us-ascii?Q?j3pWARFVYRNlW/Ql+yt05XvgYwkEeBd3Kym9OKEv1rsHJVEJeIG3K9zTsQ1r?=
 =?us-ascii?Q?VfrG2Nmsc97qeKKtEa275QGd/v/CesmmSwOnQ6hgckKDCDZTJ+TC3Q9sg5uj?=
 =?us-ascii?Q?WUfMp3WkADXrceFAeiH6KSaV1Nxz/VRQj01BEcAshlnqNnAuv1R2Tdh1wwQP?=
 =?us-ascii?Q?/cpvKISStKRyQ7kCZfKMsS66hxrB73OgjekGP1g28jWI4SdGyk1ZxpVg1SL/?=
 =?us-ascii?Q?gtX9SAvVzTwWbVfm1i36/AprHmDShUfOFGDOYp9NO7lyUKvEWzTxxOX9bYik?=
 =?us-ascii?Q?TQuKTEfua2vtv40FPbXAxJo3Su5INeTumvMk/QWLS9QWMbvboMFaUKdcfvme?=
 =?us-ascii?Q?WJa+4BZJqIQs7fQl7zd8TVU2QX+ogY9AxBRQ/Zke0j48ojHBbzszDMtwwQT+?=
 =?us-ascii?Q?QgAs5ZBiXB7sfnIlX3Ah0bfzfvGvlRdSJsVE7GTkflyHsEFj+8WQA98bYcF6?=
 =?us-ascii?Q?FNztxQmMEn6VVQeEy7fYwQoGivyXZtS+/g8FvuXNSc8pciRukNhkImXIdjHR?=
 =?us-ascii?Q?H7zqQLGtmMnThDNDNqoSAGAu3C1IeobNhg0cNn4OvP6A5XGdOzKbGlBFdrvM?=
 =?us-ascii?Q?zla+p0XN8jvt/nlxqJ7lTS0CQpCDzLkEN0iXEATiTJoLbUu/hZl8UkOPZCS4?=
 =?us-ascii?Q?acDB9QpYoT4sOZQVBnMhNzG38LkrPdkDTJjcnj5bIqrE7yUi77XXGRzagCVZ?=
 =?us-ascii?Q?ylu7r7b/1Jvs9DiF33vB3YhZm0J0hRkvA5K0zogM1fWaE3yYGxO0wlEB8Ld8?=
 =?us-ascii?Q?PyRTYTAqcVMraS7PtupDFS1Tnh8Ft8WIy5d/iFQlgdQPozO20MiRqCI4k9dM?=
 =?us-ascii?Q?1n+ehWMCqN3P2JJfqwdBd1duOuuKvF+fNYYA6TVicIXGCj9NgF5p2Qr9d3B4?=
 =?us-ascii?Q?gOgjLkqlCNhcefhJjucGfN41/DBqwOAciKKOL9nZbGbDL/lpkbS6tDVi9zjV?=
 =?us-ascii?Q?SB33Pqtt20+sfitWvK1rb1+Oz20qMATwXErGRLBlliXIQYwx2UJh?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c35f1c1d-e72d-478f-ccfb-08df54362f46
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:46:20.9803
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IxVa6Ym7CchT3NHrVKxx101mN2J5xajO1yuEMcCGSGyVEiruvbKtl4HPcnHDsOMFJi+cxsvXEBSDpGIYKNkqD0w6IHf9KKvmWEFgj556LIQYp/8SDwniZ07F6iaclIfd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8774
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement IPFT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
ipft_entry_data embeds the version 0 hardware KEYE/CFGE structures
directly, so callers must know the wire format and open-code endianness
conversions. This interface is hard to extend: once a new version
changes the buffer layout or size, updating the callers becomes
cumbersome.

Turn struct ipft_entry_data into a version-agnostic logical config, and
move the wire structures into ntmp_private.h to keep them internal to
the NTMP layer. The packet header fields (VLAN TCI, EtherType, IP
addresses and L4 ports) use network byte order to match the kernel
structures the caller copies them from; the remaining control fields
use native CPU types. Add a MAFT-style struct ntmp_tbl_ops instance
holding the buffer sizes and pack()/unpack() callbacks, and select it
via ntmp_get_ipft_ops(). ntmp_ipft_add_entry() now marshals through the
ops, so the caller works with the logical config and no longer touches
the wire format.

A future version can then be added within the NTMP layer by providing
its wire structure, pack/unpack helpers and ops instance.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              |  18 +--
 drivers/net/dsa/netc/netc_ptp.c               |  28 ++--
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 148 ++++++++++++++++--
 .../ethernet/freescale/enetc/ntmp_private.h   |  42 +++++
 include/linux/fsl/ntmp.h                      |  36 ++---
 5 files changed, 210 insertions(+), 62 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index b071c0c1e46a5..9529eb66571c2 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -1883,10 +1883,7 @@ static int netc_port_add_host_flood_rule(struct netc_port *np,
 	const u8 dmac_mask[ETH_ALEN] = {0x1, 0, 0, 0, 0, 0};
 	struct netc_switch *priv = np->switch_priv;
 	struct ipft_entry_data *host_flood;
-	struct ipft_keye_data *keye;
-	struct ipft_cfge_data *cfge;
-	u16 src_port;
-	u32 cfg;
+	struct ipft_entry_keye *keye;
 	int err;
 
 	if (!uc && !mc)
@@ -1897,11 +1894,10 @@ static int netc_port_add_host_flood_rule(struct netc_port *np,
 		return -ENOMEM;
 
 	keye = &host_flood->keye;
-	cfge = &host_flood->cfge;
-
-	src_port = FIELD_PREP(IPFT_SRC_PORT, np->dp->index);
-	src_port |= IPFT_SRC_PORT_MASK;
-	keye->src_port = cpu_to_le16(src_port);
+	keye->src_port = FIELD_PREP(IPFT_SRC_PORT, np->dp->index) |
+			 IPFT_SRC_PORT_MASK;
+	host_flood->cfg = FIELD_PREP(IPFT_FLTFA, IPFT_FLTFA_REDIRECT) |
+			  FIELD_PREP(IPFT_HR, NETC_HR_HOST_FLOOD);
 
 	/* If either only unicast or only multicast need to be flooded
 	 * to the host, we always set the mask that tests the first MAC
@@ -1918,10 +1914,6 @@ static int netc_port_add_host_flood_rule(struct netc_port *np,
 		ether_addr_copy(keye->dmac_mask, dmac_mask);
 	}
 
-	cfg = FIELD_PREP(IPFT_FLTFA, IPFT_FLTFA_REDIRECT);
-	cfg |= FIELD_PREP(IPFT_HR, NETC_HR_HOST_FLOOD);
-	cfge->cfg = cpu_to_le32(cfg);
-
 	err = ntmp_ipft_add_entry(&priv->ntmp, host_flood);
 	if (err)
 		goto free_host_flood;
diff --git a/drivers/net/dsa/netc/netc_ptp.c b/drivers/net/dsa/netc/netc_ptp.c
index 46aa3b7ba2d2e..b27674486c8d3 100644
--- a/drivers/net/dsa/netc/netc_ptp.c
+++ b/drivers/net/dsa/netc/netc_ptp.c
@@ -454,15 +454,15 @@ static int netc_port_del_ptp_filter(struct netc_port *np)
 	return ret;
 }
 
-static int netc_build_ptp_ipft_keye(struct ipft_keye_data *keye, int port,
+static int netc_build_ptp_ipft_keye(struct ipft_entry_data *entry, int port,
 				    enum netc_ptp_type type)
 {
-	u16 src_port, frm_attr_flags;
+	struct ipft_entry_keye *keye = &entry->keye;
+	u16 frm_attr_flags;
 
-	keye->precedence = cpu_to_le16(NETC_IPFT_PTP_PRECEDENCE);
-	src_port = FIELD_PREP(IPFT_SRC_PORT, port);
-	src_port |= IPFT_SRC_PORT_MASK;
-	keye->src_port = cpu_to_le16(src_port);
+	keye->precedence = NETC_IPFT_PTP_PRECEDENCE;
+	keye->src_port = FIELD_PREP(IPFT_SRC_PORT, port) |
+			 IPFT_SRC_PORT_MASK;
 
 	switch (type) {
 	case NETC_PTP_L2:
@@ -479,11 +479,11 @@ static int netc_build_ptp_ipft_keye(struct ipft_keye_data *keye, int port,
 		    type == NETC_PTP_L4_IPV6_GENERAL)
 			frm_attr_flags |= IPFT_FAF_IP_VER6;
 
-		keye->frm_attr_flags = cpu_to_le16(frm_attr_flags);
+		keye->frm_attr_flags = frm_attr_flags;
 
 		/* Update frm_attr_flags to reuse it as the mask */
 		frm_attr_flags |= IPFT_FAF_IP_VER6 | IPFT_FAF_L4_CODE;
-		keye->frm_attr_flags_mask = cpu_to_le16(frm_attr_flags);
+		keye->frm_attr_flags_mask = frm_attr_flags;
 		keye->ip_protocol = IPPROTO_UDP;
 		keye->ip_protocol_mask = 0xff;
 
@@ -507,23 +507,19 @@ static int netc_port_add_ipft_ptp_entry(struct netc_port *np,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct ipft_entry_data *entry;
-	struct ipft_keye_data *keye;
-	u32 cfg;
 	int err;
 
 	entry = kzalloc_obj(*entry);
 	if (!entry)
 		return -ENOMEM;
 
-	keye = &entry->keye;
-	err = netc_build_ptp_ipft_keye(keye, np->dp->index, type);
+	err = netc_build_ptp_ipft_keye(entry, np->dp->index, type);
 	if (err)
 		goto free_entry;
 
-	cfg = FIELD_PREP(IPFT_FLTFA, IPFT_FLTFA_REDIRECT);
-	cfg |= FIELD_PREP(IPFT_HR, NETC_HR_PTP_TRAP);
-	cfg |= IPFT_TIMECAPE | IPFT_RRT;
-	entry->cfge.cfg = cpu_to_le32(cfg);
+	entry->cfg = FIELD_PREP(IPFT_FLTFA, IPFT_FLTFA_REDIRECT) |
+		     FIELD_PREP(IPFT_HR, NETC_HR_PTP_TRAP) |
+		     IPFT_TIMECAPE | IPFT_RRT;
 
 	err = ntmp_ipft_add_entry(&priv->ntmp, entry);
 	if (err)
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 21174bf2320a6..6143e8b5c6b1f 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -347,6 +347,127 @@ static const struct ntmp_tbl_ops *ntmp_get_maft_ops(u8 version)
 	}
 }
 
+static void ntmp_ipft_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct ipft_entry_data *e = entry;
+	struct ipft_req_ua *req = buf;
+	struct ipft_cfge_data *cfge;
+
+	if (access_method == NTMP_AM_TERNARY_KEY) {
+		struct ipft_keye_data *keye = &req->ak.keye;
+		const struct ipft_entry_keye *k = &e->keye;
+
+		keye->precedence = cpu_to_le16(k->precedence);
+		keye->frm_attr_flags = cpu_to_le16(k->frm_attr_flags);
+		keye->frm_attr_flags_mask = cpu_to_le16(k->frm_attr_flags_mask);
+		keye->dscp = cpu_to_le16(k->dscp);
+		keye->src_port = cpu_to_le16(k->src_port);
+		keye->outer_vlan_tci = k->outer_vlan_tci;
+		keye->outer_vlan_tci_mask = k->outer_vlan_tci_mask;
+
+		memcpy(keye->dmac, k->dmac, ETH_ALEN);
+		memcpy(keye->dmac_mask, k->dmac_mask, ETH_ALEN);
+		memcpy(keye->smac, k->smac, ETH_ALEN);
+		memcpy(keye->smac_mask, k->smac_mask, ETH_ALEN);
+
+		keye->inner_vlan_tci = k->inner_vlan_tci;
+		keye->inner_vlan_tci_mask = k->inner_vlan_tci_mask;
+		keye->ethertype = k->ethertype;
+		keye->ethertype_mask = k->ethertype_mask;
+		keye->ip_protocol = k->ip_protocol;
+		keye->ip_protocol_mask = k->ip_protocol_mask;
+
+		for (int i = 0; i < 4; i++) {
+			keye->ip_src[i] = k->ip_src[i];
+			keye->ip_src_mask[i] = k->ip_src_mask[i];
+			keye->ip_dst[i] = k->ip_dst[i];
+			keye->ip_dst_mask[i] = k->ip_dst_mask[i];
+		}
+
+		keye->l4_src_port = k->l4_src_port;
+		keye->l4_src_port_mask = k->l4_src_port_mask;
+		keye->l4_dst_port = k->l4_dst_port;
+		keye->l4_dst_port_mask = k->l4_dst_port_mask;
+		memcpy(keye->byte, k->byte, sizeof(keye->byte));
+	} else { /* NTMP_AM_ENTRY_ID */
+		req->ak.eid.entry_id = cpu_to_le32(e->entry_id);
+	}
+
+	cfge = &req->cfge;
+	cfge->cfg = cpu_to_le32(e->cfg);
+	cfge->flta_tgt = cpu_to_le32(e->flta_tgt);
+}
+
+static void ntmp_ipft_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const struct ipft_resp_query *resp = buf;
+	const struct ipft_cfge_data *cfge;
+	const struct ipft_keye_data *keye;
+	struct ipft_entry_data *e = entry;
+	struct ipft_entry_keye *k;
+	int i;
+
+	e->entry_id = le32_to_cpu(resp->entry_id);
+	if (only_eid)
+		return;
+
+	keye = &resp->keye;
+	k = &e->keye;
+	k->precedence = le16_to_cpu(keye->precedence);
+	k->frm_attr_flags = le16_to_cpu(keye->frm_attr_flags);
+	k->frm_attr_flags_mask = le16_to_cpu(keye->frm_attr_flags_mask);
+	k->dscp = le16_to_cpu(keye->dscp);
+	k->src_port = le16_to_cpu(keye->src_port);
+	k->outer_vlan_tci = keye->outer_vlan_tci;
+	k->outer_vlan_tci_mask = keye->outer_vlan_tci_mask;
+
+	memcpy(k->dmac, keye->dmac, ETH_ALEN);
+	memcpy(k->dmac_mask, keye->dmac_mask, ETH_ALEN);
+	memcpy(k->smac, keye->smac, ETH_ALEN);
+	memcpy(k->smac_mask, keye->smac_mask, ETH_ALEN);
+
+	k->inner_vlan_tci = keye->inner_vlan_tci;
+	k->inner_vlan_tci_mask = keye->inner_vlan_tci_mask;
+	k->ethertype = keye->ethertype;
+	k->ethertype_mask = keye->ethertype_mask;
+	k->ip_protocol = keye->ip_protocol;
+	k->ip_protocol_mask = keye->ip_protocol_mask;
+
+	for (i = 0; i < 4; i++) {
+		k->ip_src[i] = keye->ip_src[i];
+		k->ip_src_mask[i] = keye->ip_src_mask[i];
+		k->ip_dst[i] = keye->ip_dst[i];
+		k->ip_dst_mask[i] = keye->ip_dst_mask[i];
+	}
+
+	k->l4_src_port = keye->l4_src_port;
+	k->l4_src_port_mask = keye->l4_src_port_mask;
+	k->l4_dst_port = keye->l4_dst_port;
+	k->l4_dst_port_mask = keye->l4_dst_port_mask;
+	memcpy(k->byte, keye->byte, sizeof(k->byte));
+
+	cfge = &resp->cfge;
+	e->cfg = le32_to_cpu(cfge->cfg);
+	e->flta_tgt = le32_to_cpu(cfge->flta_tgt);
+}
+
+static const struct ntmp_tbl_ops ipft_ops_v0 = {
+	.req_ua_len = sizeof(struct ipft_req_ua),
+	.resp_query_len = sizeof(struct ipft_resp_query),
+	.pack = ntmp_ipft_pack_v0,
+	.unpack = ntmp_ipft_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_ipft_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &ipft_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -586,8 +707,8 @@ EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 /**
  * ntmp_ipft_add_entry - add an entry into the ingress port filter table
  * @user: target ntmp_user struct
- * @entry: the entry data, entry->cfge (configuration element data) and
- * entry->keye (key element data) are used as input. Since the entry ID
+ * @entry: the entry data, the configuration element data (CFGE_DATA) and
+ * the key element data (KEYE_DATA) are used as input. Since the entry ID
  * is assigned by the hardware, so entry->entry_id is a returned value
  * for the driver to use, the driver can update/delete/query the entry
  * based on the entry_id.
@@ -597,16 +718,21 @@ EXPORT_SYMBOL_GPL(ntmp_rsst_query_entry);
 int ntmp_ipft_add_entry(struct ntmp_user *user,
 			struct ipft_entry_data *entry)
 {
-	struct ipft_resp_query *resp;
-	struct ipft_req_ua *req;
+	u8 version = user->tbl_ver[NTMP_IPFT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	u32 len;
 	int err;
 
-	swcbd.size = sizeof(*resp);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_ipft_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
@@ -614,12 +740,11 @@ int ntmp_ipft_add_entry(struct ntmp_user *user,
 	 * the entry. The STSE_DATA is not present in the request data for
 	 * 'Add' operation.
 	 */
-	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_IPFT_ID], NTMP_QA_ENTRY_ID,
+	ntmp_fill_crd(buf, version, NTMP_QA_ENTRY_ID,
 		      NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU);
-	req->ak.keye = entry->keye;
-	req->cfge = entry->cfge;
+	ops->pack(entry, buf, NTMP_AM_TERNARY_KEY);
 
-	len = NTMP_LEN(sizeof(*req), swcbd.size);
+	len = NTMP_LEN(ops->req_ua_len, swcbd.size);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_IPFT_ID,
 			      NTMP_CMD_AQ, NTMP_AM_TERNARY_KEY);
 
@@ -632,8 +757,7 @@ int ntmp_ipft_add_entry(struct ntmp_user *user,
 		goto unlock_cbdr;
 	}
 
-	resp = (struct ipft_resp_query *)req;
-	entry->entry_id = le32_to_cpu(resp->entry_id);
+	ops->unpack(buf, entry, true);
 
 unlock_cbdr:
 	ntmp_unlock_cbdr(cbdr);
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index 4d372dcc6ca31..5dcfc98b51066 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -141,6 +141,48 @@ struct rsst_req_update {
 	u8 groups[];
 };
 
+/* Ingress Port Filter Table Key Element Data */
+struct ipft_keye_data {
+	__le16 precedence;
+	__le16 resv0[3];
+	__le16 frm_attr_flags;
+	__le16 frm_attr_flags_mask;
+	__le16 dscp;
+	__le16 src_port; /* This field is reserved for ENETC */
+	__be16 outer_vlan_tci;
+	__be16 outer_vlan_tci_mask;
+	u8 dmac[ETH_ALEN];
+	u8 dmac_mask[ETH_ALEN];
+	u8 smac[ETH_ALEN];
+	u8 smac_mask[ETH_ALEN];
+	__be16 inner_vlan_tci;
+	__be16 inner_vlan_tci_mask;
+	__be16 ethertype;
+	__be16 ethertype_mask;
+	u8 ip_protocol;
+	u8 ip_protocol_mask;
+	__le16 resv1[7];
+	__be32 ip_src[4];
+	__le32 resv2[2];
+	__be32 ip_src_mask[4];
+	__be16 l4_src_port;
+	__be16 l4_src_port_mask;
+	__le32 resv3;
+	__be32 ip_dst[4];
+	__le32 resv4[2];
+	__be32 ip_dst_mask[4];
+	__be16 l4_dst_port;
+	__be16 l4_dst_port_mask;
+	__le32 resv5;
+	struct ipft_pld_byte byte[IPFT_MAX_PLD_LEN];
+};
+
+/* Ingress Port Filter Table Configuration Element Data */
+struct ipft_cfge_data {
+	__le32 cfg;
+	__le32 flta_tgt;
+};
+
 /* Ingress Port Filter Table Response Data Buffer Format of Query action */
 struct ipft_resp_query {
 	__le32 status;
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 558577c052e77..226c672c845af 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -92,10 +92,9 @@ struct ipft_pld_byte {
 	u8 mask;
 };
 
-struct ipft_keye_data {
-	__le16 precedence;
-	__le16 resv0[3];
-	__le16 frm_attr_flags;
+struct ipft_entry_keye {
+	u16 precedence;
+	u16 frm_attr_flags;
 #define IPFT_FAF_OVLAN		BIT(2)
 #define IPFT_FAF_IVLAN		BIT(3)
 #define IPFT_FAF_IP_HDR		BIT(7)
@@ -105,12 +104,12 @@ struct ipft_keye_data {
 #define  IPFT_FAF_UDP_HDR	2
 #define  IPFT_FAF_SCTP_HDR	3
 #define IPFT_FAF_WOL_MAGIC	BIT(12)
-	__le16 frm_attr_flags_mask;
-	__le16 dscp;
+	u16 frm_attr_flags_mask;
+	u16 dscp;
 #define IPFT_DSCP		GENMASK(5, 0)
 #define IPFT_DSCP_MASK		GENMASK(11, 6)
 #define IPFT_DSCP_MASK_ALL	0x3f
-	__le16 src_port; /* This field is reserved for ENETC */
+	u16 src_port; /* This field is reserved for ENETC */
 #define IPFT_SRC_PORT		GENMASK(4, 0)
 #define IPFT_SRC_PORT_MASK	GENMASK(9, 5)
 #define IPFT_SRC_PORT_MASK_ALL	0x1f
@@ -126,24 +125,25 @@ struct ipft_keye_data {
 	__be16 ethertype_mask;
 	u8 ip_protocol;
 	u8 ip_protocol_mask;
-	__le16 resv1[7];
 	__be32 ip_src[4];
-	__le32 resv2[2];
 	__be32 ip_src_mask[4];
 	__be16 l4_src_port;
 	__be16 l4_src_port_mask;
-	__le32 resv3;
 	__be32 ip_dst[4];
-	__le32 resv4[2];
 	__be32 ip_dst_mask[4];
 	__be16 l4_dst_port;
 	__be16 l4_dst_port_mask;
-	__le32 resv5;
 	struct ipft_pld_byte byte[IPFT_MAX_PLD_LEN];
 };
 
-struct ipft_cfge_data {
-	__le32 cfg;
+struct ipft_entry_data {
+	u32 entry_id; /* hardware assigns entry ID */
+
+	/* KEYE_DATA */
+	struct ipft_entry_keye keye;
+
+	/* CFGE_DATA */
+	u32 cfg;
 #define IPFT_IPV		GENMASK(3, 0)
 #define IPFT_OIPV		BIT(4)
 #define IPFT_DR			GENMASK(6, 5)
@@ -166,13 +166,7 @@ struct ipft_cfge_data {
 #define IPFT_RRT		BIT(23)
 #define IPFT_BL2F		BIT(24)
 #define IPFT_EVMEID		GENMASK(31, 28)
-	__le32 flta_tgt;
-};
-
-struct ipft_entry_data {
-	u32 entry_id; /* hardware assigns entry ID */
-	struct ipft_keye_data keye;
-	struct ipft_cfge_data cfge;
+	u32 flta_tgt;
 };
 
 struct fdbt_keye_data {
-- 
2.34.1


