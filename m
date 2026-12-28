Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BFB606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 04:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VFZ6L+gz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyNfd20J8z2y2T;
	Mon, 28 Dec 2026 15:30:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798432201;
	cv=none; b=DkHANuJJrMnzpHaSUkJFJTIxsTu1H/VfuVzw1oDVppsT7QEzVsIaPERsrjNylvc4nwtA5MAbjhn87i01S1ObeqwbX9g/KSiyAQwOanQiIg8UWD8QQ349l2PqJg+Vwe+EZ38l0xjQmZxTtmZ+3PcdOSBRqy3kqXMJF9TGgVCj1j5q5n8LyKc5W7nexbnpxlGuHJ5N5T/dcBZAZiTuBBBrvTi53ZEVLzcYpNxbSd+Yzz3yWz073FpPXRFoUFzCWhd517yvnkK76vBnBX+gu3LILJtlW3AiwfmVYv/7G2gk+1zarekZs2Tia1Z4UG3zHZZDSpCkf7uEQwFxJLhiQKePcg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798432201; c=relaxed/relaxed;
	bh=5Jztv6ZpH5e0BbJL+YrqzJr1OMBUdy+xURpMSN74HEI=;
	h=Message-ID:Date:MIME-Version:From:Subject:To:Cc:References:
	 In-Reply-To:Content-Type; b=iHq9OJj50JhNSRLLZSo2ApFoprNEdKmM9VN7iYg8JgMNuMFcci6Z3i9L9GMw1R91dDEP1EFnbjTzF5b3uJXmpCtXJjP61ZqAXlqrzSfkbFvh+I5wHEq3zlROyAlgjovc2H+rpJEpVr8oKjymZ/kd3i4VTwynD8H+ZfLLybpcKs0wZ5IUOa5BKDKwPUj2tApijuY6ypIe0jP8VFggpK8CIj8LVfjqCV1DS0wQohyVDvugP7URUykICxuQ3mGk5Z6FETi5QIbgII6S7Fn+A0gpWPNzteUiVpNbNiAM7uJXtk1cSSBkLvzh6ISLibHbRMuT6xPMIWkgRF/4tfUFZ85tEA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VFZ6L+gz; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VFZ6L+gz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyNfc32pKz2xnS
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 15:29:59 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40T7m2781548;
	Mon, 28 Dec 2026 04:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=5Jztv6
	ZpH5e0BbJL+YrqzJr1OMBUdy+xURpMSN74HEI=; b=VFZ6L+gzTPzZngpCFHH2sY
	RxeJWOMPjVCl86ySKyF+vZpPgDUM8BnHZavccXR9y8C84l9wL6hTnxiobH9f2UDv
	Lmj52CuMHOyDiJ6GhYrmf5jOiEgdp1NK2BgaQd7he65tkfhDrzJ0bzxuD+hJsT4v
	SvsnZShIr7zMEjd+D8MRJvuf+F0MYNU+yE/zDD8bkbgxDafZZiRCryAkAa7uMaRt
	OopGuJ5XCuZK39WD4+PmrijNMnRoGcsSVfXhC6H9GhGSfsELKVFKWzNlA2KADSLS
	a+39o7bLbBiE00XA0MmMgg+h1sftWpSN6AEUWTgPY5q/Yh9cWBpZ1Q8e/1hPYbdQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40dwbed-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:29:35 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nlr1148523;
	Mon, 28 Dec 2026 04:29:34 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jtr9w3bep-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 04:29:34 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS4TWZC41025920
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 04:29:32 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 54A9520043;
	Mon, 28 Dec 2026 04:29:32 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4233D20040;
	Mon, 28 Dec 2026 04:29:20 +0000 (GMT)
Received: from [9.39.24.145] (unknown [9.39.24.145])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 04:29:19 +0000 (GMT)
Message-ID: <771818c5-14cc-4012-a3a7-97ce49b99b73@linux.ibm.com>
Date: Mon, 28 Dec 2026 09:59:18 +0530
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
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: Re: Power Macintosh 9500 Regression.
To: Jann Goldberg <janntasticmug@gmail.com>
Cc: mpe@ellerman.id.au, Thorsten Blum <blum@kernel.org>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        linuxppc-dev@lists.ozlabs.org, Thorsten Blum <thorsten.blum@linux.dev>,
        Finn Thain <fthain@linux-m68k.org>
