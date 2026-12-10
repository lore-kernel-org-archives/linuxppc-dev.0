Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D78C606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 17:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Xb+qGqSt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlfH045fgz2xmV;
	Fri, 11 Dec 2026 04:05:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796922348;
	cv=none; b=gU/0qFZyBB406Qxjwsb75xDOqpzkMjXp0INZ+5wE4y2bVzfGEawJT0IVZ4jV8EYJ2sispgrEldgHKMeMjBxIfVT1LW6/v6/wNwiPTOElXlxJqUXM3gmsjFKM9gfmrKZoZUinEy4KWb0u+lPehL0S0ISUlRPzDUOY0rnDOOm1XLVUlnEIr5BAujMhn+EKJxXPrY88nHsmz6iFuOLeV5rWNyIbYAAws0whUDA8p6ZYMdRMjBJCoun489n66jcM/U9nBbZYXhzoO1w90mY6OgzaxDwlYrYGQTCxQKV96hKoif351geEs4yd/Je4jcjak1M68KhTPs2EelROjjTdHwekhg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796922348; c=relaxed/relaxed;
	bh=bwEfT2LfOK3IoDXheh8NQDi4fY95vX829ElssB2nfsY=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=J65NbDIMd+6xj91OxNXArScpL/IssYRCCMMr3+GauB5opUh8dMkG5eHw6Kf+vM/wYaQAZKFpWzqKg9uUTjuGDhT/vIzMB+MjPXeJ2U3eSJjQVG4WduVo9IgnqjLhOGV5evqUUHPtFHeSHwxyJsAmQnXsN+kLKFYQZqXiLI6b2vbYe88M6D4l7CFIOPsmkIIMcMWb2yPVJTlltyOQ6km0kimA2NZ5cRaWxQE7vGDnT8MhOlXwgl7ukVeCE1g402IUrjctAWrGWyZdp+AuwaLToNE/3xaZeuf2oOma1CzblwvP7P/VTMeyafswTa3Pl8ZczRMMJqVEw8lLp6R1Vh6Hgw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Xb+qGqSt; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Xb+qGqSt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=mmc@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlfGz582Yz2xSF
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 04:05:47 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD2FER3494833;
	Thu, 10 Dec 2026 17:05:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=bwEfT2
	LfOK3IoDXheh8NQDi4fY95vX829ElssB2nfsY=; b=Xb+qGqStVhQK8TMECM6FnK
	556urwppaUCTBfOAgBBgkfvWdPAd/zKK+EU1FN5p3tdw61rqnloufsr/r1DeAsF5
	XhvrcRi2SMnhYw8R9DvmlEphMIEu27oAPd2mIk2wXSZz/ax8NDNVFBZzvsBXKlqX
	r8ehYWcpEK+f33/LLrK9tvzQyGb9y5+Flsgj9xQUWqjK0ZlKflsB/NTXQ26bdYbt
	RSpQfAlJl1A/HxaUpwUdEzOfp5mYNE1CMiF5/FhgU4/dQvMA66lzb8ezLb6Hegk+
	TzyZ6OmwDpEtRN3V+u698oa5HVV4cZMk8ds187OsLGb7jWjgJmeFMO9U5hEYDfuw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qpvnb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 17:05:31 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGNM2j1052946;
	Thu, 10 Dec 2026 17:05:30 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6eshn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 17:05:30 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAH5Rfs5112816
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 17:05:27 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 957F25805D;
	Thu, 10 Dec 2026 17:05:27 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9EA495805F;
	Thu, 10 Dec 2026 17:05:25 +0000 (GMT)
Received: from [9.61.252.3] (unknown [9.61.252.3])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 17:05:25 +0000 (GMT)
Message-ID: <b6da479b-b225-411a-9c97-206720e12114@linux.ibm.com>
Date: Thu, 10 Dec 2026 09:05:25 -0800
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
Subject: Re: [PATCH net-next v9 03/13] powerpc/pseries: Add hcall numbers for
 multi-queue virtual ethernet
To: Madhavan Srinivasan <maddy@linux.ibm.com>, netdev@vger.kernel.org
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, sshegde@linux.ibm.com, nnac123@linux.ibm.com,
        andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, linuxppc-dev@lists.ozlabs.org,
        horms@kernel.org, davemarq@linux.ibm.com, haren@linux.ibm.com,
        ricklind@linux.ibm.com, bjking1@linux.ibm.com, shaik.abdulla1@ibm.com,
        willemb@google.com
References: <20261201190216.62407-1-mmc@linux.ibm.com>
 <20261201190216.62407-4-mmc@linux.ibm.com>
 <c2727c2f-3b2d-437e-9017-30a58f874404@linux.ibm.com>
