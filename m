Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C52F606A320
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 18:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WWHiMBRi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdX2w2rWyz2xyh;
	Tue, 01 Dec 2026 05:04:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c110::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796061848;
	cv=pass; b=KUqUFcsU9+uPJgHlkmSNG15D1Ze6w1Yvtmvr+cUUsbffPiTCqjAbm5T2BYpz1OSm5Ikl5DPfwJrBe8qgY7EOI9ejSVPliYvLdarPBiY/bdOxVHj0S9cOjfGSUoY1SAFjzAa5J+pfho1qlii+eNabllCl3W3sYIWQJeFhoLLJrVURxzUPPYglyfPcUw1l/a669nz397MHyh/FLTE5istDI7Zi7fuEEEImL/gGYWUKTTp9Vh2ACtoAVGnot13nQHdiWqP5zl4G2G+1GEkdgueBOiWLXN7JXlQX0uYYU0mx141TR0ZZAgyYuewawyJf1D69jwgXKE+8uC/y9x0MLdVb8g==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796061848; c=relaxed/relaxed;
	bh=ibbvn8QtvB+hyM80DpMaU3Yex4SnPwE9ooKe2wCduMg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=WuqTgexRjENc9etW9qIT3RSwPUHWYFgc/o2+IGobEHxB6ZbTB3DypBqjBA1HAYC43u5G67cQ3tI5FGp1klVcwYDRFC0oeVlYS1QJT02SJZxufmutHq2q0A/k0Xc4zAOEECa9pxgRwDtZ4M15BWFTtCgBg1Bn+qkkCRWtkK2Kmi0GDOZnaCcMPXaFAz61pvoBDhxvOAK2eCkIUNtpWhoqqkRg7mDqceU2LM+vyAJZoJUxHnTC0QxgAMR5/Nk+qcrCJjyjZMS+ZMK3KhD+0rMd23AiKc7emoh7uDzpybMKldAnkDwm3U2KE+6ha7fq9FovpiDcH+z0raYyn8sg20NSxQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WWHiMBRi; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c110::1; helo=bn1pr04cu002.outbound.protection.outlook.com; envelope-from=yazen.ghannam@amd.com; receiver=lists.ozlabs.org) smtp.mailfrom=amd.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WWHiMBRi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amd.com (client-ip=2a01:111:f403:c110::1; helo=bn1pr04cu002.outbound.protection.outlook.com; envelope-from=yazen.ghannam@amd.com; receiver=lists.ozlabs.org)
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c110::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdX2t4CqLz2xL5
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 05:04:05 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mk7mPm/DzWu4rVeLiL71v4nGC6vU47WJgFpB9ugNEgCUY5gpllOIgHCncHWN09oeOnw5T7y8uLRdHx51Zdy4t68I8/lK3/WLGthGlLcZuRm0WiDpcLmx8WYgj8CsNhbG8am3EQ+rHpWDXj8XlPNkKZXP3duV3P89I17ej/iyunw2lv26/l351EWxxOczaH7h2WPCXu87adTR2SCUVfvpuO1MVNx8rDlLkJUWxGvEkR5uyPNSVLz0stdOZDr7DJN3V2ubnwf6/7LKNm0KS/HDeWuuZFQm7GjMvkSHvJcokWGGJTWst7lRD011O5A7AJ1Tz+GfhceQdtnTuDU4l1jnQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ibbvn8QtvB+hyM80DpMaU3Yex4SnPwE9ooKe2wCduMg=;
 b=QYu17X3InSq6v2dU6GAyrDicU2+CimsH/sM4rDPqyoyggL3QhUOFCI+pyadYuJwYu5K2iTxJWasfaeljZDseVo+uIKVIAufUSobx7OTCeTnsbxhD6P1vKvDg2lPezNdrgPYhehTYOy7q1v1KoG0TpZApfGRkY3ECF+93RBRBBJ+6qvEzAabXzcHCihg+SnEQSGkpykOOeOyGqI5lfOKrgpqoPga2n7zrkhUAu29fs2MICSRbHUMivgA/VZGSvt8Iau8nAwIayFIFZ/nu32OMqLVJSjf+eih+N/SaEXr9KQ55XrFHzx4GSJraOZwyR894NgfqT2xfb67KVlz56v7bew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ibbvn8QtvB+hyM80DpMaU3Yex4SnPwE9ooKe2wCduMg=;
 b=WWHiMBRiSJ4CRSe17BiH8xkBsQs1ycKnY5LRv5h1XdkmC9I6dJBYNX5oLT5tHKdCK/gMIZRduQMNB4wakNVaaZPWhvXOXxdz2WkbC1NVGN8u1w7/7aWAN5eXwZRLcUnHTItG+iZ9K7bEJrxKLUpwpSW6Da/28XcLwaVcNVgCuV0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from EAYPR12MB923140.namprd12.prod.outlook.com
 (2603:10b6:303:2fd::15) by DS0PR12MB8293.namprd12.prod.outlook.com
 (2603:10b6:8:f3::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.12; Mon, 30 Nov
 2026 18:03:00 +0000
Received: from EAYPR12MB923140.namprd12.prod.outlook.com
 ([fe80::b986:8b81:beda:c167]) by EAYPR12MB923140.namprd12.prod.outlook.com
 ([fe80::b986:8b81:beda:c167%4]) with mapi id 15.21.0662.004; Mon, 30 Nov 2026
 18:02:57 +0000
Date: Mon, 30 Nov 2026 13:02:48 -0500
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Oliver OHalloran <oohall@gmail.com>, linuxppc-dev@lists.ozlabs.org,
	Sathyanarayanan Kuppuswamy <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Keith Busch <kbusch@kernel.org>,
	Maciej Grochowski <Maciej.Grochowski@sony.com>
Subject: Re: [PATCH] PCI/AER: Check error status registers if Error Source ID
 is zero
Message-ID: <20261130180248.GA212336@yaz-khff2.amd.com>
References: <1ddc35c51b5317988bbf235c467a9534218c6ea4.1795717157.git.lukas@wunner.de>
 <20261130161857.GA14048@yaz-khff2.amd.com>
 <aw2trLVDTkS3UIoM@wunner.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2trLVDTkS3UIoM@wunner.de>
X-ClientProxiedBy: MN0PR04CA0021.namprd04.prod.outlook.com
 (2603:10b6:208:52d::32) To EAYPR12MB923140.namprd12.prod.outlook.com
 (2603:10b6:303:2fd::15)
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
X-MS-TrafficTypeDiagnostic: EAYPR12MB923140:EE_|DS0PR12MB8293:EE_
X-MS-Office365-Filtering-Correlation-Id: e6c452d4-d20c-4a67-5756-08df4f0c2a30
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|6133799003|18002099003|22082099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261102123227099003|4143699003|10067099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	iI2e037u5esQUxpnC2+cVzABakUqXZWYQ1MCIcnBJde/H5JRQ409GkC2mZ8A4qenmNwKPrfI5VFMyrJ9WqlDExFdpobq0bhv7m7tvynQFV0U4D+1HdiSeYiLhdGr97AjXim52rVAAq7fmGzEyixKQwt+kOat2675OPNIbqtAKWB80ZRWEt79toc6VkTyzYRyr2r0CGzrgNrc+odsq2IDJrGJuurWysruHBAQe8VAD+z0WLrMjoRPio5DlHgg8u6r8zfb06IbJyNxlPXuxOd6JvIfMMFG+zXtO8hAomw1fknuHX59DUC/QvS49+IfEiooiWbzmZPcCXF3uYIMA9ZAHXBpkdxOXsk7UGE7/xgHMZCwPfxFT1eXbJtZyanL07x5mXMKIFezlkTEn55+z7SNWF33BbloX5mMXO4BNxJmUt0LY9zuBijjxfJWwn2NSJdOPJNrG1TrJJXqaxCQMhow66wKFGOYq/fryOCN01qPOJJN/Tk6jtYcQDnnRct8rnh0vg28H1rjXI9mZJ/+Mdako8sDrUzMcaR/4YJU1L4pQeurOSApHDsxIpY9AbfYPj8KLmoe9sy4qc0egSkD+vGzwgMDBrSx0VZyuuNsVCDfLfh7jHT+3eeIaJB82pha3FyxnA2PkjCaAncEpXr2KLt2pyBgicbwlwfUufYeGJSnSKA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:EAYPR12MB923140.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(6133799003)(18002099003)(22082099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261102123227099003)(4143699003)(10067099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?C0NczKogS4SInB/kEj7rJRDOoZZudyue11gVWmFiYRaMMaueY5lDO2w1DgnK?=
 =?us-ascii?Q?9XNlLZWT/6pPjZoJyiIGxxfrndkOdMW8+c+EjML7DjRAV+WnQY2p7DoVFbpp?=
 =?us-ascii?Q?VHkUoi0rU7IsvkdKcVZHGqzLQ2zTPACD2stADsdZss8/wpXUkkInx0EZCf87?=
 =?us-ascii?Q?IdUTIKedeB51e+620X5S7uyCv7CMVC8Bh9TTPsEYQM5+GqWMoluHBgdch9t8?=
 =?us-ascii?Q?Rg05E2N8DnNFFsiPlKGaFBzIWZdeMlYDuOAv+8tIlx20TP4kTvOFjtjtOHQL?=
 =?us-ascii?Q?NdKW94zHXZvz07vuNPipSXBQiVU4oqwHZDzt+y7Gh7G1kqhviyAOSVo0h8+x?=
 =?us-ascii?Q?lQYTpsECRb6I+3qRBgK1fBUWvXiUSPqF8p/xJ8ZsFvvKbSmgKdu7Sbw47g3+?=
 =?us-ascii?Q?zJasneTLgXxBKgiN5PvcNTcKPa+nf9sMGDPl95Jy+xoFJaE/Fpyk7y1N6zVx?=
 =?us-ascii?Q?V0CY53cWCZ/XRFWYXJjnjx/BWe/I/6u0ti0Kp8yJ4+JyMe4+qk5XI/sjeC2H?=
 =?us-ascii?Q?JbvbTffeB7JiLRdsa0arDcBH+WpQQKz/c9YPH/dSwLWa1OH74XuCG9VNuOWk?=
 =?us-ascii?Q?VwfT4f1fR375am10qe/gqktSeWrUK7TINbHgersWn2lOKxjNjec9Q6ywkb58?=
 =?us-ascii?Q?sMHgGIScStLnZ6jxgoF3hfnFNTP7r76imDCpOVoSHh6ADAfSvTVoTIpTqgkY?=
 =?us-ascii?Q?RuN/fTLRkZFrSL/GyFtAAcEx/i6n2NTl6jQJICnyMkma3uhYH/T4NFJOF0gi?=
 =?us-ascii?Q?FetAPqFRq7iNF5yUwer8EzNk3M+xwVW5L2JZDhuTlZPbryl09ctXPlSCpgar?=
 =?us-ascii?Q?YA2+3n4SvryDre7XMGru5cthGsgJbavlOz6vVD/OPAMLF0zWkLFtu3ApxqJj?=
 =?us-ascii?Q?nRCbnd9Y530pvsrZH2yAsIEgmQc/+C/BGsTsfYE9KrylLLrZfvkLsv2FgmRx?=
 =?us-ascii?Q?APhgPDVI389iktMLA9Ni144M7FHQ3BJALeMZFrygfh/7IsykKX7yfQ3EKz6M?=
 =?us-ascii?Q?NMjaYne58tI7iVwBtJPk8Ij4UOiuHnRxhvboq+8QR68eBTixasi/+arVKZ0L?=
 =?us-ascii?Q?q/ZPDXp4PecuMcqL4TL6hvS1R69hTqEwygwOwJeTeJ0wLV7c8s3qLIwg+YTF?=
 =?us-ascii?Q?Yg55oXIDcOsHufcX+gbZAPs2N8m2k+MSfrDn99h3Mx5lJ3i++rph2Ou+44Tl?=
 =?us-ascii?Q?zDbO5vWokmPIlj7jV31puilD/paoZ5BFu7vaM7HG3NVKna1I4GkyT0UTZO2c?=
 =?us-ascii?Q?nB3B5w4xA4s1CbM16dv7kqoCzFY40XdgHzKNyD57ssa+muFzkQzuUBB1RNyO?=
 =?us-ascii?Q?/tA1B8WyXNbRpf8m/InPRjyfCUR5vRglEadl0B9GykeyQBqXrAK5haPf8YdD?=
 =?us-ascii?Q?McSsa7splFjKVpe4+WxEq5OaX7a+Tx3cUZaoggC3S2h4XVmSVlMev7JmUeA3?=
 =?us-ascii?Q?v3RyhZrtWZpuFRkgCVxNoNN7QNjfI1hP4q3B5lHFXt2560bhqEH5jTajvt/s?=
 =?us-ascii?Q?XeyR0fmnxlA7rzNz7AmtJ6NEMDFCDrosMNSvgM63UX9PSAkI3WZRrSCWUguu?=
 =?us-ascii?Q?3m9TaWQF5Wv0cv47+if4lEtBSakqRv67lSbWbyenKRTJxKfw4TRbJXFvI7m/?=
 =?us-ascii?Q?i3QSE4/Niv5J710lLASFurd90cPElDVKBkIRGwzXhGVJlQyeFY/NDpX/G+vt?=
 =?us-ascii?Q?XZexCnHRZfWJlZG0hpw9rmXmW7yXMN58iE3OHBwhBqBQJxmpzDyFKo24OAIH?=
 =?us-ascii?Q?QDt7gaf6pw=3D=3D?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6c452d4-d20c-4a67-5756-08df4f0c2a30
X-MS-Exchange-CrossTenant-AuthSource: EAYPR12MB923140.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:02:57.7235
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ax7EhguXXXs5bUsNuVY3kcEqQhvA5dc3txVhSmPPqu8VVWwD/pVjLANrjKCiEq2OhtV3l0Ap7nZ1Y2VHDhTa6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8293
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 06:09:00PM +0100, Lukas Wunner wrote:
> On Mon, Nov 30, 2026 at 11:18:57AM -0500, Yazen Ghannam wrote:
> > On Thu, Nov 26, 2026 at 07:35:00PM +0100, Lukas Wunner wrote:
> > > However per PCIe r7.1 sec 2.2.9.1, devices may send Completions with a
> > > zero Completer ID "prior to the initial device Configuration Write
> > > Request".  Similarly, CXL r4.0 sec 8.1.5.1 states that a Component may
> > > generate a CREDIT_RTN IP2PM message with a zero bus number after reset,
> > > which can fail ACS Source Validation and trigger an ACS Violation Error.
> > 
> > The Error Source ID records the "Requester ID" of a device. So how does
> > the "Completer ID" behavior relate here?
> > 
> > Can a device send ERR_* messages before it is initialized?
> 
> As an example, at any point in time can an Endpoint raise a Receiver
> Error due to signaling issues at the physical layer.  That could occur
> prior to the Endpoint receiving its initial device Configuration Write
> Request from which it learns its bus, device and function number.
> 
> So yes I do believe that an error message could be generated with
> a zero Requester ID.  The reason for referencing sec 2.2.9.1 is to
> make it clear that the device learns its BDF from the first Config
> Write Request and prior to that, the device uses zero as its ID.
> 
> I'm wondering if we should perform a single Config Write (e.g. to
> the Vendor ID register) immediately after issuing a SBR, FLR or coming
> out of D3hot/D3cold, to ensure the device gets its ID as early as
> possible.  However that would only shrink, not eliminate the time window
> within which the device uses a zero ID.  So we have to cope with a
> zero ID regardless.
> 
> > >  static bool source_id_valid(struct pci_dev *root, u16 id)
> > >  {
> > > +	/* ID is zero prior to initial device config (PCIe r7.1 sec 2.2.9.1) */
> > > +	if (id == 0)
> > > +		return true;
> > > +
> > >
> > 
> > What is this hunk supposed to catch?
> 
> Without this, if the Root Port is not located at 00:00.0, users would
> see a gratuitous " (invalid source)" message in dmesg for a zero
> Error Source ID.  That message would not be correct because zero *is*
> a valid Error Source ID if the device is uninitialized.
> 
> (The message was introduced by 6d69eeae8966, which is queued on pci/aer
> and which is fixed by this patch.)
> 

Yes, that's fair if the premise above is correct.

But I think you are still applying the explicit spec details for
Completer ID to Requester ID. And it seems like a logical jump.

The device *should not* send ERR_* messages before the enable bits are
set. And those require a config write, which means the device should be
initialized. So basically, the premise is not possible according to the
spec.

**BUT, I think your point is that a device *could* send spurious ERR_*
messages before it is actually initialized. IMO, this seems more like a
busted device rather than race condition gap in the spec.

All that to say, I agree this could happen, but it's not clear to me
that it is "valid" vs broken device behavior.

Thanks,
Yazen

