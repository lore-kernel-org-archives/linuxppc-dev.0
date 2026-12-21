Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71009606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mw+q7tC+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtLjC5RvGz3bmc;
	Tue, 22 Dec 2026 01:48:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797864495;
	cv=none; b=f80xYrJR51R5QrQbpGEV/ETHkq/Ul2ml+amJkWV3gTJ1orQGoH2PKZ4vBSb87D8rHgJvOQn9YaY/oUIC/Zxn7TqeCFv+QQIpdqQk6ViRUGd+W2nQbZveA8I0aRDtI0ELGpnF9EMNsPQodz6NV70+vU5HefYgyPlWg/l57Re7gXHRSogaK5bEHTmfNIAtO4pAMtodDNXqw9hmVqxclXdp6uY6YXYswMOot3d4vf4DkxNUwgnZJ7qWHwgYe4x4wzh5W4gWwS6NPKdBVm1upZpOkl9XFnXZ2UkvJmeaHkNY3LLlV2voXs63+n7geIU8NHupq1GfPCsv0D0Qt3KsmntcbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797864495; c=relaxed/relaxed;
	bh=TS2+YnoSAIGrVw0OgIXGui8Gy08zib9TxQ3hJ5Yqi9A=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=WuJnOjeFFL7rHIESRwE8QbBgXQtI6RwHKh288ENJ4Ut0BQp7eHuY+in9kLbs4tNtANDXom3nYAtrY6TZ+BpW8zNSJgHabmZzSLmPKTz19k+Ald5EGkqitZNqPQDh0OMWETbYWlF9bUCeHWf2CQ2jsFYjbMTFZ7GJzOXoySBOTTe12z1xf06dpixvMTkPiWrdhSmYLK1K/A9zuHBmC93Hglyerp4vVbBP8qaMq7s5qbmfaNFvWSokNRRJjFbWKgMkW/I9vUOzxQ0KUuT9IKWH1MKfWTOIEe1YpRmbFNdT0YBXmyrvlKR2sy02JyhEDleIBGFRX/NpfQDyyKnzOhYt1g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mw+q7tC+; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mw+q7tC+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtLjB5Kv9z3bjc
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 01:48:14 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUUYk174328;
	Mon, 21 Dec 2026 14:47:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=TS2+Yn
	oSAIGrVw0OgIXGui8Gy08zib9TxQ3hJ5Yqi9A=; b=mw+q7tC+id+xpjl3p/lqOE
	PrPcuemOBka3fJ+edsproAOincILXWMIpOzhX2brJGlz83I3Nxg4iLENMd+xGak/
	E4UFQF7FTh/IiOPFQQz6AyaQgJ4dQ8q0AyjPF2a78gZufrPGitYm0e25bO8SQ4wJ
	cd1p/pOE11uSHkHRUIm/XrxkaTzAc8WRz8GNwAU3LinesdY/yphxltthPALjIJs1
	m4Ge08U9Yce3jfYDwY2dvJD4G5S5gIHlaqB/3uCvKYeHMQZlu2ZrbhUftAZCxGUK
	/AmHLY9OLZc0wSnTBd+9/uo2FuxyBZipJriE20CDZ419D52SIZkNOA8DqYae+Krw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfpche-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:47:42 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYNPe3214373;
	Mon, 21 Dec 2026 14:47:41 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pwbdu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:47:41 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLElct551249552
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:47:38 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2AFDE20043;
	Mon, 21 Dec 2026 14:47:38 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9888720040;
	Mon, 21 Dec 2026 14:47:19 +0000 (GMT)
Received: from [9.39.19.157] (unknown [9.39.19.157])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:47:19 +0000 (GMT)
Message-ID: <36f41eb1-c9c1-4189-b0bf-ef56b15d3eca@linux.ibm.com>
Date: Mon, 21 Dec 2026 20:17:18 +0530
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
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic
 cacheinfo
To: Erhard Furtner <erhard_f@mailbox.org>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org, christophe.leroy@csgroup.eu,
        kprateek.nayak@amd.com, srikar@linux.ibm.com,
        tim.c.chen@linux.intel.com, yu.c.chen@intel.com, ritesh.list@gmail.com,
        jhladky@redhat.com, blum@kernel.org, venkat88@linux.ibm.com,
        samir@linux.ibm.com, Matt Turner <mattst88@gmail.com>,
        Christian Zigotzky
 <chzigotzky@xenosoft.de>,
        Anatolij Gustschin <agust@denx.de>, oss@buserror.net,
        Geoff Levand <geoff@infradead.org>, glaubitz@physik.fu-berlin.de,
        chris.packham@alliedtelesis.co.nz, joakim.tjernlund@infinera.com
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <CAEdQ38H8Uup076EdfXWiwi_KzSVFgwcQWpKUvjNZpn3G=F0OuA@mail.gmail.com>
 <b5e03a92-9da1-4f45-8e94-05549879a920@linux.ibm.com>
 <6b2e84f1-bda4-4e20-9cee-47eefb16f025@mailbox.org>
 <6e71dd95-fe47-479f-844c-f51cfc35ae2a@linux.ibm.com>
 <05c13b2a-32f7-4534-8c50-4157af441880@mailbox.org>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <05c13b2a-32f7-4534-8c50-4157af441880@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: iqq0Cinq2L_O5s4psQ3He2PrnymHbVd0
