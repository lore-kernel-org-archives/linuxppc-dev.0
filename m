Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A94606A336
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 09:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bHgJY8AX
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkDVL60bMz2xSF;
	Tue, 08 Dec 2026 20:40:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796722842;
	cv=none; b=GftMo23jlVQbXN2nainu3ZbWAD7VW4t5dEIe0uxUbHBVP3Bq41bF2W/ry9fzPlGHO4zloVCdfr0agnIPcXtQ19aDUiXe/yX7c70j0PVU9BDrB7obhl3J1EXaF8WPr+es0q4HnJ3Dph4uWEXQyP2GyFL69hQa8vAhcdqu0jwyGzpeCFFTn4PtrCB82myT5I+DNepdEWmIInSMTjktjv0i6PTm3tJNlmdLXe7l7UBx94RS0mivRVvc+0liokBRnQAu5fUpC9DPi5STrNcEJ0WWXHnfBgBTKgjdVdrBABTJjzxxDWy1o4Ujj/mxwfA7LAV2dabZcFZ6EXd/pgdlQDhAsg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796722842; c=relaxed/relaxed;
	bh=eWUB+394YsiJNY/i/ffhVwxQuqRrkPk5OuFhaHqwtuI=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=n3vpz7+Tl6IyWzGhMha+fuB12AF4nKJZxtThKt9OB52IB/b5anwJuGgVJQTMM5Urro5od3/+kJ1ApqTH1nz6+Bt/ru3w7Fkk79T5T/Rzgdo3JaK7pPG837Exr8BhM0y4S2ZTha8Pd8CJ8QYrxBcc6Xw/qlC+42+hPYOeLR8yvaf+vJLFzIysIpQUj4p8FiSMC5X6kTRJvPPBKmjOIvx5v8qE8jU141IdcbYUGd/M403tqD6iS/YZLs9hw/erIpY8heZVpeCDN2FXxAk9tevBPX5hJ962N5buX+n3GHTAixHOhkuAP2nu/Jvlus2WIrqpsYWhc8sbpNK5+aeatP3WPg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bHgJY8AX; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bHgJY8AX;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkDVL0FWHz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 20:40:41 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80LUPP3603682;
	Tue, 8 Dec 2026 09:40:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=eWUB+3
	94YsiJNY/i/ffhVwxQuqRrkPk5OuFhaHqwtuI=; b=bHgJY8AX+eqzlX2FfbQQ4k
	+9tivme5+SYEOs7J9g2qNNwhdeuX5cmf2x+GeVLd43ROawIqwSXRDX77GKe0bmPl
	nyGWsqCPEgjEecip+3KLpAVWsu0R3OqTHc0B9gZvcBG5vBvambTBa8M+oinK8d/q
	vM7iqOeNsSfgwWjZKwUPBeQQMfKIgMQU/LwxfqV/O/uDtjUnMvjHqGvwBI/Z9efY
	UBNeeKMVfdAzMo4prFrAFvT01qHmKldBh2gWNGhR5t7QTZcZFRIwPKYLlXHj54L3
	Qfyufx4A6PHYbHrsoeUYA62X1IBY02JTyqUo+cUZ7Rsue3YgGRGWEGtW7RtMUgRQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78u9tg7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:40:26 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88g3Ls3029615;
	Tue, 8 Dec 2026 09:40:26 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxskr6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:40:26 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89eMoH55968060
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:40:22 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3BDAC2004B;
	Tue,  8 Dec 2026 09:40:22 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2F31220040;
	Tue,  8 Dec 2026 09:40:20 +0000 (GMT)
Received: from [9.124.214.224] (unknown [9.124.214.224])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:40:19 +0000 (GMT)
Message-ID: <a2a4eea8-4573-4f69-948b-ba851fa5186e@linux.ibm.com>
Date: Tue, 8 Dec 2026 15:10:19 +0530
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXwGVjhz22rg30
 +CRM6PwsJcIMskw99plJx2BsG9FSKSiPSQOcveMbFSadIv8Ez/UdUJ1O7u8NCgE7XLwhpb7OFfE
 Bdc1O4EZ4qfIAxM4lSbr20mOCin5Wlp2jm9axlSZ/iO5+dwR9wywRnAVCy3Pbul+cisxrQ8wj1j
 BjpFV2nRw4t7fO/6ofC+Mq09pEXnSPbPfWxfjeWcTc2Qx7pjWT5nOutecMYjTzEitXW9Mov5yIW
 nwuAV8Tk5H4q1OYdS4rlsSLlVLHihpBx3fYHpOgldyFC2t3NV23vMna8wqA2XhR3A0eGvJGfAfI
 shx+9NLzpC8ujh1t+RWyvpamiBnkTuXYyJDgrtKqMhT3T8+VwSvqX00810nUY+v//4c2fTQC8cc
 QGRkCNeLGico8AtlIA2VIUPjnMfQ11aDULjDUsm9I3Av3R3ftREaH1Bp7I9MeZ/7Qe1pc/M0rNq
 s+1n0qO/iGyzZvhQ2iw==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b17d08b cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=TWivORXz2jD2NQRf0P0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 6IZj90oJzSXap-5AXMh4IBO3yy43yi3R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX4jpoRbrGMHWP
 TErQzivYugLKhv4/aixLAM8GbUC6sPtEjf/F4wuekVKP6/aC9+/++btO1wbbrxxbnXDkXZSffmf
 EsZH7XLxeD/x5XqvyYDcQsHAUpzo7qI=
X-Proofpoint-ORIG-GUID: HIzN5kiWJNga6r3QdQxIC1QPq9MCrIsP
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

s/cpus/CPUs

> +	 * init, we need to know the node ids now. This is because
> +	 * each node to be onlined must have NODE_DATA etc backing it.
> +	 */
> +	process_cpu_associativity();
>   
>   	if (numa_enabled == 0) {
>   		pr_warn("disabled by user\n");


