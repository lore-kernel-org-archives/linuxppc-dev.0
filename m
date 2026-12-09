Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FE8606A339
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 14:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Kkwd60du
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkyZq4xYWz30Pp;
	Thu, 10 Dec 2026 01:17:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796825827;
	cv=none; b=H+YHUmad/7OcNKAqzojQmgAihxbIUlh4aHEL9ILpmvsjipUrkRqiPkjXt2xT89WsGg03AErRO32b+g6c7JQifu6QlAEBNs6+dTwqE5R6N1EPOda3nmseNinEOHc7Jcn6QIV7P9c7tDplMMcPhthd5r87CmtTULYPGhw8leuVq7Y2qx0t5DPAtuXHLue9RjyWP2HtfVMFuSZwLyzZGPw7sbQW2cYw4Q2oFLy9IyElIbwlTK0x98IYH79OIym7GdJLRdGHns9NaRaTrvH4vutxNRvX7+wHkJK8tA9ukFfovC0P7OBN2IgoEwmtkkdS83pQkqkzMK1l+XX9GIbpeBmL4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796825827; c=relaxed/relaxed;
	bh=cRsY3dtcvjIWdmB4nfRbZNcTe10C8gXxVSLCeWR4pgk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=OZd05MmHAx6l7G6MWwDUtj0ezwHCkaNi/7khk2YDeib2+0OG/W3uH3/H+y5rEj+gCc73dY8TBEs6V+DRNTcYZb8Wk8bTy2z8OZXOJJGY7d0DG2T3M5cExQan/Wos4v8en6fOwOUdlWuIaE8zw7Lvr4xNI7Lx2YkPfb20OzDNE+DDijoo7Gw/lAt0RXxcyHCSqTogs4wVhHiDsY9ldRBQPz1h+jtDop3pla/w9uhWgaNVIXJLdKF+MdiLE3T4mxTTOrVUJYZepUPkaaA5sSSYeoKHcM7BQdgHsrLWikdb8Q1hWfIy+SlvtR6c30YXwzYks7Kw8pyhoHafQJJFEiD2LQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Kkwd60du; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Kkwd60du;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkyZq08JXz309w
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 01:17:06 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUegU1845114;
	Wed, 9 Dec 2026 14:16:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=cRsY3dtcvjIWdmB4n
	fRbZNcTe10C8gXxVSLCeWR4pgk=; b=Kkwd60duNA/AbecOSHDtd8EtwIURaFsAu
	lle8BObnf/alh8nC/dKTQ7kWk3P5F/r+PsYi02FiG9Ige1CzazHeIq3DfTITdEnx
	EKgLz43nVJC3mSnmvaRWMyi9BGR8kai6LBReIeDGBG8AyRR7cIi9EiAAStfepUnh
	7ZhxPN9DGjZqBT36nxWkFCnziytclVf8McX/6vYKxiZq8X+fA3nk7ma4QPgw9c7R
	kl25MX9UBjG/H7Kfb01omb/Y1T4BxGxtJjwXrA6jf5AfInDJbT8Wo8B7yctXnljo
	XcyC8dzAWYeP52FvrLx8VwkjRA6wqabr2RNslhLIvcp9V+q2U8Fdw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qv10n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:16:52 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYC9t656500;
	Wed, 9 Dec 2026 14:16:51 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j69nhf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:16:51 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9EGoFZ28967494
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:16:50 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1996D58063;
	Wed,  9 Dec 2026 14:16:50 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 353A75805A;
	Wed,  9 Dec 2026 14:16:42 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.27.209])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:16:41 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org,
        rafael@kernel.org, dakr@kernel.org, johan@kernel.org,
        driver-core@lists.linux.dev, mingo@kernel.org, peterz@infradead.org,
        tglx@kernel.org, sudeep.holla@kernel.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com,
        srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com,
        ritesh.list@gmail.com
Subject: [PATCH v3 6/6] sched/topology: Remove stale comment around llc_bytes on powerpc
Date: Wed,  9 Dec 2026 19:45:44 +0530
Message-ID: <20261209141544.388107-7-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209141544.388107-1-sshegde@linux.ibm.com>
References: <20261209141544.388107-1-sshegde@linux.ibm.com>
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
X-Proofpoint-GUID: nAIH2QiDVBVVmYHeZKSy7_Xm_S5Mfnh2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX2jsoypV96j+5
 e1pbyctjj3+8L9l4gyK6SBw8YpAHMp/tnbkBOWj9Ff4Reau5oYrUoikx2O8smClabq7KdxoXmg2
 2bN/FEj04aSS7jjzZATHUTxQ/zXL0cc643EQzaherJh2UcPF5bpn8nCLERkTvTu8t0Ujr1G4bY6
 EBeyinRTf6kW3kF5uSLLw35wWE2oQQBCgPRSo7Y6fLULhPNtLfpzJ/UfwqnLW8bCKLXCcZ5FB1j
 vC9yXvTY6N40Q+HrtDQWaXkGbPK7cKVzvGKDuznuNDroAqQ7leCEClaTWtZa8uz7xPLAP65+9Pq
 gR9iUx6IAbcIPIbSG9222v6WcM1WuERIa2cdbm06NfXNiKsaXajHaYdNB5IrmQtGosJexT+iYrk
 ny1nSjNSUks5FaeOqSoScCAyVn261DgbocPd0Cfn0iKEun9qhfQQ2dx5rNvMk8bgzhQg8WHw2FW
 jgsbOA+FG04WsSMrdRg==
X-Proofpoint-ORIG-GUID: X9OOdeCFEpOKUeCaCGeSPJ1bwHZizS1g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX++6ArcfGc7S1
 4AIU78rky2yDr1wa8WqrMFFCapu9Pu2ql9aHeJcwOr+KCHqVcVZ1xs++mTtkH7jud0vAi38st/N
 LP5uiBlOz3frZXbXFqnWNrg4AoNDc+I=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1962d4 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=Do6pITyv6I5m7piumJAA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090052
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC now populates generic cacheinfo, allowing
get_effective_llc_bytes() to obtain the LLC size.

Remove the comment stating that get_effective_llc_bytes() always
returns zero on PowerPC.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 kernel/sched/topology.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index 528897a58aff..30f2ce374e51 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -999,15 +999,8 @@ void sched_cache_active_set(void)
 
 /*
  * Update the bottom sched_domain's llc_bytes for @cpus sharing a physical
- * LLC. Called from cacheinfo_cpu_online() or
- * cacheinfo_cpu_pre_down() with cpu hotplug lock held.
- *
- * Note: get_effective_llc_bytes() returns 0 on PowerPC.
- * thus cache aware scheduling is disabled on PowerPC for
- * now. PowerPC does not use the generic cacheinfo framework --
- * it has its own cacheinfo with a separate struct cache hierarchy
- * and does not populates the per-CPU struct cpu_cacheinfo array
- * that get_cpu_cacheinfo_llc() reads.
+ * LLC. Called from cacheinfo_cpu_online(), cacheinfo_cpu_pre_down(),
+ * cacheinfo_rebuild_all(), cacheinfo_teardown_all with cpu hotplug lock held.
  */
 void sched_update_llc_bytes(const struct cpumask *cpus)
 {
-- 
2.52.0


