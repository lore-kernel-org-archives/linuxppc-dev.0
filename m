Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E47606A31F
	for <linuxppc-dev@archiver.kernel.org>; Fri,  1 Jan 2027 09:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=k/SQdEby
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0z3h61Pmz2yMk;
	Fri, 01 Jan 2027 20:27:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798795632;
	cv=none; b=VdviI1lVpdhWhLI53IjIo8Yd2T/oSQa2LbfQAi2ezTTeOlgXF2Wiym4VVEOfSM8WnPIXcJsjj33uuijCM7YHdEYwi1Wekw0awZQIDMd98ia5hQtadJMqAUU0PHBHZj78fr5rilIQW394KIA2KmXYDycZ+3F5ObR+2vPF38f9t38W8+DkLrGsgLwTsVcl0kTyvJm4S6tjPcH6ANKqzojFh1/r67gGFPJm5GU2r7Fr8LSr5Q6HdvViM7dbrNdBvy0KRQZpY78tZDO2H3Xqx5ZD+b+LvJh0q7wf3VoT/uC34tJ18vwqsI24hAc5ay8QhTTMIFmgGkeSQBNVrv2i6kjW3w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798795632; c=relaxed/relaxed;
	bh=S9281MOUFl7Kh+Q3EAXMjUil09KMQ+3oAcuBbnU2hHo=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=mKKUcUlauv34zsBhcsEoZiD2NEV2Yo5VVfOIkOxmvOqQ+zm4Thd/q6aZ84lJghrbalfDFcwuzUoevoPdAWItdSdTo0wgy6mmGzNrwu3c/rFrblwomYcgazGGdC1gzo45CyImsZzW2AQdox2qqOm6neFxCYN2sMf+MyUYVAWBhM4ntduRW7ETsZAqLwQCBfaDciNycBgdebDs8sqBkFYun96yn3SZsBH3ldTlBiv40bbgUL7e8CKCL25qU6NLFqi5RGACqmZ5KdfYgqmeuig71beb1fyyBRJPc6GHbSGHitqUdXLNyDqkd2MBU0pL3zLTiqZQE38cMrdiP+xtjpo1yw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=k/SQdEby; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=k/SQdEby;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0z3h0Pl3z2xdV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 01 Jan 2027 20:27:11 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 70170HiG1913071;
	Fri, 1 Jan 2027 09:26:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=S9281M
	OUFl7Kh+Q3EAXMjUil09KMQ+3oAcuBbnU2hHo=; b=k/SQdEbyB+v5MlXmNIKyDH
	BdIw1R6u3tNsKmMp/ZQKzqQbWZgkUd6DJO7EmmM6KfDI5vafUpuwsTF9oxsbvMh4
	ouphoAg/vfuh2a8+5z6lypEbPT9epcWoXH6iln6ICat2sZWT4ALiI2ndS4g4iX1i
	QD0rAm5BqiP5PikWLoiiF58r6SmibRxHd5fZpYg10h8QAPl8GGZ/bqalY1p4w8Yg
	UK6gHfVIN11pLnYhM6hPeZ3oRx1eYT8ayBc2CirJF33Z4WiB47ubYBvhOEnm3MGO
	4bLs5J+pw59rKhgBSkp+wmwYyVAd1I1rS6K2FrSsDduSc4IOzW1l3Gu54RYUXc2g
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40ecg6y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 09:26:38 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 7016nNQ2295849;
	Fri, 1 Jan 2027 09:26:37 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jx4yr8q0b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 09:26:37 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 7019QXD948365928
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 09:26:33 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2E84B20043;
	Fri,  1 Jan 2027 09:26:33 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BCF8920040;
	Fri,  1 Jan 2027 09:26:17 +0000 (GMT)
