Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08015606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 17:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hAMJLKx+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzxc550TYz2ylm;
	Thu, 31 Dec 2026 04:18:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798651093;
	cv=none; b=JRbZt1HMyeGfn0paP+nEaiU1Hguq2cKMJeKu8AGDNaLp6Xe1smdiYjRZRkuTicEJfnYm4ooUO/YLTc6rCkv3rsaIi2+TcPbeGrQKsOa4bmN68sJnCpflZbuAC+AXPkGp5oc3RyCVKBCTEYkIVjVCzak8g1hy8aClePfzO2/n61dFlvH555ENvs8CRbTt+7yf7NZlyqTVjz9ql/0ZAvAEvpyP0F6L2Tl6UjRLHQU9hjyrie8Wr227l/3pvCWF7r6xW4aMza4gx7i8HGnoub3cbH2XQcVh3AXDjguOpguSR3RzLH46mOITKSeGxE8AFXqC3TV6RK2QHiH5vAJqvWCrOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798651093; c=relaxed/relaxed;
	bh=yWSs3nrql+87mSQtP7JALvP0XHtjQ79vVRivsrEdPq0=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=ATr/52JVbEF1PdTYJbiSCW5m3NT1V+6zrUtqqXiEyBJBzHnz3UE1tVDlYJsx+k+bRIlg2i7uO9zeHt/zqELF90gxGhoVGk93vMDvVTdfvb2k9s0PWNoR2T5KkSui9O7sFw43PjTLv3EZTp/rxmfoRX1NjFpszFeTQ2tcX3FNH2iGh76sWUt3u+gCof1nZp1hDy6EgYgyzLZWKgrhCjqahMPv1y4jya6NskpFIUJ0/Nv8jpgzfmQo/LD6WAdTxTf6VbNkEf7xyvRYKVf3doOAixB7nbdkCkExhIbffJGTZveAJrsqeDbxrEgtQxvfB9PzqcH0Hn1KOjD92T0ZJBlEXQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hAMJLKx+; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=samir@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hAMJLKx+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=samir@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzxc43tH4z2xKv
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 04:18:11 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUH0GOI3079209;
	Wed, 30 Dec 2026 17:18:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=yWSs3n
	rql+87mSQtP7JALvP0XHtjQ79vVRivsrEdPq0=; b=hAMJLKx+mSDxblz4U1ZJOS
	fif80s0wzZQPeegO51culGXQg4AD+686op1pPo/+8Vzff6xsOr1Svlprm1desKUq
	lHr0PTl6kDvFc5vI5rJBi/H8hnVJgN+hrqnccXwxgRCRfVy3MdvExwMwuMWaZiNg
	TK53WDwK+SpRs8/znliMt7mb4b5a4sWNXQn/oa0ll/nymzMi7G119S4o+2MzveSX
	ZhVN200ybnYChq1GPo16cubCHjwSpQHtKiZblq6Yj8xembdkeMlZw/1Dva38r8MM
	l/gcv6jQnlB49U1ZMFkSy7ck6tUgaUS2w6ZiBICSg3bcCAXQ2+UfyW/bH5BQKpKQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt533xq8b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 17:18:01 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUH4RIA405075;
	Wed, 30 Dec 2026 17:18:00 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jvfv0krw2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 17:18:00 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BUHHxs424118000
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 30 Dec 2026 17:17:59 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C885B58056;
	Wed, 30 Dec 2026 17:17:59 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8503F58052;
	Wed, 30 Dec 2026 17:17:56 +0000 (GMT)
