Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D19606A32E
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mJI3ZezV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnxdF4wfNz2xqt;
	Mon, 14 Dec 2026 21:44:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797245073;
	cv=none; b=QrSxm6EXQyTGzjNYAdrprbNv3SDtu1G13YflrkTiHZ0fHvPmrtT4RrolYcc+DU8YmJLWif6+LlUIiS404EqAwKOEqAotmKNlP9lRQjtCIH3xHWnQSc5C7RnX6Q8YCCpkQjZwbNno/EzvsPj7qtIOp+S0AVghxLEx5XfLju8fh3fhVeyZrdTyt91sCRREe3k2/oJSenktZ/urzlKJrCrEBz6ocHrTHJUOXMUs/2lLhpkg9GBi2fqnGVK/O7a+z0bLbgJ61zyH4EDo3W1ywwxf9oQUIHOMGYRs3UMfK9NiXtlIOTHGb+0Vf9j6kU7bEji3jMSiuPzHpE8SUTwdrv/dnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797245073; c=relaxed/relaxed;
	bh=VkCNOBKwtncXfatsnUQ1b9kgR7ixISj8Llhr0/pACEs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=hRhE+w4uBjgsUgh3vF1vXy8nMIXPPnHH0yk8nxIumbrlPVAo+CcB4DfKiAFgYxJLwlMiPJjDjOZc/yABCXsD6EK+6MWH9E+6OxAD3Abtpr7dLjFYMf+m/JTf6V8OaGOGL5rfW/227ZNixQr7b/WFfdSN47cOwiuPc4XbTKQpVBHf9KkMK5sMOPWQDRBMRapZcrF04eftw03JoFBGJJpUrBk0a+Z17OUUb+17afr/Wz2VFr9m6iTs8xvV5q3BmmqPxEE6RqgWKf+/KT5EeKXE+BNUAn5xqojRjtX/2kJe3vN24a9H+oUPDDYCw/aQLfwb5fz+ZwPMkHQmhXPDx5wolA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mJI3ZezV; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mJI3ZezV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnxdD2N42z2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 21:44:31 +1100 (AEDT)
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7URJf900897;
	Mon, 14 Dec 2026 10:44:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=VkCNOBKwtncXfatsnUQ1b9kgR7ixISj8Llhr0/pAC
	Es=; b=mJI3ZezVYVUQWXP8QnrahL9t35eg9qoe/j3jfkPm5ep6UcjOeQKgoH5Uy
	nm/2KIHbyIaRH4QkMsfVACQoLyG9irZHWXf+bHQGEiQ60GhCH4geXl5+wDRAlSiu
	ITeCxTzn6/t9zfdxGNVPtIEF8Tnm2tUwbFf0sdeHYfE4EHp1hEwVW0yPLedC3rwU
	5+Sh+SxbD+XdA2RLYSRipxOYrHU0JjlootjpvI1x394r99eVubUsGvq/Yza3JGKT
	QxK72rch5vS8/kmRQgnucEpoS+bmtPyjWVrMndrVkA91jxCU3/HKEtpzbQs1VvxZ
	oqfa0ulo9iXBEG2uQ7avOC60BID2A==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw0raq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:44:11 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YH724031190;
	Mon, 14 Dec 2026 10:44:10 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvcme3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:44:10 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEAi9BH34079354
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 10:44:09 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 315F858063;
	Mon, 14 Dec 2026 10:44:09 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B8A025804B;
	Mon, 14 Dec 2026 10:43:58 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.28.127])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 10:43:58 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com,
        srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com,
        ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org,
        mattst88@gmail.com, venkat88@linux.ibm.com, samir@linux.ibm.com
Subject: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic cacheinfo
Date: Mon, 14 Dec 2026 16:13:44 +0530
Message-ID: <20261214104354.200832-1-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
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
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fc87c cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=7CQSdrXTAAAA:8
 a=Z9JnAx2Gjx8HaEFguCIA:9 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: ad_FmGuBAcSHism_b3BreGSjWe6HwK6h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX9auhwvCgZ/aT
 SZT2HJvFw8U+Ou37zdRZKqmwrYRwVpVNpEQeKgSS1OyudTL6fFP1nK+N/njRtgDDGRfHDZOdJBk
 Qu3EmDtTZd07qAP4vWGd3SrY45NAXDQ=
