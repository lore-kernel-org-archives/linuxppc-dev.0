Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33651606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 14:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=pWMaRvL9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgtX11BkKz2y2f;
	Sat, 05 Dec 2026 01:04:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c001::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796393041;
	cv=pass; b=R77wJ135DXcC5WOgJnvv14cMF7f1sk4HIZuq7uB/OazGFFnWmrqJexagWoRicqKLGgN75P37NqGhD4OFI42c3Gh4Da21yZyS97bQkjYVshIUlBgN3QRsYTPtKphkAzVDFeKNX0L1Uy54j1Ax3m+JX9NBD9HGyAA6KN3Jli4J2kpbGZwLxhtnGS+KNb/sA+ks4YP9ZWSHB14+ThhttwAWrd6siHdNRzxrH83TqiVnGBPP7m3ifHmnDtXb725YlW+gAN3W/2QWFUlfYUMzqpI0G/CAJ7UHf4IX+H9F0oUVItvFbq5B7jUKsorDi+esdyNBeT27GRVyJ4+q20jvi9AB2Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796393041; c=relaxed/relaxed;
	bh=ugOgCRcheR0uocruH0DdjQ76ifFd2pK1AspyoN7iqgw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Jsl1Mif3e2Uqk4VmxIjL8F3sT5EIiT283ndASPVguVrTeXr2++m/Z0TnEbBHNmSeGooClOSXt4zq8M6WwpJ3DV39LoDka5IkN2W6gRbBxDKvFS7LAzlORDBws52Z4iIUgO3HhO+jkztcnPIUdwCwLn8dZOtRqJ7JIvMkkWtmdva1v+QhLvrkhBu0HgIPxfYUws2PZfzUUgkzJ4qwzRFmX/KFQpuEZopPYg4jY+1FDZlvWRqME4GsAzbk7oaxFFRDJZGMCxvgRovorv1HCrr+EmaRTsTxKOmBC25i1c8JcM3F6Aayz3wDW7Ffj8SXJV/XMwbOY6Efm5EQEuBViBUxdQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nokia.com; dkim=pass (2048-bit key; unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=pWMaRvL9; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c001::5; helo=byapr05cu005.outbound.protection.outlook.com; envelope-from=anthony.pighin@nokia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nokia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=pWMaRvL9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nokia.com (client-ip=2a01:111:f403:c001::5; helo=byapr05cu005.outbound.protection.outlook.com; envelope-from=anthony.pighin@nokia.com; receiver=lists.ozlabs.org)
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazlp170100005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c001::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgtWz3s7gz2y2J
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 01:03:58 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cnsVWjS2PbpCeapmq8d2T5/xDYUIvQZVgnRfjlxKv0cVYFUdz4L2qsLRa3uRbPEQVGKgdd+dNiDiiGj7Qb9m3esmDDT9oirzTD78LhcebmWBDgJrJ8s4v4v5P7laJTSyge5xxBn8PKRb3ANkBwUvQ88xAiS7OryfwdgTt7vzEUnTg2YU3A99hNXXlmVhgr3+1sVwYE1VHA87OqDIAgDPb5eXV0n6q3i8QcTpauqPLqwbskVVJqFAlmKi2UddzDkDJdtGIvJzGaHF5piEGeKVrSe/XuRU+oi/v3j4VmlggPj63p+caLatK9ainuWdsHmySfGadC/4Qr9oI99B9dKMhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ugOgCRcheR0uocruH0DdjQ76ifFd2pK1AspyoN7iqgw=;
 b=FzVcIdEX+H0L0LAwgz4NhbqSiaZCkDD2lMJshieSEdCSovMn17e6Px/m/MmXqxXbepKXkwOqqWOv5q0rDg3y6O8OjXhEDq+KXsSwzZ5DoUyAli3EE1qBvGvdgnJHm7G9Q40HstMjV5PCdQnt7J6LIuRg41hc4gXLhgnprv9K2Nq+C7fIbahrtKstLFLAveiRf0JeFXzy+3k3JM8EocIf8Ii1mnVppjbe74ajeQnceYmDj8OoM7eW1FG/hhwDANJOqqgFDyOCftj3wRVrF9tIbolNJ4HJwKgsfHAJwoKs5xUTQZ9/ozNrXDCgzBXGet0xkh7SvVmg+pDDa+Whboj4ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ugOgCRcheR0uocruH0DdjQ76ifFd2pK1AspyoN7iqgw=;
 b=pWMaRvL9LdhIXhjNvsXTin2BfJPaxkGgkfMwUb2B2JzAKkz9kNXJ8SflcXSXDBi8XT9zXLO2QavakbQshcVnZf9ABAp7nhXFyG3y1m5OhTqs/eN6Au72EKopYhyxTK0NNBqpFvqiX0xHVoMgon8D8zoT+GURT1bWRZR3Z9CDY+PqEriTj5wAYDHr3OTkz2gHxBjFzI5tJCzXjkrU0krh6R5dBcbsbJgdgWEpYvLNbZDktN7kIDEmOzISqH9bATMLuv1G6dZJOidLpkEPM4jcPmSL7cJ7dOfssDnrairJONNJmmI6Zg7FufyVGgWpsbhSxY6zlO2WS67UkM6Ugl5fVw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by PH0PR08MB9862.namprd08.prod.outlook.com (2603:10b6:510:332::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 14:03:33 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:03:33 +0000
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
Date: Fri,  4 Dec 2026 09:03:29 -0500
Message-ID: <20261204140329.2269842-1-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axKPkV_IfO9WGtU8@lxl00025.wbi.nxp.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0439.namprd03.prod.outlook.com
 (2603:10b6:610:10e::8) To BN0PR08MB6951.namprd08.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|PH0PR08MB9862:EE_
X-MS-Office365-Filtering-Correlation-Id: 7852e9f8-7d3c-4cba-7d14-08df520f61b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|6133799003|18002099003|22082099003|261026121527099003|10067099003|11063799006|56012099006|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	YbIAmGElWi/ed7mglJejL2IVo800S/VIeDkZFs11rMQ4Q23TdR6PDgC/ub4CnEy/ZlSEnjD4lZfMILnsmKeXVmKEt9rm07g6igxSjoW73Pd2tVgoZpa2YiS5sO4LS67QqHCVzItebzKmi5uJV4P1LC8YaWROizvV7TQzyaEdAut9VHWynlM+/Za+yLx2RO/Mw3vOIIw2Jpiv6rY7v8KiMgx66If1Ampfeb5bw6Vx5eC1gMsDenFzTbQSYv4ywJ3O2T8iPd2jduY3ZNISmN8SYvh6KO6JXeFkvBghVrSOSraa+e4mcZQhfX4Q/93AZkOzxFkgoMc5oQNFZ1v4STKj/XltJpOJBedgvuF48JyChWzeKvu8VEBps8WaGb9C1bsQ6UUl/E7eo/Xz0QmOAWmmwsR58TFl/Pf3kmwhqniq9w5y/vb1zlKApmPegSuGkvHW9pk8USaQH1FHhw5LJc44LrKMFu4baJc4X+qY2odTNKgEfNPd3Io3CLeEInqOSW0dK3r4jf0paV5XYdWaidU1pD6rrr1/7j5u9T4a9lcJrDI3Kt6XPw/bXoWzjBbmLcQka6Xs7G7IeeErWoMoP10428DWwO36vFQuo+q+JgRIuE7XCsHT777fK0tCncYl0+ZnTQ2OjkRG8IsWKEfDMf3I1vguVu5hRqSpt5oF25233wQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(6133799003)(18002099003)(22082099003)(261026121527099003)(10067099003)(11063799006)(56012099006)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?B5pFoNpjcCvSBzut8ZEkMNzdPLkpC20rPcDtHdihJ0H6G5YyMn1/07bs0XCl?=
 =?us-ascii?Q?kIgT5qvVtWa/IPtCZabMZb0hPq8pAZMeR0qDdZY3EIvZq60VYw4DAHbaK7OF?=
 =?us-ascii?Q?6oa8E+C3RQrMwoFXIBIIpVCQseU/9ByXb9wyyy6Ci2XPLfRgd5YH9FSOxUb6?=
 =?us-ascii?Q?DZmirjt4ChcSajXLBLEsHjlAEUNETjUwjuEK8Nbl8nmlmtulkr5eBZMcRSoh?=
 =?us-ascii?Q?D0kTewUPJ099IlwJeu+avXy35m+ff4A2IZy4zZ4dRUkfEL6wJJpwgU4llznj?=
 =?us-ascii?Q?gvRA3yHIVF2TDVJYWSv/yafCtYqEHXNk4XUmT/MpLakODn/ddVvY0tLQM+wI?=
 =?us-ascii?Q?1pWDn6bPUqu7idPDTiMfCzEfJG+cmiFsJtAaXqMoKThcFHbeLmnaDdWDKBGG?=
 =?us-ascii?Q?ncfEWXvAdGKfRpn28ymVz0cn44ZiGzuv2A87e0OXIFk4uW8ADGPl9xys7ZGE?=
 =?us-ascii?Q?3pdT0WDMkZMcEt12ty0fm1lDRv6ecBp19gEiGot8YmdLhfEVhl4GehlFlshd?=
 =?us-ascii?Q?zqPTqn2yFn2VTVPctLCoh8fN5Fu8YDJkAlTvgowgZHWoW9gS5jujLA6jCIOi?=
 =?us-ascii?Q?STFK42EVK456tRTyJbsNR9viEXf2m1V909I4doqRwWceke/jmceMC0SQZZEt?=
 =?us-ascii?Q?a+HNDNF3wZXJTBTfox9+WZZMGpsTOCYB/MMUIhqUWkmlCWI4H162OHQDKRyz?=
 =?us-ascii?Q?nu/cuq3iGYtBWFYexFp8/B/JF98aX5mtAF/0p75wSysQZZ1bD+9tWnscz9RU?=
 =?us-ascii?Q?54FMMhTosYf+8+Z/lg2mClV0GlybqCKmM9yxdAd8oBKWMTEVEECRhFQkPmjm?=
 =?us-ascii?Q?kQsicHuQOlmorv9W0zr3ki3rcogETUAvLWm7IudZY4/wDqjSq+PZmyoGjLaP?=
 =?us-ascii?Q?mXGseVLUW/0Rds1RguCq3dj59d+rfXnPwQXuPXesdVi+dyCscwWJ0V+qfjsP?=
 =?us-ascii?Q?6Ymy6YcBGvut2jGVDzex55Ac4Ui1ZuE4KOayE/v5AT7SUBESJ1H0e3HyOBB5?=
 =?us-ascii?Q?+J6iNjU50QHZx4PoAPHPA5pgzzPDCBFKIdY0+VjQisaAkDZYpNyOVBl9T6JS?=
 =?us-ascii?Q?7SPSsHDmll9TW32SfVnfQCkZabH7AhbPpGwzGjTHqiajPqivNa5ox4jfGPMR?=
 =?us-ascii?Q?mk5B7ETzCVFA/z5P0FSEfgZAkaRy3jaz9qOZpGng1ZnjnyV5vP9puvMWKnFZ?=
 =?us-ascii?Q?LUZQk/k870ECWeL4LiMKPU0EptSLfngbaiDIYEKveqGXFc2bOSq+aYis5oIa?=
 =?us-ascii?Q?oft+TH4Icz3oVtcufXSmPbx3Mk/nGVtErIChch9XnYDNG/xchSTWqSwAHtwp?=
 =?us-ascii?Q?lARrms49UBob4w0jmsOcd08lmt6ZXNV+HQ4Fo7AUiXQZO4ry8ePlxNTUdoiV?=
 =?us-ascii?Q?WZObxBcDHfkObToWEmDqyMWkiXkQciSEytjP6WkEE/8pAst4Zrnl0fCGQ4KJ?=
 =?us-ascii?Q?rHcvAu+kBTD/qVnqssYyqqCaEFNLcT6F//f3l4PxsQEqCsiDtRXFuKycEiBM?=
 =?us-ascii?Q?Kp8tK1J72bLcRtDD9TbWgzMlo5gyCEwLkYIhEcic469wDj+NKEG04LVelH49?=
 =?us-ascii?Q?W4iKHkd5Zuugc8+egDWMX2mhfKYvNlVdmJQEjXznjUeM3gVts5AGKd1T3Dx/?=
 =?us-ascii?Q?728ean6eO+rXFGQ8Hpwzgxu4wxWTkkUFRG4+WD3BNFTes0GlqhjcNpPlFjcK?=
 =?us-ascii?Q?q28F8ZvIz+YYtrRF4T+UHC4tbGwLODXbcgpJhO4Dkkk7noqJt5o0l/HtZhz2?=
 =?us-ascii?Q?syHgPKs2Hg=3D=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7852e9f8-7d3c-4cba-7d14-08df520f61b8
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:03:33.0041
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HYZiK5uMZEzYGllWU+aFQpBNdmicXHZmkYqf/plpPzAFRlRYgmWtpUIzhOwbsp7SSHAgUNtxhPRHEHLXR8SRGhpNWigwXN6V28CE5/bBN40=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR08MB9862
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

On Fri, Dec 04, 2026 at 12:35:23PM +0200, Vladimir Oltean wrote:
> The fact is that I don't see how a zeroed FBPR could possibly fit your
> symptoms.

You are right. I tested it on an LS1043A with a private pool (BPID 1)
of 4096 dummy addresses. I rewrote one stored FBPR in DRAM through a
non-cacheable mapping, then drained the pool, with EMCI masked in
ERR_IER so its status stayed latched:

  FBPR rewrite                  zero addresses  EMCI  buffers lost
  BP0-BP7 zeroed                8               no    0
  BP0-BP7 and FBPR_BPA zeroed   0               yes   3200
  BP0-BP7 and BPID zeroed       0               yes   2856
  all 64 bytes zeroed           0               yes   2904

Each time, CEAR held the index of the FBPR I had rewritten. A zeroed
FBPR drops the rest of the list and never yields zero addresses. The
reproducer behind my commit message zeroed only BP0-BP7, which is the
crafted case, so it does not support the field symptom. The BMan half
of the patch has no basis, and I'll drop it.

> Did you ever reproduce this problem with the upstream driver
> that you're patching?

We hit it with the upstream dpaa_eth driver (fsl_dpa). The oops was on
v5.15.135. The NULL buffer log is from v6.6.52, after we added the
check, which only drops and logs.

> You also didn't mention which interface was receiving traffic, and what
> BPID it was using?

mgmt/eth0, which is fm1-mac3 and the only DPAA interface on the board.
Its bpids file reads 0.

> To me, the more mundane explanation that
> someone is handing buffers with address 0 to bman_release() seems
> infinitely more likely than such an accidental corruption.

Releasing address 0 does reproduce the symptom, but not by any path I
can match to the field log. One all-zero FD enqueued to mgmt/eth0's Rx
error FQ gave:

  fsl_dpaa_mac 1ae4000.ethernet mgmt: Err FD status = 0x00000000
  rx_default_dqrr(mgmt): NULL buffer! format=0, offset=256, length=590, status=0x4

dpaa_fd_release() put address 0 into pool 0, and FMan received the next
frame into it. But that path logs "Err FD status" first, mgmt/eth0's
message level includes hw, and the field log has only the NULL buffer
lines. An all-zero FD on a Tx FQ was dropped without releasing
anything. I have not found what released the zero addresses on the
failing boot.

> Do you see the message below with the port under heavy traffic and the
> patch attached?

It does not appear to be traffic load dependent. Every hit came just
after the port was brought up, and in the v6.6.52 log the first NULL
buffer line is 1.2 s after link up.

The field logs can't show EMCI, since bman_isr() clears it without
printing it, so your patch would be worth having for that alone.

Thanks,
Anthony

