Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41C7606A333
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 21:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C8q7BHfJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjwTg02KJz2xLG;
	Tue, 08 Dec 2026 08:39:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c101::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796679542;
	cv=pass; b=Mnh5BfoaoK7KNLBXnhPbnRwSh3sOuV4tM9faSu98sjb8gTkzAaAazkAJSMr/h6cSaqkpbBJcTlsUfrr2LwJO9m6+K2B508yZcgc9NPIce2Xzwdq9+SBpCuIiX4hShIEQTje/BhOBS04dvFsQx6aqJYmSGZ5tP/jEN38/mdbgA38Kee3fQ+8H4ARSsq6Oqef7hDQVqT8bhl1ke1HPQ1p41K3fW6Cg7h1XaNT/RjedhAu4N6NS925tNpeRlr+kT/d17yNp+QeK9Ngt0PN9kKZGA/Ts/njBGSM+ytYpNe4lkkvAWZQV7BS9LfBJ3KYO8d9VfYEn8L4JY0V2TbZNMHzyPw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796679542; c=relaxed/relaxed;
	bh=6IojX7owmgyyiRbgbeetgN4g2xPbwZWS2NxZF356ALg=;
	h=From:Subject:Date:Message-Id:Content-Type:To:Cc:MIME-Version; b=fHZIJvSTOfKL4NXTsQkMv180Szfk1SaP991Khu8kjzoRGm9JLGWOgbqy+GOY2Agg+Bv/YuKfHH7JlQK7sb1cNnVn0N7tGdJsFA59bGjAMBQMT1lu30i77ue7I99zH6Vg0DqKB7dmFxXMY91D8N05XAKICDLx7zSRIenaYQqEWmfQO8dx/lAp1XQ2I51F01r2zCPI8Hl9E7wHiXH+Y/GTOfi3/QBLNtlK5VRqmKDUvsMm+5oMceLU5NKcI/MuucbXwSg+uKiaKxI8FsU2EeMQ1Tv7832zz404hN2BdXlJ/cELdSB5nva/oqqxLHjDZ/3+I97geCPSPiCZboqpooJrfA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C8q7BHfJ; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c101::7; helo=bl0pr03cu003.outbound.protection.outlook.com; envelope-from=ziy@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C8q7BHfJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c101::7; helo=bl0pr03cu003.outbound.protection.outlook.com; envelope-from=ziy@nvidia.com; receiver=lists.ozlabs.org)
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazlp170120007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c101::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjwTd3VCVz2xfX
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 08:39:01 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kwZD1RHc2XY2CMilkGH2UfvifpchMVilUwu2/vn7piFb6lqTVyjJ3YQOjQjc57RYyReo8VxqPbYr3WG8+MreiyI4XMs3ZCFY5TEd50dNHdEONAmXM0owhBaPa4/TSfttc6+lqqkszwnLSJD7EOWH6W3jlunokBDLZhtBiOAus9/zROuMj97YGxuMhIpe0Z41P+hU4Lt0RUg1pd8rpT4ok4TOYSCzjY/aVlI/3FjivYSERaZiKTu8DHwl/yITI/aNhEGk50XrWmGs8GVywKOgPuL1mhmNAw2Xdgw5AfqiIWJJ3499kO6JU4gNewQxL7eshFxhUC6yz7CwVa9oxPyPLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6IojX7owmgyyiRbgbeetgN4g2xPbwZWS2NxZF356ALg=;
 b=snfDAeTcXH5DTDaa24wH6O8kFIsJzgSi9hrxfJ/6nLwxTneQzUFDb/H44icXP/MieqGxwCxSgExzX+WJwwjpfhBS1dE5Ss8QjuNivBgD9jTkKeGMS88BJ//RaFACk4OsrDT1zCl/MetTcfOsgokmWIg0vOoXuU4Nhesl3yo6174RfpBB82PyUJ5gtKLebRFo8kFcpevRacwcuFkqNeOqx+u7gbpnXF0FERV+9ugebQjdumb/kQpjdxqbeuPpsJ8F+UtIVDwY81y6jlxiJC3PS2NCZYkaRXl5ZU4SMreiCx2OZke9TssYLsfhW+KCrEW03644494Yh7ghIYoJ4xcDBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6IojX7owmgyyiRbgbeetgN4g2xPbwZWS2NxZF356ALg=;
 b=C8q7BHfJf67FZCspCmQmnaafKKnC4hTZkRN12RIOQoVBPKpU6Z5xWsHPL3ZhTNzI3ybSk6kyGVfBKvne78Kf1BK4sssLfOdj2fzTLWlRSP8n5LpFJAsaDFBzIIWeRQk7qAJoW+qf8UDKBQkRgMld8hA2I2Tyy3P4DyicECkc0fnh2WPiCEmS+t6PIIKUdqZmq83dTKJhYGxmLrjTMX9io58yfi2V8BPq/6wEfrgxcYUID4FWoHZWln9op7Qdhn0s0GxZ3CKZrMknacLvEAK4iOZy5FW6X7sgu+DrGV8jFcdIHPTxHUTbV7qiEr9zbrje1iqntreXlZhHnd8FzsdfDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:38:28 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:38:28 +0000
