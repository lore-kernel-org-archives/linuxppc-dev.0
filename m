Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB82606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 06:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=p0GGr7en
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk8CK2RBhz2yR1;
	Tue, 08 Dec 2026 17:27:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796711245;
	cv=none; b=KESIZ3eSY1Y75OfN5/XxzfPOqP5vtqbVg41qlatOWOi/HAFYcRLqlQQPPJcWgKsyXCjgLQgoGvq+FMSPPMHid6gVmDdRooh9EAEHnSLy7AtvLba2UgTJ6plLnbEi4E/VxbCha3i1Bwsyt5NHAzcuJ31LyARVcsotKbQHhqSHiRA1S7xWYxMinFjzSYOsgX4R5SKQUVgmK9m8grXYq2Tlc/1WrGreWXsKU6AWj6iJH90Rt/s6HVHR0AhhtApi+GQX8xJAyPbJARwUmHgnNad4jXYZqgz3W28SFL8eyjQUbafTQLBcBNAZHrpu41nHSqqxyEoljA6ffxAz7ycVKUVJ9A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796711245; c=relaxed/relaxed;
	bh=TrwjEWJQSq6Wo7afQYeREUtwdbVKVExih6FMrEtkPl4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FVAtXdxoHwUdkoIkG2EMuVLft0wzW5k9AjSzUdKI6QT/gvyFEDhFZWvYMp2IKvJ5WGgF+Qr0erhVHtQ/1xG3VMGXiSprH9jGDnM21FV0di2m+of6B0Yuu1c5MpYJaJ21nTbD1WhC4LkZlypWr7xgIAokpkU3tau/NkE0uFFNJABIdUth5SfzeyIdTWj2SYvhvfWU8oRUejVfRYrf/IbYmQ4lJ0M1V2E3abyG6ctc2E4AYcBHZVXj8q9f384tnnL1mxRY7YZov5UI+vRZuyw1Dh1P1eOW6vPaXO9uJmW9rYG6O2yaeOCRq4f8WJcej8D4tT7OX9YhTnvo6zIaiQu88g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=p0GGr7en; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=p0GGr7en;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk8CJ3Y0fz2yl0
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 17:27:24 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JV70s1749868;
	Tue, 8 Dec 2026 06:27:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=TrwjEWJQSq6Wo7afQ
	YeREUtwdbVKVExih6FMrEtkPl4=; b=p0GGr7eny92RItD97IOpH/GECkPFbFMTA
	9g5Wqp0W85//dZSa8kd1t7YSCWW/DpFCTDQMtSCAcMwvsaUMfmJ605ZBTkPjpyx5
	53RVw32PaT3bHYgA89dV1yBf7E5dcftfukfOg0d2DbiuBIPhkbxUwcUR5VGbvj3t
	4kGb7upzK4fA3TeVP2ptCUmS+KYqv99bXYZkVC992b5KjMZCy9dvJ78ReLrPpMFr
	NmBl/ozUsX9q3/65n8zKBHzZlH9+mz+hoOe6VQq+uVWoAGyM6dkRJfyrBnMJRHhq
	rX74PghbSHldaukJdKODFKFZgoJWSgq0ffJULmb1uKeNk7DWd/gjw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7hy03-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:27:04 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B831so52272483;
	Tue, 8 Dec 2026 06:27:03 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavsc65-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:27:03 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B86Q9cC31064588
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 06:26:09 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 58B475805E;
	Tue,  8 Dec 2026 06:27:02 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1B3C15805A;
	Tue,  8 Dec 2026 06:26:58 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.76.189])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 06:26:57 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH 4/5] powerpc/crash: Remove obsolete update_crash_fdt()
Date: Tue,  8 Dec 2026 11:55:26 +0530
Message-ID: <20261208062522.536576-11-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208062522.536576-7-srikar@linux.ibm.com>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfXz1g13FVtloj6
 vS/XHc7+G17Qtce+HJE/LEdZIHrc0rTQcU1/zOqPYzeRbHQ8JnnbMbOIUj7rdyYiiQFYYKf8BJB
 bhwMkDa9FlqiFI6t6lgO8xwYaEvc6L/SGK4fhUUKVGtEgpX0qDSg+OiF3KmvtJNZfXJLPVIOuYj
 g9Wr3Sr2QBlVr0dTHY8goHn/HCvfKr8173X10v3s2Aoj/K/Qma2e2QtAiTRO6TlnIA8JrUUGxqR
 qNIKhEEzscQCjuMxdEUm0ZYycwxQcOkE8iTQHr2OIY4W2OHkwadEuzM9oAqT3DdpwqFkbbwcdHs
 YTQPXjHNNKYjajF9Va15eCuBqrT0hJ2g6chCKWDHcNGJXevcA8xysRdn0X8A4IPRW+fZHgchRp1
 zOPcorKHjQCskogOKr1bAGEwWphis5WEDcssS7fjUFTeAf0JptHVoFzxguLBGCA9e1+dviJ1RE4
 JQBSThxLHcOcKEWD2Dg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfXwm40pwitklY6
 QFW2IEPCPdIlqYrE6x4fGv5X3gb3GGZsAbAdGoBfJXKfdwH98erelHBXs/1J4CvTsB7g1ydx5Nb
 08m9MCKkueFullU266CFcsZm15CV854=
