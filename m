Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A725606A680
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 13:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LLq2QuRH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpd9c6XQyz3c01;
	Wed, 16 Dec 2026 00:26:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797341188;
	cv=none; b=J4GfBYeoyB2a+g2lXBEkePcLXNTWYoIQWVF1A0SHVgVp3QF2wdwuUO+Ca0wkSsiPkoYgjm9CigVw0G7sMFvdUYFPI4UgeuZkFK8V1zA6vBTKJujqlEXeTDUpOVErTE8gEWCtRBbyZmyC0P1ZIy2LO66qbrA8C6s4X5o5g6gNik8cVK4NebqUG5H8aBoUsU8SV5RXqba6iyQkYVYGW44SeUHfXL8Q3KUmVB2LbCexqZU0tStI7BrW2fhlHpNjtxY0vzB02IdbQ4PwmShjcz3MckTNikAnmLgaCXMnIJrfnbTPUgkyKFn+gwmRaG318yFpkSbiAFcnGFnsXrMHv/ThpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797341188; c=relaxed/relaxed;
	bh=7kpnUZhDKXMWhz1E2pHN5KDRYjmLQV7ttbwGWbHuIKw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=QRm/rBb6K5qSp0NEqbPVNKzaCpUWwvKFv95L/EcOCihj+08qEubFSP5UauLrvvuQ8gCQBFYxaZ+sVaXQFd6VcrmaVUYsKasOlmJhnaXmMuAyLRRygFRkuG6GN34bo1BWUHAVBjj5cwvSTnCRf9Du3M7TWk8YPFvU+U9rxsZdIiPOr2QMfBm5d6p6JBsP2IECYv/dTBYVgCVzRVxJclmK5KVb3HCtYFxY9ZL46Y2vLZsWEAvvpZ3NSkvFh++mnyN8eorWAqQ9nSsGyECdkKAMdHyjSD88ogCtyxwgS7Gw/9Ys6bm3tLzMP/BB7NV3MKy5+XPZiExdVBkztj9w120khw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LLq2QuRH; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LLq2QuRH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sourabhjain@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpd9b1Nxhz30VQ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 00:26:26 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0Dbj604830;
	Tue, 15 Dec 2026 13:26:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=7kpnUZ
	hDKXMWhz1E2pHN5KDRYjmLQV7ttbwGWbHuIKw=; b=LLq2QuRHu2weS4AaDcs2aw
	Hx4cjHk56eqVmC3dQvr7X1umsYb/rcIeJpntFZYLoGJaPhwCZosHv7TFSsJU6Fgd
	ywl6b/KgkzgWpEfgSDJsUkXEuBTfWao7JA8bhfz4BaIxj5Qz+8gv2vPlsiDOL914
	DvVpldJXPGnapCGnDWRt6Ro2BkwUgd2+8u1BQ9vD1oSOH5j2XZESLGqd9hNfXMbn
	IPlOY+8Kk7Cu5jjXIyYn5WgM0Ve+G8Di4I2w1yvjr1JBZrq8uti09H5fMM1vf5V+
	jtMFwudFuLzhu7RCsQbJcO1QQrgLO5i0A69AFD7ScO9RI0KFrPy8B/vegfL/N82A
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw7gmg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:26:09 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4RF62507256;
	Tue, 15 Dec 2026 13:26:09 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9yh9sh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:26:08 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFDQ6LF24838856
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 13:26:07 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AF90358059;
	Tue, 15 Dec 2026 13:26:06 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B7D9558058;
	Tue, 15 Dec 2026 13:25:58 +0000 (GMT)
Received: from [9.43.33.217] (unknown [9.43.33.217])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 13:25:58 +0000 (GMT)
Message-ID: <c50c866c-167a-489b-8f1c-c8fefe3476af@linux.ibm.com>
Date: Tue, 15 Dec 2026 18:55:56 +0530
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
Subject: Re: [PATCH v4 0/4] powerpc/kdump: Support high crashkernel
 reservation
To: Mukesh Pilaniya <mpilaniy@redhat.com>, linuxppc-dev@lists.ozlabs.org,
        maddy@linux.ibm.com, mpe@ellerman.id.au, ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
        hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com,
        venkat88@linux.ibm.com, stable@vger.kernel.org, haren@linux.ibm.com,
        kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org,
        akpm@linux-foundation.org
References: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
 <d853ad68-cf18-4d94-89a2-d1a137a6693d@redhat.com>
