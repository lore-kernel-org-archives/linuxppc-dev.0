Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B948A606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 09:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KHHF4zRj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkDKR3Rczz2xqL;
	Tue, 08 Dec 2026 20:32:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796722379;
	cv=none; b=ZVu7T9eZce622oHnwTrfPqE806PGi/bZ8iDYfd8Ag2FA7VsZ+5rJ/mxv0QROFMQvn8a1clZblWv97ba35jAJNChDqGg+aHZbSiFOxLs0ah16tAsWSYpFQMEerykow+7KA6sg4AtvXCQ0i2ZoE0z62FFIxC2m/ozFKwdo1jVqT/38hujbzRrAxNufwLqu6gCfVxj272Ckv9GgN2J6XDjCi6cwn14hn6cD6yNTrjKx49jNcIp40KzTd79cuhz6P4fR2PM8kemkmDY4whZFQstA5I7PuR6b7fPu0dJiYhjtHDyNGzSgZS4ff6N73iPBDjHAwbcOWxvZli7pcl2BjqAXRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796722379; c=relaxed/relaxed;
	bh=yJmrQzAx4wN4F/jAnDfgY93SNa8DduYwAf5Cl09+g+Y=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=TS2mgT9ebdOK2xFgkFt9ssrDXK7rIolLp0OfF32lyNN8ufN/xJjp1IxANsBXIR65Vm7AyY/EOrPAx7raLShr8IwI3JLvii4Ihz7P+XQRQBFyrfuCv/ueaCQLygocoi2aybGoMP2ZM2/TO9n2KC644ExNDK2Gwzi2ymGEOWC/IGH7VKNag1REIa2YEFE0Voze5S5mTtFoYfdpLJeuzcou1EbhLToe/d4HT2YSx5WkDTvCibN3XamCBnj2sAmuexG6B7jwodyNzclj+CKhWcblzBtoJt/+1FHNUEURp6267o72KBXrgxs82d4vzaqkc5e62ueE+WcI/E6cDj+F6inigA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KHHF4zRj; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KHHF4zRj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkDKQ5S8Xz2xSF
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 20:32:58 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUd5Z1380880;
	Tue, 8 Dec 2026 09:32:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=yJmrQz
	Ax4wN4F/jAnDfgY93SNa8DduYwAf5Cl09+g+Y=; b=KHHF4zRjl/BhcZOzluza8S
	3gM1hoaG33ky4q54ZtA7lZc6F28wHQf0Hf6egBb4OT2v9idoBeOUAduThjQ5hKeZ
	GtagBLkD/zeAYYk8/0J+hD+WjqqPeHmp7KEWH6eN9BeZRuV9b9DK+PHrtI65y++E
	ZK0fFRy7KKw639/ZRzV2sT2hecyPvFaelH22oJNngCaTyB2GPekO84QHgiN8x0BT
	+oLMvwDpGPuN8+kfCiUMuSmCfQgWuDeFfNDIShwPxeoZ29aDZLn0wVNIVxn6t006
	7OX5sCAGoTqwD0iUsWL5G/dmdQm5CtLbGqojnk8GMrAtmmN+8wEaf2zcxoZA2Sjg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qnfg3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:32:45 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88PdXd3029640;
	Tue, 8 Dec 2026 09:32:44 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxsjtm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:32:44 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89WehD39387430
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:32:40 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 95B8420040;
	Tue,  8 Dec 2026 09:32:40 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B5D3A20043;
	Tue,  8 Dec 2026 09:32:38 +0000 (GMT)
Received: from [9.124.214.224] (unknown [9.124.214.224])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:32:38 +0000 (GMT)
Message-ID: <87ad96ee-7dc3-4700-b8ae-198903634214@linux.ibm.com>
Date: Tue, 8 Dec 2026 15:02:37 +0530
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
Subject: Re: [PATCH 3/7] powerpc/numa: Factor out coregroup availability check
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-4-srikar@linux.ibm.com>
Content-Language: en-US
From: Shrikanth Hegde <sshegde@linux.ibm.com>
In-Reply-To: <20261016110412.1380298-4-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: j1w7HZbZlWRtPz9Hqi2hQxQqg3Brmpkv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX57azbM5kMiva
 lKE1a4CcUl0d0Ikv96VfzR0x0jZb8beVNw2XPYTnmCiWcnqRkvse9XJjvf5VXNwdpdbtsJUSFyS
 Ptf3XQy0AVsUUw37aep0I6B4H1UnvqMHRkrISmiJlqiDl82IiMoymPEoZPc6jbI3402Rj+oRIxZ
 iDnoJdxUn4Fivx2R7kMb0DkokttJEz0HXyI0uIU4FQkmsLIv0S5yAiPSYnyCfXIPsdOqS/hC/I6
 lUpNCpzDD1gF9MhQpMx3fS5TziPWVLZLaxEbd3QElfhtImsR9/rcxyG2RiQZY5T0z69fGwWCVZL
 GSSyxz8TRKgYtVH8p78wL+vQUHrnsf0gsaSTPvGQa5NL9s++0tiB2siBdbmYHxsvXNbn4E6xdbf
 OjKHng+LoVJwwsOz7beyjBeAVYMtL4BDRyrZ9wnFyubjlCAkm304hVxr6Ph7+Gq1SO6LbeLyW3+
 1qGSQKJCBzfZ4JeS/ng==
X-Proofpoint-ORIG-GUID: Mq9mrhvCmoiUMSepy__vHqAegUA4jtxj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2W3lX5/YLuTg
 24dM1Cbq54La6+PcojYQirhinHjJcplDfVUFt6berecWIuyCtP81pmqz5bbngn47P9RD8Dqq1mS
 XkqbY2vwW4TD0Wy8LJk9IUx2y27rcQ0=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17cebd cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=ifmmklreyHHmJdlyXOgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10/16/26 4:34 PM, Srikar Dronamraju wrote:
> Coregroup information is present in the associativity hierarchy when
> there is an associativity level beyond the primary NUMA domain.
> 
> Factor out the check for the presence of the coregroup associativity
> level into a helper so that it can be reused when determining
> coregroup availability.
> 
> No functional change intended.
> 
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>

one nit below.

> ---
>   arch/powerpc/mm/numa.c | 13 +++++++++++--
>   1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/powerpc/mm/numa.c b/arch/powerpc/mm/numa.c
> index df3b51a1beb4..7cb37cb0c5db 100644
> --- a/arch/powerpc/mm/numa.c
> +++ b/arch/powerpc/mm/numa.c
> @@ -889,6 +889,16 @@ static int __init numa_setup_drmem_lmb(struct drmem_lmb *lmb,
>   	return 0;
>   }
>   
> +/*
> + * Coregroup info is present in associativity property just after
> + * primary_domain_index. In dedicated LPARs, coregroup info is present only
> + * if primary_domain_index is third from the last or earlier.
> + */

make it as always inline? compile might, but maybe good to do.

> +static bool has_coregroup_level(int index)
> +{
> +	return index > primary_domain_index + 1;
> +}
> +
>   /*
>    * If hierarchy extends beyond primary_domain_index + 1, then next
>    * level corresponds to coregroup.
> @@ -899,8 +909,7 @@ static int detect_and_enable_coregroup(const __be32 *associativity, int index)
>   		goto out;
>   
>   	index = of_read_number(associativity, 1);
> -
> -	if (index > primary_domain_index + 1) {
> +	if (has_coregroup_level(index)) {
>   		coregroup_enabled = 1;
>   		return index;
>   	}


