Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B670606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 10:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ibrPGLWh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnxfd2W4kz2xtC;
	Mon, 14 Dec 2026 21:45:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797245145;
	cv=none; b=DMlYPNmuuiTY14+1GTXGsGrPthnmv6JT31rnY2r2Ub8p2r5KHYAQFwN2zMNghRc0in9+XLogNAdTVkP2CxPuawgrrE41mP/8oLsXRgWybgYUMOSIwCojcGULunn0Hh0RH7bNVGaBySzsjNkp4DO2QGNi4lWpau7eAgIKbvouaM0BJ4zWfWflUxLDsGLmSv6EXIYz+jtY3aspNqfDdy0sKTxA3HFU4VnMITOfwcoSqQWSUUIFDqTUMO2rEf8jrOtrUVw/fsHkXYCAX19esGL9evQjRVdGevp4C5mtVsW6wfgQ8Yl907jeed32VV3yv+wF7+4dj2WUpR2ntuGnR2YL+w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797245145; c=relaxed/relaxed;
	bh=vOsfhPhbGPG5JbKohKj5NY2a7fVeERFjoh0rLVrqJ5o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=d3CeIZWEPlXv/RmHAYqNBpRBYRABzPXJczeV49jG5k2hlO0MbVs7DOy3ENZUPFFLZ47CfHfDla1nFp8Bdi1rgJZ3kvW3kvIxNt3sgjE4NHkdNo985bKflWVhAbG0UGwCzXaEfru1CfBHU0ZX6zs/P+Nq6Jd1uwmNeuduZ0CpRmL8lE6rzebaRuL/S6ZUjOEadJ6QTNr3AzhRZ204l1lMMYx4WFhHu5DNlmO3sv3oMhto4DPPNBpQ4BGaXaABxTx4G+cBb/gAyzLnWArOJXzwZXHwhpoLGtLjZXzcID7kKrKLTZxrqaO3Bys6PfIkHN/RrUJvoISLPc2/h7P6HhFumg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ibrPGLWh; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ibrPGLWh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnxfc4f3Tz2xr2
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 21:45:44 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UVs83426266;
	Mon, 14 Dec 2026 10:45:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=vOsfhPhbGPG5JbKoh
	Kj5NY2a7fVeERFjoh0rLVrqJ5o=; b=ibrPGLWhC2BpInzf+NADZ2CC0e1jMRBa6
	uaE54YvFkZiW4bkJrYvno/w28dUM7Zmwbb2lBRdbBYol6vJiRUTgPP6nKxbRuqgu
	7HPYS/L4vrVgzAaM6gIefV7guacJFXfcBHU68XSkzzbwUno4pov4gMqtDXdZyZu5
	TB1Ds+ZRLOATTiVYRHWBEe6BhvYvp+fsk0bvS97RPSHt8z2GJzaMwGzJjrLSaUuu
	EKZpqh6htmdEcKT00ii27NW2WKzDLhFihFFffusZ4RbHqyHegBxQHAEzSAV2v6cT
	JZW59AlDkLJEToBgpJT3IkoW1czFFcMcUjUwL5H64G+dlzJzCWnuA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyem8rw2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:45:30 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YHEU4031193;
	Mon, 14 Dec 2026 10:45:29 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvcmj4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 10:45:29 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEAjSeq6750832
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 10:45:28 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 24C945806C;
	Mon, 14 Dec 2026 10:45:28 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 79EB558063;
	Mon, 14 Dec 2026 10:45:17 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.28.127])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 10:45:17 +0000 (GMT)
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
Subject: [PATCH v4 7/9] powerpc: Set CPU device OF node before generic cacheinfo setup
Date: Mon, 14 Dec 2026 16:13:51 +0530
Message-ID: <20261214104354.200832-8-sshegde@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX6RjFjYc0Qs0j
 SgCLUvh5D2qeDjXyhsLpyw7ajj0eaqJx3uhaun33VFucHOG40L8bU74NKQnmBcFQA1hDlUWS4fw
 SbxN0Spvt7UB8o9NGsrVu+Zi2kdLWRw=
X-Proofpoint-GUID: 3P0ce0S8xN9kc4dnMakyRCbgKyIpjy5w
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b1fc8cb cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=1_DBVXiUrCIOFcJ6DDgA:9
X-Proofpoint-ORIG-GUID: aYdEM1_CpeiIy_Ys0HFFeGq_AEpHeG39
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXye66jpUAD6dR
 Nshlf0Q5koU7wEYnIsV7UX8FeY+H1NurHRZJnTplUdEnMQBuKMvKg9pNzECKBpRXqSjNxe375H2
 P162B+UxEfmSkJ0ShajY3XFsYED551jYbgTNYyzhvcqZzuzUEN7yvYTzr7eLi6nYzK/Q/lMcTph
 iXloz71i84m/7Oq638RL+5IX+qYmLGheojZRhFmGvBnFKpQwjXf4fXXbPKPjqf4bMA88hd6Wmdm
 DT9NTWcV5EyqscNKbPur8PzH7ta1avy0hUT/9OTAQu4sInIQwgXLS99vCTr1H0lwldBfn/ucrI5
 7rlwzrg1r5rQqx0u6AVgeDqhIThvgN5Wom3kofxmuK6XEbMo/UDqkkYRIplFHNdQug0GpooCa7d
 xa6MNDjSMyckkqzFKyCwoAMYToefFV9xGiR18kqTwoNMMXOuZk4NLhkUgKmCEvNmjB8ZdYjfXHw
 H6dIS4pVl+tHl0axOPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC currently associates a CPU device with its device-tree node from
