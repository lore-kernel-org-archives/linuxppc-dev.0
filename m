Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18F0606A33A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 09:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Jhk4eEYe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkD4W3XbVz2xSF;
	Tue, 08 Dec 2026 20:21:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796721707;
	cv=none; b=oRmHnY17Sr/6QFjW7oTQD7Bvi3sm+3DtEOR485jte3Y5YUDMlmt6OE92oDU3+J066Vy7n/KSavgLTWOsubdJgeli/lFA+wYnbe9l5ro21cJxkUIlYKAy4w1PAT1hkD/d0XSrnDcC9zA0DGy9xrfyGYGjg8smsUXHFcJXvAWXgDgRGvC7vXkVxM52aGpt8qF9NudEgJaUflQLEHpTcX+UHf/e3+AgKTt5rHLYlo1jvTuWDjaGKYasXbameO0M/NyeE7jhl43DKgn7fPseD2YPPWpzSU50NtZfsk9h8ZGPE7iyL1RViRaoQGLJJtyHywoZidW+Ko9sUDoIT+ygrqAIAg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796721707; c=relaxed/relaxed;
	bh=H8v4HCdqZ2vJfjdSaJtgmLhhuJDFwvihjva71TLWYsA=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=fMKZ0LHy7ytB9qOx71vL3k1qDfFRYEIe2ktLbUQ/uMamM7b+PkRCgzRaDep6tmybdYkDq/7v4EIuupXWT6uU1g9AJ+ios7y/Ls4F9+aaEN/bF4UyC4vU5kE9hD0gd77w6Q6qtRvd29bp2jmJ6eVjpVEVjucloCHY/xGXCabc0zRsG7MJC4vV5IW+VNK0cQ7GM0ZSb+96RAEUzgO7ROzktMnmzuIWAjZV6nBRuYbQc0rB7+OtCRsRtiCOB2BpfNxPHY1DfmQPyMJp9agzpo8WC8eQAcoayU3WlAyEB5eP3iIs8TGKHGEK4IGUQrVorwCacwzHpC/9PHFr0HXYBsiOhw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Jhk4eEYe; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Jhk4eEYe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkD4T5hrjz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 20:21:45 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUjJW3167977;
	Tue, 8 Dec 2026 09:21:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=H8v4HC
	dqZ2vJfjdSaJtgmLhhuJDFwvihjva71TLWYsA=; b=Jhk4eEYeuA7uwBE+UWFvjq
	xsPQbRsHPaLPg2dLPpTRR0eB3OxZRuuRwKRPQaPDSiyC2SENgr/wGeHxo2t36lvC
	HTWEZe1DdXo8p6JRyrynvp/UZhmEq1EBRHqmd0UXi5+f/dlutTymLdtLblKRsa0E
	mCQEe/0vUp7lbpJVAt6GY7hWRL3w8l/YR/Y/dR+Aps5aNvjKPVqTMBdZfNFB0o55
	N62nKU8PW10qhhF1GKP5zWDY7dEURUkaaUL9GU5ZLMoAIXyhNxWW3/IZWhHkiAfS
	WLi3rqeB7e+sz6603/nt1jCa4UF6n9aUtf5RXrssktFTyPUzJlc1Hfy4Aa8uygfQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca435g9v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:21:26 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88o5lg2906839;
	Tue, 8 Dec 2026 09:21:25 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpsxnv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:21:25 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89LLED39977318
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:21:21 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D016D20043;
	Tue,  8 Dec 2026 09:21:21 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D2C8020040;
	Tue,  8 Dec 2026 09:21:19 +0000 (GMT)
