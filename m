Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA864606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 13:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XiEa1HAo
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtx5r1nd7z3bgq;
	Wed, 23 Dec 2026 00:38:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797946688;
	cv=none; b=juJShyBbJiTBiZpbprUA0jGXSgkxVSO5H+40zIihHgU7Q0SsGEpPbJ+m+5vfZpk7QUlCVxt+nK9BKk58h5Kl0pK2SgdZqpogROp+DtbOxEr5JxMCts39zMnu62ptdzvX9ZAmDWnQjUCq9K15hr9Wh/D0T08IVSxnpk6/BuFw09cA5ssC3AMsisbPoCVO7Cjt8lyQ1IscQFkEtPUTl5g+S+amgLFgALgve6MQW4+0Ooysojl0We5/KvmvMvzSVd85xyW05QGYVqIOBrsJFn87jenUw7iPmIdXagsjCsffE1O9C5gwJGbBqx1TYabsvh9nMoYQzJWFG72ErAe5EXccXA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797946688; c=relaxed/relaxed;
	bh=ig3OE4X1qMvq2o8fl7+LyITToFGPyIftQmEqN1WULU4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=D+CYUNmLgnK1CKPPh++aZfDLUeFL53g8ti+xoMdLsDGlxP0rr+IeEI6msNIi/Zo7IS0ePGpxs7MOlzUODraCjn/UPprbrS6PstFCN4dD2ag0ncdKooXPq2LyxntO1ZrgOuWu8B7PxglCMDNEeT7r6hq+sOPaSsYUiE4xdzQzUhJAg205VDoQk7lS9rn8RFOOkHJ7sA98MuZ5eIhsddPhU/62hI8+Q9F4ZPRGpzztzL7sXh2D6VL7ccuQdSB+Gl5/bwyMFYfoW7kYD5StYGPLYQQd6dyMB05d8sqISt32odHMDTKmGjgOAaWCGHineflVpeYwMnHUt+XkY2RBbMIx1g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XiEa1HAo; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XiEa1HAo;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=sshegde@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtx5q3Vcdz3cC9
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 00:38:07 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXoqh653885;
	Tue, 22 Dec 2026 13:37:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=ig3OE4X1qMvq2o8fl
	7+LyITToFGPyIftQmEqN1WULU4=; b=XiEa1HAod8DAbEsLsCBWg8Pj/tydurqJL
	bzRc6fHyYZuk7nqxoj6PehbUYOz0T1IhdxjA26VviBvlguGDlOeWIAe+gZjNdNu+
	lXbiqN41BCsfFZpfaXcYtG7p9iazJQQ+6OVN7HWuZfr6n1F8MOn/hCYS4DIYSlP+
	ZIgMUISDzkTCU0n5nlJbALMtaWrDWNAx0ye+fO9H5/PY7x55+rdDC6i/b/R6sMbG
	Me0akA4fhR09Mz9bKrSnQ/KuCE9RONM3gmie+mO8YeHZAV+aKONlGS6G7uCmgR/G
	YDKFDTIhMg/rz7XVynCOck0LogABy+Em1iAtkkJHAIdqPjiV4Pylg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2ueu94j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:56 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDYPl93904270;
	Tue, 22 Dec 2026 13:37:55 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6fg0qr3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 13:37:55 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMDbsNr21561976
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 13:37:54 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A27A05803F;
	Tue, 22 Dec 2026 13:37:54 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9D75D5805A;
	Tue, 22 Dec 2026 13:37:51 +0000 (GMT)
Received: from li-7bb28a4c-2dab-11b2-a85c-887b5c60d769.ibm.com.com (unknown [9.39.20.174])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 13:37:51 +0000 (GMT)
From: Shrikanth Hegde <sshegde@linux.ibm.com>
To: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org
Cc: sshegde@linux.ibm.com, christophe.leroy@csgroup.eu,
        linux-kernel@vger.kernel.org, ritesh.list@gmail.com, npiggin@gmail.com,
        mpe@ellerman.id.au