X-Proofpoint-GUID: DfRiN-msVvgsd5tP44y_gjL2NPSAxBjg
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b293c0f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=5N12bR9IeXOzZwhgTJsA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXyAWvK4ueLxji
 yrIGDtnUrIySzaAq5JbiuHpErW8KFzIrMCNX6km36lkKsuUx04oiskcXkpv3SG5KyAPiUZ3tG+r
 6urRASwDozuytLXLD4AmTdBN6lnakhY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX20NoCyiPkUIg
 1N5Gha3CF26pUH4kakxISQD3M9DuGiLcbFftO2E4iwPeLRa7helvWwmRjzm0mIFmROb3FyTfsp7
 Duav1aPWc32QQ4oCiTh8tmIL6q8Il22A2ecBMi9s9Lf4Ah50Z+W8sFuirQaXBuQC/yt/DMtkZwp
 JOYkyCtEY3QdRXsJT6DMUGUQf/64cPRg/w3Px9dyYmJeN77zb1qKRAYeDgDTZiPCRcv3vrdj9Qk
 CWsTvbTSMz3VPMz+KUT7SoeTX42f7xTB4AmNXOgMJWwCXfs+lBN71Di8RzN6+gSUweoVulvCM2t
 YZv2hm2anOoYk71Q0gUSlguBZRnTCqqBMywV83Q+HTYHnudlpiFlrJStgFaEneWf3sLI7ONE03K
 OKAQBjyHTCGjvrH36ST64rTNDc2RnvYQ90ZOreMY4/+3YX//Y1eM61NLW44YMOTXeVY+njofMYI
 tdWloOTQgWcv7v+piOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210035
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Erhard.

On 12/21/26 6:36 PM, Erhard Furtner wrote:
> On 12/21/26 06:27, Shrikanth Hegde wrote:
>> Hi Erhard. Thanks for testing.
> 
> Now tested also on my Talos II (Gentoo Linux, ppc64):
> 

Thanks again!

>   # lscpu
> Architecture:                ppc64
>    CPU op-mode(s):            32-bit, 64-bit
>    Byte Order:                Big Endian
> CPU(s):                      128
>    On-line CPU(s) list:       0-127
> Model name:                  POWER9, altivec supported
>    Model:                     2.2 (pvr 004e 1202)
>    Thread(s) per core:        4
>    Core(s) per socket:        16
>    Socket(s):                 2
>    Frequency boost:           disabled
>    CPU(s) scaling MHz:        87%
>    CPU max MHz:               2503.0000
>    CPU min MHz:               2154.0000
> Caches (sum of all):
>    L1d:                       1 MiB (32 instances)
>    L1i:                       1 MiB (32 instances)
>    L2:                        8 MiB (16 instances)
>    L3:                        160 MiB (16 instances)
> NUMA:
>    NUMA node(s):              2
>    NUMA node0 CPU(s):         0-63
>    NUMA node8 CPU(s):         64-127
> 
> Most of the scripts tests were fine, but lscpu-extended.txt differed to a greater extent, so I thought better to report it.
> 
> Both lscpu-extended.txt attached.
> 

This is expected.

cacheinfo_get_arch_id likely returned -ENOENT and hence the ID is
derived from firmware hardware CPU numbering.

Looking at those big numbers, hex version makes it quite clear.

2048 = 0x800
2064 = 0x810
2072 = 0x818
2088 = 0x828
2096 = 0x830

lscpu puts continous values if id value is absent. Since id values are
present with generic cacheinfo, extended version will differ.

>> Script was written for powerVM. It may need more modification for
>> PowerNV. As jirka mentioned ways_of_associativity might be populated
>> as 0 in addition.
> 
> As on this machine:
> 
> [...]
> @@ -3576,9 +3830,11 @@
>   127    index2    shared_cpu_map    ff000000,00000000,00000000,00000000
>   127    index2    size    512K
>   127    index2    type    Unified
> +127    index2    ways_of_associativity    0
>   127    index3    level    3
>   127    index3    number_of_sets    8
>   127    index3    shared_cpu_list    120-127
>   127    index3    shared_cpu_map    ff000000,00000000,00000000,00000000
>   127    index3    size    10240K
>   127    index3    type    Unified
> +127    index3    ways_of_associativity    0
> cache sysfs values excluding id and uevent: FAILED
> 

Yes. I had observed this and jirka had pointed out it too. Will see
to it post this series if it turns out be an concern.

> 
> Happy Holidays!
> Erhard


