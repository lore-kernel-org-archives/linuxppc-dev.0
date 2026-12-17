Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94D2606A339
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A2Ph2S8z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr5Ry2M1pz2yRZ;
	Fri, 18 Dec 2026 09:43:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c105::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797547438;
	cv=pass; b=O8c9PkFji2Pb63mMMlh5Qj5sflDPdSV789BFT8LYglEqGbaXG9FiVvpeSBsuEvvDNsS0oTsLQ+2meDO10D2YeBXzGaQc4NUET6s5CoV9VIqMb3xzMdxN3iJuZzS8C2+oADWxArypSvo4AE9MCN8IGcZKUVOuI2KTWwWZVAWKNAjx+BYfoxBeQhun9CRfaHPTh77brPWqEKTuaSk8WkDs8I6rrLMnzUr9LfaHK/BH7aTpnCF3U316kBlJidGAFeulDzaelfnadQNmDVAjmGZFcU8ket355f0SeIMgdvNBQrGq9GW1oLLx/HMmSWUZcuYcn5S3dsRhZ+R3KWP6YSlvxA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797547438; c=relaxed/relaxed;
	bh=1hS7DfxzxF5osFUZMu/xlO6CUNUspqivkSJnD1jB+2w=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=JPD9N0d1Lik8mDuBnNiIwGlBWNk5FQJqAAIQvOnVYKqBvlHVaRJKYa8Ic2iZar451hXVdd60IksQCqKqjCnqpuwsM6aduNJGay5kssswzwsDm1nk/FP00W7i7o/Hvpd9JLhyJ3HGDi5kIIislh53xV24AOvlzs4IPBGYPA4lBoZZrMv0hXrFyTZ+mswXZJEeoeF/KYCDTp+szuvU7bnKZheeJfAQXaMPAUGFIkeyiHkget7yHzIUIBZjhduDfi7u5N7aQ4yDt3Cr86ff1tS9m2aHP2nlrYreX70z1bIk5jt/PX+a5Efbdbrp+tclgN7CycRV5WiAo1U6w5ASAcfidw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A2Ph2S8z; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c105::7; helo=ch4pr04cu002.outbound.protection.outlook.com; envelope-from=jhubbard@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=A2Ph2S8z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c105::7; helo=ch4pr04cu002.outbound.protection.outlook.com; envelope-from=jhubbard@nvidia.com; receiver=lists.ozlabs.org)
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c105::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr5Rx4D2yz2yQn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 09:43:57 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sqE/aDhIrLHJG9AaS5QuzaE7C8mDgABFpaysR6YWUd6Yv21ZLQNuWQJ9/iaTUHiExiN7Q0yTzsjRTU11Y3P5k7QG4+IQSRkA8cXzkxpAZspxgJXsH/2Nq19xabqwKEqSNp/i/TXlY/u0+B/giTLB21K1nAC+on2SdVlsRtbfoU9xyMvWJdYHjpEijqYtoO+qzLFbrruav7KcsKkxbH0vliTymAK4igmneLMnjlD3CHIZzLR1vloUCVI8qQetP9Q52T55obFrqvFgmeKF3d+wjR6941M2PPZSOYpuVow3zsEgCs9WXsFmpc1HF06Rtu5pZmuBCroJeT8Wgt/YNTvOsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1hS7DfxzxF5osFUZMu/xlO6CUNUspqivkSJnD1jB+2w=;
 b=ZZ9qNANBRgVLluwAZMDw0yB5AH8shC+esr2sXV8VwPIFQSoR8bJOX9BgwJSqDFEh4JmhrdEjozrU+CRcc4zt81S16Uo05xswJMyP87I7BCGvTFSn0RqveGRcfrTED4GgrqxqdnYJUQTs0SFJaYhPwqAj3Vr7wrubo+arh+Xfc1CrlIjHq5TjRlaReaQMI+iE5QA5D2SX0Z5lQRVDHvDYjrCfwncUiSJI1RL+lmwGjhJmsxwAKXv37dL7PBBH7xz716QSKsj/S4IMiNlc4G1jn11irwESU/S3vF4RbrpCk8fSWAJV6LFdNLsvmPkQdBTFtyJAwbz8Qkj6b8diT+LSew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1hS7DfxzxF5osFUZMu/xlO6CUNUspqivkSJnD1jB+2w=;
 b=A2Ph2S8zs2gCqf3TsAJ2sDEvwgyK7M4UFfQfBMPijHHtluyvEL3Xy16I/1nC7g9FKkbL4Ymw45mzaF/Eyu1ZYoIvTgk5WVlVG1TYXk7nR6BGyFqo1qFnHBX0bA71s38/MKcD7PbEUZzbbauPKJsayqOvqE39parISIxb9uRwzilVIj2gE9jbzYBfUw+0TkhKLpaR3OEB3z2+cTuC3KdKIpOlWAF/KNsBtPPTETCKCGFRsLymxikNnE8N9ZQHVKJZ16nuf2nc/TOPvyOOdsIIoNcsgqqE6PCiYGgWqVorFHXHg/5z5jrCtq3XA2zfvN6W4sRlKDyDEPc2y6j0kxgNTQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by DM6PR12MB4185.namprd12.prod.outlook.com (2603:10b6:5:216::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 22:43:31 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 22:43:31 +0000
Message-ID: <25ce4012-6b99-4187-8017-b3876b9d2db5@nvidia.com>
Date: Thu, 17 Dec 2026 14:43:27 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/28] mm/gup: stop populating on a fatal signal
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
 Jason Gunthorpe <jgg@ziepe.ca>, Saurabh Sengar
 <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>, Yeoreum Yun <yeoreum.yun@arm.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0073.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::18) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|DM6PR12MB4185:EE_