Subject: [PATCH 06/11] powernv: Remove redundant CONFIG_SMP checks
Date: Tue, 22 Dec 2026 19:07:21 +0530
Message-ID: <20261222133726.206675-7-sshegde@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222133726.206675-1-sshegde@linux.ibm.com>
References: <20261222133726.206675-1-sshegde@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX5wTwVA2T/7SO
 mgy9iGLWwh+GcBqeA62gs4BszNd/xgiIm/LXcG4ejCvs15Xwq2codtjuxwlwt7k6eoH1S5RZzE4
 7vD87CNHnfD9pVBmL8632/lekDpsNMwYEDt3pJreEOhSas8ZJ2v58L+Q7GwVhTzU+1NiWeK67cD
 c9lUQS3x0QKcHGh2cvPtGPyKA39QZ5rmH/oczViUA4ATL3k5z8tbz7xHJEiD3RDnMwgsKR4NL+b
 /a+5rtsNKnP3b9XpWiZRgYUF035QLY8AfcEz4OPYd33BFcrJm9ZjFFZHi1znEK8xMOWrHPCYweu
 wXYGdJIi1nLljCA6I8f4bHoMfNSdjKK/j1lIfabQu+9EAjz1BRhvC1Kh6SwNXb4mSc3MOj/26Vi
 AaPIrl0S8AM2wDwnny5TKIjwXjcrP7YsfYY9jfkKL7z/B0TMs1ruN5rhjXCsqtkjA5QgnIhoqOn
 KthmttMSi9eXFEk9jYQ==
X-Proofpoint-ORIG-GUID: rslcS3TfqLh8_XxvtWlEUS85fMMkah-c
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2a7d34 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=6X918_mC2PYiGIhGdiMA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfXyxkCw2YVrHLy
 ggVp4fOY8unlUSoLZKG4xV0fl1fjkUHgPgmIg87JwpFYSsWFJ1uiJpSHa90Dn6kO8aseE95V1e+
 TPS4zTwxoA93nWkaUWo5d+xS3fwM+FM=
X-Proofpoint-GUID: mxgAK0oVcl8LLJ5EdRiMqwWYvs1Gx5Ba
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PPC_POWERNV unconditionally selects FORCE_SMP, which in turn selects
SMP. Therefore, CONFIG_SMP is always enabled when PowerNV is built.

Remove the redundant CONFIG_SMP checks from the PowerNV Makefile
and headers, and build the SMP and subcore objects unconditionally.

Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
---
 arch/powerpc/platforms/powernv/Makefile  | 3 +--
 arch/powerpc/platforms/powernv/powernv.h | 5 -----
 arch/powerpc/platforms/powernv/subcore.h | 4 ----
 3 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/Makefile b/arch/powerpc/platforms/powernv/Makefile
index 834a56122aaa..e678444d29b9 100644
--- a/arch/powerpc/platforms/powernv/Makefile
+++ b/arch/powerpc/platforms/powernv/Makefile
@@ -15,9 +15,8 @@ obj-y			+= idle.o opal-rtc.o opal-nvram.o opal-lpc.o opal-flash.o
 obj-y			+= rng.o opal-elog.o opal-dump.o opal-sysparam.o opal-sensor.o
 obj-y			+= opal-msglog.o opal-hmi.o opal-power.o opal-irqchip.o
 obj-y			+= opal-kmsg.o opal-powercap.o opal-psr.o opal-sensor-groups.o
-obj-y			+= ultravisor.o
+obj-y			+= ultravisor.o smp.o subcore.o subcore-asm.o
 
-obj-$(CONFIG_SMP)	+= smp.o subcore.o subcore-asm.o
 obj-$(CONFIG_FA_DUMP)	+= opal-fadump.o
 obj-$(CONFIG_PRESERVE_FA_DUMP)	+= opal-fadump.o
 obj-$(CONFIG_OPAL_CORE)	+= opal-core.o
diff --git a/arch/powerpc/platforms/powernv/powernv.h b/arch/powerpc/platforms/powernv/powernv.h
index 866efdc103fd..ca9dd208ef0f 100644
--- a/arch/powerpc/platforms/powernv/powernv.h
+++ b/arch/powerpc/platforms/powernv/powernv.h
@@ -9,12 +9,7 @@
  */
 #include <asm/powernv.h>
 
-#ifdef CONFIG_SMP
 extern void pnv_smp_init(void);
-#else
-static inline void pnv_smp_init(void) { }
-#endif
-
 extern void pnv_platform_error_reboot(struct pt_regs *regs, const char *msg) __noreturn;
 
 struct pci_dev;
diff --git a/arch/powerpc/platforms/powernv/subcore.h b/arch/powerpc/platforms/powernv/subcore.h
index 413fd85d9bc2..bb6c22535453 100644
--- a/arch/powerpc/platforms/powernv/subcore.h
+++ b/arch/powerpc/platforms/powernv/subcore.h
@@ -11,11 +11,7 @@
 
 #ifndef __ASSEMBLER__
 
-#ifdef CONFIG_SMP
 void split_core_secondary_loop(u8 *state);
 extern void update_subcore_sibling_mask(void);
-#else
-static inline void update_subcore_sibling_mask(void) { }
-#endif /* CONFIG_SMP */
 
 #endif /* __ASSEMBLER__ */
-- 
2.52.0


