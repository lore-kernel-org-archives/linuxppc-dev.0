Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3772B606A332
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 06:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fcy7hXsZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqgpm5xL7z30WT;
	Thu, 17 Dec 2026 17:28:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c10d::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797488928;
	cv=pass; b=BE5/8act6pCAEhlj1VsL+ehPuw1oykVLiHvcOh39PjFJz9GiCycmWUp9m6F4dYxR8pXWAKHvAyA+ZMF2U7LKeo+Mo6uyOsRcYq/K9HckpZf/EiqHyJ4utIcLJ5f9Um7I6+o580Yb/hrsqmZgLfa6XK6D2/AfHR7gFRsTtdypUNqd4paAoJq2rH+wZO3hH1LJkjHe10nbTUgWLv9ydw3TEiodPSPZHnEwBFkp8x6dqo0bnNpmktvaLJ2k8/4zz+hPCZvKzZtWSwxrbmRjukMZ3Lz0MMg7BJLxo9STsfEM6LB0Hx6LzQzMr8jEp2nzerkVoaDqxCne3psTN+Bm49xiXw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797488928; c=relaxed/relaxed;
	bh=0PCLTx3y7BX8oTGWPgB3kaMAu1kb6+bLUWftDBMWbJY=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=R9PqvGNbC3iwdgICpXyDGG/ucfDDa0zfRlAshx9Pg2F0mEJNkf6aKOafPKg3KFBqfqz+l/eCpcJ6bDe8I1mtntKKXB6I+yTGJ/tWfgOJcsUZeu00CkNvxIa4cwpmtH3tDc5RnLQQ5VYrUFgUj9+exh1T00fXiRkLXowmR7ZASieqYcnxyR8Db9YyOx+09JGtycZhW59wDpAvLEJnfzTdLzITph7aWKKUSixQZ6RnuuA2auvb2fClwGfUTZGj74ENR+RbiaRS56JVt0bkD6NwKjrcqSXSSHPoCTSfLOK98O5LwoEnicUfiMb3tg1wQTnbD9PCQ77vVulwjB/o1kTIHA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fcy7hXsZ; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c10d::3; helo=sn4pr0501cu005.outbound.protection.outlook.com; envelope-from=balbirs@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fcy7hXsZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c10d::3; helo=sn4pr0501cu005.outbound.protection.outlook.com; envelope-from=balbirs@nvidia.com; receiver=lists.ozlabs.org)
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c10d::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqgpl0gyhz30W5
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 17:28:46 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w8Flr/8YW3spkpodS29tec4C5OkGFgXvuZsPk+TVII38zoqcvLi269jVcjYYCnSRSQn/VcaSG/qz55hPlrbNC9SvWMbE3cE14u7ZBCvJQVn8yauQctULSiDOdPsk8nPbhbgmSXbU43M0yvmj1GFHMDG6ex2eJeyPIptsytZtGUsp2hR0vfMGZZ3pN1ixZCFfBtnijb1zELLvHTzIuS3V7PaDxDJRt8Ti2nl8SAfMfSLVyGo5xzTy77DMkiOmXd8PFlY3WNwSw9geu/oGFrkjKActOT8/gou3J+OXGb/Dn96C6c2poJ9Q3gL8Q3CuK5zFWBjSoVsU7xYGT6/mZMAe2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0PCLTx3y7BX8oTGWPgB3kaMAu1kb6+bLUWftDBMWbJY=;
 b=lwVxOlizXr8MYUXh/SdN21zKGr6a0LzZezIspGIcgdWlv+FSYUCpq1weZckrTFZ8LZ7Ks66CGTAcQHcMSV+RCVYYlwTpnrdrPJwl1lv//2D61rFYPQm8VvAGl1kP4ZPo64kkiJFrIC9zO01rpkfuus8D/pzJLYMpd0GeyuUsm0gPqCqZGJrtlFY4OCgyoGTuff4/DKplg1JHkB9xHgJUrWnpb87FnHRrx2STJMc5f32PnC9QfKOl6leUqtrvcoz3cfr4+jVE9o8kmLEAU47OuVABW/RjMQlowgOHDAMIubjGJm/kzcd3MYPcEhhigjVOzSyeD1cKkuC5fxSAU6kVeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0PCLTx3y7BX8oTGWPgB3kaMAu1kb6+bLUWftDBMWbJY=;
 b=fcy7hXsZesrd/C52O4LSpkf0uhm9UxmcrAJuWUWWaWgjCze77W7BcCZVD2kH49544nhotL7AA0e5Z6rl9fZ57NLZgnnwKwjDU0hMaK66Y3HUNNpi3Vi2vDyrH02QmR6InbNV2N+5iyHewOS+znZ09cQ9GmGt7V91VGyUU7QteRTeyOs2CotNnYIWUNEVxk05aBTG103yuj3arbcuGJYmv4SK8blZAcS/wRiwh1oPxC9yHaBKMdrMpZYrihgIn2Y9wb++Aq40gilTTvH73sHPE+9/TTMSL3NqGLv/Yry1anY7u24CxUlg/qcYuqDT1oVV+YbfpTVJ+qa/q5fVj5oACQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by DS5PPF1ADAD2878.namprd12.prod.outlook.com (2603:10b6:f:fc00::646) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 06:28:16 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%3]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 06:28:15 +0000
