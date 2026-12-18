Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B147606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 11:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3ollYAmB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrQX93GLlz3brH;
	Fri, 18 Dec 2026 22:33:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c10d::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797588051;
	cv=pass; b=NjqtGjRpvfRm2Yo4X8wh5WpOrNfEkg1v4oeBzuHsgBsgmBYjpo3gL1x9S4stWqOMHen6H55Z1rfYO88GHqo1rNGlcZfGYrDVZuGfIfKcII/GiSOJjEMM/K31zKW6DHe2o9iyf1Iv0VHUmcRFZecKziucOPGSGackzKfxxGQHNmhEhz5CjKyrxHCHcvsvHMzhwGhu+K94qiCK1oxAEgCcIxUHdr2L7uTECACM/Oj0Bwx5szIcp1428o+WG97Cuy72Hg4ovRnohKVQPr6WeUS4fd3vmlzzYqSZ168wwYWsUOm7mSaaD0RisSl4Y+wg5sBb5HI2YBQP3LStY8G4tj0j3g==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797588051; c=relaxed/relaxed;
	bh=ViTTi7Xgup+ELMkqs0v35jL5h0E/qATrNh4I8sPDKMw=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=ashdcagu8GMgW9RcY8LHVHpSG0HjZIfixI1hEDaKEkWCGdewWUtbC6Ih7O4qiy58f/G5bmLk0Hus8YsGY215rR6ppdACM7PT4HwcWpLLRZhlhRK54UbCn+PD8sY78LurXeQ9B+0vlYV0Ata8SJBHj5KTPAoXqPGj9TVb5c/Z77nfeTQ00JB+lvA0B6cMmGwrVGJv4BuRIaqC9psOJujmtYPfykA1Lcc6vKskwaQ7VKo0oXVBLTsz3BDSjHmuWAUIx5c218mrkgYjPHBh9RaBSNuabWQWLEUFJOWa2NFLMvXZudEpKxdL4mpz+QhQtTp/orWZvLl8XB3UAveQH5XcqQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3ollYAmB; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c10d::1; helo=sn4pr2101cu001.outbound.protection.outlook.com; envelope-from=pankaj.gupta@amd.com; receiver=lists.ozlabs.org) smtp.mailfrom=amd.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3ollYAmB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amd.com (client-ip=2a01:111:f403:c10d::1; helo=sn4pr2101cu001.outbound.protection.outlook.com; envelope-from=pankaj.gupta@amd.com; receiver=lists.ozlabs.org)
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazlp170120001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c10d::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrNSx4V8Zz2yjs
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 21:00:48 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ivVlbo6L5i2ooImnKXvPDPO6g6mNaJEUFXlHhTZusapYjEiSXWCQEVR1inxGx+qCQXZ+erM6qlfrXmJpxdo8PK6MfQNvPDaHV8xqrPW/ziK5VVyNYWa26OjCjTix+O8kFWIzAMSl419XHKIkl6UBBPlz4OKneJp9Cen/j/AAxyi4hd+IPcJNAiOA30uT7kVz2Awxfq0xGrSom4hgMHHbQq/3ZDLB7g3ZzRTqUZFmTvUBGcKwb0Ohrv+YINt2Tr3ybToWDPzA6MlB3g/LSIGHI84dpvYZR/0q7mb8G8QbObjsVSN+2rQ8kxmnB2QwCU/camkcJx2EBnUlBVQ7eZi+lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ViTTi7Xgup+ELMkqs0v35jL5h0E/qATrNh4I8sPDKMw=;
 b=bKFv0OD7XrDTLEjTf/cdd6Ejs+z7GuiIAU60FRiKg1clAPYIkuRc2LyJDtExQ4nzG9fl7W6nZgKZxztEaaZM6vZxqZv/UjhqT3reXDCijPC+MYt9Tzo6mhbfWlcLsw0A1QXg9AqZQn8prdWMXnPzi70EN7OYhOqAcUwDra2mEC+B1B6GShKTUgiRspkXP7UROD00ki5ih7TRiziZsaqkfItOXSV+RF7lkJa6ChQio0O0F07Pc4OKeMxN6WrB6r0BMXEkq+aMiBVN2BufEq6rgVX7ul8XeOOf0NUFb862nHugkRWxwvL3PvO7dKQSiZiqR5tWFexrp4sBmbQJMOQxDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ViTTi7Xgup+ELMkqs0v35jL5h0E/qATrNh4I8sPDKMw=;
 b=3ollYAmByEWhhUun8nqHK/N2C8RvQsFb0MPH9fbwyzU4L5Ch0FDhe+tKCRvTmKvAx6FUwQZZr1QDfg9Lc3JA+G6ns5YBF5TpoxgkQZZIZdm6WvoDRnvgFMFeCoyAObL38n2IhKpGYIo+cIiRaxS+Qr+wnhigOYmigrFetU2mzkU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by DM4PR12MB6303.namprd12.prod.outlook.com
 (2603:10b6:8:a3::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 10:00:27 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 10:00:27 +0000
Message-ID: <eb533c2a-001b-4675-bdb9-c253f7322eeb@amd.com>
Date: Fri, 18 Dec 2026 11:00:13 +0100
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
 Sashiko <sashiko-bot@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FRYP281CA0007.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10::17)
 To IA3SPR01MB72172.namprd12.prod.outlook.com (2603:10b6:208:715::11)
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
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|DM4PR12MB6303:EE_
X-MS-Office365-Filtering-Correlation-Id: e9a170c6-5127-4816-2ef7-08df5cedbe01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|921020|261028144727099003|10067099003|261021123027099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	CN0tGJjWXl7vzdQzv+zbMOlnjG+t1KY2jwziuPY6fS9Ac3ka3J2sQa6lKSNT23/7okH1x/PFsk4ylr0H2lMzxunmTH6IY/oJf6HfiBC2CptenZfiV35SC0f82w3JpXvM2hHXSxQcBYW3o8I6mi0loro4VPpGsAcMm7zmNm7YR7QCT3kTgvJ5ctE62/V7R1Y87/K2DXpYFfCdCiWMX3byIkHkkp8u7YO3FNNvl/Rol2FbCdBVyVs95ZEJEuKhmWVupGulcjSRyvkG5ib6Gtpn8gv24VHoTQCEO9RG9xMR8MPLhMcqh0It26qP+pgrzgrfuFUNxSEkc1HffdfuzucHYma4V4RMGocf2JsKHqYJkBzBDmpcHpBVAGGIii4ZLOoA+Uw/2tOf4tEXJR+vRXo5I2b+Bj9w7bI9b9OxOagkw8nVAe+14H1Plf/f1GVHIUs1fhuEHQFi6Q86pQqXAHd5+eyyMskE9kvKo4NAbNF0raZ3MwgXGQV3Wyh1jAvyz+2qetxzW+tElpPN+uzktqQdBBo6JyfSX+jmIVG1nNbU47sOc+IuJgQRlwkPh4sLBTfJ0dCf7hZoQbz8ACKq/c+dbtjHPLPcjdfxvhi+FIlBe4MWgg8XtIpFwWc9F7u5SXqBGXN7g25EjnLDPcs+CBK2PKi5AQzygFa4MpM61Kz6MkVdost7YhSn/RcB8PMQDUVNucRlZRzrWqvUTedGn9w9dA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(921020)(261028144727099003)(10067099003)(261021123027099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?emNlR2NreUJSc1NkakRBTC92eC81elBTb3p4VVZHalpVaHY2WVFvcjYzdy9W?=
 =?utf-8?B?V0haZWswRzVRVmxOTUJOOTlmQUI4L1U0UjI1Q0hrYys4bDk0M0JzdFczYmVC?=
 =?utf-8?B?SzRweUhUOWxnNmk1TGE0cFFqQjlxRFAzRjUycC8wbFF1cEZmZWVqVmxTYlJF?=
 =?utf-8?B?L09nUGVJRTlsemgvMjIrQnA5MUxjMm13TVd5VzFwdW9Od0lLZlljNXlxdkhC?=
 =?utf-8?B?U1lkTGlMTHJLd0E4R0pabUNpdFlDZS8yUW5uWEhkMkp5bnNCZHZJdzYzOU4x?=
 =?utf-8?B?a0EyNjNReG1scTZkbEUyZnlWRG5yR1FFMGlEaVVMZTByVlRoR1dMYmJkT2pr?=
 =?utf-8?B?cDIzNk5uT2NWMXBzTEJuYmlqOWZyQlE0NGlac1l4cjdSbG1lZTFJR09HNXE5?=
 =?utf-8?B?SFRBSDVXSk9Wei9aUjFUa0pUalg4c2R5T3B6dE5VaUZtY2tZSXM2NndyV0Ra?=
 =?utf-8?B?d1RRRVJjZkhCYnQ2UTRPblRXajR2OE9BWDJXM2dhSkNGanJqeDZpYUc1bVJR?=
 =?utf-8?B?ZEdOaWpIUzZJVW9wb0F5eFY4ZWtTWlNONXBiMDMya3djRmlkdkU1UExJeTEy?=
 =?utf-8?B?aVVhOEZGbzNLdmx0Q3E5d25UZFA4Q0NGQThRSzhpTUVIWmM0VmluZnJyQ3Yx?=
 =?utf-8?B?MEJOWjVGZXhwWmFTUlVZTStFK2dzZm16R05YN2lvcEFPODh6NHdIdFFPRzRU?=
 =?utf-8?B?K0dKbnpSWENXUzNMZkN1dGs4R0QyY29oMW5VWktJblJIL3k0OEY3dkN6VUxE?=
 =?utf-8?B?NStOZDM5bGhYbituTmVqVlN0Z0pCbzBoQStDYXdlck5OUUg5cW8ySUZPRkJo?=
 =?utf-8?B?N1dTeWFjYjg3bi92Um9ib1FsYVczckRjejJteVBZTmtCOXAyRS9RaUQxKyt3?=
 =?utf-8?B?RU9lNCs0Q1BJTllSbTR2NkFIRFNkZHVySVc5bncyWVhIa0VlaXhjS1FZNkpG?=
 =?utf-8?B?Y2N4RE9hRTFZSVZJOEE1ZGdoait5c3lzSU9CNmtma0ZZaDZwbXdYcGNyRDgw?=
 =?utf-8?B?Z1dHbU8wejhFbmc0MlNyV1pydWpSVjBnclFrZjAwSVlab1crRDljUGtiVUd2?=
 =?utf-8?B?QUxLaVpTaGtRNmZ0Y2FaNUplYk5qVWlTSysxQVk4SVdNSUJrREVhN1hFRjBC?=
 =?utf-8?B?Y1RkTDI3bkJXcVJYaklOWEZnK002UStubndGdGlrYThNTEZCRHlQSEtMMWdk?=
 =?utf-8?B?UlF5cVpSYVRWVTZnOVd5emJRS3ZmUXhlY0NMTVRFbnR1czVIL1ZqNkJSZlU3?=
 =?utf-8?B?SkpTYjRmNDM2NTFDYnZaa2I2ZzZLR25NSkF2RFhQeUY3aExXYlREN3hWVURW?=
 =?utf-8?B?QUhGQzhlZVFkTFJXeWlpcldONS9sRWdIWmU2TVVEV0pQYUM4RUtTN2JteFFn?=
 =?utf-8?B?NzVLT2hVMUZlaVA0MnFPTW13WXE0ZmlyL2wyUkZlVExzR1hwejA2bURnMGQv?=
 =?utf-8?B?ZmRGOGFIaEFaeE9ETDRBcHgxTDFPNHdYc0t5YWxVblRxN21xK1JqL2ZGa3V2?=
 =?utf-8?B?Yld1WjZXeit4MjBGUmZmU25RN1N5cW83dUMzVlhvSmQ0VUdSVlp6RldtZkp2?=
 =?utf-8?B?U3N0L00rNFYyV1dYNGVwUHhHY2pBbUY0Tjd5K01DbXJ3T1l5b2o4L2FTeXVO?=
 =?utf-8?B?bU9HTUY1TnBSRnJ2alZuS0d6dlNlK093MEgxMy9IRHZ5M3BmaCtsTVZua1dY?=
 =?utf-8?B?dFgxMlovMkxkbnU0Mjh2ZlF6blo1T1RNN0hlbVlqNXJGOTVHRXRPVlhKOVRm?=
 =?utf-8?B?QzlNZTAySERIVWxLZGhzeHVGbldJQTcvV0NPcVNpNzVnSzhheEZobG54KzBk?=
 =?utf-8?B?NzNQdExob0NZQUFOYkcycDFjdTlDOSt2VmFGSE1DalQwYXU3RzlzYVdTSUhS?=
 =?utf-8?B?Y0tDdzNuK2hlNjBsTGlyQXY3UFZrUnZHQitLQ1RxZFgrQXJXakxkN1hBeEM1?=
 =?utf-8?B?UnY4cWI2S1VUa1dGWlNJQTk1WDZ0UEtPQ0VFM3FRVEliSW9tSDU3cmFZL1pJ?=
 =?utf-8?B?RGhIQWdkbWxKaXpDaGJHakdRTUFuODI1bmwrUWJCb2s5K2dFeXNqTDEwK2hj?=
 =?utf-8?B?UkpCK3hIdWNiK1c1bmJHS05sci9uM2FpMGRNcGsxcnRma0hCUDdMZXZWdVhG?=
 =?utf-8?B?aktMQ0piSVV0cUtuVzdsOE1MZER3Z2dueDIvQk5vbmpUS3ZwZDRZS1pWNTNw?=
 =?utf-8?B?a3A4M0IyS29zUnF2SmJ5MGJqZExuYW9KblUzWVEzbE5rNWtzRW9IbGF6OFFn?=
 =?utf-8?B?d2xOZGcxTm93Qzd5Y2NhcWd6a0QrRE1CWWZpeTQrT3hVejhPd1Z0ajRjOUZv?=
 =?utf-8?Q?sk9arAOt9RPHiZosj4?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9a170c6-5127-4816-2ef7-08df5cedbe01
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:00:27.5686
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vFhvEiIu/LMhL63s/ALGIuT/XVaJCkGqfsGoavNSisDL7AMfSnJt8gIGZqP5CShbWUWTkiQma0JJmXmCTghUSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6303
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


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

Reviewed-by: Pankaj Gupta <pankaj.gupta@amd.com>

> ---
>   mm/gup.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/mm/gup.c b/mm/gup.c
> index c7fa85a4e71df..39eb0eb01b67e 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -2069,7 +2069,7 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
>   		 */
>   		ret = populate_vma_page_range(vma, nstart, nend, &locked);
>   		if (ret < 0) {
> -			if (ignore_errors) {
> +			if (ignore_errors && ret != -EINTR) {
>   				ret = 0;
>   				continue;	/* continue at next VMA */
>   			}
>

