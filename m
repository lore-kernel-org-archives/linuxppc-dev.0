Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D54606A330
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 09:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ly8R0zbx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkDHJ4MGlz2xSF;
	Tue, 08 Dec 2026 20:31:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796722268;
	cv=none; b=nbG5Jcb314uKbdE9oZKRhbFOirq/3lxYtbHmXFZ0GVJGnvBdKr+qN4vzVXhpBLzE6epBHuBD4FMfU3jPia+mljKg90YlcbrqIiH+Eful0GCMaR2MkClUKo22fAYkyNXQkTatctsCJCmZCaXkhELqSapLLXbdCPD4cF1ZqH7/2eWShrgADVJFUPzSQqan65fp4qyI5rhiLjmDhCrvG+rRVSnHXK/qqvWV4Uq48PhZXregkPFj8CCu2H9FUXP48sOCtpGlDWv1iAWu59mABdAru4KvFvN3guLiQRfpO3d0Y2YjzuonNqxaIobwpmwfVS5kPZMWGH5ivcugmpk5QzxhRg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796722268; c=relaxed/relaxed;
	bh=BfZkQ31KRubxP5RHT1vwg2798AbLN7O1+D/cpkGSK4Y=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=kC4SlFaVNz4i9UUlGux4uc0gIG7WjUq+W97H+tyjFfGaTPGgrC/LW1qGWkCcy6ZN/qFioub5tNVe2N8Bnl1YmedBLty/WnnwkLI2LkbyNNxqrvTSQ4j0PY5jfd2CvhqhETsgysZ5XOTTRfTQY2Y0bCD5wSFiyKR0H/0nZRCSyTnwcq6zMqa2xY+xh7VMxhWjgMnM0b7PGehww1uErWTLoWMuXB8+450xV2oHowqYvTTAtJLO+InGgR7qgqTS0sOsbKo/AUPyv3UipeXvI6elJfusZ6p9QSehvgemLQ18bx9+Iky4iWmKvvYSHsKu/4n4CWvBx+mPQu9cxg01BlEdyg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ly8R0zbx; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ly8R0zbx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkDHH5NZNz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 20:31:07 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8052Xc3555328;
	Tue, 8 Dec 2026 09:30:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=BfZkQ3
	1KRubxP5RHT1vwg2798AbLN7O1+D/cpkGSK4Y=; b=ly8R0zbxDzEJka6XqwnMhy
	4LoRzmOrFu1BU/N527hRHuJMP3HdSLr/D573CAcZxgFttWjASi0f3Amr/He70HjH
	Vn1NY/aEBHdBbSzNh/kLWGCF4DDhxJ6XuY6XzaLQZag7RlWNzb9FOgWqOOxURpl0
	tBte+2kSE4YTtSGo9/kCC8XITbHlWLl6dzzrYQChwZmTD6Isy1QaU0/3scmsMhe3
	omk87SbbrhaSXlptVjSbSXthxMEXP5kdB/1XXXUo+omKCImT1+Qn+7aboiE9FPmJ
	G4XQ9ka9mMOj1P4qfprY97a0lwGGZ4fh7eTeujzhyPfpDsgmcw6SOWJzARX9nBvw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qa5b8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:30:50 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88XI754102871;
	Tue, 8 Dec 2026 09:30:50 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9rqh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:30:50 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89Ukni45613338
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:30:46 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 02AE32004E;
	Tue,  8 Dec 2026 09:30:46 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2C5A720043;
	Tue,  8 Dec 2026 09:30:44 +0000 (GMT)
Received: from [9.124.214.224] (unknown [9.124.214.224])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:30:43 +0000 (GMT)
Message-ID: <99b327ec-825c-4674-bb7e-da35d97de0f0@linux.ibm.com>
Date: Tue, 8 Dec 2026 15:00:43 +0530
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
Subject: Re: [PATCH 2/7] powerpc/numa: Consolidate VPHN associativity lookup
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-3-srikar@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <20261016110412.1380298-3-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: _V2FLOzM5P3-NI_HGqEP9KIJYyQkT_nk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX1NM+vNJxoKXV
 jUTHjAXdvnafMrepMnJzq8whtBFo/6q/w5Gr6t6KWxuBXiS5zYlGTcfKf1kZ2kVfDmKhhkByIqy
 cHTlbzlfrz1f3d//5PSaLWImsrSrlrJWlyZN+DCEF2p74nefzy/5MkYMlO98w7BCr6++B78cPSj
 CDXSoeZvpP5RASVbElf1peIdC96ZPGn7XuAsLwEatC4INafOEa43YkWP1RyvXDGT9sTLkU07bh3
 tR73ofdK2tAcoN1kV1QyBQcn8fl9dbqa+av/UqVq+Fmdd0dHRbyfwAASmu1dfDg0qrr1vwxkhpd
 8jbNRXJIuOx9myRe1H6ziBevAx0QQQtEwLlGdCrFQ27E/nKlHslosjd1Dg4vQ/e59YhM2biDgeK
 8IBXwdXix+5vQsjEmx2fF3SPRxl+F1g8f93LiHthUF9Pa9NIDKPxQDdl/yDboIWq86Q8Pwx/gOI
 dfJKjLZU7XwcaM3BiCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXysElEBtl/dmQ
 WBrmvWtUmhlij3GB2AXzG85RN9iWkgfoyZb4UUxBOwQOMC7HU+B7/2zRPUiYq/z9bdcuPudfcwr
 7UO8HbGGV3gbGQO0oMoiBqxbuwWMnHk=
