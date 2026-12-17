Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D63A606A33E
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n77U4OIu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr56v7226z2xqt;
	Fri, 18 Dec 2026 09:29:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c111::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797546551;
	cv=pass; b=nZiXEEdQUjqba0lNlmMGhybdvG+S3FJPOST9s45SbAqRrsJf2j5rhAUhzFmqYa/K0BxFFkBwXIsRAdF5el/wyBrMPCBj32wDshLhXDUeHUZNK8GnLVSiitqe4qFhLB1jPvmsTeBaXkDEx6sGsYtpC1mML8BqOkgsx5fvzw49rX/PdvYAEj3rnPShD1O1hQJOfEbfHb8XLsIEL0bSN3xx1zuMPNx8sXWHHb2Cz1XlzRxT7iZlKqlXvNxrEt0n6olFObtA5pPvPpusf4bLyu8ASF8fRqQ3RFu701CLb7qXTCPTO0nYAaNRU2GoPOG7yNxpifRo5ikxDqkkzC1Vbghcvg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797546551; c=relaxed/relaxed;
	bh=XJm1e7S5o1KxqWE2oe1GxrPV0ZdL9exVHpfFHBFnYag=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=fsrHQzFKGSGRtaHmYgud4KiTHtd83gFylzjnNtlTq9SvGd/2eCj4ub7i8fYGUn3BZASgzsMeZzeThSY/wG+BpaNoi15m/jWxImPomFa5yQaHMlKT3itXBtlNhFrl9y5VYa7Z68XiIibL7jRftFUKC+6V5kEghtsZtHXaftiXwLlc7QYv3JpMzrUa1CTo4WKvjdG7U2wYzRPiyS8qD8nD/Kiqal9i+qDvjcJEJaeFs9F+2isExbBLhkqv/btjm0h7h6LTKmjoENvLi1VzpznRIci4KxC/W/4oIBGHT+dbBbH5utXBxazNB6NZ6UiuUldH1R1EQJOimY7+KFoNIenGqA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n77U4OIu; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c111::5; helo=dm1pr04cu001.outbound.protection.outlook.com; envelope-from=jhubbard@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n77U4OIu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c111::5; helo=dm1pr04cu001.outbound.protection.outlook.com; envelope-from=jhubbard@nvidia.com; receiver=lists.ozlabs.org)
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazlp170100005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c111::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr56v0Zt5z2xmk
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 09:29:10 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F3q+c9A/aOtQHhrmlm8t6gEuOvGVuK6fFUdsQwsq7visG/AQNZYlXkZBuk8q1D4H/aMIIDMY+SLy8+TvTqYkaKdQAfQ9L9AY7iyMhIFQD2Ut5/KLZNUya+EeMkI5YfSFlxBRW5fza5lLc0VIvRtXs3FAvuyBwK4Zora8W7WobEVf4LC8BV3Xqp5g4Y+WJE4u3FqwdZcJCJtrSGcLNW8ILb1TuPMKyulombuV48qej+/OAhrDPRiSFACTIokpKbY+bU9nF5A5aaNwBdn0VwspyPmW3qop2Gd4ND73uHYRZDqh6pT8xICiGgWaFKqHZlNj80CXDnIxKgVZ4r5K3gh4vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XJm1e7S5o1KxqWE2oe1GxrPV0ZdL9exVHpfFHBFnYag=;
 b=KpeVavWdGzUxJSs6MLLJxxh8a2PsK5/tPdHB+i9qci6yCUIPb6a2V95p3FjjcZ7R6+T0Nxxqob75k3osNYJ0Yv48qzsrG2aFAuOpGiRJ+CaY62meruuQF1w+D/xlIXChpqn6kSVOcW/WfGzt7Aw0CJYE7+9YYSQxab+f//JgDamhllDDe7j9AiQ/tmMXUzCrg7WgtHhitDzqnmnSoEIG6ulFbBWjkgI5kVgsWpIumoh2ukZGUy+BT1bGw7i0bcaH+4Ms5SZs0VhzfCIUTlw13dzeUxpWvjgmfKZIJhCJn/DTrZs4mRtdVXhIMF2zOpZ/w918pFXvirNPh+Yi0gthcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XJm1e7S5o1KxqWE2oe1GxrPV0ZdL9exVHpfFHBFnYag=;
 b=n77U4OIuOeGSijp0qcVCrzIMb+TriA8uj1gSfK1+Rdv/yK5OV/V7gKYxYo8Iwc41GhyX0Y2uVS6otmIND4nhWQqkaqo2orpXwEZQ4dftxGl89ZhpRyNVWDzyUVpe0r90TQuTcSffUlH0C5nOMmaFQWDtVm3qPaDpBPyEyFbrI4wNOLXMpPKIqW8ssdwRPEMW6Vr8vRRsgw632spSoDxhslGtilhuMl9hPFhvJPTppiOZqlh8tige1VArCC+V7wrGF9DhfZeFZU9CUwUMS6nnq9G7Bo7sseEKyf6YzQMIUw2gQYRDwfumxlpwj0fVf10Aol9VUqR9DA7S1pZEG5DvgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by DS7PR12MB6096.namprd12.prod.outlook.com (2603:10b6:8:9b::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.10; Thu, 17 Dec 2026 22:28:24 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 22:28:24 +0000
Message-ID: <5f9c6653-2945-448b-b4c2-1893379e3f35@nvidia.com>
Date: Thu, 17 Dec 2026 14:28:20 -0800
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
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0004.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::9) To SA1PR12MB5614.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|DS7PR12MB6096:EE_
X-MS-Office365-Filtering-Correlation-Id: a2df2513-a4f8-4f20-b251-08df5c8d0fe4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|11063799006|4143699003|56012099006|6133799003|921020|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021135927099003|261021121427099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qP7jlgDq2PD3geiunBRHCMBniTw7FEhZcKolvHxN7N75MzGGF2UtH3wC7eaQ6gfN6EvFfl8o44Id2Hwl69eIJOxdQaWbVB+nrMbR2eYN4TPh26oYcsl0gaf0FH3/9sk3ivWXquZtr8+cxd1WhHQR4m/qF2Zmdjw7FNYFOyUDE43mALAqSPn2PAbPHDVrLh+L4gFgKHMLLo4tuUOJOSCaJut2TmekGJslQlnyBpva0nhpD49y9rf34rA2sg76AnBS9CYesSobWHAfIlzkZYdj/a7qjTQ6jZ+I7omXwwMBBfWj2AZbcgpZsXemUzllC4MGZg/GmTXKbDP6MdxUiEngDNNtBy7EpgqxyWZzd4pyf2eRXjSeNaEOezyamjlyWEmlYZ9cH6V5ggTHXj6kiAFmRz8uEvDPKHfPp++s7L8uP+Kpuo8xaMoK0sXhyLbH2L+KMy+ktnYvREyHevNx8NqqLKOJSOeP/GpaV2Idf4Cg90yJZfMw4liJtjRLUboLFie/HsLbHSEqGlCxfgfOsI1twU4iSDicf6y15rvaaC65S9slyytsVVxyhb5+agqDUADcRWB1/x9dxr2IydQpdsNckAFCDNSvjYdUY65Fk7AZ3SjSFAGsN1CALIdIAtS0hLzj5pUqkIUHMbsH6YTuz2uqtf76V8ierwxug5JDtF0xSeLJ0OtYkigK8/Zq+rGMMBhI3MdfMFgtd8HCHsY6MQ/dRQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB5614.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(11063799006)(4143699003)(56012099006)(6133799003)(921020)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021135927099003)(261021121427099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MS9uVkdMQkkralB0RHNQUDdaTjdPbkRQNmRJNGF4b1ZpSkt2R1lXM1NoVXpN?=
 =?utf-8?B?dnBIRHdOcnJEdXNlajIrVWREeDhFMGN4L3Z4Vk40UURMcHVVanZEZ3Fua3M3?=
 =?utf-8?B?TjcxWDhaZTFxRnovaEVQU2dCTUxqaktxNCtSWGxNeFhsWFRGaUE3WEtuN2xz?=
 =?utf-8?B?aGFPa1doL1ZHMEVZMDBVVDhhMWlYQkxQWGdicFZJcUZDT0ZYVVdMZlZhd3VV?=
 =?utf-8?B?UmxRdnc0ZG1QMGdHWlZsWk1pWStidldaZE1jRUY0S29KM29JeVJMUm9SUnRB?=
 =?utf-8?B?aXEwUEpnQ0h3YzVKbVNnMlA2UEUzME9TK1dnUEJXMDVqNzI1TW5FZ2N2VWN4?=
 =?utf-8?B?NG9TcnJ2UjMzRm5lUk8wdlhHaTNlckJwWjhlM2NwQkMzMCsrc281RlhJRXp3?=
 =?utf-8?B?Vk5WMHJSNW9jOG1tMERrcDVGbkh3OVZUVjgvNnBXZHpDK1Q2V01jbGdJb2xt?=
 =?utf-8?B?UnBMWGdKODFaWmh0MTYvdFFHOVBzVEovWkVRTGpQbkl4OUVQdHRSK3JEM0NN?=
 =?utf-8?B?akx2L29XSkZQYjVpTHRFOExlQVNWejNnTk1LNDJHazcvTE52VVVGSFpLMWdE?=
 =?utf-8?B?am9GM1pDMXVUZjl1TGlHVlZvL29iV2VtSFphRG8rVnNURU5ma29XN01iNHIw?=
 =?utf-8?B?eFZEc3NoZGcxamVoZFd0d2dmT0htVFdZa3NMdkJzbm0zaFJMN2l2TERMNTN5?=
 =?utf-8?B?dXM4WWVnSmZxRFNNT1pIQUw1M3cySzFvamNTZFpaM3ZCMEttM1I0enVGOElx?=
 =?utf-8?B?ZkRlTEY2Mk02eVE4T3ZjN3Y4M2o2dkN2dTFkUnAvd1F4dGhPd2QzeEk3SC9Y?=
 =?utf-8?B?YVZvVVFmbldsQVQ0T2dNaFpwRmI1ZnFudFltMk5ON1FxOGY5b05vbVBFNDNH?=
 =?utf-8?B?dGJVK0ZzQUZjOFh3RGo2WkJ1WGpiWkpDb3JSWDhMQVFkdG8yREozNDNHLzVK?=
 =?utf-8?B?WWNDVStGN2YrckprdjVOclFBY2FxSVNPaDBlT1NEbXdUOThLdDFvNjhZeTAz?=
 =?utf-8?B?WUFscGY2c0NqUXIxeDk0Nitzb0l5WjZRQ0hlMEdnWElSbmNoVFNmL1poOUw3?=
 =?utf-8?B?Z0R2c0JKQjJYVUZwanBhM0xpREYwMWhZZDl1VVBzemNTaVVNTXNNVkJmODNB?=
 =?utf-8?B?M0N2L2dhMjdqdGpyVEhNNERaZWo1MGxVYXRseGd2a3lMZ1Y5dzF5VEtxbDE5?=
 =?utf-8?B?UFh0QXBCVFhaVWNDeVpVOE15NDVLVE90RlRVYklSOGdqZExkMmVSSVZqcUFO?=
 =?utf-8?B?dG54SDl3NitycDFQY0Q1akorTmtmL05NZ0xzTmdWVnhEbURYcmhBVzhUeHpa?=
 =?utf-8?B?V08yaGdQRGJjcXgwRjl1TDVyOFhvUXo2dUNHZENVK1FsQ1Nwa0hFYkJkYkhR?=
 =?utf-8?B?c0NmNm5yczM2dFdjY25yMVpnaFVTbERUNm5iZ3lsaXFrYUNoTDNmcWE2bjds?=
 =?utf-8?B?N24zRUtWZ3F1V29vQUdnQ2NzUVBmdE8rQm1LaG5NV1IyeWVGanRrT2RHNWJR?=
 =?utf-8?B?bzF1alYwVHliTTRXSXk2TlIyVXZlRmdNZmx6WUFQR2hlN0J0WVY2VWw1YUNk?=
 =?utf-8?B?OEM5dlU5R3RnK0o2M2VEMTJPdFBRaDNwVktRTVVOQmRrd0hLVVNQVGNuMDFa?=
 =?utf-8?B?VERFaXp4NTg0VWM1UFl5ZktFVEdIVjh1eTBobDlYVXRBVXdkZTBjSFp0ZEg0?=
 =?utf-8?B?UzdLS1dqZE4wd1BTVHZFOHFkR0gzcGltUVBhbytiWHZ5K0EwcWY1NmRUVzRL?=
 =?utf-8?B?bERGa3FaZk1GR2JMRVN2ZnNuWUJmZFIwUDZtVTljWVhtbXUyNkhVOFIySUZw?=
 =?utf-8?B?ektpczE1WHN2eVVzamcrUk53MGZXY1JpQndFODR3eWFjQzdNWThHK0grNlFJ?=
 =?utf-8?B?QjZUMExFU0ovTzdMN0NKc1V6UGtHRzFVOXhKVnFtbkkzanRoOGk1VnEyNVZU?=
 =?utf-8?B?OVZNbFpCemtETjhHZFdzV3lpMmpQTlhHOFY2c3NhV25IUkErUmlvMEVVVWZT?=
 =?utf-8?B?c2V3TU5adHBkcElITnJVUTh2ZDUvYTZ0dkExYlZJc09SM1Q0L2swSlpJMXNE?=
 =?utf-8?B?a2NqRTdRdUk4akU3a2ZjNmpjR1VEMzBHRCt4bW9ZamxHMTY1cjJ4RnJvRFdL?=
 =?utf-8?B?U0EwTU5SdWNNd2hMYWpqbUNDT1I5bTE1Vm9JR1EzejNwdzQ5QW9iYlBRQVpR?=
 =?utf-8?B?THRDMzlVUVplUm1uMHZyUVRVazVhT1lXWTZUanVuSTFxMHRvYXJtZlJOekts?=
 =?utf-8?B?LzhJMnJHMks3V08zV1RYL2Z1RitKYXBBUkhnQWljclBQL2NmYXc1bGhuT3Ju?=
 =?utf-8?B?UkR2RnFQT1NyTmM2RkpTMlZpa090MEN6d3d0WjdTUStDNkJpRTZnUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2df2513-a4f8-4f20-b251-08df5c8d0fe4
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:28:23.9094
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BppHNHOw81E/O6SNEBYX0Ci+Uh+IqnvJgmKM8vuJeTWU+eSsa7TZ2RJnWsyylDv+gYuWZQQ3ZOzoQPKpgkGEkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6096
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 12:03 PM, David Hildenbrand (Arm) wrote:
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
> ---
>  mm/gup.c | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index 86a9447d3ca91..b3a914ff041f0 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -2922,13 +2922,16 @@ static bool gup_fast_folio_allowed(struct folio *folio, unsigned int flags)
>  	 * determine whether the folio is file-backed, so a long-term writable
>  	 * pin must fall back to the slow path.
>  	 *
> -	 * Otherwise, a NULL mapping proves this is not a secretmem folio
> -	 * (secretmem folios always have a valid mapping to the secretmem
> -	 * inode's address_space), so in that case, we can continue with the
> -	 * fast path.
> +	 * Otherwise, a folio that is still mapped cannot be a secretmem folio,
> +	 * as truncation unmaps folios before clearing their mapping.
>  	 */
> -	if (!mapping)
> -		return !reject_file_backed;
> +	if (!mapping) {
> +		if (reject_file_backed)
> +			return false;
> +		/* Pairs with the fully-ordered atomic in __folio_remove_rmap(). */
> +		smp_rmb();

Nicely done, handling a control dependency in the wild. I had to study
this a bit. :)

> +		return folio_mapped(folio);
> +	}
>  

Reviewed-by: John Hubbard <jhubbard@nvidia.com>

thanks,
-- 
John Hubbard

>  	/* Anonymous folios pose no problem. */
>  	mapping_flags = (unsigned long)mapping & FOLIO_MAPPING_FLAGS;
> 