X-Proofpoint-GUID: EUD5YeTCqdU--f4VtVE5RZRkOv1Z_ZXN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX1mL5EvkE5fot
 ScmdQZbeaI6rKSoLCVG4AiqWJtYS5lMTiAYHYR3k4d2cY6VwnxsfMyN1jJkpuwQQeJX1vz1oclc
 qT+O5bvIpCGY9wbz+tLZCGUtLWufri56wYZZx6mKWJPX9vY0kELvExmyYKp5MjnnOFLyZ07WZPp
 SqJQ1HY/Yve9B3vsMB2yhYyon0Aljq0isIKBlf9xpIb1b+HG45ICXect989Mgn3NEte4VpYyMUC
 b0B0uJQuUJD2wp3Ttp9MEeWzOuTyo5Is3GyVX8lLO7OQhPWHTyHtIRVe++a91+6KgfNtw3aLtbd
 Qjc4eFjW5nwTeIcBnURat6L6IYbidrL3BmMggkKsCE3xyzrweukbte0ymdmmSqe8Whr7hVByia0
 r6WifedlcZx2PTDnYDhz0EjHfczbNyhWlbFeybGiz01ceQJMij01HA9Y+/iMJjRWXyUWx0q7jtY
 g3H2C3v5LmynGDWLaDw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tl;dr

llc_bytes is used by cache aware scheduling for llc aggregation
decision. It derives that using cacheinfo framework. Since powerpc
had custom sysfs implementation, it was filling llc_bytes as 0.
This effort is moving powerpc towards the generic cacheinfo.

