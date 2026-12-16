Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF1F606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 12:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=I+kJoZu4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqCmn3gLZz3cdf;
	Wed, 16 Dec 2026 23:25:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c111::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797423929;
	cv=pass; b=jB7r2vMIJ6aaknWT099s7LKCj/DMbDVWRAh5ojlGrxqpLXlH2ZOr7yWf8UtNJAHKpshfLRT5+VBcTEp45wuiOkqbBH15JPrDL5IZa37BN/nFLQXavcpnIygjbIC3XtAmP/yRHnRH/MAJ6GZQx5TIlcm4kKFYLD+bxfTRZsV08W0zsPxG+hYaGdVunNy0bJMGiUnVxh2XqvJTuGfmTjFAR2mg3M7klpoFheytfWtBtwJQmxqTY0SaI3uQ3t6YWDMhaXZATd7KGAfqzNYWao08eeFxvqKB4DG8hNHPk6/jqGgqm8Ji8CRotAUEwr4lntqW+90a2DWR5zQGUOTCu4++8w==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797423929; c=relaxed/relaxed;
	bh=ei5nQF55i4FkUSEc/vz82sadsmG9p2XsbcAKT5DPclc=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=WyXTwakEE5yQl23Ppsh78DZxNfZGZMb0WnAl4oqHCDGTH4lhottVM6GwXsRGuqy5vEC/w9lJhedrGbL7r58uA51LMomcseSV642NEsgtxuGkOlTi+250hYovTeAgCOLK8m21a5At+kp03nkMH1SlFrPK6zJfsutV6GuHOex8Yr+4In9CHo2WZ53NuYntLTNDX+Z6+v15wOGQJyOungtSIIiqyxG10wTohxvh5AALHPm8E8fJJjEi9Uo+ezDETSsZYm1lJIav/ELA3uOGNFIn3Xw5L8GTZiZLHBw4lIfLq3zyaQCWVolH0cIxLjFhHM7Q6dq+KWQPRryGOGQOTptUrA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=I+kJoZu4; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c111::5; helo=dm1pr04cu001.outbound.protection.outlook.com; envelope-from=christian.koenig@amd.com; receiver=lists.ozlabs.org) smtp.mailfrom=amd.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=I+kJoZu4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amd.com (client-ip=2a01:111:f403:c111::5; helo=dm1pr04cu001.outbound.protection.outlook.com; envelope-from=christian.koenig@amd.com; receiver=lists.ozlabs.org)
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazlp170100005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c111::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqCmm2qfsz3cdZ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 23:25:28 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YUZd7BjhiDDewVfCKX32Shf1gEFPg5kPnCBe/Hzz3wNtNIuFShHpLGvV2Y6lRSY5MgL7Ve3RjxC/folxx96EtJzSz9XrxzU0jImypsDW3PozSR/bNBV94gAzpcvOfUIUbj2dOPEzYLsdJfDSCil58ybLAc6kUjD0tHI28WpJ27x2nWXUOFf0TnOrmyZp0K0s+h6K7z9BDoM0fo7RPqnYs0EdeoGzj2kT9nWqH8A1saavnvQgmBgJAgy/LszZzM9/Yhcdft1rNUbOcISquNIOMnpsQPzPoamJltRDLFBUEdi7XgRy7seP/6mOCHmt2qghZoHEPIHoDQDQM23qo2rLxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ei5nQF55i4FkUSEc/vz82sadsmG9p2XsbcAKT5DPclc=;
 b=RDvgxwnuPzJLChZ40gzMVNo6GcDEJ7/e804Ikz3oqOzOIklhw6xtRjGprmtkKtZIVkQbfQlfgjSMw4RbPzf/zmKekJ4IrcW+bI36/4MCz6L/RFX43Bx4stjulftmu1c+UQ8xypQT//jkCGqz1g4DB8hS4gMjxA7+/Ld4VOkKAKzUC8BxTqE41HuqQGUn5BizCsu1hjoH6DrRGUPw0u+xapr1dtkgJUcxZSxW3+LklrqGtIlwfx6G1HzagWxage4YAfkEinxSvbD/rg3mu62LGA2+HdbwiAefQwQfJfqfJZx5/4T0X+Xzx2mcePf/+2ifujofNhuVq3kHsK5vYjO+dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ei5nQF55i4FkUSEc/vz82sadsmG9p2XsbcAKT5DPclc=;
 b=I+kJoZu4wZ8yOz4kKFjy3nTSyrMl/zB+/WpwotbE++XXCdZtllodHjWz1/xU0kbbPLc0y8+2Zx88oCRvq/COuObn+IJDlZnES7f9fFhVv7pk0HV+oVcudwABueec6t55lfg456r/uSoZzumyt88kQefFWKjnIvMGeGg18iVO8TY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB999311.namprd12.prod.outlook.com (2603:10b6:8:42c::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 12:25:08 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 12:25:08 +0000
Message-ID: <3cd7bef0-4ad2-4283-b4fa-a5277e476511@amd.com>
Date: Wed, 16 Dec 2026 13:25:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV
 before SMU 13
To: =?UTF-8?B?VHJ1bmcgTMOq?= <8@tle.id.au>, amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
 dri-devel@lists.freedesktop.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261215233933.51378-1-8@tle.id.au>
 <20261216092600.76067-1-8@tle.id.au>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261216092600.76067-1-8@tle.id.au>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: IA4P220CA0005.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:558::9) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB999311:EE_