Received: from [9.43.82.173] (unknown [9.43.82.173])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 30 Dec 2026 17:17:56 +0000 (GMT)
Message-ID: <584a1684-6b21-49ad-bdde-5e5717b4bf65@linux.ibm.com>
Date: Wed, 30 Dec 2026 22:47:55 +0530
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
Subject: Re: [PATCH v3] pseries/hotplug: Improve CPU lookup during DLPAR
 operations
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Nysal Jan <nysal@linux.ibm.com>, Haren Myneni <haren@linux.ibm.com>
References: <20261225090913.145146-2-srikar@linux.ibm.com>
Content-Language: en-US
From: samir <samir@linux.ibm.com>
In-Reply-To: <20261225090913.145146-2-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX7J67Ha2ZK1Jx
 /5yWjYsK+/kvVB9wYtkILD/Qrz5z8IYNtH2gfuOdR+cxO8cdXZZeKPgbJadlZ9tO/1iFZO+Ukoy
 Vflu17asLG/Q27xEYMgomWS9ESzCyMtw8GbNWFeSgaLFTYn0biwT8p5IPNJGmIheWrlkeju9HmQ
 fVkz+87aEC/5jnm8pbPQgyCNIiPoZ2pt3uOpDBkpmnx7AiFtyeIoMg2vPCwECENY55fGw78c8aU
 5Iw6nYl7dbfVkS5Tw2elo8VzkZ+WJ0fqHX5wrOUeulI+BZ68+ijLt+AP3tUUj4GnU7KOhBIZRU0
 nvXcWhWpCZ/V2Hy1bwF7AyorPr7cHjY7D3Zc6ug/u1c9cuLzaCVJQANmnmcxMX8ylmFq1JvdpLT
 +nYBR7xVuegdDTZnInWwN8DdyC/CasH0vlAcgVA4+LPsRHap/KK0jxdqhBcA+fLo86mAA770OCA
 +xN4hz49XQ0Yul9H0ig==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b353cc9 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=dQqi9dTdrbTLNboA4UUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: KJkT3MF3kHCGgKTD_QYD2kCAIXXmjkno
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX7poD4tHUrcUx
 HN3OBoGVwJoZVPaxKEt1GO/e14izE4Y2msOU0NxXJpXO/hsrDrxWVlD+sFRM2tff+ttGu1n8TqE
 rhxGneIqWB+BKgik5EEIxgk9JBF6ZVI=
