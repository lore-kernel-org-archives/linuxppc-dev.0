Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD36606A333
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 05:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LGVnQUKp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvKlW3wb9z2xjM;
	Wed, 23 Dec 2026 16:08:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798002519;
	cv=none; b=LWZqDw0cDMvBJxq/XUA16WGBFdJAssdG8RstLRykJ3fKgC5lBt+Y8QpyRgaPPpwTXjeXiziYERoArykNUj1mppexeIJSaD+b0H/57T/yM4rX4ZR8hjfkq/ss3jWU9gGH1uMgnarLZz9mySpR+wvbNboZw6mdOUlq2qDmLEVTxt4JoF4bRJ6Ul0nZAkZ/PW7OQynEfs/EvpKwDRiNSCoKxCLblx6UWDZGNUWR1aOV90n/fBuAb6eS5yLixEPqR78HNY7KCrfp+lH6t8KEO2xdX7XT/27zU9pTDJQ8bryYG4Vu3LTwvoDp/eti+6c0Df0fwC8pwunInswjMiy+lE6ieQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798002519; c=relaxed/relaxed;
	bh=tXlOipyX/jxNxbsVWbjACxKCAAuSk6tE/CFrgkZSvmI=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=MdQbUe3VyAL6cGjx6cDF9ixhveoRjpBQCfEXce9T93mOoO2wvxFsbBJHbpQU3BPRLPr87DuRb00Ky1Hkfs1SUCtewh3WQ62GNg77JdPGxqx8E/fFN+Wtvu20koLT6+32mOP5UYLPGsPBylPcCGeeazqfLpqCV2cIT3B6VLDAo4gQgjoln6BNjFGkRotd+7H8aofqr6SFZLc4qBhFg17qfRPCINox82J3l3mxONVaak5ylibnoJpIWdRxiCmR3wmAU6LKflHa3+Rb8k45UzJH6IDP/TvVhrifd0LklPVvlrS2Yb9IgHTXvbvURHRQVIASEfrl7OxHu0buEWQZs5mGkA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LGVnQUKp; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LGVnQUKp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvKlV5sfnz2xdV
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 16:08:38 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41kcT2394307;
	Wed, 23 Dec 2026 05:08:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=tXlOip
	yX/jxNxbsVWbjACxKCAAuSk6tE/CFrgkZSvmI=; b=LGVnQUKpMKOMo5r1u1E/V/
	QPlx1hjaYuPuI6M3E5YcIDde2KNW+ZgydUOC2Fy+J3iD9NemX3YCPwz6ftOKMknP
	bZx0DHbF+xvlhiVie+j5l1evIyoxM6GILJ0TZ2uNPbVJhjFNdBkQeDzjxXiL+zIs
	2QbU6LgeKAi6etCkEu0+XetovujK6A1ZOgPtLaElM26zkCeDwSuy3v+iF8jS6yaX
	m0e8heifomJUnTemkPt52dWVLqqFdx41fm8+aO2GYQa0a1RwihOkkvDhfws3a8st
	XM24HRM5LBd6qqSLk2t62iE0YryHWza2BB6a7BEmnshph6KHk8CSghmQ7mVedkDA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkgjd3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 05:08:00 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44RRC1745331;
	Wed, 23 Dec 2026 05:07:59 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g1un3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 05:07:59 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN57uWv51773812
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 05:07:56 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EA08120043;
	Wed, 23 Dec 2026 05:07:55 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B07F320040;
	Wed, 23 Dec 2026 05:07:41 +0000 (GMT)
Received: from [9.124.210.231] (unknown [9.124.210.231])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 05:07:41 +0000 (GMT)
Message-ID: <2f053c20-f117-42d1-accc-aa327ef059aa@linux.ibm.com>
Date: Wed, 23 Dec 2026 10:37:40 +0530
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
Subject: Re: [PATCH V3] powerpc: Support for generic TIF bits
To: Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
        chleroy@kernel.org, ritesh.list@gmail.com, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, msuchanek@suse.de,
        atrajeev@linux.ibm.com, renzo@cs.unibo.it, agordeev@linux.ibm.com,
        bwiedemann@suse.de, mchauras@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, linux-rt-devel@lists.linux.dev,
        Venkat Rao Bagalkote
 <venkat88@linux.ibm.com>,
        Samir M <samir@linux.ibm.com>