Sudeep, drivers/base/* maintainers,
can the changes to drivers/base/cacheinfo.c go via powerpc tree? or
should I split it up? (which may be confusing without context)

Thomas, Peter,
A new entry CPUHP_AP_POWERPC_OF_NODE_ONLINE is added to hotplug state to
setup the of_node referrence at the correct place. i.e part of PATCH 7
It is for powerpc only. can it go via powerpc tree?

Peter, Ingo,
There is removal of powerpc comment in sched/topology.c.
i.e PATCH 9. Can that change go via powerpc tree? or should I send it
out later separately?


I have identified three independent patches around during review or
while going through sashiko's finding. I will send out those patches
separately.
1. sched_ext's deriving llc mask is wrong. It should use llc_mask
   instead as it is more accurate information.
2. __store_smt_control file doesn't check cpu_hotplug_disabled. Based on
   what is expected from cpu_hotplug_disabled, it ideally should.
3. powerpc method of finding present CPUs for DLPAR Add/Remove is inefficient.
   It has cost of O(num_present_cpus * nr_smt_threads), instead it could
   be O(num_present_cpus + nr_smt_threads) by finding the first cpu.
   After finding the first cpu, it is always going to range of
   [first_cpu, first_cpu+nr_smt_threads-1]


Detailed cover-letter:
======================

Context:
========

This is another attempt to move PowerPC to the generic cacheinfo
framework and is a spiritual successor to the earlier work from Sudeep
Holla [1].

The current motivation comes from enabling Cache Aware Scheduling on
PowerPC with the llc_override kernel parameter [2]. The scheduler obtains
the effective LLC capacity through get_effective_llc_bytes(), which uses
generic cacheinfo. Since PowerPC maintains a separate cacheinfo
implementation and does not populate struct cpu_cacheinfo, llc_bytes is
zero and the byte-capacity check effectively disables cache-aware
placement once a process has a visible memory footprint.

Rather than adding an architecture-specific fallback for the physical
LLC size and sharing information, this series moves PowerPC to generic
cacheinfo. This also removes the separate PowerPC implementation of the
cache sysfs interface.

The series has been tested on dedicated and shared Power11 LPARs and
PowerNV (Power9). The existing cache sysfs hierarchy and values are
preserved on the tested systems.

Challenges:
===========

1. A PowerPC firmware cache node does not always identify one physical
   cache instance. On Power11, one firmware CPU node can represent eight
   threads, while ibm,thread-groups divides those threads into two SMT4
   cache-sharing groups.

2. PowerPC device trees commonly describe unified caches using d-cache-*
   properties instead of the generic cache-* properties. Some older
   PowerPC device trees also describe unified caches using cache-size
   without an explicit cache-unified property.

3. Generic OF cacheinfo currently has limitations with split caches at
   L2 or higher levels.

4. Generic cacheinfo normally retains per-CPU cache leaves across CPU
   offline and online operations. This is suitable for ordinary hotplug,
   but not when pSeries LPM replaces the firmware cache topology or DLPAR
   detaches CPU and cache nodes.

5. Generic cacheinfo runs at CPUHP_AP_BASE_CACHEINFO_ONLINE, before the
   existing PowerPC dynamic CPUHP callback associates cpu_dev->of_node.
   For DLPAR-added CPUs, this causes generic cache discovery to fail
   because the CPU device's of_node is not yet populated.

Solutions:
==========

1. Allow architectures to provide cache IDs derived from physical
   cache-sharing topology. PowerPC uses the thread-group masks to
   distinguish hardware cache instances represented by the same
   firmware cache node.

2. Extend generic cacheinfo to read d-cache-* properties for unified
   caches while retaining CACHE_TYPE_UNIFIED. Also recognize the older
   cache-size convention when identifying unified cache leaves.

3. Add helpers to invalidate retained per-CPU cacheinfo and to tear
   down and rebuild the complete cacheinfo hierarchy when firmware
   topology changes.

   During LPM, the existing CPU hotplug read lock is retained across
   cacheinfo teardown, device-tree update and rebuild. This prevents
   CPU online/offline operations which accesses the cacheinfo leaves.

   During DLPAR removal, retained cacheinfo is invalidated after CPU
   hotplug teardown and before the corresponding firmware nodes are
   detached.

4. Add an explicit PowerPC CPUHP state immediately before
   CPUHP_AP_BASE_CACHEINFO_ONLINE. The resulting ordering is:

       PowerPC associates cpu_dev->of_node
       Generic cacheinfo initializes the cache hierarchy
       PowerPC creates the remaining CPU sysfs attributes

   CPU offline runs these callbacks in reverse order, ensuring that
   generic cacheinfo is removed before PowerPC releases the OF-node
   reference.


Testing:
========

The series was tested on dedicated and shared Power11 LPARs and
PowerNV (Power9). The existing cache sysfs hierarchy and values are
preserved. Generic cacheinfo additionally exposes id and uevent.

  - Normal boot on dedicated LPARs                 - Success
  - Normal boot on shared LPARs                    - Success 
  - Normal boot with lockdep on dedicated LPAR     - Success
  - CPU hotplug (dedicated and shared LPARs)       - Success 
  - CPU hotplug with lockdep                       - Success 
  - LPM cacheinfo teardown and rebuild             - Success *
  - DLPAR CPU remove and add                       - Success
  - DLPAR CPU remove and add with lockdep          - Success 
  - DLPAR add of CPUs not present at boot          - Success
  - DLPAR reuse of CPU IDs from another NUMA node  - Success **
  - Normal boot on PowerNV                         - Success **
  - CPU hotplug on PowerNV                         - Success **

** verified in v2.
*  verified in v3.
(Given the code changes, I expect v4 to hold good in above cases)

Validation script:
https://lore.kernel.org/all/d76a72b5-e489-47fe-81bd-a3bf5935c209@linux.ibm.com/

The script compares:
  - Cache hierarchy and attribute values
  - Online, offline, possible and present CPU masks
  - lscpu topology, excluding the newly exposed cache ID


Limitations:
============

1. sched_ext enablement is the only user which could access info_list of
   cacheleaves outside of hotplug handlers. It is unlikely that any
   admin will do that during LPM window, but it is very rare race.
   sched_ext should instead use existing llc_mask. patch will be sent
   out separately for it.

2. Generic cacheinfo can fail CPU online when cache hierarchy discovery
   fails. The previous PowerPC implementation did not propagate such
   failures, so this is a change in behavior.

3. Full cacheinfo teardown and rebuild reuse the per-CPU hotplug callbacks,
   which repeatedly update PCP state and scheduler LLC capacity.
   These intermediate updates are redundant and may increase LPM time
   on large systems. Batching them can be considered if needed.

4. PowerPC releases CPU device OF-node references during CPU
   hotplug without synchronizing against lockless dev->of_node readers.
   This is a pre-existing issue. The DLPAR cleanup added here follows
   the existing lifecycle. The broader reference-lifetime issue is
   left for a separate fix.

Future scope:
=============

1. Moving PowerPC to generic cacheinfo provides the physical LLC size
   and sharing information required by get_effective_llc_bytes().

   The llc_override series [2] will use this information to scale the
   physical cache capacity to MC or package scope. The information is
   also used by the page allocator.

2. Investigate remaining cacheinfo failure-recovery cases if they are
   observed in practice.


If the generic cacheinfo conversion is considered too intrusive due to
the required extensions, an architecture-specific LLC information hook
remains an alternative.

Please test this series on other PowerPC platforms, particularly those
with different device-tree cache descriptions.

Patches and changelogs were initially written by LLM under my guidance
and I have gone through all the changes and ensured it is correct as
per my understanding. I take the ownership for the patches.
I have kept the tag still. I know it isn't mandated anymore.

References:
===========

[1] https://lore.kernel.org/all/1424715500-21725-1-git-send-email-sudeep.holla@arm.com/#t
[2] https://lore.kernel.org/all/20261123124730.1466978-1-sshegde@linux.ibm.com/#t


v3->v4:
- fallback to using cpus_read_lock across LPM. This simplifies
  the locking order and race cases there.
- Query the index once to avoid repeating device tree qeury (PATCH 3)
  (new)
- Add support for higher level split cache. (PATCH 4) (new) (Given the
  severity of the report, I added it before any users of powermac could
  report and also change seemed straighforward)
- Keep rebuild best effort instead of any rollback.
- Remove any stale of_node reference of an offline CPU (PATCH 6) (new)
- Simplify register_cpu_of_node logic now that stale reference concern
  is addressed already.

v2->v3:
- Don't take the write lock across device tree update since it
  can run potentially for a long time.
- Also use cache-size for calculating unified leaves (sashiko)
- stale dev->of_node for CPU never onlined and potentially DLPAR
  removed/added with different FW node.
  Check and update the of_node reference on before online (sashiko)
- Use of_cpu_device_node_get instead of of_get_cpu_node since the
  new hotplug state always sets it before cache_info hotplug handler.

v2: https://lore.kernel.org/all/20261127152242.306333-1-sshegde@linux.ibm.com/
v3: https://lore.kernel.org/all/20261209141544.388107-1-sshegde@linux.ibm.com/


Shrikanth Hegde (9):
  cacheinfo: Allow architectures to provide custom cache IDs
  cacheinfo: Support unified caches described by d-cache properties
  cacheinfo: Get index once while setting the cache properties
  cacheinfo: Support higher level split caches
  cacheinfo: Add firmware topology replacement helpers
  powerpc/dlpar: Clear any firmware node info of an offline CPU
  powerpc: Set CPU device OF node before generic cacheinfo setup
  powerpc/cacheinfo: Move to generic cacheinfo
  sched/topology: Remove stale comment around llc_bytes on powerpc

 arch/powerpc/kernel/cacheinfo.c              | 993 ++-----------------
 arch/powerpc/kernel/cacheinfo.h              |  13 -
 arch/powerpc/kernel/sysfs.c                  |  46 +-
 arch/powerpc/platforms/pseries/hotplug-cpu.c |  50 +
 arch/powerpc/platforms/pseries/mobility.c    |  10 +-
 drivers/base/cacheinfo.c                     | 189 +++-
 include/linux/cacheinfo.h                    |   4 +
 include/linux/cpuhotplug.h                   |   1 +
 kernel/sched/topology.c                      |  11 +-
 9 files changed, 353 insertions(+), 964 deletions(-)
 delete mode 100644 arch/powerpc/kernel/cacheinfo.h

-- 
2.52.0


