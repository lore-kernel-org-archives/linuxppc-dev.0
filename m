Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB704606A31D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 06:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E1hONDAm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrHDM3DQMz3bYx;
	Fri, 18 Dec 2026 17:04:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797573875;
	cv=none; b=C3ZGfi7SjD8Nqy8NlEL3pu2Fxq1KD0hysCx/MzWUJ742ezgAlHVKohydDHmaL57UdhkIbCGohSkAoBxkSfIEfEVnHgVC0X52pCXiQy3z8AxONNGtzPbU3Yjx5Y9k4n3ZLzLgeWq+3K9S7+9FTQRKrSosb/5aF6h6mirxdiNOogSIU5L55BWoK5E8ow0rOuoCjjHANh3u1BoPHug/F7ErGj5wy8/7CJi4J71ct9cmM5XX6lQCblBaJYoTDgLol23neqDZLqkkByN7aI1YrK16FBJTd5qCTwfALyW7ihtgi/wp08aUT+hkXPzr2SKB3aDd5WWvmq+t+DFEixByQd52ig==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797573875; c=relaxed/relaxed;
	bh=0P9WTGPCrM9DR/vjfKGy7DE/UJu3PxN9WASRVmHLwMg=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=PaR/XMke3En/EnRaSt9U/e7Ki37GNVoUwlEOsBqTb6iiGk9ULfyXGTCPdps7Nv1mqjrnJLtdXPSOt6mnRMWgqUHXtYj2hbglorvJT4AKVfjVUpndlxdlqgZOqczxxlqhXMcAf4ZiJyY8LF7ogRoe3XHYwWJEvBUhHLC8pIzKNRrxBQd0P2zL11Au3VMxt9iRSX7+c4/Xu1k3CnW3mIZqmTNRcq2Xnv6w5+rvExO4ivBiYpJy2JDMPeppQ0YjmKmIVzhA9M3r1CXnKwXENBe/wY4YJp9q4ksbuRh3yc24mw0/uLuIoIwgoF6L15MikUB+sSiMBP6wWHNT3Hc1x76UMg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E1hONDAm; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E1hONDAm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrHDL47Ffz3bWX
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 17:04:34 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40Afe246445;
	Fri, 18 Dec 2026 06:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0P9WTG
	PCrM9DR/vjfKGy7DE/UJu3PxN9WASRVmHLwMg=; b=E1hONDAmSvGZbAK7en1yWQ
	wdnHu3ac6MyFykTIo33A3I3Q2SJ7/tl2DRcd9MGLCoS1SS4x4vFh5moKrVJBZaTY
	n3V2ihNct9Uo2IFsEprnWsYA8enVZ0oyaaFeOL+xBihLu/StLQHkE4Sz57FSEbrY
	3UhsaLpmNFIoSATlfvGPIZGSCMTvyUZ19cXTBSbfO5ikGQ8FmNF1wNFJ2A2SfVCi
	GdmOSsfo6/I1qGYz2VqhSAx2cuTghu0B/HBf5Vg3aIfRKZOvOutag/YpMv0Km2as
	O5qNpZp8dURZ3n9JTsQxDu6n+Tx7ZiTBo+HCrh1VURxFJDi0zcYS9yEtZwiAf88w
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwqbv4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:04:17 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nWOg3601555;
	Fri, 18 Dec 2026 06:04:16 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmbh0499x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:04:16 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI64BOX12910956
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 06:04:12 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D898720040;
	Fri, 18 Dec 2026 06:04:11 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 245B52004B;
	Fri, 18 Dec 2026 06:04:06 +0000 (GMT)
