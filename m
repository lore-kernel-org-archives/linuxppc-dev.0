Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815F2606A327
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 04:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NP+pQn7a
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnn961cPWz2xS2;
	Mon, 14 Dec 2026 15:23:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797222186;
	cv=none; b=iwSWpJKhODfx1szUvUG8v9oBeh7jBQZS4eGSiI2ZisJy3Bj96ngkgOWnQfupTRSOwCJcT5ZINLeprmZ8sMsAGW6cj879bRw8xPkbDjN3dUrsC4qeyJfdTG8x5L2UbffMSqlsDoWgtIqhXVnMHWAiSfeflKuZ85fdX45dQiJ7YEvJR6n584sD4HD+JAGv73E2ria98dRvzhM0Npi9q4wjEVumXSiPakMbRuwx8VVyk/jDCBA/N77MKpqaWZzd4TcInTzd88J7KxMhA7MtsYOVEhL4Nf77ZNd78cbnmZyJsanEBdu6/7cz7ofEydxhBjCTB4DuWRM+9Bt1SiMMoiZz6A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797222186; c=relaxed/relaxed;
	bh=LhNATzXT96Rq6OrMjvs5+qy815/cV1aJ0D6+kkEB4CQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DnloE1ClIhs237sreXZ9ysGgi4MWWf8WH8xMaIn/RnR0Pcrl3qhlYhKA3n4Mr1rzhhaf+8hw4JxBziE3Cw62JaUHSpLZowZCgRvpAB9AS4n2Afdg2zLoX/MMSJfplSsI/LH4iNrFt9nsWU11EQ4mfbP4pXO8fX8wjlbHThJPtcFopzULdpb8eESr77BJ8KdLSHVya8PPoOrLoa8XICA6WhFDUbve2juQaCRY4DQWOMgfiw8mTZgha1VYplHUv3zLoNAjrcVD1JH+w6J0pntEgVyfpPATDHbpSYS51xtzN6VmSVJJTNhIRfNJ3i31FQFChQGvz7U+/yGEAd1Kk3C2YQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NP+pQn7a; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NP+pQn7a;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnn953m2Yz2xQD
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 15:23:05 +1100 (AEDT)
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE40GLl2939717;
	Mon, 14 Dec 2026 04:22:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=LhNATzXT96Rq6OrMj
	vs5+qy815/cV1aJ0D6+kkEB4CQ=; b=NP+pQn7aRykA7l7/R5SQ31ECeM8EyqbFS
	179j9uprYs40I565nLFXcuuyxr4gAcbVtQFFBdndj+xha79RzsdXit0Qd0zRL+4P
	uRTjVnzM2B4En4eZFWBpcxNqlpivX0EFOSUzHxaxJ/ImSdKjsZOoQIZDkTmJ++bb
	S2dwPfXOnonzXcI2q2U0xM+/7md3vId9pY19k5hSXeaKG9wr5IRagEo92PStYw9w
	VDRY9TKf4K8vwROMXClk1tQzLbK3ZWJ90fZCyh3J46n2Jsypxqxi0qW5H23b268P
	/CL1nsDMKwA4bj9oTwn86Eprt2aZ2V/pFtXLWjkenaP6ypN/0jpaw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyem7hqk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 04:22:44 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3nRVS1432646;
	Mon, 14 Dec 2026 04:22:43 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3gud9s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 04:22:43 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE4MgfL20709996
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 04:22:42 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EA34E5804B;
	Mon, 14 Dec 2026 04:22:41 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C019F58055;
	Mon, 14 Dec 2026 04:22:35 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.123.7.94])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 04:22:35 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Chris Down <chris@chrisdown.name>, Nicholas Piggin <npiggin@gmail.com>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v3 1/5] crash: Add crash_update_hotplug() helper for arch specific image updates
Date: Mon, 14 Dec 2026 09:51:53 +0530
Message-ID: <20261214042153.1520534-8-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214042153.1520534-7-srikar@linux.ibm.com>
References: <20261214042153.1520534-7-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX9wzEZ6zDuAJx
 ZykCH+CfzHM3OrNixr3VDHXDSjilTDUuPolPxTk8H4FTAhwhYUJDqNKFolCwc3IGR4ohfO5knqC
 6gF4s3N8B0v9QkxD527TnXnOWwi99tU=