X-MS-Office365-Filtering-Correlation-Id: e80c7016-ff5c-4015-61ff-08df5c8f2ca8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|56012099006|4143699003|921020|22082099003|18002099003|261022105027099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mc5jr31Mcev27TCfjInNB7hFX/mrUpjv9XWWaiXXLYauuIiiC8TxaeXhx/s5SS8KO/0YysHT7d1xT5DBPXhfoMWc6NlvZBbVKqucblGsZP3kJoaEY6HaJT29O6yjkO8CEL9E6uF9vSbYlJfXGHUgO7FKs84OG1lNfnXxg78QJs6gsB82Qfv0/IZQ/ntnD7GFRFXc7fiVGUQMnuzaE3ZYgn/zMAzzPeo900oBYRuIG49NT8G+G8MQ8dB7L9mBtsvc6ElAvddNNpLy/JNxll5t5r+YZVt+j7jfReURpoTAqaHGq45FzKozoBnva9Zq+3qG9jEn7sPHNRl1y2d0cTxRjyjGbKMV190+OjgP/RCyTqKN8fe9j25nk0aUWJImNfL1yv5MizGp8aB0OGX6lM39uRxqYnB9mXVEd/jWN8cF81fb1Zgm2h5iq1AYPzSA+nVYxNj9lkgPB8fF/iDjxHbr5wfbiYD6GoaJNhgvik1XDWwQXo0KwcMbnw47Y7fcTwZuBzQPajzSGANRnwDd8ZNOKgZFLDAS3awqBIpSSbz2a74jsUWTWEnMM92dHTVKhr5wfSFSp6nmvb26wHRImwrYym9/9E9LVmiCLRAKVJizg4lN5PFmO/zAY5KNS4U9KNqEKiOLi/lnFCR6AdTGkXKwpF7RkiFTfxV93SmGgwN00YFbfNIYyiJ5pdTLBC+DueBVLVsWaHsbVP0/xk+GTnaCMw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB5614.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(56012099006)(4143699003)(921020)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SDBwVCtvM1VtTUlScWg5WUZpNzhyV2s3UC9NNWs1cFA5L0YyeVEwMTR5TWVX?=
 =?utf-8?B?cGtiQWt5WEZwZHduUUdncHJ1bkpkU1ZFRnlMV2xTZzZCcG9SdEUvL1pRcUlG?=
 =?utf-8?B?QzVuMzlEellJdjFkRlczUzFhQmF3S1ZrWEsrMjgrMmhkNS92azc1KzdvWCtp?=
 =?utf-8?B?aUg1VWpZL2Urbktkem5RS0lWZ2gyQzVTSUNtUGt0cTJOdkJRclBHTlR3b05z?=
 =?utf-8?B?VWhwWE5zdmtoVVpmMnBBbUlXS09Jc0N4dTNRK1JkY3BrMmp1azVCbEZpUEVI?=
 =?utf-8?B?L0tEMWtjQ1FTWGlFRUZxTzNYWXp3NnVJRERrMGpRR0RVeWxRS2NmdmFLNnQ3?=
 =?utf-8?B?RFdjcWZnTWUyVmVUWE11d2tPY3Y5VkV4K3ZDbjBESnkyWE1xaFowZ05SZzUw?=
 =?utf-8?B?MDg5blI1dmxTeXVCMmZNZW1tZ1Byb1dYd1k4M2pKODlONlNMRnVDVzRZZkFk?=
 =?utf-8?B?NG5CbDVndjREU1orL09jNmQzNTZqQkY5eE9WUitIcmpRdnZMU1ZrS1h2SWc5?=
 =?utf-8?B?TkNBQlY0YkdNelBRU2JZQkJpcTlCWjNZaGFWc1FLR1pQKzhSa0xGejZTNmxq?=
 =?utf-8?B?T0UyK1QwaGkxSjBneEdkWVhvL3ZCK01qTDJyemVsaHhwdUN5UmJiUGgyY1pt?=
 =?utf-8?B?NmpLNS90UlUwdzFmTUljKzdoVVZQaEhKekxUbjdxN1hRVU9Zb2FGb1JneWl2?=
 =?utf-8?B?cnhCMWlwMVZHUXFvMmgzdk85VlZxRmhJcDFiR1lndkg0bWQ0UG1DbzhDdS9i?=
 =?utf-8?B?R2kzai9hNGMvV3pYMzdOOVljaE5vVVc4VkhXeHl4bitVUGlOa1lNL05kUnFv?=
 =?utf-8?B?TmhISHFLS0twRTFtTXo2NEhFaHVUK0x6Q0tITGhvZUkxRFNZbWhSSWxmMEJm?=
 =?utf-8?B?VEFsTmhXS0MzVGVTdXhDdHFrMlRRMEdHcDNSbXJ2OWw0YStnUDRrT3hrd2lM?=
 =?utf-8?B?TXlMdU1Yc2VEaWF0UThBeThzUzNPanN2TkRqNXl5cU5kcG1zYnBCWUlMWFZr?=
 =?utf-8?B?bytJdlNUNVpKNmZINVRUcXZPVE9hZWVMR2VpK3JsWE9VWnRlVVA3bGdRS05z?=
 =?utf-8?B?N0E4MmxvNWc0eFRBQnZMdDA0K1Z4dUJyTUg3RklYd2pYQTRkN212SGhHMU1D?=
 =?utf-8?B?TGkvUWd1UHFqT09Gc0ZEdEJwRWZRa2ZYT1lxSkNiUnBlUlo1bHB5WVNHT0U4?=
 =?utf-8?B?YUl2QnJLUkRKM1NKWEIvYUx4em1lcGd6cTZ4aFFQYXZBeDJYemxOZnZiMVJj?=
 =?utf-8?B?R0M3MXZSZ0pNaHpHUzJmTGYxLzhrbUNKYko5N1ZaWlArNThGY2dsck1Xcmts?=
 =?utf-8?B?R0NKNHJYQXgvT1h4WTZQVVI5Q3hVcEhMYldIRGpwTDlBQUs3Z3RLbGErdHpl?=
 =?utf-8?B?d3I1cFFySkMvZ0tmRlUzZGlHSlFSZE5FVng2SnUzNENxUXl2NlpwbkdlM2U2?=
 =?utf-8?B?TGQ0YzFFaExyVUlYTHgyaHZ3SEI3UVdqVzFJank1SlliYTJVV3BIN3ZCcytw?=
 =?utf-8?B?VjhLUWE4QTFFckIyRm94TVo4OXAwVXNxN0xVVDV4M1cwZEczVlpta2htQ2tq?=
 =?utf-8?B?Sk4xLzlIWXU0UzlNSWIvOUZHMG1KdjV3NTRtWDg4SlBFMHdIS2VMQkx3QlFx?=
 =?utf-8?B?cUw5SmFGQ0RDeVlKNzJrRTBDSkVMODFvOThjaDNwM0JxYTAwSVhNVTFFTTNi?=
 =?utf-8?B?S2xtQ0ppVENFZFF2SzZrV1BERDUzSllkVlUrcUNOcEVIT2JLcUZYZlBrUUtn?=
 =?utf-8?B?bzdpWFFWMENPMG9paUF4RGx2RUVpY1NpZFU3UWpiaG1QYjBBbUZsUU1qd1JF?=
 =?utf-8?B?Q21NOENYNDBlamhxd3hKRXNlU3AzK29sRE1mSXg1OFd5SENDUnVmbWZLU0RP?=
 =?utf-8?B?aFRLQ3JsQ1ByMjEvU01lUHQ0end1eEFLRmVRemlLWUlWZERLd2N3U21hR2o0?=
 =?utf-8?B?cmRoeEF3UGpWbi94Q1FYWDZKK0tWdzkxVmVtNDVPZVgyNmpmZEF0ZUMxV0wv?=
 =?utf-8?B?WVZFOWtEV0J1cHMyRUV3ZllhL0IvdXN0UzhKWkNtUi9aMG9UZjFXN0Q2cFZ4?=
 =?utf-8?B?Z1cxclJQNnF6VDdvWnBlNm4zV2t1WlBCa3JDamtWTDJDWVpjVjhWWjNJZms0?=
 =?utf-8?B?NmFNelZHeGVqSzlLZHA2Sm9vNUd6aytDRVNIYlRycTNUNUJGWnhNRmpBZFZx?=
 =?utf-8?B?VUpHaVJ5K3ZoSjZ3d0w4U0FDb3dURWsrVlJNaG9ObGVsMDZNYjFQM2hQL2Vl?=
 =?utf-8?B?UHkrQkhqVmU1b3VpdDQ0SVRjclR1aWV1clpWancxeFdVTnpubHp3Yms0TG8y?=
 =?utf-8?B?cm0zWTRTbjdXSUQ3ekhhRm1PeUI3TWM1ZEhsK0V1eGVDQWVPbi8vdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e80c7016-ff5c-4015-61ff-08df5c8f2ca8
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:43:31.1314
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OjaIUEsgAmABoN7FZ/krbZ0rMdZ5aSNI2ZmsJ8eoCHL2jUDKSCoc4+cNo3HxaFrDQfZtpxYJZtuMvVAVOdys0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4185
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 12:03 PM, David Hildenbrand (Arm) wrote:
> __mm_populate() ignores errors when populating if ignore_errors is set, and
> simply continues processing the next VMA.
> 
> That includes -EINTR, which is returned on fatal signals. Consequently, a
> killed task continues with all remaining VMAs, getting -EINTR for each of
> them.
> 
> Let's just stop on -EINTR even when ignoring errors.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/gup.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index c7fa85a4e71df..39eb0eb01b67e 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -2069,7 +2069,7 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
>  		 */
>  		ret = populate_vma_page_range(vma, nstart, nend, &locked);
>  		if (ret < 0) {
> -			if (ignore_errors) {
> +			if (ignore_errors && ret != -EINTR) {

Reviewed-by: John Hubbard <jhubbard@nvidia.com>


thanks,
-- 
John Hubbard

>  				ret = 0;
>  				continue;	/* continue at next VMA */
>  			}
> 




