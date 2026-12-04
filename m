Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BA7606A69A
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 04:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PVMPz2DR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgdXX3MRlz2yNj;
	Fri, 04 Dec 2026 15:18:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c10c::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796357916;
	cv=pass; b=RnQbnzPBDRdE1KJ5A7ULQ83fW5ZZAXEgvd0kmTjah1quJXl3AQa0Xqy3UAeHiqJkLa/PqvzevTeYy0Wu+ALZCRnG7XxdIRwP6FV28xpxelGg7M39K5v/SUDMLSqjYnmtQDCPjX9JsZNYldhtb1rmcRjELcPBEUXLGhWveZj0rY7iVJMkvCu838YLED11lSaVtCU+UJ0OIay56KxSl9SUTtXznZmeCujUHsiyiHiihoApfeqXrcj/eJM3QAV4WF0nrjgi5T22N1aMlW5KIpSDoWz7IXAVD9pHL/+cu8XErpek+AMVFgx5sU7xXI7Idw5iFR5ab30QAFpJlnbgez9Yng==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796357916; c=relaxed/relaxed;
	bh=nzuDar2pZXdd0N7V5iDIp5Teg/Ylf6KVGWNaNKO7iEI=;
	h=From:Date:Subject:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:MIME-Version; b=MUypTeZ8PHXZTYcu7TIlYezhzYe2vvyC+kAJ5IJe2EIlwOdpILkXOl/pdzfgK0XEAeWMT3YFT5ivfhEdZ3Sed9CF0LFbl5+afyy8Yqg57xguv77dKVY2CNPgJzq3/AyrFOFEE/f+TtsJu9Bua+XsKbPLQtHbXdpXA424oWitg0vI1d+pdKYlo0fh/6G6q1k/qjc1g4s+HEFsDVtt58N8Cuuh9whZJYxmG+v/GZu0Cpl3ye5b5cDiYnXe49EtoGYJhnj8cbO5sh0+BTofkqFQwQ7oDsC7nZTQDFuDeyzH29Ld5w/nk9ss8ZSBrXE3I20vOf8TYPEEHGjUyYLa79xzCQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PVMPz2DR; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c10c::1; helo=sa9pr02cu001.outbound.protection.outlook.com; envelope-from=ziy@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PVMPz2DR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c10c::1; helo=sa9pr02cu001.outbound.protection.outlook.com; envelope-from=ziy@nvidia.com; receiver=lists.ozlabs.org)
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazlp170130001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c10c::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgdXW2ryJz2yGT
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 15:18:35 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iGN7QVjq3dYnb8bSCYhVtYVLQCUEkcGNB0kDbU4vkOexl0cbCRUbA7h7rYg+UbGVggFCJSS6Q6hGW5J66txsXdtShXtuzVnhMyITeiiaBwT7u5hpsMsD3CoPV1zMkszFT/w0pYsXEq79EfVCK/kNoHBNTgVl5bl9FCVsspMp8A/bo3fWo7Jbvisj1Yqdgf5HvHmabBHAGmh5EmnlLs9ejiWl28ry/FQ7X43wro/yZaXr47o9B2YI3cJzHqgua/5NypmV/F6sg61VD9Z53aA29fGmRsD+v7fOKbVRNYlZYaeDvc2U2xeVv9K65C5+AD3yrLHcFq3UVQ977CeuN0N/LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nzuDar2pZXdd0N7V5iDIp5Teg/Ylf6KVGWNaNKO7iEI=;
 b=D0J4E9w7sphSvIwERrTPenMJmjhskHqKCeKZfHHwxLDAqnV8IOTr/1DgwGTxaTfc5uoBPhEJQC7Hp511IRY+R8+Jh3asKSaGWLdzaeRPMrB6NUGBK9Sy54AJGjtHAlq3mRdv9T7+YF8r7RTQEDKAwIq0AmJdHZOghtRx1wyGzBdxrJuY8iqjhdHMErrEeKLFNg/FFQHysKshJx98XCDoPFSYj/fedpO1y+Qkl5KutdCdijxfy7E1HcaRpNY/cJL0YeTrwua+MeCGeZanEp8zJ7noyXaaQA+MVRqPWPLobalyZ6yZxB+e8WcjwKC3K1azmxDvb/bJ3unrCQdepUobiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nzuDar2pZXdd0N7V5iDIp5Teg/Ylf6KVGWNaNKO7iEI=;
 b=PVMPz2DR10fd1jlwkf5FgzZsAS4K5BhjTdzTpq1CHGPf7HPPQBShLHR/ZhXgwTcW6AsmRJ6gTD4zpEx1QD55RyJm+Skd8/dvUtjXUtIfA+5Qux2BUxQlrhYujmF6a+cmnAt6IC55tEku1xyz29UNhni6jLG+ZoD9kAgzga5ojCG2FOMtcbcb1W1U9aOw7EDQN0qYUoKz+rV3CZnFznf5Dodb6qmQowp1j4Q+EmaX+SJ0ap+n1mV1nupEFoxFwO+uN4bI7uTLjr1mgKLvSlPlVDXDtfSzlnR/XPQsXsmXM9yBlVymH/vVHCqexLBEo/PZWCKSlJkkQA8N8aQtK4ryVA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:15 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:15 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:50 -0500
