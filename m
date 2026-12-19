Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37DF606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 06:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Yy39BaFR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrw9D0h54z3c0H;
	Sat, 19 Dec 2026 17:49:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797662944;
	cv=none; b=BLewkhXyYq9ubYouuZYXEPzKPdP9kMz7wi5Uywh2PtIy/KApbifxxzkFD8TzuR/r71tmP73by+0P4z5AwZCix/0fVpVO4nH7rEP2Vdt2tX+AvVnvPAIAL5t7Vp6VRGQiKVbfNRSA6vq4sbK5JfgfCRAq44gt+UM8cY6EDDMcl44Ccl2Jzbl2F7EtavgRVLVosLYMdJULeARKsu6gFbvwM7eyBVdhmf0pI8MY13hTqCl1qwdMcU3+VwzLwKlcToGw/On7iZ/NyGM1AU1EAHBG5wOyoOvrXOLU3n58EHBD7K7iLQEbJXcncGhmCdiMdjM0gOcHvYEuW2dSMU9AKS1Grw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797662944; c=relaxed/relaxed;
	bh=JZbYPTMJ+R7E3zXRTcTE/zXWNTScsq2KVz52eh9hGM4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=V4LVch7x8UZRxP6CvZA20cKatXgecD4QEA38g80Q7uXONKM2U2GDh3wqsvFtMMpy4H1q3D4PylaBzOh3jxZuu8Qq5gh5FQ+R8NGnmLQoXxMCxE13VYmBe+hVNXoZdlEtgI1cS8zdbo5ZjPHHSerHuMI1Q6Lask1iUg09rB5jVR6FcXrh9qVdP2NpKayGaTkqrONCFe4wn6IR4SIuvwD9IaFCzGZtWSeEFxZ/Suy+xmWsygrTZKnBcl6CKsSM/kGL6xMvs5CLHBlmk7e/GrJiqpztiDfFA0dg0CGaNG9xJxcoQUiTVUNbI9ic7amJ0kshGo6oNZrDbM7L7snllVFSYg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.vnet.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Yy39BaFR; dkim-atps=neutral; spf=none (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.vnet.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.vnet.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.vnet.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Yy39BaFR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=linux.vnet.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.vnet.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrw9C1wtMz3bqZ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 17:49:02 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ5iA6p2123211;
	Sat, 19 Dec 2026 06:48:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=JZbYPTMJ+R7E3zXRTcTE/
	zXWNTScsq2KVz52eh9hGM4=; b=Yy39BaFR2SkErhPqNy0YmxlrPxdDVQ8cMrBWq
	Uwoq6zAHsYyoKX1KdXlyV0QdlJL8nh/jXHplCGqJTQWYOsqCdRvHp+SZJmEhHcnR
	0GS3N9B3h2r/WEYjRwTelu1cQYEWakJ3DjyqklF2u3ObY8E+sv4Bte7C394j3mE9
	bunGDI3/m0TSVRL/DMNe830TCbzhbR7yH4zRWDcYpRHirtrtAvHPeMmRsdayo2dP
	RwxxY4BIVfCGtKOUd1TTAZ3KNQ0SGM9PlW+tOYxDNs9FicHa5wykOnr1wopTl4G8
	NWaAMm/bkaajX17GwhJ3fSY24zV0iBFa60qlEWlOm2eBG+svA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkkdr5j0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 19 Dec 2026 06:48:32 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ4xAPF3395337;
	Sat, 19 Dec 2026 06:48:31 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jnkcmg744-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 19 Dec 2026 06:48:31 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BJ6mUDh53477716
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 19 Dec 2026 06:48:30 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 03EEF58056;
	Sat, 19 Dec 2026 06:48:30 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D385658052;
	Sat, 19 Dec 2026 06:48:20 +0000 (GMT)
Received: from linux.vnet.ibm.com (unknown [9.111.39.95])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with SMTP;
	Sat, 19 Dec 2026 06:48:20 +0000 (GMT)
Date: Sat, 19 Dec 2026 12:18:18 +0530
From: Srikar Dronamraju <srikar@linux.vnet.ibm.com>
To: samir <samir@linux.ibm.com>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: Re: [PATCH v4 0/5] powerpc/kexec: Preserve /cpus node ordering on
 kexec and CPU hotplug
Message-ID: <ayYosrmFaJkzi2x5@linux.vnet.ibm.com>
Reply-To: Srikar Dronamraju <srikar@linux.vnet.ibm.com>
References: <20261218044203.685330-7-srikar@linux.ibm.com>
 <2d9d28a1-96d6-4d00-8fbd-31d995848b5e@linux.ibm.com>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <2d9d28a1-96d6-4d00-8fbd-31d995848b5e@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAyNSBTYWx0ZWRfX5Jv/pfW/n7aZ
 zPpCmZsdhSrWOzVamb0embH9mbZhwalbo6BfKf0r1HVQASMpuTS9+you0PBbX3CeL7R6XWZR10I
 oYVjCbG5bLa2p/rqcWt8z+6k3XJg4sk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAyNSBTYWx0ZWRfXw4zuzZN91zxa
 ixhurrV/PUfbnnlphzCREiTB3MwuQVyAYpz3wS77zhcVWkXuIZ0F+MZDdR9Gww3gtdpxwS3vpbm
 u0hC29CqDjTjJqAorn3aSbx+2FJvg+c1TSdlIigmUEqc2x0R24Q/Snn3z0pPcyD7JOYhgQxwhQY
 azlbZoHOPvKFNucFSDBYgULmbOOa0GO1Z83CbTsiZus5KqAeYi8GaudQcNlOcDRxf0NKCA/moRF
 B72TYDtrYxdRRGX9IGUnkg5QeZs8lkf5eBPBB9s5nHHfAakM7SR1+E/cVaS9CVu/T6BnqjzA6Ye
 sJPsR+2xljy8T0Za8XNvWEUj2HvaGJjE9DEz1gzn83PZXv9xdwYgMRG+rQeSNJ0minwlD9zOEqs
 inRn1XE8FqW+x7WwPBfRUpABKgk3tDM1Asb9+SsOllvlUeCOU2/nDmJSLWEdrMio7lYgvyTvR4f
 5CRNtwDHcTCqQKWrjSA==
X-Proofpoint-GUID: xLj-IbiGTPiIp7sH4zEt7F24i5SeNLiD
X-Authority-Analysis: v=2.4 cv=M5fYuCws c=1 sm=1 tr=0 ts=6b2628c0 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=NEAV23lmAAAA:8
 a=VnNF1IyMAAAA:8 a=wfwYa0RZ3DMHl_iFqh4A:9 a=wPNLvfGTeEIA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: PzcpMsxEV2u2DOG43XOxKxfJ-72i3PXf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 clxscore=1011 malwarescore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190025
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* samir <samir@linux.ibm.com> [2026-12-18 18:15:10]:

> Hi Srikar,
> 
> I verified the patch with the configuration and tests below. No issues are
> observed.
> 
> *Repository:* https://github.com/linuxppc/linux.git (powerpc-next)
> 
> 
> Test configuration
> 
>  * Architecture: ppc64le
>  * Cores: 10
>  * Processor mode: Dedicated
>  * Kernel: 7.4.0-rc4+
> 
> Tests performed
> 
>  * DLPAR operations combined with SMT on/off.
>  * kexec boot of the installed kernel, both before and after DLPAR
>    operations.
>  * Manually triggered kdump, both before and after DLPAR operations.
> 
> No call traces or other warnings in dmesg during testing. All tests passed.
> 
> Regards,
> Samir

Thanks Samir for testing the patchset. Please confirm if I should add your
tested-by tag to the patchset?

-- 
Thanks and Regards
Srikar Dronamraju