X-MS-Office365-Filtering-Correlation-Id: ee6abd5a-e2e4-418d-41cb-08df5b6f9f06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|5023799004|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	In5Wj33lYkOfCubOa6I3uyDOVrOOHTIdSpMAn0yNpYPDnLw6j27oiQesL6MmsHFM/8/osHnjR1fBkPQ7sF2HS5vkfgLfK1Gxh7MPnBMA6XU5tTqEs4dXv8JHTdEUNy3grGNYBOoOeaTfiFV2Vaeydz9OOtjXFNehzz5wS6q7CTMbO8dc2CRADu8EtDRP7p9pgBBqORs9WnyM1heo266C9vtNAWlAQzkhunX5sAf+nhuQes0hl0eZT9aQGGfgT01Nn5LtafB6SmVdfQR5Wj6eALvTZFO8RGHJnk58grJBpcQQnv+eU++aZXebiQJpvOKAeq1wLMTqBHbanMlA8a0iIVSNO6IZB+P+aZnSQk1gXqAMVQ/1p/wCwzRUfw8e9NuHJOvmkK7AjLZ99yG+Qr5Ii3Wb0OHUbvHYrRDnNQJBIXSWMwHsb5FKUhUONDVVPmkrQO2barkMKKpQVuq1sIxIKXckOqYVIo3BW5AWU6fjFI9lmL+JmHPzE7VYv42mwvuommGfGvumqAca3oJvM7JrBSFEd0HPWvqQp11XlCm7mxXMintEb+4mFV1r+higTeTdvzAZERC6fBkmiwU8IS93cjXg1dHTVNHNWhKBPyDmbrPSNYqzl17PoLs1FGmWh4PdWESABobb+k9W5e7HwqZ0lJx2vm8+C2+DGQN9pUWaGI4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5685.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TmNOeVZGbU15bmtNdjNNYWM1dERXKzVLdVJLdHJYQUlnUHcxR0VVWWlPbkoz?=
 =?utf-8?B?YXVEWnBhN25XTFNsNGQ0Q2NLK085ZFZ1Y2ZlUFR6c2IwRGJIUWZxdFFrbXQx?=
 =?utf-8?B?ZWZvb29HQnpyMHQvL28zcmN6RGZXbkJjNkJIM0YxMThYeW13dlRjZ21Xck5s?=
 =?utf-8?B?N0RpbGJsbEdSdlFZWXJGUTlNcDJVNnFKZTJFaDRHcTU1ZXdZbGhMTW5HMDhQ?=
 =?utf-8?B?ek5UMG1FcXFEUzZ1a3RYWHErZ3A3M2dkNGpmQ2RiaWhRZkt4TnFNaFc3NUE1?=
 =?utf-8?B?ZXFYc0hjWDk4VGUvRFZiTXRPWkFnRmw5a3BSc1kzZ3JEdFNIT1JTc3FieXdv?=
 =?utf-8?B?WlBPZEpoREJnZm1yN05NNThibHdtenNGOVZpR3BmeVo2ZXh4a290V2xPV0M2?=
 =?utf-8?B?TmM2L3oyeFpickFaUHpoYktvdUk5aSszVlpjT2kzTjFFVzJidmxZanZwUm56?=
 =?utf-8?B?c1NyMkowOXJZTk9VbFRKcktHaE1vK21YdnZnbS9LVmJxMUk0eEFSOWlHY3NI?=
 =?utf-8?B?NkhWQTVoRWhHSElVeitmL25DcDRFdVRNdlJVVDAxTjhoVlI4YXdUOEU1c0lJ?=
 =?utf-8?B?c2RvbEpuTjVUa3ZzQjNCWDFoSytIUk9oQUNibkhtQXp2TCtuRS9wY2dLaUFK?=
 =?utf-8?B?WFlTd1BRbW1ScFZjZjlNSEtSdTcrUk8wc05nSjJCUjh4Q2hETms5WTFwbE1n?=
 =?utf-8?B?MTBIRGZ0bEJuMk9oeTh4MkFnRmtmNUF0UEI4RXU1dWtRNHJieW1mN0hVY0tj?=
 =?utf-8?B?ZjlBWHlMVmpibCtKM2lCeDd5S3FYczVuQXAwbE16YVlNNXVNSXBJZVVQc1pZ?=
 =?utf-8?B?ZE9CY2dYN3NaVlljWlpPb00zMHdLSW1GMFVJdEhEK2gxZVJlYXRRWkxHZXJi?=
 =?utf-8?B?UWJnSTh1UmFOUnpmaXFiNG90OE9pMzlsSXFJYnZsbnFsUFFsRWQvZFg2eG00?=
 =?utf-8?B?VzhvL1NJSTVkU0FLM3R4S2ZUT0hLeU9kb20xdW1wd3JMSUxaSGhTbFVqVGdJ?=
 =?utf-8?B?L3pZSUtvU0xEWDlqWktEYjZtdGdjK0VOZktkRlZtTXBFZ0Qxd2kyMUVYZnND?=
 =?utf-8?B?WXBOR3k2aTdBc1RGRk5oUnZtWUgxNXA4ZEN6UUtSKzAyV2tvU2Z5N0Q5RUls?=
 =?utf-8?B?dUllS1A0UEswY0lLdmhBZHhncDhkejhCQVJnZXMzNWtWU2FsQVhXajd6VGM4?=
 =?utf-8?B?N0RtbGZ4b25uWlQ5Vy85bzgyUE44ekVhT1N0WTRsKzRJQlhYQ2YxTkdHeCt1?=
 =?utf-8?B?WEV0cHlrQXM4eEk5WEpJbDM4RE40d2ZqNkd0enlkV1VFQnY5bUJZN2RJdUg3?=
 =?utf-8?B?aXFJWDJkK0REaHR4SGQzRlRybWhMSjZZMkk0MEpuRHRoYk5zbk9xZjVLUUFJ?=
 =?utf-8?B?aHptNUpScjFsUWZHRi9vTjZiV1drdTJlLzQ1ZVhpdkJXNXErY3lpYjhGbzZL?=
 =?utf-8?B?emYzSW9EZFJpdVd3SGpYV01aN2RqYjlqZnFKdVc5M3k3eXVUWjQyaENyaEp1?=
 =?utf-8?B?MUNJNENHNnVuOWZOYWtPMFZvS3lOZGRNSGVVeG1NYUk1WUxJTk5JWDdSVy9m?=
 =?utf-8?B?OTJWOTdoQU4wVHFURzU2UUs5ejV3aEIvVGRFcVhMNUxXZjBjREVwYmhjOVd4?=
 =?utf-8?B?Wmd0ZUZHNFIrMmVWVk5nY3pWR2x2UTFIRm8zelBVZ3dSbEViTGxlWnB3Y0t2?=
 =?utf-8?B?b3VjazNKL0Nnb1g2MExLNW5LRit6R2dtbWJ6R3dhbVJFWW4ydXF3WTN5VTlx?=
 =?utf-8?B?clZHRUFkK3NIdmZGVnZvWHBtZzZPckU2OXNlQlBjQ2NINDlrWDJ5M1RnRjIw?=
 =?utf-8?B?dHFwQ2hWa1dlSkdYRDR5WEpiUE1vcG5yWWlxVjAyS0JZMWgvVXozVStoSkFP?=
 =?utf-8?B?bTJCcFMzNGtxVWo2amVRZzBva3pReWdSMGR1TlZKWlNHV2ZUcEJzYVZWMVJk?=
 =?utf-8?B?WFNiR2w2UDI5aUoxMUd1VHpYYXJZenJJQ3NKWjJjRUZQd0tYcDFXUmp3ZGll?=
 =?utf-8?B?bjR0cXJnUTh2OUQxdC81L1g2bm5iRlRxVGwzbUhVMklkTS8weXE3SFQvZHpP?=
 =?utf-8?B?SnhjNjNZaTFZQS9WeU5rRUJsTjJDK2NFSmphbm1EVlJkQXZYZTNtdFRmYmMr?=
 =?utf-8?B?eGY0N1YzZkk0N0R5MW5ocUZMNlZtWUg4NnZSS20vSi9HdUh0ZnVVeEhWNVQx?=
 =?utf-8?B?QTRaSS9LekJDWEJGaTlvdXJzVzFEMEFiU1FpR2ZVZGR3ai9waTdXY0Erb1pn?=
 =?utf-8?B?bWRvUCtOYWo4U2p6TGVYWkJ1VVlUVzcxQXR2VmxZZm84M3pzSGh6ZUlGUjFo?=
 =?utf-8?Q?TgwdEDpbWFbQe3NEZ8?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee6abd5a-e2e4-418d-41cb-08df5b6f9f06
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:25:07.9131
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A4Xtx9O5EjGyoud2bng8EwJ+gUymrZemRYGjLNGx+s/n0sN9ZOe71LoAFQKieO1E
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999311
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 10:26, Trung Lê wrote:
> A new data point, which qualifies one statement in the commit message:
> 
>> Resetting the slot afterwards is not an alternative. With the GPU in the
>> failed state, an EEH recovery of its slot completes, but the reset on
>> init then fails with the SMU not responding at all.
> 
> That holds for a reset done after the failed probe. A reset done before
> the next kernel's driver touches the GPU does recover it.

