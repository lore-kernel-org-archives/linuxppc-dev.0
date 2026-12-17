Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AA3606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W8CeIF/e
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr4qf2gLhz3bWX;
	Fri, 18 Dec 2026 09:15:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c112::16" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797545758;
	cv=pass; b=CNkXeORNRO2Q8GSRpwDQHiVKRuc/oQY1hNSzVHDlbkXxHyR1v+kj9vYqGpBgQFgH+Ftu5jl74Uhnv3pNmJSnxn5XggK1XETplsernFrp+QpWXbGbj7zAVmqr4VASIMc+dztT5j9byG0wHER/JGzJ0/QOOUJqQsIJL4DuagsVXSQuXLsOcVxdE2cPY5kk+OLYhtfBe+HPK+n+E8VBWyYu1fjv6thDra5Bicx+MBA8jXGbnM6l7oOWF/w2c9hW/wRlyibgYmcBj94icup4LQEQ0urgjwVlX3HBRPPsUiBICPxKlENCmrjcNPHylJAR5q/0P6DgOAUrdLaOtAWN71ybYg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797545758; c=relaxed/relaxed;
	bh=6ZqkEhTAQbqUACRZy0YT2SkccERcwfxYoIx3mGzDm2s=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=ARFo4RfOsgctc3EnDw2vcNsCk+eo9rYwpUxwq7clQNWq82Kz/MXtG22yFbjqEXBF/kzK56n8YyzLTjCUHhIUPVLQbJo4w9T+4YqjZ3Q4wzAeuw2dwmV4EUu1sQXXHEW3GSNEO5rN1IQ9aFgn3u+uc6kNPBTfowE/+Y8P9JMromcSFDsIhmbNAbWaxnkIInDzA8GU4i9MOE8ObLdNPdwMDRBitAIS9zrdAr2pli9F+s2uB8FnEeigmm11FPaQHo2TqboqacerGfyKVbSQL/aY4ATlzVHMxt52YXemTO0CJjT9AIo4i7cIddP3+HBnd7E1ro0YLqwe0dBiFOUN+RD5Mw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W8CeIF/e; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c112::16; helo=cy7pr03cu001.outbound.protection.outlook.com; envelope-from=balbirs@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W8CeIF/e;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c112::16; helo=cy7pr03cu001.outbound.protection.outlook.com; envelope-from=balbirs@nvidia.com; receiver=lists.ozlabs.org)
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazlp170100016.outbound.protection.outlook.com [IPv6:2a01:111:f403:c112::16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr4qc6dsRz3bW7
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 09:15:56 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ln/Lm6N6s75lJMpBgUZzstu7jFwixmDtWF3oeANXTxX5Xl807P1UqEUAZ+X7YVkj4QaVJX32x2Ne+JzWHChA+VpWZ2iQ1tQ2WFVgGtKM0KIc7UvFYwMcwGizxsHOnESRh1Xn1Xlmmc2b0rtQTP+vBPJ2IHGCvVbW+Dd7LV5NS5rHaYNtV4ksWt2VOTuvqMA3fDMmi0wwEWTUTQPANDAguWQrzMyTUYmQxeqnf2ETu74vU4Ayxmmzi391/oPEN1pDEhZw9hWvTr/LkxrM6KWohmnti22ZzEmZ/pLGMkgyt/fXhHLUY24TNe/3FDHqhIRWs8NPiVYV62yAH3qwwgTvsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6ZqkEhTAQbqUACRZy0YT2SkccERcwfxYoIx3mGzDm2s=;
 b=PrzG7lEP+tw7ne3uBbFs9N4ck3lRQGDAVCAz9p450N3aM2UC3tO5jZMHI3FiMMoDZOvRY9qf+V5jVrdWMwtQddIRU9XYlCp547UcQJGrnMPDgdGsgw0elI8RrMLJa19vECECXVL4rlesUXBkJrEQFNNt4qq6uW70UpwC8SR20qGlQh/M6eotsxsXMrtmygyHfSJ0HD3JNyMw5pbf0ZXIqnARngBaS2GvVHfCpElu7lMNkfmTEvgYMPaNCMgvU7Z8zBzPMk+uvgmDg7SKbptOHAD7eZz0iLiBpgDEkxy6Tu6zgQJUwGSQkvrUCw9HTGwy43lWT7UyeRD7lXXlFpfU8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6ZqkEhTAQbqUACRZy0YT2SkccERcwfxYoIx3mGzDm2s=;
 b=W8CeIF/eIyU1e8WMpPx2CLStCIYiX8kh571Xr1Cpuw67/v3RlMslZFf/i5UI/XfYL0totp8rnLlYjpffdYQBZmDF7LSfBUiyTV7ET5okUCqHr6g9X3XhttQFLvooTCqK2hptVLw6ByvfX2V6pb12kuEezscdM6jxOC5iaUXBNWwF73Bcxg/V81u3emuXiJwKami0SZbciv1ZY1qSDwhKyplTk6+Z6j7v+KkMUO0evpfXyQP+SyBSPgws9SD+Trpa8vDk0/K1/p/HLM9MA70Vlu3mqlCOTDQra82iRb2quTATqJouXgmGYnTmwMFZN/TwNOzfz46ZMV+aGe2sNDQ7AA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA1PR12MB9739.namprd12.prod.outlook.com (2603:10b6:208:465::9)
 by IA0PR12MB7774.namprd12.prod.outlook.com (2603:10b6:208:430::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 22:15:36 +0000
Received: from IA1PR12MB9739.namprd12.prod.outlook.com
 ([fe80::769e:ca66:82fa:aaf7]) by IA1PR12MB9739.namprd12.prod.outlook.com
 ([fe80::769e:ca66:82fa:aaf7%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:15:35 +0000
Message-ID: <033ee89b-1074-4624-8846-062c53cc3b79@nvidia.com>
Date: Fri, 18 Dec 2026 09:15:10 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>,
 Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>,
 Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Suren Baghdasaryan <surenb@google.com>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
 <62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
 <20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME0PR01CA0048.ausprd01.prod.outlook.com
 (2603:10c6:220:210::19) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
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
X-MS-TrafficTypeDiagnostic: IA1PR12MB9739:EE_|IA0PR12MB7774:EE_
X-MS-Office365-Filtering-Correlation-Id: bf21f8e7-ee42-4262-6f4d-08df5c8b453e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|10070799003|18002099003|22082099003|261026121527099003|261022105027099003|10067099003|261022075727099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022113327099003|56012099006|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	H5+VOzyD8gWRRMDm6Wi33QiuOlNf9ZRPfNJKu3bqzvggP5jbz0bKgnoXecZ2cdfbLOOpN0Wmj0iVLvkiuth7bIeaG+8DKcaa8wZCjpKtqym/t3td3f7RyBuef65OZkERv2Bx5/erx1Df/ObgfB9+n+4H4QkEWZk2sbp1JA22cIM1Yw92kaB9WS+ZBZgjGwtprXfowlotvsiIlqMNAyzE0SwdyHTIIBydJRXww4lJ86HlOYYEVAdCLojDhnlLHR3UvsX9JR8ONzeEAuk5OjuDyNXRNQgOLvJQPD16xSJ6vtTJVQyHP+v18J/jBPunyxzcVDzHyjd2M4gAHtQHZOlvvS773kge8/kp8iOOQgeA2UZgPS4+8t6eJOfQYeA9TqbqniZXsmRX2HROxdOogbA9BjSFxFY2hVUIdAS30ICPJtIbSXthfXzPFzgZvvKhNMDt2jx1mICi3sEEt+tvtMhjxUzB1etFdiQklp4LlU7EzYt042LAM0kVZHiqjK3JsI/BTwJUFqplaIP6H0SIMjH172pNk+lDpWzYBfMiO+3IrnM3xE1U5lbqZ2H7pj8ZWxQTSyystfVURFDAuw6xTj/AD9fWhHIN5xt2Ps2pyr4sHtjxavctI4ci3xYlJwHUR0rnJb7t4tL1uT+Fo98B5F2edvNZ8oR/4YQodGCGZNiXGB4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9739.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(10070799003)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(10067099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022113327099003)(56012099006)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MG14cUk3Ky9JVnlzZ2pPZ1VSWUFvYXVhYVpMN0trTGJYMU9rS08zZUxJY1hq?=
 =?utf-8?B?dG9YVmpoL0FlS0tncnh2U0xoMk9Xd3NmOW9vWW1pRnVGeFBibFI0VVJCZ2R5?=
 =?utf-8?B?RzBwU25tV0l6NVRCVlZVVnlZVC9pSWo4d290MUs1c0lYZ0hzOXBabTY0Um45?=
 =?utf-8?B?dFozaFVuOTgvY25PS3ZBSGdMSVF2YlhwT3Q4bHNBbFJFQ1U5MlRtN2FiTmdG?=
 =?utf-8?B?RGIxbHlCcXEzSGl0cHdkS3JsYmhiZ2MxUU9CYXJ4UDczQ1Z6TmRWeGV4bE45?=
 =?utf-8?B?RURyd3ZEcWNFYit4RFNyU1FPYnFBYy9TR0pCQmZxd2N1Y0g0OWEzQmxzMUY2?=
 =?utf-8?B?MXNvR1VPd0Z4SDR1dEs2V1NNRWdpaHlmclNUNmdSNUE4ZUx5MEdSMzhOZzlr?=
 =?utf-8?B?aDlpblNXLzNlUzcyQ3QrSTAxSU1wUzEweTdIZ0lmcHpvS0RQVHU2SVRrMmpj?=
 =?utf-8?B?Y01VWGREYU4vWWFIZm0zVFBIdXdFcy9wcmNRRG90S2d3dFlCZlBiR1lYbWll?=
 =?utf-8?B?S1RyYWIvbmxCSlg5VlNlbnVEaXVsVC84NzdrL2JzS1Y4YU94aXZtQU9BMUQw?=
 =?utf-8?B?cHpzV1FCU1B5SndDUlg0cmR1SXU5TmZ5b2FhYk9pYUhIYlAwU2t4emNWUUFr?=
 =?utf-8?B?WXpJVjd6MThxeDh6cG1Nck5YSlBzR0JaOWdhVWRUelpBM0hRK0t1a2R1ZllX?=
 =?utf-8?B?UVpnU1ZyK3FiUVFMZ2IrejA1SlA1bC9Ca0lwRU9oc2Q5Q1YxbmxoT3lwRTFZ?=
 =?utf-8?B?aDVUM1dRM2ozSWUxYWdXZEtQZnRNZTNKTm1CZ1B6ZlBGMW5SR0U1R2thYnhj?=
 =?utf-8?B?bEpvcUoyY2JndmVJWm40Z0ZRam9UZFVCWmcyaVFycXBkczFYRmIxTlpQYmdN?=
 =?utf-8?B?RU90U2tvWjc2NnZwbTlTamxENWxuRGxEMjc4N0FhMzZTSnpKQnRzUklSL0ZH?=
 =?utf-8?B?SndNenRMd0RrS1k4eFJSUitVU3YxaFZBOUV2SlJ0UndxRlhFMGtiSEJPOENE?=
 =?utf-8?B?K1ZNN05pUXRrV0dHSTYrbXdYOFV3UGxVc0RkOW5oSHg3VXJRVzdyZWVqbitO?=
 =?utf-8?B?MmJJc3FXWWUrK09xNTd2c1dKOXdsc04zSmFlVEFoRVdiNy9CTlhoem9jUlNk?=
 =?utf-8?B?ZWxLRG5OLzEzREkyZlM0eEFWZ08vTDRHa3VHQXZ3TVJIbnNXR2NYc25OY2pR?=
 =?utf-8?B?bWtkSFVMV1c0TmZEdkl0aWJvTWxwbVZac3pZN2JwSXhFTlZodUJkSVdsMW1p?=
 =?utf-8?B?NUVJcURUb1Y5ZldZSnRwN0lUVGlKSWdZYk1GR1pxZmpBYlRjWmozSWFmQ1Ba?=
 =?utf-8?B?cWc0SmplVkVNYkpNRDR0TGZMd1JuT2pPVkQ5cTlVbjNDOG1tRlpvaWZDa291?=
 =?utf-8?B?SkQ4U29KZG5xZWIzSG5aRnRna3BBa0JPM0lNbEdiVjVyL1lMZGcyMTNzYmJk?=
 =?utf-8?B?Qll0dzNsRFVrdmpoQjJBREc3WGlHWW9UcUFkOS84azB3Y0E0cmRWNmliVm5M?=
 =?utf-8?B?MnFER0lLUWVDL280VDdzT0tBYmc1WmJXZ1VaTVBCZXZkRjNITmJ5MHQvODFD?=
 =?utf-8?B?c0RJOGljMm1VSXRURFJjaHhTUlMrcmFMckk1TGh6MzJmWUtnd2J6c0Rmb1lo?=
 =?utf-8?B?NEwrM0xyTW5XVDVqRFhWL3pSNU1tZFY1NUJqanQ1SXZodVRlSkM2Z2ZNcEZl?=
 =?utf-8?B?eVord2k3UHdZTklrOTJHSi9aME1lcHhBTEp2c0xjNUhtMFlLKzVaY2FLdnM4?=
 =?utf-8?B?OE1UNnpYNEJzMjVON0Irdk9MOVZuSnBaMzN0SlJCTnAvb0lLQzNSTTlmM0Vh?=
 =?utf-8?B?NnFhOGxQTGczTG9sb3pqMitZV3JlaWFFc3ZXaTQ3SzV1TFU4SWV5bit2Y1k5?=
 =?utf-8?B?TkR3ZUZobkVnU1BXbnVqUWdlZk9LOEwvc2xyTG5zbktMbC9GWm5hd2I0T0x0?=
 =?utf-8?B?VVpOd0lhZnc4OUNkUEcvZUtTcTBoOTlGVVBXbURKemJ5KzBiaGpRcjVmVWtB?=
 =?utf-8?B?b0VRbE1HM1kvb2t2cHNuWGIxcEZBbDVUYVBCYWUwMFhXdFJaNHowQm1DdnZz?=
 =?utf-8?B?ZXlUVGFkTTRLakdqYzlLWVZ5WWhNbEZOVjF1cTRZK09sY3FVNkdBVCtPTkwy?=
 =?utf-8?B?dVlKcE55WFVPaEhDV3RTai9vZ1Ixc0dDK3lSUUdIb2JiRXlCMGdKcW1mNCsr?=
 =?utf-8?B?V1drQnJ1TDh0TFVWZW14TGQxR3V2YVZRMkJCVGxqQ3A1a0Z6MmIrMStDU0RY?=
 =?utf-8?B?N2s5VHpCRjVqTjhTSmpBQjNjZm1EWDBwMnB2UVBkTjlFTFlwbi9XOWtkaFBX?=
 =?utf-8?B?cmNkUDNONGNOTldYc2NNYWZNVVFaazNMMU5vOEFhUDNrL0hRQjFGVDhEUG9t?=
 =?utf-8?Q?P2i7JVCzfBs08Qq0z5P/qfeZrG1PYeSVbiQ9ab/JeGZaO?=
X-MS-Exchange-AntiSpam-MessageData-1: hpBuePbYJ3Vmgg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf21f8e7-ee42-4262-6f4d-08df5c8b453e
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:15:35.2045
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CIzB9IdD/LTvtI1gbyRtVWtemR0eq/KdOezlht46+ibSymBREuk+qVlUdLAJko6AX1URm2l4TNO2i/hN87D1Ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7774
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 9:02 AM, Andrew Morton wrote:
> On Fri, 18 Dec 2026 08:54:29 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
> 
>>> Performance: no change beyond noise (within about 3%) in 24 of the 25
>>> measurements.  GUP-fast over a packet ring, whose folios have no
>>> mapping and so hit the check added by [11/28], took about 405 us per
>>> 512 pages with the series against 190 or 370 us without (bimodal
>>> without it, cause unknown).
> 
> This slowdown was bogus btw.  CPU frequency changes messed with the test.
> 
>>
>> Andrew,
>>
>> Thanks! I am wondering if it is worth converting any of your lib/test_hmm
>> changes and other tests into a permanent fixture, do we need a new security test
>> suite for mm or should we get a new updated skill?
> 
> Sorry, I'm just not understanding what you're proposing here :(

Just trying to see what it would take to reproduce your results and it can be
automated via an AI skill? I assume that the test bot wrote new tests to check
for security issues?

Balbir

