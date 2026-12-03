Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD597606A322
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 20:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=n599cFz2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgR091SJzz2xLs;
	Fri, 04 Dec 2026 07:23:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c001::5" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796329401;
	cv=pass; b=bjmcvUAdjJqP2MwJrRxLPPXJZLOgd9Zmtl7u6iQdq3CdA4yQGNnS3rllpIwW9E5aIddUXZqQNbF9BY7ln13bhCVWISw1qqUvcY9GrjpefJdTD69mvYMUjT4x24WuYiFOTqRyrHXK+c74xivXb7x2/v1jh1rQ08kArR2k7EulFVtA11LHe2YkS+mpn/NYyPq7ylorvPrRzTj2LoFKW+SNsO+cNWgH3jihqLuH4JjG0XTWnKjRSe4lDfUGoPKwTZR4M1SM1NLGi+RN6TRT1qg3t2tFlcz3QYZgmKtMvM1W8PBjVGn6lRo0acBaimOTNVnfwcWm/tnONTnLbj0Hws5RPg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796329401; c=relaxed/relaxed;
	bh=QachcZsPrOaAZa5u8FV2Sg87QjEbsbkjM1/ME5kggTY=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=Pu9Bkcvti2bL08DMp4Bq9dSODG2I8dE0o0K6pu0cQ7IAyatdBcaV1dUi+Ywb8erBznsVZN9bR/Ix3roJvnyp1qyVuLflMc6oP0bgAqKp/3ybE2Zk76+WJh+0INWCNfLik5tbM4qwzhnjtx/PZonkBy4mv3NzH6eIIRQAcWlX6LwM8aHXbXpyQX4w6kRxGBSm/7QT4lgVJ4bZtyCi8g6NMzkO8zp/yh5QGbpB44JvKNaKBnmRDaSckQSPErNde7Jz6SKdWzTgGbcCXOxvDW8HpmR7gIgog7H5YZF3OI76ebMT4WDzjUrU6jsDCr8LD8uqqSKR4CAb7DvBS28M8Yw2KA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=n599cFz2; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c001::5; helo=byapr05cu005.outbound.protection.outlook.com; envelope-from=mario.limonciello@amd.com; receiver=lists.ozlabs.org) smtp.mailfrom=amd.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=n599cFz2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amd.com (client-ip=2a01:111:f403:c001::5; helo=byapr05cu005.outbound.protection.outlook.com; envelope-from=mario.limonciello@amd.com; receiver=lists.ozlabs.org)
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazlp170100005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c001::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgR073ZyJz2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 07:23:18 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B7zQiGM1IkzeKCh59H+MY4z8az67zUJWsLA0HwKI790NlegjBbs3+8IDZINSXkDAEryhvRVe4ZjL6cR5EqJSwWzAxM0ptHrfpTN+y65NCPGGE4+3RBdKwBIjFHsni3c6kQE42tuSknuo63sdmHlvBegPu4STy5J7JxhJgKPsC9frjT+NLawD0MUwBUvk+wcTxZAb/CXqNunJNYvgDxzMXNIHt8hkKIYV/g2g2AMKd1evraeEbmoSUNeaQ2lkq29K6M56fvejIiJI26UpDmU5FfBIMHnbJ2pj0J7CEhNduVGo0Zte8Wdp8+yQR8jlsG27VKYbbtVDFT3k34bT8/lQxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QachcZsPrOaAZa5u8FV2Sg87QjEbsbkjM1/ME5kggTY=;
 b=rw7JauxEV05PVwnsmtZSsiiAMfeXdFjjnJo/i0tl9KENTM9VyadSQFNiYpQ/EwoNv3NjFpV9pacogvi6GnmijfivOOqM5v3JM4lJeft5r+Ix2zPMW3QtvZDDUFCnD2Zxvtoa2TruMirRecRlJcwseSpKDhkvkNsSswzs4jIdQAxDb5e9x6JGE98THuMRYphCPNND7i+sCy3Z12jlVz4AJ6MFvHDkhYCQFF1Jzntpsx+QBv+A+rrvj+pP4c9GD2Xm5J1K71M/saLYP1ndExiSiG2ltTe/qxj3+m0E5fHUcZ+VOAjN04Rqgl3RIeM7IM/XRiNCEIlyCbotZ4ckt8BukQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QachcZsPrOaAZa5u8FV2Sg87QjEbsbkjM1/ME5kggTY=;
 b=n599cFz2Gto+brYBPC3s9dYZ9+2Z++tINF19FiRGOXNg95GcXIzbVP/c+r6qrvZgToz79X927NY4TRQfUWO7ejAh/e5O0FMZF9PQll7gPJcCvfTu9zY7ImbmdRwvwvxxKy1UNhuSBGjyxuAnKNq2bxxXWHjNjr3X9mpcGUBbPY8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by DS5PPFE52C859EE.namprd12.prod.outlook.com (2603:10b6:f:fc00::666) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 20:22:44 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 20:22:44 +0000
