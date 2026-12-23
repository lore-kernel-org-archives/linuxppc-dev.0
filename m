Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FFA606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 07:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nXSMB/LR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvNp73GqYz2xM9;
	Wed, 23 Dec 2026 18:26:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798010767;
	cv=none; b=lZbxSjjliMdcyf+HC+DSLotT9YSayfjkv+xHa1j5Cf6Y2rWRpl5VeastutNHqk2jdcTJugqhF5ugMfLhy1VmpgOD5oLeroutMlSRx27dUxqt3BCl8Bjd8qAFwORkt1WM1RaytqcdOzrujTDBsVV62vdSHBncfwlNGUSFGWgkm3kmQFHUH/zc/CAvxZMnied1BUi/dEvupdzYfSk3VSEugYO/sZbZVtu69yyhQIjDeVRQwX0VF3dkk2oYqhk/mJ8TprlxUZkMp+R4nCz7dLWg93RsFcizZzAUJasBQJq8mZTK+HNXElwoiyZle+W1gAO0A3ixKD870tz0j7R/xsEAgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798010767; c=relaxed/relaxed;
	bh=THUHZ3Ad0o4z06QS+0FAiCqH9q6ksD+FCZ0zpuSx4ss=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=dw27VRoEsDP1b8rFgWlUY4TEwQI21XUj5dd4yYOcezNbFNH2izeY7fC/U9uzhYfxtBovcFRcDUTj6MCBFAXLacKNJnJ6HlK1Ncb1E/NXbZdVtYyvbwY+3hqexVMpu2KTsqeQRrP0VIB5iyxySRJtUUOAC2loDKGiA29LnxmXVBHKobXrRXXxFpTTyICKr/1kjOQRbrFEVGZi/jvGtJJDeowUHzYyrZkTiRB8BExDevmE0PtHW6lbulTkpLqVYfYt2YNYnGe/VeC2JbfznUVdJi8qny4UsGpMOLhMYmli87Bh6PvEsIQr4RCYl7Sy/XoivPkyr8/gHy7MLeUshkluGQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nXSMB/LR; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nXSMB/LR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvNp61BZGz2xKv
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 18:26:05 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41IQF2511577;
	Wed, 23 Dec 2026 07:25:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=THUHZ3
	Ad0o4z06QS+0FAiCqH9q6ksD+FCZ0zpuSx4ss=; b=nXSMB/LRq+pvnFwa4EQNsD
	7CSyYItl/Bkmh80ygzvCv9APNjIlYLoHxvfAqV9OfAFuHa9Bsp+b0ydCz+MBd9sx
	poiWAQGpvneGi/muCMDDSqJtIpdzW1UVxvLfDgoyZcDn9C+AbSHFxRWDw7Snu3sY
	Y9V6EhB4pdF5TVHKKLtsd3ViNert7frO6eppMzRRDAZpGq34nxVAwHQgBYLJTxUu
	hrIaa5TPHmdhR92r4/yKNBJzrV5UJ4rTqay4U5WXmZP8FntxvcGQcN+LySBP6AU0
	JxloYsynzjuG0gV+DHRwB2ixs8u2x9nS9u5Xi6vjlOPKpyNOmG91ccy4MuMud7Fg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5992e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 07:25:41 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44Lfv3258214;
	Wed, 23 Dec 2026 07:25:41 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19k06h-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 07:25:40 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN7Pasq40567112
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 07:25:36 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8154A20043;
	Wed, 23 Dec 2026 07:25:36 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3C2CA20040;
	Wed, 23 Dec 2026 07:25:21 +0000 (GMT)
Received: from [9.124.210.231] (unknown [9.124.210.231])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 07:25:20 +0000 (GMT)
Message-ID: <ec4fe72a-b4b9-40af-91d2-f730d19c539a@linux.ibm.com>
Date: Wed, 23 Dec 2026 12:55:20 +0530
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
Subject: Re: [PATCH v4 5/9] cacheinfo: Add firmware topology replacement
 helpers
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org
Cc: christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, srikar@linux.ibm.com,
        tim.c.chen@linux.intel.com, yu.c.chen@intel.com, ritesh.list@gmail.com,
        jhladky@redhat.com, blum@kernel.org, mattst88@gmail.com,
        venkat88@linux.ibm.com, samir@linux.ibm.com
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <20261214104354.200832-6-sshegde@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261214104354.200832-6-sshegde@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX7k9uydRrUXRK
 SOlE1vc53Du3EdXMRyy58d6YjbquWgE+/bHDL2mRTsA/ucSDYeIhMAWdLQRvGfLL7HgZhVxT11s
 m1B5MQtupOme8m3TLmIZdQZORCI0JoE=
