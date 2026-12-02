Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DB7606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 20:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lo+cJHU3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfq6Y6QxPz3cHt;
	Thu, 03 Dec 2026 07:26:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c112::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796243205;
	cv=pass; b=c+ZkjuiUsXGYr0d0rz1wT6UHYUdQx9PP2d40Hod06xnCXmLrMTevyoOSEWdj4jAJ3UcfM28Fxr2rQg07latKRf+l5KXmCOMVeKU62dvBLryNNEmS2Saj020X0pWebZDtzxU6CLTFaIDvrO+Eu1WXs1whjavZ2l35sWn6qW5YgeKiJyOc4HwaBT/N69P/afqtIx/ybv5KxyxntYUGR5PsZqUFBaoFCv+KsaperK1HKGVF3ad08vDXs+1Dznhf0XB423NTzcOGi0D+euO3pfGNJdMSmO0RKMXnzDG5NhWcAN5UZYVvzFR3IxrqdHmaJ9FgskBxpu5rHwTlO0vsQwQtCg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796243205; c=relaxed/relaxed;
	bh=z8ruV1Xw0oBP6veReXmCw243nslxEfe7M5FJ7/tMKlk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=gTKh5ONDmOSJHhNTecpMhgJMxd43M8AXyzhCFx00toLcZDNlF9T03kQw6aLmooOslVRFvjh8w/XFk1E1LEmncxjSZAZdAJ2adyGAVPe9+Ew4a2i2N91XCOdkmres3BKj21lyWhXA51VU4fw9ZMtXTBRM0I39oIddBzC6wA8p4ffGdzcyScaAvL1G1vPUSYoILLq6pbYnD3XLgXey85hDrYZW7U0O9+1augK6g5JGNRDN6tNkBRMb0a0GZb9bUaRVSK/fEJqSiNwJFL95uDebZilxW2562RMxqc9yGGd5teEESXFiyC222IMLWx3BUckaMFokn3us6MbHv1h8QTsRhA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lo+cJHU3; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c112::7; helo=cy3pr05cu001.outbound.protection.outlook.com; envelope-from=yazen.ghannam@amd.com; receiver=lists.ozlabs.org) smtp.mailfrom=amd.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lo+cJHU3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amd.com (client-ip=2a01:111:f403:c112::7; helo=cy3pr05cu001.outbound.protection.outlook.com; envelope-from=yazen.ghannam@amd.com; receiver=lists.ozlabs.org)
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c112::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfq6W691cz3cH9
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 07:26:43 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ghpr4jsoAfPZh2rCEQDg4Z3H/VNyToUV8Sh1yQeLsdxgxvljUwDVtYuzMQ14vgKyeIUPy8Y4F/P5knwNhF7Xqj/6wQUQBDmWdFeR471OHxl7aczkrt27ShMutQzQ0yufdY4/r8TQh7AOGvRObHSpCEPnjXmJMHXdbw8KuhQbyXPA7P3ueKXk5TjvA2mducuYZ61C+xc0GLuLFwzBnq3oV81USOeeloHMsTIZNGFF/GJnLDeN5yqYdgd+EN3JocsmoKwUYGWMEpZEn3AcpJ3YhyRBZiZnyy8AyN/Lh3JNGWcuAQvtlA0P5Q1zYAphxBP/bnKfz0vn02EWTlqmmLP6pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z8ruV1Xw0oBP6veReXmCw243nslxEfe7M5FJ7/tMKlk=;
 b=ni2iSzr95OQsaoMtdeI3i9Vd8qcM74dBceCr0XtxJNvI4iPBSnK/Ov03X7gSPy2rHxU8694OL29Di8ZpX9xoe7ybZe4otrD1bvz9T1BPcJpCsHA20/GQl8Iw7yvltkqOBmCAKXu32vWYmMfaMiZGP4uYlf0jaqivRjT6nJpcelZEWma6T7zAWcK9TlEjwmpBfpREDJMgkLHcHhr6b+NBwQHG04ihsu5vzQ4BEl4G7nq2Vl6V0TmOYKBwYY326ssPPlEAVP0Heyt6RU/gK9esT5i2GQAB6e+RMX7DWjKZsi5nXcSBw5Y0gaHgRDoGjHHFYx0wjM/Ha6Ak0akSb8miqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z8ruV1Xw0oBP6veReXmCw243nslxEfe7M5FJ7/tMKlk=;
 b=Lo+cJHU3LT2LxMYi2MTpW3wmcEVgl8L5l7kyMewPscjE7NVM/1ogymW+CSCHZaKPNy1Wboiiq0SLGQZhY+M9jJv428H114aLh0vqswyK2jpmYYubWyoNYb16yns2pWjdLY7YRAhaZH2Vmstu4RVWSs7rjdSDJT48Ulq12fhlB30=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from EAYPR12MB923140.namprd12.prod.outlook.com
 (2603:10b6:303:2fd::15) by DS0PR12MB8200.namprd12.prod.outlook.com
 (2603:10b6:8:f5::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:26:21 +0000
Received: from EAYPR12MB923140.namprd12.prod.outlook.com
 ([fe80::b986:8b81:beda:c167]) by EAYPR12MB923140.namprd12.prod.outlook.com
 ([fe80::b986:8b81:beda:c167%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:26:21 +0000
Date: Wed, 2 Dec 2026 15:26:12 -0500
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: Bjorn Helgaas <helgaas@kernel.org>, linux-pci@vger.kernel.org,
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>,
	Sathyanarayanan Kuppuswamy <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Keith Busch <kbusch@kernel.org>,
	Maciej Grochowski <Maciej.Grochowski@sony.com>,
	Sizhe Liu <liusizhe5@huawei.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Oliver OHalloran <oohall@gmail.com>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] PCI/DPC: Document spec update on Surprise Down errors
Message-ID: <20261202202612.GA10528@yaz-khff2.amd.com>
References: <b52d25c02c4268d2f832b74c1abbcb20a01691f3.1796212287.git.lukas@wunner.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b52d25c02c4268d2f832b74c1abbcb20a01691f3.1796212287.git.lukas@wunner.de>
X-ClientProxiedBy: IA1P220CA0009.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:461::6) To EAYPR12MB923140.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: EAYPR12MB923140:EE_|DS0PR12MB8200:EE_
X-MS-Office365-Filtering-Correlation-Id: 324ab2ab-8e22-4f19-ed1c-08df50b28739
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|22082099003|18002099003|6133799003|261009223027099003|261009221227099003|3023799007|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|5023799004|11063799006|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	2JI3GD3YEOYdcg7hAAHugc1NM90O9m9Nsu0HMAY6Szu1H8bzt34WJYOKR4hQ1kCrDOpA89HezBTJj21P8cPcNAdTQZE582ksHMashsV3m/Uc212YhXXvwCfb9uBhyX+TqtOpseGfe3oOqfXIaZcRQGTUiXWn3EfYdnP7EITXaEN4nwFpn3pEREiq8720Zri2E0baMHbOol24YnxEoCxoegjhXCVWqMOTJ7cbmrxdCJAAmkfW+fEsitnefWEJko2UOnhWL78KutB5JPqMLp7xgGOx18PRLm9CZmLZvOd7BM7BBGQ+5vTzxPvL2az+Gh3Yq0JrZOkQTB7hXZH85wMiile2HHU0YObuSyKRhZkHRi0NB007e86jXOYRiHc7vit+IEcwPcFaua0gnBvPfbxQxGKN6KH3FrCiwtT9FCHO06pziGv+af4viQlp+82iEBGPM4SYYFLfPE9hkXwO3G+jSISxWbQC8DjOXOzH7OuSjGTYejabnMVhVdsC5/wvjbxS8Nmwa943TdtmkWaOuEZ7ziUdFP0v/2QaxFs5MUu88dJhP7uhQso2ddtHxQP3yjMHhXebdpChS7oe6xjl2WWYCQ0Agt7+HpKkjPZe1DqBjGP3lnHSi4Ka3z/zbxr1KjFpd5dRXionXFT+s8vP84tdPtMExqSTbOY6vsRUO349Y1U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:EAYPR12MB923140.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(6133799003)(261009223027099003)(261009221227099003)(3023799007)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(5023799004)(11063799006)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sWwbxUbCQjctBLafKSen9350Yhhiyf8Mi18Rd0D9aQ5XAOiu97CoxG4W6EnL?=
 =?us-ascii?Q?mmM+dqSCzfOsaTbhpUIg3kMPUD9DLkMuN/+3BqutUSo4Pok/W/5yDa2owa+V?=
 =?us-ascii?Q?V49CIjTE4O6N+QgKRqwgi9x8ZSgNIuq4Bcj+mJFct/MLUDwoTMz4U/k6BA7M?=
 =?us-ascii?Q?/wuZlJ0zwbeqOmMEskX7NwQo2oomegbEEOlyvLgkWdR1+NxrZoVB7Gf0KMp1?=
 =?us-ascii?Q?zrkQYW+7uy3if2KPtlG5a1uzU1oVg5lD1QlnOuWdyka/eRNiy+9+FAjsU8bD?=
 =?us-ascii?Q?g5sONWLyECjjLufznKlrVa5Aa1gbtPNgm7Re2XLi2wm1lBEnZkEmtN1JfGov?=
 =?us-ascii?Q?zKJfMBIVLUqvioA/pI3+DQRwq5AUe4K1jLMuIiJ+YlL2AxfzmLHd5qvXwwV/?=
 =?us-ascii?Q?Fx9DoDpSqz1846zBn7khcqMXmcOWDJLwVPkhvAYo2DldL9XCCHlu37P71RZx?=
 =?us-ascii?Q?y+DOYwTE1tdkaRwRuj8AROYPZMgazVklNpCNowJUyZ7EFANiTGOnp0x28QlI?=
 =?us-ascii?Q?fMPcSPJXAe+u9yT5tUETXRfBSqdND/y/o4huWB7GKPHcpft8kRjWj0kzy3V7?=
 =?us-ascii?Q?uss3BSAyuSIs6BunyCY4+rcmFU1tWNgrHbq2tbyR3Qv9L1FkrDIIKZ+I9PIF?=
 =?us-ascii?Q?a27+BZdslIfoOBl0JzGrwXHMLoZU1YUPQMGQet1fwW5kTqjRtkL+/Vd9QYUJ?=
 =?us-ascii?Q?9HhzDSttLpD56oTivGyaP+naPQTsbSlPnbYpk0+jod3TVhpk4L8ALppJO36S?=
 =?us-ascii?Q?JJlDoVSq95eJTJY1On9JgeCejwB0Htrm9HV+tuG/z/DxuoJCner+KxfyVolo?=
 =?us-ascii?Q?N6Wokpt/Hnh7g8n2qk/eSZ6XitQiUSEhEPVMuhWv3L+g3tHfFZ+OPmoS/VG0?=
 =?us-ascii?Q?jJ+mf956GdE19SBgGTAZS1hgSPcTRKkuYs6QkCBRE2lznTG0ElG9hwEtQNLA?=
 =?us-ascii?Q?gOOInOAjX7mTjjOyQXd1xcVHEOvAg3rA/1jvS7waDWE4QdznMG8o3olv/4+q?=
 =?us-ascii?Q?4lWqPtottXMOQaQUPPe9Fpcoue/zk2+8MbAaQjT7zP0VCZ9UIiDJmgVVjoUi?=
 =?us-ascii?Q?eeqnoTcPj5XPeKRLfA/qTwibXis5RK6o86pRlgsyJ2r8nDNQVB0QMgQPfrQh?=
 =?us-ascii?Q?dzVLfGugra0TcrFWpdm0YTUV9Kkp0MZ9OESqjNF3r4baX3lUf3OyHlmEGKTh?=
 =?us-ascii?Q?GFRqhN1Aepgxilh+d2NxLksZgZBxJeOI2ip8aaqwOrY9g6Yh9boyFcxEBt5V?=
 =?us-ascii?Q?MqISa1VoY+PBsZ9bmbT4CO7v+c3oICpMh7vbn1+Y2ypS5fCnFd65R/j+Ol4m?=
 =?us-ascii?Q?qQRTAgU4CelrZSVsVUeG1R4QPPvVgl2ff6RRei3TzaXH29IXcZ0jlTFMzuCn?=
 =?us-ascii?Q?x3YDtd6hnMrV+wLD9//TBWvmV9bKMLFCzJ+b7s7RIoZWyHvw/GOgDi5Qt3y6?=
 =?us-ascii?Q?Ae4wVPGHt5Tedh3kPpFgYeDSJAWbEgK21fGrSRoOONlv9eKQtOpqVCDAkXRc?=
 =?us-ascii?Q?XG9h1jm0OL+mRgrXOarBygD0sgcYXWba51Kwitavscax2glvh6M1EZVugyx4?=
 =?us-ascii?Q?08kLA+ToIjSU0GnKQJ41GtYLcL9MGHpe8rnq8Tk542g+Q9CNP6gXPGxh8bj2?=
 =?us-ascii?Q?2Lc8qK3A/SUIFiQNLIKrE4dK89dtt2yg1tpEyVFYX/qIRBj73+PcAmEe3Pkq?=
 =?us-ascii?Q?lb1ij2nJNpYmfTfod9VLRZgPl+63klpvq2Iw32IqbkLGsf2S?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 324ab2ab-8e22-4f19-ed1c-08df50b28739
X-MS-Exchange-CrossTenant-AuthSource: EAYPR12MB923140.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:26:21.4222
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8+M8CPGKEMkR7RW2TT+H2kKsDUCyL4IqB5Gu7vDb/Y7/pzgzJBXkmibv9fl107ZLxyMlFZhWPt3iD+I0XUxBJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8200
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 01:04:00PM +0100, Lukas Wunner wrote:
> When PCIe r1.1 introduced hotplug support in 2005, sec 3.2.1 was amended
> to state that a transition from DL_Active to DL_Inactive must not cause a
> Surprise Down error on hotplug ports capable of surprise removal.
> 
> But when PCIe r3.1 introduced DPC support in 2014, sec 6.7.6 was added
> which states that:
> 
>    "Async removal may result in a transition from DL_Active to DL_Down in
>     the Downstream Port. This transition may result in a Surprise Down
>     error."
> 
> I raised this contradiction with our representative at the PCISIG Protocol
> Working Group.  He noted that DL_Down is likewise nonsensical because it
> is a Status Output, not a State (sec 3.2).  The PWG recently approved the
> following new language for sec 6.7.6 as erratum B157, which will appear in
> the next revision, either r7.1.1 or r7.2:
> 
>    "Async removal may result in a transition from DL_Active to DL_Inactive
>     in the Downstream Port.  Error handling for this transition is defined
>     in Section 3.2.1."
> 
> Commit 2ae8fbbe1cd4 ("PCI/DPC: Ignore Surprise Down error on hot removal")
> changed the DPC driver to handle Surprise Down errors per the old language
> in sec 6.7.6.  This was needed for AMD Epyc systems.  No Intel system is
> affected.
> 
> Document the spec update in the code comment introduced by the commit to
> make it clear that the old spec language should not be followed by new
> hardware implementations.
> 
> The functionality introduced by the commit might still be useful beyond
> systems which adhere to the legacy behavior of sec 6.7.6:  Sec 3.2.1 does
> allow Surprise Down errors on non-surprise-capable hotplug ports.  pciehp
> binds to such ports and handles removal on Surprise Down.  It makes sense
> for the DPC driver not to interfere with pciehp in such cases.
> 
> Fixes: 2ae8fbbe1cd4 ("PCI/DPC: Ignore Surprise Down error on hot removal")
> Signed-off-by: Lukas Wunner <lukas@wunner.de>
> Cc: stable@vger.kernel.org # v6.9+
> ---
>  drivers/pci/pcie/dpc.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
> index e030811..5538dde 100644
> --- a/drivers/pci/pcie/dpc.c
> +++ b/drivers/pci/pcie/dpc.c
> @@ -374,8 +374,10 @@ static irqreturn_t dpc_handler(int irq, void *context)
>  	struct pci_dev *pdev = context;
>  
>  	/*
> -	 * According to PCIe r6.0 sec 6.7.6, errors are an expected side effect
> -	 * of async removal and should be ignored by software.
> +	 * From PCIe r3.1 to r7.1, sec 6.7.6 allowed Surprise Down errors as
> +	 * a side effect of async removal which should be ignored by software.
> +	 * Newer revisions point to sec 3.2.1 instead, whereby Surprise Down
> +	 * errors are blocked on hotplug ports capable of surprise removal.
>  	 */
>  	if (dpc_is_surprise_removal(pdev)) {
>  		dpc_handle_surprise_removal(pdev);
> -- 
>

Why does a code comment change need to be backported as a fix?

Also, the original comment was correct until a recent spec change. So
this isn't a fix but rather just an update. And the spec change isn't
published yet either.

Maybe it would be better to just stop including spec citations in code
comments and just leave them for commit messages. Any thoughts?

Thanks,
Yazen