References: <20261221125502.609880-1-mkchauras@gmail.com>
 <f3e2aabd-a818-4c72-a72b-9f67705a733d@linux.ibm.com>
 <aytT_CNQAGXQhiUH@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <aytT_CNQAGXQhiUH@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: oYz__YwT7vVTEr7W8hoJUhNj4rSpA2oZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxNyBTYWx0ZWRfXzE96dUkPFe+s
 cMEeAeY6WDShch5fFsVpIcu9tkblCVwDGvsMaif3pYrN1jPgVxEl34eWNuc+R51KvYZwshYz3Ss
 jva78ZbmGYzpbWFgg9Zfcp1Jn4oODQU=
X-Proofpoint-ORIG-GUID: rMZ83VomtABK_OZ6e-nH2rMJuIYnfS6y
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2b5731 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=HBEtfhJ8k_B1VygTMp4A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxNyBTYWx0ZWRfX6JlPn0Y+kyHm
 hkBZ+R9x3xziOzmDzW4NR/oSg1SIlABdeo75EZtJumUbzgqHjL+9uYLMd61/Rc47W8MYZrRD8ix
 fxiRW2+G59JxufJrxlklOhHjiWK3t0h+JOpMIwU13H47AkOAeGojTaZYU0/p3GzQ2j/icmVxMax
 sJ2koXnxoVwdN3uZesvTbrCNmlJUsj7fWFZjwsswDJY/UnRBTdskT9Hc3OidIMqcdc1MBLvHtA6
 fTy21BIYGALmV9XxfCO43i8p5o5q6vE2hP7ctNTQGgJ1sJPBeQiGpn+2MXLurjEDsVnY4pV+hnH
 DB9s/8D25PKgm8KsDelVMiEiJwom65sLHWIpBNbYNIZXGQgX6pdjjT6wSubxP1tUln+OiwNitwj
 sqPGhoBMbBQLbiTGsTEK9+Zct+owy5l4yHgb2rq3ycWkM4C+V+trHDpuLwdf3EWl9X75/2Tnj67
 GquFF9052TTdw5XL0Qw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230017
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/23/26 10:26 AM, Mukesh Kumar Chaurasiya wrote:
> On Mon, Dec 21, 2026 at 07:09:03PM +0530, Shrikanth Hegde wrote:
>> Hi Mukesh.
>>
>> Thanks for following this up.
>> Also please ensure to run ltp and our CI suite to not see any surprises.
>>
>> +cc venkat, samir,
> [...]
>>>    						for stack store? */
>>> -#define TIF_MEMDIE		17	/* is terminating due to OOM killer */
>>
>> TIF_MEMDIE is an independent cleanup. I would prefer to see it in different patch.
>> (Though it is one line code and seems to be a dead code)
>>
> Hey Shrikanth,
> 
> Thanks for the review.
> I'll add this as a separate patch.


Ignore that TIF_MEMDIE comment. I mistook it as only removal. generic tif has it
already. Sorry for the noise.



> 
>>>    #if defined(CONFIG_PPC64)
>>> -#define TIF_ELF2ABI		18	/* function descriptors must die! */
>>> +#define TIF_ELF2ABI		21	/* function descriptors must die! */
>>>    #endif
>>> -#define TIF_POLLING_NRFLAG	19	/* true if poll_idle() is polling TIF_NEED_RESCHED */
>>> -#define TIF_32BIT		20	/* 32 bit binary */
>>> +#define TIF_POLLING_NRFLAG	22	/* true if poll_idle() is polling TIF_NEED_RESCHED */
>>
>> TIF_POLLING_NRFLAG defined by include/asm-generic/thread_info_tif.h.
>>
>> #ifdef HAVE_TIF_POLLING_NRFLAG
>> # define TIF_POLLING_NRFLAG     6       // idle is polling for TIF_NEED_RESCHED
>> # define _TIF_POLLING_NRFLAG    BIT(TIF_POLLING_NRFLAG)
>> #endif
>>
>> So, please remove it.
>>
> yeah, i'll remove this.
> 
> Regards,
> Mukesh
> [...]