X-Proofpoint-GUID: lk--xkblpLNikNXX7LOJTmV9TxWERbDk
X-Proofpoint-ORIG-GUID: MRq2bMXspMb0yFnDmrR7yph3mTpJkbLw
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b17a338 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=UiIhwAt2Cc2f1gSrlzkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080022
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CPU online/offline transitions (which trigger KEXEC_CRASH_HP_ADD_CPU and
KEXEC_CRASH_HP_REMOVE_CPU in arch_crash_handle_hotplug_event()) do not
change the set of CPU nodes present in the device tree. FDT /cpus
entries only change when CPU cores are added to or removed from the
partition via DLPAR.

Now that crash FDT CPU node additions and removals are handled directly
during DLPAR CPU hotplug via crash_update_fdt(), remove the obsolete
update_crash_fdt() and get_fdt_index() helpers from crash.c and skip
CPU hotplug events in arch_crash_handle_hotplug_event().

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/kexec/crash.c | 77 ++++----------------------------------
 1 file changed, 8 insertions(+), 69 deletions(-)

diff --git a/arch/powerpc/kexec/crash.c b/arch/powerpc/kexec/crash.c
index 775895f31037..c965cbc61937 100644
--- a/arch/powerpc/kexec/crash.c
+++ b/arch/powerpc/kexec/crash.c
@@ -16,7 +16,6 @@
 #include <linux/delay.h>
 #include <linux/irq.h>
 #include <linux/types.h>
-#include <linux/libfdt.h>
 #include <linux/memory.h>
 
 #include <asm/processor.h>
@@ -555,63 +554,6 @@ static void update_crash_elfcorehdr(struct kimage *image, struct memory_notify *
 	kvfree(elfbuf);
 }
 
-/**
- * get_fdt_index - Loop through the kexec segment array and find
- *		   the index of the FDT segment.
- * @image: a pointer to kexec_crash_image
- *
- * Returns the index of FDT segment in the kexec segment array
- * if found; otherwise -1.
- */
-static int get_fdt_index(struct kimage *image)
-{
-	void *ptr;
-	unsigned long mem;
-	int i, fdt_index = -1;
-
-	/* Find the FDT segment index in kexec segment array. */
-	for (i = 0; i < image->nr_segments; i++) {
-		mem = image->segment[i].mem;
-		ptr = __va(mem);
-
-		if (ptr && fdt_magic(ptr) == FDT_MAGIC) {
-			fdt_index = i;
-			break;
-		}
-	}
-
-	return fdt_index;
-}
-
-/**
- * update_crash_fdt - updates the cpus node of the crash FDT.
- *
- * @image: a pointer to kexec_crash_image
- */
-static void update_crash_fdt(struct kimage *image)
-{
-	void *fdt;
-	int fdt_index;
-
-	fdt_index = get_fdt_index(image);
-	if (fdt_index < 0) {
-		pr_err("Unable to locate FDT segment.\n");
-		return;
-	}
-
-	fdt = __va((void *)image->segment[fdt_index].mem);
-
-	/* Temporarily invalidate the crash image while it is replaced */
-	xchg(&kexec_crash_image, NULL);
-
-	/* update FDT to reflect changes in CPU resources */
-	if (update_cpus_node(fdt))
-		pr_err("Failed to update crash FDT");
-
-	/* The crash image is now valid once again */
-	xchg(&kexec_crash_image, image);
-}
-
 int arch_crash_hotplug_support(struct kimage *image, unsigned long kexec_flags)
 {
 #ifdef CONFIG_KEXEC_FILE
@@ -622,16 +564,12 @@ int arch_crash_hotplug_support(struct kimage *image, unsigned long kexec_flags)
 }
 
 /**
- * arch_crash_handle_hotplug_event - Handle crash CPU/Memory hotplug events to update the
+ * arch_crash_handle_hotplug_event - Handle crash Memory hotplug events to update the
  *				     necessary kexec segments based on the hotplug event.
  * @image: a pointer to kexec_crash_image
- * @arg: struct memory_notify handler for memory hotplug case and NULL for CPU hotplug case.
+ * @arg: struct memory_notify handler for memory hotplug.
  *
- * Update the kdump image based on the type of hotplug event, represented by image->hp_action.
- * CPU add: Update the FDT segment to include the newly added CPU.
- * CPU remove: No action is needed, with the assumption that it's okay to have offline CPUs
- *	       part of the FDT.
- * Memory add/remove: No action is taken as this is not yet supported.
+ * Update the kdump image.
  */
 void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 {
@@ -639,11 +577,12 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 
 	switch (image->hp_action) {
 	case KEXEC_CRASH_HP_REMOVE_CPU:
-		return;
-
 	case KEXEC_CRASH_HP_ADD_CPU:
-		update_crash_fdt(image);
-		break;
+		/*
+		 * /cpus device-tree nodes only change via DLPAR, which is
+		 * handled directly by crash_update_fdt().
+		 */
+		return;
 
 	case KEXEC_CRASH_HP_REMOVE_MEMORY:
 	case KEXEC_CRASH_HP_ADD_MEMORY:
-- 
2.52.0


