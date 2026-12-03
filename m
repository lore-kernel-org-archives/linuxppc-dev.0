Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74929606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 16:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=TzU59RwN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgKC21TQDz2xNT;
	Fri, 04 Dec 2026 03:02:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c107::9" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796313742;
	cv=pass; b=HyGEPTFTDNppoFk764UFsF464B8hfj5pf6GBi1Bbe374gT9y2+2TWA8EM3IStmlzoCetNqMkHyx1gCLIIGeBHAQOcuxwan2GYzEcV2zfGEE5r1jqBZWTrLLuKbOnZBnZlyMm6cOKKCDjopePN3Fqa/7SoKheEVRfgxS1Yet21/q/rR95LAqUY4P5P2AxnPP0dCqnlbNLpU6ki2ixpcQOv79okFU5YN1HA3X6xaPCsr28Le9ACbJC955XJGINM/c04DloPHOf/F8JfhW34LDRYJwz7csWBVTH7nS1YWz44IytcchAuZSxXECggn3783nfZDim8EwTSFr0dwYMr4bwTA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796313742; c=relaxed/relaxed;
	bh=2+MOx5zWTSyRb427JC+ts5eoRUACyLGnMGXDG6MgWRU=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:MIME-Version; b=Y0BKS9FT9NqHaAjUkLVuwCGmCh5yZGUzVFgr8ms7+8M9zHGcfnDAkbUdoAJze0Xe2gMmgO5QpEjEsP5jZFMXnW773axkUHkA5Sc8eSSioaCMYL06F0oIu6bL4NnCxC19CpNzaZ7CSoWZ00lWG6iAtsqaW75vX+Tamqz8HTWrBVa088ScYxghB/AWkEEtCMcxnH7phuX185LQDAsQrQc9qvcG1969NCHpgBi7MtpK+vZoeZ/oEp1KijtQxYpScdP7tvvnpLEUC4xSljBQk6XG2zSSSStxq1fMlGC+TGRUyFL89iaRtb/+KZpT3/RPB5m23wmFFIJkF1H1+fuD7G7U7g==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nokia.com; dkim=pass (2048-bit key; unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=TzU59RwN; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c107::9; helo=ph7pr06cu001.outbound.protection.outlook.com; envelope-from=anthony.pighin@nokia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nokia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=TzU59RwN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nokia.com (client-ip=2a01:111:f403:c107::9; helo=ph7pr06cu001.outbound.protection.outlook.com; envelope-from=anthony.pighin@nokia.com; receiver=lists.ozlabs.org)
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azlp170100009.outbound.protection.outlook.com [IPv6:2a01:111:f403:c107::9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgKC043PCz2xLF
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 03:02:19 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F0QDf2XTBM0UdkIa+JVwptxLQTfDDr3MWMaqMd6oEYkZcGAkdrn9APZO82VOhSyg+gnVT66LJ85wvv4AbdozUonJxmOyP8tKPPxZuV8QRfj1oUaghJuQl0ccv0QvqkIF5aK1Za92j6YPMiv1VnKTWQOfuWHTk/mcDTeV6Bh93dsfL85YYrXsO0GkOztwD0/X6Y8fcSuj+FQDy/D8tpsWppCC5zyPLrOWKgXXXFxyNiK88GzPyirQexK3Sy3xb4E+Qek2thwp86MuyWP3KpYEupJsfFPZjJUfjnbftHTs1X8V15Ya0LhvJk0Dg8MFiPH3dc6HJDUDWiUZsl8y2WPPhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2+MOx5zWTSyRb427JC+ts5eoRUACyLGnMGXDG6MgWRU=;
 b=CsusUq9PY4trUTT4sr7QYd4tCCliz5H6QAFBeeYZW7huuFMD2KAa8Z9XoxPQHNqARMU+k5R8xiWrds3Q41+ZxgHgKv0Sb+NknDZjacj5iMdKZUi/7HSQwPUG0GBAoVusU/g2bAczLQMtdj3RbNPxrLMms2z2EgOpad1D5fWOWk7gfaxwLACQrkeJ49Ea6vJRdf+ExbDcFYrIFkWF4J2rn3CXx0fs+RtupIuzRcqVzndmaiXPjUZw77/lmF547Dkpgv7Y1j42xJVBH3n7VhqvIZ60x/fUvlhUKqPjWXrR61Pp+GVkNfO8kWhY4tr7VFLePbxHt2A0s4mGHVkl3/orSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2+MOx5zWTSyRb427JC+ts5eoRUACyLGnMGXDG6MgWRU=;
 b=TzU59RwNz5xnt7+ojmP4/hg4oZ4RWdYFGPko42x6MWdswC4elkuzXnqGBdIqJL1p13cVI2AI81BboYfqE78ASVjU0gSc8+mFWL/0zuEo7binwsr732i4YS9nFisTiabudWh9qffxMAwFjcI+K1KbzdficYZ0hVKU60Gz9t3taaqT+jDx4jShZIXD3hSoWEJ+Nk3UvhoslwX9GLNqUErRd3X1rMkqEe0njPTSOmF+XFkdhZW23XkwAlvEe5Y1lAn+CIlj5NUsYDuXHx+KC+QmFpKRPAyqQ8i2d0NvZP6D4qhWyITpIz1im35+1pKxNux+5yzz4DmwbbXvpN6l8cQBgQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by CC6PR08MB285009.namprd08.prod.outlook.com (2603:10b6:170:201::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 16:02:01 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 16:02:01 +0000
From: Anthony Pighin <anthony.pighin@nokia.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Madalin Bucur <madalin.bucur@nxp.com>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Camelia Groza <camelia.groza@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] soc: fsl: qbman: flush the private memory before enabling QMan and BMan
Date: Thu,  3 Dec 2026 11:01:58 -0500
Message-ID: <20261203160158.766599-1-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: DS7PR03CA0253.namprd03.prod.outlook.com
 (2603:10b6:5:3b3::18) To BN0PR08MB6951.namprd08.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|CC6PR08MB285009:EE_
X-MS-Office365-Filtering-Correlation-Id: a4afa2a5-b0f0-4b1f-d1af-08df5156c41f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|18002099003|261009223027099003|10067099003|261028144727099003|56012099006|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	bMpZHGPWaH0FeB4Z+TYiAtiLbmcnAVqotvA4DYp5icwJNKc+1DTzmrLrEYUdEfHZ/Uv3kN9G0cH+1UF8VQ0ZzjpI98T+VaCmyBQtd80bbUD6NxY5wy5grYScouMfshGQAmcXEITMUJZdsRNBNG/M1Cox6Cmg+2txy/Gx8weomG4PdESWE5qdEvzWZO8IOWU9FbMh2EmBDbReFLJuwp7FK+fUGWEgHc/gC7tOvG9oUEQSGF62hDZHt8MSivT64gJVqwVuPnStWwV4gwrXYd2FAawYj3srkQYlq0BI7yCpS0kE2oA4g5e7h1CQYjhqkNo3cBsqAm7QUItfccGwJIGdgRHOF2AluKtZcgp9FA9QIg/CXJqpVWja52hHfVWAOrY7JTBzKkTthR2YRPoTkIPOHhz3UlrpKVEWEgfsGh4qL9h7U0iAsfurr7yebhe4TFT96RYkx+/6PTFrrBOTAFTTJ80uDK2X4arsmOUXR47/hArnjNct3l7OIk75Bhui9/5CuLmmEU8/V8d6FhkRPvqB0uIu4hms7yS1x6wmDuX1+jacI5dTPgbFFKUTtzNERDXsh9dJye2PajPKEU3r043uzLoPZvYituK4QNWrQwzDcz1vMXRB0HiMV5Qh3I8Km8KgQiu0ROvyTZlZoRI/SnaI42NY+IcfTTMewK6HBCyP2d8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(261009223027099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?97WfRquc7N+9I372fCPHz/TfgTQY8SSLAHibqvozsDDG3LOhuYE7BO5+P+7w?=
 =?us-ascii?Q?YkJ8dk6bgaUGWzXt9W9blZVT9I0enbWmBxR5ti/DB62SGtkeFg0v2hA/5KtC?=
 =?us-ascii?Q?OYj7aoOj3CCMq7NFix6OvXSjyLwbjB5mK565DZd67WROo16jqHKXqwO2sU84?=
 =?us-ascii?Q?qvUsit+ZOthdNeJVNRvnqDrAMFedmdAZ4SpyJwAboza3DL8V4okBQ7yraPc6?=
 =?us-ascii?Q?Wf1TilmeAhQ1UulbiTVKCqBkI2hPffHEhz5paFnQQEul7PnuAXaDJws+s3mz?=
 =?us-ascii?Q?gh9qqqc6vMlEkmO+pofBJUAFnYMRFypC/3jYbTY691/STFPpV3+tA3dZbarU?=
 =?us-ascii?Q?yZjOoy5/+e5B5wUlKk9IWkpNUcsB943q1aAOn+GvVECzYwYSqLC2Uc/k9PgZ?=
 =?us-ascii?Q?9O9WbWEUh90VoNAIYSxSIa83X3joQSSY7MmS4k+mGjdX8NRxyPSJaTiUynzv?=
 =?us-ascii?Q?tljshREtdP4+ZJy5NRbWXBPQOIDSUA5kvPSt04t0+Q7n3yBjDg0PnbkHo03S?=
 =?us-ascii?Q?FfhpFlx86bQz25p4Ed+SFHyNwp9aqgDtgeGW/80M0xi1WRdfLuLaP5vY39mO?=
 =?us-ascii?Q?nvoTDOA+WnwlvHpB6vqx5QC+RzcJvQtUTZoAbTxFItIlGtypwwq9maBzOFkZ?=
 =?us-ascii?Q?Qq7JCuQm9Ehl3xtSHF8mPwrFpFZxSOiMJl39gA4+5iU3PVYbH/ubRD+FmN/5?=
 =?us-ascii?Q?RNrRRddm3jONVRJNyoxE9HHVoosyYvO1YGvK0nlDuSwF4foKaQISxzgVxukA?=
 =?us-ascii?Q?1TIEbc4oqwInUdI+k4eDROkNFY+ydbGl7Kl1Zh2lmYdczkeEOsY2/guLxcmP?=
 =?us-ascii?Q?Hp5J4/ibXaecZBwk2uZkNhFYVwV/ZNd7nbvObwHBEHNce9k/qg6kWC9sxoOA?=
 =?us-ascii?Q?DF/TmLKn5Mglw2aVYDfFWIKoBWFTeVhtG77atFk8nKy8rUdJUquC2dp1Xlyd?=
 =?us-ascii?Q?EidU1U3WnuTwtGzIJOroPTecAjH79oce76xktvJFfZTjbUPl2xIH2fYDKzdy?=
 =?us-ascii?Q?NrjbKFSiYrA+pw8rBvaN460DljjzixRlv3TLtTUE9kGDMKyaor5CZkJ+IsU3?=
 =?us-ascii?Q?psH7cN9s1WLVb6HmvLtmRZ5CyEl7iTG8h/ZLZOQKQKiW82hQHciLk6FfKKwz?=
 =?us-ascii?Q?h4DubpsewHPWQuA7hSlb07BJ6+RJtqIACazq2jiLq44669Vc2qdJh9zlOewI?=
 =?us-ascii?Q?e/xUnx2fSOrytXRLch9+Jm1vUIJZGzUtz/g4hJmeL8JedkA9GFP1ZrGZZS+o?=
 =?us-ascii?Q?RVqWVcRy01p68AxmzI4+FiYCWFJ/oh0XwphPK0wnb8rhY+E6jawR8NNy7s84?=
 =?us-ascii?Q?r7b8fVEczqSEgOHmZxfbf6kKztm46k1LZL3/6FRCMIMk/ZSEUNl/sN0MKPJD?=
 =?us-ascii?Q?51dhbulCX6N6UqUj8LWwSunbM7EqojcCN2xrKXhl+XlDS2LDXpiBId2zD5jK?=
 =?us-ascii?Q?x820K6rH8se5811TY4Y4T4khakrWCm7G64waZHOO95NuUsHriGiD5m0FzLKr?=
 =?us-ascii?Q?Ywauezg7SW8SUkEvOww1ouTPD4DpetDCq1D12TguMCkB5zv4bF4jW629Nmkd?=
 =?us-ascii?Q?H5N5KyPwWvVy/dquSm6L/LvUn10dljiP3ZcU/enJj2G7/Tx8Qww65gIlkzRP?=
 =?us-ascii?Q?OHvXR/nT+yMqWEABihedDiEW2niakLSqNZJovDxvisgLcm988jiIVxJ55Fxt?=
 =?us-ascii?Q?UKJPPOQRapkwo+NDj4EzBZqfMmXUrcfA2xfufcUAgqGTMxN6Zz3xnkDkeayr?=
 =?us-ascii?Q?C3n7rn2rFR632u+swPLfS/FfabdQDpQ=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4afa2a5-b0f0-4b1f-d1af-08df5156c41f
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:02:01.1717
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1mnq1wSgELluyGJjtfdTP2Af6fOCHEdGC+Mev6q7suGgNPsu9TwfjV0oGmvupVwI4ZqdhxC4Ve0zpSLBFThB/xG4+4M0fq7KRb/+hMELFBw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR08MB285009
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QMan and BMan do not snoop the CPU caches when accessing their private
memory (FQD, PFDR and FBPR). The LS1043A DPAA reference manual describes
these as non-coherent regions owned by QMan and BMan, and says that BMan
starts writing its free list as soon as FBPR_AR[SIZE] is set.

On arm64 the driver never cleans the FBPR area from the CPU caches, so
stale dirty lines remain there. A line written back after BMan has
stored an FBPR at that address overwrites it. A zeroed FBPR yields eight
zero-address buffers and loses the link to the next one, truncating the
pool. A frame received into such a buffer crashes the DPAA Ethernet
driver (x4 is phys_to_virt(0)):

  Unable to handle kernel paging request at virtual address ffff4bcd800000f8
  Internal error: Oops: 96000005 [#1] PREEMPT SMP
  pc : rx_default_dqrr+0x30c/0x530 [fsl_dpa]
  lr : rx_default_dqrr+0x2fc/0x530 [fsl_dpa]
  x5 : 0000000000000000 x4 : ffff4bcd80000000 x3 : ffffdec2e49fe008
  Call trace:
   rx_default_dqrr+0x30c/0x530 [fsl_dpa]
   __poll_portal_fast+0x190/0x1b0
   qman_p_poll_dqrr+0x1c/0x30
   dpaa_eth_poll+0x30/0xc0 [fsl_dpa]
  PHYS_OFFSET: 0xffffb43280000000

Commit 97777078d695 ("soc/fsl/qbman: Rework QBMan private memory setup")
started zeroing FQD and PFDR through a cacheable mapping and flushed it
because QMan's accesses are non-coherent, but only on PPC. On arm64,
memunmap() leaves the dirty lines in place, so QMan is also exposed.

This was reproduced on an LS1043A by dirtying a line over a record that
BMan had just written, letting it be written back and acquiring the
buffers again. Groups of eight zero-address buffers came back and the
pool chain was cut short.

Clean and invalidate the private memory to the point of coherency before
handing it to QMan or BMan, on arm64 as well as PPC.

Fixes: e868adf21c0a ("soc/fsl/qbman: Enable FSL_LAYERSCAPE config on ARM")
Fixes: 97777078d695 ("soc/fsl/qbman: Rework QBMan private memory setup")
Cc: stable@vger.kernel.org
Signed-off-by: Anthony Pighin <anthony.pighin@nokia.com>
---
 drivers/soc/fsl/qbman/bman_ccsr.c | 10 ++++++++++
 drivers/soc/fsl/qbman/dpaa_sys.h  | 14 ++++++++++++++
 drivers/soc/fsl/qbman/qman_ccsr.c | 10 +---------
 3 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/drivers/soc/fsl/qbman/bman_ccsr.c b/drivers/soc/fsl/qbman/bman_ccsr.c
index b0f26f6f731e..788e4dcfb6f2 100644
--- a/drivers/soc/fsl/qbman/bman_ccsr.c
+++ b/drivers/soc/fsl/qbman/bman_ccsr.c
@@ -104,6 +104,7 @@ static int __bman_requires_cleanup;
 
 static int bm_set_memory(u64 ba, u32 size)
 {
+	void *ptr;
 	u32 bar, bare;
 	u32 exp = ilog2(size);
 	/* choke if size isn't within range */
@@ -127,6 +128,15 @@ static int bm_set_memory(u64 ba, u32 size)
 		return 1;
 	}
 
+	/* BMan starts writing its free list as soon as FBPR_AR is set */
+	ptr = memremap(ba, size, MEMREMAP_WB);
+	if (ptr) {
+		dpaa_flush_private_mem(ptr, size);
+		memunmap(ptr);
+	} else {
+		pr_warn("BMan private memory not flushed, buffer pools may be corrupted\n");
+	}
+
 	bm_ccsr_out(REG_FBPR_BARE, upper_32_bits(ba));
 	bm_ccsr_out(REG_FBPR_BAR, lower_32_bits(ba));
 	bm_ccsr_out(REG_FBPR_AR, exp - 1);
diff --git a/drivers/soc/fsl/qbman/dpaa_sys.h b/drivers/soc/fsl/qbman/dpaa_sys.h
index 16485bde9636..be7517c31c35 100644
--- a/drivers/soc/fsl/qbman/dpaa_sys.h
+++ b/drivers/soc/fsl/qbman/dpaa_sys.h
@@ -111,6 +111,20 @@ int qbman_init_private_mem(struct device *dev, int idx, const char *compat,
 #define QBMAN_MEMREMAP_ATTR	MEMREMAP_WC
 #endif
 
+/*
+ * QMan and BMan access their private memory without snooping the CPU
+ * caches, so no line of it may be held in a cache once the hardware is
+ * given the region.
+ */
+static inline void dpaa_flush_private_mem(void *ptr, size_t size)
+{
+#if defined(CONFIG_PPC)
+	flush_dcache_range((unsigned long)ptr, (unsigned long)ptr + size);
+#elif defined(CONFIG_ARM64)
+	dcache_clean_inval_poc((unsigned long)ptr, (unsigned long)ptr + size);
+#endif
+}
+
 static inline int dpaa_set_portal_irq_affinity(struct device *dev,
 					       int irq, int cpu)
 {
diff --git a/drivers/soc/fsl/qbman/qman_ccsr.c b/drivers/soc/fsl/qbman/qman_ccsr.c
index aa5348f4902f..04b65c49fbe6 100644
--- a/drivers/soc/fsl/qbman/qman_ccsr.c
+++ b/drivers/soc/fsl/qbman/qman_ccsr.c
@@ -375,15 +375,7 @@ static int qm_set_memory(enum qm_memory memory, u64 ba, u32 size)
 		return -ENOMEM;
 	}
 	memset(ptr, 0, size);
-
-#ifdef CONFIG_PPC
-	/*
-	 * PPC doesn't appear to flush the cache on memunmap() but the
-	 * cache must be flushed since QMan does non coherent accesses
-	 * to this memory
-	 */
-	flush_dcache_range((unsigned long) ptr, (unsigned long) ptr+size);
-#endif
+	dpaa_flush_private_mem(ptr, size);
 	memunmap(ptr);
 
 	qm_ccsr_out(offset, upper_32_bits(ba));

base-commit: 0df89587a56e0f0392a9d5380334fb87ec4f2690
-- 
2.43.0