Received: from [9.124.214.224] (unknown [9.124.214.224])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:21:19 +0000 (GMT)
Message-ID: <293dd802-a5eb-4d6a-bb7c-3a1c1e823890@linux.ibm.com>
Date: Tue, 8 Dec 2026 14:51:18 +0530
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/7] powerpc/numa: Remove redundant coregroup enablement
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-2-srikar@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <20261016110412.1380298-2-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX9L2a3IJQSOFX
 zIELU3M98CtYhURxRTUjvXciZL4iq/YjBAWFIBQREDc7bg0EC+JPNGwjZ163/D3rKc/GbOzbJ0A
 2DCztgRjQnvF5FDkR9Qw5HMq6yKz69UzKdKoAlH/h8deu4vyal/XW/boPTuVHPmiJPZ65V9np0D
 N5WQmLwfr2/NvWYvDds3ky8+t5LkjmmZySO9+Yg6zM4j55jQd672LCIY//RCTMiAct5GipiL7Yx
 sGHKSzPI5DV9Mhh9GCNYTdCBdOIw4IHg2RM/cZAHKG3AVVwKJjzS07zf207k+J9N57X+CzkowJE
 SIti2Sdp8cxUhImDPyn4xyNmsz6rwRzBvE8QO5wULW5XIYR91D/bILmQj0gJN+BwgFd++nWZeED
 d/NNxXwGb2POHFFGPi604npWgic2SF5i5pA4WHHqpYqHP2FyEIDXBZketQZPmC0apR7YpN2+VcM
 NQbFJ2n3dl40QWcDCAw==
X-Proofpoint-GUID: 6ey9tdLewmS2kwZXVZ0nw7rmRrWc4Q5D
X-Proofpoint-ORIG-GUID: iMFdpl_5gfvRNGGC2XXbtkPu3gq5kkjb
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b17cc17 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=Gb4BcfWVewlp4rFA-CoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX4qtvOw3QUGzT
 uMSDywEeoj5shFyfLseQNQ4kawKGqC/cI5aQK2T3MY7ZZw6Q/6rogaYhctfEx/VXdXzCRiNSj/+
 1FSK2Nee6Uj2JlrQ0SZMWG7kjrlZNlY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10/16/26 4:34 PM, Srikar Dronamraju wrote:
> parse_numa_properties() determines whether the coregroup associativity
> level is present and sets coregroup_enabled before find_possible_nodes()
> is called.
> 
> Therefore, there is no need for find_possible_nodes() to determine the
> same information again from the length of the associativity domain
> property.
> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
>   arch/powerpc/mm/numa.c | 13 +++----------
>   1 file changed, 3 insertions(+), 10 deletions(-)
> 
> diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
> index e97b624203ea..09f7e7b2b192 100644
> --- a/arch/powerpc/mm/numa.c
> +++ b/arch/powerpc/mm/numa.c
> @@ -1124,7 +1124,7 @@ static void __init find_possible_nodes(void)
>   {
>   	struct device_node *rtas, *root;
>   	const __be32 *domains = NULL;
> -	int prop_length, max_nodes;
> +	int max_nodes;
>   	u32 i;
>   
>   	if (!numa_enabled)
> @@ -1145,13 +1145,10 @@ static void __init find_possible_nodes(void)
>   	 */
>   	root = of_find_node_by_path("/");
>   	if (!of_get_property(root, "ibm,migratable-partition", NULL))
> -		domains = of_get_property(rtas,
> -					  "ibm,current-associativity-domains",
> -					  &prop_length);
> +		domains = of_get_property(rtas, "ibm,current-associativity-domains", NULL);
>   	of_node_put(root);
>   	if (!domains) {
> -		domains = of_get_property(rtas, "ibm,max-associativity-domains",
> -					&prop_length);
> +		domains = of_get_property(rtas, "ibm,max-associativity-domains", NULL);
>   		if (!domains)
>   			goto out;
>   	}
> @@ -1164,10 +1161,6 @@ static void __init find_possible_nodes(void)
>   			node_set(i, node_possible_map);
>   	}
>   
> -	prop_length /= sizeof(int);
> -	if (prop_length > primary_domain_index + 2)
> -		coregroup_enabled = 1;
> -
>   out:
>   	of_node_put(rtas);
>   }

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>


