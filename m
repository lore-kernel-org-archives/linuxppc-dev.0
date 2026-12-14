Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0246D606A6AD
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r/0hR6C7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnxfD6psnz3090;
	Mon, 14 Dec 2026 21:45:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797245124;
	cv=none; b=PTirqAlA85MiErX6d7eQRX0nUBmF7c87qnVscrhV3ppIUuUU5TMQTS8c22Z2Kd29PYEbG277rIWUArtEAG7T88MRi5OE89dutZyausvsILugHifgdgdoDJpd5hzIYH0hjWd9oN6eE6NitOJt79EWaqODRLLdfy4ZI4ILAzkIUpkgb20lLxmUnuDIR9+xvP2A2677/0MiHQcmXt2d3WLJgnk/iULbYyEU16dHQQ9wV/LVciIMBppVDfG0hJcRZl1PkRJtbZ73qfudjmOsEDIioE7c7wOJR+o+wC6mCh4Z/l6+YZXZtZld0Wr1cDvrMPTbAvWZCF+6ArVB5P9uSMAGPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797245124; c=relaxed/relaxed;
	bh=K1U9+2ojYSfB7SjgIAWD4esVtiRTVAWMkYuE6iqIvU8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Uh0Pbe4NO52azjFGziAfuhXDqtykBKhFr0HGtuHYb55W+4fRASpJyHl8lkBxYZi1EJZ6lihdJYsMol6qp/p0xWVxU9GlaYXmOADCbHk6CHXOfAjQ6F0j6NmvYGgj520qQToNdsB2ukCOIgPahuVCCyG9daKS88e1wdiiL8BVJjMrnMnoShyWrGvYEStcnWg0cZn1IQXcCPGPK2BX5ojKY/VU9SzE6EwsfrsQsFPCuQXzcfH2TUuN01LHthIhXConFTquzASV0L+QGWT5wt0AopyC8gosYv3Sc4qo3kGZO57Yjc4TxeAqo4TLN4TU5mrthh225sRuaDhshRRj9z4oRg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r/0hR6C7; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r/0hR6C7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnxfC6CJKz2xtC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 21:45:23 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VNfP3859772;
	Mon, 14 Dec 2026 10:45:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=K1U9+2ojYSfB7SjgI
	AWD4esVtiRTVAWMkYuE6iqIvU8=; b=r/0hR6C7OSM/aPD1jTD+MkEkRl2YkzNPn
	8zL1XrvI2jOf0KBwEQ57XWRYMZUZnZhkzmGMFNZLkJtBtS7dfgfVih4RiYoIZbPa
	Ctd6pjjYqD91vZqt+hX7luHSO3xhM8eip1dO3IeIt3EQ1EhaG87Q57QxfuEanSxI
	v7W9oInlTXXs2H7MdKgLLKuFDP/rTKiXAVxYCoeHJ+7Y4Pe8sBiYb8dzad9Aj+sw
	I4xXkG2em0rdsJnbYuMLkyN29uVIr7co3joq0mjTCdvLciFrtrO/+ulAvojmRIF4
	aoa5gmxqkkH6IbzucEOP0gCkmEiNPdO99zT6eTumjDsF/sxTpGhxA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfgb62-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:45:07 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YEQQ2009274;
	Mon, 14 Dec 2026 10:45:07 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjmjc7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:45:07 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEAj5Yu29098560
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 10:45:05 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4D4B95806E;
	Mon, 14 Dec 2026 10:45:05 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D3E4858067;
	Mon, 14 Dec 2026 10:44:54 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.28.127])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 10:44:54 +0000 (GMT)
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
Subject: [PATCH v4 5/9] cacheinfo: Add firmware topology replacement helpers
Date: Mon, 14 Dec 2026 16:13:49 +0530
Message-ID: <20261214104354.200832-6-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214104354.200832-1-sshegde@linux.ibm.com>
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: 4HfxQv3-hOPZ0x9tG7bBNTa8wGlo85Ov
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX+M4hRvsuN7LU
 QJIuAMEnSRKAhSYDWHvFDA5fcZbsz6nCF0ND/Lg3Z+yiFticVSsGhtCZg7nj6NwdmkRgn5Q9Afk
 QUoNdcYfmYVsZ2WWHnSspYGNQHNWGz0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX+jMGYdXzwMRN
 V+y37QAUuoI3/2+y+g+okBdYg6JBQKEUdepHGlSEouf2IaDJXaV4Ku5c96kcNn1g/jqVQnOkEN+
 BEeUEmufmt1/ZG6CRVt3I6M518O7H/3xD/s0zy9QEqjoVsXV5+GG4lr0T467S3n/850t4bvD0Je
 UgMNmt5KRMj0GPQy0inU7rGk2madMdB4rXvzn3y6TstBZhUqGrWshWo4AjIsQLbfvKocsPG4BuO
 KnoEJ7MCLxcgSeIC+BS16Hrw6kefWCsVWTZck+tgI8+TeyjgTywPvKwxqmcAUiCbErbA4ltfGGD
 NwGTeuy5HXv0Rcgv96o+8E3iw74jOPpn+t0j3liLCs1jYdB16scMVTNXAOz2aExWM/3IzolKV9A
 cELxMLaiTy2OX7GSZkRG5aSvaCnztp2hub20hB+yopieEw1pW5z1lloCV5Q9XQwWFpVMUPWB6Cl
 DsEbuby/uEd8yNsV2Pg==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b1fc8b4 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=wiG9OHkXKaT4Ik_LhVwA:9
X-Proofpoint-GUID: 45VgEXsiZuoIaGKXmTEKM57HtPSClixR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Generic cacheinfo normally retains cache leaves when a CPU is taken
offline. This permits the information to be reused when the CPU is
brought online again and the firmware topology has not changed.

