Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50127606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=EWmmKtgo
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWsZ745Sz3c2v;
	Tue, 15 Dec 2026 20:27:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797326834;
	cv=pass; b=T76LnRBzxsSgQPberp+bQ4ntlj6sXOmxjUaGIIwD8LIHZJ2N4U6AR8Vznhs6q80OPtuXy/T5ZmuQwgOsk7x2MJqfqtLra0ahGwb1dLdcU1OFQBtjbuLyptlv5U+F5DwEJJkQBAWzufTUG3MVAq37+AYZ+V2aqZUZd2p4JaIfWuIcmSlL3hgyN23xz22yMINGcW/IS5LjuyK9Mdo5J27FawhgLkTzzIG/bKWT4IO60eH0/KCLe+9aVeAy4Tdp+PVtRnVzdemsB3DsNfcZpwmkMiiRqNHTVidAF3NA129ntjtFMVnC0nsg9z4XV1J/baP0Bg0F3+0wf8C1mesydIRygA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797326834; c=relaxed/relaxed;
	bh=40p/EdiGiAbCx+HZuqeGAtdMuKHI2UBUO2yEcMCFFxk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=feezHqI0XeT0T8qHg5n7e62B4ELzkBA6FW9/kC7HFqJPtdhpjrEgm8Siwoc/+rwPsnfxp7znpYTMQM3DWVvzZTTV78hoHFanSqIJwB818le7PARUCEPguMbI6XFikb02rmfaQSxMTbuEVN+ULsKguGBKxIdWWK7OwyZfFjAX4ZVcteT9bOFPBwrhqbsiruBIncCpFVd46g08k1dpiCuf9oFQWzpt+YGxHOp66r9piHaP5V5jwGFRDbem/eMdan46LSld0LRb4mucdVgLSSOCpJy1of+A19J6skciPVEHAW5aVAW2OHPfaALIPz3QWXfe2ZXHt73bntAD4nDCX0ZxLA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=EWmmKtgo; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=ioana.ciornei@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=EWmmKtgo;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=ioana.ciornei@nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWsY51ZWz3c4P
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:27:13 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RBbul8C0lQ7kiL5sRIz1cJzBQe6jj8r9hIwsL1hBhkjOuaH72j2tVzb8Rd81oQ5HELSrVSG28CBt5g4dp+G4SnzmQioYAlTTsat12FyCEWze+xpqQo1saxldfzh7SZ2+j3Kb2RJy3JdJ1TRE580ypn/PvIPe8+fAG84HzNah/ZNlX5geeEHkotXayM0rtuy4dg9Lr8ovNEy8TDcaXDyCbl5X/Cp+GsltqdSs+eE49UksoGdivFXJdeVtOcPzqQ6YouQuROAn8JUNpcq68irBTk0Sg/lNOyQNKzMN0NsDM2appoYSfQg7LPVd9W/oV6OW7HxHydXptLedYrdRc6NHdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=40p/EdiGiAbCx+HZuqeGAtdMuKHI2UBUO2yEcMCFFxk=;
 b=XHs40riUgltWwOHRlOOBJLZycyGRxEpEn8+oBXbdbk/l5oHozRgi5HHQpHRJthBIyiErvxtWjtzW8kVTz1A7b51axwoHtHn4mh9kyg+wwr0T1pMpIw6/I3RJ62v9UTXmUB8hzK5CRNeeZEjJ3H6j8jncTWo4iWWplbCZXOuwinEp6ggFFaSC6FOQ96RZk3mDeWZTSgtMBq8/MYkJNsQnlHOvadR6/6tKjkkjbhhcouIlt4V0afjE1Zy8KPDVLtlrbFO7CbhIKT8yC7F8Izy5S7zSfFXwqUHWKQlFaGUG4YxV20Sv82ZyHZANaSw6U4iS+KQz5VR6QCMrbxSIcGA/Xg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=40p/EdiGiAbCx+HZuqeGAtdMuKHI2UBUO2yEcMCFFxk=;
 b=EWmmKtgoxXo5uHc0JchRY8P0U2+EdVxEA20Lo4l8f4t7FxD25FA6t6H4Ku5CAGPaGxZJdC6OpMe8k2n0ydViX9xaYHgITSntwC/VmS+bzXYORIJkAtAaj1gBETfEoS9/hyfRWRHoTfmkfgF3piimoYUAOpBsy28FTaZkuWiyp+UKciRV7+b8YMEUd5mBdQEM6WYKbSA8m0LKvx6NqG3nTyoeQtBGWQoF1DntopnifIhZWeOawZpwOONFn6r11HrvSwHN3GGCqQaKdp8jnlMT51mRdURlUPbeOhPSEMsMbrk6UANkIH0GlrINNvqNexyLQOblvggJ86zOKvXIj3FSTg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17) by WA4PR04MB974649.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 09:26:58 +0000
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8]) by MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8%5]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:26:58 +0000
Date: Tue, 15 Dec 2026 11:26:54 +0200
From: Ioana Ciornei <ioana.ciornei@nxp.com>
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, davem@davemloft.net, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, chleroy@kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH net 0/3] dpaa2: assorted fixes
Message-ID: <kiyjrt432rxrnhai646e6z7lhwegcqnarxauy5qsasdp47jzu4@2ixtsfy4buod>
References: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
 <179726749754.3294.5401986536800406742@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179726749754.3294.5401986536800406742@kernel.org>
