Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78F9606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KoJsf+L0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm0YV4XXmz2y2f;
	Fri, 11 Dec 2026 17:49:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796971774;
	cv=none; b=LOMMS0O4+NODOLUm5KUVP+QbAvcMqnE4acN2SyIC42czttliOBPEKv2uctJ/11izukcVespOjtDSEc5sTOAo4eNiLWjGtEGUjv219w9y2HBnigiDdYXqNLgU2BU+GFbD0tohDE1Ppo2YBdykx7nLpDiOXiog4aS7Hs1jym1dMjBTBk00eehDjGPezeZIKmpWpXyzRRcltJWHUCkNbG+2Xqbprmp8mVqRpzXYxVyz9TalgY1G9mZPCk7NtxtS3+WCNuS8CZ3/m0r+njf5RpGuo4pCsFcYLQqAyId+eJ9DZyf9Kpx+9UoLPW2Zy+K71GXpmw84Xe5WZnTdBYw1H5hXfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796971774; c=relaxed/relaxed;
	bh=IRfa0urld/enTZE+Etqh5g5b0d32XG5M+kMVaNGozOQ=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=jNeIqZvCHAPWjiA3NzSm6GXwYj0A3CFKziuFZC1TdLqwQPizJcU0SLDw8n0UENkfx+GBlFzN7tge6XI7F5FxPB3G4MftV5b+1Qc3JXsZ1XUqoWCQnc1SCnTIZRBqcAUC+Zdu/6rx34Rt3cSBcVKtmfehTk0Yn/Uybv2Hba9c1jYDIEPiOD5RpEXTfL2oj/diK3tmVFoCGuGD1Ty2MVIWy726SfGX+HNY6j04cnc7uTQD+0x4b3CiamC+omXB0vjN69kKTFmQao3ClesKmQ3JpyPpTS0lhiwR+Cm9kErm8vTmwFiYP1yljxxY8NTDMXM83pp1ulWxZALhbSB0m20ipQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KoJsf+L0; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KoJsf+L0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm0YT4zv8z2xfX
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:49:32 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB508NT440593;
	Fri, 11 Dec 2026 06:49:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=IRfa0u
	rld/enTZE+Etqh5g5b0d32XG5M+kMVaNGozOQ=; b=KoJsf+L0NLe/20e0PY4t1c
	Tqf2WoPh6pC5rc2/17RgrjesNQnyefANUf4Hm8oR3CUGFClSVdnErQ5UAy4mokIL
	1rWP8BQ/wW50tcYD8xN6JSRjnyS2utZqlJeHKwLxh5lHV1gvfnedthfpdrIW5XQM
	qBepCTyfS0oFewwJYNwyq8u2cvm1+wtjpVQdnlr2HXxlwwOEOCslnfMrY7QLX84y
	uPGMHKGVyCJamBA2DdS8emZdrX+NMPR5EsUmHKSNpmaZdPmo4kY2QzaUaUB2/3Jt
	Dvkv03HdaBVuOZolxgSCcBDj5PhcYZ7WbJa5jYS9i+dCwWoe98Akn2gXq9UPexuw
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4dt79-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 06:49:06 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB54D1k023115;
	Fri, 11 Dec 2026 06:49:05 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jfwhebnqx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 06:49:05 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BB6n1d839780662
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 06:49:02 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D8D942004B;
	Fri, 11 Dec 2026 06:49:01 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5153620040;
	Fri, 11 Dec 2026 06:48:55 +0000 (GMT)
Received: from [9.39.29.254] (unknown [9.39.29.254])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 06:48:55 +0000 (GMT)
Message-ID: <af36ee7d-c079-42db-827f-ac21f5188a4e@linux.ibm.com>
Date: Fri, 11 Dec 2026 12:18:54 +0530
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
Subject: Re: [PATCH v3 0/6] cacheinfo, powerpc, sched: Move powerpc to generic
 cacheinfo
To: blum@kernel.org, mattst88@gmail.com
Cc: christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, srikar@linux.ibm.com,
        tim.c.chen@linux.intel.com, yu.c.chen@intel.com, ritesh.list@gmail.com,
        maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org,
        Haren Myneni <haren@linux.ibm.com>