Received: from [9.39.27.106] (unknown [9.39.27.106])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  1 Jan 2027 09:26:17 +0000 (GMT)
Message-ID: <2320221a-6a45-406f-a932-9553ec573fb7@linux.ibm.com>
Date: Fri, 1 Jan 2027 14:56:16 +0530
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
To: samir <samir@linux.ibm.com>
Cc: christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, srikar@linux.ibm.com,
        tim.c.chen@linux.intel.com, yu.c.chen@intel.com, ritesh.list@gmail.com,
        jhladky@redhat.com, blum@kernel.org, mattst88@gmail.com,
        venkat88@linux.ibm.com, maddy@linux.ibm.com,
        linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
        gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
        johan@kernel.org, driver-core@lists.linux.dev, mingo@kernel.org,
        peterz@infradead.org, tglx@kernel.org, sudeep.holla@kernel.org
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <50f00140-7dfe-4b85-864b-b834c103b2dd@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <50f00140-7dfe-4b85-864b-b834c103b2dd@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAzNSBTYWx0ZWRfX1mKbBIYh7JrR
 /S+z3nRANFSCjYzoNnnMEbUAtREltIzMm0vDAd7g3KmyhSD0NrWhvBbDYx6PFSXwNNFsy8WLGEi
 EVuXcXAz2i8WxZgnGlK1ZU9TGhGX8d4=
X-Proofpoint-ORIG-GUID: UfgvsVkRnauTVVYjSE4VldiqSLqQrsUX
X-Proofpoint-GUID: VYTs0ErOY02Y_3GcoNeokaoPjoLdlBUg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAzNSBTYWx0ZWRfXzamhFtOazE5B
 qG1VcZlEQgAV2xCLs0AIsvim5JxTh3Yd58GYL8DOfpTxTqo7tOJi+yi/CoowsKFOH/zC39qEB0M
 m7gesVnhfwUtLD3E2pqt8YpzbJI5QkyPFd+Qj2osaHHFmEgeFiDMgHQ97NvlGG6ByBM9uzPtlNw
 UVz5l3Y4u/Ikvr0k3hozrtbakvOb5q+zXa1TtL3t0uH8UoIeowtttK9m6558PwbjampeAGFhmGH
 S6F6QWUi0+fyJ9PI5JnjJLJcZTkrB3HoRHGit2MblMMd2AxyBeNWdOJrmA+FyIed/hwrskOsg8E
 zsRdQAFNMlvD9TvyqD5IDwSDV2fmZVKGPppwN0/R35vdr8PiUp4zVwMpQGiNM2GMkID3GbDRp0j
 SxDmz7qjar1eqB6Onh5H0chypZxcro+50Rha9TIYrPM6Fz0rDRckMToSU0CaOAYMk0z63hqBPaN
 lPShq6TJ2YT6//xleFA==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37714e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=tqzrcHbF_LedwTUyNW0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010035
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Samir,

> I have tested this patch on a Power11 PowerVM system in both dedicated and shared processor modes. All the tests passed, and no issues were observed.
> 
> Below are the system configurations and test results.
> 
> System Configuration
> ====================
> Dedicated LPAR:
> 
>   * Processor mode: Dedicated
>   * Number of cores: 20
>   * Kernel version: Latest upstream kernel (7.4.0+)
> 
> Shared LPAR:
> 
>   * Processor mode: Shared
>   * Entitled capacity (EC): 10
>   * Virtual processors (VP): 20
>   * Kernel version: Latest upstream kernel (7.4.0+)
> 
> 
> Testing
> =======
> The following tests were performed on the Power11 LPARs in both dedicated and shared processor modes:
> 
>   * Normal boot on dedicated LPAR - PASS
>   * Normal boot on shared LPAR - PASS
>   * Shrikanth’s validation script - PASS
>   * Cache ID and shared CPU list consistency validation - PASS
>   * Cache sysfs values against device tree validation - PASS
>   * CPU hotplug (offline/online of all hotpluggable CPUs) - PASS
>   * Boot with maxcpus=N, followed by onlining the remaining CPUs - PASS
>   * SMT mode transitions (1/2/4/8 and back) - PASS
>   * DLPAR CPU remove and add operations - PASS
>   * DLPAR addition of CPUs not present at boot - PASS
>   * DLPAR reuse of CPU IDs from another NUMA node - PASS
>   * Stress testing with concurrent cache sysfs readers and CPU hotplug
>     operations (10 runs) - PASS
> 
> Validation script reference:
> https://lore.kernel.org/all/d76a72b5-e489-47fe-81bd-a3bf5935c209@linux.ibm.com/
> 
> 

Thanks a lot for testing.

> All the above test scenarios completed successfully in both dedicated and shared processor modes. No issues were observed during the validation.
> 

One observation: You didn't provide your "Tested-by" tag. I see similarly
in few more threads. (You have done the testing, but no tag)

If you want maintainers/authors pick it, you need to explicitly provide it.