X-ClientProxiedBy: AM9P192CA0015.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:21d::20) To MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17)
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
X-MS-TrafficTypeDiagnostic: MI9PR04MB019273:EE_|WA4PR04MB974649:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0fce9e74-8105-4498-9726-fce9b96fd535
request-id: 178a5c1f-8dab-4332-4dbd-08df5a8d9105
X-MS-Office365-Filtering-Correlation-Id: 178a5c1f-8dab-4332-4dbd-08df5a8d9105
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|19092799006|366016|23010399003|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	ui64nXTZNfmXstu54dTMbT2oogltdHJERInG8CmfNoABluXp5s3xBX2o+DzML34bHybXf98Q49aWBZ1dnjgE9pmWznfEU+Ax0qZU77q9rdS5ivp9wrG8Ac46U4RLVqpmx3/rrrInVaNpBE3Rz4YKa0lhj9TDBK+6ohiP6tMG2Soe9CtUlBhAskJazTBiThYqZ6Vn9UXnbxPgdlIZ5jFLgPYuUt7FBOdoU4AzItOHUgcdYACjadpA6EUEo33NQXu2TfyjWV9ysqCdcvH8zH/ZZ1/350ZQP6uN15+eZBFgGwnQHsGQ0fuQLi9l+sk5mHwbelbcm3bVs/BRCe8zZV9oGFqTS2QejBxwMdMhEsgnxtJFgZ9RwrP+850JJHmfB87UrhHx2iBDlVq9R5LVwa4l9/pUFWDbwmqKByCq6MIgxhxwnv4MYBJnLQ/Ik/Y5uOL6BgOT1B3acI9DzFBTTBrLy3yFXb6z66R9Ct9QeWv6VSeSiDnnCTAcsArcf2z9LyjPwzdlG8diKwDPwpQLuquJhP4E1R1BuCJTYd53LWDXMYVboPBZtBPnDfgDb81ecl9FA2KDWFiEch5emEQ9GFCF+lBwple4p7vN1BteWAWopR5CIkVrqfMpmeLfzArYGfnsJgLPQBO3WaULE/zQ6DQnw0QBmFpzg7CEAL4L1F1KQIc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(6133799003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1NiY62t+hiGJMkpNZPAnyHKXY5LvhcVjzDc9X3Hi6RdCH6wFBMgWKlXiZVpM?=
 =?us-ascii?Q?YJnRZOlnycVkgToBHOqzU/wRFQ7d7B00w4RZI1rm9XOinTb0NfbuK3vuYhZ8?=
 =?us-ascii?Q?qI4L+jdx2iyn3b0/BJEJNCOJhdy0nVT+jM1Amw/Jm2zxo3a9VGRM3s7sCePk?=
 =?us-ascii?Q?20hFwHAqDLUtP4GjzR+6d7Hh9A3yo3BgAxvSgZJHTwZRmBE3BmcZoQcSvwKz?=
 =?us-ascii?Q?hHbrjJ/5uCco1WaRYgG2z+ZWCg3oDxTZQdjZVRNEyPjp/7jpC0JvOKMz8yaY?=
 =?us-ascii?Q?OaxekIvVBdel5yWcHKdkM+9iuS2eNZR7WUPo4MZq+HqB3xx+aXtCEcYaXEp4?=
 =?us-ascii?Q?FbFl+PIf6KNTTM6Q9BdmjgcrRtrCz7uhqpEIDe9Sg2RS9+OiyVtmavS9Q+Gl?=
 =?us-ascii?Q?DicUSCaKe5W1CHT/6+EdXb5O2xP3ihyKP8lKjx2TdAYMTZ6nBCuT9aZcFis0?=
 =?us-ascii?Q?A5sSPSgCJx8G53ilJDH/tEyiKqtJjhKAzAyfrDlgBZxvJWX4uOGQnzRS3yvT?=
 =?us-ascii?Q?t7H8w8sy+S5Shkcp+oWU6Gmd6+f8Q+0fbWUVGljlTDYzTs6WYtrP9pB6s8HH?=
 =?us-ascii?Q?nSmrLt1BkvOXndu68HT/HYEMg+atsYaOo/HqlS69nTk3rRfhKYoQHwsBOpdM?=
 =?us-ascii?Q?uxLARsUz/ePrupc0ZcEA0j0j4kJjmRV9chyAXmoPFBVeiCHnF8yv4uJjDe8Z?=
 =?us-ascii?Q?4HYnn1OAmmiuQCmy9SRkuUdpGq/KMmUAh//2wF73WXssj8Jb+6VahfMIXNB0?=
 =?us-ascii?Q?fvmluh1uIsBLXcO0Oeb71ti4yZs0jlU8obq4DI5Kx0SQ4CCBGIdcPJq5qP1g?=
 =?us-ascii?Q?G+aCX0WaldhEPr7he8Oc4hn11QHsoICw0RKUNOR55PeJEG1uk7I+9n0htDwu?=
 =?us-ascii?Q?Pox6xFdTYjqCWzGKpRty3tsWBvGUd7cQDsu15Ij9kHljV0ubzUPI+ccqJTZZ?=
 =?us-ascii?Q?RTvEDof580RAQTqKSC6LYgiBtPrO8k4z1FKhBcibIgbfBSQKCR+jRBGejF7M?=
 =?us-ascii?Q?71tMAOUPXV/SW89vanRW1rSolKwtiHV61VD+gmBh8x2XGzSgyunJO/Qp6uhO?=
 =?us-ascii?Q?gOVKj85WSz0em9eQY7pHVw8Z3c5Zd6MVH36gMJVTmEv7NHKu2zKHOSqThUez?=
 =?us-ascii?Q?Qa5LW0qkxN7BW+0E8erUYm9pz0SimzY6fT/id9YCnqwClT6zQnr36hVx2HGS?=
 =?us-ascii?Q?06HyyHBOPQfUnqwSyv7rlpGiO2jVZzgGrzH/FLjR6R2ZZHQj2IJ29H/Pzyn4?=
 =?us-ascii?Q?1iXc5zAQZVHTSSxPQmByZnttAZeqfVFuWp9Hik8tDBU/TRCPr8PKUtS/9E1J?=
 =?us-ascii?Q?7OrWb2/pxURytUdAMdCUaL4BU0G81cy316AmjFIknDOyIFkpO0llCV9MUDKa?=
 =?us-ascii?Q?K2ZkWDuQOVp9Tx/Z/j/st7mG7fv+KFm5fdkeLItY2pYt0sof8Brv9SknbUJb?=
 =?us-ascii?Q?gibUlrQ0M/9WOKEXbVSo5vzvTG36E80dQD4SwqJ6DUd4iWAKaMcu9U888fky?=
 =?us-ascii?Q?xZRENammmGk/Yh47w30EviLZY0cYu+dPdKLriiBNLbPMBHewTK1XmPburCMB?=
 =?us-ascii?Q?iNZ7anJ/D/+DoKpdNMycYur+nP9oJykNGAZ1pnGzmM0NuVw0sEINMWtbc4dU?=
 =?us-ascii?Q?rZ2Uw11xTDuuOORuR1vcYj/f2pIoV4ot8r9lJU01wtXxVEU3ihDHC8cjsl0z?=
 =?us-ascii?Q?7yVM/2Xrob7XX5ixbRRXcfNV8XDwnkKov0iRVuvsDLb5q7HEGSoifH+2kWkj?=
 =?us-ascii?Q?LBRIxEH2Hg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 178a5c1f-8dab-4332-4dbd-08df5a8d9105
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB019273.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:26:58.1256
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SflDMHHfR2RX02jTIoxcAv9oCKxFI+qNMjhC9eKXGNWdylSAY1sfXLUWTlm7celx12ZifaenlQqEAHbwqq5oWQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB974649
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 04:58:17PM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

These issues are were not discovered through code inspection nor LLM /
static analysis tools. All three were hit at runtime on DPAA2-based
hardware while developing products on these SoCs / driver developement,
and none is theoretical.

For example, the problem fixed by patch 3/3 was discovered on LX2160A
where reading a flash device connected to FlexSPI stalled the QBMAN
portal accesses. In rare cases, this can lead to a traffic halt since
the CDAN (channel data availability notification) does not get re-armed.

> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

Yes, the issues can be actually triggered and are not only theoretical.
Also, I think I mentioned in each patch's commit message the way it can
be triggered and why it's needed.

Ioana

