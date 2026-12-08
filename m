Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0ADD606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 09:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tG3VSvvG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkDXh4kc9z2xSF;
	Tue, 08 Dec 2026 20:42:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796722964;
	cv=none; b=HKkL9VGeFtREM5kxCzi6FnHG1Jrbr+2WaJM+1YpoBU6INyEnOomkiO1kOg/6K/Xwx155WLAwhmUbgUkqswks4XfyAKp7jPes964sg+q4OasUVyWFoM0qpmEP8M24eJNaKHoG4DnSshYNpGsY/TA0vbmroSPzqQIRfc/DA6clAjAhJuApoPcIUw5TipcxeaxdNNH5BM0umYeNKLJtyXyRBx/DV/ELxcMCpRYNFNlHFMLRiI7Ax5Yx3Ex9yGfCITqu7zYXCAPj6QKqcCEyhHi879jdGvh8Ue7Pe93V1+0qei3fQnGP1CBvhMWNOEPePbHpVpANmQKis6tSUwLo1Aw0gw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796722964; c=relaxed/relaxed;
	bh=GxMkCS5pHwWDGoNbXMGvTd7OSoWeqgVWZAbu2gIsOvY=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=cjJ7SibIoOxe0xGmHkkswkFyQLaZYA3LmzhoTuQkLpcGzflvbHTeS+IR8TYNx7uxQUwGw5fZE0BrYin8qMwXiCU9Y5hU5/8/qGLZYi6cgDs1iy4Hs3qnsqGtASlcvNpe+IdZqVhFBFEk1smcXmFaFDVb1mOMe//oIo5vDtq0YdTF7WZSSckgFAXyCBKppJeBORXWcIN2B96CUlY9DtL8YYSqH5iP48BEzlLAbyUtKrvR1BNa1V/j4z/u7I4wPwGzw3EgR/d0KAetEim19s4eI+KfHHaEaQnLw2YxrZ4Q1Rk46Jq8A4I+aculuUi5LiBeyJ2/6FA6AZD7NbQUoW/E8g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tG3VSvvG; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tG3VSvvG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkDXg64gMz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 20:42:43 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUkLI1749196;
	Tue, 8 Dec 2026 09:42:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=GxMkCS
	5pHwWDGoNbXMGvTd7OSoWeqgVWZAbu2gIsOvY=; b=tG3VSvvGFGqz5fZv6t08ek
	llwz9kq5s7HzHUJA1b+CyLy34f65q32Aor757pqetcBI+5civk0S+qmlE1a4u5lM
	0C887bqE5pARASTInY+iyVtukE64Uu5ZnWELUDarTRjOkF2OZwlLfM9Y2lY0Hkbr
	SxEXfAjc1+ryHkY2GGhBbYTmni/bfKak0lmMPI6xiBaMUiPwHrwNWO06TOJca+qD
	mhuYNWE3OfLpj00Q83AYZ2pKjodzVqQ9ebdW7eWtCGhN21klFLEMcZXpePDM4XR/
	3CV9ZdiEmC96+7d+iL68lJO1UFQC0NQYIUcfGS5KcXWnyEpUhWmm0EVmxcer9Fhw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7jmyk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:42:27 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88PT5p4102857;
	Tue, 8 Dec 2026 09:42:26 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9t0j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:42:26 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89gMef37683588
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:42:23 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D222720043;
	Tue,  8 Dec 2026 09:42:22 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DE9DE20040;
	Tue,  8 Dec 2026 09:42:20 +0000 (GMT)
Received: from [9.124.214.224] (unknown [9.124.214.224])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:42:20 +0000 (GMT)
Message-ID: <b86d8f28-613c-42f8-9b5e-0e24be0f03ff@linux.ibm.com>
Date: Tue, 8 Dec 2026 15:12:19 +0530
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
Subject: Re: [PATCH 6/7] powerpc/numa: Extract CPU associativity processing
 into separate function
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-7-srikar@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <20261016110412.1380298-7-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX0F9BqJCkdKwu
 ZaewMWIieJdcojnQGIYqO6AGWM6IPENMdPX6LxBF7qGx2hzGX8+k+eiybbWMR74trjUa4MlirRl
 lREvcsehPks/A5VQoOAFP8bvS80YxFNjTRxD3yRPyGjtSzurzDNizgRkoHbD4doAoAQ5sWUpn2c
 vW5e4bQGjleRM1Y9x0AEu//hY0Zk78G+FDUzf8VBsoI2pxU0sXTUMgQdpTRrAZxhTDeeSQjbfSV
 G/Dzat9L0CTwjqLLuX5orXFQ2fyv8i/iSFVAUo6bjfZUwQXy8yvYdhp4ard5G3n9wHMqusibdP4
 0GBP8K5aGrmGJcMODDal7H7eb+JNS7L7KC5UtjIBjPvx/6Ur73RMVCWycUfNxSmzmg0/z5M1Fp8
 OPlEwoFHdTLg7cYojkkKmbNFWUP6qQGZz6/E2tz1fINlIcQnO1Esqie+dUqpheV5ePak+Gv3ash
 c88Wq4OCJ1p0AjQcLyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX+qtT880QfRoG
 CCTqRr4/34m2ki0aT9oxnDeCXiWJW1aO5zC7TKSzwiqch/09H4RjggPWmwmUikRtx6uWDGnVURT
 sEWKwX2SgC1GAiL001dgSczeb4T7JdU=