Content-Language: en-US
From: Sourabh Jain <sourabhjain@linux.ibm.com>
In-Reply-To: <d853ad68-cf18-4d94-89a2-d1a137a6693d@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b213ff2 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=Q9gjguzfAAAA:8
 a=JfrnYn6hAAAA:8 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=92T6KlIqAAAA:8
 a=3KkEyyzgXh61swlaBO0A:9 a=lqcHg5cX4UMA:10 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=fRmZstU1dMpfLDatDf21:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=dAVT6Dem0QRoua7Y0Xd5:22
X-Proofpoint-ORIG-GUID: -WV_n76a3aXG6KoVa-KN-jTIsa7Z82hs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX1fW3s+tsFOVA
 RjogFqyQyE5zMBvPP8Hqoe3VwMmRJc8RPaFhpMUR9XUi42BBqW8nGjFRiAsZgLdd1KgX6dEqRPI
 +wTYW/Rfn8GaBKi/7kUrOIUfOk5Sn7M=
X-Proofpoint-GUID: RncjyLDuTSeU0SkEgLSM3KYlLQshZOXI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX72TjpVmlVgOY
 LTs5F2sFpbqb/AVbh2N+0wYZX5YmF3dEuErnxiGZgrzCESP0PpitWu4w4MVzXcIOntLfDVw+EPI
 1FJ/I8szFxe63DKdcIqA5esOmDCiEb+5PlLrYKjk0PAsIyJWLl4rQZMDFtGhJvNV/mrt9K8RYyP
 6RRw9MiOGOHZa6sb3r3n1U05amxTVaY1kFtZOLM58IUBRa1l4jMbV5BRKMLMR6M1VlK89EEmidw
 4aIub2BwgYELNifDmRXB3xJE5JGFLpR+c/3JV6GNYdyct6OcJklFT0r8BmqDXvoPDwuN8kiF4Gm
 ySHS4TR9XeM1IvYe01C7OKlZKI1kNoL5CXwKylFNDBVGyYq02TCVFDRvlO3LeGHlkAFqF7J7zv4
 k59UezMuJOyqCGmm0J5cZGJz8PK0Spez/2SJFLgel/eH1f9BOO7SpNG0yPqtIebv5BoxqeWoOtP
 2sCZ2ACMbFJCLRa3gMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150051
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

On 15/12/26 11:49, Mukesh Pilaniya wrote:
> Hi Sourabh,
>
> On 14/12/26 2:05 pm, Sourabh Jain wrote:
>>   Content preview:  Add support for reserving crashkernel memory in higher address
>>      ranges using the crashkernel=xxM,high command-line option. With this feature,
>>      most of the crashkernel memory for kdump is reserved in high memory regions,
>>      while only a small portion (64 MB) is reserved in low memory for RTAS usage.
>>      This helps free up low memo [...]
>>   
>>   Content analysis details:   (-2.6 points, 5.0 required)
>>   
>>    pts rule name              description
>>   ---- ---------------------- --------------------------------------------------
>>   -0.0 SPF_PASS               SPF: sender matches SPF record
>>    0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
>>   -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
>>    0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
>>   -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
>>                               [score: 0.0000]
>>   -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
>>                               trust
>>                               [148.163.158.5 listed in list.dnswl.org]
>>   -0.0 DMARC_PASS             DMARC pass policy
>>    0.0 RCVD_IN_MSPIKE_H5      RBL: Excellent reputation (+5)
>>                               [148.163.158.5 listed in wl.mailspike.net]
>>    0.0 RCVD_IN_MSPIKE_WL      Mailspike good senders
>> X-BeenThere: kexec@lists.infradead.org
>> X-Mailman-Version: 2.1.34
>> Precedence: list
>> List-Id: <kexec.lists.infradead.org>
>> List-Unsubscribe: <http://lists.infradead.org/mailman/options/kexec>,
>>   <mailto:kexec-request@lists.infradead.org?subject=unsubscribe>
>> List-Archive: <http://lists.infradead.org/pipermail/kexec/>
>> List-Post: <mailto:kexec@lists.infradead.org>
>> List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
>> List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
>>   <mailto:kexec-request@lists.infradead.org?subject=subscribe>
>> Sender: "kexec" <kexec-bounces@lists.infradead.org>
>> Errors-To: kexec-bounces+mpilaniy=redhat.com@lists.infradead.org
[...]
>>
>> Add support for reserving crashkernel memory in higher address ranges
>> using the crashkernel=xxM,high command-line option.
>>
>> With this feature, most of the crashkernel memory for kdump is reserved
>> in high memory regions, while only a small portion (64 MB) is reserved
>> in low memory for RTAS usage. This helps free up low memory for other
>> components that require allocations in that region.
>>
>> For example, if crashkernel=2G,high is specified, the kernel reserves
>> 2 GB of crashkernel memory near the end of system RAM and an additional
>> 64 MB of low memory (below 1 GB) for RTAS to function properly.
>>
>> Currently, this feature is supported only on PPC64 systems with:
>> - 64-bit RTAS support
>> - Radix MMU enabled
>>
>> HASH MMU is currently not supported because kexec segments are loaded
>> into higher memory by default when using high crashkernel reservation,
>> and HASH MMU does not support booting kernels loaded at higher memory
>> addresses.
>>
>> To support this feature:
>>
>> - CPU feature discovery is moved before crashkernel reservation so the
>>    MMU type is known before selecting crashkernel regions. (Patch 01/04)
>> - RTAS argument handling, allowing RTAS to correctly return to kernel
>>    addresses above 4 GB. (Patch 02/04)
>>
>> This patch series leverages the new firmware capability property
>> ("ibm,rtas-64-capable") to enable 64-bit RTAS support and significantly
>> changes RTAS call handling. Feedback is requested, particularly on the
>> overall approach and implementation of the 64-bit RTAS support.
>>
>> - The approach used for enabling 64-bit RTAS support
>> - The handling and conversion of RTAS arguments for 64-bit RTAS calls
>> - The RTAS call flow and MSR handling in 64-bit mode
>>
>> The new DT property "ibm,rtas-64-capable" is currently not described in
[...]
>> PAPR.
>>
>> Changelog:
>> ----------
>> v4:
>> - Do not introduce a new device tree property, linux,rtas-64.
>>    ibm,rtas-64-capable property is sufficient. (02/04 – Haren)
>> - Update the comment to clarify that the first memory block
>>    added is usable memory. (03/04 - Haren)
>> - Rebase the series on top of v7.4-rc7.
> Sashiko has flagged several issues. I haven't had a chance to go through
> all of them yet, but some appear to be legitimate, could you please take
> a look?