References: <20261209141544.388107-1-sshegde@linux.ibm.com>
From: Shrikanth Hegde <sshegde@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20261209141544.388107-1-sshegde@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX7ft2U7j6MBvs
 lWUnvAlyWHH+7bcxjvsNPYxj1068j85A5k4aYk47B2tNl+OKcM/63PZCQYpDitMWuioxSrdo6Zu
 QaFP/uu5Vhte2RK+bcn0lN5nuyBoWeWlUnUBGWKtRfDmIgWpmavpFvk8tgXKJMlnHxZQ4Ys/m90
 PD0zilY3I6qdghc/GYwxLytC7H1p2jk0ONFu0wu10sPJqRGuQ7v80zW0ltF2fqUndvAHVmwvccM
 EOHSLx0eLQSKfFcyVMRhZVLO2F2KDRkJlnFIR3JQIgnBknGUZV8cLbNPKZXC+MwOXmpZiO5gnXh
 2XvIOfHnzL/lG1/2QEl6Gubi6OfCHu0heQaF+8fo8niDGoecCY2xQtW0DI7dar38oVNGeh3+/BC
 JgcFHtRqq/xjK0wKZL/7ot+qVCKw4lLpYN03at8oOQKsMzaJJ5QK8i3vFcMuOrk2YaCsKC7aKGG
 QJ8BKozJK2Ng03pkt9A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX5P+lnd7yhcCL
 +9h3LzSxvpq8+MFLi2n+KXsXNFD7cYd6uP1bsnRH0hOBsL5k4u8nycJm8M+4jeN7hySwtCzm3TL
 sle5FC+ub05RrVLzySlWjJ2vl8HT/NI=
X-Proofpoint-GUID: yWsA_EricwF6WZ2n1MBWpYs9pzh2jxz0
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1b9ce3 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=KviIwKix2jSTcQRzjlUA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: OZBHRLJ2zInsr6f5Li0MvFV0J3Eb0rBM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110025
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thorsten, Matt,

Sashiko says it could break powermac if it has Split L2/L3 caches.
i.e it may not even boot.

Generic cacheinfo handles only split L1 caches so far. Review is quite
confident of it. But i want to make a change only if there is real world
platform being actively used
(not just a legacy one residing in arch/powerpc/boot/dts)

Let me know if it works or break for the systems you have.

compare the /sys/devices/system/cpu/cpu<N>/cache contents
if it boots to check. the script in v2 essentially does the same.
But it could trigger fails on powernv due to additional files with 0
content being present.

