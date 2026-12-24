Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E47B606A686
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 11:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ml1ShVem
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jw5wS5tRZz30DH;
	Thu, 24 Dec 2026 22:19:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798111144;
	cv=none; b=XrzNmbGHx75X0dj7XFcVw+cIybsN4c/YAEKful2g5LF95Q1aO2CFAu1D8rH0tipVXLoTAwI9PL/DJlt10f5pIjEuatgMUoGQz3M5HGmWk7OwbKzoXu8VVyj7pfWVdbNtfuSGFwcBU46aZqOyOd7DTxlEQNsS6Pany491kFKJ3YdTquqOcSSSpxNiYmgg29K4bEmiJYoYx9jD+/umWC0ey94DMeSj8NgMVe2uOvj7GpIZN+2VrGjdhwqKdKCh2owTbMBFQykFp0NKrKyf3tt23Wkwd6iWnQYZjIlj67DUsREW9IFjGSBQzw28InxoxGyq9x4ZlzKrB67stt7LVHB7WA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798111144; c=relaxed/relaxed;
	bh=HmoRZhqKPWQoYcre7pB5+lL+CiupViq9+JYck5WrKto=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=bOwLtlx8c3ZJ7ErE3H47N3I9zK0kKfPx/4TMxGxprh3bE/3z3UkBvDp/4EjJyQ+JJkQ6zy2uA+KDiV238qN5Qfa5MhrJQBBuJJ9jRVlG4F1oNp6lbceFbEZ6P3+Jek1QfDFGrPuSGMnaEklKK2bw38y8GXNvvDIegXCLW0j+x9NjbcMZ449HDT25syGvDDUS17/4ErhzW32+8sq0RwyAzrm1aP7AxVnffc1KFeyYexrSz4oYEv0yzeLqsCTkLvVUPoAmuCOP+32MP732gFWUmm5FXj2g1wj7pRc/1M4dhK8SvU46I/I5ivU2f31z/eGXhJ6JQK4glthYEVNjVT2DGw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ml1ShVem; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=samir@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ml1ShVem;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=samir@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw5wQ1dpJz2ybK
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 22:19:01 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO9UID32059118;
	Thu, 24 Dec 2026 11:18:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=HmoRZh
	qKPWQoYcre7pB5+lL+CiupViq9+JYck5WrKto=; b=Ml1ShVemzA0DGedn5fDiNx
	gxf/b/rTvT6V/J/17acg1SrJlaUtjPtJlYdzrR9GqGVj2PB0z5og/GbhRkqkQGNc
	94QzOoRefNRp8fbIffULbA2dVyD94QHNGzrDeRMGLffBZSyvt5td0FK2WC7ULbM7
	7TLJ4sv/24mZ4PIl+JVErIy8Y3YfC0REq0LNPnaw1LTSOR7Q+h18XlPlF8zCoub6
	5hUrzoVL6OY4XlKcBScjwv+l6Y8KA8iXvmBULY+4NCUXnN4GxSk2WmSQ5Z84JYZy
	FKGUt0oRRF0XiCs5Kr/uIzU21ZOuBIYFZXrZ1G0VRCSZZ/44RiuQcrs9C5i2MBxQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uf32xb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 11:18:47 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO94JKY3486533;
	Thu, 24 Dec 2026 11:18:46 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtq2ws-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 11:18:46 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BOBHnsJ14221968
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 11:17:50 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9D0465805E;
	Thu, 24 Dec 2026 11:18:44 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9C8BD5805A;
	Thu, 24 Dec 2026 11:18:40 +0000 (GMT)
Received: from [9.43.125.75] (unknown [9.43.125.75])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 11:18:40 +0000 (GMT)
Message-ID: <fc7672c6-ceb2-4f42-8536-3a65b13d85a9@linux.ibm.com>
Date: Thu, 24 Dec 2026 16:48:39 +0530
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
To: Srikar Dronamraju <srikar@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Nysal Jan <nysal@linux.ibm.com>, linux-kernel@vger.kernel.org
References: <20261219023909.859278-2-srikar@linux.ibm.com>
Content-Language: en-US
From: samir <samir@linux.ibm.com>
In-Reply-To: <20261219023909.859278-2-srikar@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfX9AwkQdjL+67S
 vV7pnGu613pskN0Ha37SgwH8c1JyMQjIi0BQLKnvpbEzAl8C60VlqPdQmAkaK8QL+o5i4jlUsCP
 adR1KaV9zftyFlN8lbBGc1cxbFdj4VPjfMk2NWKr15ML4ISgZicj6BihQcO/vktzCBTdOlrlCHV
 tp6O0B8CBu1JYl5PpS8gLpkIRld35od54bqcoWOewnM3hSd2ZzSsJ0laL/tPf+P3lTs+mKnXoWS
 s0NwA0DqdHHUu/vUZReQ2qqYYXDszxw6cSPGDMh0e0kb5AqERTMqCW6LBKR5xPg/rQ1Zb8jeJhl
 qWvl2LMJ3i1CZh+6qMgDFzIxEkX1IYBYS/Kgo/dKPmcyF1IT1J6ORoNFq904COq74Kir0xr5w0q
 P5paDR9sH4wgHyNksDpnP6OTvMh6rUJGD/ad3cTF1f5jBOtrPuoFTm2fiKc+qOcI5ddKXnjuIs7
 lk/uoBhwNyzL+zcOkhA==
