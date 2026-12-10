Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D49606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 06:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=my6j1rex
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlNgg4qMtz2xNT;
	Thu, 10 Dec 2026 17:52:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796885567;
	cv=none; b=Xpiq11g7nlHSU8p5rmVVDzNtjgOF7L3DjEKOT1hoVRLz1J61xkd23rkpVoCuqm9VrFVsiyQjz48gDBgt5ldN3WcyjYIOvm21VymaTI1wmKVRD14nlwC7xVDJ5RbdffnsVsxUM44iBxPxkKaPr/+OGycRxbzurwg7DN/QymI5JApIi3Ruy1LMEhr3/5QJXhYZ4+aruxxA6oWwhErTaRelWyveqQG9BwkgFH/jpSH45+uy106Tj/o2vmuhxL9qag7eq/1rHJYIsD8odfI9z+vDoDHAk6VC+7O2AhFwTJO66KQL1uvnIK/4Sy3vavLTaDg7gL77EpiIQ9aOhPXbMW2Buw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796885567; c=relaxed/relaxed;
	bh=keeE7FYbOoTXr6te6aYrCNJ5CbYBJ4oRr4qSu01Aujc=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=PlrPF/VHyXjIl4nbqTBsFdT/2O8qbAI1V+NZqQyg8NGx7qrJ6t9SJwOKNwAmWXb/idnVocMdyf+t+Ea/PRDL/dBqosD6TZo19xmPF6vrGfPUTq4Zs1S0qWg1+/VjsKcmimU4D6LC7IRD9ZFhDXQSxGz7awlmlqzQ0CU1rSm/3pfdsnHGwVRPM9OnaHUrZDIUb5m8z9atrMkfXxMEvvRhRiVbI/iT4PX2qfbUViYRWMC4bE8nG8TKjtOiSVz2YhH2tN0KHZRHt/1ZLYUGedPZwLV81KqccYMQiaxsSgGCNlzVAdDydZsduFuYgU97qfgTKkukvaeMOh7DlEYDku+N/w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=my6j1rex; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=my6j1rex;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=maddy@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlNgf2vpDz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 17:52:46 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5T3Ds4142040;
	Thu, 10 Dec 2026 06:52:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=keeE7F
	YbOoTXr6te6aYrCNJ5CbYBJ4oRr4qSu01Aujc=; b=my6j1rexVF2cX3y6mLUqyg
	j4OZw9H2zAOMDkztZSwCYS0cvxIsle2C3lFkd+cIEA9uuZbm0vBH2dRnNXDvNJ8/
	B1YCyLuGb0huWSY6Krgl7zBqcRv1m/EaTUBDLVOIC0Qkmi6H8sopDjPdc8z2lSQt
	+I6zZev6jRh9y7qvXYUB6RjGOy8owJD7dSciFb18QMqFp+WHtytCRbfLUAu+nWr/
	dD4z7qJjlBoFrLzUyl0y0WR6UBb+kniLDQpaBySyMJf5OBIWnFyBXEBQr5uUp//M
	7dHL+qq5Z/dhrLjzdFQmDz2hrsut1B0oudJMZV3nV562wpU82lFSzfu1dVBwAhng
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab47v4g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:52:36 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA22asY1052802;
	Thu, 10 Dec 2026 06:52:35 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6cq2b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:52:35 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA6qXHN17040062
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 06:52:33 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0B3105805C;
	Thu, 10 Dec 2026 06:52:33 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4596358054;
	Thu, 10 Dec 2026 06:52:23 +0000 (GMT)
Received: from [9.43.115.185] (unknown [9.43.115.185])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 06:52:22 +0000 (GMT)
Message-ID: <c2727c2f-3b2d-437e-9017-30a58f874404@linux.ibm.com>
Date: Thu, 10 Dec 2026 12:22:21 +0530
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
To: Mingming Cao <mmc@linux.ibm.com>, netdev@vger.kernel.org
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
        ritesh.list@gmail.com, sshegde@linux.ibm.com, nnac123@linux.ibm.com,
        andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, linuxppc-dev@lists.ozlabs.org,
        horms@kernel.org, davemarq@linux.ibm.com, haren@linux.ibm.com,
        ricklind@linux.ibm.com, bjking1@linux.ibm.com, shaik.abdulla1@ibm.com,
        willemb@google.com
References: <20261201190216.62407-1-mmc@linux.ibm.com>
 <20261201190216.62407-4-mmc@linux.ibm.com>