From: Zi Yan <ziy@nvidia.com>
Subject: [PATCH v3 00/10] Re-enable discarding lazyfree PMD THPs and
 transient none PMD fixes
Date: Mon, 07 Dec 2026 16:38:01 -0500
Message-Id: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22OWw6CMBREt0L6bU0fSMEv92EMKe1FakLRFhoNY
 e8WJCFGP89k7pk7Ig/OgEfHZEQOgvGmsxH4LkGqkfYK2OjIiBGWUUIElrazZWhlOci6rM0Tg5B
 KaaoZAEXx7O4gxovyfPmwH6obqH72rA0HjyFu9VutMb7v3Gt5JNA5XTfp4XczUEywqAohOOFVy
 qqTDUYbuVddi2ZbYJuBEf7HwKKB61SJNIM858WXYZqmNyN9jjUaAQAA
X-Change-ID: 20261007-anon_vma_uaf_fix-e7accd1d2ee1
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
 Balbir Singh <balbirs@nvidia.com>, Alistair Popple <apopple@nvidia.com>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Andrew Donnellan <andrew+kernel@donnellan.id.au>, 
 Rohan McLure <rmclure@linux.ibm.com>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>, Jisheng Zhang <jszhang@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Zong Li <zong.li@sifive.com>, Deepak Gupta <debug@rivosinc.com>, 
 Palmer Dabbelt <palmer@rivosinc.com>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-riscv@lists.infradead.org, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 loongarch@lists.linux.dev, Alexander Gordeev <agordeev@linux.ibm.com>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, linux-s390@vger.kernel.org, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, sparclinux@vger.kernel.org, 
 Andrea Arcangeli <aarcange@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN2PR20CA0042.namprd20.prod.outlook.com
 (2603:10b6:208:235::11) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: c793a611-cac7-490b-2f13-08df54aa6e37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|6133799003|261009223027099003|921020|18002099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261026121527099003|261021123027099003|261102123227099003|261021135927099003|261022105027099003|261021121427099003|261022113327099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4K5yrWhYOeuUfUBLrM3lli4qwTPGxTW6pVPVCcvlIC672U8VVpvDxOwY/dL9t5sqVRJoiemwjS3VK+Nr6pjiyyLN4ds9ACzIJ8DdL7aLx9HXMsZYXkbyvPZSB2juN5d6WRfiC0S3Cl2RQ8+MOd2DpHl1DTbQaargGy55XOzaZDrtsHQMIZQRNVertzwH+9DBTrLWFVkbagimd4tUqnLL7Fco/fJJDsAp98yOpw9jve3k4RwUi6ivximwGIA2CV7tF6JKYMk6GnoEZ7pYrVPLyJ/QCenJM1N+c6w4SSYOd9ZkH5etMdhq6VRL0s3aaQPkIh61utBJ3uLMWF7Zv8IShxPev3dMUXmGbmN3ZM9L/UYorlg6wvq9yXNOhqT0jAwY/GdOIYsghrNrGdUTRbeFvCh/mA6ylmXM8iQNuJH9HDH+V5evPbfnx4/j3TK3wppHsz/Wpth8LOJeV0qlI/N/UwAAGHAswSRvfOlEiWFNSeAgrEnnDnPxUAyUjzfsurl2+0saqsHqDucdjr29g51kwMiq9LxAQKv0pkQkxmKUC+WPPoZPZe0vlurJxYR7QmoCXV9oxSAoazIqo4t+gT4uyxeiJGNdZ7BMlPHPOBXUVayrM0C++SOkq/vG3/xket+qIABrWgcyTb3PAxQPnsVPIi5T5yEfXBdrsgXzU+Iol/SKQ7pzPGkMs2ZUfzc9eiriO6Tw7WE+flyiqfL0yK6tdw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(6133799003)(261009223027099003)(921020)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261026121527099003)(261021123027099003)(261102123227099003)(261021135927099003)(261022105027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eEpTczllRGJoSkZnV25TTE45SEgwQWhZR242am9DVVBicFhmTnJPN25sRzg1?=
 =?utf-8?B?UUlpTU8xbkRQcjFmRDEvdkxjUGkyOVp1UWlzSktSbEdaWldSOVlNcWFob1pZ?=
 =?utf-8?B?ZUN2eEE0czN6NDFuSjc5TWMranVtcmdOQVBubHIrcnVXK1FDckEzYmo2K3Bv?=
 =?utf-8?B?UWRzZ3pDZlFTRFhSLzVXTTE5TC84K0QycjFIcitxSWZuUHlRTmVhRW9GMFlv?=
 =?utf-8?B?TEE3RmlYbUFiaWwvbXFMenhYOERFWGNvQzZ5anllKzdYQTdaTExsODlnajZ3?=
 =?utf-8?B?dFQ0eTI0V2dzY0Y5Y0llV0VEYmFUQ1c4bU03NjlpL3hZQVREM2FaOGJYRWR6?=
 =?utf-8?B?MFV3REh2Y1d0dDhwYm91V2pZTStPYzhUMG9iUnJNVGhmSHlRS1lWTlRJRW1a?=
 =?utf-8?B?ODJxd1ZvNGlMZ04xajV3YUYzRVdjQW1RbWhrdkdSbmRYTjQrdzJCUmNUcTVx?=
 =?utf-8?B?QVRBNXFEb29kK3JMOHBDZm1WVWUzT2pBS2hVdUJTUXIrY1JVVDN5dzJQem9P?=
 =?utf-8?B?L2J2ZkxFYW9NVGgzYlVuWEQ0Y2Z5TTl0VFJiSXhnc093aExQeTNSUkxNQjFD?=
 =?utf-8?B?Rkp4bnd4ZTh1Q2RnRmNzTE1xOHByQzZGMG9SbFNFeDN3R0s4K2NGUGFOaUJO?=
 =?utf-8?B?eUkrU081TWF1VVRBamFXbHlBZU5TZTZIS3ByaE5IUEV6OGozblNFMHNIVWVm?=
 =?utf-8?B?NjlQV3dRT1dqL25sRWQ4YkkrZFNuTGs0eERURVB1ZVRGVWp6SmJOUUdhL3A1?=
 =?utf-8?B?NGlwRkdrVTA4L2s4WVlyVXlvb2J5aERJa0p5NldrNHNjT1pXVWg2djBQdHp3?=
 =?utf-8?B?TVV0V01tcDNkSDVQZDVSanZUeXY5Zml2aXBiajgrbTRWZGNpaVV5Z1A3Rmx2?=
 =?utf-8?B?aUpudEF5Qld0ZDJqdytMSmMvUjhZcWtYcHhwSkxmR2hwWis3S0s5RkJTQ1Vu?=
 =?utf-8?B?bTZFYzJmY0tqSTFSOU9TMXVUejhFdnBUeGM3cTJFUHlEWjBkY2U3NzcvL0t0?=
 =?utf-8?B?Ry9OY3kwdElub0NoclE5WGJNTCs5UGtDVlZHME5SZENaQXlrMmpuRFZxbTVT?=
 =?utf-8?B?MmUzMEVxSmsyM2dKQUJvMW10aUxqa1AyZzRRNDcrN0VTNm1pbTZXa3VKS21r?=
 =?utf-8?B?V0RXZDNZRlFjQ3NCV3I5ZHVYRWRxTTl0QXpoZTFGZkg5bzVpMTB0OXNzbUZj?=
 =?utf-8?B?d1VSUlJ4b3ZTY3JjQ3dKdndyVWdXa2JTTmFFWWlqNzBVMldUU0lFZW44NmxK?=
 =?utf-8?B?NnZHYWJ6Mjd5SmgzVGs1M2hwdmQxNXNiWnA3Nm1kR2VqUFJraUgyUk5LWjhk?=
 =?utf-8?B?UDd5SndzWnRLanBwVzJFSE1WMncrTTliVW5mK1E0OUk3SzZ2eUM4cjZ6dEky?=
 =?utf-8?B?TjNrTXE2dEJ6NUg1VS9PNGMzZCtVZ0g4R01BSi9kb3BTMHppZ0NyTE1Pam9I?=
 =?utf-8?B?WXFQbXVjSVZFUHpjMVRFdmtqcUlwd09iaGFCMjRKWi9GNHpoS2IrWWVCTzhC?=
 =?utf-8?B?Rm9WaFM4dzJDY3p5bWkzblpkTGRYYXJmeUFSM3BuUVJUelVMeFlZL2Y2bjJ5?=
 =?utf-8?B?RjBGdGtobkxMdys3dlh2MkZBRGVZZzArVzZhR0J3VyswMVJqU0xSQmJDMXpD?=
 =?utf-8?B?Ynp6ZW54cm9tR1dCVWU1UkVKaGY1KzdNSTFCUFFUS0dGVFoyR3RFYkVXa2pj?=
 =?utf-8?B?UWkyS1psR2N2b0N3L2E0c2FKVmk1QnViSnV6am5uN1FpVXA3Ni9WRXphM3dS?=
 =?utf-8?B?Z0kzNWNyNENOeDY0MnR6RkVySk1IaXdvZ0ZnS3djR2t0UzIxak05NkNjcU54?=
 =?utf-8?B?MDlwVnROb0pjdW1IVXNONHRZQW1oK044LzFINjJ1MzlUbTVXd1V3UlBWM1Qy?=
 =?utf-8?B?UWE4ejVCSFJWLzZySHl1Qmp4TzY3b1lSOW1UZXk5bHFHRE50R1lOOXN5SlFv?=
 =?utf-8?B?WS8yVHFYWWFiNkxCU29FbjZoYjBiRTUxZGMyZEEzdDlHdGJoVDV6dll6MzBI?=
 =?utf-8?B?cmlQZUltY3RwT0VYU3d3YWljU1MxMy9RT0dwcVJ6Zm03a1EreStuZDlvUXI2?=
 =?utf-8?B?ZVhsV2xpSWhEeTV2aGltV29ja1ptWTdWUmRqRW5vejZJSW1rZ0dFbWFlaVNJ?=
 =?utf-8?B?dE1XRWVEVVF1eUE5RXhQN1d0dzJNbGY4UUowOU1rc3B5bDc5U1FESGpoNnhy?=
 =?utf-8?B?cWZLQ1cwVDdqWHpDQW8vL2pMUmI3a21WSzhVclBDU202K3ROQUIrOXFlSjdD?=
 =?utf-8?B?VlVDcVVOdlhXMlcwejhtK1duZnNtZUo5dWJHdlY4dE5zTUJ4TWFpcGlvWkE3?=
 =?utf-8?Q?PNT0OlNT4jTfevtvx4?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c793a611-cac7-490b-2f13-08df54aa6e37
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:28.1662
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lzR/uH4zaYmRYod11BVE/pe6gukvGzICbHWEjvSVkl8SFBp3qGT2tqggRk5PGesK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 can be picked up separately if more work is needed for the rest of
the patches.

For maintainers, Patch 7 and 9 use pmdp_invalidate() in place of PMD
clearing, so they need the arch fixes from Patch 2 to 6. It might be
better to get ack from arch maintainers for Patch 2 to 6 and merge the
series via mm tree.

Motivation
===

A bug was found in the PMD-level discard of lazyfree THPs [1]. The
proposed fix keeps the PMD invalidated with pmdp_invalidate() instead of
clearing it, but that does not work on every architecture:

1. riscv, LoongArch and s390 let GUP-fast follow an invalidated PMD;
2. powerpc/book3s64 page table check counts an invalidated PMD as mapped;
3. sparc64's thp_pte_count becomes unbalanced around pmdp_invalidate().

So the PMD-level discard was disabled instead [2]. This series fixes the
arch code and re-enables it.

The discard decides from the folio refcount, so GUP-fast must not take a
reference through an invalidated PMD, and arch accounting must stay
balanced when an invalidated PMD is set again or cleared.

Details
===
Patch 1 fixes set_pmd_migration_entry() when migrating a device private
folio. set_pmd_migration_entry() clears the device private PMD
unnecessarily and the transient none PMD can be skipped by a concurrent
zap. It can cause lost deposited page table, RSS stats mismatch, or data
loss.

Patches 2-6 fix the arch code, patch 7 from Kyle keeps the PMD invalidated
instead of cleared until the discard is committed, and patch 8 enables the
PMD-level discard again:

2. powerpc/book3s64: page table check counts an invalidated PMD as a live
   mapping, so setting it again or clearing it decrements the map count a
   second time and hits BUG_ON(). This is already reachable via mprotect(),
   and via MADV_COLD before v7.4, with CONFIG_PAGE_TABLE_CHECK.

3. riscv: an invalidated PMD still passes pmd_present() and the generic
   pmd_access_permitted(), so GUP-fast follows it. The generic helpers
   also let GUP-fast read execute-only entries and write shadow stack
   entries. Require _PAGE_PRESENT and _PAGE_READ in
   pte_access_permitted() and use it for PMDs and PUDs too. This patch
   was posted on its own [3] and has Cc: stable; it is carried here
   because the series depends on it.

4. LoongArch: an invalidated PMD passes the generic pmd_access_permitted()
   too. Add a pmd_access_permitted() that requires _PAGE_PRESENT.

5. s390: _SEGMENT_ENTRY_INVALID also marks an old PMD, so GUP-fast follows
   an invalidated PMD. Always clear _SEGMENT_ENTRY_READ in
   pmdp_invalidate(), which makes it pmd_protnone(), so GUP-fast rejects
   it.

6. sparc64: pmdp_invalidate() decrements thp_pte_count assuming a THP
   split follows, so setting the PMD again loses a count. Move the
   decrement to pmd_set(), which THP split uses to replace the huge PMD
   with a page table, and initialize the split's on-stack _pmd to none.

7. mm/huge_memory: use pmdp_invalidate() in the discard, so munmap() and
   mremap() wait on the PMD lock instead of skipping a none PMD.

8. mm/rmap: discard lazyfree THPs at PMD level again.

Patch 9 fixes a similar transient none PMD issue using pmdp_invalidate() in
UFFDIO_MOVE.

Patch 10 adds a helper for the pmdp_invalidate() + smp_mb() pair used by
patches 7 and 9.

Note
===

1. x86, arm64 and powerpc already make GUP-fast reject an invalidated PMD,
   and sparc64 has no GUP-fast. 32-bit MIPS would not reject it, but it
   cannot have THP: _PAGE_HUGE makes PFN_PTE_SHIFT exceed PAGE_SHIFT, so
   the BUILD_BUG_ON() in arch_mm_preinit() fires, which is why Ingenic
   dropped huge pages in commit 69b686ddd579 ("MIPS: ingenic: Remove
   CPU_SUPPORTS_HUGEPAGES").

2. A follow-up patch to remove on-stack _pmd in PMD split code can get rid
   of the for-sparc64 _pmd initialization code.

3. LLMs (claude and codex) were used during patch development.

Link: https://lore.kernel.org/all/20261009165214.40212-2-kylebot@openai.com/ [1]
Link: https://lore.kernel.org/all/20261012-lazyfree-stable-fix-v2-1-6387d6e30063@nvidia.com/ [2]
Link: https://lore.kernel.org/all/20261015-riscv-gup-read-fix-v1-1-8cf7f2504029@nvidia.com/ [3]

Signed-off-by: Zi Yan <ziy@nvidia.com>
---
Changes in v3:
- Patch 1: "a concurrent zap or mremap" in the commit message (Lance).
- Patch 2: also list move_huge_pmd() in the pmdp_huge_get_and_clear()
  comment.
- Patch 4: added Fixes: ddc1729b07cc (Sashiko).
- Patch 7: call flush_cache_range() before pmdp_invalidate(), as the PTE
  path and set_pmd_migration_entry() do (Sashiko, Lance); say in the
  commit message that the PMD-level discard is currently disabled
  (Sashiko); "paired with try_grab_folio_fast()" in the barrier comment
  (Lorenzo).
- Patch 8: cite commit 984c0700854e (Liam).
- Patch 9: reworded the comments as suggested by Lorenzo.
- Patch 10: new. Add pmdp_invalidate_sync_gup_fast() for the
  pmdp_invalidate() + smp_mb() pair in patches 7 and 9 (Lance).
- Link to v2: https://patch.msgid.link/20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com

Changes in v2:
- Patch 1: new. Do not clear a device private PMD in
  set_pmd_migration_entry(), since a concurrent zap can skip the
  transient none PMD.
- Patch 2: cite riscv commit bdda2887cbf39 instead of its subject; added
  Usama's Acked-by.
- Patch 3: replaced "riscv: mm: don't let GUP-fast follow invalidated THP
  PMDs" with the standalone "riscv: mm: don't let GUP-fast follow entries
  without _PAGE_READ" [3], which also rejects execute-only and shadow
  stack entries (Sashiko); added Jisheng's Reviewed-by.
- Patch 4: revised the commit message.
- Patch 5: revised the commit message.
- Patch 6: move the decrement to pmd_set() instead of counting only valid
  huge PMDs: _PAGE_VALID is also the referenced bit (_PAGE_R), so v1
  dropped old THPs from the count.
- Patch 7: dropped the dependency note.
- Patch 8: call update_hiwater_rss() before the PMD-level discard, as the
  PTE path does (Sashiko).
- Patch 9: new. Use pmdp_invalidate() instead of clearing the PMD in
  UFFDIO_MOVE.
- Dropped the Assisted-by tags; Claude and Codex were used to analyze the
  code and review the patches.
- Link to v1: https://patch.msgid.link/20261015-anon_vma_uaf_fix-v1-0-7b977303b42b@nvidia.com

---
Kyle Zeng (1):
      mm/huge_memory: avoid transient none PMDs during lazyfree reclaim

Zi Yan (9):
      mm/migrate: do not clear device private entry in set_pmd_migration_entry()
      powerpc/book3s64/mm: don't count invalidated PMDs in page table check
      riscv: mm: don't let GUP-fast follow entries without _PAGE_READ
      LoongArch: mm: don't let GUP-fast follow invalidated THP PMDs
      s390/mm: always clear _SEGMENT_ENTRY_READ in pmdp_invalidate()
      sparc64: mm: fix thp_pte_count accounting around pmdp_invalidate()
      mm/rmap: re-enable discarding lazyfree THPs at PMD level
      userfaultfd: avoid transient none PMDs during UFFDIO_MOVE
      mm/huge_memory: add a helper to invalidate a PMD and sync with GUP-fast

 arch/loongarch/include/asm/pgtable.h         |  6 ++++
 arch/powerpc/include/asm/book3s/64/pgtable.h |  6 ++--
 arch/riscv/include/asm/pgtable.h             | 27 ++++++++++++++
 arch/s390/include/asm/pgtable.h              |  8 +++--
 arch/sparc/include/asm/pgtable_64.h          |  7 ++++
 arch/sparc/mm/tlb.c                          | 27 +++++++-------
 mm/huge_memory.c                             | 53 +++++++++++++++++++++-------
 mm/rmap.c                                    | 13 +++++++
 8 files changed, 118 insertions(+), 29 deletions(-)
---
base-commit: c6952260203fadee8e9f96c3f999f03b301d6f6d
change-id: 20261007-anon_vma_uaf_fix-e7accd1d2ee1

Best regards,
--  
Yan, Zi