X-Proofpoint-ORIG-GUID: 9kJzLBm3qvR-43ID0qXpyNUS2pTW5YXR
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2cff97 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=ytvYgXzC3OUGd_3Ey1AA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfXyIi0nc+u+HmY
 p9Grf/Cq9DnzbkvhvIOjCPqdyVkbeD93dZskjN//riFVSxLCCNOKINfb/NzxDv4/8H/XcB/wTWx
 KIT8DzSHRWhGKqzepAPgUfzXxUNz7yk=
X-Proofpoint-GUID: yARFaN02toyiPm3wpLFy9LvxkojZocXs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240043
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Srikar,

On 19/12/26 8:09 am, Srikar Dronamraju wrote:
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
> printk, check for nr_cpu_ids instead of num_possible_cpus(), return
> -EINVAL, if property not available.
>
> Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
> ---
> Changes since v1:
> v1: http://lore.kernel.org/all/20261218054322.698886-2-srikar@linux.ibm.com
> - pseries_add_processor() now returns -EINVAL if property is not
>    available or or not enough length. (Shrikanth)
> - Use pr_warn instead of printk for consistency (Shrikanth)
> - Checks with nr_cpu_ids instead of num_possible_cpus() (Shrikanth)
>
>   arch/powerpc/platforms/pseries/hotplug-cpu.c | 25 +++++++++++++-------
>   1 file changed, 17 insertions(+), 8 deletions(-)
>
> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> index 640f52b799ab..7dd44acf9a26 100644
> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> @@ -220,9 +220,11 @@ static int pseries_add_processor(struct device_node *np)
>   
>   	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
>   	if (!intserv)
> -		return 0;
> +		return -EINVAL;
>   
>   	nthreads = len / sizeof(u32);
> +	if (!nthreads)
> +		return -EINVAL;
>   
>   	if (!alloc_cpumask_var(&cpu_mask, GFP_KERNEL))
>   		return -ENOMEM;
> @@ -300,6 +302,7 @@ static void pseries_remove_processor(struct device_node *np)
>   	int len, nthreads, i;
>   	const __be32 *intserv;
>   	u32 thread;
> +	int start_cpu = 0;
>   
>   	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
>   	if (!intserv)
> @@ -310,9 +313,11 @@ static void pseries_remove_processor(struct device_node *np)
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
> @@ -321,7 +326,7 @@ static void pseries_remove_processor(struct device_node *np)
>   			break;
>   		}
>   		if (cpu >= nr_cpu_ids)
> -			printk(KERN_WARNING "Could not find cpu to remove "
> +			pr_warn("Could not find cpu to remove "
>   			       "with physical id 0x%x\n", thread);
>   	}
>   	cpu_maps_update_done();
> @@ -334,6 +339,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
>   	int len, nthreads, i;
>   	const __be32 *intserv;
>   	u32 thread;
> +	int start_cpu = 0;
>   
>   	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
>   	if (!intserv)
> @@ -344,10 +350,11 @@ static int dlpar_offline_cpu(struct device_node *dn)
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
> @@ -371,7 +378,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
>   			cpu_maps_update_begin();
>   			break;
>   		}
> -		if (cpu == num_possible_cpus()) {
> +		if (cpu >= nr_cpu_ids) {
>   			pr_warn("Could not find cpu to offline with physical id 0x%x\n",
>   				thread);
>   		}
> @@ -390,6 +397,7 @@ static int dlpar_online_cpu(struct device_node *dn)
>   	int len, nthreads, i;
>   	const __be32 *intserv;
>   	u32 thread;
> +	int start_cpu = 0;
>   
>   	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
>   	if (!intserv)
> @@ -400,10 +408,11 @@ static int dlpar_online_cpu(struct device_node *dn)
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
> @@ -421,8 +430,8 @@ static int dlpar_online_cpu(struct device_node *dn)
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
>
> base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17

I tried this patch on the latest upstream kernel and performed basic 
DLPAR CPU add/remove operations. While testing DLPAR core add 
operations, I encountered a kernel panic (“corrupted stack end detected 
inside scheduler”).

System Configuration:
#####################

Hardware: IBM, POWER8 (architected) pSeries.
Processor mode: Dedicated mode
Number of cores: 100
Memory: 1000 GB
Kernel: Latest upstream kernel

I tested the patch using three different methods to confirm 
reproducibility. In all three cases, a kernel panic occurred during the 
DLPAR add operation, though the call traces varied slightly:
======================================================================
Case 1: Applied using b4 apply (applied directly via mbox)
======================================================================
Applied cleanly on the latest upstream kernel. Upon booting and 
performing a DLPAR add core operation, the following kernel panic was 
observed:

[ 1119.205676][ T8207] Kernel panic - not syncing: corrupted stack end 
detected inside scheduler
[ 1119.205682][ T8207] CPU: 20 UID: 0 PID: 8207 Comm: drmgr Kdump: 
loaded Tainted: G        W   E 7.4.0-150700.51-default+ #2 PREEMPT(lazy) 
c1f0f53e08dbbfad13d66e003ebb26ddcb5a0920
[ 1119.205689][ T8207] Tainted: [W]=WARN, [E]=UNSIGNED_MODULE
[ 1119.205691][ T8207] Hardware name: IBM,9119-MHE POWER8 (architected) 
0x4d0200 0xf000004 of:IBM,FW860.A2 (SC860_236) hv:phyp pSeries
[ 1119.205694][ T8207] Call Trace:
[ 1119.205696][ T8207] [c00000008d9b13c0] [c0000000012d9320] 
dump_stack_lvl+0x84/0xc0 (unreliable)
[ 1119.205733][ T8207] [c00000008d9b13f0] [c000000000231c98] 
vpanic+0x1b4/0x480
[ 1119.205746][ T8207] [c00000008d9b1490] [c000000000231fa0] 
do_panic_on_target_cpu+0x0/0x30
[ 1119.205757][ T8207] [c00000008d9b14b0] [c00000000134b874] 
__schedule+0x1d94/0x1da0
[ 1119.205768][ T8207] [c00000008d9b15e0] [c00000000134bbd8] 
preempt_schedule+0x48/0x80
[ 1119.205778][ T8207] [c00000008d9b1610] [c000000000303f0c] 
vprintk_emit+0x1fc/0x410
[ 1119.205787][ T8207] [c00000008d9b1680] [c000000000305b10] 
vprintk+0x30/0x80
[ 1119.205796][ T8207] [c00000008d9b16a0] [c0000000003056bc] 
_printk+0x3c/0x50
[ 1119.205804][ T8207] [c00000008d9b16c0] [c000000000686734] 
__dump_page+0x124/0x310
[ 1119.205815][ T8207] [c00000008d9b18a0] [c000000000686958] 
dump_page+0x38/0xc0
[ 1119.205825][ T8207] [c00000008d9b1910] [c0000000006f88f4] 
free_large_kmalloc+0x104/0x140
[ 1119.205836][ T8207] [c00000008d9b1980] [c0000000001c82c0] 
dlpar_free_cc_nodes+0x60/0xc0
[ 1119.205848][ T8207] [c00000008d9b19b0] [c0000000001c82a4] 
dlpar_free_cc_nodes+0x44/0xc0

======================================================================
Case 2: Applied using b4 apply (fresh branch / v4 tag)
======================================================================
Created a fresh branch using b4 apply <msgid> and built/booted the 
kernel. When triggering the DLPAR add core operation, the following 
changeset notifier errors and panic were observed:

OF: changeset notifier error @/cpus/l2-cache@2041
[  109.241932][T10179] OF: changeset notifier error @/cpus/l3-cache@3141
[  109.892022][T10179] dlpar: Could not handle DLPAR request “cpu add 
index 0x10000460"
[  109.928801][T10179] Kernel panic - not syncing: corrupted stack end 
detected inside scheduler
[  109.928818][T10179] CPU: 5 UID: 0 PID: 10179 Comm: drmgr Kdump: 
loaded Tainted: G        W   E 7.4.0-rc4-150700.51-default+ #1 
PREEMPT(lazy) b91b03a03174e06fb1bc7fd74defb56710f33de8
[  109.928831][T10179] Tainted: [W]=WARN, [E]=UNSIGNED_MODULE
[  109.928835][T10179] Hardware name: IBM,9119-MHE POWER8 (architected) 
0x4d0200 0xf000004 of:IBM,FW860.A2 (SC860_236) hv:phyp pSeries
[  109.928842][T10179] Call Trace:
[  109.928846][T10179] [c0000000ef5e7270] [c0000000012c6a20] 
dump_stack_lvl+0x84/0xc0 (unreliable)
[  109.928858][T10179] [c0000000ef5e72a0] [c0000000002321e8] 
vpanic+0x1b4/0x480
[  109.928868][T10179] [c0000000ef5e7340] [c0000000002324f0] 
do_panic_on_target_cpu+0x0/0x30
[  109.928876][T10179] [c0000000ef5e7360] [c00000000133849c] 
__schedule+0x1d6c/0x1d70
[  109.928884][T10179] [c0000000ef5e74a0] [c0000000013387f8] 
preempt_schedule+0x48/0x80
[  109.928892][T10179] [c0000000ef5e74d0] [c000000001346958] 
_raw_spin_unlock_irqrestore+0x78/0xa0
[  109.928901][T10179] [c0000000ef5e74f0] [c000000000044be4] 
rtas_call+0x454/0x4c0
[  109.928910][T10179] [c0000000ef5e7550] [c0000000001c8af0] 
dlpar_configure_connector+0xb0/0x340
[  109.928918][T10179] [c0000000ef5e75f0] [c0000000001d1c30] 
dlpar_cpu_add+0x160/0x610
[  109.928927][T10179] [c0000000ef5e76d0] [c0000000001d3510] 
dlpar_cpu+0x60/0x1e0
[  109.928935][T10179] [c0000000ef5e7760] [c0000000001c9324] 
handle_dlpar_errorlog+0x1e4/0x740
[  109.928943][T10179] [c0000000ef5e7850] [c0000000001c9a5c] 
dlpar_store+0x17c/0x430
[  109.928951][T10179] [c0000000ef5e7910] [c0000000012cf23c] 
kobj_attr_store+0x2c/0x50
[  109.928959][T10179] [c0000000ef5e7930] [c0000000008d5c30] 
sysfs_kf_write+0xb0/0xe0
[  109.928967][T10179] [c0000000ef5e7980] [c0000000008d29e8] 
kernfs_fop_write_iter+0x1a8/0x2d0
[  109.928974][T10179] [c0000000ef5e79d0] [c0000000007ad454] 
vfs_write+0x3a4/0x5e0
[  109.928982][T10179] [c0000000ef5e7a80] [c0000000007ad880] 
ksys_write+0x80/0x150
[  109.928989][T10179] [c0000000ef5e7ae0] [c0000000000333cc] 
system_call_exception+0x1fc/0x420
[  109.928997][T10179] [c0000000ef5e7e50] [c00000000000d6a0] 
system_call_common+0x160/0x2c4

======================================================================
Case 3: Applied manually on latest upstream kernel
======================================================================
Manually applied the patch directly on the latest upstream kernel tree 
and reproduced the panic:

[  147.139719] flags: 
0xf3ffffe00002000(reserved|node=15|zone=0|lastcpupid=0x1fffff)
[  147.139724] raw: 0f3ffffe00002000 c00c00003e7ffe08 c00c00003e7ffe08 
0000000000000000
[  147.139729] raw: 0000000000000000 0000000000000000 00000001ffffffff 
0000000000000000
[  147.139734] Kernel panic - not syncing: corrupted stack end detected 
inside scheduler
[  147.139740] CPU: 46 UID: 0 PID: 10295 Comm: drmgr Kdump: loaded 
Tainted: G        W   E 7.4.0with_latest-upstream-150700.51-default+ #1 
PREEMPT(lazy) fc6c3f48e1aa9f0c1418266bb3eb779ecf098473
[  147.139751] Tainted: [W]=WARN, [E]=UNSIGNED_MODULE
[  147.139754] Hardware name: IBM,9119-MHE POWER8 (architected) 0x4d0200 
0xf000004 of:IBM,FW860.A2 (SC860_236) hv:phyp pSeries
[  147.139759] Call Trace:
[  147.139767] Sending IPI to other CPUs

======================================================================
Additional Note:
======================================================================
I also tested the v1 version of this patch series in the same 
environment, and DLPAR add/remove core operations worked without 
encountering any kernel panic or errors.

Please let me know if you need any additional logs or test details to 
help debug this issue.


Thanks,
Samir

