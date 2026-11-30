Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9EF606A325
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YbByPxIf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdTkP21czz2xyh;
	Tue, 01 Dec 2026 03:19:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=40.93.198.5 arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796055581;
	cv=pass; b=QQtRWgZvc0ub/HXYbGyZ+IewgBh7ZAFHfI8p3A1fP2rZ/ARScfadwKrQTSIKNirOaA3c52XAs4BM+RxabZ2b4LMmSdG9vmiEcMeKoIW25TUBRFxS6M5n0BLoKYgXgLMDcpjdi9rO+n7nIIJkUrB7/ktoRssfCGqE+RtJuAckapbMDHOrjeLXQvtHuMjUh8gCU9NAsv2c9V5OfddKO/So728ZY11ZFhw1sPmSEdPgZnmtYdGglAiQnlYhCyt6RxwY8PL8stC4ZOMK42z8o1erS8u3AKks3jHC5ZJ1z2TxBDeSJShWi/JFAYJsgxBQHGvYHCSTjGhVtXnC7ypX/COUjw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796055581; c=relaxed/relaxed;
	bh=aW/fJNGgMTiYf8Wfv9DZVhI1XhzQehU29lh5/b2/MV4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=XdgVeXkyblKC961CqO7oEcvhc9qX9J4ZjcXEVllfVMkbB87gBtyktn5YaDqaKeXJbM02cImUjTWQpYQeLxJpMrcbemxa2X/Z6jgLeZZPMdok1nXTUKE8VmIzt99UrqWT9fISGMIcoD0W6i4RfZcbRxX/4UTcT9giroCvlE4IZCTKKzHZu2arq1EWKtvQVAeQbnDZ5iN0OO4ZyL6rwy+CgbTKt9jXspzcJo7J0LumjVauPUkZfRhARTIT5gDixGyLf8Zsg7lVghYYnTUG5mjkGKaf/Sz2ZvlX/JQh/T3jaaW+dyvV0BCF1vvzzq7ezajRP/IBLQh95QupsTgnjYgYKw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YbByPxIf; dkim-atps=neutral; spf=pass (client-ip=40.93.198.5; helo=cy7pr03cu001.outbound.protection.outlook.com; envelope-from=yazen.ghannam@amd.com; receiver=lists.ozlabs.org) smtp.mailfrom=amd.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YbByPxIf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amd.com (client-ip=40.93.198.5; helo=cy7pr03cu001.outbound.protection.outlook.com; envelope-from=yazen.ghannam@amd.com; receiver=lists.ozlabs.org)
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010005.outbound.protection.outlook.com [40.93.198.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdTkJ5GtKz2xnv
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 03:19:35 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o9pe5Mk2VO61nrS+HfCpnJNql7ibLar99FlM4vh2p/75AiixE958pzY6UdHjPcu2v0cxP5dEN7f8E9f34812uapJwaaCa7uB57V8uleFSmCpeaBivEab28syJe6UrTSwSk0JxejoXVdcT+JHAcaxUiqnfc2W6Ydxrs0HomXtbDYZBxYY61tpBUjt1mqlLOjTJJ0QX3UAQbl+E2PI8JkKbLhGg//uzycwDDslHnZuWY9NgBEpn+ucWxyab9LT+JEruO28x1YSx0sJbOEll1rhgSWs5Jl4DyREYYUqymmUPVwLK5fJKuMZR9wViAzpInktrAGlDbWSGthUtPhALBIrNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aW/fJNGgMTiYf8Wfv9DZVhI1XhzQehU29lh5/b2/MV4=;
 b=bcAGKQ94fkDR6OpzpKETntIq2g6rmOZzT+QZdle5swfHCCLzgPG7cHWLHYPYCCRLFo8HcAPPGAERcmDMQsPeP1QWVsDVhp2Z/dB/N1C1rBQtaiU1VeBFnelriRqWJWnfaZLyUEO5C6wbawx664am7RTBAelui7rSDRJabltd0VZL56YFbNA2UrzJMMPvEkhjV+WJfsWAei7ZU91T161X+73397pWNSUrQmW0EvF5SsWiaJtoRmrzNi+XKcDNy1NaY4fTs/dwujhjHgaEuMawFGxP930urV8YvUJhouN3nKCTqoP3Q+rl3tcGcJNVf5T5TrREJXqE0Qtg7OTDglU0rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aW/fJNGgMTiYf8Wfv9DZVhI1XhzQehU29lh5/b2/MV4=;
 b=YbByPxIfRrZf/UV2GnQxM8rN7IFL3IiU36yLBp5B9ELAkToOWHf5JOdcP22KxW2PyxLm54gUDxKF9iW1a349Jh6I5O92j6ex3iMiANDRJaxv7v9cqjc6e//xH550kxZHA0lyyv44KWrDLmh8OKlFkR2vzd4vyNUwAnVrZSRHWKU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from EAYPR12MB923140.namprd12.prod.outlook.com
 (2603:10b6:303:2fd::15) by SAWPR12MB999115.namprd12.prod.outlook.com
 (2603:10b6:806:4e3::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:19:06 +0000
Received: from EAYPR12MB923140.namprd12.prod.outlook.com
 ([fe80::b986:8b81:beda:c167]) by EAYPR12MB923140.namprd12.prod.outlook.com
 ([fe80::b986:8b81:beda:c167%4]) with mapi id 15.21.0662.004; Mon, 30 Nov 2026
 16:19:06 +0000
Date: Mon, 30 Nov 2026 11:18:57 -0500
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
Message-ID: <20261130161857.GA14048@yaz-khff2.amd.com>
References: <1ddc35c51b5317988bbf235c467a9534218c6ea4.1795717157.git.lukas@wunner.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1ddc35c51b5317988bbf235c467a9534218c6ea4.1795717157.git.lukas@wunner.de>
X-ClientProxiedBy: BN0PR04CA0169.namprd04.prod.outlook.com
 (2603:10b6:408:eb::24) To EAYPR12MB923140.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: EAYPR12MB923140:EE_|SAWPR12MB999115:EE_
X-MS-Office365-Filtering-Correlation-Id: b2e7b466-110a-4aa2-0da8-08df4efda7c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|6133799003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	45F13jv6YiBMPIqk7N1o6srigD2ofhDya84np9NnF+uiQjt+72jOVaLS01WDb61aIrSBwT6jRn9tZgYC5qqIsyF53JEOXkMiB+gaLxle4F4P4WTaCau8hvwo8AvJYPG65nLOP/ssGN2IGWgxsnxOCkA7PMQbw1mCHvp0wEGs9ZVBe4k/krhrc/ZDXYAKThoxOK6whSuxXMjJzROmnG+XAPL1u7YFhQhMuOyC40i4akLMBNo+19d2ZdtXPBAtHX8NW0KAGn50+ooJ0smBt1wibglOdgJTBXSrsrqd0hrhKjxi9Ls5abHth/df5WHwxbweyIEVO6BHXqdZEEX9sjNCN0Z8mHGbReDisDXlGx3M48u5xfvromH18IdunmXvBdGcd6csr+ivaFSlHZwK4RSW10Ax1QEiDo3Y7sB4Kw8AilKfUhyIG4ckNZcKhecH6t+K/e3MSiz7CD5ozSosS8XbP02O+mQxMgzvTlcVoxRNf3qxLXdQ9pxdgwEufTMpVRgSbVB49MaI74q3s0CLqVIxy4R3jlKmqEuAafVR4jZHBuZhXrBHgm8nPaK8h4LAf1iya0XIPIsxVkYwX7JiTrNOqZxW0Zs3KYUYphmi0hHc65yP/Onihbvofa2f3KOWZfhApFt5aHB6AN4WarC8bu2JOofQ/qCE1m62aI8/CA0lGyI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:EAYPR12MB923140.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(6133799003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dhKqpxx9woPcfEM95SwyoAiqdrMVpdJDJkj/6d9dHIyL3sN9+VxS2uk3KPVe?=
 =?us-ascii?Q?X73Y5JR7kS9PLUQyD9MClFGhEookZOuIkuZUqtnnrJiDihboSzIyEdGfawZP?=
 =?us-ascii?Q?sx8fNbDtvF0Zh9fXqPTEvg8eN1UNqpIrRf+oZPYUnL0eAS0iNf5GflQU+af3?=
 =?us-ascii?Q?WuCqTgyin2s4SqMc1OYGf7ZGlZ4T5djllFhrvau+5AxegrpgOrLPDVfUiHz2?=
 =?us-ascii?Q?9+MJ3sSr7jTW7lZaNz2jLpP7+TAr+zl+tY+E5b+ec6RS7ZqxgBKHEXklkUxd?=
 =?us-ascii?Q?a0kKasyiSMpEMK4CaOFWAihaexhGf3FUD3DALJo6gos1pbTQfE1KJ7i11Ev6?=
 =?us-ascii?Q?C9lAZCTzcYrVovY6fPytiLZEE2LHb6R4w1WriYSD2vyu000P5FBH8UPeRy08?=
 =?us-ascii?Q?4+LiybGJP+Mz8LnVp2PNBEGSQnjXq6KMQGr4uMBKavny5f6Xa/1/Y/miTndq?=
 =?us-ascii?Q?mSoWD5N7Fnn1qdLNVjvZTJfmceB6b1FsCQFhZoF29hj5VcTOwRoSrptF/dIn?=
 =?us-ascii?Q?QycoNDD/w+SEMcIOEnQgw0y2bfN4oU+lP8GgwNqbwJbYwqEgDveWJvwlvX+6?=
 =?us-ascii?Q?M++ezH8Pqy6ebRKWMxMK6ZXUeLuaPrAvQUyC+YEjfDOAn0kgM/TRHiF9yMEn?=
 =?us-ascii?Q?Ey9YVILiYaRIhWPb55/WMUKH7/60IdgLBS/ylDdO4u69QNCh7btIXJTDCcaf?=
 =?us-ascii?Q?sA8BZ3fffst1nfNJSLFD/sP6+rSu5emy/K4+E0f8BsWJSVj2xT+z/iojAqUk?=
 =?us-ascii?Q?zwspF4K1uDrqQ/gLySP/iFETLFUcT9MJrZSBRsz1yq7zlk8r1+GhskQfvEFf?=
 =?us-ascii?Q?nsPi9pz9XzczsV2ClRufExT2W1RPeI/MsVH51hp9YovY62ly0jjDR49+nB9w?=
 =?us-ascii?Q?43tsdBJ38WIOyosyC/BFfb8QzNjmLjMaiVddu+a9sF/5fvDAbDb04B9W7qOD?=
 =?us-ascii?Q?ymDTNi9SObkjdYWTa0z+Hq0Ka7owNTPZ0y3D6WF1RE5V7TGMmEkGAtVjvZBM?=
 =?us-ascii?Q?gPqEyq7y9J91se0b0ddhgFWC5n1bKsa5t8rCE7BvRXoovtUVsedjIYqPijMy?=
 =?us-ascii?Q?FIrZPoFDCcl+UpOPDf+O+V1lfrelY0GNUKAx8mSKkVzqqyRtbsPXcGWmLjRj?=
 =?us-ascii?Q?HL4q5wEg4Ye0gYznwgJHGGoDsFd6VQzd85rypMbibF05JDGVmSbd0eqQifAl?=
 =?us-ascii?Q?nqRRwBiaEw/FNDQqJ1ZdK/48LveTSaaL9XdJvjB97rWffB/nKEWJYd+vo54c?=
 =?us-ascii?Q?SvlFjTQZM+TnIFXtv15bdS4/DJe9tLKFDXWQP+3V069Nf4n2vQKN1VFVZQcA?=
 =?us-ascii?Q?b1+EPgvVQq4LZGNdQm8AdBRjvKG4xvyIgcc0Sy9X44IxeExAm6184+vv/NRQ?=
 =?us-ascii?Q?s6w1W6axzs+c2MMk0AmNtt2artw8rogaVENzNEhH+tgiyhFwaR1z4frzE9/S?=
 =?us-ascii?Q?F1fXkq/nTIFvu0DiAype7PtOVhFE5NV5b1pcXii1x/tb2RCEwwJaFP0TSbmv?=
 =?us-ascii?Q?dYGGKXaxfAy+s18WRmn4dTU7YElChlV6Ou2958XI9Xc9a00KUAF1Az+rmsur?=
 =?us-ascii?Q?dpFU7+ZffniqvYPS3VPAkQkWtNDiM/fP7b8URvuBsLH2U/6e88QKxSsaueAN?=
 =?us-ascii?Q?qkuc8B4auDPTy4dNRB7h898DFOZCaOmUEhXUbvCXLsIkzEIfsfvtXMIxpEJ+?=
 =?us-ascii?Q?8CrqY666EJmx34Ok3HYpanTmSdeohRPlQ1aEWt5+6kJnW3wn?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2e7b466-110a-4aa2-0da8-08df4efda7c4
X-MS-Exchange-CrossTenant-AuthSource: EAYPR12MB923140.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:19:05.9687
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 67ReJ01AIK1GJMJwpzvUw2qDmqkEg3xB1GlAT+2IHMdKNw8bidUQbqNDyonq/ncYMf53EM7BrZROWG5dPpvMVQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR12MB999115
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 07:35:00PM +0100, Lukas Wunner wrote:
> Since commit 6d69eeae8966 ("PCI/AER: Check validity of Error Source ID
> register"), the AER driver checks whether the Error Source ID register
> contains either the ID of the Root Port (or RCEC) itself, or of a device
> subordinate to the Root Port (or associated with the RCEC).
> 
> If this check succeeds, the Error Source ID register is assumed to contain
> a valid value and is not double-checked by reading error status registers.
> 
> However per PCIe r7.1 sec 2.2.9.1, devices may send Completions with a
> zero Completer ID "prior to the initial device Configuration Write
> Request".  Similarly, CXL r4.0 sec 8.1.5.1 states that a Component may
> generate a CREDIT_RTN IP2PM message with a zero bus number after reset,
> which can fail ACS Source Validation and trigger an ACS Violation Error.
>

The Error Source ID records the "Requester ID" of a device. So how does
the "Completer ID" behavior relate here?

Can a device send ERR_* messages before it is initialized?

> 
> On ARM platforms, there is often a Root Port at address 0000:00:00.0,
> which makes it impossible to discern whether a zero Error Source ID refers
> to the Root Port or to an uninitialized device downstream.
> 
> For this reason, always double-check error status registers if the Error
> Source ID is zero.
> 
> Fixes: 6d69eeae8966 ("PCI/AER: Check validity of Error Source ID register")
> Signed-off-by: Lukas Wunner <lukas@wunner.de>
> ---
> base-commit: 6d69eeae8966bc3bea0facbd550f45ef9de41cc4
>  
> This fixes a commit queued on pci/aer.  It can either be folded into
> that commit or applied on top of pci/aer, whichever is preferred.
>  
>  drivers/pci/pcie/aer.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
> index 1973b6e..24b014b 100644
> --- a/drivers/pci/pcie/aer.c
> +++ b/drivers/pci/pcie/aer.c
> @@ -1158,6 +1158,10 @@ static int add_error_device(struct aer_err_info *e_info, struct pci_dev *dev)
>  
>  static bool source_id_valid(struct pci_dev *root, u16 id)
>  {
> +	/* ID is zero prior to initial device config (PCIe r7.1 sec 2.2.9.1) */
> +	if (id == 0)
> +		return true;
> +
>

What is this hunk supposed to catch?

Maybe the answer is based on the Requester/Completer ID question from
above.

>
>  	/* The Root Port or RCEC can itself be a valid Error Source */
>  	if (pci_dev_id(root) == id)
>  		return true;

The ARM "RP 0:0.0" case would already be covered by this. ^^^


> @@ -1186,7 +1190,7 @@ static bool is_error_source(struct pci_dev *dev, struct aer_err_info *e_info)
>  	u16 reg16;
>  
>  	/* Some Root Ports report an invalid Error Source ID */
> -	if (e_info->id_valid &&
> +	if (e_info->id && e_info->id_valid &&
>  	    !(dev->bus->bus_flags & PCI_BUS_FLAGS_NO_AERSID)) {
>  		/* Device ID match? */
>  		if (e_info->id == pci_dev_id(dev))
> -- 

So adding the "e_info->id" check is to let the ARM "RP 0:0.0" case fall
through and be double-checked, right?

Thanks,
Yazen

