Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E37606A31F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 07:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hCfcn4Q/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwd9F68wcz2yR1;
	Fri, 25 Dec 2026 18:46:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798184817;
	cv=none; b=jV1xWRyGzVMH1I4zX9Nj0TDjvng6C4Xm/M8PoMHKqlPkiPDUF0e9nDhk0m3YYEKB5VkrX2eXaGv6WMx/D+C/ItTLa7LqKXm3YQNr0UMF9iC9+pW1XYf7smszsZC+/Z32wVit1FCNVnKp6FmhO0DiB4sr4P1eegWVPjfSeA5LExUB+4JUU1LsjidbNWUVDfgbIwrtzvx0ANrBZeDqavnjJohxTVjNokp0ht7EnYCPZfyPrZyKS+LUTzw4UMVSMrLSGOBfJXxKffbaCO1pLxDzuYHWDh8vhaXx7lqwyu1el+ceKoqxDVV8QB2scIjylKeFhSP5TpsC3Gtkhirc3T5Gsg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798184817; c=relaxed/relaxed;
	bh=E41KZypUI3CPweOS1+GIxTkbbsTiJkG3ZLZZW5hTgVk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Wvx4bqmeShlyYf9R91j9RKttIVMV+B2rKvJI8kIWrpGYekRZ2oA1ZbiyO5FNQrZGEv5gKLKElCcd5iZ9WvlJIW5E6mxSw0RFk6J/m7ytGlKPxb7XZTBzwbDApAE0Qeup7nvQIoqSfwLyJYtMpBTGgqiyL0S7K+sUX8/ULGatX+dzCHvLmT+gQ0Ozdi07SnRWD9MHiheYjNIPfd20llv6wuDND0B/QWJSM+/RRGJ97VgL9sHKWnubfKJQ0sxqP1kL/pAKtyPR7mV4D6S0EFSV9n9+8eIkpKWZ56OwbGvzwjdXsz2G1GbLgQ0IyJjFRz6sbhVHsF/jxGkbo9telhwRXw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hCfcn4Q/; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hCfcn4Q/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwd9D4wfFz2yQn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 18:46:56 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40gFK063923;
	Fri, 25 Dec 2026 07:46:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=pp1;
	 bh=E41KZypUI3CPweOS1+GIxTkbbsTiJkG3ZLZZW5hTgVk=; b=hCfcn4Q/tMjQ
	2Kuap2exEDFiNjiNMTmsg+MjthsUhNsc87H0IWBV568wA1P+ilUeRq7fnaVT7VCz
	tUtbh/JRBS4LiCUYyE/PIMX/p0rbFfg8+8WttceFuJx1Uti82VIKIqzmB7A2XkzN
	kc92XQBrFvrMutZqJbHIT8JuMrgJLwKDIppRH00yviwq/6Q49j/WRti9obPIZIIq
	GySUHnQwiuoMM/y0scxSWuk892zIIyJJQlYG52X8bUHXzhllyUKWIKLKZSHQlzNg
	4waED0wk44SxNx2Voj1qxDqwOoX7/V3anOfdXs4Qfcf+75veBf43kAynWHETDHYv
	MCzUv9161A==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uf66q3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:46:45 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP44KL43688793;
	Fri, 25 Dec 2026 07:46:44 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vr6s2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 07:46:44 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BP7khWF23593640
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 25 Dec 2026 07:46:43 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 069A858055;
	Fri, 25 Dec 2026 07:46:43 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 159315804B;
	Fri, 25 Dec 2026 07:46:39 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 25 Dec 2026 07:46:38 +0000 (GMT)
Date: Fri, 25 Dec 2026 13:16:37 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: samir <samir@linux.ibm.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Ritesh Harjani <ritesh.list@gmail.com>,
        Nysal Jan <nysal@linux.ibm.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
Message-ID: <ay4fXf9Yphmh38Ix@linux.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
References: <20261219023909.859278-2-srikar@linux.ibm.com>
 <fc7672c6-ceb2-4f42-8536-3a65b13d85a9@linux.ibm.com>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <fc7672c6-ceb2-4f42-8536-3a65b13d85a9@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfX+ealcKDVwVOw
 ioFnpw6h1eAcCOV7xWmb3/8cd959hVqvZ3xiKZfW41So8vgyDqebp2RLZoXWbPAJGvQeNtAZiUS
 nkW2M7j/Tv9K4H0US+03JGHgdC5pRrc94eDmVhpQkXxx55f9Y3zT6EirOqdu6vPStIEb+IYQbWJ
 UVEectkqPQ9Xkxmt5ZFFAerXXnoiDsLF0Y54MWaR6AncAY8TM1oNVU33/YQEr2naTKZGear4Fb+
 ak0GWS2zy5FWFr0LoiyYETvBNcbzIfvm8tQ5e+w++ySTaLqjr3JlvefU5elMifHq22/TPgCGGeq
 HuBTQ6aiCsYcsNe2u9KmOf/UfZnD3KQiOYg+XEIRvKLEr7Dl5aoyt6rmBka1y40r/LPkR3u2Rvt
 tFFmctUGNgIVt+Na9KAm9C3XQL8QABqO9JHbiFHtvcmha+XywmuWtIyzgucCkmvhI3LUTaARVH7
 VmqqwEdRqrcTAFXg7zw==