References: <CAE4y3e+qSEntDi4ZbOfbyBdfDdwiVnKSwn5EQ+TVCqCAra6dPw@mail.gmail.com>
 <9422d3c7-b4ef-4d1b-ab70-181cf3536577@kernel.org>
 <axV66teSWm4kywf_@kernel.org>
 <6c5c03ea-d151-8d1c-166b-42210a61edef@linux-m68k.org>
 <b69e0f8d-4dbb-98b5-37ee-4b90016f6590@linux-m68k.org>
 <CAE4y3eKn+tvQQzB4dSaoJuX81AsC==TmHZC4JjW7smrUg0cUog@mail.gmail.com>
 <CAE4y3eJ7YtiHZngzR1RrWmr0MOYquZ_e84SyFawcLDhEw1NDXg@mail.gmail.com>
 <76858757-c4f0-41d8-b1f9-394726b79290@linux.ibm.com>
 <CAE4y3eK=96gy6ye6YsW=V6LyKdozZOf4iOQyObi9YB3fvigKtA@mail.gmail.com>
 <e618949d-e357-4b7e-a453-a2044ad6f6ba@linux.ibm.com>
 <CAE4y3e+ZOmYyD+0Kic6GfgfiPr6Key8Xj_+GaTF6bjFOt9MThw@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CAE4y3e+ZOmYyD+0Kic6GfgfiPr6Key8Xj_+GaTF6bjFOt9MThw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAxNSBTYWx0ZWRfX/esIzmdOHmLn
 q5z8sQ6yFv1NQqC/EMAEyM1RA8w0AgSbssF4w7GAIwdzyNJD/eGBQnxWz3fO7QoAK/nwevDEHFI
 avjkcnMWke2aGDnfDVMuEvY+Ox/IQYU=
X-Proofpoint-ORIG-GUID: nLMlcJmlLJ_RMgbQyUr1VLnBUVDPjB3d
X-Proofpoint-GUID: AlOwWerqi9R6s9UwYSnhPbtoP_prxiHR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAxNSBTYWx0ZWRfXzA+tPmc1blZq
 lGN2UZjomajNqSPjb8ElFAAUwgIjU8+qIlNjIXmynf8z2404LxHYypQFbyKjmPb51aehDHR3qRm
 BycYEtC0frGpr6DTrth8iKjnaQTPyzauQUffbdGgTGFQy5ABHbF/rjCp5VYSrQDgM7HRKC4Zug/
 QsTInD0Xlzpj6tCXg8dlc7kH5gYcFPpCmoNGDlFggdUOT2vQ0U9AV3OMGKS3GHu434hMjfZFu1Z
 w2zE7cYFyi69SDFFGnucCyGoDY2BRFGokBa+OjHYjn0yL5dCJMh1lc9N/+y83F59WGG8N5HiH7p
 iGbI2v3fI6gCzOYXkeRgzyYIdrSDUJjdjSB9PjtfgA+ftlQXZBsi0UVldXK5p+Bk+/7O39xxWS7
 MxfFU13eBtLy+a7mhyNnGoBLdJWcPE3KN34r58eC7nDO+dWgtjHxVo9QSqnPtGMpxrrwkjDFBFt
 igAyxAnh6mSA/tmVliQ==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b31e5af cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=ZaeK3_5kT8leGblkWs8A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280015
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jann.

On 12/26/26 2:30 AM, Jann Goldberg wrote:
>> Maybe something like below? (Completely untested)
>>
>> ---
>>
>> diff --git a/arch/powerpc/kernel/prom.c b/arch/powerpc/kernel/prom.c
>> index d218c8cc1f73..e98802d912f0 100644
>> --- a/arch/powerpc/kernel/prom.c
>> +++ b/arch/powerpc/kernel/prom.c
>> @@ -378,7 +378,10 @@ static int __init early_init_dt_scan_cpus(unsigned long node,
>>           if (IS_ENABLED(CONFIG_PPC64))
>>                   boot_cpu_hwid = be32_to_cpu(intserv[found_thread]);
>>
>> -       if (nr_cpu_ids % nthreads != 0) {
>> +       /* Only adjust nr_cpu_ids when the new value is permitted. */
>> +       if (!IS_ENABLED(CONFIG_FORCE_NR_CPUS) &&
>> +           nr_cpu_ids % nthreads != 0 &&
>> +           ALIGN(nr_cpu_ids, nthreads) <= NR_CPUS) {
>>                   set_nr_cpu_ids(ALIGN(nr_cpu_ids, nthreads));
>>                   pr_warn("nr_cpu_ids was not a multiple of threads_per_core, adjusted to %d\n",
>>                           nr_cpu_ids);
>>
>>
> I have tried this patch and I was able to boot the system. I am out of
> town at the moment, but I can give you lscpu when I get back.

Thanks for trying. I don;t see a need for lscpu anymore. Since NR_CPUS=1 it
will only show nthreads as 1. Useful info would be printing nthreads value
in this function. But based on the issue you shared, it is evident it is more
than 1.

I will club this other patches I had w.r.t to NR_CPUS=<small_value>. Though
many of this is not a common scenario as most distros ship NR_CPUS=2048 or NR_CPUS=8192,
kernel code should support the values it advertises. Hopefully I should be able to send
them out soon. Give me sometime.