Received: from [9.124.209.187] (unknown [9.124.209.187])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 06:04:05 +0000 (GMT)
Message-ID: <8726d7b7-242d-429a-a700-44a72cde7c01@linux.ibm.com>
Date: Fri, 18 Dec 2026 11:33:55 +0530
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
Subject: Re: [PATCH v4 8/9] powerpc/cacheinfo: Move to generic cacheinfo
To: Matt Turner <mattst88@gmail.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org, christophe.leroy@csgroup.eu,
        kprateek.nayak@amd.com, srikar@linux.ibm.com,
        tim.c.chen@linux.intel.com, yu.c.chen@intel.com, ritesh.list@gmail.com,
        jhladky@redhat.com, blum@kernel.org, venkat88@linux.ibm.com,
        samir@linux.ibm.com
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <20261214104354.200832-9-sshegde@linux.ibm.com>
 <CAEdQ38E0=UcSrYWYeAOGqNZzFnMmNCp85zvc3sowpeBxZVs1_g@mail.gmail.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <CAEdQ38E0=UcSrYWYeAOGqNZzFnMmNCp85zvc3sowpeBxZVs1_g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b24cce1 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=4pu18O9m7VFAyukSF58A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Cdc30aDNMGt2GxhPGnSP4b8_4wYKEdXt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfXzPjZeOFeBTTm
 b12nvyqppxC26+4VOLWPpcx1qZwoo+qtqx9BcWuFZ2ew5uA1XXnDsaKR9BFEXfR2oVgOh2wos6Q
 P17rhmy8br9+5DBhxwaSOfAYBS03aqA=
X-Proofpoint-GUID: ebcBpofQWSrk3s52hWy2L0LWc5JfVPGd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfXwFZzLYuQ6jBb
 f2S3GtCdJmUABVx3iP+cIb4vLdMLET8qpO5ofmQiaxcsVcPxO2WuuwbDjgTgTj8URMgSOsPC/vk
 kKOSwLc0W9YoHjurvSziGQOv+IBT6UyOZ5M9jBRzNNKX51ZDbkdTWgpEycDBOmtWkHFRtwv6vm5
 FiP4xckZeWPIIMmGVE81zVgxjy5hkVDkZAHYhXyBdsye2r+C1Oe2pc65FfucS59BG6s3GaAwZXD
 eAH1t9GNP5IJCja1BCI0aq4hDh6x5A2N3r1ow9yCeOXoZjXVJ8BNdPiTRq/XLDulNqnATR0ZGMm
 Bs8y7w15UlqLXub3mEEPduueqQ0/E4EdYOKQApNiTxTrYKJ364mh6iYlvzu0e/i5lSfNz7T+IF/
 z5qvIEykMv5pwcmmllvXhL20yXiwxmI4+c9DHrKqFnpm0/JxCvUa/lz1uScideQ8SvR0t0yO9US
 n1C3atdIbZaRK+1RfBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt, thanks for going through the series.

On 12/15/26 1:03 AM, Matt Turner wrote:
> On Mon, Dec 14, 2026 at 5:45 AM Shrikanth Hegde <sshegde@linux.ibm.com> wrote:
>> @@ -6,10 +6,11 @@
>>    * Copyright (C) 2010 IBM Corporation
>>    */
>>
>> -
>>   #define pr_fmt(fmt) "mobility: " fmt
>>
>> +#include <linux/cacheinfo.h>
>>   #include <linux/cpu.h>
>> +#include <linux/cpuhplock.h>
> 
> <linux/cpu.h> already includes <linux/cpuhplock.h>. The removed blank
> line above pr_fmt is unrelated to this patch.

since there are header guards it doesn't matter. I prefer to add if the
apis are being used. Also its probably right to remove that blank line too.
We don;t need a separate patch for these coding style issues.


> 
>> @@ -367,20 +367,20 @@ void post_mobility_fixup(void)
>>         * We don't want CPUs to go online/offline while the device
>>         * tree is being updated.
>>         */
>> -     cpus_read_lock();
>>
>> +     cpus_read_lock();
>>        /*
>>         * It's common for the destination firmware to replace cache
> 
> This separates the comment from the cpus_read_lock() call it
> describes. I think the original layout should stay.

there is no change here. i will see why this showed up.

