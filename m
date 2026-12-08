Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FA5606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 09:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V92X6d9g
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkDRg2Z45z2xSF;
	Tue, 08 Dec 2026 20:38:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796722703;
	cv=none; b=SCXJ0yjCyNF/Vt+vOm7IgCSl7S/FHTw8qMt9jJtXDfXBLJlO2DNbccXT2kCTz0PDggsKzd8m/St4UAn18tg9UXDCibbzuHKu4dkbFpeqHN31TIZePaerIBZo5lhh7b0zA5IikiMh8kyzkmSEakil6PpCl2MCh4HpVE6z78zDGyYZ4iMJTB9DFaxZ13xotveQnx21474VvD959y3ErUOWhaXmeN9i5mGUgV7eAfb62DC47RJeMY8KLTyQhDugp66RvrAmKFVxJTVs5V7arQZbF5qBhUNZmjjkwPGpM0NQ6BFKDaCOtIWpJ/X3bb+6oyh+kqqVWu1WqumHqDSZebNDvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796722703; c=relaxed/relaxed;
	bh=uxgw1U9YT5sHndeNu6sslta2avrl4Tqez5c0KqgJvC8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=XxAQHJ5QLNmv3SKkQ8Z67mQBetfeiOVG9Cp3HhtTk/O/KtcRzzY8MquHfvsFB0ZmmiXcf9EVfCxr42Pr+A4ukovitHRMWyK97flBJ0p8wMHgT3bcirvvSTLOIlGZIGLEhgJUUYQL2vLMyNNC+PMuH7gngdwqkOwgNiWipwiFVdOIYj27dOWtilBO7FyjimGSJHnWZSYa359sqt7miohXy4HfPXeD+2J3YARnyF2FCciEJeHgZd4302eE3m3gGAwiPAPOUeQq4Na1t5QIZ5/UjCjW6HNPyCwQ2ovkBiaQakvSo/dyPZ0uWGRw2/gtT0KjBiSNYvQFCxEf+0zr1Q6XZA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V92X6d9g; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V92X6d9g;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkDRf2VL3z2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 20:38:21 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80KQdX3602239;
	Tue, 8 Dec 2026 09:38:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=uxgw1U
	9YT5sHndeNu6sslta2avrl4Tqez5c0KqgJvC8=; b=V92X6d9g/2PIH1J6IMPiuT
	skAsfZK9GE4TyboAU2+5YkmUAdEBR6fPBRVwpBe3i5qx+AYmlPYYEsouH6ZKNNEc
	NUBTCB+G3S4MZ0iH+x5Cqq4ApCXr+cf76q58TY6WTOzwfle5LKrRdPY3UWU2GGQG
	WCLSBJafWW6RgSUFiaOpE9/xEk0PO3oh0eW/SMS4uN5GjPWU7YGrk56RHdhaqNjL
	7msmL23Zq0ZSznOJD1MfkpzLuDzdDjgDAdRH1Zy+TuafJPR398UR1bUtcib2t8dH
	MpeKgen1grb0q/qMg2cO+eroALZkQCSixEqJlEmRSRk4n7yl4OC+GwHzFgcUjFqA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78u9t90-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:38:07 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88J3fp4102866;
	Tue, 8 Dec 2026 09:38:06 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9sq4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:38:06 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89c2Yf46596510
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:38:02 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6AB1020043;
	Tue,  8 Dec 2026 09:38:02 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8CAC920040;
	Tue,  8 Dec 2026 09:38:00 +0000 (GMT)
Received: from [9.124.214.224] (unknown [9.124.214.224])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:38:00 +0000 (GMT)
Message-ID: <354866e7-4ac7-4004-9b50-f3a17d371234@linux.ibm.com>
Date: Tue, 8 Dec 2026 15:07:59 +0530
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
Subject: Re: [PATCH 5/7] powerpc/numa: Consolidate associativity lookup in
 parse_numa_properties
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-6-srikar@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <20261016110412.1380298-6-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX6IttJJw0gSeo
 t6S84ijAwd8i0mUQLspPnfECrX70BmxaI45eeKkdphN/pi3hSd0JRaUD8T/AmECt0J5i37iJTGh
 lCWU/7k9d8tRqp2zzmj3x44Ti1UsQgzRbEzkMuAFqzBvChpgVXcr6wfTRaWz+LHB/mvBLSzPg6/
 J8K38kRK93fClqMBn/vSPUKiN7tPSYyUiqjVzp6f/0V93cCqP4H1GZ7UQY+nE9QQ4jIcPBL428E
 q7k4Fgyo1XMUcEwpcKKIwXQOIVjzeYEvaUuGRu8afhglkv1gMMapyTsqmmwXR7r0Plgrhp227/g
 rW1O8dCC8uEOXl4lYlyh3Dki27GA2NUMADYqbMEbDe/k3KZ5CwKXcc0pMj2QSh21S4WEPsv4ppf
 zL2ZxuwYrr2PlLLLcz3f4FZ5L7HdvPb9u+HULdKd8gf5k4FU/wbnFr1yDC+00Pq/vk35qg5zcZh
 RwAiQYJNWJb8Z9DD0DQ==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b17cfff cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=k7X8_iN7eQHxbMp3URMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: CT-kecNrSmiok5lRfUbr2hv2lhSdIDiN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX/qwjiGJGosAi
 EXTsxkj6OyXImB2m6GjtKpDwtIFDR45tXRFKsDVn7fauhNrF56ZC2i3vOo+EnDD2Y2weG7QjtmX
 guCuj+4+EM7+yK5hMKqogVOrkIF2MMA=
