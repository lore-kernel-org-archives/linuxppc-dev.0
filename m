Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2B4606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 25 Dec 2026 09:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IYgpB1sq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jwg0k5nySz2ySS;
	Fri, 25 Dec 2026 20:09:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798189782;
	cv=none; b=DXG8HoJKY9796YOn2Y0Ntpamz2dzUb43A6tEduAdybIYBh0F0xaqvuS2rg6C0EKNTxKOt8fY6Smrm5VgAkdJRP3ed+iqmVbedTBbXPRnM07sjQmlpP5xTUBRzIp/uixW37sxxGksZb9G8ft0Fx+ryxQ/GHQ5UUo8LUlTQ1bRt0w1fnyVs1R/r+APGWh9IEMhIzEArtWEO2dNx7JZNd+f+wlRXuSj2XKaNqzX1WqDUAIaGOoIJM33sYHBG8iVM9ClKFdJGb1kintlEpOdbEiy1jMzjF+TEtKyMK/UuEXyXoU61w+aHCRbUT8VvAJTJrU1CFFkSNdCkF9JGz4DZHdZ4A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798189782; c=relaxed/relaxed;
	bh=urHbJ3atde3fMHPbndkRzgsSe7TOGIGW6pYJ31Dxwvg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=kYTfJgYNEaAoazjxXodnu3V4J6LSw6DCQZe9tWDNlId7QdFGd+KljXUReBsWn7+9dhpZuNOrap8pXf+0v4GNHcRX5zufW2PmxAOivP2UN+Zs5jSbAw04wKtesysfV+rnDu/n5XM15eJMVZgCBas6OSLr8iIvdvfuB+5T7fd4joBStyDo2LAd5lIPJyoq/4cRTiuSM2UJKXmVyYTo1Xwe84AAUyZuS3xS/Vx1+aBMfEd6UmtTNQn05q0YQjheY91QjqOFy+oew+OvvjcrJ15mhD5Ihfv2oBri4OkMostE7TNFYAF7Q8C27XtPTa6+8lUMEd3J0gsTysiQlTqK1jKZUw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IYgpB1sq; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IYgpB1sq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jwg0j4cFgz2ySH
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 25 Dec 2026 20:09:41 +1100 (AEDT)
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP8UKk6553024;
	Fri, 25 Dec 2026 09:09:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=urHbJ3atde3fMHPbndkRzgsSe7TOGIGW6pYJ31Dxw
	vg=; b=IYgpB1sqbSGpHhMg3yOYFkIB3MnIrqN3QOxxzqIPPRnT4fY5qvA3b7S9A
	Ksl469mc0sFwaQmcfoctJv3ns1IamJoh1vWdLqmPGTORHs3FBhyYQWYiKJmdpzpq
	vqXIB4Mg9SPCLd7HUF038hg7hh+J4Kjtq7GVw/zbegAV4A52Wa5xVmcuPW4SpTkF
	mY6+W6myhZmCnZTYwyy2EXQ59S3Oe8OZRM3KkCRyKMpFi6i2ZcVWKBgy3nPggHdb
	P/L4lQwcWNCq9GhxlRJJmcgdyF3xr1JukamzvQPOVON2zUSq18QzENyZVi8COo/0
	JyscO1amvsRx2xMp/6V8tY7CdxMNA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmks412-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 09:09:29 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP84oub1977230;
	Fri, 25 Dec 2026 09:09:28 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4js4r5jt2m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 09:09:28 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BP99Rb965339658
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 25 Dec 2026 09:09:27 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1037A58062;
	Fri, 25 Dec 2026 09:09:27 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6F0DE5805E;
	Fri, 25 Dec 2026 09:09:22 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.87.153.152])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 25 Dec 2026 09:09:22 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>, Nysal Jan <nysal@linux.ibm.com>,
        Haren Myneni <haren@linux.ibm.com>, Samir Mulani <samir@linux.ibm.com>
Subject: [PATCH v3] pseries/hotplug: Improve CPU lookup during DLPAR operations
Date: Fri, 25 Dec 2026 14:39:14 +0530
Message-ID: <20261225090913.145146-2-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-GUID: Fr1r_8JMYcXQB_C9YxIDwEIpJGSoOiFZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNSBTYWx0ZWRfX7kTWSDlqe/kV
 obybuxIB1Y9W4JPKcxQTz8sMSVNSp6VUNZ0Wyv8gr9DfdQKCF+4wlIeYm2NNnGNwI+7uyrT9BPt
 EM4/kBNPuKThbSPwXhaY94jXWHDegBo=