X-Proofpoint-GUID: rhkWcTrShWso9aNPxu0GNkYYlE9CMLi4
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17ce4b cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=-w27W5vHgZvQUTtFrxgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10/16/26 4:34 PM, Srikar Dronamraju wrote:
> There are two helpers for retrieving the associativity of a virtual
> processor using VPHN. The helper used during NUMA initialization also
> handles the case where the CPU is not yet mapped to a logical CPU,
> while the helper used for topology updates operates on a logical CPU.
> 
> Consolidate them by extending the former helper to handle both cases.
> If the argument corresponds to a possible CPU, translate it to its
> hardware ID; otherwise, treat it as a hardware CPU ID directly.
> 
> Rename __vphn_get_associativity() to vphn_get_associativity() and use
> it for both NUMA initialization and topology updates. Return the VPHN
> hypercall return code instead of converting all failures to -1, and
> remove the duplicate implementation.
> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
>   arch/powerpc/mm/numa.c | 54 ++++--------------------------------------
>   1 file changed, 5 insertions(+), 49 deletions(-)
> 
> diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
> index 09f7e7b2b192..df3b51a1beb4 100644
> --- a/arch/powerpc/mm/numa.c
> +++ b/arch/powerpc/mm/numa.c
> @@ -641,7 +641,7 @@ int of_drconf_to_nid_single(struct drmem_lmb *lmb)
>   
>   #ifdef CONFIG_PPC_SPLPAR
>   
> -static int __vphn_get_associativity(long lcpu, __be32 *associativity)
> +static long vphn_get_associativity(unsigned long lcpu, __be32 *associativity)
>   {
>   	long rc, hwid;
>   
> @@ -665,7 +665,7 @@ static int __vphn_get_associativity(long lcpu, __be32 *associativity)
>   			return 0;
>   	}
>   
> -	return -1;
> +	return rc;
>   }
>   
>   static int vphn_get_nid(long lcpu)
> @@ -673,7 +673,7 @@ static int vphn_get_nid(long lcpu)
>   	__be32 associativity[VPHN_ASSOC_BUFSIZE] = {0};
>   
>   
> -	if (!__vphn_get_associativity(lcpu, associativity))
> +	if (!vphn_get_associativity(lcpu, associativity))
>   		return associativity_to_nid(associativity);
>   
>   	return NUMA_NO_NODE;
> @@ -681,7 +681,7 @@ static int vphn_get_nid(long lcpu)
>   }
>   #else
>   
> -static int __vphn_get_associativity(long lcpu, __be32 *associativity)
> +static long vphn_get_associativity(unsigned long lcpu, __be32 *associativity)
>   {
>   	return -1;
>   }
> @@ -951,7 +951,7 @@ static int __init parse_numa_properties(void)
>   
>   		memset(vphn_assoc, 0, VPHN_ASSOC_BUFSIZE * sizeof(__be32));
>   
> -		if (__vphn_get_associativity(i, vphn_assoc) == 0) {
> +		if (vphn_get_associativity(i, vphn_assoc) == 0) {
>   			nid = associativity_to_nid(vphn_assoc);
>   			initialize_form1_numa_distance(vphn_assoc);
>   			index = detect_and_enable_coregroup(vphn_assoc, index);
> @@ -1384,43 +1384,6 @@ u64 memory_hotplug_max(void)
>   #ifdef CONFIG_PPC_SPLPAR
>   static int topology_inited;
>   
> -/*
> - * Retrieve the new associativity information for a virtual processor's
> - * home node.
> - */
> -static long vphn_get_associativity(unsigned long cpu,
> -					__be32 *associativity)
> -{
> -	long rc;
> -
> -	rc = hcall_vphn(get_hard_smp_processor_id(cpu),
> -				VPHN_FLAG_VCPU, associativity);
> -
> -	switch (rc) {
> -	case H_SUCCESS:
> -		pr_debug("VPHN hcall succeeded. Reset polling...\n");
> -		goto out;
> -
> -	case H_FUNCTION:
> -		pr_err_ratelimited("VPHN unsupported. Disabling polling...\n");
> -		break;
> -	case H_HARDWARE:
> -		pr_err_ratelimited("hcall_vphn() experienced a hardware fault "
> -			"preventing VPHN. Disabling polling...\n");
> -		break;
> -	case H_PARAMETER:
> -		pr_err_ratelimited("hcall_vphn() was passed an invalid parameter. "
> -			"Disabling polling...\n");
> -		break;
> -	default:
> -		pr_err_ratelimited("hcall_vphn() returned %ld. Disabling polling...\n"
> -			, rc);
> -		break;
> -	}

With this refactoring we are losing the above in dmesg. No?

Otherwise, looks good to me.

> -out:
> -	return rc;
> -}
> -
>   void find_and_update_cpu_nid(int cpu)
>   {
>   	__be32 associativity[VPHN_ASSOC_BUFSIZE] = {0};
> @@ -1449,13 +1412,6 @@ static int topology_update_init(void)
>   	return 0;
>   }
>   device_initcall(topology_update_init);
> -
> -#else
> -static long vphn_get_associativity(unsigned long cpu,
> -					__be32 *associativity)
> -{
> -	return -1;
> -}
>   #endif /* CONFIG_PPC_SPLPAR */
>   
>   int cpu_to_coregroup_id(int cpu)