X-Proofpoint-ORIG-GUID: JGYqBq7GEWLQ1yPfFkQb9zQbj_MTy1-M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10/16/26 4:34 PM, Srikar Dronamraju wrote:
> Refactor the CPU associativity lookup logic to reduce code nesting and
> improve readability. Previously, the code had separate paths for VPHN
> and device tree lookups with duplicated processing logic.
> 
> Consolidate the lookup into a unified flow:
> 1. Try VPHN associativity if firmware supports it
> 2. Fall back to device tree associativity if VPHN fails or unavailable
> 3. Process the associativity information once, regardless of source
> 
> No functional change is intended. Both VPHN and device tree paths
> continue to work as before, with the common associativity processing
> performed in one place.
> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
>   arch/powerpc/mm/numa.c | 31 ++++++++++++++++---------------
>   1 file changed, 16 insertions(+), 15 deletions(-)
> 
> diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
> index ffdb07b995a8..c2aefb60ed5a 100644
> --- a/arch/powerpc/mm/numa.c
> +++ b/arch/powerpc/mm/numa.c
> @@ -920,6 +920,7 @@ static int detect_and_enable_coregroup(const __be32 *associativity, int index)
>   
>   static int __init parse_numa_properties(void)
>   {
> +	bool vphn = firmware_has_feature(FW_FEATURE_VPHN);
>   	struct device_node *memory, *pci;
>   	int default_nid = 0, index = 0;
>   	const __be32 *associativity;
> @@ -951,17 +952,16 @@ static int __init parse_numa_properties(void)
>   	 */
>   	for_each_present_cpu(i) {
>   		__be32 vphn_assoc[VPHN_ASSOC_BUFSIZE];
> +		struct device_node *cpu = NULL;

Can you name it as cpu_node please? other that that, it looks good.

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

>   		int nid = NUMA_NO_NODE;
>   
> -		memset(vphn_assoc, 0, VPHN_ASSOC_BUFSIZE * sizeof(__be32));
> -
> -		if (vphn_get_associativity(i, vphn_assoc) == 0) {
> -			nid = associativity_to_nid(vphn_assoc);
> -			initialize_form1_numa_distance(vphn_assoc);
> -			index = detect_and_enable_coregroup(vphn_assoc, index);
> -		} else {
> -			struct device_node *cpu;
> -
> +		associativity = NULL;
> +		if (vphn) {
> +			memset(vphn_assoc, 0, VPHN_ASSOC_BUFSIZE * sizeof(__be32));
> +			if (vphn_get_associativity(i, vphn_assoc) == 0)
> +				associativity = vphn_assoc;
> +		}
> +		if (!associativity) {
>   			/*
>   			 * Don't fall back to default_nid yet -- we will plug
>   			 * cpus into nodes once the memory scan has discovered
> @@ -971,13 +971,14 @@ static int __init parse_numa_properties(void)
>   			BUG_ON(!cpu);
>   
>   			associativity = of_get_associativity(cpu);
> -			if (associativity) {
> -				nid = associativity_to_nid(associativity);
> -				index = detect_and_enable_coregroup(associativity, index);
> -				initialize_form1_numa_distance(associativity);
> -			}
> -			of_node_put(cpu);
>   		}
> +		if (associativity) {
> +			nid = associativity_to_nid(associativity);
> +			initialize_form1_numa_distance(associativity);
> +			index = detect_and_enable_coregroup(associativity, index);
> +		}
> +		if (cpu)
> +			of_node_put(cpu);
>   
>   		/* node_set_online() is an UB if 'nid' is negative */
>   		if (likely(nid >= 0) && numa_enabled)