X-Proofpoint-ORIG-GUID: jrlmERrnHjAmzFcokjEhbZC8ADFG1ISp
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2e32c9 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=pbWkTwT_rW4pqxI2ma4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNSBTYWx0ZWRfX7ahNZkMtmci0
 rhI9cgC3u4L/osaWcpXUBice04WLwjGjbJ+GdHThc9MB8yDcuhua5cYgQKs5/Guam9UKSdy3UNT
 3mHrKP3I2MxIaa72HSYOfjMBSXeizA5yqQQo47vfzSIghgGlktTi7XWSATKhz7HZ1GQL8CbTVGk
 F0org0CkK2mK2KqxBlrxDG2t8GXpPaRm0LpEF/YpJxPYkaoI9Qujwto0CealUeAD7g6tgmgk+mc
 Z1gVFhnZHeM89zy4V/9i5h+zYheOuZ/wpZ63wAExQR/q1qoCITiD7qOq+aTV35Bls9MRqT6wr4w
 BnkdXhryn1zpGEjbNgKDrQ0GcShE/IVIkJi9Q6nu+UZwi5h6hbHntOKMu/97BRqUFnqp6g83vC0
 EpMblH1fQKF68aRmmwZ2Dwad9j1GGzVaGdQEFZU6W7P7WOpfrnNzq+xC9o9+WBvG8zkn1UIb/1n
 rwpQ4RzngZScujVTKlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250035
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In pseries DLPAR CPU add and remove paths, finds the logical CPU
corresponding to each interrupt server by walking cpu_present_mask.
Currently, the lookup starts from the beginning of the mask for every
thread.

Avoid repeatedly searching from the beginning of cpu_present_mask.
Remember the previously matched CPU and use it as the starting point
for the next lookup. Use for_each_cpu_wrap() so that the entire
cpu_present_mask is still searched if necessary.

This reduces repeated traversal of cpu_present_mask while preserving
the existing lookup semantics.

Also add few changes to maintain consistency like pr_warn instead of
printk, check for nr_cpu_ids instead of num_possible_cpus()

Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
Changes since v2:
- pseries_add_processor() doesn't return -EINVAL if property is not
  available. (Sashiko/Samir)

Changes since v1 to v2:
- pseries_add_processor() now returns -EINVAL if property is not
  available or or not enough length. (Shrikanth)
- Use pr_warn instead of printk for consistency (Shrikanth)
- Checks with nr_cpu_ids instead of num_possible_cpus() (Shrikanth)

v2: https://lkml.kernel.org/r/20261219023909.859278-2-srikar@linux.ibm.com
v1: http://lore.kernel.org/all/20261218054322.698886-2-srikar@linux.ibm.com

 arch/powerpc/platforms/pseries/hotplug-cpu.c | 21 +++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index dac2332eec71..8e2513f1df6b 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -304,6 +304,7 @@ static void pseries_remove_processor(struct device_node *np)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	int start_cpu = 0;
 
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -314,9 +315,11 @@ static void pseries_remove_processor(struct device_node *np)
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
 		thread = be32_to_cpu(intserv[i]);
-		for_each_present_cpu(cpu) {
+		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
 			if (get_hard_smp_processor_id(cpu) != thread)
 				continue;
+
+			start_cpu = cpu + 1;
 			BUG_ON(cpu_online(cpu));
 			set_cpu_present(cpu, false);
 			set_hard_smp_processor_id(cpu, -1);
@@ -324,7 +327,7 @@ static void pseries_remove_processor(struct device_node *np)
 			break;
 		}
 		if (cpu >= nr_cpu_ids)
-			printk(KERN_WARNING "Could not find cpu to remove "
+			pr_warn("Could not find cpu to remove "
 			       "with physical id 0x%x\n", thread);
 	}
 	cpu_maps_update_done();
@@ -337,6 +340,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	int start_cpu = 0;
 
 	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -347,10 +351,11 @@ static int dlpar_offline_cpu(struct device_node *dn)
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
 		thread = be32_to_cpu(intserv[i]);
-		for_each_present_cpu(cpu) {
+		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
 			if (get_hard_smp_processor_id(cpu) != thread)
 				continue;
 
+			start_cpu = cpu + 1;
 			if (!cpu_online(cpu))
 				break;
 
@@ -374,7 +379,7 @@ static int dlpar_offline_cpu(struct device_node *dn)
 			cpu_maps_update_begin();
 			break;
 		}
-		if (cpu == num_possible_cpus()) {
+		if (cpu >= nr_cpu_ids) {
 			pr_warn("Could not find cpu to offline with physical id 0x%x\n",
 				thread);
 		}
@@ -393,6 +398,7 @@ static int dlpar_online_cpu(struct device_node *dn)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	int start_cpu = 0;
 
 	intserv = of_get_property(dn, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -403,10 +409,11 @@ static int dlpar_online_cpu(struct device_node *dn)
 	cpu_maps_update_begin();
 	for (i = 0; i < nthreads; i++) {
 		thread = be32_to_cpu(intserv[i]);
-		for_each_present_cpu(cpu) {
+		for_each_cpu_wrap(cpu, cpu_present_mask, start_cpu) {
 			if (get_hard_smp_processor_id(cpu) != thread)
 				continue;
 
+			start_cpu = cpu + 1;
 			if (!topology_is_primary_thread(cpu)) {
 				if (cpu_smt_control != CPU_SMT_ENABLED)
 					break;
@@ -424,8 +431,8 @@ static int dlpar_online_cpu(struct device_node *dn)
 
 			break;
 		}
-		if (cpu == num_possible_cpus())
-			printk(KERN_WARNING "Could not find cpu to online "
+		if (cpu >= nr_cpu_ids)
+			pr_warn("Could not find cpu to online "
 			       "with physical id 0x%x\n", thread);
 	}
 	cpu_maps_update_done();
-- 
2.52.0