Message-ID: <d9a1e2b1-581f-438d-9324-0e57756aa6b6@nvidia.com>
Date: Thu, 17 Dec 2026 17:27:56 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/28] mm/migrate_device: don't block on folio locks when
 splitting
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Yang Yang
 <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MEWPR01CA0008.ausprd01.prod.outlook.com
 (2603:10c6:220:1e3::7) To CH3PR12MB9730.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|DS5PPF1ADAD2878:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b0be811-bc74-4830-d1bb-08df5c06eed0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|261009223027099003|6133799003|921020|22082099003|18002099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261026140227099003|261021121427099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	oxF0RV7UvGiXn42CGdsAiXL494MY7oY50waERQ5SJyJiqlRBJaEtJ1yHSSgXPe7zu+OPm7aywk8EwAsDuZYiGX5jivqx/v0WACpSR20Iu0RVj+SPfwOXZZpbKRaRtLe7B23rLdoBpFMgw+oHNJL+YdRoHV4kTfXIU3ASq3FCUgQPwXfjssFBmSHSEnFwXk57jVxte6bQJTgbwLiz/nOooUvHlNHMoT32LqvIVknT7eFyEXcnmL9M2oNrKHiVkQj7DuvFqzwD0RWrNJsuk0dbiTf38REy8ryplmLBficgNEmtkvCM0Bb7iDf1CBLf++3qwevzmENjEh1RHryXoTmIyw8g35fkdVLR/L2Z4K7ZIcaONK+Eehdp7yN/xkYHYtutFPVb5EknX+VWYKs3rTO4P19BYo64QOuYHtVzc1+sVlGHuoiGlhkYMaeNGlwIvIe50YDOQx29alRw3mWCQXmHT01kdtkAzyW5zzxPMTnWFglyrx+ZoafevjvgO3r5elapRK9OU9+NOsslMrirP759qnWq7Z7Lv5/zjC2gJYe/+BX+fcASa5uoyygmp6Z7QucIUqOU6GDa4Qopw/cdVQ1QMUua6OC4LM0tlbRtL6AZ/jsuCNjv1R+0dABxLoJObUATXNMXqCL5eHEUGvz3mPRfS0qQE2NHDjf/ALUC06L8Ugw9EV+EYlRCNRYhUmb8LVwhwPEd01gfAqcnCQ2EWrGbIg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(921020)(22082099003)(18002099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021121427099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?czl3bkVOeXBhNlBQNG1tMGhIaHYyMWMwSkxvbjZWeW1MbHB4TmxDaTJudDBn?=
 =?utf-8?B?ditCOFFNc0FVT0NmOStXL2lLR3pyV2ltUzFyemJzWnBkT3pwU3VialZyUitP?=
 =?utf-8?B?VnJtM0s5R1J0d3ByY1hRdUswV2FSSmVLWTRrQURZZThwbUV5K0VLZE9BRnVs?=
 =?utf-8?B?OWRMdkFuVm9pdFhDanRMdHlOdytrb1pyNFd2SkdEZkZCT0M4Sys2QjZBT3lr?=
 =?utf-8?B?Q050cHpYMllmUytuMjRJR09FQ0loQS81OWdrU1JPV0hJdjlHWjFadGYvS0Ey?=
 =?utf-8?B?YjBzMEUzNDIwV3RiYlBqS3BVWldVM2syZURjcXU0cjJtUGhvakFDa1BvaVRt?=
 =?utf-8?B?b1hGa3pGSTZ4bGZrL2J4RFZUcDVBazh6ZWZmTWVaYlVGTUpseEdwdytZZ0xq?=
 =?utf-8?B?UEdFbmxIZFA4WlozNlduSTFZRDRDOFJScjIzUS9MdW9GQ29DVytHdlY1Y2wy?=
 =?utf-8?B?NkhHZzNadnFtQzFzS1RIMGl5bElFR25zWWZaZVVSVWF4Sk9mYjAyRTJybG44?=
 =?utf-8?B?MmlLa29WRktaZSsyWHlqSG92eGxONW9DSGdOcEZkTDYvdHNDR3Y2eWErdllq?=
 =?utf-8?B?SWdOZU14cUNnVDdEcXRVM2ZoWTVDdEI3Qmd6c2pVbDB1R1Q4YTN4ZW52SUlD?=
 =?utf-8?B?elBEVk1zTVg5N2hTbDlZKzJTS0k4UnRPc2RvbkpZdUZUZkVyMGtPY09rbnc1?=
 =?utf-8?B?UXg1RzVJalFGSXg0R0J1TFFCUU9GV2d6SHNqeXBqa0syUHFFYURpbGFNbEFG?=
 =?utf-8?B?bUhpR2I1bEhqcTcrSW95V0ZoVG04V2l1QjNleW1nQXNhVHZGdGVhTDlNODRi?=
 =?utf-8?B?R3JNVDl5eUx5M2JyNzE2ZjJRMjNsSnFmTVcrU25DdVN0VjIxbG1SR1ZGbnVj?=
 =?utf-8?B?dWFMVmIzZnhvUW5xZU9Bemdxc1RzK3hhTkZOYVByQ2o2UUNLSURtbUJxZktU?=
 =?utf-8?B?QWVqOVN0Sm5CRU9vQXY3WjRVYjZLaFVMaVAzWnRQTG5EVHZlOXNMY250SnB2?=
 =?utf-8?B?MFowYklCVmJ1eXF5VlVXcHVOSkxlTFZzSjZ4SlZDbzFRekhjUHphaU9BL1M3?=
 =?utf-8?B?LzRaZTJtN1hyUHFtTVR5YXFvU2ZyVlNsbDBHOXB3Sko3UlZhQ0drRW02N3gw?=
 =?utf-8?B?TDUyYklGTnpzV21NejZiOTBUN1RTcWl6M25MOWthbHhrQ0M3ZVcyUiswSGhs?=
 =?utf-8?B?Q0hTNG9iMWovR1VsKzVBWW9makVVYUZuQVhDTmlYaDZQOFBjUjFselpTZGVl?=
 =?utf-8?B?MGhjS0tob3RvTklaWTBjOHFXMzVuV0NSOUtDZ21SM0RxUGlLK2FEK1F4bXp5?=
 =?utf-8?B?d3FtaXc1a1F3dFpkZzRGQXd4d3JGL1M3alh5RDhvakNjUXdtbFRTc3kzMnI4?=
 =?utf-8?B?eEhzNkIvT3p5d3U4ZmQ4STNjTGtHZU1SRVMydWpscEFySUxFUjNvOG1lMWph?=
 =?utf-8?B?NEFGMTBDemtqRnZUUldEc1VSaW56ODgxU3k2VVlwaitrVGJYbElpY3ZhNjRC?=
 =?utf-8?B?WUhHMFNmOW1uMTN4amRNdmNKbWJmamlWcFVmN2RyY2wxN1BHVWxwWXB1aW05?=
 =?utf-8?B?aDFoa3JTVUNDbmtadytTQmxaWi93SjZ2N0xOam8vTHg2RVBNeU8yem42Mlo2?=
 =?utf-8?B?QkhGV3hjbFZINVVleFNwY0c1Wk9iZUIraTNTMHoyNVJLdk9rV0VGc2JBcWM2?=
 =?utf-8?B?dEhyL0RGVmNYVzNxMFRYR2tPQitRcTluMTFYRzZpczIyVWN6OTkrbGhaZmxJ?=
 =?utf-8?B?UlNSbWYyWkR1R2dGYVJKbXAvcTRMREEyUlh4NDZBNXhJcTMwem1nbm1vNURF?=
 =?utf-8?B?OG84R29QM3AyWWxSK0pFaEd3ak1UQUxBZGJDVDVoVThrdXNvUVlMdzFETFQ2?=
 =?utf-8?B?eVV5U01iZjhiVEdGWDNwbU1VYlRWQkMvVC9zMlVvNkZyUHQ0aVQwN0hWM1J0?=
 =?utf-8?B?MzBDYkY4SzlSdnVGVmlyVTZsZndYTnVqM1NnbVpENGlPcDhFNVhCWktndHpu?=
 =?utf-8?B?S3c3MlQxdGdLS1lHSzdzckhJZUhsSE9UU0Y5MG5EdElqM3dBZ28veE1QUTBZ?=
 =?utf-8?B?dU0xSVdLTnIyaU9zWTkzR1d3M3JXaGF4VUtadGptRkZLcHVCUG9Wc1hPN0JV?=
 =?utf-8?B?UHZ0NVVBcnZtbUl3WElSbGRtTTRzeTZHNFZ5TzA0bFN4YjgzQUdUWWdyV05Z?=
 =?utf-8?B?Q044L09QbXJJZ2ZLUVZHUEkxODlOVWFvQnB3R0F4eU1aMkRSZ09OeUNoUXVs?=
 =?utf-8?B?WXJUN2FKdDRUNWVDeWpleWhyYm1SYnRaMUlQRDNiQkI3MUpXUFVhVWFVU21h?=
 =?utf-8?B?RDdHbVYrV2pBTE94R3B2eUhpYlFJSDlYbTRFNzB6VUZMYkgwZzV3Zz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b0be811-bc74-4830-d1bb-08df5c06eed0
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:28:15.7696
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1c8AsKUy2uEzJODRPTVQKWOCPSHLjtRvti2ghwP+Dbn15RHaKw5jUlkNtXLjOA2frYgYRhtCXwW6N8/vMLsBuw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF1ADAD2878
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 7:03 AM, David Hildenbrand (Arm) wrote:
> In migrate_vma_collect_pmd(), the fault handler still has the fault folio
> locked, while the function collects and locks more folios.
> 
> To avoid deadlocks, it only trylocks folios it collects, similar to
> other migration code that works in batches.
> 
> However, migrate_vma_split_folio() uses folio_lock() on any large
> folio other than the fault folio. Therefore, a device-private page-fault
> can deadlock with a migration that already collected a THP as a whole and
> now wants to split the fault folio:
> 
>   CPU0                              CPU1
>   do_swap_page()
>     folio_trylock(folio_B)
>                                     migrate_vma_collect_huge_pmd()
>                                       folio_trylock(folio_A)
>                                     migrate_vma_split_folio()
>                                       folio_lock(folio_B)
>     migrate_vma_split_folio()
>       folio_lock(folio_A)
> 
> No in-tree driver can trigger this as is. But two page faults can deadlock
> the same way if a third thread zaps folio_A using MADV_DONTNEED at the
> right time.
> 
> Consequently, both tasks hang while holding the mmap lock in read mode.
> 
> Reproduced with a modified test_hmm that migrates larger ranges at once
> and sleeps in the fault handler: after fork(), the child faults on a THP
> while the parent migrates that THP and the one before it back to system
> memory.
> 
> Let's fix it by only trylocking the folio, and failing the split if
> trylocking fails. The callers then skip the remaining range, which is
> fine as migration is only best effort.
> 
> This has low-medium urgency as we can trigger a deadlock, but the race is
> hard to trigger.
> 
> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/migrate_device.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index 3e5bd8a2ee136..d59413d92b089 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -96,7 +96,10 @@ static int migrate_vma_split_folio(struct folio *folio,
>  	if (folio == fault_folio)
>  		return split_huge_page(fault_page);
>  
> -	folio_lock(folio);
> +	if (!folio_trylock(folio)) {
> +		folio_put(folio);
> +		return -EAGAIN;
> +	}
>  	ret = split_folio(folio);
>  	folio_unlock(folio);
>  	folio_put(folio);
> 

Acked-by: Balbir Singh <balbirs@nvidia.com>

