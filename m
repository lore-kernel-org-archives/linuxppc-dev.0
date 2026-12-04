Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31860606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 23:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=UG6wIbkS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh7SN6bwwz2yQJ;
	Sat, 05 Dec 2026 10:46:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c107::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796428004;
	cv=pass; b=Y1T9v9o0+6uNd/qUOEfomdrJi1hbpag/ZQzxKQFxf5zUlpGtHxodyK8yrYivxaESkd+jlRvt7yi8fxoECkNevCVcr0Up76IPkANOIqb2443SHlCqOdHZXhxEVFmL/8vgU0gRtjT9Fn5QI1W2rCgis+aqh0X4D3OvsefRp4dQOKpfoViRQ9jhWvFEt2HU+im2n3b0JSzotcW/viTHgi6u1RE5dFY5mYX9GicjT1/XmDsSKZmciqsSuaRSsVHPchh5vbyzFlbOdYaKeoSR93Bvps30jxaA/ubUbmdeoo0Ksjm0hGIMf2NXdmVGkU0tEpeZhsl0QbLZB6G9mNe5Voc5Dw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796428004; c=relaxed/relaxed;
	bh=ogc5Bg0m1ufCUih1MMtp47IeoXauDFM6ONmriFRtn6M=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=MEbwFDArRen76uCvRPGUDQLa2RA8gyKcG9X06Sm58rdVdlb+2viA+1csqZV8jSfte3P98D8NVWDoSGHSHy4VWhiQhpRRHvmM6Jk9IBfw5bMpPlQhPLdsxmdgN7XUduq6TZJAOvzYEnT3vv7Fv8l8KGk5wpkj+EYtB0zdI32HK8Ei6wfCcS0PtB0dYc6rn60onx1J8/sn4DYgQ4+YeyqbfDOspiCOzgb0fPxEt+fAeDvDog9JxmyNQyzSPEL4EuGtdFOD/+XIq5YR8+OryhCC9amHvUv/pzTNEyRso2hv2wlicsiFdiX8hb+Zq+Ef/gDM84ze6eX3i7lsa1PGEA1FoA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nokia.com; dkim=pass (2048-bit key; unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=UG6wIbkS; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c107::1; helo=ph8pr06cu001.outbound.protection.outlook.com; envelope-from=anthony.pighin@nokia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nokia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=UG6wIbkS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nokia.com (client-ip=2a01:111:f403:c107::1; helo=ph8pr06cu001.outbound.protection.outlook.com; envelope-from=anthony.pighin@nokia.com; receiver=lists.ozlabs.org)
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azlp170120001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c107::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh7SM2B3Pz2yLY
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 10:46:42 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kL+21H0xoDb3Prnu59bcraaFGQKpMuKXjd/zAjlp/aGAnVbW+l/K0Gqrev3QEYxb/edTgTIuT7s/f//X8DrLc8bp4JuQmqvP89POTi6CB57BgbPyznb7QExOmfRSWZPN3B0FCTy8HaBm8abSOFPjmSWSXJu7dFSBRkclhHEaSVNnaDiliqtEQVWfExtCps8Qc6+ybzqNNvDHDmuomQAE5sUJ8jgLDlFcf5GKMpDa2E+UESd8CZrztwZx+P2N/pR1+ARmNrSii9m1UQe8Sz3vS756Xrl1KysaL3P8V0dJDBtBGTIxNwRbWXNGjFGIPKUXAP9g9MtF0BtGG9FCgn8UYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ogc5Bg0m1ufCUih1MMtp47IeoXauDFM6ONmriFRtn6M=;
 b=mFfhBfWEstDe0P2pyG1vZ52qi3MPCOp2fYy7ABl53FaIihZk3aW5W+8pn6S/rTWyWqQD7FdNQZ+1mP/m8yraL2adn+MO02dy+hA6IlEKd0wz5ntTFyhUokV2e5H4AcrI/HqqaeiRI5Lg3Co2GwEPhrgLFe64VpBHVor9uht+nc1PMSNYFxuMZXKzQ8RnfRZ+4gikT5+QPP6t0GL9qHcm5146H//cpeYvA2zZoB3ddRnMmyNOkEIzzSx8Qbuvf1envZl3jB3SIATpQLhDjvUlyy8SvcbRTHL/jwacT/SVKp2o6BuxB9sK1MlkBJhn5hww2UK6DwwrmBupNk++5BDSAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ogc5Bg0m1ufCUih1MMtp47IeoXauDFM6ONmriFRtn6M=;
 b=UG6wIbkS63TJcSMf12Lsg3o4XXfQmqXxx6gA5qiJPDjZOCjKFAkWXxEXzg4RA1To9v5Kk991glqTP6q+sKDkOXA4yPYHqxZFUhEPyPvCwJk7g56273XLt9VRUUWtR0ntYjxh4rxzXrJA+AecR27hDQSchTWVsxKo++0rH6tfkVEhloBfuYCp2ZcWHtlPvkxRwLyEiyrg/xycOlJcdeWS83Exy1y0nXJ0+MqHOlWQNbFci1GsUCD8cJyx5yQnjetu2JEfv3rDYx8Evp0irBm0yXpKkDjcKqZEI4GUVLXRWAdlQ1Z3wvfVlaLC6fWbuc9WHB48zJwwn/Il0nEviO5uvA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by DS0PR08MB8633.namprd08.prod.outlook.com (2603:10b6:8:12a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 23:46:21 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 23:46:21 +0000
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
Date: Fri,  4 Dec 2026 18:46:17 -0500
Message-ID: <20261204234617.3319645-1-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axMChNuwRg7sgtyd@skbuf>
References: <axMChNuwRg7sgtyd@skbuf>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SN7PR04CA0092.namprd04.prod.outlook.com
 (2603:10b6:806:122::7) To BN0PR08MB6951.namprd08.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|DS0PR08MB8633:EE_
X-MS-Office365-Filtering-Correlation-Id: fe5adf3c-5037-4de5-9965-08df5260cc73
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|6133799003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	KieiWeAE6hWUEa5aerfSLTaOSoiD5/GMqp0364ahm89SLfLayJY3w4wouqzpIt+zqO/AxXNwcJxvWUVgs1wgv1hQ7j9N6iR8qu95/ZzVMFIbIlsf9Kimx+Oq8BqYCq+6hhdfdbi6+K46rUUZUwLr7l0qjy7pwlU4e7zjJQz0krwmat4SFhEQTPmx+xqFRe+lAUmqdaYRDI/mUqFemepTjEokx04D2QwMp/tjK+z3Q5rPVmv6wtvm7XChlF+gHPZvgKLU/6h1eWGa8L/Xn/j7fYa4+uWUIF6i6a8DvtB3fG9CEHtPO3HqwnePHTCOlpF4o7WZ1jpa0Qikow5c8Q2HOvANkcoM8anN7GFBtfTefqR5Jzp3x+JzerjnOvFEoLJJJ6X2QV+E7KdMED+gVLSDHyWGjpazftwxWbmw5UX4cAuOz+BpVDH2diYBBW4vtE+2hL+ab8vFpu19Vk/A27FNSca2pUaqKsRHHL2x3vmTirn+r+sEG30BM6U0gR82v3mLdXuTVbkV9zO5kgmuyQBceqiD8vJQ7rh+gmxkDtpZyHflLmJt2x8av2EuNvQ1QDbiZSvY9NZbQ7443wnvr1MtMdkyxK6fdsxIG44j9ZnJajs3nkoc4lKKe2e649PchzM3bGacSe1WfiKFlhxJaTbWbXFG17qqc5wM/zH/eNfO008=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+tnsOUe4DtEhV/SddeJ0cNR1QoUKzbmm6/dXMnX+34V0bMqeoG8U/hokrG6m?=
 =?us-ascii?Q?ZdEQ929MSgWrSG09na7RYzGVJ7og4NtPrKdpEnk9bkJXDtOzMoQ5RznPw1Dk?=
 =?us-ascii?Q?xcKmkF6k5zgGIyst1mA9bOlEpBw5Hdrh8vHZMYvGSXek7Mt0uGAh4Mqq9pXP?=
 =?us-ascii?Q?cfyuGvWMkVCqpkgvTi80OaHB/jTTwdff2WBOC5NI7dCAUHCLObgxiMDrigjU?=
 =?us-ascii?Q?x5ATb9gZjpgD+6Qh5w5oTueFOzXCahJNvBrCnsKOtgGlXI25gxRyJu0BScFf?=
 =?us-ascii?Q?FaGvlSvRiAej9ZUXwWF1xUMHrNJ7CG85N8GlvL4sWQSxQS6oJM7fctOVog05?=
 =?us-ascii?Q?nEwn1+PPupM348nbCp+UylBk74cNlND6HhutQ1xWsLoChzBZtN7PQ2Bma65o?=
 =?us-ascii?Q?jA/eS/f3uI2KP//+j4HYWsJ004wrHYh7GEkgGs5abKsC6MPpoOc/XP4kA1Ni?=
 =?us-ascii?Q?/hC6jwgVKLhrk/9iLexoGpzOmyf4xaSd91RYA/UtyY7FBKWTt8tGVnjWhtf+?=
 =?us-ascii?Q?fyoEzAQ+wvWZeU74/eqKZaqRLrMHfO231DmRPkmZbIeGltMbi5U+dF2kHzv+?=
 =?us-ascii?Q?VdCh9Hz32LENNZDwtaoDgejD1FwF3AkzNNajBGFv3ODvMU2XlSfEVAutM0mZ?=
 =?us-ascii?Q?RzVX+1MMQe0NICyDOoianiqCOOrPxkE4czgT+zz54dmmCuasquiA8YJ4aXo0?=
 =?us-ascii?Q?0E5ACrkqm2ehjBSN6u4rKPxm5mX1X25JF8xNNZ6mZWd7XQJ/gh7Tqm8zJTX5?=
 =?us-ascii?Q?i+aZAbWAYca4Eaw0vKDhZ6fko7uR/sXvThjxXcfNsA4wjrEmmDGKoDq6vG5M?=
 =?us-ascii?Q?SYKF5ukGzFINZtpLBDWzhDEfTOEGtZyq6UU/QtyD3jTFUrvG99Lf9gj9Y9ki?=
 =?us-ascii?Q?UCQBo1UxvFebWgCzaCeJALK2GSl+E/rg07WDhtp8XA2q5aeQnhmr9+ayPKtY?=
 =?us-ascii?Q?rV5iFmROAhtpsY48FOeZnC11NJSj7/42hVtRxajOvqj2awaMU/ET1+tSgwM4?=
 =?us-ascii?Q?Pe4b3VybmmvZeh9IvdJClKkoWuH1lJAwQD5Vhelzb0rC+IfDP4owUeTddRk9?=
 =?us-ascii?Q?SS3J2ZERyvuKIxHCTi5RvRoOA6VkPy2u8iO4ZHxSTAZMVsrOgYSe3tNnaawc?=
 =?us-ascii?Q?2o5zedGTnGwdzSB96eH8JQ6qbmn+X7NqWgIXGfMbw1m8LNi9S4NobxU5j1bE?=
 =?us-ascii?Q?z4IynlEawifxUnNzFRZWASXHcZjrG8XLMa+RHRW17xBebL3n16VZ9Z3Ej5GD?=
 =?us-ascii?Q?Ui0ofgsyVxhfRyTiUaf8LVaVkChZQPZNgK+oJ/L4jiqfc9N6dFOc8V8xOxYg?=
 =?us-ascii?Q?KBtRQhtSd6ULeMYhtLTCO5gHqMrac0iQl9ZLS4OrPWuG4oAnL//7sbXTSnAp?=
 =?us-ascii?Q?k487LFXY/8RtdaaqVsHfZ771SKs3yB/5f7T8Rv27yuTR2xJ0IpNx1N7BIL8U?=
 =?us-ascii?Q?Gu7wWZPQpitm8+NsfJBpf77RcyNm0v9HcDOxKdVcK4Apruy+MORNM7L72xky?=
 =?us-ascii?Q?bSu2MP3AZAQVR51nduoPQLJkluL8HjNnzfiysKnQZ4hkZc6WWqF7yoqu+PO5?=
 =?us-ascii?Q?V6Y7ZZ7JDpw+/K38qEYVf75R9zOyWpyEG9Pfteg2BJwecBh22pkU3z2mGjyI?=
 =?us-ascii?Q?U+fqYrtaC0+moLL83OiPwlE0GcT6QCfVDn7BjFk3IqO4+cgTAwbZt/i1Q6/8?=
 =?us-ascii?Q?DbaWCsNTQNFWyDuc42pkARmxt2W6C6qQJdn36wEYErsfI7+YMMH+yTWuJTTa?=
 =?us-ascii?Q?R4dvEunaN+QDbkWaJQO2GqHBBGlLieE=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe5adf3c-5037-4de5-9965-08df5260cc73
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 23:46:21.3263
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: REgG0GTXrQmHlkwijsVNw5fI1iLMCZJhBdcTHfJSBVxleKggg9IccBwAcQzQRdN1ahH9aUQ16kHaF9utJimbeePbXkdTsE5S12QtyqwwjvI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR08MB8633
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

On Fri, Dec 04, 2026 at 10:49:37PM +0200, Vladimir Oltean wrote:
> I refuse this Tested-by tag.

Fair enough, and sorry for the confusion. I meant only that I had
tested your patch, not that it guarantees a fix of our field issue.

> Now somebody else has given you a hint that issue C exists, and you
> happily injected another fault that confirms issue C exists.

I take the point about my earlier conclusions. We have been working
around this since 2021, and I let the enthusiasm for a root cause get
ahead of the evidence.

However, I don't think the two tests are the same. For FBPR I wrote
data the hardware would never produce. This hook writes no data. On
one release it forces a migration, and on the next a nested release,
both in the window the unpatched code leaves open. The scheduler can
make that migration on its own. That does not prove the field hits are
this race, and I don't claim it does. But it is the best indication
we have, and it was built directly on your analysis.

> But there's no better
> way than checking the reproduction interval of the issue in the original
> system, and gaining a certain confidence level by soak testing in the
> same conditions, say, by twice or 3 times that amount of time. So, see
> you in a week from now with the tag, I expect no less.

The hits are closer to six months apart, so a soak at two or three
times that interval is 12 to 18 months. I will do that, but a clean
run doesn't prove much either, since the trigger is a rare preemption
at the wrong moment. Whether or not it is our issue, your patch fixes
a real bug. We will carry it in our test kernels, and I will report
back if the symptom returns. If there are other tests you would like
me to run, I'm happy to.

> I'll wait until I have more confidence that the PFDR issue fixes the bug
> I'm tracking, then I will submit it.

That works for me. I'll leave both fixes with you, the RCR one and the
QMan one, and won't send a v2.

Thanks again for all the effort you have put into this issue.

Regards,
Anthony

