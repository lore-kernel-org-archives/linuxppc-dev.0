Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99223606AC44
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pRs0WXIO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqPxr1QZ7z3cVt;
	Thu, 17 Dec 2026 07:04:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c10c::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451440;
	cv=pass; b=WVGmLwIpeMqowxpag1ffQWRsb4YWo1kr0bKAIxPJeZCj3aDtXsPCJ4f6ylH7PnaDSGd2/iec6qXWVAXNTxZuY7JoabXnWWzM1t1pUOl3WycRB36tVTcn3aonIEV7kdNr+IkG6P/ZjoAxnFPRpNjF6YkwY/4/8qTxdvuw8RAbcyYEmuShR0FVa5SLL4/W/5aDMEY0yELWHckvu6S4t5rQmwo35el8IwJKlGecgyh0ZpaWnUD5Z+7h9sW5mDOIZQmERM2lJwnONjfX4rJswxwzOFBapxY27Z6Z540lJP3FgWJ2cEVf2jeZiIHgvrjlJKcusWiBocoISM7fhlwm2J30jA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451440; c=relaxed/relaxed;
	bh=Yl61J1GEoMCKJz9wzdTuhPrnM4+KKzr7Gn+RtkrsX1U=;
	h=From:Date:Subject:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:MIME-Version; b=nRmDsExFGR3ScpPHd+18zRZwjRUBSI5f49IPc05eIW5IVzK9Mf5Lfc+itRp64TrG9HqYJGuRt+/ikxp0eLkS8QGE6x7BuTjGlHx0+wkDw/vDaNm2V6eSmMLVSkx/tHB1VlEYGqJ9MlopWYzEVvEhauvKyWhcAxGcroT0VSfN20jTNP29ZedcOhRaMU7pdf/b1DuK3X6c9OF1dux3YxUxylb02WPyOy/Iat7KC8qo++r/byYLZYFIoM/zY8tO51uSkCLAkZLhEyIDwLXTzIjo8qHPNby2ha4Yjl/Mu6XiXlDqQS1vADrLb327A0QyB7NU04EPoC38v+ON+dDJSLb9RA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pRs0WXIO; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c10c::1; helo=sa9pr02cu001.outbound.protection.outlook.com; envelope-from=ziy@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pRs0WXIO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c10c::1; helo=sa9pr02cu001.outbound.protection.outlook.com; envelope-from=ziy@nvidia.com; receiver=lists.ozlabs.org)
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazlp170130001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c10c::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqPxq1LRRz3cSM
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:03:59 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S0Bp3CFjSFSf9pqR1/hXMMjmTvejQhU5ll97NE2bKj3eGcN2yVuBrNRJTouG9tJOs1qUVCTCvvz9e0E4XT1QEXXFd45kJmJkUTe4UoSbbYac1Oh3KSHdEPRYHsqM10J4MEoRWcZO9IOOLplacUP0iNLwhjuckaGzSym/uU3isTyyla7htEdL12RpEHZ+P4z2FXHkj1pvL7IaRzQJCQZfj2m4Ja4W1Xct9b9ZPhJHAmDGshB5Lr4V9EzeTZMyUJJHVRKaq2dBVEFtKLYbjtxY/oqyiYA86AGJi67YdkFXGC376jUazMpwsnzvjtTQ4QgK1daJD5DAOZoV6xKdtw7pMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yl61J1GEoMCKJz9wzdTuhPrnM4+KKzr7Gn+RtkrsX1U=;
 b=ikXEkHXpCLN9YSg0W/2/sxg1+TvsPIpjoDXLmEdJLhdgqqXsBcfY9+eMEz0wMG6CZ+g6HSL9P+jU4/cEhQsGeI/a7LR7+GBVsxQnuGa/PSxSCLlvTomRF+jBkSmAE1FM9y5jtmfaouK1SiH92YHvG4A132ix6FRRB7L6UeYuBctDhgfjfs8mTTC8O3m5LeQoo0gXS15KgT4GpAJ0p4EAvjfGgMPz6xBVaM9GrPwWyp2I0LuJLnv6sj0i3tKNbWU7XHn+iXmNywv3rshaoKcDwK3Wqto1BCO6l7KIYGhh/a6uf13XkpxeCyERLUg60mhXfqsJ3fDXbjewvZuXMqClVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yl61J1GEoMCKJz9wzdTuhPrnM4+KKzr7Gn+RtkrsX1U=;
 b=pRs0WXIOOVQ/qtavchZoK6oBL/Cyc/ps33dT5HPZ9W8ttYxcmcMEoHy/00NKIdAi83qlkxRgoowdsLo99vS7V7aKjQEcYVg7DQB7g7ldLqZ2yUk999tgFQ9Cd5tuO1q4yMM0o1uWSIxn8U1fy+nMjv8836FLHgM48dkW14DDFDG/Bw/e8KE+SdwAicP+KTMT+lqx81rGHV9H/C4T14tNYS7ZeYIhZgY0A8Wh5aLNuwZN+m5rR4traFnXArZdqmtXo75sX2GOaqPTeLJ5L1b7Avwub/uDMYPWu0OaHZ61GJbfUJvT6wgIP3p5e6E0zUQTnEbNWRwnEnd5trRPeiuIeQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:41 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:41 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:10 -0500
