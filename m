Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D62607394D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mJL32Jh/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqPxZ1hwkz3bmq;
	Thu, 17 Dec 2026 07:03:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c10c::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451426;
	cv=pass; b=HaAaTM+ReJrNnuCZ+I0WVU+Y2BzsIkumR9HsBE5+5VICp7Vy88YoPxMTwm1W79xBTTxVDDVsBEJGlhqCXzqos8Z6WAbmLb0gkAhj3heLc+slZwCHV71gY8aartnq3VmjMAiODQdzxTedD/nyi+ivwMKv9fL0InZVJNUuB8ksY/bUvIrofukGV1NcClBT2JcZ3K9b+oGEfiX2R8YvkdTTHqTqyK2rYIP1FWIKWaZ4C1F5A7PTKHiUUXCLanbMpi8udCoDm0lzJUaY8F39eXvHnDMtn2oG2JnL4ZiDLGbBGc4NwP+qUODJpjTHJLKwrZ/HLPa7Pz+C01+aldssrPquVQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451426; c=relaxed/relaxed;
	bh=C31Z66m8+eBdMJ18yWMg3bU9lDpmV+YWxzyb0eHxPHQ=;
	h=From:Date:Subject:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:MIME-Version; b=G9bKM6tzaH+AOyBATlIXT9ni8byk6RdRPAJxw1ZS7hpqmwhl5UyGtmpGrW6f1bCZ+Or93bt0eipRoowBOxvXNEYF34hvUIdQ66LUdq+36uBkUZLm/M90VIExmkIYJ9TkqfUxjYYWe3vsZawA6CmClZyywNDgvcghGEPwOkWxYk5znFx/3pnQcvPzz08Nw1bCnRqPo0UP2iNKixUu/hBhHIlzjx+gHIFZWyup98P32y8BILV+8bQnaqN7aVCdfWsY0eJmx1hVKtUoL1CiZmQAdf07uspLR1GlYqoq1Wo0CnAA0e0ajYHaUifj5rB3+iYpHJAUg/etok8oveQYEQLf0w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mJL32Jh/; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c10c::1; helo=sa9pr02cu001.outbound.protection.outlook.com; envelope-from=ziy@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mJL32Jh/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c10c::1; helo=sa9pr02cu001.outbound.protection.outlook.com; envelope-from=ziy@nvidia.com; receiver=lists.ozlabs.org)
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazlp170130001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c10c::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqPxY2LTrz3bld
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:03:45 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tkGCRAvHWvIunIA31MI7KNFr6QrUA64aArB0HhWCgVwOyxHZIUcKuEMrwq01G/Csr9aweb5a8jLJgyyZ/ak2j7sO4RPAkK4sCOVdBMqn2NUhKXv37VIHRFY46rKou7eI9iDs8hIJOt/oxboZl/7U2RBYj5Rbx8LTopOdpuxNEZOLdNA+ezh8SmxyTCG/P/rk25yUhLKt1mM/ILmnJFd0vfnUSPisIlqk3SRcyI4HjnyLM5pVB8MEkIR8FUqF0fDHdF0hOt/Jan/Izi+WdrSOEHbNbJrWxLqkfEzHl8bORx6fk6gq4fSFUJOe5SO57MW6exzn7GUjOvOyxCH8f/3Jew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C31Z66m8+eBdMJ18yWMg3bU9lDpmV+YWxzyb0eHxPHQ=;
 b=fakFj2LrMZm4A9D82Tbkt1DFZxOJ/D7F2vZeCsyfgu0LWDhOjIbSNNGnOubH4fgQg2Rem6XVONzNR3hz6W37/crtPxEKrfnNeuRFdGhoT5W0wi6X0L1Hwfv5+y2DGh41XgJohiN+wP+48nFmwFZXZBoN44DwrfX5+3pkT+Z0/k9lfYiLlC7YahxSRungf5J8KqHU5S0rgxQBuu3CU9GbgWftImp93f4zuDd6Jb6KWIoUEwVkDkoI7ZcwMcDfGxoY1k2qH55bEz7b8iFSQowB9qiUISCg5BAfZJVlIlQCIEixrUsR9vL48Ry5ySroFUqfpi0lcbqPbRfqbXTC+okmwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C31Z66m8+eBdMJ18yWMg3bU9lDpmV+YWxzyb0eHxPHQ=;
 b=mJL32Jh/I1/toIln7dQsJm7hqUtb5FMJh07H6g/eXcBvfTbqvQ/5p29WB/5OZpmImmMJ2MClUqilkvesCDVEIavDKq9qMKGowzPvHCpHO/LeqV6MsmNWwoUqjQseIPgDI7rn6FKnx91Wqy/T8jrCOC/ZBNnHPE64LY+w/gjm8MVt4oRqPg/uhu8CEJ4UsXpzzH1rpYlHUOfC8l+D29TwOfH6s5SjOAjtDw3hX8xsjLpORxSRhEd16LH6zYFxxeo3pORk2kJ9SJGrtnzTAFz4DPEfVhIIMgzEOCefZ31wyjTG4hyAF2rkqkKnR7Af0ktVjhvjt1WxCqo6b1fDYckf9g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:27 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:27 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:02 -0500
