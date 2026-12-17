Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2080606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 06:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L009RZh5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqgGk1Kk2z2xmk;
	Thu, 17 Dec 2026 17:04:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797487470;
	cv=none; b=AnH+ZztSN9dsre8A86K8Dg8NZ8rnarJkX/XsHxCmVqa7E4+2mTW1uEcUH0PvoRlde8t+y/Q24aFose3G+PbB3STy6Uk+53KAInBFnYiax7JnSqanAskmUBiJuA52I/ev91Hj1eXV5wjeSRWASLVUBhyCfnjvI/8PC8YYXc5rA3K73FfIJWSAsdNEyBRic51EjcyNqxwR27PW8OkeX7ly/KG9mcGoCtuqLuP0DsgNCmi3Nm/NqOgUbCQFbWE31S5lgC1pS8iNjghI/IqrHEHtbvldnKNHnSeYP7jxYdfS7e8hkADgiLzR3rVNZiwn6ylIFvSE2xlWlifVhuSqPVt2Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797487470; c=relaxed/relaxed;
	bh=iASINaGW56DYg3yrhyn5qIhF50HubedLyJk8iOjPzdo=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=kN1NVg+HokIXHpYP7MsgaINJFpzEu8F6qQy5oL68ph5KYtwZ4YLYMMpEjQ7DwdxSbma08NTsj7T0rwMhl1L9cPIUOgJBIiH7gZfKri0a1Mh5Ow0hgTpOIIaBibjJKumEEyKSbO1elv3671Q9KP6DVB0gf/JhBRY+wFEDppAs/aDAb+VclDsWJcYES6LvWMil1mzNn1h3vLVag+edsPADVBboyUY2Phr0YerRA5ViM6iJfj8e9dbHz33IfXjh1X23xtaSV2QJ0Opahy/YT9/tP024LLiKjR2wbZTo1al+sRQX4p1LWJI/Zh9+nC4d2dMGGdn8R14InQSCTXzV0nq8FQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L009RZh5; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L009RZh5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqgGj0shcz2xSN
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 17:04:28 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH40Bt31569168;
	Thu, 17 Dec 2026 06:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=iASINa
	GW56DYg3yrhyn5qIhF50HubedLyJk8iOjPzdo=; b=L009RZh5vf1Mlce6hbC81m
	a7XQJ4kzuX+cFnM/KfT1vohL8O0J2NvEiRzN3KVBq5ZFJ6d5fkgqtip4LLkhWhC6
	wbggljgrYDAFR4jQAZ+On1FPC+pzrRewOz9LpEevhh8zApmY9fBdZXyWy4r9RQBO
	0CH4r0jZbxfzsbIht8j0t1JF4JDCTqPO+0gp/cr3OdfGaI5y+DJw8JJ8yLb/G8Hp
	jfADZWuJivYMl7KjcwnIl2C3ikgJyqRwRwoHm9t2CfITdsZ5GWHQBXyeLTHjxXIJ
	Ax4rFY+A80YgCAUYp7Zvby9qGWOnbtuRKz2A/GWReKVi3akp1m/38K5fqrxXoaOA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpwt4d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 06:03:55 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3nRve772687;
	Thu, 17 Dec 2026 06:03:54 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptgjy9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 06:03:54 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BH63oYE15139084
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 06:03:50 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 42AA320043;
	Thu, 17 Dec 2026 06:03:50 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DD9B520040;
	Thu, 17 Dec 2026 06:03:43 +0000 (GMT)
