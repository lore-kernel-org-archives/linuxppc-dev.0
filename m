Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C58606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 01:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=P6l3E+CM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx52h4bGnz3bbm;
	Sat, 26 Dec 2026 12:42:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798249372;
	cv=none; b=f6Fcc+lKsTCsDrxBWxH6gIAND7vCfhtUcgS6Lo9nARb6zs2upO4dgj53ofR4lkypzELHBaDkFrW8eMonUPdEZYcIL0lEfLfgoxdx9hCewg+9+vb0jkxbHvIb6KCiUO2GJJEA3WWp+lulinpjycXuuiduqO6wH+k3FsqccL3S8yH0fvBbCiACGOzRFsmZfAn8Z4RrCa6O9FZzaCp2NpZxYOFEHT9Ujecnc3P6V8TpKwbEOhWkUsShV/y6kl273/OEc7gOZ6iBoySBGcQ8b2Noe469HDmHFnnx+mULlnVdcs/xqXe+qcQoIfl50trwWl1X5SbOfp/DhsH11pQo4HebUA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798249372; c=relaxed/relaxed;
	bh=KU2a7Cn7MNgFZc6koEaqlPavPgCdK3FFXghJhWrCzyE=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=jWrDv/syUhVajSLyTJbTeZpTUvJ+7ebYflCutaBnxENj4/Dl4SxjCEkvyVEdFxz7am/gNusbiRkiiVLu06W5EvWlhyxCNBHRQl7XlKaVv9ToolXcMdgVN/z+N7XWazareHJZa0zmNB8PtDCKJmoaktKIvvD0iCLUoo15SogRKr2XY9sfIKbruIsUCXSYOKc1GCyQUgg08v/BGsnBmeFR8HcmnxiLuY0mcqEeQBQ+QQiCSnIW1Fuhj7POH8uBCxHYNonjLt8g4dKfuH0ZOKqEr6yWAobv0mf12oKReznbmO7bKC4PzzmQUrQc5SAZ4fCpN8CnklxPKhc1xthSA4Gg1w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=P6l3E+CM; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=P6l3E+CM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx52g6DRdz2yS4
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 12:42:51 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ0Njq12424168;
	Sat, 26 Dec 2026 01:42:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=KU2a7Cn7MNgFZc6ko
	EaqlPavPgCdK3FFXghJhWrCzyE=; b=P6l3E+CMDts771wkena3Z6hIG9UqoV6j3
	/Oi1PdVB0PAAS+ljLYBZHhwCjl8wapYorgHNwRGhXHTh/0e9zqT0W00dieDCE0hQ
	/roHuyhEmQ6PTunvEJNa5WgO76v89ASAWIf7X123KNhmdgrBRs0KP4PoM0mq4tHQ
	dQr6IpU/H/l3FziQ8TgNFbVqir/131gjWWtoJAqdkzSvwyCHnHIiVbls0KBdo+yR
	6SoaXT+71je+ofbaNc+EStfHO0f+ElrOZjImfy/C22cX7VIKwCMfwjTesIY6iREB
	aTPDHbei0Mwr/OdWR4KQDXPVY5l2XJs5ZyBU/7UiCYqufQz7vJEAg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt30hg4qn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:36 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnJ521832949;
	Sat, 26 Dec 2026 01:42:36 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jskrh2j6k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:36 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ1gZRw26739398
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 01:42:35 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D8A165806E;
	Sat, 26 Dec 2026 01:42:34 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6E9BE5806A;
	Sat, 26 Dec 2026 01:42:28 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 01:42:28 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Hari Bathini <hbathini@linux.ibm.com>, kexec@lists.infradead.org,
        Samir M <samir@linux.ibm.com>
Subject: [PATCH v5 3/5] powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
Date: Sat, 26 Dec 2026 07:11:02 +0530
Message-ID: <20261226014100.240260-10-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226014100.240260-7-srikar@linux.ibm.com>
References: <20261226014100.240260-7-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfX9GY9meb6Wk5z
 EQCSuCU32MREOu7ANJoCNVPcqMfAoaL3LvcOmEoLMXGR8QiQJMX+9VxRcG2TtJhQYfA7dC2c7Tj
 pFsy1Jq2h4C6gzmzcbd6bSCXmb/ochQ=
X-Proofpoint-GUID: R-dKbo-N4nuEJtMovZi3BcUFpO2XRw3V
X-Proofpoint-ORIG-GUID: FO0v-hEUTEeyDZt3DYFbrPMvU0MlmDRB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfX2IVeKXyNh8ob
 lWN1EHu+bWGuvTNPKGd7KK+0P6ggGHAmEFG9KB28M4V5O7qo3K1M0uS2fBvSgWV8ZUTADA8uuQx
 U7YTlX0JC5+1PLG5HQARlUZ5XkBD8mc3FyHJReMcV4/e1NdnZhWOug8MaoxO9Q3rxmcupNunyQg
 G51fv9MIlTVHkcQnrb2Zf4PL51hxlP0OZdvpJHnU5gjiSKpxAnXR+qEf3JTv1YbJVGmwL4T8g2f
 PvbSLB5TqREe08UAywd1cDVyFnu5YdKbwpB0fVCe5eeUDuuaFAnhhy8ERpZXULm6sQUTmSi0f/7
 ZsXVxDexL31Inf4eA5u/1nlWYyB8FvJlkSTttxFvQnnuMOQAO2qEXllWsytsrD98XgQ3OQ01R+i
 A16A4I25JHw5+gXsw07sotlasoziD/GA6A3OjrK3ITcS5zyh32vAVNBvpgMiiMTcgqot15lldG1
 y4A7mzxZ6V15A5NjLNA==
X-Authority-Analysis: v=2.4 cv=ScFi5fRu c=1 sm=1 tr=0 ts=6b2f1b8d cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=2n5dDPApPDeGetuoejMA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260005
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

Crash FDT updates are best-effort. If the kexec lock remains unavailable
after bounded retries, the update is skipped rather than indefinitely
stalling DLPAR. Updating the crash image without acquiring the lock
risks corruption, while skipping the update may leave
architecture-specific information stale. Full reconciliation of skipped
updates is deferred to a follow-up change.

Tested-by: Samir M <samir@linux.ibm.com>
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