Yeah I was about to write the same. The approach in this patch here is clearly a no-go.

What the driver should do on re-load is to cleanly reset the ASIC before doing anything else.

If that doesn't work we can look into it, but not apply a hack like not telling the HW to stop processing things.

Regards,
Christian.

> 
> Tested on the same machine and card, stock 7.3.8, bare metal:
> 
>  - Normal reboot with amdgpu bound, so PrepareMp1ForUnload is sent.
>  - Next boot with rd.driver.blacklist=amdgpu modprobe.blacklist=amdgpu.
>    The GPU still has the previous kernel's state (command register 0544,
>    BAR 0 at 8GB), so nothing has reset it.
>  - Reset the bus below the card's downstream port:
>      echo 1 > /sys/bus/pci/devices/0000:02:00.0/reset_subordinate
>  - modprobe amdgpu:
> 
>   amdgpu 0000:03:00.0: enabling device (0544 -> 0546)
>   amdgpu 0000:03:00.0: GPU posting now...
>   amdgpu 0000:03:00.0: SMU is initialized successfully!
>   [drm] Initialized amdgpu 3.64.0 for 0000:03:00.0 on minor 1
> 
> (0544 here is only the PCI core restoring the saved config space after
> the reset.) The driver posts the card and does not attempt a MODE1
> reset. The same sequence without the bus reset gives the failure in the
> commit message: I reproduced that again earlier the same evening.
> 
> So the difference from my earlier EEH test is the order: there the driver
> had already tried MODE1 and PSP resets on the unloaded SMU before the
> slot was reset.
> 
> I first noticed this with the card passed through to a KVM guest with
> vfio-pci, where a guest reboot works because VFIO resets the bus between
> the two kernels.
> 
> This suggests a second way to fix it: have the platform reset the GPU
> before the next kernel probes it, at shutdown or early in boot on
> PowerNV, and leave amdgpu_pci_shutdown() alone. I have only done the
> reset by hand, as above.
> 
> I can pursue either. Skipping the unload is small and contained in the
> driver. A platform reset would not depend on the SMU version, and would
> cover kexec too. I would be grateful for a steer on which you prefer
> before I send a v3. If it is this patch, v3 will leave the unload in
> place for only MP1 13.0.0, 13.0.7, 13.0.10, 14.0.2 and 14.0.3, as the
> Sashiko review of v2 asked.


