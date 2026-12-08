Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B95606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 09:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Sh0NAIfO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkDPD6Txlz2xqL;
	Tue, 08 Dec 2026 20:36:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796722576;
	cv=none; b=QVzFwcPzzwpEfHNjv5wxmRbfnWi5IqRq/VvzhYUd5s7Fk5GwNM8VBaxnhTOlMpbdfrqA41t3/Gn8g+iwzbKvGUxby3itT9o8CzQQS4xAANWIR2h9BOqZsdYdSpzUEdlQVhq/5Dx6fkhCGMDUzLqzx1g1fIiNRjd6GWKDq55t+kxEZ2nuWKBNRZka/c1wJKx2wVBi77Ks3D5DhzWyWSNOtTJTy50tPpy2Q/LqlM2vAYMBllGKzQuOYlBeeWVrdb/73q3ryucRHszkaDUrfEKNkXC87DsLF/p3Jq1jQFbsupmp3GmcPqt6GbvE1+IxJ5Gs2nyvISK7O9+U3o4Eyh1f5g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796722576; c=relaxed/relaxed;
	bh=fB4He/CsunJerB36KIZCdopesjLZ56uv2AwygOh7HUY=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=KyjhZ5P363xuwOlIafyqONs4X2hKCcb9o2n0Yy9wK3WczppU0ZZaCxehdNiOWoLIvMuFOIb+uheaYmXKf3ao3K8ExfGfe4EeUlqaSU2Ngitd9diOJqwD1P2sVVAeIw88wZhHyy9UDiWYwj0Re6fmVUZeZdZCQ7n1ztGp5vRyIikdI/tfOLEMD5LVpOCDFIwEY4ubTtuQuryn3nNYQLTB0uKuU9kmEprSsROT/B56aLXFqrg6tCbNBmo2DmFeEJmtioh3UZ3wUGJmTqzSK7gdckZfMjabVyb7aLVcoryLFwAv41OwSUFlaYeyf38RO4XhrmXyEWgEWp1HAPjKGULkCg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Sh0NAIfO; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Sh0NAIfO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkDPD14FQz2xSF
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 20:36:15 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUhn33167929;
	Tue, 8 Dec 2026 09:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=fB4He/
	CsunJerB36KIZCdopesjLZ56uv2AwygOh7HUY=; b=Sh0NAIfOHaIVHx/DsrJPMI
	GLvwZ3dc/8Mzw6fSbm4nHyMruJHVEYwdXHaqx5fxPIS4aJfxJNvjLhkVdxgT6Lsm
	tlr1E7IhAAdaUYKnL0waQfLe18OxaYq7/4TcLF3FMDGILw/gQFTqSR4YdAf/2578
	HMakU/QCgFlHX1d2rldRRXUj/yr4qrGWtamD8AEpIKq9Jqs3cPr0G3E0nIH4Bj8B
	bQaNB2R9xk5xcx9/s/zAsTOJ1/lFKVqacNWXMh3PRUTT6MyCWMQ3VXOjAaNMnJP0
	695XblYu8Ow3Mk2f/OmHgAByF/hKZHge18uJF7Y68FGWORvUdbkxnl+WnJvRxA7A
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca435jat-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:35:57 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88fN324102899;
	Tue, 8 Dec 2026 09:35:57 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9sgf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:35:56 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89ZqHR32047736
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:35:52 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C966620043;
	Tue,  8 Dec 2026 09:35:52 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D451720040;
	Tue,  8 Dec 2026 09:35:50 +0000 (GMT)
Received: from [9.124.214.224] (unknown [9.124.214.224])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:35:50 +0000 (GMT)
Message-ID: <43101eb7-0e7f-40cd-a49e-c53b5aece66d@linux.ibm.com>
Date: Tue, 8 Dec 2026 15:05:49 +0530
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
Subject: Re: [PATCH 4/7] powerpc/numa: Allow coregroup detection when NUMA is
 disabled
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-5-srikar@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <20261016110412.1380298-5-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXxIsRX6ae0bak
 /zKVwS5WMF0Kp3OhrkkzpBpzs4vzUD1yqgD9IX/DcjnoZQXJXtu59XFHuHEw9aRHRN8xrPq6IHi
 ER0cs27+MS/wW11Vv/SQCaoDQsCymDFGzhY0plTTqPRd3r3QEj3EHv9ZzxXjCXnx/lWq1xbDTfj
 VtYHu1fr2VagF2i1ASm4SBOqaFJRPh2KPwebxQwUpgp/1bOQUnsVmyPmaCFyz6uwqE4CSmNO4jj
 orE+vMmXGPW5Pj1hGgUqZORKEPKYhDlwDWsQJYs0A216A5k0helgJ091nFWwRnq3EZ3/n5/xchm
 MPnmcV2T6P7jhltI5jmBx+3JjUvaSOoy9WY3ng84NNg+kd5PXdEaVu+PKh11CEODDojAl1Hq/PH
 u9DVOCVOwZwwJPgBt3LX37FCvR76IJCukvxN2fHaq7/4NiDLsKEQAyYHwKdrwJ+Pug6VidfyYVo
 gEVy9sid8Tz/vMxim0Q==
X-Proofpoint-GUID: dfR_kk34G7fmdgROrhbPRuaFmUX0QCDD
X-Proofpoint-ORIG-GUID: Lx1le-RB6D3DxuakZBLaUGN7VZMozuCt
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b17cf7e cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=2SuEtwqhtrpOfxiyj88A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX6tXZ4q9sNBgv
 vkjByUwMs2O2ESa7glQzTCIs4Ii02HQ9eyeVbc2SSec1h7YrzkHdA6pdIxP0oe4TKOg7U9vyCTy
 /1nBGQulptHwEatpSmzPqDYqCfs2ydE=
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
> parse_numa_properties() currently returns immediately when NUMA is
> disabled, which also prevents CPU associativity from being parsed for
> coregroup information.
> 

Yes. This is good refactor. Clubbing it with numa_disabled was confusing.

> Move the numa_enabled check after CPU associativity processing so that
> coregroup topology can still be detected. Keep node onlining conditional
> on NUMA being enabled and return before processing memory and PCI NUMA
> information when NUMA is disabled.
> 
> This allows coregroup topology to be initialized independently of NUMA
> node topology.
> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

> ---
>   arch/powerpc/mm/numa.c | 12 ++++++------
>   1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
> index 7cb37cb0c5db..ffdb07b995a8 100644
> --- a/arch/powerpc/mm/numa.c
> +++ b/arch/powerpc/mm/numa.c
> @@ -925,11 +925,6 @@ static int __init parse_numa_properties(void)
>   	const __be32 *associativity;
>   	unsigned long i;
>   
> -	if (numa_enabled == 0) {
> -		pr_warn("disabled by user\n");
> -		return -1;
> -	}
> -
>   	primary_domain_index = find_primary_domain_index();
>   
>   	if (primary_domain_index < 0) {
> @@ -985,10 +980,15 @@ static int __init parse_numa_properties(void)
>   		}
>   
>   		/* node_set_online() is an UB if 'nid' is negative */
> -		if (likely(nid >= 0))
> +		if (likely(nid >= 0) && numa_enabled)

You don't need additional numa_enabled check. On !numa_enabled case
associativity_to_nid will return NUMA_NO_NODE (== -1)

>   			node_set_online(nid);
>   	}
>   
> +	if (numa_enabled == 0) {
> +		pr_warn("disabled by user\n");
> +		return -1;
> +	}
> +
>   	get_n_mem_cells(&n_mem_addr_cells, &n_mem_size_cells);
>   
>   	for_each_node_by_type(memory, "memory") {


