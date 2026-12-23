Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15588606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 17:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GZ5oJCmA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvdrM0Gz5z30FP;
	Thu, 24 Dec 2026 04:13:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798046034;
	cv=none; b=fcyedwqheZLmBFCVh+yUEAgTw4gg//diCcpT1RIoVJScqtSkJ1/jiOwjf7W/gmQJlplskOKwO2+4yhtXV20CMWbO9WzcttYFBMAFN5nQdg7G5WKEJPb2taaNH+6RHNWJwDSiGZW4Z0CAlzsN2apVBQwghJceM401iRmXW0DKcJVF6sHZl2Bz1XOuF9oGhWqW+bF2ELJnJLp3zpH5fbhrInja//dXyeIXZoM6BFI2Yp0+G1uGJr1+FfKKE0Ns7SWqKTQoNwIJ7ixIzWrxwQPl2QninFqWlZ06E5rwNKrJJwCwvXKy90+c19PpnPKIwek12ovB6qw7goGlsLEG333QNg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798046034; c=relaxed/relaxed;
	bh=MkxV3BlH1DZpvXO7wGSIUIQsJkU6Kqk48yARvHp4wTU=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=Ibl349JTGkfT6hwVB7CK982nCpFNCEv+eHRLioGTruqpi7rfCHmD2lIsfLszOCw+3QMCHuM9cbRaJd+LF+mPW0yBQhMdAXsLqQR/MiLuHKKxbHrNUJyCY6W02HV16WH0rraf3mE1I+pIfCP83IFsdWF9O30C9eI0AbNH4boGlBtkBNERnd44HHThBxlVfcMagFELX58IKmNOSvjmkMbxAaAdufP+bYlbcKwylrCmGnalFGd4FCRryQYAOEW9V9GFOTjhbq77uTx4vmzUJXgbV8I17fdo9SejXyR8d9SkPIgzDPxPOCtRbx/qxxTI3TWHI3WIK7A0jIWyI0JXbyOTmQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GZ5oJCmA; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GZ5oJCmA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvdrK48jFz30Cj
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 04:13:52 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNG0ZsI2704737;
	Wed, 23 Dec 2026 17:13:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MkxV3B
	lH1DZpvXO7wGSIUIQsJkU6Kqk48yARvHp4wTU=; b=GZ5oJCmA6RF/3dLLxwSja8
	Q8EI3dqmX4D29oumRUHLVwHC7NPg0+/niJXiT98LWM2wByjM+J8zzl1gjtjimnKa
	S6HnCZCAYIexhx41AeFxay5W52WU89267uS9Zrd+T9BfUS671UMGX0VZVUuR5Vc3
	LSuwF5HePkC+LlGj+YP8IC8CGopN2d8te8JFUEkYBK5Fk5DDotvTM2RWQ5kP5ouC
	OFlltpPOgQJIGO5La0IJyvJmR/IFNcNFJmVTnIQbs6u6dZRGGwhgn1gX+46I3h/b
	99sfL5fAbFlek2Q4TIKXQbEJW/nTpGZmjx2qvqjoJidRN3A7bEYs6Ew7/zCLwhWg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sg04wp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 17:13:37 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpS4e4007374;
	Wed, 23 Dec 2026 17:13:36 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19mhh7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 17:13:36 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BNHDYf141419204
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 17:13:34 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9F92620043;
	Wed, 23 Dec 2026 17:13:34 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ADAB520040;
	Wed, 23 Dec 2026 17:13:32 +0000 (GMT)