Fix is likely below if you run into boot failure:
---

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index cbeb4805ef19..f650d6afdb67 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -325,6 +325,7 @@ static int cache_setup_of_node(unsigned int cpu)
  {
         struct cacheinfo *this_leaf;
         unsigned int index = 0;
+       unsigned int level = 1;
  
         struct device_node *np __free(device_node) = of_cpu_device_node_get(cpu);
         if (!np) {
@@ -338,11 +339,12 @@ static int cache_setup_of_node(unsigned int cpu)
  
         while (index < cache_leaves(cpu)) {
                 this_leaf = per_cpu_cacheinfo_idx(cpu, index);
-               if (this_leaf->level != 1) {
+               if (this_leaf->level != level) {
                         struct device_node *prev __free(device_node) = np;
                         np = of_find_next_cache_node(np);
                         if (!np)
                                 break;
+                       level = this_leaf->level;
                 }
                 cache_of_set_props(this_leaf, np, cpu);
                 this_leaf->fw_token = np;



On 12/9/26 7:45 PM, Shrikanth Hegde wrote:
> Please refer to v2's cover letter for all the details on context,
> why it is necessary for llc_override to work, extention to generic
> cacheinfo, cacheinfo leaves destroy/create necessary due to LPM/DLPAR,
> scripts used to validate and test scenarios covered.
> 
> drivers/base/* maintainers, Sudeep,
> can the changes to drivers/base/cacheinfo.c go via powerpc tree? or
> should I split it up? (which may be confusing without
> context)
> 
> Thomas, Peter,
> A new entry CPUHP_AP_POWERPC_OF_NODE_ONLINE is added to hotplug state to
> setup the of_node referrence at the correct place. i.e part PATCH 4.
> It is for powerpc only. can it go via powerpc tree?
> 
> Peter, Ingo,
> There is removal of powerpc comment in sched/topology.c.
> i.e PATCH 6. Can that change go via powerpc tree? or should I send it
> out later separately?
> 
> v2->v3:
> - Don't take the write lock across device tree update since it
>    can run potentially for a long time.
> - Also use cache-size for calculating unified leaves (sashiko)
> - stale dev->of_node for CPU never onlined and potentially DLPAR
>    removed/added with different FW node.
>    Check and update the of_node referrence on before online (sashiko)
> - Use of_cpu_device_node_get instead of of_get_cpu_node since the
>    new hotplug state always sets it before cache_info hotplug handler.
> 
Please don't strain in reviewing this v3 series, i will send out v4 with the
below change. Mainly around DLPAR stale offline node referrence and simplified
locking in LPM code.

Sashiko has pointed out few edge cases due to complicated locking introduced
in post_mobility_fixup. Some are real, while some are very hypothetical since
DLPAR has moved on from using ofdt for any operations.

But i went through if we really need that complicated sync stuff. All I wanted was to
stop any concurrent readers from accessing cache leave's info_list. write_lock
would prevent any existing readers so went with that. But upon inspecting all the current
callsites, i see almost all of them are called during hotplug which is serialized already
under lock. i.e it cannot be called when that read lock is held.

Only sched_ext is accessing it without that context and maybe a issue. But i think it
should instead use llc_mask which is correct one to do. I will send a patch for it soon.
Without that, just using read_lock is enough to cover all cases.


All the api which could end up accessing info_list.
===================================================
Users of per_cpu_cacheinfo which access info_list.
1. per_cpu_cacheinfo_idx
	i. last_level_cache_is_valid
		a. last_level_cache_is_shared - called in arch_topology.c - not on powerpc.
		b. cpu_coregroup_mask - 	called in arch_topology.c - not on powerpc.
		c. get_cpu_cacheinfo_llc - 	scheduler path in CPUHP_AP_BASE_CACHEINFO_ONLINE state.
		d. detect_cache_attributes - 	called via CPUHP_AP_BASE_CACHEINFO_ONLINE.
		e. cpu_map_shared_cache - 	called via CPUHP_AP_BASE_CACHEINFO_ONLINE.
		f. update_per_cpu_data_slice_size - called via CPUHP_AP_BASE_CACHEINFO_ONLINE.

	ii. get_cpu_cacheinfo_llc - 		scheduler path in CPUHP_AP_BASE_CACHEINFO_ONLINE state.

	iii. last_level_cache_is_shared - 	called in arch_topology.c - not on powerpc.

	iv. cache_shared_cpu_map_setup - 	called via CPUHP_AP_BASE_CACHEINFO_ONLINE

	v. cache_shared_cpu_map_remove - 	via free_cache_attributes through CPUHP_AP_BASE_CACHEINFO_ONLINE.

	vi. cache_add_dev - 			via cacheinfo_cpu_online i.e CPUHP_AP_BASE_CACHEINFO_ONLINE.

	vii. cpu_map_shared_cache - 		called via CPUHP_AP_BASE_CACHEINFO_ONLINE.

	viii. update_per_cpu_data_slice_size_cpu - via update_per_cpu_data_slice_size - via CPUHP_AP_BASE_CACHEINFO_ONLINE.

2. allocate_cache_info  - 	called via detect_cache_attributes - called via CPUHP_AP_BASE_CACHEINFO_ONLINE.

3. init_level_allocate_ci - 	called via detect_cache_attributes - called via CPUHP_AP_BASE_CACHEINFO_ONLINE.

4. cpu_cache_sysfs_init - 	cache_add_dev - via cacheinfo_cpu_online i.e CPUHP_AP_BASE_CACHEINFO_ONLINE.


Users of get_cpu_cacheinfo_level
1. get_cpu_cacheinfo_id - called mostly in non-powerpc code drivers/resctrl/mpam_resctrl.c, drivers/edac/intel-bff.c, arch/x86/kernel/cpu/resctrl/core.c
2. update_rmid_limits - called in non-powerpc drivers/resctrl/mpam_resctrl.c - Not powerpc
3. rdtgroup_mondata_show in fs/resctrl/ctrlmondata.c -  Not powerpc
4. pseudo_lock_region_init in fs/resctrl/pseudo_lock.c. - Not powerpc
5. rdtgroup_cbm_to_size in fs/resctrl/rdtgroup.c - Not powerpc

Users of get_cpu_cacheinfo
1. fetch_cache_info - called in arch_topology.c - not on powerpc.
2. hybrid_has_l3 - drivers/cpufreq/intel_pstate.c
3. cpu_llc_mask - scx_cid_init - scx_enable - I doubt any sane user will enable sched_ext during LPM.
4. zone_pcp_update_cacheinfo - but doesn't access info_list.
5. other callers are in arch/x86/kernel/cpu/cacheinfo.c, drivers/acpi/pptt.c