Some platforms can instead detach or replace the firmware nodes
referenced by the retained leaves. Retaining cacheinfo in that
case also retains stale firmware tokens, cache IDs and
cache properties.

Add cacheinfo_invalidate_cpu() to discard retained cacheinfo for DLPAR CPU
remove which is to be called after normal cacheinfo CPU hotplug teardown
completed and before its firmware nodes are detached.

Also add cacheinfo_teardown_all() and cacheinfo_rebuild_all() for platforms
that replace the complete firmware cache topology while CPUs remain online.

The destructive helpers require the CPU read lock to be held to avoid
CPU hotplug. All the current accessors of info_list do so in hotplug
routines. So existing read lock would suffice. Only caveat is sched_ext
enablement, but that logic is likely wrong since it should instead use
llc_mask. Since both LPM and sched_ext enablement are admin operation
the possible race window is very unlikely to happen.

Assisted-by: LLM
Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 drivers/base/cacheinfo.c  | 93 +++++++++++++++++++++++++++++++++++++++
 include/linux/cacheinfo.h |  3 ++
 2 files changed, 96 insertions(+)

diff --git a/drivers/base/cacheinfo.c b/drivers/base/cacheinfo.c
index 857c0c109d52..5f2a52cbb77e 100644
--- a/drivers/base/cacheinfo.c
+++ b/drivers/base/cacheinfo.c
@@ -1117,6 +1117,99 @@ static int cacheinfo_cpu_pre_down(unsigned int cpu)
 	return 0;
 }
 
+/*
+ * Clear the cached values before destroying the info_list.
+ * The CPU must have completed cacheinfo_cpu_pre_down()
+ *
+ * Freeing info_list also discards retained firmware tokens, cache IDs
+ * and cache properties. A subsequent online operation must discover
+ * cacheinfo from the current firmware topology.
+ */
+static void cacheinfo_reset_cpu(unsigned int cpu)
+{
+	struct cpu_cacheinfo *ci = ci_cacheinfo(cpu);
+
+	ci->num_levels = 0;
+	ci->num_leaves = 0;
+	ci->per_cpu_data_slice_size = 0;
+	ci->cpu_map_populated = false;
+	ci->early_ci_levels = false;
+
+	kfree(ci->info_list);
+	ci->info_list = NULL;
+}
+
+/*
+ * Discard retained cacheinfo for an offline CPU before detaching firmware
+ * nodes referenced by its cache leaves.
+ *
+ * The CPU must have completed cacheinfo_cpu_pre_down(), so its cache devices
+ * and sharing-map membership are no longer present. The caller must hold the
+ * CPU hotplug read lock.
+ */
+void cacheinfo_invalidate_cpu(unsigned int cpu)
+{
+	lockdep_assert_cpus_held();
+
+	if (WARN_ON_ONCE(cpu_online(cpu)))
+		return;
+
+	cacheinfo_reset_cpu(cpu);
+	setup_pcp_cacheinfo(cpu);
+}
+
+/*
+ * Remove cacheinfo before replacing the underlying firmware node.
+ * The caller must hold the CPU hotplug read lock.
+ * Note that CPUs remain online. Only cacheinfo leaves get changed.
+ */
+void cacheinfo_teardown_all(void)
+{
+	unsigned int cpu;
+
+	lockdep_assert_cpus_held();
+
+	/*
+	 * Remove the sysfs entries for online CPUs first.
+	 * CPU may remain online.
+	 */
+	for_each_online_cpu(cpu)
+		cacheinfo_cpu_pre_down(cpu);
+
+	/* Offline CPUs may retain leaves while it was online. */
+	for_each_possible_cpu(cpu)
+		cacheinfo_reset_cpu(cpu);
+
+	/* Clear all derived state after resetting all the cache info. */
+	for_each_online_cpu(cpu)
+		setup_pcp_cacheinfo(cpu);
+
+	sched_update_llc_bytes(cpu_online_mask);
+}
+
+/*
+ * Rebuild all the cacheinfo again.
+ * Paired with cacheinfo_teardown_all after replacing the
+ * underlying firmware nodes while CPUs stay online.
+ * The caller must hold the CPU hotplug read lock.
+ */
+void cacheinfo_rebuild_all(void)
+{
+	unsigned int cpu;
+	int ret;
+
+	lockdep_assert_cpus_held();
+
+	for_each_online_cpu(cpu) {
+		ret = cacheinfo_cpu_online(cpu);
+		if (ret) {
+			pr_err("Failed to rebuild cacheinfo for CPU: %u ret: %d\n",
+			       cpu, ret);
+			cacheinfo_reset_cpu(cpu);
+		}
+	}
+}
+
 static int __init cacheinfo_sysfs_init(void)
 {
 	return cpuhp_setup_state(CPUHP_AP_BASE_CACHEINFO_ONLINE,
diff --git a/include/linux/cacheinfo.h b/include/linux/cacheinfo.h
index d3557a1b464b..41ab06e01a0c 100644
--- a/include/linux/cacheinfo.h
+++ b/include/linux/cacheinfo.h
@@ -94,6 +94,9 @@ struct cacheinfo *get_cpu_cacheinfo_llc(unsigned int cpu);
 int fetch_cache_info(unsigned int cpu);
 int detect_cache_attributes(unsigned int cpu);
 int cacheinfo_get_arch_id(unsigned int cpu, unsigned int level, unsigned int *id);
+void cacheinfo_invalidate_cpu(unsigned int cpu);
+void cacheinfo_teardown_all(void);
+void cacheinfo_rebuild_all(void);
 #ifndef CONFIG_ACPI_PPTT
 /*
  * acpi_get_cache_info() is only called on ACPI enabled
-- 
2.52.0