X-Proofpoint-GUID: l0GNAMAouSGBehyTszFr-EOPpZct6Ot2
X-Proofpoint-ORIG-GUID: rndMdsfT8lfJ609ySsL-28p_8cbvXbbr
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2b7776 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=gDC_5k1qQXfl9PWfP8wA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXwXRbsBCvFW8a
 Ciw8a2+FT8H0O42WfJ4hGiiBe80PdDjazUwx16pctkK6TSRWBhjR8v3BTArz5iR9cMhyJemDr2e
 9bmuC2syzhcldRbVsN5sHHr/8RK+sj6bh42kGIEOc52zaVmP28ewxKoxV/irt9IXH+rFpTyQQRz
 LODlFEY/iAZwJJxM1AWkLEw5rC82RNgyQGgEnOCbfdM2uoEGVu+Sk1xNl5oooFeG8Gxm9Pzo7NC
 EBzyp8tesoNuXnzL+qADuQL4e/WJ4kLUswBOZsH7I1juvBp8ClIOPKfLurF3ujr8Q2l9YC8vtvC
 0A8OnTA2hr8IvVPLH8PYoNrN4Bl6B8FTPWC6KQsdHrbPNlrIdII+U9AEJuwC+hdKM1YIDgIhkKZ
 VvVsyX2h1TLbTalTh65aygACpwy4yHjVKlB9uWxvPhbFTOkP3Rfjr7X2TQJiCOgVpEUQZC14pb4
 ApgY73Tg4xE3bM2LPGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko Review.

> +void cacheinfo_teardown_all(void)
> +{
> +	unsigned int cpu;
> +
> +	lockdep_assert_cpus_held();
> +
> +	/*
> +	 * Remove the sysfs entries for online CPUs first.
> +	 * CPU may remain online.
> +	 */
> +	for_each_online_cpu(cpu)
> +		cacheinfo_cpu_pre_down(cpu);
> +
> +	/* Offline CPUs may retain leaves while it was online. */
> +	for_each_possible_cpu(cpu)
> +		cacheinfo_reset_cpu(cpu);
> +
> +	/* Clear all derived state after resetting all the cache info. */
> +	for_each_online_cpu(cpu)
> +		setup_pcp_cacheinfo(cpu);
> +
> +	sched_update_llc_bytes(cpu_online_mask);
> +}

Review:

Can cacheinfo_reset_cpu() cause a use-after-free when freeing ci->info_list
under the shared cpus_read_lock()?
Previously ci->info_list was only mutated in CPU hotplug callbacks under the
exclusive CPU hotplug write lock and was never freed, so readers across the
kernel dereference it under cpus_read_lock().  With cacheinfo_teardown_all()
requiring only cpus_read_lock(), it can race with cpuset scheduler domain
rebuilds while CPUs remain online:
CPU0                              CPU1
cacheinfo_teardown_all()          rebuild_sched_domains()
   /* holds cpus_read_lock() */      cpus_read_lock()
                                     ... -> alloc_sd_llc()
                                       get_effective_llc_bytes()
                                         ci = get_cpu_cacheinfo_llc(cpu)
   cacheinfo_reset_cpu(cpu)
     ci->num_leaves = 0
     kfree(ci->info_list)
                                         cpumask_weight(&ci->shared_cpu_map)
                                           <-- use-after-free
In last_level_cache_is_valid(), re-reading cache_leaves(cpu) after it is
zeroed can also underflow cache_leaves(cpu) - 1 to UINT_MAX and index out of
bounds.
Note also that the commit message states all info_list accessors run in
hotplug routines except sched_ext, which is not the case:
rebuild_sched_domains() and readers such as fs/resctrl access ci->info_list
outside hotplug under cpus_read_lock().  Destructive info_list reclamation
needs exclusive synchronization or RCU-protected freeing paired with
synchronized readers.


Response:

Yes, it is potential UAF.

Currently, the destructive cacheinfo helpers are used only by PowerPC
LPM, so the race requires LPM and a concurrent scheduler domain rebuild
to overlap. While the window is narrow, the race is valid.

Addressing this requires refactoring into cacheinfo_cpu_pre_down_common
wrapper apis not do llc and pcp update and hold the sched_domains_mutex_lock
across and do the updates once after that. But that is a major refactoring.

I would prefer to investigate it separately after the conversion,
depending on the use cases, rather than expand this series further.


Also, there were ofdt concerns around. But those usecases are also very rare
since PowerVM DLPAR does not use ofdt method anymore. I am deferring that too.