Subject: [PATCH v2 2/9] powerpc/book3s64/mm: don't count invalidated PMDs
 in page table check
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-2-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, stable@vger.kernel.org, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Andrew Donnellan <andrew+kernel@donnellan.id.au>, 
 Rohan McLure <rmclure@linux.ibm.com>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQBPR0101CA0176.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:f::19) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: f3821bd3-658c-4f57-b779-08df51bd9e18
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|921020|261026140227099003|261021135927099003|56012099006|10067099003|261028144727099003|261009223027099003|11063799006|261021123027099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	dlmoYP1aIRJVPzZDpcyorLTnvgPUebA4jY9d3CFC097RjqFhmPs1hc8BtLmb8uDfFTs1mr/LTWN/HJdVH9od/t9Q2BBGnXykpLWc/UMMKQTUfgG0J3ahFM4LTUV/K4sORq2Yc5KTt0fSQ9XtM07wok7IRkjAe9AzSO/qRCZMBeBmP1TNI9MyJLISt7IFQkitT2QgmNT8evaAwczLUVKHdd2QYFQdKCxnFgEZz+9N3u27KiqGQXNDdgK62aIdJOg75nIGe9ZjYQIZDuBUnkpjMvTbxEM/hyQTI/RkMhug3zWJnYKZuvB6PzrR3piuaS/aUC077r1mIs3CIJ27Y6PsYFAfBiZ2EfhWN/uJWm8LE4yiQD3hjCT2xjv+lEFN0pz4xQprLMeE0IY1dTVFexSOKOzwOGFjXNte0KfzXFyT2TPkCo0gUaDmodzthBLqjqLxVtyWV0z7MZ0pEU6w4osnoyxleO3G0i6iCfDA2My8Tvyh/4eg/2gnaX4h1IsGMRwqqA44DQ0v0neLdI8Zl5mWz1/3j2jljSCxm3PvsFvW3HpJIwzWzsx3NlzvawHHKmA3QhKfINwHTYfYiN7ImwV3hevxwoMSgzefRjDu2FOmmusblv/bHfhr0tjYuJ3EVy1+o4LvsFQulC+wcWJ3Y7PrCxQhSF9h6JtiHylA0FjY58PeRYWBJFnubFzCnXaEODSkCAsP2GxyxMjgrc5UWcp8zA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(261026140227099003)(261021135927099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(11063799006)(261021123027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bWNrcmQySldHekVTQ2Z5Wm40SjUwdHY0Z0NBYkRDdDNzNnhSVGVTTGdmNnho?=
 =?utf-8?B?aUZBeDY4VytySTZubm0zU0cwZDBmM2VDNWVCSkhrUXJrWXJMUGRRWWRsYmVk?=
 =?utf-8?B?bHNQN2NURGs5dk5tcU5aaGMrbG5qbGk2eS9xR0FPTU41WDYxZVVTVHA0ZGlF?=
 =?utf-8?B?YUZTMk1WZTlpQUd5QkhDTy9QT1dZWTNGc3JBUS9BRjJFUTY4VTBGY2xhaElL?=
 =?utf-8?B?dldBSTgyVEt2eEJvWlRCelZRTWVZUHhOOUF6d0RIM21NN0xBeGx2S3lWbEpx?=
 =?utf-8?B?bWFVbXVTNURMQ3VDcDlmeTJHbDMrZGFpbzFQTk5xRVczUDFvMDdTU281bmVq?=
 =?utf-8?B?U3ZKakJoL3dqTUR6MjFMZzlSOVE3NkRrSkNLV3A0ZmFHdWNOaU40RVd2eUl1?=
 =?utf-8?B?SUhiZ2g1UDBjdlZyVTFsSjM3bTd2allYakZyRkp3R1JtQmUzeHhEZUtYa2VL?=
 =?utf-8?B?TU9mNFRjN3RlRFNFYWxUWmtMNy9MZEtlU0lYR0g4b0xabXVzek9JZ2F3dHQy?=
 =?utf-8?B?TFlDTis5US9vUi8vSFEyVFlBRTFPYWEyNTE4UnNKR3Zhendpd21CZkhVL3RZ?=
 =?utf-8?B?MVFFcGNVZHJRdWl5MmFjSmR5VEtEcGNPVlZYdVROUi81UlAvR3BZUEYwL3Bq?=
 =?utf-8?B?THM3SmZabmNLQ0Q3Tzl4R1psMmszUis3aURVa04zUnZvRzBzR3hYS0h3NVdD?=
 =?utf-8?B?V3ZEcjJSNUZTMTYzanNkMEhDLzZYYis2SThNYlMvVDBPUTNPckZYUU5yZElp?=
 =?utf-8?B?RUFCbklrdnJUQ0NrTVJBVHlaZUU5K2hwZ1l1VjkvRjZHY1FrWUI3SVZhL2ZW?=
 =?utf-8?B?SGk5Q0dyTXhINktrdCtmWS9jWFNZLzM4b3FWT1ZYamRvdXMyaXZMVFU1cHVr?=
 =?utf-8?B?T0c4NytQamdaYzc1cXdvREwyTU9EVUhiYTNpS3ZYTUpkTUtkNkdyVWkyMWxt?=
 =?utf-8?B?LzA3QUx0ei9tbXNqOW5iSVFPcFhscVRRZTNWUW85WFYrTWpERzBpR1BZNExM?=
 =?utf-8?B?cDliZ1p0QlVMWFpmQ1FNZFVaK25YSlJWMFg2dWZIMHF4SDkzUnJtb2hOTDBE?=
 =?utf-8?B?UnNKZXkvWWZuY0paTjRINktJVTVvUVJiYzYrNVdWbkxUakkwZ0VRUmNzVTVW?=
 =?utf-8?B?NVptU3pqeDVIdWlrcmU0bGljbitsbGREU0JSc1ZJZzdOQU40RkdLRGoybHF4?=
 =?utf-8?B?ajFxN29vT3Y5ME0vcGI2ZzRrM2tGbFBFTElwL0dXOGpjdjZnVzRRUFhLZDhV?=
 =?utf-8?B?Yk5KenBpYW1RbmMrUmdOWE5EOG11SDZRQVc0U3p3WjN4dUxkRUlEYk1tT0Vq?=
 =?utf-8?B?MXZ2RVQvNjUrejZnU2VHSlpESXdRa3JQNnNXNXFScC9hVVhETDNvdTROam5I?=
 =?utf-8?B?R0RvVjRFQ05BZXVEQ25nQjJOTHNIb1RzeldieEZabEtZQXY1NlJGbGlMZjBX?=
 =?utf-8?B?WlZOYzVwWlU5TnFxQnRuQWRYaXZSMG5JcnN5WjZWMkZGSUlDa0grOXEzQUlZ?=
 =?utf-8?B?bDZqT3kyQXNGNERFVzZIRzJkd0pEVTl4YzVxL0hFUWU3bkgrRm93eExNMHpu?=
 =?utf-8?B?VXRFK1FiNFkvRlFabTF4WUZQaWdzS3Z0V2lrVU1PUmVEV3JyRHRWV0xyZUhj?=
 =?utf-8?B?bjliWGZuRHJnNWF4OVkzZ3pJNStBTjBmUHVsdFdtNjNMV0lmM2xtekJESG5C?=
 =?utf-8?B?TnhtSEtoZDlSTm1uZVNQbFBmb2xTelh2b3RlQmpjZjdPeUM5MzliMlpWMkUr?=
 =?utf-8?B?a0JZZVNLMXNGSGtMVmdCNXMwL0xvY0xyakQ2MWlTNnVTdG5mUFBBbFYxeDVG?=
 =?utf-8?B?SUlCQlA5M0NrMTQxTGtRRUM1TlpqSXJzRmJiYTJ2RmtUM1NJcGtUTG9uOFBV?=
 =?utf-8?B?b2tPc1hUYTlqVGVydjQ0QTV3azFuNWpUTW0rV0V3U2krTHJzUDQrMlgwU1k0?=
 =?utf-8?B?VWI3U1FTMFh5VUcyQ0RnNzVFSnJPRFpFMXRKb0ZId0lmdVJRQmxaeUI0QS9x?=
 =?utf-8?B?T1l2SnFMbG81K1AvaG5sQ3V1ak8yZlRZek8xNnd1ZmVpZlJpUGk4SitrNGdV?=
 =?utf-8?B?WVZpR0g2ZzFzeVh1UENRR0VxRHZtbFZxSFdaV0ZBQTd2NGdJTTc1RXZwd1Yy?=
 =?utf-8?B?TTYzM1BZR1BVK1VTU2dYTjNLd255M0grdHowTjRESmlaMWh4MHY0VHd4Z25x?=
 =?utf-8?B?Q3pxN21ZWDlSWTJ2cmdOZVJ5aHdUeDJ2djMwQ3ZRdWM2MWthU01yZXZtbmlm?=
 =?utf-8?B?MzFNY2dZNFM4ajlZcHl6alFMZ0JqQ1BrWDZTK3Y3andpallCeExCNzlyajZn?=
 =?utf-8?Q?ID+ApfBugXYSdXzzSy?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3821bd3-658c-4f57-b779-08df51bd9e18
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:15.4286
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QshJmQdovB3+FoJEw/DUHC7GS7uxidVVwDlGRWN4wJlKv9dKyOyZVtDlDV9btFJr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pmdp_invalidate() replaces a huge PMD with an invalidated one
(_PAGE_PRESENT cleared and _PAGE_INVALID set) and calls
page_table_check_pmd_clear() on the old entry. This decreases the page
table check map count. When the invalidated entry is later replaced with
set_pmd_at(), page_table_check_pmds_set() in set_pmd_at() decreases the map
count again because pmd_user_accessible_page() still counts it as a live
user mapping. The same happens when it is cleared with
pmdp_huge_get_and_clear(). Then the map count underflows and hits BUG_ON()
in page_table_check_clear().

Found by code inspection and confirmed in QEMU (pseries, POWER9, 64K
pages, CONFIG_PAGE_TABLE_CHECK_ENFORCED=y): MADV_COLD (before v7.4) or
mprotect() on an anonymous THP hits the BUG_ON() with both the radix and
the hash MMU.

Fix it by only counting entries that are hardware valid, so an
invalidated entry is skipped, as commit bdda2887cbf39 ("riscv: mm: exclude
invalid THP PMDs from page table check") did for riscv.

While at it, remove the migrate_vma_collect_huge_pmd() item from the
comment in pmdp_huge_get_and_clear(): set_pmd_migration_entry() no longer
clears device private PMDs.

Fixes: 641d47d4c963 ("powerpc/mm: support page table check")
Cc: stable@vger.kernel.org
To: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Andrew Donnellan <andrew+kernel@donnellan.id.au>
To: Rohan McLure <rmclure@linux.ibm.com>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org
Cc: linux-kernel@vger.kernel.org
Acked-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Zi Yan <ziy@nvidia.com>
---
 arch/powerpc/include/asm/book3s/64/pgtable.h | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/include/asm/book3s/64/pgtable.h b/arch/powerpc/include/asm/book3s/64/pgtable.h
index dff8790a047db..d3808c3560703 100644
--- a/arch/powerpc/include/asm/book3s/64/pgtable.h
+++ b/arch/powerpc/include/asm/book3s/64/pgtable.h
@@ -1091,7 +1091,8 @@ static inline bool pmd_access_permitted(pmd_t pmd, bool write)
 #define pmd_user_accessible_page pmd_user_accessible_page
 static inline bool pmd_user_accessible_page(struct mm_struct *mm, unsigned long addr, pmd_t pmd)
 {
-	return pmd_leaf(pmd) && pte_user_accessible_page(mm, addr, pmd_pte(pmd));
+	return pmd_leaf(pmd) && pte_hw_valid(pmd_pte(pmd)) &&
+	       pte_user_accessible_page(mm, addr, pmd_pte(pmd));
 }
 
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
@@ -1331,11 +1332,9 @@ static inline pmd_t pmdp_huge_get_and_clear(struct mm_struct *mm,
 
 	/*
 	 * Non-present PMDs can be migration entries or device-private THP
-	 * entries. This can happen at 2 places:
+	 * entries. This can happen at:
 	 * - When the address space is being unmapped zap_huge_pmd(), and we
 	 *   encounter non-present pmds.
-	 * - migrate_vma_collect_huge_pmd() could calls this during migration
-	 *   of device-private pmd entries.
 	 */
 	if (!pmd_present(*pmdp)) {
 		old_pmd = READ_ONCE(*pmdp);

-- 
2.53.0