register_cpu_online(), which runs in the CPUHP_AP_ONLINE_DYN range.

Generic cacheinfo runs earlier at CPUHP_AP_BASE_CACHEINFO_ONLINE. For a
CPU added through pSeries DLPAR, the CPU device already exists but its
of_node is still NULL. Consequently, of_cpu_device_node_get() cannot find
the CPU node and generic cacheinfo prevents the CPU from coming online.

Add an explicit PowerPC CPU hotplug state before
CPUHP_AP_BASE_CACHEINFO_ONLINE and move the CPU-device OF-node
association there. Keep the remaining PowerPC sysfs setup at its
existing state.

This also provides the correct teardown ordering: generic cacheinfo is
removed before PowerPC releases the CPU device's OF-node referrence.

Assisted-by: LLM
Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/kernel/sysfs.c | 43 +++++++++++++++++++++++++++++++------
 include/linux/cpuhotplug.h  |  1 +
 2 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/kernel/sysfs.c b/arch/powerpc/kernel/sysfs.c
index 2100c5e2c821..c49b5a5a3412 100644
--- a/arch/powerpc/kernel/sysfs.c
+++ b/arch/powerpc/kernel/sysfs.c
@@ -834,6 +834,32 @@ static void remove_idle_spurr_file(struct device *s)
 #define remove_idle_spurr_file(s)
 #endif /* CONFIG_PPC_PSERIES */
 
+static int register_cpu_of_node(unsigned int cpu)
+{
+	struct device *dev = get_cpu_device(cpu);
+
+	if (!dev)
+		return -ENODEV;
+
+	if (!dev->of_node)
+		dev->of_node = of_get_cpu_node(cpu, NULL);
+
+	return 0;
+}
+
+static int unregister_cpu_of_node(unsigned int cpu)
+{
+	struct device *dev = get_cpu_device(cpu);
+
+	if (!dev)
+		return 0;
+
+	of_node_put(dev->of_node);
+	dev->of_node = NULL;
+
+	return 0;
+}
+
 static int register_cpu_online(unsigned int cpu)
 {
 	struct cpu *c = &per_cpu(cpu_devices, cpu);
@@ -841,10 +867,6 @@ static int register_cpu_online(unsigned int cpu)
 	struct device_attribute *attrs, *pmc_attrs;
 	int i, nattrs;
 
-	/* For cpus present at boot a reference was already grabbed in register_cpu() */
-	if (!s->of_node)
-		s->of_node = of_get_cpu_node(cpu, NULL);
-
 #ifdef CONFIG_PPC64
 	if (cpu_has_feature(CPU_FTR_SMT))
 		device_create_file(s, &dev_attr_smt_snooze_delay);
@@ -1025,8 +1047,6 @@ static int unregister_cpu_online(unsigned int cpu)
 	}
 #endif
 	cacheinfo_cpu_offline(cpu);
-	of_node_put(s->of_node);
-	s->of_node = NULL;
 	return 0;
 }
 #else /* !CONFIG_HOTPLUG_CPU */
@@ -1173,6 +1193,17 @@ static int __init topology_init(void)
 			device_create_file(&c->dev, &dev_attr_physical_id);
 		}
 	}
+
+	/*
+	 * This must precede generic cacheinfo so
+	 * of_cpu_device_node_get() can use cpu_dev->of_node.
+	 */
+	r = cpuhp_setup_state_nocalls(CPUHP_AP_POWERPC_OF_NODE_ONLINE,
+				      "powerpc/of_node:online",
+				      register_cpu_of_node,
+				      unregister_cpu_of_node);
+	WARN_ON(r < 0);
+
 	r = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "powerpc/topology:online",
 			      register_cpu_online, unregister_cpu_online);
 	WARN_ON(r < 0);
diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
index 1b6dba159bb2..617ad3cde57f 100644
--- a/include/linux/cpuhotplug.h
+++ b/include/linux/cpuhotplug.h
@@ -231,6 +231,7 @@ enum cpuhp_state {
 	CPUHP_AP_RANDOM_ONLINE,
 	CPUHP_AP_RCUTREE_ONLINE,
 	CPUHP_AP_KTHREADS_ONLINE,
+	CPUHP_AP_POWERPC_OF_NODE_ONLINE,
 	CPUHP_AP_BASE_CACHEINFO_ONLINE,
 	CPUHP_AP_ONLINE_DYN,
 	CPUHP_AP_ONLINE_DYN_END		= CPUHP_AP_ONLINE_DYN + 40,
-- 
2.52.0