Subject: [PATCH for 7.6 19/26] mm: add folio_maybe_mapped() helper
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-19-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQBPR0101CA0189.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:f::32) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: a7245a1a-0189-42f7-ab1a-08df5bafae4e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|22082099003|18002099003|261021121427099003|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Bss1V+7OzahMxWeJHbC0YFt48KOYI1xoFYmpVVvqVK0NhTMCgbMt70pSbA2hjd47Gmt5jLJOhPNPB28+vvu3Ltr+Pauxlsa5SVAl4YPKxPvFYebJos9wGFO4BY8xTZQ4ve7pElAQ7PigEbkyF7CKVzJQxse6Gqh2mtiseiF2Fo0gqJbb+ZJHmOHNbxcz6g5JQ8GtO7y7oS573040gb/98Bo9b6FmpYJN7JauxAjavVKXeUPKHuqWJ4zzN+RzRFS7xrLy7Ij5YkSlVyN5QbOw2oPogi12oB7l2lYSRUkrMIrfeTKza6Bc1kYQPBMHwYeuD52Kg5ugQMc+ff9/tMtWMOsuNdmkbRMs08Ez4fio+3guwasTO19kJqByzMXsoTb3xzaHCKMYunEToqnthgpz/4LKoS8FESvEji2JMTeAFC3hlq9Zq/6yUp4Kg3rbQbA3V6/WzcrPs6+gn8cu61nKoV8lN85030WmAvZqs2aXVizhlrcKCqjFhZbj1J9PS9cZHdYsQSrbnJxqFJ9dRgK65Akdiqu2Qq/FX1pB2+wUD+aoG+u0BscIPhRT4X/GftEz8MaAjLUIvmtq6hrR5/wG0hpwzw2sInEjpfFpe2ryQ+ll9/MqyXc09ri/zjrRA+1Po989Pg2AIgup8STFV/+BRd4WBqYMGXBNLW0Bh5eBAhI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bXd3RERMUUJLWGxwMmZUMWlnazN2TDFIUlFiN0l2c1llVCtZcURSYTh0QlRN?=
 =?utf-8?B?eVpkajVwL0ZJQ3dwWWxFRG52M0loMW93R3hNYXI0WEM4ZEtZVDFpdGFEdnZo?=
 =?utf-8?B?QUNCTGJSZmFwRmhnUGRZUUU1d0hMcjRvc3VObmZUYlQ0aGg4QkdTWkxvc2N4?=
 =?utf-8?B?TDRsTkxsYktRb25LUG1FOU9YQ1pCQ2Rkb1Z1ZXRQRCsveE9oMzhHN0g5YmZv?=
 =?utf-8?B?ZUl6YSsrR3J2UWhxemZuWG91LzJ0R05zeWhuNjAvUHlWNFRwZGJBeFZKNHd6?=
 =?utf-8?B?L1ZPcHRzZzJtRUorUHV6VU5qQnFxYWFScUVqNGRDbEtuRlo2dkVYbnZkazZQ?=
 =?utf-8?B?cGdKRUFjbmVNQTlrbkdEdm5oQkpzZVpsRllmK0lNa2Y3dFZhdlhKdktEQjRL?=
 =?utf-8?B?Y2F1elJ6NjRvTXZSNXg5dHRLck4reXJyVGw0UjZVZkprNSt3R3dJSEF6Y3ZB?=
 =?utf-8?B?VklOV3d0WXlNZjRRN1ppUERidW41TjJxM0syWmtzczE5USt4ejAwSkJvTUVS?=
 =?utf-8?B?MzZhK2NmNGdXYXdpUCtmWFFTWUdSYjFDakpCcXNWUWxjbVE1YWRBNDlJbzRR?=
 =?utf-8?B?RUMrZmdWYWt5NzlieUpHRUFleWlFUXVzbEFUeUVyZm1lcUp6bThWYjBLdE5I?=
 =?utf-8?B?OVA1WXBtTHlLTUkyeS9oZjB6alVkT3Q3bUEvVE5aTTNDbUx3OThTTG9KUm1v?=
 =?utf-8?B?SDgwaGtMeTAzOGxpQnFoSHZ6eEZlTndabzJucTFkMTV2WWM3RDlya2k3S21N?=
 =?utf-8?B?NkttbU5WalErTldkNWYxd2JtR1N6OEdVdmRZbjlISlVXcloweEFtRWltTlRk?=
 =?utf-8?B?S25lbm5ycFNVVUdiMzRscjhKY3JMbC9GdjlkOHQxWkxKTzRjd0ZwNE02NW5m?=
 =?utf-8?B?ay9HaUdhNmQ0VzI2OElDcnNoZzdXSFIvTlhseExIZ0h5THFnREZvd0JMUkdE?=
 =?utf-8?B?VDV0ZkU3V0NSUENHVmVDdzBOS3M3b1hiaWo0Ky9ORTNvb1Urc1VOZmZCMGIy?=
 =?utf-8?B?NExaZ3RIMWF6OUtZcjBIbnJ3YVdVTkxoVHBVam9JWEtWUThNZlpHUk95a0s2?=
 =?utf-8?B?RDNkc1dYcituNnVaTXRxckNuRWVlL1NEOTNGYnFwQ3RWRXFTeFpPbHB6WWMw?=
 =?utf-8?B?V2plL3laVjNNTi9LN0dJdlV1a2dxUUNPR1JLdXE3bW4wNzEwd09NdE1uMmFT?=
 =?utf-8?B?dFB1bkRIdnU3OFc5V1ppR2JXSzFHbkJBR1ZJSFgyZkdKM0xKL3JFZFhiRFRD?=
 =?utf-8?B?VWtvWStldnFGY0IrdVA0RG5pU1BNZ21rbzVmZHMzQkhseFVyTi9Zd3RuVTQv?=
 =?utf-8?B?bGV1ZDlpR1ZKRWhWVWRjV0NJUVNWakFQdytwdDZva21WUFFCVkxhVEF4cG1h?=
 =?utf-8?B?Nno4SVZhYzFxQlhBWWo5SFJxNVozRTl4VHQ2Y1ZRZGg5TjBnUngxanpWRnQ5?=
 =?utf-8?B?Z3QybWgyQWZtbkF0ekZiT0kxRHNFNWpFLzdzZ0xqb0tseTduYVp3ejBjVmJI?=
 =?utf-8?B?WEdXd3Y1RVhrbHNId255bk9LKy9MbE0rQmU1RytzNHdQYWpoMWhWdnlGeFND?=
 =?utf-8?B?bnVSaFdaK2xkUGxqQXdidUpERGE1N0VzQmI0VVNsNFA2MVkybXY1TjhjVGNT?=
 =?utf-8?B?S1Y0ZFdFTWlMOEk2ZnFVMUpXMjhsOTZUUDVHUlIxMWtSVEd4eHMyMzJ5d1Z0?=
 =?utf-8?B?Vk5jeCtUcFNuTkhiZC9VQ2NQaHVQSFRjUVJybWM0NW5UTEt2VXkxaFp6NXVq?=
 =?utf-8?B?NGdDcy8wbDM5THh6THRLNEQ0d1AxUU5WRjdpdUpuTTRaeXNsMHdsOGpNa2Fj?=
 =?utf-8?B?SEc0dms4aEhsMi9ldzZqQlhoVmxpdThWelR3UTdiNGkzUGdoT203V3l3WkZt?=
 =?utf-8?B?cFNtT3ROSXhwMEdzS0hFMC9VQlhzbHJCZVlrMGJLN2dWdEdDSkVyeGhKL1Na?=
 =?utf-8?B?RUhBQ0pyU2hxTU9jYnZRR1U1TTF4Z01GOC9KT01ybWlzZWI0MVQ2dGEwMXNN?=
 =?utf-8?B?QnprN01oM2FtQlNtYmNUWFg0WmdwQ3l5MGsxbHhWcVpRa2dlQ3ZYUzhkTVpj?=
 =?utf-8?B?R3VZYjd6RzlhRmY5N0FuSlB2ODFVRjJIQm9VS3h2SnpieWRDUFAxVWNBTkZ2?=
 =?utf-8?B?Y2dGYmRHM2VDT09zdjUxU1EvOXZOZDFuaDkyN2ZLTCtPaFQ0RFZzd0FUQ0dl?=
 =?utf-8?B?TU10ZEh1MHhFZjl4YUhhQk9kdjNuVmk1Znl2UmZSWVJEVjZqdlkySUFwNUZ1?=
 =?utf-8?B?d0k0YW10U0w2ZWhDcmVzV1FOUFdNSGpCaFc5eXlNSG1vT0p4RWVMMXhDWGlP?=
 =?utf-8?Q?AKmt2IyqxKtpZHs3kZ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7245a1a-0189-42f7-ab1a-08df5bafae4e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:41.4271
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 67x8D7dJ3yozluyynVoseUSf9M+miAUOBnF4BL38n8JhSTRz9ciFH0nvmpUZEvz5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upcoming changes will skip rmap operations for user-mapped pages that
are not rmappable folios (no PG_folio), leaving their mapcount at 0.
Callers that use folio_mapped() for cache-aliasing correctness need to
conservatively treat untracked pages as possibly mapped.

Add folio_maybe_mapped() in include/linux/mm.h, which returns true for
pages that do not track mapcount (!folio_test_rmappable() &&
!folio_test_hugetlb()) and falls back to folio_mapped() otherwise.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 include/linux/mm.h | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 43086a6d4400c..33712dfffd373 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -2162,6 +2162,23 @@ static inline bool folio_mapped(const struct folio *folio)
 	return folio_mapcount(folio) >= 1;
 }
 
+/**
+ * folio_maybe_mapped - Might this folio be mapped into userspace?
+ * @folio: The folio.
+ *
+ * Non-rmappable pages do not track mapcount, so return true conservatively
+ * for them (excluding hugetlb folios, which still track mapcount).
+ *
+ * Return: True if any page in this folio is or might be mapped by user
+ * page tables.
+ */
+static inline bool folio_maybe_mapped(const struct folio *folio)
+{
+	if (!folio_test_rmappable(folio) && !folio_test_hugetlb(folio))
+		return true;
+	return folio_mapped(folio);
+}
+
 static inline struct page *virt_to_head_page(const void *x)
 {
 	struct page *page = virt_to_page(x);

-- 
2.53.0


