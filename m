Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9AD606A688
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 14:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KLFoEZSu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkyZ13KjSz309w;
	Thu, 10 Dec 2026 01:16:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796825785;
	cv=none; b=UyWGdyVNyfbe0/Rx7gbncSwhosyLGTWVU1IeIxTYuqNbP7qgE+n+l1rn63ZP4nH2wr9oMUMNZ7J+1FbHV2XfKbt2V9fXpkwR2CZqDRVPR3e2jALmjdJb189PPUwQ8LPYvwYE3skb6lsijhv164UpT4vp/WNvMZhunCQuCryRcgTkJuOgH+zGuul32umNpC+7Vth1HyZfXgcpR46WCP/PqrWT7LiwwBd37vz2lwpOZduY31/PB4u64qgtqExE5QsAkcnOKSjuiBnLkxWKAYx5nhMGeKPYAlhPKzFA2pMJ9hX54hzOJLwy6mLEKDQDyS3di37tEpWMhy0ARYKTrErgYg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796825785; c=relaxed/relaxed;
	bh=j6z7L1hkGorhf6JRzjghAEWjAlWrYGUNfjgAXk4Y8uQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Vx/oFfkhzlLrHmGFDjqrXvW5pbknWB23OakTZwowO8UyGCQhA336eC43FpfvO5xTVX4wwfcCoCF/QtjaBNJxuKqOOpkFn014uO9Ltz1fELWrWq6863PodFBef+VmE0tRThZ8MumqP3776ZE9nk0xioW9FEkaGEwFafE8+Ls43TI2jsD3TjQV/FCnrnpPBpTgg6gUD0soz08I2lM2Qt77QevcBjO3pus8jJTlXsDG2WmWlAA/fn0aE0x7ZeEvTWd1FbrG6/WAqAR5a6MggZD4qMDUwrIkf/pavMJIB3e/BV3amhkYCt3xGMFihM+UtFwgvpucnldmn4eK8nfkUyOEqA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KLFoEZSu; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KLFoEZSu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkyZ056Wrz308j
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 01:16:23 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AURJ73645718;
	Wed, 9 Dec 2026 14:16:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=j6z7L1hkGorhf6JRzjghAEWjAlWrYGUNfjgAXk4Y8
	uQ=; b=KLFoEZSuwuwOC/i+/78Jx1JQzLjveCcOybrOo8KPsEFwi9o2yGT3tLJMW
	GkNjWLRfYOQmdKKibnAudRjvIi6Jv8/QaOwNFLJspvGfwTeAn17T8DF1YY5Ak3AU
	F1KyHO344eGicB2yKbaKuAIaL5ZG6kz5SlSvT5LVYYpDzmfpPDlnsnZj5la0O8Eb
	PiU/4j/AAybdkUHU6I2h/H7nFTkAMBg4tRIqY81F/+tLo8hRQ6ZPZnc7tacSQFd4
	LDaFhRWW/XtZpJHIRr7FX2KJtpYOkoWbENsK2zI9CiAQTEbzrBlixDS+g1GgVAnZ
	sjYe4L/2cZuvhL15hRFZ85apdIJTQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43c34b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:16:02 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYHiK2500534;
	Wed, 9 Dec 2026 14:16:01 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehf2ga-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:16:01 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9EG0G910945356
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:16:00 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 078D058056;
	Wed,  9 Dec 2026 14:16:00 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6E70158052;
	Wed,  9 Dec 2026 14:15:52 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.27.209])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:15:52 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com,
        srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com,
        ritesh.list@gmail.com
Subject: [PATCH v3 0/6] cacheinfo, powerpc, sched: Move powerpc to generic cacheinfo
Date: Wed,  9 Dec 2026 19:45:38 +0530
Message-ID: <20261209141544.388107-1-sshegde@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX/IQcEYPSQ5U0
 ADuNiu5wOUeM16I57zGUE8DjPaGi6+WjHrz2Mi/F61kNuqVMUZVdjPuQG1KqHN/GPk7ONLLgcqb
 UTJAGJBDvgNcHM5LwfB1k2gcF82nQFNCr70UXEBGWoRz84mrwJju35f0mYg1tKjqOXjmmSqoERy
 BNkoBa/c+Nkb01/6QRpXe9ApZtoklgy/t4Gc77HxQktLHM05NayxSOsmcfo+IK12nfjqzc1059E
 EDdh6oTyTw9WK80mq9YSq5gS0kUkcbnadQA7fmrwsj5UYD6wmxTRvxkuQTSYjJoDmEsv1lDJeqG
 aaqPeloDquJapuVWxwQs8tACGGh9ID4c3VGvRVUkzrNdaE1/uNMl/XD2/gKDU10OjF2m9AUoD/9
 UlMT8TSZPBsSSdnDaCjowhDksLMUZ2Sn8SjUm1XB6dAY3zAupKJrtevLhwCI9EsIi12AzJfP3nW
 ZJDJN36i+0cw63Fyc0w==
