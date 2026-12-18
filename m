Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3D0606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 04:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eowBaz+l
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrFSs0jbJz3bW7;
	Fri, 18 Dec 2026 15:45:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797569117;
	cv=none; b=Q2/lz6c2Ds8RYVNieJ+B/EcCltixNJ7wiBkKXNaLSDj+nIutGGVVj5Uuo0kUgYt+t+lDuwBXn3zuiw+urbkuMSsogdbj8EuSGxrt/G6iLsBEd/12MEyW/eQ/MMi3Rx1qksrLXC6c8WqcgPANahe5FBRzAVwCRXkUnjgmAiAeAdWyj2OeqJ9eRlAOXzEsdBl6pOX9u+2a5xlxtOS2xzbJ8bndjf0o44hKFiEeAtVLoYxdEhhnyUMiqRK2eZeRkLW1lf8lmZ0ztzobRQJrMenyhdq5dGGGzfHmlpg51QLnMB6MP1D8QOMXkVT3uKwsN9jT9fK8h21hObfk4Ti9ZPkT1w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797569117; c=relaxed/relaxed;
	bh=VSJyPXqrIdH8ILyi7DN8OrwRT7LMZFuKbA9KNejnx/k=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=MvExY8XcxFEDwb7JEWO6CQXv+87DaiKZ32DfcI5GzQC/l3z5VbVZ2eTVz+E1piytP5bbU+kBjbQFknUUhSV5ofKvaTbcXaYxp5b/9kYr7MIV2B/r8cdWc0YD8yQ+69Q4ZnoDGxWWQF2Z2u32t4Fu8wmVAL7+tw9Lf0f7YLlvTVvmazLL/4dq8qYW138nZvGFv2bHScmeMauktKk7eNZRV6R7SoQ9FNOiSJ9CLt2p0O9BM8AguuHfjPGb08QXwEv5eQzUGcrBmu4BKnmhYRQj7nhp5Uo+h5VwAcB3lnwbQ+JYCmFdMJol6sDkWSFo2k1qithoNu2J/3mvWjP0Axlchg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eowBaz+l; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eowBaz+l;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrFSr2TtWz2ySc
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 15:45:16 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40T4J306157;
	Fri, 18 Dec 2026 04:44:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=VSJyPXqrIdH8ILyi7
	DN8OrwRT7LMZFuKbA9KNejnx/k=; b=eowBaz+llKoDWL+f4naf1H9LQt6+eGRRl
	YFtgCQ6nL1qkmKF5KEu1oh0VdrgfrVpGF7ejZ0hJ91ihahJSXcYcaBE+P4/c3WmK
	oywEZ32XVAplFUV4pADIMNi4upLkfwNJStPvqKXboJQ6qhvUz+uBYKb5a4POhHu5
	B5EGh7xOQuh1T1Oh3AUJs6HvDbJW41q0ogRIBncKP7X0H4reipCo2sxywuuhdW81
	vwHTMKiF8WmR3PdGty1/XNzgdkZYj9ZmFakWT+fVnuVd43TRiMXzKY+kDcq0GZMx
	P0k8FVmv40pSyzvM8mmR/uD6TN6WHKbq5BseRXbbhsYS31nY7s+Eg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmwnff-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:44:45 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nGN12484763;
	Fri, 18 Dec 2026 04:44:44 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmhp92s3f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:44:44 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI4ihWU29164284
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 04:44:43 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C8AE758058;
	Fri, 18 Dec 2026 04:44:43 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 25F6658057;
	Fri, 18 Dec 2026 04:44:28 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.0.180])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 04:44:27 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v4 3/5] powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
Date: Fri, 18 Dec 2026 10:12:05 +0530
Message-ID: <20261218044203.685330-10-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218044203.685330-7-srikar@linux.ibm.com>
References: <20261218044203.685330-7-srikar@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b24ba3d cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=2n5dDPApPDeGetuoejMA:9
X-Proofpoint-ORIG-GUID: jjAbZ9QnPs4t0H_wEWDAMaTBihTJgS-2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX6XcquupvB4Zh
 rXVH0iDdLpI4bdwvAQAhoRKFwvzIHlvW7vqx8sYzEYcaeEqb96t2kTeX890ka4vjlxxDRujFaK9
 N9bH571GZJIYNh7ATmEIooyM24vmAvc=
X-Proofpoint-GUID: CO539dis_gr0Tb4xxRw-RMDJVHnZK3Vu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX7qPp9NonZ0o0
 OpWGtd782I3XtDyr3eZhBybbAiciLONHUPRUkvFWvP++6jgI2dCcxSMnsJ9xmz02suqE9w+Qrjy
 ieT8lPFb10EV4xOep2X4+Q5m3UU+ntIOMUoc7YxuAlMuNfNq1FFTMttr1+wlQHQQ2x9X8FTGeZc
 DYUi1JSlsQFRvuKKHClNDkJ1g//z/0cZqgKhMwY+gDTyEyASiWNf/2AQ1nr5YyYT8N6maL270NJ
 UjVVrobrBOv0znMSH4FzU8kG/V8f1w3LIYd1sXs8tm+W+YuTJN5YCvH0p9LHig7W62zu7U8yhZ3
 W6zodLPCP6Be561swLxr2jBL9A0E+L5X53Iec1PKmEIWn2toX5ucOW8OWhPHsh8m2d/Rbnu4k3O
 lk6qHHmUiJKbvt4Vdk1aPL97GCKNzrjLtVdPWGZINOq9kpcEabv5jhOx7I3Dk0XeK7Cyw3VDPUS
 1NbAaPoNetNuyxQxTRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180017
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Logical CPU online/offline events do not alter /cpus entries in the
device tree; FDT /cpus nodes only change when CPU cores are added to or
removed from the partition via DLPAR.

Invoke crash_update_hotplug() from pseries_add_processor() and
pseries_remove_processor() so the crash FDT is updated only when CPU
cores are actually added to or removed from the partition.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index c4f7348aa035..2970db5de713 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -24,10 +24,12 @@
 #include <linux/cpu.h>
 #include <linux/of.h>
 #include <linux/slab.h>
+#include <linux/kexec.h>
 #include <asm/prom.h>
 #include <asm/rtas.h>
 #include <asm/firmware.h>
 #include <asm/machdep.h>
+#include <asm/kexec.h>
 #include <asm/vdso_datapage.h>
 #include <asm/xics.h>
 #include <asm/xive.h>
@@ -217,6 +219,7 @@ static int pseries_add_processor(struct device_node *np)
 	int rc = 0;
 	cpumask_var_t cpu_mask;
 	const __be32 *intserv;
+	struct ppc_crash_fdt_arg arg = { .dn = np, .add = true };
 
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -283,6 +286,9 @@ static int pseries_add_processor(struct device_node *np)
 	}
 
 out:
+	if (!rc)
+		crash_update_hotplug(ppc_crash_update_fdt, &arg);
+
 	cpu_maps_update_done();
 	free_cpumask_var(cpu_mask);
 	return rc;
@@ -299,6 +305,7 @@ static void pseries_remove_processor(struct device_node *np)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	struct ppc_crash_fdt_arg arg = { .dn = np, .add = false };
 
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -322,6 +329,8 @@ static void pseries_remove_processor(struct device_node *np)
 			printk(KERN_WARNING "Could not find cpu to remove "
 			       "with physical id 0x%x\n", thread);
 	}
+	crash_update_hotplug(ppc_crash_update_fdt, &arg);
+
 	cpu_maps_update_done();
 }
 
-- 
2.52.0