Content-Language: en-US
From: Madhavan Srinivasan <maddy@linux.ibm.com>
In-Reply-To: <20261201190216.62407-4-mmc@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfXwPD7n6856eKb
 UUSyly3fh+cP5RPFFS7DqMGUYUbUnWIqvWUztYlxh9CeGpW6NagRxcgdnvqqDHmdbQ614mCmZBR
 J1cXeKI66ujcFVfcvZjLJaAN7rZ/pg0yolI7e+o8rSngKXbS3jX7Oyag20L0keTkZwlsrryw3/G
 H8+qnxt/Z6JnXoZAwljzdlM+Ip1fyNjbZWyJeufSL+Ri3kzCNpl61sL8p0dG20usTdb9LB/NwXN
 DIi628TZis4h5MwfAHd2PBjPP7b5L8UHtFQ9+XuxLW1y61ohhCIgd+qnI5ByvBw64jnf/nF6gOl
 BMKiq+0Q5YkeX4QCVPBY/uFFlxV8CjCx9eo6RkLqO7VLn4No6MpA/60SlpaUALLVPqlzP81HvZV
 uf/8iGUnnGWhR6EOtxsRUxBD1V4SuJXhjg6AtqBmFhDkkBmKBR+wUB4DaWkC9r8Vio17lu4uPE0
 3h9Jl5Dl+Qke3PeYTsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfX9fgysi+DNf6D
 tX576NYJ+CdHPTO/tchwbeWUnE4L9+WNJVL9aK77gWeuOE2Fb9UlK3d26/M3NToK4W5FiozBMfl
 PL4CMWxPgaaK6Y5X2n4l7OAY5d6tMm8=
X-Proofpoint-GUID: r8lwPYIxg7tVpmklsro0vAhO8WEz0uWe
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1a4c34 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=jKdkmWsFaND6q9GBLkkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: a3dARDCxsAshc0yQDexjRji4a3bFtMVN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100025
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/2/26 12:32 AM, Mingming Cao wrote:
> Power11 firmware can give a virtual ethernet adapter several RX
> queues. Add the PAPR 11.20.00 hcall numbers to register a queue, add
> buffers to it and free it: H_REG_LOGICAL_LAN_QUEUE (0x49C),
> H_ADD_LOGICAL_LAN_BUFFERS_QUEUE (0x4A0) and H_FREE_LOGICAL_LAN_QUEUE
> (0x4A8). ibmveth uses the first two later in this series; it frees
> every queue with one H_FREE_LOGICAL_LAN, so the third only completes
> the set.
>
> Raise MAX_HCALL_OPCODE so hvCall_inst counts them. KVM's
> enabled_hcalls bitmap keeps its size, and KVM implements none of
> them, so KVM_CAP_PPC_ENABLE_HCALL still rejects them. The
> tools/perf powerpc-hcalls names will follow separately.
>
> Signed-off-by: Mingming Cao <mmc@linux.ibm.com>
Referenced the document for the HCALL numbers and seems to be fine.
But have a follow up patch to document these hcalls in papr_hcalls.rst

Acked-by: Madhavan Srinivasan <maddy@linux.ibm.com>
> ---
>   arch/powerpc/include/asm/hvcall.h | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/arch/powerpc/include/asm/hvcall.h b/arch/powerpc/include/asm/hvcall.h
> index dff90a7d7f70..3b3cc9ed20be 100644
> --- a/arch/powerpc/include/asm/hvcall.h
> +++ b/arch/powerpc/include/asm/hvcall.h
> @@ -362,7 +362,10 @@
>   #define H_GUEST_DELETE		0x488
>   #define H_PKS_WRAP_OBJECT	0x490
>   #define H_PKS_UNWRAP_OBJECT	0x494
> -#define MAX_HCALL_OPCODE	H_PKS_UNWRAP_OBJECT
> +#define H_REG_LOGICAL_LAN_QUEUE	0x49C
> +#define H_ADD_LOGICAL_LAN_BUFFERS_QUEUE	0x4A0
> +#define H_FREE_LOGICAL_LAN_QUEUE	0x4A8
> +#define MAX_HCALL_OPCODE	H_FREE_LOGICAL_LAN_QUEUE
>   
>   /* Scope args for H_SCM_UNBIND_ALL */
>   #define H_UNBIND_SCOPE_ALL (0x1)

