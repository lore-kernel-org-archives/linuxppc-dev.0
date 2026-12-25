Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A021606A31F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 07:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Z9lO+5kt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwdCx1cPdz2yR1;
	Fri, 25 Dec 2026 18:49:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798184957;
	cv=none; b=VjMmrlHdR2dJDjZekgnvba739XFGjesvggCVZ1NhJVjvIKW5Bk2xUJCdS11H5H/5PUadGy4P1i/Z4ze7KjJp3QzgnbtlUM1DzYPnImnx9u+AdTAlI9ra4nfIqn6j6oCfiOXsQPCIAe/yMpGxNAQm1166hv2dBNj1BAK3BkVyiQ319KM2Dlr1odN/MnVLlj75JOwq2m5LdkwvAF1xWj1LoOyC8qollnHMJNRLL0leiBnSAb8tQWVX9YSCy2ZpvQTpjN4I+Lvh+DaO064m/yntjHkAra9Aojo56+xfLDiX08YoewsvcCazO5yGCm+MYSyP2PoLL8F3PhvvnIflr7BCiA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798184957; c=relaxed/relaxed;
	bh=gQjIfZV0jOVMx2Rfu6boFbla7E7D3N+UbSj2om137g8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=RXYk/3uyuNYtq2+1NUNarAJwHgqmptiAWyeCjjWLVMn69jnIgARYq2m4QfDFerx7LDKacunVWvIXlDdj4B3F+lkG9SifwycGyUCUx1549M0NfYvzuXfnw/1KDK7Y3jcjUv8dCW4ofE/+k/iQty/8uu7RhcEf8+x6vWA48OI1AiteFJkFRhcZI89FFr4I/OohzvUsJnEUs4EpSl3DlIjh7ZvmAWd6dCQ4yaXysHIcojAbILtskM+JXd9dh2QlaxKJoLcvomZApnvBpPBNsIOPkbeRcGzJeBMrty5Ct5R0yya2PF7fciLbrUbRHxSzE/Fk1J2rxwrHx/ONYBj9pTlH8A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Z9lO+5kt; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Z9lO+5kt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwdCw2jMTz2yQn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 18:49:16 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40fil063899;
	Fri, 25 Dec 2026 07:49:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=gQjIfZ
	V0jOVMx2Rfu6boFbla7E7D3N+UbSj2om137g8=; b=Z9lO+5ktnWuPZYVTohzP6c
	cpqTdMuOAkw1zhYUKEZcpT9YXoShHy+LCxn3iyhq92TMEzmc7sOtGgUmSYhYdi3y
	fEQG6NnqgJX80cvmVNCJfj/5YFoVVI5IPMIXLGqORkZgITSQEzsLjJpSBossQq/s
	as+2f4AIqM4u6LsgMPcq4UtpN48jq/dmtHX1D3NovGB6b/0tEfDczQZp2snrIw5X
	SIsjJOAB0F8kUtloiuzNQRaDh2lQ4JEn9koYyTZSQ1uxjvqNQmFZHEkJQHMdKBlc
	fC3Jf0AxhP1aMcWMyQXOemLwrLWF9i7HM2sWfG9toHXO7wu0bBEMh94DLnH04SlA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uf66uj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:49:05 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP72W6K781767;
	Fri, 25 Dec 2026 07:49:05 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jskrh03b0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:49:04 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BP7n1jb48824698
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 25 Dec 2026 07:49:01 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1EA4820043;
	Fri, 25 Dec 2026 07:49:01 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B6D8B20040;
	Fri, 25 Dec 2026 07:48:58 +0000 (GMT)
Received: from [9.124.212.14] (unknown [9.124.212.14])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 25 Dec 2026 07:48:58 +0000 (GMT)
Message-ID: <ee1c182e-1b59-4474-9ed8-d001f781153e@linux.ibm.com>
Date: Fri, 25 Dec 2026 13:18:57 +0530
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
Subject: Re: [PATCH v2] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
To: Srikar Dronamraju <srikar@linux.ibm.com>, samir <samir@linux.ibm.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Nysal Jan <nysal@linux.ibm.com>, linux-kernel@vger.kernel.org
References: <20261219023909.859278-2-srikar@linux.ibm.com>
 <fc7672c6-ceb2-4f42-8536-3a65b13d85a9@linux.ibm.com>
 <ay4fXf9Yphmh38Ix@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <ay4fXf9Yphmh38Ix@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfX4FBw9TAM9mb2
 gUhIzDjOcLmkE78QvWxLrOQ+U9CMX+CXsOk06bGvQqSb9XY28h3RrsCuF2lJaxN1yN9d8Y5tgWn
 5fjooOCvlSjgLlP3WCVzLJIIVDKSNjsO3W2NUXvDVuJ4F+lfkuN4tIEe/N1h2YyDMQMY4+uxLOx
 vxaCyxlYfdJFOt/MJ0DvL+CojubKyxccePxu/7tFWimyk2oDehdAaPn1FKvuTPDO5tmbfAfs3Sp
 Y3y4+Vv5sc01I25qNeSh6bwdGnkF3Ko2Y9e7OrsixLT72sgAdWLu94cCL+ctg3aWq0Taj8O/rVT
 0MEj3tQCdqpDgWa1zg/3QC9Cmya+ywFMWYzJYZ8pphf6K8JfPi12j8STrIuX0fOpYbskBEdMbC+
 knM8CB7Ith6YCv4sm3yH2HAGP561/yDo4GBFdusgBsiB+jWQRwcFXRvvHmTLx1u5nHOAPDQBMLH
 Y6eUB+5fTVy82docbbg==
