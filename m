Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7A1606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 23:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=NMICdWVZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgVbG5Smyz2xns;
	Fri, 04 Dec 2026 10:05:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c007::2" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796339130;
	cv=pass; b=npwpPED4R1gFsksgfkxhA5Ub1hMxGjgeNiA5XxFBmC23C1zmv8Pu+CKS4hOr4V9h2j4uWak2dy0A/1CAD0GOvBSs9SXw8tn471AYEnJnw3D/TblwhKpU47SfF6NLZv66CNXF9VNTX1J75+iAEVj+lyi58ZQy342iFckjwmn/9ByavTK1PbTrEzKSHwWdwHuHuhZ5dWiRGlsQ8wIk/sGuaottfk/M9HQtKuQ9hLLtkpHtGcwiQE7HOvcbfxQQQbvtSBinfi4N5nnenZaB+cry8BLAEGdHUqrD5NkXhO2iCIVkTssQb0V3YOqqgPVxz0ALrKcmlcGb6jzeIs/BBaYh2g==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796339130; c=relaxed/relaxed;
	bh=GyXgssagez+d+EjnioPhojRoWJURe9p7VrfQD7hvYPw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=RSx7vv4cOti/ku7nuihEnW0GpH3P7JzSu4XOeM/B6emmgSY3gKcf7GGdeMJ6RR7XuFRBxJgfp4zUF2HHirPpmzRSj130zRTjE5UUU8hqvm46d1pNEBDmhP9Dodw06MrVQ7qz7aPj67kg7PC+5RBTqaI+raZrtceeMnvOaFrPEPPjdbpf8sPf0PYR1PEeU8qzOsbhBZXc4ArCnKCAOMegnGS8DdJ4p/3R7/uQXZ4Whtr4YGNgjQGsMwE8TPcVI9tnOvTxGEA7Lvc2W2b8Uthc9DpRanVQujJ8JTkBB+16EBNVs0m4BQFsrqFKTeiKW47kbkLJHSMzKrZk9lP0WLmdfQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nokia.com; dkim=pass (2048-bit key; unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=NMICdWVZ; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c007::2; helo=mw6pr02cu001.outbound.protection.outlook.com; envelope-from=anthony.pighin@nokia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nokia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=NMICdWVZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nokia.com (client-ip=2a01:111:f403:c007::2; helo=mw6pr02cu001.outbound.protection.outlook.com; envelope-from=anthony.pighin@nokia.com; receiver=lists.ozlabs.org)
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azlp170120002.outbound.protection.outlook.com [IPv6:2a01:111:f403:c007::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgVbD71lbz2xlw
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 10:05:28 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PSQiuaa5J6TKLJ/FL1/wYQfsx7n1NoZ/dt6hZ3HP4NojdyijNvBhW2UiMAY0oCcOu6EINqxWKWGYdB9IniTw7UZqa9TLuN5NlJJHYE9h0oeWqCnh5Ax3wCHN612TsoEoRKCnIfRgrb7Sl9941MUBIRjvv5ynMa3eFKJcwM1UMyqa7nRbEN5JOwV98tWA3jIBzHESdMFqAd1Afun7kk+kQRfJa2R33jjqYhQLMxsB9+PyYbXNpjOySJek7dtSS7AHXYL6LQGGhbSa1R4wmxJJKxTdAIBbLX9bh240XbLsmcsrs8zjl47Lu1hXG6htBSfuvPzvOCGgEGwNJDn7Krhr0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GyXgssagez+d+EjnioPhojRoWJURe9p7VrfQD7hvYPw=;
 b=nRc51jh1zJtFukjhosIsLPa43Vp0nok6vhbBtu4UmtF9ygmxXXW43rGzM9A/3o8kVFMuLZZo4ul6VEJVsOEJyDOe67mmdIjFY54IVRKqWYGTsmjHw1phhCGPf22hVJOB4ezkLCRVsEL143x3n18hkMGNJPUcWe8hdfLtoVZbeEgZbIjOnYlfn8URHa/MQtgtR7k9GayRkYu1WEFgIG7HqH0Lo3GqbtCSsOmjW4DtXyCRgmGB0735EHdSVA5GHohtM9vsdvofJ8PXauFr1t53p5vD1BIq7dWNV2ecAehqqe7gNgolRqh+AY4rc9p9GALM53jKWBxmK6oPdSnjPWcZ0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GyXgssagez+d+EjnioPhojRoWJURe9p7VrfQD7hvYPw=;
 b=NMICdWVZrCZhDliKUvyuSs7StyUWIJHoD1TLzHgeHGgo2e92QiDsfjvNqkBeECMzlehq0BghxAlAOD8E/qTmQ/EiWNuDSGP9UsMj6Eg+JzYDRFuLMmhBLnloIuB562LHTIiKZzXA8VHDsBIf/EHhAHpz/sd2ruAsuYj8maOWuK85AuNoPGdZ5ZhDMV+v7AKtWICy5Osx6rEXjmFYAMqXjimFQ8e22gt2Vbag1sMV8SjqgT/W7gB3et/dUyFot7ooKkxya+4Wes1BquLxQXFdX/rtdS3D5kOb/viEYlFUGb8dcL9BJRfzYI7QbVbF4FuUZB5zbeovB+SPnx0O5ughgg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by LY0PR08MB631819.namprd08.prod.outlook.com (2603:10b6:404:22f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 23:05:07 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 23:05:07 +0000
From: Anthony Pighin <anthony.pighin@nokia.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Camelia Groza <camelia.groza@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before enabling QMan and BMan
Date: Thu,  3 Dec 2026 18:05:04 -0500
Message-ID: <20261203230504.1870935-1-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axHal0I1elB82tF_@lxl00025.wbi.nxp.com>
References: <axHal0I1elB82tF_@lxl00025.wbi.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0345.namprd03.prod.outlook.com
 (2603:10b6:610:11a::29) To BN0PR08MB6951.namprd08.prod.outlook.com
 (2603:10b6:408:128::14)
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
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|LY0PR08MB631819:EE_
X-MS-Office365-Filtering-Correlation-Id: 63daf115-e59a-4b3f-f8e7-08df5191df51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|56012099006|10067099003|261022075727099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Y20TBoSC/I8X8i2aJOKQm0uuPyvV+N1fiXGNipovakF7I68xvuRlKeTob1zxj1pueVQdstdoUtpIwlQThOroh9xBxFVBDO9+tqNckLbulDTdncF4P05hyJ6FGXH+QcfIuxFma6CzrkhkG2e/I5OtFWMDYOHmG36GZkQfHQC1+l4EBtGYRWGxQ6c2DjdwtXirwuqfMdUinrSgpASE28OkGAJAkrd6H9l9LKI1Yc5IQVsjJ53TrBEpuDbhf9+Xvrz3WL9x45ayULYrZUkNR0nHaHTLkEgjK/G9VBeLOTAHrj4GMJRSEgDntvwiZ2nOkjULOjAi5C1bMGT6FI66s4fWH3eaKpiQivnbB6e5GDynkNJwBmr9meDWXFTsNz6maQMwh5VFB/YQ+D6+N1yzgeKUVecv2fkYO5EZKJCGI96G9wiYaopWxK3zgtILYiSeo5qxjGLzB8RcddtD23Tue0WAi2KokHoZ74qKUcC9MEr3vBwfCKguMUSuVdm3cT/PAG48eLyi1s0gKG7UoDN7059SM4lCqWARBUfBxM6hTJMsa6aG473dyJC7CVQBht8zDsXD45J77c6BSNY5EGAprVkL7tIxkeZpRdnyMl+9eDjJMkNdqweKD53XCgIQNqKZnpXFW9npvvkmWzAd91KN66+F5w1Vtu34lE7j1KMazahccJw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(56012099006)(10067099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HlDOoANgG5r1iEer5HD0S6cjCrzMD66a+2Ot3/oJv37Ha+fOuIGR8WfIHiwR?=
 =?us-ascii?Q?cqCsjLCBjl+jbhWSylVSfeBa0MKaUNGIIBpNyp5Ym0V0u3Oju0mEnoj9btuu?=
 =?us-ascii?Q?WqZb+/Pux/GIJjqMaALA+tMhre6PPfbsgFFyqewVGTkU+iXn23w3TBBhHdlT?=
 =?us-ascii?Q?R5hindH/5zIiZe/adhVXooiCsgWep8mptY4y0X7DKvDAXe4ZpEnT8htOc53R?=
 =?us-ascii?Q?7MzE91gPY5XjzYy8/LFTEKc4AJX8XCx4DuYQMox4clIa6u2A7qwJYq7D4Tqx?=
 =?us-ascii?Q?qneUPT0Q5WVogmDvYnqQdxxd0MijZoH1p5GsCBpgKZFU58F8ioD/Tvqr+BYj?=
 =?us-ascii?Q?ZZqdyXSMCyFKauxRVEAHca7Gr8O7uS2YY2083zTzih/LYyoyBXoW7yE3P9j1?=
 =?us-ascii?Q?56VfSuJO2YOFaQ3GKiw6UvIbYnXW+mVpEHfvtRkvavGXHen5wrr1AKTyE+qZ?=
 =?us-ascii?Q?fl7gIT95fEofm6aL/vXy1S9p2dJ1c1niXIfnlwuBEsd+jynLo9oXBwi9xAeS?=
 =?us-ascii?Q?zBTSLefZnWBciNLJxxvoDGpc0dqbp6Ky/04CNqiryaz4v3W1VVvsjmDWg/xT?=
 =?us-ascii?Q?IcZK5cCLP+sPeh2aDY0mGym4OfmbXJW3ayp6veQSRRg+5iI/bxei1deznwSx?=
 =?us-ascii?Q?PIEGC/6CoHLEEVsKS66cSgT0BhqjLwZkUeyUD1bYTDH3unphujr77q8gm5T9?=
 =?us-ascii?Q?9+ZoBjbeOO2sjiWZh9JgLohBx1cgHiNChyVQxmgkS1tlaVgFr5rumBA1mNg2?=
 =?us-ascii?Q?GBduPnKS8JntQeTH5AouPYlO7eiuTFKN7+rRpdMgpNr/lVK3yi+0dH5V1mh6?=
 =?us-ascii?Q?vZYesySCaLICw/PxrnVWec5TX4qBbdim2W80mIUNesK1mEaY6KTO5MOf8w+h?=
 =?us-ascii?Q?OFMaKRWm8d9sjSHgl0wsY2R9WC7rXa7YECt9NXRwCi37eqTs6N9zlM8f3KQA?=
 =?us-ascii?Q?lfQnZ0Zc0Rt0W6roIof3vzNIk/MZfXSgpfip5dNv0ti7/B71MDCrhIMVPj9w?=
 =?us-ascii?Q?lhwtWTeExzYg1wMNkKKzCY0xjKmrNtovCxu37pyndms3IGVeV471yNjYD8aC?=
 =?us-ascii?Q?2ZYM06p7xbAe4CMF1OvKdYhQGj6G9jH2UPJl8IfkhiA8Xqm74XRJYGNKJAea?=
 =?us-ascii?Q?Kd8Wbya2l7JBrSe+f0zSUHlpSckiihgo3L1w5E83Nw6FmZyH+vphWPxPIkRZ?=
 =?us-ascii?Q?1no6d3rpP0DUIRM0/5K13FmZXMIOsLIivwDxxWxnNNIAsb3AAX0lgpMdzZbi?=
 =?us-ascii?Q?Ooi2wahdXyDS8UaI0mwelssbtQyfjpOvrHoqh4ibTme3kenIjfNWrWiSaU3w?=
 =?us-ascii?Q?/jasJBHZXywU/c7VoLntxSFsR2FNL7v5C17p3VwmRQnc0xWoNiqekEUC98dD?=
 =?us-ascii?Q?gXKIfEsXmYIUXvQaUSeDqo9XZKAGDSs2q7clYeORIbpcwboNGLtGYs+0Te9s?=
 =?us-ascii?Q?VU35bfxoUQMTndAp08FVcfcQV1bGHYEfGK9Aj8BRETRjqABvO5ZPpxD1291x?=
 =?us-ascii?Q?1uVaKDllpIs6JmUEXl8GYelJJFi5nLg7PrUWkcMCk6NftgWREYUgqx62BRaB?=
 =?us-ascii?Q?ZmUPgWXAx6nF72seuUEa4Hg5NsaLPsGbbrh8I31xiMs9frh2zzAvp4hzDGHO?=
 =?us-ascii?Q?h3p2ClyB3FqgnCNnYGvEhlU/utF5UbNJF/3SmB56W6odCcmDVgXX1SjywFaW?=
 =?us-ascii?Q?t6toAdM1JcSq5nPU3Hq7kVc6UuPUQTSkAk98YJG3L+2uerrrRPJYHAhaygt9?=
 =?us-ascii?Q?Oe/FbQF1sjnQpUbjheIvitPBRjsQF3U=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63daf115-e59a-4b3f-f8e7-08df5191df51
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:05:07.1181
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ehNk8R6LBqA4/6DvNsfkdvD150yaaLufSx3TcjFf7z/QVDtCMKZJUQB32trMG5R9EEceVGjGf97wfTuvrXJUM5teuOvuvSz1h02WuGSXufM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR08MB631819
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

On Thu, Dec 03, 2026 at 11:52:15PM +0200, Vladimir Oltean wrote:
> You're not being clear. Does your UEFI boot firmware actually produce
> such a dirty cache line for FBPR? It means the firmware has also written
> in the FBPR DRAM area, it's not sufficient to have mapped it.

No, not that I have been able to show. On our board FBPR lies inside an
EfiLoaderCode allocation, so the boot chain most likely wrote it, but in
eight boots no line of FBPR was still cached when BMan was given it.

> What problem were you actually seeing that led you to send this patch?

Rare crashes in the DPAA Rx path during boot, on a buffer at physical
address 0 (x4 is phys_to_virt(0)):

  [   20.202676] Unable to handle kernel paging request at virtual address ffff4bcd800000f8
  [   20.258552] Internal error: Oops: 96000005 [#1] PREEMPT SMP
  [   20.341545] pc : rx_default_dqrr+0x30c/0x530 [fsl_dpa]
  [   20.346687] lr : rx_default_dqrr+0x2fc/0x530 [fsl_dpa]
  [   20.412177] x5 : 0000000000000000 x4 : ffff4bcd80000000 x3 : ffffdec2e49fe008
  [   20.430868] Call trace:
  [   20.433305]  rx_default_dqrr+0x30c/0x530 [fsl_dpa]
  [   20.438095]  __poll_portal_fast+0x190/0x1b0
  [   20.442276]  qman_p_poll_dqrr+0x1c/0x30
  [   20.446105]  dpaa_eth_poll+0x30/0xc0 [fsl_dpa]

After the fact, we added a check to rx_default_dqrr() that drops any
frame whose buffer address is zero and logs the first five. One board
then logged, at boot:

  rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=97, status=0x4
  rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=342, status=0x4
  rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=342, status=0x4
  rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=342, status=0x4
  rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=342, status=0x4

The address is zero but the offset, length and status are real, so FMan
received into zero-address buffers acquired from BMan, rather than QMan
handing out a zeroed FD. I found no software path that releases a zero
address into the pool.

A zeroed FBPR fits that. It holds eight buffer addresses, so the five
logged, all within 90 ms, fit one zeroed record. What I have not found
is what zeroes it on the failing boots.

Thanks,
Anthony