Content-Language: en-US
From: mingming cao <mmc@linux.ibm.com>
In-Reply-To: <c2727c2f-3b2d-437e-9017-30a58f874404@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: DgWo8_o1mYeGxQ8S91F-FhSdDkgBkxGo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfX0JGg05oXqW87
 7vTw8XAfduzM3gQu1ta62o7ZOzT7gTgBqrZrtS7BbxPL/vQJpVpY8XUYt2DtjSs8PdyeEzvwkbV
 IAGg722dVgoL+Tle3gM5Nlx3dD5+LkMnUGgT9HnFMAImnrps+xkG/9J/734W/bFW9kMR+c+SElv
 ZZM1T79NMgVltfziCpJSn5a/Bifhb/T2A/i+P+2oupFOdpwmFKJRZ5D/x3bWAzl6GRfObAJVGaU
 BQVlWfSxRAPerBfi6CRWO+YtdvDSPzXD/+j8Ska616BHU/EJTdIznAQxU+poCJyeJGvNFVpXMjC
 SEcH2WIPmitf+1EPUTr6TEBP4K/QaWnQGyoZlDKR1naG46MjNzRtziU9CjnGLcLy2eYOBmltRk/
 GZ+nUBnhkI31syPTgxb71uyXWXkytniUkmUuAUaU6/WbSQ8vYwWWDmzgQAsOuxIi6U1Dzds2oWf
 U1Xm2XT3yhag8JaOUfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NyBTYWx0ZWRfX+rrNgfUt7e/4
 zdDjnRj7UVr7t5VlRLLdDpxKGAXfZkk9OPA7PzxILnnfepGcc4EjI6hWDRaAKW0Qj74ZijL+CV8
 eoZh0SRJuZ84xGSJbUWqPm2lkTN6JYE=
X-Proofpoint-GUID: DGS9Bo0aGQAb1wghCb1zLOLbFQDHs2XY
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1adbdb cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=gzSxgIqZFlKNaBrKgd0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100067
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/26 10:52 PM, Madhavan Srinivasan wrote:
>
> On 12/2/26 12:32 AM, Mingming Cao wrote:
>> Power11 firmware can give a virtual ethernet adapter several RX
>> queues. Add the PAPR 11.20.00 hcall numbers to register a queue, add
>> buffers to it and free it: H_REG_LOGICAL_LAN_QUEUE (0x49C),
>> H_ADD_LOGICAL_LAN_BUFFERS_QUEUE (0x4A0) and H_FREE_LOGICAL_LAN_QUEUE
>> (0x4A8). ibmveth uses the first two later in this series; it frees
>> every queue with one H_FREE_LOGICAL_LAN, so the third only completes
>> the set.
>>
>> Raise MAX_HCALL_OPCODE so hvCall_inst counts them. KVM's
>> enabled_hcalls bitmap keeps its size, and KVM implements none of
>> them, so KVM_CAP_PPC_ENABLE_HCALL still rejects them. The
>> tools/perf powerpc-hcalls names will follow separately.
>>
>> Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
> Referenced the document for the HCALL numbers and seems to be fine.
> But have a follow up patch to document these hcalls in papr_hcalls.rst
>
> Acked-by: Madhavan Srinivasan <maddy@linux.ibm.com>

Hi Maddy,


Thanks for the review and ACK!

I'll follow up with a separate patch to document the new hcalls in 
papr_hcalls.rst and submit it to linuxppc-dev after this series is merged.


Thanks,

 Mingming

>> ---
>>   arch/powerpc/include/asm/hvcall.h | 5 ++++-
>>   1 file changed, 4 insertions(+), 1 deletion(-)
>>
>> diff --git a/arch/powerpc/include/asm/hvcall.h 
>> b/arch/powerpc/include/asm/hvcall.h
>> index dff90a7d7f70..3b3cc9ed20be 100644
>> --- a/arch/powerpc/include/asm/hvcall.h
>> +++ b/arch/powerpc/include/asm/hvcall.h
>> @@ -362,7 +362,10 @@
>>   #define H_GUEST_DELETE        0x488
>>   #define H_PKS_WRAP_OBJECT    0x490
>>   #define H_PKS_UNWRAP_OBJECT    0x494
>> -#define MAX_HCALL_OPCODE    H_PKS_UNWRAP_OBJECT
>> +#define H_REG_LOGICAL_LAN_QUEUE    0x49C
>> +#define H_ADD_LOGICAL_LAN_BUFFERS_QUEUE    0x4A0
>> +#define H_FREE_LOGICAL_LAN_QUEUE    0x4A8
>> +#define MAX_HCALL_OPCODE    H_FREE_LOGICAL_LAN_QUEUE
>>     /* Scope args for H_SCM_UNBIND_ALL */
>>   #define H_UNBIND_SCOPE_ALL (0x1)