X-Proofpoint-ORIG-GUID: b78tVctcslG9K-rAtjULCjp4AgPvs_Lz
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2e1ff2 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=KH4J0qnTFn7bdXHLH_4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfX+PqZUkkjSFWn
 a1n/xl7WKqHd6WqMV450J4p1eragAG5EchEX8kKekK0h9dUhESp4KgtZQHSxgUpc4Be72MUULjl
 tv1dODKWuAyta3JVZVq/As1DzJ01y3I=
X-Proofpoint-GUID: gHoR5Qm89ApFhpfKioJLWam0seqc1VIB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250029
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/25/26 1:16 PM, Srikar Dronamraju wrote:
> * samir <samir@linux.ibm.com> [2026-12-24 16:48:39]:
> 
>> Hi Srikar,
> 
> Hi Samir,
> 
>>
>> On 19/12/26 8:09 am, Srikar Dronamraju wrote:
>>> In pseries DLPAR CPU add and remove paths, finds the logical CPU
>>> corresponding to each interrupt server by walking cpu_present_mask.
>>> Currently, the lookup starts from the beginning of the mask for every
>>> thread.
>>>
> 
>> I tried this patch on the latest upstream kernel and performed basic DLPAR
>> CPU add/remove operations. While testing DLPAR core add operations, I
>> encountered a kernel panic (“corrupted stack end detected inside
>> scheduler”).
>>
> 
> Thanks for testing the patch and finding a valid issue.
> 
>> System Configuration:
>> #####################
>>
>> Hardware: IBM, POWER8 (architected) pSeries.
>> Processor mode: Dedicated mode
>> Number of cores: 100
>> Memory: 1000 GB
>> Kernel: Latest upstream kernel
>>
>> I tested the patch using three different methods to confirm reproducibility.
>> In all three cases, a kernel panic occurred during the DLPAR add operation,
>> though the call traces varied slightly:
>> ======================================================================
>> Case 1: Applied using b4 apply (applied directly via mbox)
>> ======================================================================
>> Applied cleanly on the latest upstream kernel. Upon booting and performing a
>> DLPAR add core operation, the following kernel panic was observed:
>>
>> [ 1119.205676][ T8207] Kernel panic - not syncing: corrupted stack end
>> detected inside scheduler
>> [ 1119.205682][ T8207] CPU: 20 UID: 0 PID: 8207 Comm: drmgr Kdump: loaded
>> Tainted: G        W   E 7.4.0-150700.51-default+ #2 PREEMPT(lazy)
>> c1f0f53e08dbbfad13d66e003ebb26ddcb5a0920
>> [ 1119.205689][ T8207] Tainted: [W]=WARN, [E]=UNSIGNED_MODULE
>> [ 1119.205691][ T8207] Hardware name: IBM,9119-MHE POWER8 (architected)
>> 0x4d0200 0xf000004 of:IBM,FW860.A2 (SC860_236) hv:phyp pSeries
>> [ 1119.205694][ T8207] Call Trace:
>> [ 1119.205696][ T8207] [c00000008d9b13c0] [c0000000012d9320]
>> dump_stack_lvl+0x84/0xc0 (unreliable)
>> [ 1119.205733][ T8207] [c00000008d9b13f0] [c000000000231c98]
>> vpanic+0x1b4/0x480
>> [ 1119.205746][ T8207] [c00000008d9b1490] [c000000000231fa0]
>> do_panic_on_target_cpu+0x0/0x30
>> [ 1119.205757][ T8207] [c00000008d9b14b0] [c00000000134b874]
>> __schedule+0x1d94/0x1da0
>> [ 1119.205768][ T8207] [c00000008d9b15e0] [c00000000134bbd8]
>> preempt_schedule+0x48/0x80
>> [ 1119.205778][ T8207] [c00000008d9b1610] [c000000000303f0c]
>> vprintk_emit+0x1fc/0x410
>> [ 1119.205787][ T8207] [c00000008d9b1680] [c000000000305b10]
>> vprintk+0x30/0x80
>> [ 1119.205796][ T8207] [c00000008d9b16a0] [c0000000003056bc]
>> _printk+0x3c/0x50
>> [ 1119.205804][ T8207] [c00000008d9b16c0] [c000000000686734]
>> __dump_page+0x124/0x310
>> [ 1119.205815][ T8207] [c00000008d9b18a0] [c000000000686958]
>> dump_page+0x38/0xc0
>> [ 1119.205825][ T8207] [c00000008d9b1910] [c0000000006f88f4]
>> free_large_kmalloc+0x104/0x140
>> [ 1119.205836][ T8207] [c00000008d9b1980] [c0000000001c82c0]
>> dlpar_free_cc_nodes+0x60/0xc0
>> [ 1119.205848][ T8207] [c00000008d9b19b0] [c0000000001c82a4]
>> dlpar_free_cc_nodes+0x44/0xc0
>>
> 
> As pointed by Shrikanth, the same issue was found by Sashiko in its review.
> 
> https://sashiko.dev/#/patchset/20261219023909.859278-2-srikar%40linux.ibm.com
> 
> Returning -EINVAL when ibm,ppc-interrupt-server#s is absent is indeed
> breaking the code causing the panic.
> 
> A fix to avoid calling pseries_add_processor() when
> ibm,ppc-interrupt-server#s is out of scope for this patch.
> 
> I think the best option right now is to go with v1.
> 
> Right now I can think of 2 options.
> 1. pickup v1 as is. (preferred)
> 2. I post Repost v1 as v3.
> 
>> ======================================================================
>> Additional Note:
>> ======================================================================
>> I also tested the v1 version of this patch series in the same environment,
>> and DLPAR add/remove core operations worked without encountering any kernel
>> panic or errors.
> 
> Thanks for verifying that v1 works.
> 
> Madhavan, Shrikanth, do let me know which option to go?


v1 with those minor cleanups would be good. (not v1 as is)

> 