Received: from [9.124.209.3] (unknown [9.124.209.3])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 17 Dec 2026 06:03:43 +0000 (GMT)
Message-ID: <b5e03a92-9da1-4f45-8e94-05549879a920@linux.ibm.com>
Date: Thu, 17 Dec 2026 11:33:42 +0530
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
To: Matt Turner <mattst88@gmail.com>,
        Christian Zigotzky <chzigotzky@xenosoft.de>,
        Anatolij Gustschin <agust@denx.de>, oss@buserror.net,
        Geoff Levand <geoff@infradead.org>, glaubitz@physik.fu-berlin.de,
        erhard_f@mailbox.org, chris.packham@alliedtelesis.co.nz,
        joakim.tjernlund@infinera.com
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
 <CAEdQ38H8Uup076EdfXWiwi_KzSVFgwcQWpKUvjNZpn3G=F0OuA@mail.gmail.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <CAEdQ38H8Uup076EdfXWiwi_KzSVFgwcQWpKUvjNZpn3G=F0OuA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: ozVmoeZ8f90yfVHNjSsW6z3jaqXg7-rI
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b237b4b cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=pGLkceISAAAA:8 a=IbhQaLjfJ6SHB6wSb8IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMyBTYWx0ZWRfXx/yCxs4cOvjy
 ZqblofLwSa9+47aAUVGyowOw0PMI6b8OGzwcj8k1QzkL48kS7MU2wQm1hfRckV0vARRH6fTqUdB
 frKdM8kY4OXkaLM2YOrMX78svNHW6yE=
X-Proofpoint-ORIG-GUID: J3fTiyThNbOmZSqNoRftRJ78E6vH07Q3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMyBTYWx0ZWRfX14rx6RcZ3Dbw
 px29ez9SCjJS/hKEtfnD4NcgvvoOre68cDlLOiUehsTu1nKPhsY5NB2SljewAzhOHmyu9+QFH7O
 vXO0nJ5VzSCuzj5IHmK40QbJupNgOzjUpNjvrezqnCW0Frpnb2lkvLKxzdpQ0uCOQsSSVriDI9V
 X1KkxjkiHZ21P+HXCKSbrYhkrZIcCwt/L3dsCd4BnPb5W1z6JBe1N2vbMcFuz6HRGgKLeFNQCXn
 euDWVeF1EDInEbsCDT+s9sjxeBIU/p3+94n0W9+UipfnbM8JdQoegeNzHvTXfC7q2GUtXPsErbx
 SWdMn3PYt8I4vtiz06siy6ffOCDRC7dLh8dhuVJCEyTJ/euscLF5L3C3GhG1yBltTpTjvnko3DK
 gqNKX6zbJBMfdjsxh2mctJf0D9UbnzaxM/OUzUdWPRzrFkUzGMnW7MHZ67iMqu12p1icdHa3EEe
 UKqc/4gAlDYz114B2NA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170023
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt, Thanks for trying it. Appreciated!

On 12/15/26 1:00 AM, Matt Turner wrote:
> On Mon, Dec 14, 2026 at 5:44 AM Shrikanth Hegde <sshegde@linux.ibm.com> wrote:
>> Please test this series on other PowerPC platforms, particularly those
>> with different device-tree cache descriptions.
> 
> Tested on an iMac G4 (PowerMac6,1, 7448, ppc32, CONFIG_SMP=n) on top
> of v7.4-rc6.
> 
> Open Firmware on this machine describes only the L1 caches, as
> d-cache-* and i-cache-* properties on the cpu node. There is no
> l2-cache node, so the unified and split L2 paths (patches 2 and 4) are
> not exercised here.

So far, we haven't seen split L2 caches, Which sashiko was quite
confident of.

Let me cc few mores folks in MAINTAINERS file and ones i see may have
a different platform. Apologies in case i have missed anyone.

Feel free to shout at me if it breaks your system.

If i don't hear from anyone about split L2/L3 cache, i  plan to drop
PATCH 4 "cacheinfo: Support higher level split caches"

> 
> /sys/devices/system/cpu/cpu0/cache/index{0,1} report the same values as
> before (Data and Instruction, 16K, 4-way, 128 sets, 32-byte lines), and
> lscpu -C output is unchanged. No cacheinfo errors or warnings in dmesg.
> The only new file is uevent.
> 
> There is no id file, though. cache_of_set_id() never finds a match for
> a leaf whose fw_token is the cpu node itself, because
> match_cache_node() starts walking from the next level. So "additionally
> exposes id" in the cover letter is true for L2 and up, and for L1 on
> big-core systems through cacheinfo_get_arch_id(), but not for L1 in
> general.
> 
> Tested-by: Matt Turner <mattst88@gmail.com>

Thanks again!

