Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58844606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 22:31:54 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jxclr6kbPz2yhY;
	Sun, 27 Dec 2026 09:31:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c101::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798321160;
	cv=pass; b=HIAUG6g/pjDwiZhkHt/mJaEYx3ldNGIgLM9DngZ+ZbEvN3m0kNVRlNMW4CE36pHA+gmq9/YczDTxrApgoibwuFFk83u5dEbgjgZtDH2k2UuctYssHLPVROcdc/VDY+67Vf8B9eB34TmOO9Ym1VK7ukZNLYVDqDCb6nFCbTFW7Uly9BFGgXqZKp1g7Ilb39FG4zbQVy4P8YxyCRb+Q+dUom0H95kc6w8Iv/wojGvlSaSdw/lCKh8+NvgJ+u+EUJslSoSXO1nrn80mbyV7JTn3U6Qh5SJrGW6lVyHSAe4bHDtJJTQ6bM4IdVjCf5Q81OOKbCwqlXK5k6H0OIg4XG11Ng==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798321160; c=relaxed/relaxed;
	bh=zsm/IaEqcBQIVkpmoDXS8eaqKbPlEJhfv84NN54SCwU=;
	h=Message-ID:Date:To:Cc:References:Subject:From:In-Reply-To:
	 Content-Type:MIME-Version; b=ahGrjfPNeldXhjQDL10b03A7kkJ9SBriQQXEFeEnkupSFSsR910Za64FNlmgkoXPKwG7bwOpQHlZAX7t0xhinZa5cHD5E+H8v0n/Ld/1cGkLgXKda52JO58aN2jKpfwdUOVliP1/BsQiaMaQq6z3zWKStCKsH+EfwoDksT1liTDG+WRVylqmVj73C3ZFby6ueHpbcWdr2xNAFU5hFWUp6I7luqx2776Y6RLv2Qi/vYeFz4xtiCPMAvkDe4IJh/9X3BLiyGZFcr1Q7auykzoVHWhhR9BztoJdjG9J+fcWdEeCfni4ciZ2ygHDCzN/34PfLEcNbF5eXDxT4COEeZfHzQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=elyanlabs.ai; spf=pass (client-ip=2a01:111:f403:c101::7; helo=bl0pr03cu003.outbound.protection.outlook.com; envelope-from=scott@elyanlabs.ai; receiver=lists.ozlabs.org) smtp.mailfrom=elyanlabs.ai
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=elyanlabs.ai
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=elyanlabs.ai (client-ip=2a01:111:f403:c101::7; helo=bl0pr03cu003.outbound.protection.outlook.com; envelope-from=scott@elyanlabs.ai; receiver=lists.ozlabs.org)
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazlp170120007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c101::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jxbbB6mTrz2xmk
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 27 Dec 2026 08:39:18 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ySw7mkPk/pSG9Bx96k0voBUCkZ/tGNzS4Y4src4zcIlca+Mqx4Iv1+1+XZ93zEG6TmhO1zfWo7oka0lNUs706biQ1cf95jiP7/vmrnbu8wrD1Y0d1KJyYr/J61Z53bl4PhmmojdTGryWc/gzH80Yl1RVvHD3ZyZXCI/0LL7Gk54+2aoS9QqujOyuyT0KZwWkFwbh5uZqIkVGZ0SBa/QTutVxCK61enOd+FBc9IWuPvsQOAcXKsVqZ8gWTXH2greUClaaeInFjQGg/5kGT+DRx+ZK8OJcP8glC9O7DcFFr8rP12vK9xuOdi026dFkuqBw2pB/godYtnP8s6gWH9+mQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zsm/IaEqcBQIVkpmoDXS8eaqKbPlEJhfv84NN54SCwU=;
 b=p5aDvU6arJmVzsgTTFGhGEJAp+1IanEjAcinZotg07vONWlFj24nWmD4PKKh71iOwY436gRKDVow0rFTOJf/C20ZHB/eqOtt7K7LYrljfZtCPnY1D7dgT8cOZsw5hCNuw9Cj+pbOtYmP/M9OTpD4ff8onWqMx8SZmuVhkBStO70kTHVobU/iB+GJAUkEmvJHrIWw3PIl1uP/Ss4Z2OBrBiOryeGrndFyTsnRQFFjDBj1q3k7B0I4QOqItnOpJ5K5y22T9uVNRrzb7xffINRrJmP9/o9+L/dVTdnUH1sTQJYJQUkcFnCU91fxgL0s/67JhEfEA5EvXKdl4GDT58HcGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=elyanlabs.ai; dmarc=pass action=none header.from=elyanlabs.ai;
 dkim=pass header.d=elyanlabs.ai; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=elyanlabs.ai;