Subject: [PATCH for 7.6 11/26] mm: stop allocating zero_folio with
 folio_alloc()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-11-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>, 
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>, 
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>, 
 Usama Arif <usama.arif@linux.dev>, 
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQ1P288CA0023.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::10) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: a5feafa9-abdc-4945-f45f-08df5bafa4d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7UBwMMbldIYimX4NL+3z5w6WYhUZNYViea1IHaX71tjZSxZUrVmtGL7k8su/cYa/dMCz7hPQHfKQqYos6V1Xfl01hikz+8TMYE28E9nR00SNdo/WwZHsthJwndfiXgm44mtjICIu+r8cEle2CvSqkEF9O7eWVhiTIgPvtn/w0BgORHQGTSoE6D3NeL2zmcS0PKwv6zOxFUXq5W+/J8KStVO+xGLK1XaUT/VeLzLpnsnJNhlfmceiCUP1e5HpiCBPxOPRjnKsiPMyrOgTKV7eqV64byOvgnSMyRwiRkq05moX1bVWnctWV1JMSkrHp5YLdJFZcda1WBD9jJp3H/ruUFBVw+0Gj4DfMDwZgWoaxzVzI/KNZBDDBgZ8BwJNEOKSaliccG8dFhnqENWO6fb7emIi3h3UsQpkdDYrKK/oahy86n1SDVcv4Pb7Zor8eG8IiEZl6ibMCpb+gIdF70T4bXpOicBWAlDculjOuQAefGaFiGapJxxDfIcFVISqnfdnpL0X8GXy2mack36JIgLpd7etR6P4DSDW9FGmXEAxOR/CwsWkUcQ4hxTOjzq2QQ+DBmXR3Z4sIpCT7nEgAXtu+fWo3eNfeVZpJ1SIU5xXUw0R8SoHsI164RPr/YkRqIviMcqvH4jQsV5BDsbLyOJ0WJ6+IQ7SiHvUbhvUaFbtjvc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021135927099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Mm5wWWppUTRLNnRJb1B5UnNxVWRGWFI4V0VhcDRYUUtpSldZdmdaTUhodEZY?=
 =?utf-8?B?UTNCTmZuUTJmZERyK0JOdHI0TC9hY0xPQ2tlbVBTTFRXMXJFWjNEeGx5YWUz?=
 =?utf-8?B?L1lTdytmRldZalRETlJGeUVaZUE5RkpDd1c4bitOWGpzYVRpU1l5enlucFN5?=
 =?utf-8?B?MU1pRldzSGoxR0RjWlhkd3lQdUtIai9CKzZlSjdGVzM4OEF3SlZOSC9KU1Vt?=
 =?utf-8?B?UmN5STFOWVUrQkY1bXdPWDk4QWpjRlpYcWFSME03OGFtbnVFRStNQkFsY0dv?=
 =?utf-8?B?MGpoVzF2dmhuNU5mUnhnNUM3UzZCU05nd1FEZkNCZHBwQWVub0V5M00xN0Jk?=
 =?utf-8?B?VTNDVjBNV1YxR3M5N0NDRkc1TVgvTy83bmR2YnJJNWsreTAybU5zaUo2SGFz?=
 =?utf-8?B?eGxEV0p6WSs1Rkd1ekNxd25Za3dTSTZ5dVByc2tKdElZOUJZRjhTbEdQOFBL?=
 =?utf-8?B?N2tVSVA0RFZRKzFCaDNhY1IxTWs0TVZMUnBENjZTMksyaExDQUs0eG5WNDk4?=
 =?utf-8?B?eVRUck51bFNLSHFFdGhRT0RXZm5sczZQUThMcUtqQi92ZjdCUlA3MXJCZ29y?=
 =?utf-8?B?VnNCQXd4a2ZtTWpYOFlPL3lKZW5mNFJZZkRlZW9tRjhuWlNQelZVN3A4Tlk1?=
 =?utf-8?B?cUg3dk13a1B5Tkx6bTJtQ2VuZWt3WDRZZGJiejB3VzFzOGRXUFozNkQ0Y3px?=
 =?utf-8?B?ZFFOTTN5ak9mMFI3VEVVVDhxM3V4QlBvcStjTWtoL0tPcEpwUjBBSHVRM3JE?=
 =?utf-8?B?UWYwUDQ3OUNacEVmZVVIOXM1R0txaENMbVpUMnpDQ05JT0tFWFlpM2s0Z0FI?=
 =?utf-8?B?cmIxaDJja2JVWDBqREZVSUhFRkJxU3VFOVNLaGNuc2ZzNXhvUndrOWxlUjdt?=
 =?utf-8?B?SlNmMVdVZTVneHRWNHRrcEkzV1Y1Mll4d3RHazJkVENFZ3M3NTJUMHJVVE13?=
 =?utf-8?B?NEMrYVdQbEhGd3hpbWgyL1MyNDQ4Y21PdTZjdHpVandLakRiZ3hDdmc3MjB2?=
 =?utf-8?B?dzRHYVlPUzJMZlBydU1LRlVWZFMxRmwvZzJkVmVYMDR2a243dCtCT09YeHdZ?=
 =?utf-8?B?Y01HVG5OWjhLQnd5dzUvZVEvZmYvcnVFcEd5UlFxekVTMHRqWUFZWklVTjdO?=
 =?utf-8?B?SXVtTTcxbjhoZVBSZVBFcU1mY3pYcll5b2hqVU9ybUFJSHJ6RGRvc2N2d1No?=
 =?utf-8?B?ZTRBQmtEVm9uZW8zVkJyWHFiczJxbmFGdFRyS3J0OTNRZzBDbXZoNktqbVpn?=
 =?utf-8?B?eW9QcXo3UjlDeXNjWlhMQU90c1Rrc3BLYzE2WHowUnZSODVZVUZuYWgrWlNH?=
 =?utf-8?B?d2N2SWZmUGk3VzlUdkVsSjJGeE84Nmo0b0JrYWhKaWppL0xFWnVUVFpHS0s4?=
 =?utf-8?B?cnBQK0w3d3NlSEM1bWlrQ3ViSmNtZ21wRzJGbkQ1TjFYVElnTEY4bUwxUGN5?=
 =?utf-8?B?NXRKL3N6bXJieGdPR3hVZU1XN1dvcXZPZk5LQnRsTU5vRTBOa0FDK0x4elhU?=
 =?utf-8?B?YU9IYm83cWQ1d0hIM3lENjhGWlRSZWFMdXRjZm5VVjNSbm9CT0dMS0daK0xH?=
 =?utf-8?B?SXR1RTNNNmFZL0JNeVBVNEdVQ3RwN3I2dUJwZ3FBU2V1eUMvS3hsSWlBc0xK?=
 =?utf-8?B?dGNCN1ZhNjVPMk5RbWFORlhXVWpaQW5xTHFEZmEvQVlSU3Y0dHBrZHZTNnox?=
 =?utf-8?B?NHBDcEtVYjZpaFJMU3FSRnN2bDdsVDUyK2loWUhOeDd5Z2dWRmhyWGdUQ3pI?=
 =?utf-8?B?MEhYK2hxSXlSd0ZXUzRyNHBTM0w1SWJlbi9UcThtdnkvWkpsSXZtNExHL01j?=
 =?utf-8?B?T2VZbWVJTDVucDZycU9vTnQ1dzNOOU1mN3lkN3FzVGd2M1Q0VTlBZXV4QXRp?=
 =?utf-8?B?M3FkWVhPOUdqR1J6eXRvSkNuMDB3V0ZIVG1QZlh2b3VBN3lCTUpGVGxUNlFE?=
 =?utf-8?B?bytYU1l4M2xKcVJReFU5amVORHFJdDN6Wk1NOVkrN2tDUU1FWis5SWgvYXFx?=
 =?utf-8?B?ZkcvV0tYSVZwcXFuUytMOUpjc1poUHJZYnBOZ29penNwNUdYdlo2YlQxakRz?=
 =?utf-8?B?SGN3eVh0MjRlNmJuUVlrd2RUQXJoOFd1RmtDVGRLc1RCMjY5THZVWTcydTlh?=
 =?utf-8?B?MXBISGtVWWg0RzVYa1BlNXFMUTI0UEhYaEtQMDF1R2dkOGVDWTNaSC9nZldU?=
 =?utf-8?B?YXVSK3NjTnhtNGg4T1JRT2VId3FZWE5MdkVrNWN6cjBUQXR4a2NmWW0rNFBV?=
 =?utf-8?B?eklSOVlyUmo4aWsyS3FXVUltRllqSTVva2k1SmxSY0ZaaW9RcElCTFYxblpG?=
 =?utf-8?Q?s5mhtAHlY5bea9nqrv?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5feafa9-abdc-4945-f45f-08df5bafa4d9
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:25.6088
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: taFqllQDevWCBq8BZZCwqPT0+7NflJeC2WtFqf7MKlf26HehB6ojVeaMOAzpblNX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

