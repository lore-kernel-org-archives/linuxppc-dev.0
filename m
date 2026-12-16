Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F6C606AC6D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oykYzvkT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqPxg3MySz3byt;
	Thu, 17 Dec 2026 07:03:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c007::2" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797451431;
	cv=pass; b=D25xo3SaNUtgAUj8qsAE/TsSq/jnTO0o5EM9+mzkssKoD0JUog5RDOzNtuVQ8k1Spy81OglJtcEJWIS90q2V6JiHqQCjFt/NiY/kDlr0c6cYw2QKq9t0QRAAwrszlHKQ7ODu1x2SxcZ+GmnERgp3bDOknP33gNWxoEnWXNURz7d8kHyjFEAfoNbjno6mTkNjkIXx8rEhJLo5Qk6WtMHWzFs/CPyq+sro4Q/+dCTQRBdAIlj3Zah9d9N0pVl9INAPQzkNYr8aRA+cwJU1ARTiduHPKD0mlyAxmS7868H/Ed9i3xCtT9Zl0BR2i/JnYlFLpulbeOY9nh4FDtkFPs/vlQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797451431; c=relaxed/relaxed;
	bh=Kd5/32R7papKRCHaS8BxRv4DPDKgb0dQ4fb7gHtDBfY=;
	h=From:Date:Subject:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:MIME-Version; b=Xc3vkSDT5RF9GjosShTXC3GBQoNObZJur5L9ANSWm+urglJMPbz374O36N+0yc5+0U3PeCQrZvDTk5/kQ8MLlu32e9wNXy2f291wUgMoXG/9dBVbd5KW7Iv8rYrPfrX3sDaAY+R0RwMAfCv2RScZwE5G4u8DoxkdsimoH0G8SJArHNUmiauNZVL0kkDNwsi5e0urZfhbPKNkOYEYRxBUwU+1d61BDrujo5XO8tw4IUWCuG21Npuv33jOLkObINb2FeVo7dc12RaqQdOygYc2ZlK7Z3y1+GKbFFxGAEQcEsgvdr1HKcCMZsMM/62OazyQtoCWeiE9MDrt6JEFztIW7w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oykYzvkT; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c007::2; helo=mw6pr02cu001.outbound.protection.outlook.com; envelope-from=ziy@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oykYzvkT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c007::2; helo=mw6pr02cu001.outbound.protection.outlook.com; envelope-from=ziy@nvidia.com; receiver=lists.ozlabs.org)
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azlp170120002.outbound.protection.outlook.com [IPv6:2a01:111:f403:c007::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqPxf46zgz3bwJ
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 07:03:50 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lv0XeqTOjev9SZqQuxhsd9HGF36kiEPGf+EjAPqtqpxbfhErPAa2AYzjw0WvHfrFnyLKedm5H7iqwPt1ntwXd4SNAGWDd/4Lhz70whZTyHS1oCKYkfjVpVw6hSiuncBYT2US1U6STU3Va5NDfO6HjmkA7ZAc/3fN+0yGrYGQxogX2t+1+5Z7KCASH8De1wmR1Pl4Vge1uX7rJJTSPpHznAYtVLBpg1gaW52ZKZ9UYXN9+ZfLPe+aYjs8+kCLd+HprtKGhC2ln8foTWC2/D0FeS4MKUhFvIQi+72W2+qfvlTTqVODMrOkjIPR3lrYZZQC/VLcHBJzRJCxX5+YlmcbmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kd5/32R7papKRCHaS8BxRv4DPDKgb0dQ4fb7gHtDBfY=;
 b=CrgICh5PzDvbsv3yfdRLFKiOqYOJk0kkij0VMvfJuXhIbTPbA/rbY+ZTe3bEEVat8a2Sxe8u36bG2HsbjxfH/kd8ONYeoV5KxRrRZkeYUQ5v8TPxPvi70HGV3p124e+2w4nxmNoDAXouVQSsmj4TWsBhR7Q1tU0F4c8FF0ncel1RCjQBhkSO37JpF72/GZKPImcaTiqb69E6WEWCaF9oYQL7klxQnIoV7lfO7QgeK2Am94iVW1Z2ILvUXLCV6uUivZ9DphXmSlWATPLAhNTNFQlg8qfkKHraSbuZ25IRKEIsyRaHQsZ6aL98lDbJQEg1RkoGLMLLj18DnPVGLo4/+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kd5/32R7papKRCHaS8BxRv4DPDKgb0dQ4fb7gHtDBfY=;
 b=oykYzvkTacQ60++ySQTdvwhDRNO7x/0X9UV5W8Ml8ZsY/KpnshR2Pdy0iyK8gJdz26uLwqSfq9K2zqFZvSG1St2amMraNIFG8Nb3IjvyUdpJSWs6l9rVN8qIGWzipFCE95UuS38otc5a11ZsWd2Nj8CVLxf/qiEkaGjS+XOOC8knbkcDMB+qO/DVAc90Xy++aPu43y112kZNx7x46S6BBjypN8geLMgWTQe3RqgPz1qN4XWX2by31xvzOjpGYYPZduDDJtF+GXL4346Mk7mDv9WSkimTITUN45XiDF7u1EIpcfwqM/oG42Vhkb9AEmXfcnSyw+uQh86jfmpto50MuQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:17 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:17 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:57 -0500
Subject: [PATCH for 7.6 06/26] drm/nouveau: allocate folio instead of page
 when order is 0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-6-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Lyude Paul <lyude.paul@maintainer.cc>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BN9PR03CA0412.namprd03.prod.outlook.com
 (2603:10b6:408:111::27) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: d8189fc4-94c5-4bea-8cfb-08df5baf9f1a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|261026121527099003|10067099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261009221727099003|261009223027099003|261009221227099003|261009223327099003|261009220027099003|261026140227099003|261028144727099003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	wtatxzAjXMU5LpZ5WFSF2Y9HPd7StNlWSmaP4foet3GcyvJMNWUiZsYlShtnggTO8boAe6W2YcJVNAC8dyRpUbfqf88UyHekMD3OMSVk4O1fCpBU0JJj6CkLDcy89hUULqB0UwMJ/pgLtcB5F9PoBHRKoSgQTbGlh2cEUyDKg+D3Y+QPuvKzm93cBa9JaImHHjaeLa2Ffp3GwmlYey2DFxUz5Clgpo47EuH3ZqMqfKlVfebjNxJuR3BJeLLE+Dq49D9mOpphaYItDl8KLUFL4qL905NldZ3sR9pdMvlYMo7NGZFiXgNoy01SNRJc+k5+OOEn7a8hDUSYTmngPsZZs33TR682PO+/xnDrnrSYGcF92F03EroRQjzQ3fggqOEWyXszI/OQS7/pGVxY3FzgBA9a4FTbQ2m1Oez9ltiS4QG5Mm6FzHvTbYHsfmCqwi/b5KAgo+btWReG3KQZaS+NMttPv+FTOLQYqUK929DmC175LbBvQbkigwDHnskapBQwylFDuXTXojWSxcw/5FLygJKzj3SW7yr8czOrbRJpPmfiTc5MpctMRWBXfbwwzdmlyd46KxF0Wkm6smVKt0zc+0tNv/tMOoy8SQmoS4Ia96Cwp7ffIokUjNvsg8zCLgRy7hCJjHgIJ/q74JMHAHidtIvpKgrlasuS31WcU+Zu1RE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009223327099003)(261009220027099003)(261026140227099003)(261028144727099003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QXNkckpmM1QrYTMrWnNkc2gySnFuelVuQTFxSll6NHZCRUg2LzJUa1ZXWEE5?=
 =?utf-8?B?RjZkSk42TlhRd09kM3diMTBtTUlpYlBuZUV2eXRsbW1Cc1ZlSS9VV1g5YWZk?=
 =?utf-8?B?bS9ONWJndlhBZC9ZQWo0d2U3eDNETHZyU2F2eFBwM3VwQWQ1ZXcxaUs2K0l5?=
 =?utf-8?B?bUR2WWlDVVZHTGhFOWg4RlMycElmV29ZalU4WUw5M0ppT1pZWTVVSy9zdUJJ?=
 =?utf-8?B?UzVJTEdsUXVBdVpxMTFGN01Qd1NIVHdqemRQWDJMKzhNOStjL3N2RVFWbitv?=
 =?utf-8?B?UTF1a0JnRmUrUzcxMFJNNUZBUlR4Q0hXS1o0Tm5lY0hkVkl0NVpDSVRPUjNG?=
 =?utf-8?B?L0pRWmtkSEV3UTFvRWFRdXZab1JHYm10UnZLY2F1L1ZEUStZQWVXN1VxWkYw?=
 =?utf-8?B?RDdaZXUwdUE3R1dzY3daQ2FET0hzUmtUNDFtbUw3cjNQT1pDZ28wQU82VG9h?=
 =?utf-8?B?ODAwWGdhdi9IOFBjcnZ4dHo5ZFBaS0U2QlNBTmJITklQL0VYYzFJdEkrYVVy?=
 =?utf-8?B?aDVnZEoza0syQTFOQm5lYlRGaVdTVXdpRlhNSE03ZmhhLzUwcTRLVklZamVR?=
 =?utf-8?B?NXloUmJzSUpvTllzNlNPeXE4MThmWWhOd2ZBTkV3WHJua2hlYTNFMllEdCtm?=
 =?utf-8?B?Z0lPY0ExZmprWDQxK1ZyQ2FjWjdsTEFPYVJ5UXVBTnZaMytCbTRyaExKWXFk?=
 =?utf-8?B?OFU1dHpBK1FIRmsxLzQ2WjRDQSs4UnJRMURPVFF6RUtjVkZXajRsdDhDL0xC?=
 =?utf-8?B?allMYnRrNk9KSU10MlFXUEREQVcyU1hoOHdGb2hWZ2ZLZnVNekdqa2ZFakFX?=
 =?utf-8?B?MXowZXNPaDNLRnVXcFY1eWQzMlA4a2orRkREQktNMEU5eW5iU0xmN092bFZN?=
 =?utf-8?B?cm1Ia3pqZHZ3bGhFa2pwUFBqUFJscTB1dTFEVFl1RUc5YjhIaVRaNUJ2OHlU?=
 =?utf-8?B?YmRENmZTektrMWhSdURRbmZtbExOQnVFaEZNT2JoV3AzWU5wTzJhWm14dTJK?=
 =?utf-8?B?a2I3TmlwNGZ4dVY3VHRKeVh3NjNQdVRVWmwveUVKdEVZekl6dFJtdnhtWktO?=
 =?utf-8?B?V2dOalc0RnkxdHRDR2d0WmppVEs1OGU1eVY5MXE0M09FbkxNTVh4VmJySEpJ?=
 =?utf-8?B?WmMxNUZMeE5hSUh6VDNGMnMvYzVEdHoyYjRxOHRYSWdEMDJNczVrRWhWUnJ0?=
 =?utf-8?B?a0I3UitRdmpyakFJQlF4alJjbGxlTHUrazAyZXlkZmJPUkpnaXBwYnNzUmtw?=
 =?utf-8?B?YU1HdnJiUXh2NSt0T2d5U3I5T0YyZnVneEhLbmdhN0VmYUJ3TC93US9EL2tY?=
 =?utf-8?B?aHFlNXpVTS9zTUcwQWdXM2piTjhGRXI5VjB0TmllUWxEaXRDWnU0dVQ1TmJx?=
 =?utf-8?B?L1NMNjRJSVVBMXFJMVJxSDVxS25xR3owbmw4VVZqWW54L3ZFc2JFeEg0UDlE?=
 =?utf-8?B?ZWpVS3pSbmZVbTUwc0dJZW5SbzdQcmpBbFloaitLZEoyRUFvVk9YSDVrZjhq?=
 =?utf-8?B?MGNkRUhJeStHVmRBckhhbFpoaFB1Nzk1NmlwMlVnUVdZVnlXUVR2Q2VISnNK?=
 =?utf-8?B?bDhXRUx5R1JhRzN2U0lZTFBBZllPWGZCVEhmTHhMMTg1NHhVYm93MUNqMVNK?=
 =?utf-8?B?ZWRmdjFaRktkd1hmcFdDRkgrb2diZnlHOFdaQWorWi8zU0hGWjUyWlI4YkE5?=
 =?utf-8?B?VFFmQy85TDIxYWs2MXBuSUNjRmNjZXJGaHI2VnlmNVN3b3NGNEU5Z205Y1ZV?=
 =?utf-8?B?WDlJUWJqcTZiNCtlS09VTXdGQmJVMXJBUlVQN0I5TVpHTUd5dGN4Z1JKQmRC?=
 =?utf-8?B?VlZ0SUdIRW53TXBSTWJVdmRibWZJbnl1WStQSkgvUXJPczhVWGlBWEFOWWpI?=
 =?utf-8?B?aUdGRTBDblozZFZxMFBUUFRLOWxWbzlWMGQxOG54VUNSWFpSSWMxaVU1MjIw?=
 =?utf-8?B?NFV2YjhENUYyTW5GQ3JyRHZrcDhVanBiWmM3ZlZncTlFWGdYWTEzTmpGK1JD?=
 =?utf-8?B?YzY5WHZwQmFFNUtaOUNjV3d1SUhSUGlWOEYyeHYyMFdyQ2ZkeU5jT2w0a3VZ?=
 =?utf-8?B?bG10dlU0ZHROaXI2V0l5VWJQbHc3OGhnMzUyOHJqTTN6UTI2aUo1eDVrTDN0?=
 =?utf-8?B?SjhkMnJTeER1N0dDUFEzNDdjNThISHZuVEF1STVpY0FWOGd4YndBQVRSbDMw?=
 =?utf-8?B?bkpiQmtrcGwzbDZvMlQxM1VFTVdiT2EwV2FYQkN0MlkyRHRqaVhaaGdTek5Q?=
 =?utf-8?B?enFEbUxuQk9Ea3IvOWtIMHJzeUtldUJKbUFJS2ZZc1NkN1NoZFlwdUYybW9B?=
 =?utf-8?Q?TXQsnqrk3UkUiaGOw1?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8189fc4-94c5-4bea-8cfb-08df5baf9f1a
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:16.0269
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lZuy2aLc23pELXHCFJaTIy7SLPFAMWz1N4KYV6kfBBe6IMkYz+S/yUI89gamOK8c
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Match high order allocations.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Lyude Paul <lyude@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
Cc: nouveau@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
---
 drivers/gpu/drm/nouveau/nouveau_dmem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index eacac80558344..9d57143d27e5a 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -517,7 +517,7 @@ nouveau_dmem_evict_chunk(struct nouveau_dmem_chunk *chunk)
 				 * is nothing sensible we can do if we can't copy the
 				 * data back.
 				 */
-				dpage = alloc_page(GFP_HIGHUSER | __GFP_NOFAIL);
+				dpage = folio_page(folio_alloc(GFP_HIGHUSER | __GFP_NOFAIL, 0), 0);
 			}
 
 			dst_pfns[i] = migrate_pfn(page_to_pfn(dpage));

-- 
2.53.0