X-Proofpoint-GUID: VnNOvZ0j_2c999PztjeSCzyXkqm_Ikfv
X-Proofpoint-ORIG-GUID: oLUzr9uL3_VpaOYIR_dWltqzbFVbER0x
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1962a3 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=cbreRthL68bSeTLNck0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfXyXF/Ui1vSFrd
 J7YfLvmfWSjGujcA0cqKP1Ebt0VMlw/VfQ4jHA9m/5sikwk7fPkVtoxDTmqdEbwmjEnPb9buiHz
 Wqt5Vi37x5MPp9et9Yrhh3Le+pLO+GM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090052
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please refer to v2's cover letter for all the details on context,
why it is necessary for llc_override to work, extention to generic
cacheinfo, cacheinfo leaves destroy/create necessary due to LPM/DLPAR,
scripts used to validate and test scenarios covered.

drivers/base/* maintainers, Sudeep,
can the changes to drivers/base/cacheinfo.c go via powerpc tree? or
should I split it up? (which may be confusing without
context)

Thomas, Peter,
A new entry CPUHP_AP_POWERPC_OF_NODE_ONLINE is added to hotplug state to
setup the of_node referrence at the correct place. i.e part PATCH 4.
It is for powerpc only. can it go via powerpc tree?

Peter, Ingo,
There is removal of powerpc comment in sched/topology.c.
i.e PATCH 6. Can that change go via powerpc tree? or should I send it
out later separately?

v2->v3:
- Don't take the write lock across device tree update since it
  can run potentially for a long time.
- Also use cache-size for calculating unified leaves (sashiko)
- stale dev->of_node for CPU never onlined and potentially DLPAR
  removed/added with different FW node.
  Check and update the of_node referrence on before online (sashiko)
- Use of_cpu_device_node_get instead of of_get_cpu_node since the
  new hotplug state always sets it before cache_info hotplug handler.

v2: https://lore.kernel.org/all/20261127152242.306333-1-sshegde@linux.ibm.com/

base:
powerpc/next-test at 80bdafc64130 ("powerpc: fix kernel-doc warning")

Note that bulk of the code and changelog was assited by AI under my
guidance. I have gone through the full changeset and it seems
reasonable. Also I have ensured the changes to generic cacheinfo
won't affect other architecture as per my understanding.

The testcases are covered and marked as success if cache values are
preserved. (all done on powerpc )
===================================================================

  - Normal boot on dedicated LPARs		- Success
  - Normal boot on shared LPARs			- Success
  - Normal boot with lockdep on dedicated	- Success *
  - CPU Hotplug (Dedicated and Shared LPAR)	- Success
  - CPU Hotplug with lockdep			- Success * 
  - LPM cacheinfo teardown and rebuild		- Success
  - DLPAR CPU remove and add			- Success
  - DLPAR CPU remove and add with lockdep	- Success *
  - DLPAR add logical CPUs not present at boot	- Success
  - DLPAR reuse free CPUid from different node	- Success *
  - Normal boot on PowerNV			- Success *
  - CPU hotplug on PowerNV			- Success *

* indicates the testing was done with v2 version.

Shrikanth Hegde (6):
  cacheinfo: Allow architectures to provide custom cache IDs
  cacheinfo: Support unified caches described by d-cache properties
  cacheinfo: Add firmware topology replacement helpers
  powerpc: Set CPU device OF node before generic cacheinfo setup
  powerpc/cacheinfo: Move to generic cacheinfo
  sched/topology: Remove stale comment around llc_bytes on powerpc

 arch/powerpc/kernel/cacheinfo.c              | 993 ++-----------------
 arch/powerpc/kernel/cacheinfo.h              |  13 -
 arch/powerpc/kernel/sysfs.c                  |  62 +-
 arch/powerpc/platforms/pseries/hotplug-cpu.c |  37 +
 arch/powerpc/platforms/pseries/mobility.c    |  35 +-
 drivers/base/cacheinfo.c                     | 192 +++-
 include/linux/cacheinfo.h                    |   4 +
 include/linux/cpuhotplug.h                   |   1 +
 kernel/sched/topology.c                      |  11 +-
 9 files changed, 394 insertions(+), 954 deletions(-)
 delete mode 100644 arch/powerpc/kernel/cacheinfo.h

-- 
2.52.0