Received: from [9.39.21.238] (unknown [9.39.21.238])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 17:13:32 +0000 (GMT)
Message-ID: <76858757-c4f0-41d8-b1f9-394726b79290@linux.ibm.com>
Date: Wed, 23 Dec 2026 22:43:31 +0530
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
Subject: Re: Power Macintosh 9500 Regression.
To: Jann Goldberg <janntasticmug@gmail.com>, mpe@ellerman.id.au
Cc: Thorsten Blum <blum@kernel.org>,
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
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <CAE4y3eJ7YtiHZngzR1RrWmr0MOYquZ_e84SyFawcLDhEw1NDXg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: fyHW7M47JpZ9AalLGu0MbwxkPkkqe10I
X-Proofpoint-GUID: 2pl0ObgEG_uqSxtGIpu9yCu_RIb71lFD
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2c0141 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=bC-a23v3AAAA:8
 a=VwQbUJbxAAAA:8 a=ZxONxTOZ7iIprNstmwEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NSBTYWx0ZWRfXxLOrMw9qeCCg
 aP6HVqDeBmVQBMDxw5Wcnt+/IKfxR3YfOVdxakiHn6dNVTM+nXMCAqVnk0tonFpuVpx78laOHd4
 2OPszheIiAIsYeh4MvvZNH4I45ZI2WI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NSBTYWx0ZWRfXyiD+ai5s/e1K
 clYvhfgK0uH+5IiIjciC0yST10kTJHicOZl5UmWjzitTCB6YTKEq7bmwRvGKI5swUG/Po7M7mLL
 xEscTUnPYP5Z1dKkO6Lzp74yDg3/imsBNEBsUY5+5JbebTffXdofOICadh47P+YlG1WMSjLeP2K
 DMFyyRF9l/f+LPHuEXk/uYFZC9IW5EbNZv5HJVdmDNYcSlhOocXl38A2+IcEQ/WXqDPQx8NjtLr
 mlyOmIhEk45IQpx4UQMnwJ6LNnz2EhTpwSadnUEdE+GPHtWkhOEVAPi9kIZjwcUu1loRSrAOSD/
 7QOo5ZYXuZ28Z1x6daogUzPWZc6hHM0ZzIEn1OV6H91xPiVyUu3xCZkKGB8HP+IvE+kJOd6jfxJ
 6qOgqFvxArmLEuoeuqEtZfo/ZbKvsni1KQLWZbfy1E8w2Ns1NXXpUTiUek4C821EAu0Ua135l33
 BRlJiVZlCmZq45+5y2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230065
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jann.

On 12/22/26 11:54 PM, Jann Goldberg wrote:
> I have finally found the bad commit. 5580e96dad5a439d561d9648ffcbccb739c2a120
> Removing this from prom.c on 6.19 got it to boot.
I am bit perplexed on how  5580e96dad5a439d561d9648ffcbccb739c2a120 caused this.

commit 5580e96dad5a439d561d9648ffcbccb739c2a120
Author: Michael Ellerman <mpe@ellerman.id.au>
Date:   Thu Feb 15 00:14:04 2024 +1100

     powerpc/smp: Adjust nr_cpu_ids to cover all threads of a core
     
     If nr_cpu_ids is too low to include at least all the threads of a single
     core adjust nr_cpu_ids upwards. This avoids triggering odd bugs in code
     that assumes all threads of a core are available.
     
     Cc: stable@vger.kernel.org
     Signed-off-by: Michael Ellerman <mpe@ellerman.id.au>
     Link: https://msgid.link/20231229120107.2281153-1-mpe@ellerman.id.au

diff --git a/arch/powerpc/kernel/prom.c b/arch/powerpc/kernel/prom.c
index 0b5878c3125b..58e80076bed5 100644
--- a/arch/powerpc/kernel/prom.c
+++ b/arch/powerpc/kernel/prom.c
@@ -375,6 +375,12 @@ static int __init early_init_dt_scan_cpus(unsigned long node,
         if (IS_ENABLED(CONFIG_PPC64))
                 boot_cpu_hwid = be32_to_cpu(intserv[found_thread]);
  
+       if (nr_cpu_ids % nthreads != 0) {
+               set_nr_cpu_ids(ALIGN(nr_cpu_ids, nthreads));
+               pr_warn("nr_cpu_ids was not a multiple of threads_per_core, adjusted to %d\n",
+                       nr_cpu_ids);
+       }
+
         /*
          * PAPR defines "logical" PVR values for cpus that
          * meet various levels of the architecture:


So looking at that, i have few doubts. I tried to find the info, but i couldn't find the config
you have.

If possible can you collect these on a working kernel?

1. what is nthreads?
2. What is CONFIG_SMP, CONFIG_NR_CPUS, and CONFIG_FORCE_NR_CPUS ?
3. The value of nr_cpu_ids. (could be derived from /sys/devices/system/cpu/possible)

I have few hypothesis. (None of them are proved)
1. Align is causing nr_cpus_ids to be more than NR_CPUS?
2. it is hitting pr_warn or WARN early in boot where calling printk is not safe?


As an additional experiment, could you try removing only pr_warn()
while retaining the set_nr_cpu_ids() call? That would also help.