Received: from SA1PR17MB6456.namprd17.prod.outlook.com (2603:10b6:806:325::17)
 by DS0PR17MB6728.namprd17.prod.outlook.com (2603:10b6:8:fc::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Sat, 26 Dec 2026 21:39:00 +0000
Received: from SA1PR17MB6456.namprd17.prod.outlook.com
 ([fe80::868:842f:a2df:8a66]) by SA1PR17MB6456.namprd17.prod.outlook.com
 ([fe80::868:842f:a2df:8a66%7]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 21:39:00 +0000
Message-ID: <f65d0111-3441-4415-be96-6064a96f17b2@elyanlabs.ai>
Date: Sat, 26 Dec 2026 15:38:57 -0600
User-Agent: Mozilla Thunderbird
To: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com
Cc: linuxppc-dev@lists.ozlabs.org, stable@vger.kernel.org
References: <20261226-powerpc-iommu-sg-overflow-v1-1-bec6290809e2@elyanlabs.ai>
Subject: Re: [PATCH] powerpc/iommu: Fix 32-bit overflow in SG merge size check
Content-Language: en-US
From: Scott Boudreaux <scott@elyanlabs.ai>
In-Reply-To: <20261226-powerpc-iommu-sg-overflow-v1-1-bec6290809e2@elyanlabs.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SN7PR04CA0118.namprd04.prod.outlook.com
 (2603:10b6:806:122::33) To SA1PR17MB6456.namprd17.prod.outlook.com
 (2603:10b6:806:325::17)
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
X-MS-TrafficTypeDiagnostic: SA1PR17MB6456:EE_|DS0PR17MB6728:EE_
X-MS-Office365-Filtering-Correlation-Id: 53e51df1-14c4-476b-fbd0-08df6398a713
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261026140227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	rtV2jm2nqbKlomGyQCS4JAd4Y50M/hDPsXeBP8z7Z3NQjx++QdChfYCryh5SH2Ux4bbJC+aidoyXkEE5juSin9sI1lEsm/NSUrI3tSRPooHMulJwnqDeSMo6Sv1Ko0HZkD/DIP0rJnxSJoAD0t8ARNKOXe0M/Af63j0r2ecSTsmJ/h72J2e17ZMNack+zmEdREC8zNw75qzDSZ1SyebiyUBr97fd3NqrRzvAEUGHqVAr3XTViKPagtqRHD9CtjrTegB80xPeeD5aYFJ38JpMFM52+4vt9l5hMhiCEVmbWuEjEta0D0cd7XJpW2cOv1V0Gs+aprym7l8lH0do7CHmMVHanVz5re8QS49UJD3++hSnyQ0ztTjHqeLs0HGgDykU1rugt0MXjMeOpjwtQOuQeVS4ZzdxeVG3/RdjkuwKWkdd9O6BqOJsOTovGUFIi1DIA8Q2TgY8KBeRHr3oL5WFZs9v7ilvj3C0B0DmZLU1OR8nLuJQ1f6bjxCuz1rbqqyd8gq5sAeMuHfAI2j9BM/IeuZQGQe2lQ+7PK5SRjRM6wpKQWXpjFAZigIV1T20IaPUKBuL8u4GP7f06kSCqNR81rcl7sB9hvTMuLxqvBrIjXkNDN3z3vnfuRkYkGe+XduJS6L1hOeta8z5/SDsiI3CSeXKF2BxQ0lZ3E0SutUYnYE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR17MB6456.namprd17.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TWYvN2RtakhFK1RpNFJsM0oyZi9mbTBJQit3OGxRKzNYRjBtNzl1NnJ1c3Fv?=
 =?utf-8?B?QWFlVlJjaWc1dGV2S201UTJ5REhlUk54TGlLNkxIQlhIS2JFUVQ2M3lsRjNQ?=
 =?utf-8?B?VVU1cTl4QmUzMDRiczc0TWZ3S1N2V0Mrd3VWV0dFR0lTeGhNeTRER0h4S1pY?=
 =?utf-8?B?SVdNSmtWYWhnMmpUditNakZ3TUtHeHFOVFlTNEhXaU1SMGphd0sxaEV5eHJN?=
 =?utf-8?B?ZWJIR1IxNXN2QjZoMk85am9PMXFzUUpnbWVkcnFKazArVFZncFVKRmdYaHFL?=
 =?utf-8?B?eDlZM3pGWkcwNGo5Vi9IUTdLMWtod3R6TExROHZ0b0hwZDRBU1VmUnJhb2FE?=
 =?utf-8?B?UkM3bG12ZGpkQ1R4K2lPK1NxeFp5NzUyWlNaRmZxWUxqcVo2R3BtRmxVSXBZ?=
 =?utf-8?B?QnRxWGlXbDAreDNJcGwrRmJXSjVPMkVUa2RoRFY4ZklLQ0hiUDAyK1dmQ0Y2?=
 =?utf-8?B?ZEhrQmd1RUsydmtLUnZDNWpPc0xRSmhzRXhMRXU5S2t1dFRvdnpwZk9hUi80?=
 =?utf-8?B?UWVXTldFeE9jdW1hUEtWU0dBaEJOWHUvRzFjZGpQaTZkc3dqUEthVEtoVVNh?=
 =?utf-8?B?a054VTFWYlFZN3FVb1VaeXgyWm5kM2hnMFRySzlqZm84dWZ4ZUFGUG1mQjVH?=
 =?utf-8?B?b0lUcjhvSHdqM0QzUGZpVkNqZFcyZzFJenVRbThQN2xVY1FJblhFeGwzSW9T?=
 =?utf-8?B?Z2IyZ3VzbnlkOWl1NjlwRzgvMlpxTzQ2Y0grUlVFdVZldzZCSFlGRUFQdDJx?=
 =?utf-8?B?TllnbVJGRThTd05oVnRFNERLRUhpT0s0MHhFNVJiK2VINWpnczg5NTFjWUx6?=
 =?utf-8?B?TWI3OHZnRHlVNnBzK2pJMEQwdkpoM2xDWHBZWGVQUjA5eUZwNjVRelV2ZmpF?=
 =?utf-8?B?RndCbDhTL3JTTEFNOE1TQ1Q0UGw0bVVocE5xWjR4ZGM3YlV6b2pBQ2YvcjFw?=
 =?utf-8?B?dFhNVk5IMEFiZ0hTemQ5N3NzQmJ6V0h0TkFrVXlFZXZQNmxOM2FQSlJSVEt0?=
 =?utf-8?B?RXFXY1Z1bzZacU92ODdFNUhrOVBER2ZwQ3lOR3luMnVqYm9Za1lEZXp0cEto?=
 =?utf-8?B?UGFjV2hTTjdPR3N5eTV2dklWdnMvVzRQaGM1QlB4TVBUejlobzIyOVVyRlQ4?=
 =?utf-8?B?d3haakc2QWYzMHRId3prSTMrZWlVOFFKaGJPaGhMTjRoQjRudVIzUDRGTlFr?=
 =?utf-8?B?OHMxVTVkRTlFQ3ZIQysxUEJEbjhxSlpaUDM1RUZTVnpoSG8weDBUeUxNakxr?=
 =?utf-8?B?cGZnRnh6NlVTTUpXbnVrYTRjeHF5WmpFV0pZbFJLNjBYVEZLSzFnSUQyYk1w?=
 =?utf-8?B?L3RwaWtjSTFLZjBoNXVlRCtKZTlKd2IwVXlpQkJ5Sy9yZnh6aTd6a09PRUVt?=
 =?utf-8?B?K1BsN3RjeHFOM1FYYWw5UUpNRGlsUXo4RThpUU5VVUxBRHg0akhPaVZ4TEdU?=
 =?utf-8?B?UG03eFRKeTdycDluVGhFNVQ4THJQTnlBaGlpTkd1c2pTRmZ3THJ2UFN0NWZG?=
 =?utf-8?B?REdmdy9VVFQrWCszRHZUa2JXK0NwTlNTcmRKYXJtWnFUcGh2UGJuVndxS1E1?=
 =?utf-8?B?MlFjeGd5S1c2T2VIUFF3YjRmM0wvMzVybjhnNDE5WDFHT042Ni9uR1N6SC9D?=
 =?utf-8?B?YlU2aWgrdGtZbmlLdThmdXhzc2YzU2JGODVqRGpHUENkOWZoS25GNm00SlN2?=
 =?utf-8?B?QnROUUJkZUlYWTloM2lIZGJHemVyREhreGxMMHJiMXZuRnpIZWFRWVNxbUMx?=
 =?utf-8?B?Q2dEUTJTUjhmeUl4WHpUSlJiTnFCRmdsNGZGWWVRZjZiZU1pNnBQNVRLbmFI?=
 =?utf-8?B?T0psNzhoN2tZcnQvODhVMkVwMW8rcXhWUU44Mll0VC9qTXU5cVE3a2xXd2Vv?=
 =?utf-8?B?MVhTTnZqQ1B4RUovMVYza1lZR2xSeWZDcng0T0lXcmRtcklqYkduZFpFazds?=
 =?utf-8?B?bXVDUmNHM3hZMGFyL2lKNE1yY3hyS2FQVThMYllYdjA3NmRwQU1FZ0Y5NmRn?=
 =?utf-8?B?Y0RCNUlkSmVOMFN6Mnd5WGR5T2M4REVxdmxDNkFqM1I0cDJpSHRWUjhpTFll?=
 =?utf-8?B?a3lXampjL2pKVWttbDdWdDllOURKOTR4ODcyYUlRcFJQTnNibWVmd0habjJ5?=
 =?utf-8?B?MXROelQrZGwvM1NqOHRxckR2UjlLUmlFV3lNbm80V0UrRC9Db1RHVEFxTjlU?=
 =?utf-8?B?dzVnSmh0aDNhNmtPdk1pN3FNVnd3WEpBTXRJVXM5QzN2aDB4RzQ1R3VTV1Ba?=
 =?utf-8?B?RHIxMHRQWFFpaU56VXVmalQycTBLZk0rVXRwWXQ5dGhGeFpMeDB2a2RCQ3dk?=
 =?utf-8?B?OEtLZE00VjdWWDZsejRtRWF3Um1xaUFmcWFNQ2F5eGZ4dVc2ZEY2UT09?=
X-OriginatorOrg: elyanlabs.ai
X-MS-Exchange-CrossTenant-Network-Message-Id: 53e51df1-14c4-476b-fbd0-08df6398a713
X-MS-Exchange-CrossTenant-AuthSource: SA1PR17MB6456.namprd17.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 21:39:00.1313
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7c223c91-c2d5-4a20-8d04-8776ce0cd83c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Faiu/a0C09vC3w4eoWEUR7rUrJfnX1UTnWVZ1c4et0vT+Xlwei9qLwF7Uz5ubNVyvtjAP8uNzN8Yh9QPGX8iEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR17MB6728
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 12:38, Scott Boudreaux wrote:
 > Mainline a79543c10b20 with this fix also builds and boots on the same
 > machine. I did not repeat the 80-round test there.

I have now run it there. Mainline a79543c10b20 with this patch, booted
without iommu=novmerge so SG merging is on, passed all 80 rounds with no
EEH freeze. That is 430 hipBLASLt tests per round on the same Talos II
and R9700, about 66 minutes in total.

I did not run mainline without the patch.

Scott