X-Proofpoint-ORIG-GUID: hkXzLTyhneYo3fVG-lmax-T_UG7q9q1N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1015 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Srikar,
On 25/12/26 2:39 pm, Srikar Dronamraju wrote:
> In pseries DLPAR CPU add and remove paths, finds the logical CPU
> corresponding to each interrupt server by walking cpu_present_mask.
> Currently, the lookup starts from the beginning of the mask for every
> thread.
>
> Avoid repeatedly searching from the beginning of cpu_present_mask.
> Remember the previously matched CPU and use it as the starting point
> for the next lookup. Use for_each_cpu_wrap() so that the entire
> cpu_present_mask is still searched if necessary.
>
> This reduces repeated traversal of cpu_present_mask while preserving
> the existing lookup semantics.
>
> Also add few changes to maintain consistency like pr_warn instead of
> printk, check for nr_cpu_ids instead of num_possible_cpus()
>
> Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
> Changes since v2:
> - pseries_add_processor() doesn't return -EINVAL if property is not
>    available. (Sashiko/Samir)
>
> Changes since v1 to v2:
> - pseries_add_processor() now returns -EINVAL if property is not
>    available or or not enough length. (Shrikanth)
> - Use pr_warn instead of printk for consistency (Shrikanth)
> - Checks with nr_cpu_ids instead of num_possible_cpus() (Shrikanth)
>
> v2: https://lkml.kernel.org/r/20261219023909.859278-2-srikar@linux.ibm.com
> v1: http://lore.kernel.org/all/20261218054322.698886-2-srikar@linux.ibm.com
>
>   arch/powerpc/platforms/pseries/hotplug-cpu.c | 21 +++++++++++++-------
>   1 file changed, 14 insertions(+), 7 deletions(-)
>
> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> index dac2332eec71..8e2513f1df6b 100644
> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> @@ -304,6 +304,7 @@ static void pseries_remove_processor(struct device_node *np)
>   	int len, nthreads, i;
>   	const __be32 *intserv;
>   	u32 thread;
> +	int start_cpu = 0;
>   
>   	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
>   	if (!intserv)
> @@ -314,9 +315,11 @@ static void pseries_remove_processor(struct device_node *np)
>   	cpu_maps_update_begin();
>   	for (i = 0; i < nthreads; i++) {
>   		thread = be32_to_cpu(intserv[i]);
> -		for_each_present_cpu(cpu) {
> +		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
>   			if (get_hard_smp_processor_id(cpu) != thread)
>   				continue;
> +
> +			start_cpu = cpu + 1;
>   			BUG_ON(cpu_online(cpu));
>   			set_cpu_present(cpu, false);
>   			set_hard_smp_processor_id(cpu, -1);
> @@ -324,7 +327,7 @@ static void pseries_remove_processor(struct device_node *np)
>   			break;
>   		}
>   		if (cpu >= nr_cpu_ids)
> -			printk(KERN_WARNING "Could not find cpu to remove "
> +			pr_warn("Could not find cpu to remove "
>   			       "with physical id 0x%x\n", thread);
>   	}
>   	cpu_maps_update_done();
> @@ -337,6 +340,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
>   	int len, nthreads, i;
>   	const __be32 *intserv;
>   	u32 thread;
> +	int start_cpu = 0;
>   
>   	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
>   	if (!intserv)
> @@ -347,10 +351,11 @@ static int dlpar_offline_cpu(struct device_node *dn)
>   	cpu_maps_update_begin();
>   	for (i = 0; i < nthreads; i++) {
>   		thread = be32_to_cpu(intserv[i]);
> -		for_each_present_cpu(cpu) {
> +		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
>   			if (get_hard_smp_processor_id(cpu) != thread)
>   				continue;
>   
> +			start_cpu = cpu + 1;
>   			if (!cpu_online(cpu))
>   				break;
>   
> @@ -374,7 +379,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
>   			cpu_maps_update_begin();
>   			break;
>   		}
> -		if (cpu == num_possible_cpus()) {
> +		if (cpu >= nr_cpu_ids) {
>   			pr_warn("Could not find cpu to offline with physical id 0x%x\n",
>   				thread);
>   		}
> @@ -393,6 +398,7 @@ static int dlpar_online_cpu(struct device_node *dn)
>   	int len, nthreads, i;
>   	const __be32 *intserv;
>   	u32 thread;
> +	int start_cpu = 0;
>   
>   	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
>   	if (!intserv)
> @@ -403,10 +409,11 @@ static int dlpar_online_cpu(struct device_node *dn)
>   	cpu_maps_update_begin();
>   	for (i = 0; i < nthreads; i++) {
>   		thread = be32_to_cpu(intserv[i]);
> -		for_each_present_cpu(cpu) {
> +		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
>   			if (get_hard_smp_processor_id(cpu) != thread)
>   				continue;
>   
> +			start_cpu = cpu + 1;
>   			if (!topology_is_primary_thread(cpu)) {
>   				if (cpu_smt_control != CPU_SMT_ENABLED)
>   					break;
> @@ -424,8 +431,8 @@ static int dlpar_online_cpu(struct device_node *dn)
>   
>   			break;
>   		}
> -		if (cpu == num_possible_cpus())
> -			printk(KERN_WARNING "Could not find cpu to online "
> +		if (cpu >= nr_cpu_ids)
> +			pr_warn("Could not find cpu to online "
>   			       "with physical id 0x%x\n", thread);
>   	}
>   	cpu_maps_update_done();
I have tried the above patch on a POWER8 (P8) max-config system, and no 
issues were observed during validation.


Testing was conducted in both dedicated and shared processor modes with 
the following system configurations:
Dedicated Mode:
===============
Number of cores: 100
Memory: 1000 GB
Kernel version: Latest upstream kernel (7.4.0+)

Shared Mode:
============
Entitled capacity: 50 (cores)
Virtual processors: 100 (cores)
Memory: 1000 GB
Kernel version: Latest upstream kernel (7.4.0+)

Tests Performed:
===============
- Normal boot on dedicated LPAR                - SUCCESS
- Normal boot on shared LPAR               - SUCCESS
- DLPAR core addition/removal on dedicated LPAR             - SUCCESS
- DLPAR core addition/removal on shared LPAR               - SUCCESS
- SMT online/offline operations                - SUCCESS
- Core online/offline operations               - SUCCESS
- Verification of lscpu and dmesg outputs                - SUCCESS
- Boot with maxcpus=N                - SUCCESS
- CPU online/offline operations after boot with maxcpus=N   - SUCCESS
- DLPAR core addition/removal after boot with maxcpus=N     - SUCCESS


Test Results:
============
All the above tests were completed successfully in both dedicated and 
shared processor modes. No issues or regressions were observed during 
validation


Regards,
Samir

