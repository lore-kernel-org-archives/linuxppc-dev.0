Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C223606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 12:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=D5BzzcKX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrRWG6fPMz3bqZ;
	Fri, 18 Dec 2026 23:18:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c10d::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797596282;
	cv=pass; b=UN+3Ubvc7TQAwkYrATG0HeVHnZ7VGJg8f7SizNd/fKtmJ4eWCkSwT2+dZBPRNTE2PU3TLst5LVsWF/W9loUgW6XlTbHFI3bPvVWBImNIfZ+lX2KFKgm3tiVB6PlWs2tH+TH4x32banrnkgziDR836TbVkGImyWCEd485tKOlTKii8MJ2GsHPALQswbnT9M+Q6Ire/OTCgSV53jpHLaLAfXRoWHQunOWqt/yDQtzg0p4zjZ3uzXjY4qdXjKPOCqC4irrMvRXDUWoqFVH/ZtorSt3Hub8spsmqF505apJt3K8D7Xbilv5SisemANqk3M4engyontGuKklLsZn8eycTEQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797596282; c=relaxed/relaxed;
	bh=nfTyyyQZC0KDaSA6jQ63uRCHkLcMP8twOAtsQN9Pv3s=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=msq+/LLEMmNzXXE1sTD2zB198YDAv4Yronq+FbvXrwFAZJqo17VoNv/GC2rryWu1HMoYdktE+yLf0zdXSCArHHj7Ic/i6EuQtaSlNagXx/Xrzix9/exGbt9Y9uuUO0q0BaYl7iWXBjEZopWlIwEWqkQB6gIvDhSahnxL73Yvja3T0Zomd2PuYr5eZODZFfkPmUsV/fXXBNlOI12/zG6KxmmmETWQOWaN7bnmz/CzCUafR6qDbNf/m/uoE02IIS49TgjNTAU72/BnB9G893ibs69JtTPkGroTmKzu1lG5wPUPoTFz2k7r+ZotahwVKHgqOzD5B+dKeFmqwN890/FoOQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=D5BzzcKX; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c10d::3; helo=sn4pr0501cu005.outbound.protection.outlook.com; envelope-from=pankaj.gupta@amd.com; receiver=lists.ozlabs.org) smtp.mailfrom=amd.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=D5BzzcKX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amd.com (client-ip=2a01:111:f403:c10d::3; helo=sn4pr0501cu005.outbound.protection.outlook.com; envelope-from=pankaj.gupta@amd.com; receiver=lists.ozlabs.org)
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c10d::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrRWD1jtmz3bnv
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 23:17:58 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E5SVN0VA/CzEH/hDKH0ilwuztLGF8RbMrcSuEnCQUq3mTqX2reHYqg3w524k5dsHIWHxxEplY5T+Z7IpKHtIyijRvSJpglyp4KdM+MNlydC0OFxfG8jhfLP6fdP+E9WmKvohH/iIke4gh/IP8WXfMj+0as5zb0Jh2AbNQpEXeGRLtQ/RXEONv6HsMpXN7gMgg/uWlhpEslDbFzSY/hCyNoxAW2w4FafyUvrSuSLmGNmanS0ercU5NnEbMfz76ViEwltt8vdYxzb5UjD9yFiOx+NXJj7msKgPM5grmOOajtIjwUvXUZQcN9iiWzo2Spv+lvAzehnKC//LO/+QFLzO9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nfTyyyQZC0KDaSA6jQ63uRCHkLcMP8twOAtsQN9Pv3s=;
 b=NRxDmsfNJN7BCRH/m/JgYqyHrd25TauGy7ijmvb/oPcXaP1pjEaAljOR+ZLzPRjd+u2ZUIbudR7ri2l3elwdPOfJtVS4u97CBywkX8I4llgeiO9qcRiyrmMEx8gBUnnzztbfEKdgjqX4D23j66wmnBTwHd+tsRBN3SbC+Ep8S6JBcl7kXREA5QxX5jGq2szUdvr4sgAuqVECoq6i6ZM4zECohaC3U6xSlC+uwdsflc9xUMM9r/VvQhHYkhQMk8Az55SkBKsUVQ3abbSRGiGBslpwBvkNzFR07krVwtMtZxb2Ov8to/ky3vlEibtJdKyekerDCi+xqSMGgC6uQRXL6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nfTyyyQZC0KDaSA6jQ63uRCHkLcMP8twOAtsQN9Pv3s=;
 b=D5BzzcKXOu5HxdEVoDasRarXRbFI1vaon9cBHFkGcEb2uryPlIKRqLAIpxdkc90uSNhODoRYJJE0WAl5Tq+zhQIHpN3YayJFi1dakTCMMplXWaDXJ1rTpBZp3Jl1V3EuP8qolY7XJfvD+LNN4eLG0sW/iGH9x4Rhef8gLyeyf7s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV2PR12MB023797.namprd12.prod.outlook.com
 (2603:10b6:404:301::9) by PH7PR12MB8826.namprd12.prod.outlook.com
 (2603:10b6:510:26a::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:17:29 +0000
Received: from LV2PR12MB023797.namprd12.prod.outlook.com
 ([fe80::5b55:a3c7:9785:2479]) by LV2PR12MB023797.namprd12.prod.outlook.com
 ([fe80::5b55:a3c7:9785:2479%2]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 12:17:29 +0000
Message-ID: <1dff3c8b-b8f1-4340-a898-397ef0dc200b@amd.com>
Date: Fri, 18 Dec 2026 13:17:17 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/28] mm/gup: don't treat truncated folios as
 non-secretmem in GUP-fast
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0173.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9f::8) To LV2PR12MB023797.namprd12.prod.outlook.com
 (2603:10b6:404:301::9)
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
X-MS-TrafficTypeDiagnostic: LV2PR12MB023797:EE_|PH7PR12MB8826:EE_
X-MS-Office365-Filtering-Correlation-Id: 06730f72-3804-45f0-b368-08df5d00e26a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|6133799003|921020|18002099003|22082099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IxuXvKq8KQFMq3yFh1+T66X6VhpHDJtOypPcV4sudVFfJ+OexAWHKwK1nAiqhobeUir4n2TsbJ8pjDAH9NI1yYVA2CCX2rULmZs23XzYGDD/At0gcmmp0/DKGrZA/eKYouU21sOeZ/BiL9J5VGeqDiYpjjJKIEyqRGNItxDld51ZiTIIkip2s+QftEnc8IBleQMLf2BU06xJTP1rdwjdZ25uOvzjQrZxebtqU9k+4JWrEkEQrcCF10rTyrwrvj4PbqW1cVuuSKm0DpLzVptlZn6d8oMcRJND9kvACbbmfhVSc0hNJCcUWQh1IBfUmtBpPGoigMZtxnvdZJWSYfAB7mskhk+Otog7zqdQc0gOnawURFWi4bWq5A42+x3zcak3/EEkG2yjtIBSBCL7I0IPQEbQ1eKAMO0wQvzvXYdVKb/PoJzEjhmfwuBxvY7uhb9eBvbuYRT1any2VvpteupWL4bOzrvZnIZChGC6w4RaHmRYfsfa8+eQqQPhLCtIXymeMYtEbYWLqUGJk76L2+5/ww7inoHOqdx7JIfi/71mXUKnoaa/O1LRbIAsQZh05zc1NBkPktj0waLbd/k+kv5Nq9EXBuYgYZkIl3hFEvG9ix1jU9OivB0Nx4c0tunV3ZE50RrfmvVu3X/aau2VJ4DxgQSLABLO38opc2Fekh5bZ5ym/HvWA4mb+Tk2rbj5JUmir8r0jZf8DbzEmtKGmuaNNw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR12MB023797.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(6133799003)(921020)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MEt4STZEdjlWdEtZZGVmMXp0VWZ2K25FSjY1Y05YS0NLV25yTEJYMFRERk1u?=
 =?utf-8?B?KzJ2c29IQ3VESVVSMDhSWC9WTmxZc1ZiYi9oVUFKMFFmWFB3TDRIbEp2TklD?=
 =?utf-8?B?ZTRrb0N2aUgzTk9OTjk5ZXNYbGVIaUlNMmgwTHduWW5lL1NONytFeFFJdmVY?=
 =?utf-8?B?NEdkdmlCM3Z2L2hTcEw2Nzh6UWxwT3dUc0piRDF0SmdjWmVNclNRU2NMU09S?=
 =?utf-8?B?dGEvaDVnc3ArUm90NTZtMTN6ajN6M1FiczVVa0JnakFlTmFIOTBYRnM0S0Fy?=
 =?utf-8?B?c1UwdHBWTHUzZmFrSno0cDBJaUNLUTF1blVuUTVhYUpxMkgrZ3A2NGFReTJ4?=
 =?utf-8?B?TEptNlkvU3hZNmZMR3pldENKOXd1NE9COFJmYVNINjJ6cnVXMHp2dDk2bS9h?=
 =?utf-8?B?NEd2Q2lMdHhkMjR0Vnp0NzRNelB2MzkzakRnYkxSUC9Pb25JQkVKRFBIVFAv?=
 =?utf-8?B?UEU5RGxsRU8wK1V1KzdCMXZQMTM5VExhbjlXVVhBNU5XVnZWRURaejBWTWpJ?=
 =?utf-8?B?ZFJZUk1wTGJyK2pvVk9ObUdxQUpSTERWck40a1RBSjd6SEl6WUJFa0o5SG5B?=
 =?utf-8?B?SmVRSE5zS0gwZ1MzSFk5N0kxUzNReFAyVFZSVDRBM1dOckhoMjU4TjJPWFM0?=
 =?utf-8?B?S0pmdkF1aFg4NXlSVDFXNVU5eVZuYjRkb1JWV3hRd2dubkdRZ3lCc3o0WU5E?=
 =?utf-8?B?ZGlnMUJhQ0dhUkJKc1pkeVM3dnFSWjN4QzcvdEw3RjMwc21lLzJmUEJYQ2Nm?=
 =?utf-8?B?RmZRM2NVY052MEhQejVpU2RjN3RmRDlyVWpxY29Fb1Z2dkV3TUlTak1tWENM?=
 =?utf-8?B?NXpkVUNCUDIyNTBUNmlIQ0Zqb1p3bHRqNW96QUpUVDVqTU1NV2QzK1ZuK3d0?=
 =?utf-8?B?Vlh4OWg5ZkZsL1RheGZsSVFnaG1vSHZwWkhjbFpQaS83ZU5lTnF5ZlJ1RWxF?=
 =?utf-8?B?VExZb2xoY3RYVm1Yc1BRa3hXV0RWYnVFVG9KTWcxMW9Bb21WaEJiOGw0Q3Jl?=
 =?utf-8?B?UVRNM2M3REw5RDdQdmNzbW82TXEyOU1vbjZrWjROTjdSdmdoa0ROKzBMdEZK?=
 =?utf-8?B?SU5iUVdZQ1dSbXU0WFFzTGtGS0lXWnJKVkZjUi9tQVRBbXJ2eHpPVm4zcHJq?=
 =?utf-8?B?TTg3YTJ6c1c5aGhhclk5Y2ViN2M4L3E4SUUyQzZoOG5RdkZIa1Z3dldmZkdh?=
 =?utf-8?B?VTFBOHBROVN4YTR0MlBLRXE5T2pIVk9vMUh2cjVZc2NneGpFWFJzQTk0dk1i?=
 =?utf-8?B?VUF5N092VGMraW4zaDVHOVBwbThiNzUxQjlOSjJaRTZrbGJjdkllUk5CTmN0?=
 =?utf-8?B?anpvU1BvUG11Smd4QjFYQ3Q3T3pMK3BCbXpJQzRPTTI5MnIwR0QwVGszNThU?=
 =?utf-8?B?RlIvZi9ZTXpLYWMzQUdlS2RwaFFQNTVSWnN3SCt6R2l1OGtNVW9ucGh0QVlX?=
 =?utf-8?B?aDRpUU8wTHpRVjFiMFBhYS9rN3lzNHhnL1h3R0JYSkZ3dllmQjkvZE1sQlE3?=
 =?utf-8?B?cGNUdVpDalpleGRNd2RUbE8wQ0dXemJCMXhtMS9lWVNIekV2ekxaelh6NTZU?=
 =?utf-8?B?UEEwNUhheVBLUHpoNUJCcnFjRlBQSkVuNnBpWDROVlM0T0VwY1YzK3lrK0tz?=
 =?utf-8?B?L1RKZ0R6N01jNlVhdUNsN0JoeGhiaTRKakxnU01jUXBueTljVlRpKzJjdUF6?=
 =?utf-8?B?Qlg3MGFWNzV5U3NpN3hIOHJIcDNRZXdvbXNpWGVqWENDeWFrNTQ2TUNQS0tn?=
 =?utf-8?B?S3d6RHBjZEFvMG1ZWUFXdDMzZ3dWRGtCSWJHVi9LOVJ4VFpUTG94YkVCdkpE?=
 =?utf-8?B?TW9WRUx1aE9YdFFUZCtiZnRQYyswQjl6aDdNbmJtTHFKUHBIcmlmZ0JuZVUy?=
 =?utf-8?B?OG5FcitYVVoyMEhTS21rcVo5eU5ES2RxVjBsTkpvN0VKcnA0Vm9GdENybHFr?=
 =?utf-8?B?Vld3VEk5NkdzaFFRNGppS243eFZZTGtRMEpjYzRwb2d4dzNnVjBvOWZHaGZM?=
 =?utf-8?B?RW00VnZCbHB4Z25xWm9EM2w5Wi9BdEpSUElFaE80aFpNSlZGMVpVQ0treFFS?=
 =?utf-8?B?WmJJVVhTamlqRU8rVVBOeEs4RWlnR1ZEWVhLaXpLYTZoQ3FYSkZzWXZzQkNF?=
 =?utf-8?B?WEpya2hGTUdXeTArZlIrNWJYSWRlS3gwZlBVVUdEcW5hRHN5NEthYnc2WXY5?=
 =?utf-8?B?ZkRTcUNVMngxRFVkT0k4ZGRXdnBZaHJwbE10Y01Gcnk3L28vUDcvdTJvWmZ2?=
 =?utf-8?B?U3pSY3dNM3dLWXhKbkZyY1cwZzBSdXZsRXg2OUJJclQzb1ZUZjJMcFBHRUhn?=
 =?utf-8?Q?rriGxy/GR1RPOsa+fQ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 06730f72-3804-45f0-b368-08df5d00e26a
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB023797.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:17:29.0884
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a65Su/HsPAqyhvaMNQ4z3ZZVV8Zn0j09wgIgXs4xqP+5V0pCmJB6lrJ8uTMheUcIxkv2vsH6oagBtrtJ6I38LA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8826
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> GUP-fast must not grab secretmem folios, as they do not have a direct map.
> Since commit c494788faffe ("mm/gup: fix GUP-fast fallback for
> NULL-mapping order-0 folios"), gup_fast_folio_allowed() treats a small
> folio without a mapping as not being secretmem, assuming that secretmem
> folios always have a mapping.
>
> However, truncation clears folio->mapping while GUP-fast might already
> hold a folio reference, and secretmem only restores the direct map
> afterwards, in ->free_folio(). Consequently, GUP-fast can return a
> secretmem page that is not in the direct map, and the kernel can oops
> when accessing it. This only triggers if IPIs during TLB flush do not sync
> with GUP-fast.
>
> Let's fix it by detecting concurrent unmapping+truncation by looking at
> the folio mapcount: if the folio is now unmapped, we must reject GUP-fast
> and fall back to the slow path.
>
> This has low urgency, as the race window is tiny. Still CC stable, as
> unprivileged users can trigger it and it is easy to backport.
>
> Fixes: c494788faffe ("mm/gup: fix GUP-fast fallback for NULL-mapping order-0 folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Pankaj Gupta <pankaj.gupta@amd.com>

> ---
>   mm/gup.c | 15 +++++++++------
>   1 file changed, 9 insertions(+), 6 deletions(-)
>
> diff --git a/mm/gup.c b/mm/gup.c
> index 86a9447d3ca91..b3a914ff041f0 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -2922,13 +2922,16 @@ static bool gup_fast_folio_allowed(struct folio *folio, unsigned int flags)
>   	 * determine whether the folio is file-backed, so a long-term writable
>   	 * pin must fall back to the slow path.
>   	 *
> -	 * Otherwise, a NULL mapping proves this is not a secretmem folio
> -	 * (secretmem folios always have a valid mapping to the secretmem
> -	 * inode's address_space), so in that case, we can continue with the
> -	 * fast path.
> +	 * Otherwise, a folio that is still mapped cannot be a secretmem folio,
> +	 * as truncation unmaps folios before clearing their mapping.
>   	 */
> -	if (!mapping)
> -		return !reject_file_backed;
> +	if (!mapping) {
> +		if (reject_file_backed)
> +			return false;
> +		/* Pairs with the fully-ordered atomic in __folio_remove_rmap(). */
> +		smp_rmb();
> +		return folio_mapped(folio);
> +	}
>   
>   	/* Anonymous folios pose no problem. */
>   	mapping_flags = (unsigned long)mapping & FOLIO_MAPPING_FLAGS;
>