Yes I will go through the reported issues and will address them in them
in the next version.

Thanks,
Sourabh Jain


>
>> v3:
>> https://lore.kernel.org/all/20260824081202.264913-1-sourabhjain@linux.ibm.com/
>> - Fix minor format issues 1/4
>> - Handle the kexec where prom_init() is not called 2/4
>> - Single API to find high crash kernel support 4/4
>>
>> v2:
>> https://lore.kernel.org/all/20260708143357.673251-1-sourabhjain@linux.ibm.com/
>> - Detect 64-bit RTAS capability using "ibm,rtas-64-capable" instead of
>>    relying on instantiate-rtas-64 failure handling
>> - Add proper 64-bit RTAS argument structure conversion and return value
>>    handling
>> - Add dedicated 64-bit RTAS entry path
>> - Read the actual "linux,rtas-64" DT property value instead of checking
>>    only property presence
>> - Simplify rtas_64 initialization and tracking
>>
>> v1:
>> https://lore.kernel.org/all/20251027151338.819957-1-sourabhjain@linux.ibm.com/
>>
>> Sourabh Jain (4):
>>    powerpc/mmu: do MMU type discovery before crashkernel reservation
>>    powerpc/rtas: Add support for 64-bit RTAS
>>    powerpc/kdump: consider high crashkernel memory if enabled
>>    powerpc/kdump: add support for high crashkernel reservation
>>
>>   arch/powerpc/include/asm/book3s/64/mmu.h |  1 +
>>   arch/powerpc/include/asm/crash_reserve.h |  6 +++
>>   arch/powerpc/include/asm/kexec.h         |  1 +
>>   arch/powerpc/include/asm/mmu.h           |  1 +
>>   arch/powerpc/include/asm/rtas-types.h    |  8 ++++
>>   arch/powerpc/include/asm/rtas.h          | 10 +++++
>>   arch/powerpc/kernel/prom.c               | 29 ++++++++------
>>   arch/powerpc/kernel/prom_init.c          | 17 ++++++--
>>   arch/powerpc/kernel/rtas.c               | 48 ++++++++++++++++++++--
>>   arch/powerpc/kernel/rtas_entry.S         | 17 +++++++-
>>   arch/powerpc/kexec/core.c                | 51 ++++++++++++++++++------
>>   arch/powerpc/kexec/elf_64.c              | 10 +++--
>>   arch/powerpc/kexec/file_load_64.c        |  5 ++-
>>   arch/powerpc/kexec/ranges.c              | 22 +++++++---
>>   arch/powerpc/mm/init_64.c                | 26 +++++++-----
>>   15 files changed, 200 insertions(+), 52 deletions(-)
>>


