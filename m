Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C77A606A334
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 10:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b0etw0a9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jksC52S5Hz2xlk;
	Wed, 09 Dec 2026 21:14:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796811281;
	cv=none; b=f82SJ4Xue9HF/S49rivBQyI5DCmLz00TNrkXofEZdOvEKSFyJPBKlM2U2dkGZ54AaGRmVmnL+Owm2Y3GQxRYdA70SZGJfWX7gQo8MVeMAS9+/DWEcBV2r9krRCxgybqXU4FxhUugdEHEQyhVyUXaOShQOmanmuiWkw7HpCw3KcdJ4s7dPiMukjraYXkEt3/hJ7HK1EnT8zVJ010JPIvfEDWhY1LjKOkEEFueoogQ5vhLrWQv8SON/M5m+Ol6zDJNnEf86ZBh5xH6fTwOc/DCyz0GMV98i/KshRi1tb/3o+otJDfY0kveXd7ANynjeEI6JOpkOuRD2OX6M6Sd2ZNEJg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796811281; c=relaxed/relaxed;
	bh=IZOaKs08PvF5RPCkQpAozx/2rvI/1bzQSg2jLKWDZmI=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=EsArE3cTqhm7NWVGbvzWVtkreKuu6tVVsWpNYCHumt2GxyDitDwVd0zgJpZ6uXw0BmOP4Nx/FpqyIBwyvlJJVIw3o1Baj8NOl1A7tNet9L0l7z5hed9TVDIL8vZfDtXPRTG8ejDuzMrmiXU/sZGwcSzBok4KTGkI4bliKZ3m4ZED70ZS3H3DkeOZmPtZw/LDXRTo3el2XWPbIZTGM/lTwOtyYgGIq92HGuS9Qyq3/qJBh8uJQC0PqDzZEO0mSqSwU/MlX4Vct9EIwsQyF1KfmWXeZZS4FEWHdJHwAt+lOKWeWvnct2XmygL+tE7N4SW83OjmjSgvxaojwXGABjV0TA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b0etw0a9; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=b0etw0a9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jksC42QVDz2xKQ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 21:14:39 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980APS3334390;
	Wed, 9 Dec 2026 10:14:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=IZOaKs
	08PvF5RPCkQpAozx/2rvI/1bzQSg2jLKWDZmI=; b=b0etw0a9api1KnK9lzwFLf
	rgi/cu9kqTC/sGy4OM7LUMPTfB8mCzlaaBdTLpCtTTvAFHuers4+KV80mBQ9Iu+Y
	m97PFJmTjGkJVNk/eAy17BHif3iwxqK6DPQaJS9zEh/XGTMS8cO6R1Rr//FeDBAY
	ioGzQGnMQofmqPlhugTgWZF8fOOPt+Xyps6izbfnONcXpHXv6TGzug/HAyyB3XZX
	ONrgURE2LHByT9bThUlYSmUE+/7eQIuGQU1dTcDDUfPAU512R42lWfAz5Xr6H8GO
	VrQ4qDOC+Panf9xS7o++w0+k65jn0ni1/m887YoGvWeQnTmmniv3bSUJeJ2i11OQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43b5fx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 10:14:18 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YgOS1084957;
	Wed, 9 Dec 2026 10:14:17 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjmgbs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 10:14:17 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9AEEwA32047704
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 10:14:14 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E543820040;
	Wed,  9 Dec 2026 10:14:13 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 17A0220043;
	Wed,  9 Dec 2026 10:14:12 +0000 (GMT)
Received: from [9.39.27.209] (unknown [9.39.27.209])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 10:14:11 +0000 (GMT)
Message-ID: <bb0dfcee-6b0f-4138-b1c1-6b71eb50e7bd@linux.ibm.com>
Date: Wed, 9 Dec 2026 15:44:11 +0530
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
To: Srikar Dronamraju <srikar@linux.ibm.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Nicholas Piggin <npiggin@gmail.com>,
        Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org
References: <20261016110412.1380298-1-srikar@linux.ibm.com>
 <20261016110412.1380298-5-srikar@linux.ibm.com>
 <43101eb7-0e7f-40cd-a49e-c53b5aece66d@linux.ibm.com>
 <axfmOE2FEQ2r0Qtv@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <axfmOE2FEQ2r0Qtv@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfXyK0csPobqBay
 xpiXGrXmBPAXSxrq6sAu+pjW/H0BSHh8/9YEBuIxzLRSxee6vs66PJ5CZI90J8ZGjM4RdrVOSms
 aCY6+4hAo6p2VXU+yPIGUcb5901BkKoVrLG5VO47iaYrwCeaJiKQs4IrzA3wk/Cl7jS4khL6EDs
 0G8rnQPWs401XzR5zC/uigNf2DswMoe+DP5r3o0sdftv0jQrhLEav9RrM+Vsngs2g1nDuDWz+90
 LXG5Zck4pFRfoir3EI5+m5AFS7lFdUkEtfVeloVjswlJlq+XX9sv/hMMuCd/UHxYrRJ7JlRBqw8
 4PqrhpPI7Z0NQmx+s+4jBvQgDHaTBUowXv5ih7vV0URHg9BV8vwhN/fqvC453FK7oqLHYF+paVt
 1YMocQVIlzAW5mzsk9zcSg1MBkxuipf6gx3s9VyhQLPQlZEvSuTf2CZMS/hNLeEZEk7iMX9MAJ0
 HmeU3BMjkxQudx8eUOQ==
X-Proofpoint-GUID: ELkT8HMnyrQHgY2pfkJ75oonsu2RHBEW
X-Proofpoint-ORIG-GUID: mO-m55Nic__NpEhgL-EwVCcX1uOn8XuU
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1929fb cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=TSPzZFzYNcxH6NVlmvcA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX9iNWj7TkniI1
 +33le4BycKl4oZDqCroXeQHLeAQaDvsw4z1H2kLEeHYljQxc9q32LVtaZLoyYjKYSKru7ERxXIt
 WGiLgivhSZISWnWjOuE9kR+MxU8xDRw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090036
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


>>>    	primary_domain_index = find_primary_domain_index();
>>>    	if (primary_domain_index < 0) {
>>> @@ -985,10 +980,15 @@ static int __init parse_numa_properties(void)
>>>    		}
>>>    		/* node_set_online() is an UB if 'nid' is negative */
>>> -		if (likely(nid >= 0))
>>> +		if (likely(nid >= 0) && numa_enabled)
>>
>> You don't need additional numa_enabled check. On !numa_enabled case
>> associativity_to_nid will return NUMA_NO_NODE (== -1)
> 
> Since numa_enabled is a kernel parameter, passed by the admin, why do we
> believe associativity_to_nid() will return NUMA_NO_NODE? the firmware
> isn't aware of numa_enabled construct right?
> 

static int associativity_to_nid(const __be32 *associativity)
{
         int array_sz = of_read_number(associativity, 1);

         /* Skip the first element in the associativity array */
         return __associativity_to_nid((associativity + 1), array_sz);
}


static int __associativity_to_nid(const __be32 *associativity,
                                   int max_array_sz)
{
         int nid;
         /*
          * primary_domain_index is 1 based array index.
          */
         int index = primary_domain_index  - 1;

         if (!numa_enabled || index >= max_array_sz)                         <<< This is returning NUMA_NO_NODE
                 return NUMA_NO_NODE;

         nid = of_read_number(&associativity[index], 1);

         /* POWER4 LPAR uses 0xffff as invalid node */
         if (nid == 0xffff || nid >= nr_node_ids)
                 nid = NUMA_NO_NODE;
         return nid;
}