X-Proofpoint-GUID: al4mqz4PWn-90pJRWoXWx7NYnlG8V-pE
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b1f6f14 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=LMgr_awxq32foWfth9gA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-ORIG-GUID: keB0NlsOUH01g3_wB2XH-s75TgX9e8Xb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfXwFYD+PeOb8Vg
 pwJkSD/dIlW88cvND3qS9kpsem/GEtr0JdzZ9+JC2znqwxWMkAKub4lywPPXTENU3/irpJa34XB
 BnhJ0PuPDY5KiKsQ3xOae/VQytjbnORA4IkuYf7r439SsAXFNttJXPffS2dZCWUQaq4Lxc/eMtR
 fPnw6phqoeN3euMwm4tL5o4Iq8Ho+VIYFcnCg4o+esER5C2RSOYZSDqnnvzLK5rnoPxWRJc3hB7
 u03LGM9B+v35KLsPNXDaBu+1pO5mgJu+JFHU5yhqLJyNWSarlVbscuyHbgXYSwzHg3f2/yG8U0g
 Vtv0dkO1q4sGTRqap++HkM2IHLpFJvh8xtskGYZC5Lum45lpanDvJFHOxbd2v8Qe8SwHrgHroWb
 cMSqsG+nVTx+GaB1LODN2dlowyikl3O6hOjrhKup0AEwClSuoeKmZ5YfWNtfCY9IkAP+6gkU1V/
 WAI17svgaSBjEIzUbEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140015
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some architectures (such as powerpc pseries) modify device-tree CPU nodes
during dynamic partition reconfiguration (DLPAR) rather than on generic
logical CPU online/offline transitions.

Introduce crash_update_hotplug() crash image update hook which will call
an architecture specific callback that can do the arch specific
functionality safely under crash_hotplug_lock() and kexec_trylock()
without racing with kexec_load, kexec_file_load, unload, or panic.

For example, crash_update_hotplug() can be used by PowerPC to modify FDT
entries in the crash kernel image.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 include/linux/crash_core.h |  6 +++++
 include/linux/kexec.h      |  1 +
 kernel/crash_core.c        | 48 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 55 insertions(+)

diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
index bc087124cd78..506736ad8673 100644
--- a/include/linux/crash_core.h
+++ b/include/linux/crash_core.h
@@ -98,6 +98,12 @@ static inline void crash_save_cpu(struct pt_regs *regs, int cpu) {};
 static inline int kimage_crash_copy_vmcoreinfo(struct kimage *image) { return 0; };
 #endif /* CONFIG_CRASH_DUMP*/
 
+#ifdef CONFIG_CRASH_HOTPLUG
+void crash_update_hotplug(void (*fn)(struct kimage *image, void *arg), void *arg);
+#else
+static inline void crash_update_hotplug(void (*fn)(struct kimage *image, void *arg), void *arg) {};
+#endif
+
 #ifdef CONFIG_CRASH_DM_CRYPT
 int crash_load_dm_crypt_keys(struct kimage *image);
 ssize_t dm_crypt_keys_read(char *buf, size_t count, u64 *ppos);
diff --git a/include/linux/kexec.h b/include/linux/kexec.h
index bac11e940e74..43a139d8e7ce 100644
--- a/include/linux/kexec.h
+++ b/include/linux/kexec.h
@@ -526,6 +526,7 @@ static inline void __crash_kexec(struct pt_regs *regs) { }
 static inline void crash_kexec(struct pt_regs *regs) { }
 static inline int kexec_should_crash(struct task_struct *p) { return 0; }
 static inline int kexec_crash_loaded(void) { return 0; }
+static inline void crash_update_hotplug(void (*fn)(struct kimage *image, void *arg), void *arg) {};
 static inline void *kimage_map_segment(struct kimage *image, int idx)
 { return NULL; }
 static inline void kimage_unmap_segment(void *buffer) { }
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..a1117676dfe2 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -731,6 +731,54 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
 	crash_hotplug_unlock();
 }
 
+/**
+ * crash_update_hotplug - Synchronize and invoke a crash image update callback.
+ * @fn:  Callback invoked with kexec_crash_image and @arg if a hotplug-capable
+ *       crash image is loaded.
+ * @arg: Opaque context forwarded to @fn.
+ *
+ * Acquires crash_hotplug_lock() and kexec_trylock() (dropping
+ * crash_hotplug_lock() between bounded retries to avoid lock-order inversions
+ * with CPU hotplug), unprotects crashkernel memory, invokes @fn, and
+ * re-protects crashkernel memory before releasing the locks.
+ */
+void crash_update_hotplug(void (*fn)(struct kimage *image, void *arg), void *arg)
+{
+	struct kimage *image;
+	int retries = 100;
+
+	for (;;) {
+		crash_hotplug_lock();
+		if (kexec_trylock())
+			break;
+		crash_hotplug_unlock();
+
+		if (READ_ONCE(kexec_in_progress) || !--retries) {
+			if (!READ_ONCE(kexec_in_progress))
+				pr_info("kexec_trylock() failed, unable to update crash image\n");
+			return;
+		}
+		fsleep(1000);
+	}
+
+	image = kexec_crash_image;
+	if (!image || !image->hotplug_support)
+		goto unlock;
+
+	/* Needed in order for the segments to be updated */
+	arch_kexec_unprotect_crashkres();
+
+	/* Invoke caller-provided update handler */
+	fn(image, arg);
+
+	/* Change back to read-only */
+	arch_kexec_protect_crashkres();
+
+unlock:
+	kexec_unlock();
+	crash_hotplug_unlock();
+}
+
 static int crash_memhp_notifier(struct notifier_block *nb, unsigned long val, void *arg)
 {
 	switch (val) {
-- 
2.52.0