X-Proofpoint-ORIG-GUID: PWZq9Ck1Jea-uUcMczCKW2Z_9Id7pcwZ
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2e1f65 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=i1kS0Ii6BD6G4QBrhe0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOSBTYWx0ZWRfXyIcYWvd5FS5W
 JBYrQ+inIqnqHECAnqL1qX0dcn55i3YJ0BabXrZaNjO7aTMxFAr7An1Ds6oxlLGWfIeXCThOCTj
 XpOsG8DRHn3SooK1MLfxaH4b4/4molc=
X-Proofpoint-GUID: Uzv8ZFWyFrFLzIp5e0dkMgBC3CI7YOHL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250029
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* samir <samir@linux.ibm.com> [2026-12-24 16:48:39]:

> Hi Srikar,

Hi Samir,

> 
> On 19/12/26 8:09 am, Srikar Dronamraju wrote:
> > In pseries DLPAR CPU add and remove paths, finds the logical CPU
> > corresponding to each interrupt server by walking cpu_present_mask.
> > Currently, the lookup starts from the beginning of the mask for every
> > thread.
> > 

> I tried this patch on the latest upstream kernel and performed basic DLPAR
> CPU add/remove operations. While testing DLPAR core add operations, I
> encountered a kernel panic (“corrupted stack end detected inside
> scheduler”).
> 

Thanks for testing the patch and finding a valid issue.

> System Configuration:
> #####################
> 
> Hardware: IBM, POWER8 (architected) pSeries.
> Processor mode: Dedicated mode
> Number of cores: 100
> Memory: 1000 GB
> Kernel: Latest upstream kernel
> 
> I tested the patch using three different methods to confirm reproducibility.
> In all three cases, a kernel panic occurred during the DLPAR add operation,
> though the call traces varied slightly:
> ======================================================================
> Case 1: Applied using b4 apply (applied directly via mbox)
> ======================================================================
> Applied cleanly on the latest upstream kernel. Upon booting and performing a
> DLPAR add core operation, the following kernel panic was observed:
> 
> [ 1119.205676][ T8207] Kernel panic - not syncing: corrupted stack end
> detected inside scheduler
> [ 1119.205682][ T8207] CPU: 20 UID: 0 PID: 8207 Comm: drmgr Kdump: loaded
> Tainted: G        W   E 7.4.0-150700.51-default+ #2 PREEMPT(lazy)
> c1f0f53e08dbbfad13d66e003ebb26ddcb5a0920
> [ 1119.205689][ T8207] Tainted: [W]=WARN, [E]=UNSIGNED_MODULE
> [ 1119.205691][ T8207] Hardware name: IBM,9119-MHE POWER8 (architected)
> 0x4d0200 0xf000004 of:IBM,FW860.A2 (SC860_236) hv:phyp pSeries
> [ 1119.205694][ T8207] Call Trace:
> [ 1119.205696][ T8207] [c00000008d9b13c0] [c0000000012d9320]
> dump_stack_lvl+0x84/0xc0 (unreliable)
> [ 1119.205733][ T8207] [c00000008d9b13f0] [c000000000231c98]
> vpanic+0x1b4/0x480
> [ 1119.205746][ T8207] [c00000008d9b1490] [c000000000231fa0]
> do_panic_on_target_cpu+0x0/0x30
> [ 1119.205757][ T8207] [c00000008d9b14b0] [c00000000134b874]
> __schedule+0x1d94/0x1da0
> [ 1119.205768][ T8207] [c00000008d9b15e0] [c00000000134bbd8]
> preempt_schedule+0x48/0x80
> [ 1119.205778][ T8207] [c00000008d9b1610] [c000000000303f0c]
> vprintk_emit+0x1fc/0x410
> [ 1119.205787][ T8207] [c00000008d9b1680] [c000000000305b10]
> vprintk+0x30/0x80
> [ 1119.205796][ T8207] [c00000008d9b16a0] [c0000000003056bc]
> _printk+0x3c/0x50
> [ 1119.205804][ T8207] [c00000008d9b16c0] [c000000000686734]
> __dump_page+0x124/0x310
> [ 1119.205815][ T8207] [c00000008d9b18a0] [c000000000686958]
> dump_page+0x38/0xc0
> [ 1119.205825][ T8207] [c00000008d9b1910] [c0000000006f88f4]
> free_large_kmalloc+0x104/0x140
> [ 1119.205836][ T8207] [c00000008d9b1980] [c0000000001c82c0]
> dlpar_free_cc_nodes+0x60/0xc0
> [ 1119.205848][ T8207] [c00000008d9b19b0] [c0000000001c82a4]
> dlpar_free_cc_nodes+0x44/0xc0
> 

As pointed by Shrikanth, the same issue was found by Sashiko in its review.

https://sashiko.dev/#/patchset/20261219023909.859278-2-srikar%40linux.ibm.com

Returning -EINVAL when ibm,ppc-interrupt-server#s is absent is indeed
breaking the code causing the panic.

A fix to avoid calling pseries_add_processor() when
ibm,ppc-interrupt-server#s is out of scope for this patch.

I think the best option right now is to go with v1.

Right now I can think of 2 options.
1. pickup v1 as is. (preferred)
2. I post Repost v1 as v3.

> ======================================================================
> Additional Note:
> ======================================================================
> I also tested the v1 version of this patch series in the same environment,
> and DLPAR add/remove core operations worked without encountering any kernel
> panic or errors.

Thanks for verifying that v1 works.

Madhavan, Shrikanth, do let me know which option to go?

-- 
Thanks and Regards
Srikar Dronamraju