Message-ID: <d8814e4b-6a85-4b7b-9b53-736103234e80@amd.com>
Date: Thu, 3 Dec 2026 14:22:41 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/DPC: Use DPC if platform grants DPC control but not
 AER control
Content-Language: en-US
To: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>,
 Oliver O'Halloran <oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org
References: <20261203-superm1-pci-dpc-v1-1-6e5dcd5b5fe9@amd.com>
 <baa5733f-ceaf-4478-ae28-41b78ff93f34@linux.intel.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <baa5733f-ceaf-4478-ae28-41b78ff93f34@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR16CA0011.namprd16.prod.outlook.com
 (2603:10b6:610:50::21) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|DS5PPFE52C859EE:EE_
X-MS-Office365-Filtering-Correlation-Id: 579fa341-f946-4b56-9982-08df517b3009
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022075727099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|11063799006|5023799004|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	lVTZ59kZu/ZklLDmTzwqEtCNKONL9RJ1fkWp+p3MoLYwM7aBatGZQIyiambEzE1LdxaXqgMkSm/TWpMECVj+/bpobcQsKHTyD/gfJqP34BdeJh+hfPs/Y96VC2pCCUTxAtc2s8hdUVVd75rKYolcLOn0kz0+/s7VrsO47uov7yybDq6sHGKX5lUO37KHJKce7AbkKCYJtUK/Dj9E7+k6vNMGi+wWPOfRHVFvt+jbfpo1EC1q2yioRscZ0fO4BwkRy3hcEZx0twLGeFggfJQI672vVBhRfvLO6TPm3xBJ25ruA7HMgHj3/I1GJ7bUIfSMhyRdGOFLVgFrbF/8/Jt5K7+z/O6c4wAhXegI7BAf481Xgl2pVjIBz9Fno0b9rMEIca0FHELwUt48H1rAVhTvNEPm7XU92rckLNUsRkvP2DBsuhnrWdE5dpilq0A3Y6SGTkHVjmNSM4mC6glfkmUkxHYwh2U5gzYiX9Fz6vpcMpi+rpzBO7xscryG5ddLsAmrM4Nu2xFK85mjayJAc1OEnPUxI5iZbbuh/zp1f2TGxBUjw1kuWsKIyKsV3PNlYqnV3iMXBDI/HySxjhF9gOx7SUvRhVSUOidiS0KbVH+UEboMRRAjxbV0RqKB+OZYyuGA
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c0cySEk4T2V3ci9rSlh3SklDSkpJcE42ZWM0SUJSNFhSU20xOUlYNk9nQmds?=
 =?utf-8?B?R3lBYVJWcXc3MHBHRS9mTENaWVMwU3dxRm9oVnR2Q3dFMVByeVNmdm9Mcjdi?=
 =?utf-8?B?a21vUFBiUmxUanpyWHlQaGhpZlRRNGE1WGhMQmN0aWZiaUpSdUtFeWkxZHVJ?=
 =?utf-8?B?OWZnd1FBZG1zak43WUt4TmU1cXpCc2wra0IvZHJYbG5ucXFHbzNpRkVwNHRN?=
 =?utf-8?B?dGJDZW5MWEYwdE1LU01LNVA2Q0hlRmk0MllOMTI1c3ZWQnlRMUlTSGRyTnk0?=
 =?utf-8?B?cERMQm1HTFhwSnlkVWRaRnpvUU41OWdmUFlLSkdBU3d4ZGNEaWN0TzMrMElv?=
 =?utf-8?B?U3hOQXF3WUY3MHhYV0R4bnUwUGR3cS9VMFBxSFd3VVZwM3dhZWxxRXJZN1Zm?=
 =?utf-8?B?aHEwZTZNeEhkd1pDM3E4YTZLRVo2R1Q5aE00MVpmOERhcXUxTFYvUzBvUE52?=
 =?utf-8?B?WHNvTmJJMW0xekJkL1p3MGNNaTk0NDhFMDNaelYyRThCVmdQS0xlWWtXNjhW?=
 =?utf-8?B?d3I5YVNxN01YM3ZLUWd4YVJLZHhoZ0s2VmxFRWhicmNiQ1gvV1dBL2lXN0lo?=
 =?utf-8?B?b3pRT1gwUis3emp5QmZ3YVd1RUhnU1YvWWtUTktjcGtJUVViaWV3U1BHY3h2?=
 =?utf-8?B?NTFVRy9VeUduM0Zmbi92TG16TndOa1lsbGtIejVpY1RZQWpzUjc5T04zR0NS?=
 =?utf-8?B?aHZZaFNDREg1UGhIWHZZV29RbmcyWUJMOUJ2RE81UXVOVGthbWphSmtNVmdI?=
 =?utf-8?B?a0s4QjhUNHlWUmw3aDBzZzFrbldRN1dheENnakxHWG52S2ZDb2I2MHNqcHVZ?=
 =?utf-8?B?NU5CMlRSTzJINGZNWnd3Y042SVg2UHBFQk5icXJQMnYvR29jZ3p2aUtKc252?=
 =?utf-8?B?d1p5bHZSL1NTMXFQdFlKd2VBa0RheXNrZ1NMS3k3TS9GalMxaWVhUHk1dTQ5?=
 =?utf-8?B?K0tJUVlUM1poN3BJeUQ5STJ1Z20wUDZYR3p5NU0vczh6MWZCMXF5Qlp5NXY1?=
 =?utf-8?B?MHVhVXpDV2xUWE5FcWJTb2dTbUlNeTJsSzA2VGV5NWxJZkplMXRRY2puVml4?=
 =?utf-8?B?djNWWlBqSHlhYnFMSmtzTXVBb1lWV3ZZdE90Z1A0RDZuYnBXaUZIOW9iL2Rh?=
 =?utf-8?B?YzNRTVlsVjREaVVnMERyR2REZmp0Nmx4YzVsWnRwZFcwaHBoZXRqUFJQYlVI?=
 =?utf-8?B?UzFvUUcyUVJobG5KYThZT21LbUw2UWZ2YUhFRW9lT1NwdVc3aTVSUkRDcmVG?=
 =?utf-8?B?QmJsdlVOSDRvRXVPZTd6YjBrUmVIdzRUWTZkMnZCVytKc1ZqbDI4MnFSUS9L?=
 =?utf-8?B?amQxU3dmMkJwdGZzREtUS3Azekp5UmtwQWRuZ2JLd3FHQnpaME5XS01YM0xN?=
 =?utf-8?B?YStGaUJHdkNUWGpkRC9Qb2wvMkVLQ2ZmRm9TQ0xGYnhNb1ZHNmt2SDFGd1l0?=
 =?utf-8?B?NUtVUGlUUW9VZVdSL2ZVKytxMThFVGZQRy91TVVlcDdzcENobU1zRkFacGR5?=
 =?utf-8?B?elJBTW9TM2tQVE9SeHVrV3plSXNjb1orenVSRDFCL1JPY1VjM1F0dkFvdWN1?=
 =?utf-8?B?ZXZpczdORGFGbHNKeERkR3pLR0dkOUgzVzFCZ0JBckFzZmo0UzBPQnV0L2o4?=
 =?utf-8?B?R2xad3FrZDBWdjEwblo3UkJJWWtZOFh1bGdybXJmQjg3T2o4UUNoOHE2WTlh?=
 =?utf-8?B?c2paK01pRUkyVnVWcFB6K3c3N29pcGRoZ2J1bi9kWVlwNCtSMVlwbXl5cCtG?=
 =?utf-8?B?UEd0YjJ1VUFOb0ZweDN0YzRSYnFCM1pWWnY3TTBwMUNZV2tvYnNZNzNUOFlH?=
 =?utf-8?B?RnFtUi94Y0hmYTBtSUJDMXptR2tKT3V2NUEvQWp0VWMyNFI0WVc5L2VWMWow?=
 =?utf-8?B?djQwY0RvVVpPdFR6Z0tjMDhyU0NXdU5RT1loSVhDeGkydmcvdHZjMVFRSTUy?=
 =?utf-8?B?RTc1S1hGNWpBZzM4YUZNV0pyWUhsZ3VPbk1rY3hidkdwN2ZidFF2dXZWVkl1?=
 =?utf-8?B?THpERjJBa2hQV05oNk9vQS9sYjM3eko2cTU2SXV5bjFuNkcyL3BxcUJnWEw2?=
 =?utf-8?B?Ykg0Rm5PZytCVE9KbHJLZXBhNCtTUE9FeFBXa3VrczNiWlZ0Qy90dFYvZytC?=
 =?utf-8?B?M1Bxd0VuQzE3c0JFdUxGcHVmYmZiU1gzeW9FQmdXdjBLanp0ZWlFU0QrcjVH?=
 =?utf-8?B?Y04zampHVG4yMnU1ZEtHWi8wUTI2NGc0REdyR3JWWkJzTzkwUFBhREVJclls?=
 =?utf-8?B?V2xibUFCZnQxV0hBSzgrWllHNm1YWWxscm8wUDV1Z2FHQ09rM01HOEljSUFI?=
 =?utf-8?B?UUV0L28vd0I3VnU1cFA4WWhRczFHTlczMVJnUTFtbzg0K215RmU0QT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 579fa341-f946-4b56-9982-08df517b3009
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:22:44.1422
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kKLRYROxl8YusOh8Wr+SoaO88scvp3t7vOrUu/zpJiPOGnAUKAof6N1yEokRbhDfeK0X/GaT1BQmVsmnIjfObg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPFE52C859EE
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 13:01, Kuppuswamy Sathyanarayanan wrote:
> Hi,
> 
> On 12/3/26 10:49, Mario Limonciello wrote:
>> PCIe r7.0, sec 6.2.11, "Implementation Note: Determination of DPC Control",
>> recommends that operating systems link control of DPC to control of AER.
>> Accordingly, since commit eed85ff4c0da ("PCI/DPC: Enable DPC only if AER
>> is available"), the DPC driver only binds to a Port if the OS controls AER
>> or the user specified "pcie_ports=dpc-native".
>>
>> At the time, Linux did not negotiate DPC control with the platform at all.
>> Commit ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR)
>> support") added a request for DPC control via _OSC, independent of AER
>> control, and recorded the result in host->native_dpc.  But it didn't
>> update portdrv or the DPC driver to use host->native_dpc, so if the
>> platform grants DPC control while retaining AER control, we own DPC but
>> never use it.  Nobody enables DPC, and errors below the Port are not
>> contained.
>>
>> Some platforms grant DPC control without AER control and have no HEST or
>> other firmware-first error handling, e.g.:
>>
>>    acpi PNP0A08:00: _OSC: platform does not support [SHPCHotplug AER]
>>    acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug PME PCIeCapability LTR DPC]
>>    acpi PNP0A08:00: OS native features: SHPCHotplug- PCIeHotplug+ PME+ AER- DPC+ LTR+
>>
>> Treat a platform grant of DPC control like "pcie_ports=dpc-native" and use
>> DPC if host->native_dpc is set, even if the OS doesn't control AER.
> 
> 
> pci/next already does this with two commits from this series:
> 
>    https://lore.kernel.org/r/20261118181718.3907441-1-sathyanarayanan.kuppuswamy@linux.intel.com/
> 
>    db6bf75c52c3 ("PCI/DPC: Reinstate support for AER-incapable ports")
>    removes the pcie_aer_is_native() check from dpc_probe().
> 
>    b7e91bf93854 ("PCI/portdrv: Bind DPC service based on
>    host_bridge->native_dpc") binds the DPC service based only on
>    host->native_dpc. "pcie_ports=native" and "pcie_ports=dpc-native"
>    are already folded into the _OSC mask, so they are reflected in
>    native_dpc.
> 
> So on pci/next, a platform that reports "AER- DPC+" should already get
> the DPC service.
> 
> Can you test your use case it with pci/next kernel?
> 
It sure does work, thanks!

[    1.599468] acpi PNP0A08:00: _OSC: platform does not support 
[SHPCHotplug AER]
[    1.600933] acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug PME 
PCIeCapability LTR DPC]
[    1.605760] acpi PNP0A08:00: OS native features: SHPCHotplug- 
PCIeHotplug+ PME+ AER- DPC+ LTR+
[    2.315295] pcieport 0000:00:01.1: DPC: enabled with IRQ 35
[    2.315297] pcieport 0000:00:01.1: DPC: error containment 
capabilities: Int Msg #0, RPExt+ PoisonedTLP+ SwTrigger+ RP PIO Log 6, 
DL_ActiveErr+
[    2.317497] pcieport 0000:00:01.2: DPC: enabled with IRQ 36
[    2.317499] pcieport 0000:00:01.2: DPC: error containment 
capabilities: Int Msg #0, RPExt+ PoisonedTLP+ SwTrigger+ RP PIO Log 6, 
DL_ActiveErr+