zero_folio is not rmappable, so use alloc_pages() with HPAGE_PMD_ORDER
and convert it to folio for now.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/huge_memory.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 4289a6f294792..9bb4b7bb37ef8 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -266,17 +266,17 @@ unsigned long __thp_vma_allowable_orders(struct vm_area_struct *vma,
 
 static struct folio *alloc_huge_zero_folio(void)
 {
-	struct folio *zero_folio;
+	struct page *zero_page;
 
-	zero_folio = folio_alloc((GFP_TRANSHUGE | __GFP_ZERO | __GFP_ZEROTAGS) &
-				 ~__GFP_MOVABLE,
-			HPAGE_PMD_ORDER);
-	if (!zero_folio) {
+	/* zero folio is not rmappable */
+	zero_page = alloc_pages((GFP_TRANSHUGE | __GFP_ZERO | __GFP_ZEROTAGS) &
+					~__GFP_MOVABLE,
+				HPAGE_PMD_ORDER);
+	if (!zero_page) {
 		count_vm_event(THP_ZERO_PAGE_ALLOC_FAILED);
 		return NULL;
 	}
-	folio_clear_large_rmappable(zero_folio); /* Explicitly not rmappable. */
-	return zero_folio;
+	return page_folio(zero_page);
 }
 
 #ifdef CONFIG_PERSISTENT_HUGE_ZERO_FOLIO

-- 
2.53.0