X-Proofpoint-GUID: hFgV-tCxgleUWxu4QSbwrCuXGG0bGkf2
X-Proofpoint-ORIG-GUID: f-y0oyYzDZcBx3vW-qF1ITq6z7anpRmY
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b17d103 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=TWivORXz2jD2NQRf0P0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10/16/26 4:34 PM, Srikar Dronamraju wrote:
> Move the CPU associativity processing loop from parse_numa_properties()
> into a dedicated process_cpu_associativity() function. This improves code
> organization by separating concerns:
> 
> - parse_numa_properties() handles overall NUMA initialization
> - process_cpu_associativity() focuses on CPU associativity processing
> 
> This also allows CPU associativity processing to be invoked again after
> the processor sharing mode is known.
> 
> No functional change in the initialization flow.
> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>

I missed to give the tag in previous response.

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

> ---
>   arch/powerpc/mm/numa.c | 65 +++++++++++++++++++++++-------------------
>   1 file changed, 36 insertions(+), 29 deletions(-)
> 
> diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
> index c2aefb60ed5a..fde79f34340e 100644
> --- a/arch/powerpc/mm/numa.c
> +++ b/arch/powerpc/mm/numa.c
> @@ -918,44 +918,18 @@ static int detect_and_enable_coregroup(const __be32 *associativity, int index)
>   	return -1;
>   }
>   
> -static int __init parse_numa_properties(void)
> +static void process_cpu_associativity(void)
>   {
>   	bool vphn = firmware_has_feature(FW_FEATURE_VPHN);
> -	struct device_node *memory, *pci;
> -	int default_nid = 0, index = 0;
> -	const __be32 *associativity;
>   	unsigned long i;
> +	int index = 0;
>   
> -	primary_domain_index = find_primary_domain_index();
> -
> -	if (primary_domain_index < 0) {
> -		/*
> -		 * if we fail to parse primary_domain_index from device tree
> -		 * mark the numa disabled, boot with numa disabled.
> -		 */
> -		numa_enabled = false;
> -		return primary_domain_index;
> -	}
> -
> -	pr_debug("associativity depth for CPU/Memory: %d\n", primary_domain_index);
> -
> -	/*
> -	 * If it is FORM2 initialize the distance table here.
> -	 */
> -	if (affinity_form == FORM2_AFFINITY)
> -		initialize_form2_numa_distance_lookup_table();
> -
> -	/*
> -	 * Even though we connect cpus to numa domains later in SMP
> -	 * init, we need to know the node ids now. This is because
> -	 * each node to be onlined must have NODE_DATA etc backing it.
> -	 */
>   	for_each_present_cpu(i) {
> +		const __be32 *associativity = NULL;
>   		__be32 vphn_assoc[VPHN_ASSOC_BUFSIZE];
>   		struct device_node *cpu = NULL;
>   		int nid = NUMA_NO_NODE;
>   
> -		associativity = NULL;
>   		if (vphn) {
>   			memset(vphn_assoc, 0, VPHN_ASSOC_BUFSIZE * sizeof(__be32));
>   			if (vphn_get_associativity(i, vphn_assoc) == 0)
> @@ -984,6 +958,39 @@ static int __init parse_numa_properties(void)
>   		if (likely(nid >= 0) && numa_enabled)
>   			node_set_online(nid);
>   	}
> +}
> +
> +static int __init parse_numa_properties(void)
> +{
> +	struct device_node *memory, *pci;
> +	int default_nid = 0;
> +	const __be32 *associativity;
> +
> +	primary_domain_index = find_primary_domain_index();
> +
> +	if (primary_domain_index < 0) {
> +		/*
> +		 * if we fail to parse primary_domain_index from device tree
> +		 * mark the numa disabled, boot with numa disabled.
> +		 */
> +		numa_enabled = false;
> +		return primary_domain_index;
> +	}
> +
> +	pr_debug("associativity depth for CPU/Memory: %d\n", primary_domain_index);
> +
> +	/*
> +	 * If it is FORM2 initialize the distance table here.
> +	 */
> +	if (affinity_form == FORM2_AFFINITY)
> +		initialize_form2_numa_distance_lookup_table();
> +
> +	/*
> +	 * Even though we connect cpus to numa domains later in SMP
> +	 * init, we need to know the node ids now. This is because
> +	 * each node to be onlined must have NODE_DATA etc backing it.
> +	 */
> +	process_cpu_associativity();
>   
>   	if (numa_enabled == 0) {
>   		pr_warn("disabled by user\n");


