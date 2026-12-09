Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03183606A335
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 09:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CuakHzZu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkrCg243Hz2y7W;
	Wed, 09 Dec 2026 20:30:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796808607;
	cv=none; b=cea81//lHg7C2KsBfnMU57dIIzw5WkIQrI965a2Yf65jGMtr+Zg1CjY7II4dI+6GMpu07GgniooTF6MMPT7nfG6jpu6lk1kGev8RddBMxkZUTD2vjRu/5JNiSBFsZyGX2a14v59jtfH4mUVPAm101YzHk6jwjUPZNSxp74Pu5EOlqR3ap+pLu9Y4WWcLeVvEnuJ3UXcGwf5pbE0Hw19vJSj4bCQ2u8lzKQAtLQciC9RASmroI32MjsdCI6ujUC8uNfeIjpiDhmyu7z8D8GETlZfI+MyIQiY0IZWXAF+T02/Q0At15I3jFxeBGGIMgNT0cuNp6MbUk0DUyjb9rCrApg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796808607; c=relaxed/relaxed;
	bh=GLF1TvBxVvua/TyL3e/T8GwPrifgtTdBjTgZppMQocw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=d6zXVyp9NcAtVEEbvkz7RbDA0UTiIcztwzQxLwcYL2JeG7qRPS8FP8dFC1NcJC0ISfrC1KHq1whh4V6TDdj2c9tCYZ1RJ5UynUTl8jPQBB9a5MdIRji5BY0tq2XYXTOrJyjHPY7jPLOp4qCqeY/r3duLnwk5YXMOr160BlMasULZ8qmoaBsSn/pgXs488foN/FqDpkYy8BKuS/d6kotDw4wIFP4tjfEQEqeFZhw9qk8TR2gjD4IFnIbLRBk3Gi7zi6ZneEouHXCToiMpOA28UQG7N0LyVCm5Cdug8z1I3ToPSrsMwz8nAT+WwbDJHq/t27MXQf1ltLqfiB+82HX73w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CuakHzZu; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CuakHzZu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkrCf101Bz2xsW
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 20:30:05 +1100 (AEDT)
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980ItT3179569;
	Wed, 9 Dec 2026 09:29:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=GLF1TvBxVvua/TyL3
	e/T8GwPrifgtTdBjTgZppMQocw=; b=CuakHzZudrkvdSlYY/7Fm/1kLZurpnbJt
	aGY9MA4QhYGpk3i7ngxpw/tRNTpAn3ENAh6qVfkJ4LDwSDXD8iKChZY2qWz2888t
	mE+hmzJxujeIXTUntefiXN92MLZJ+8lyNDMBO5lxltYgnWzmbDgo/4EgsEKhN1SH
	HrpIZqk0zWApoe7durQvLDKJOsY7id060u9kVg3ZC0wGL9fJggqlRByZ/PyQ2J/6
	S0cDtZFXa1MV0EQDrYUiL3rHeowfP0YeVepLTIT+iZYpJe696HmUC42j/J1zNSQX
	Vu/hhkfvGOtRUSPoHW7uxBB1EZxBLSVWXnwKd2JhjOKqmA5garNvg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qfb1b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:29:42 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YgHP1084952;
	Wed, 9 Dec 2026 09:29:41 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjma27-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:29:41 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B99TeuH21824140
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 09:29:40 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0B76A58062;
	Wed,  9 Dec 2026 09:29:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EC5335805A;
	Wed,  9 Dec 2026 09:29:32 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.34.27])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 09:29:32 +0000 (GMT)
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
Subject: [PATCH v2 1/5] crash: Add crash_update_fdt() helper for architecture FDT updates
Date: Wed,  9 Dec 2026 14:58:37 +0530
Message-ID: <20261209092837.707973-8-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209092837.707973-7-srikar@linux.ibm.com>
References: <20261209092837.707973-7-srikar@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: dwKqJAORQRitylpHh9wWi1Qf0prJpvCl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX6ok5qtfYrc1Z
 D6c7jdzcuODB0krruOJQ+OGkCOSyt3YwL7YkrE7GOSjMnLVyuKqLQ6aGmjl5aCfnMEUF3EYFf/9
 85FVY+elS3eNvHbOjpIOIMZI7z52cDsaGrl61mjnPeppcHz0oL9nwOUEzjDjqskhq5InJzx18jY
 YvJoQPayXL8k16fr/Mltkr4GBLlE883YOgndC2vNCbU7PteaJP78/5rHsMieyoAkXobJbKB8Tuj
 sPHxD9qJuIlXva6bNWmdfwBxvwxQJiAGQf15lVBbwaqke1pkB3vPmGUY1hcBroTkgtdrwhsxefa
 gH9Kemq5D5S4S88gqxVNHQfCYrU+4OqWZKCL3F4nnjHxTz3PVri6yDcn/OVlPSe8UJ90h51Rg/b
 BBMbGoNDCq48uMUFIiaTJPmX7MlkqvU6hikb2qfopeZIWyGc/3gAwBOWSFwQEB2EwvwXY8p8l/t
 9UGPjkfDhJjbQ45FUNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX2xsQ8ayNIpkg
 ncp29G58vwlrKn8g4tD3GvAiLE4PRDd6on92YVogx6lkE4GGpi9hrqBV4Z/RjfJqWHdiog/FeF7
 CAPrvwiXSj3hM4OTWWVbWB/1mn8a4HY=
X-Proofpoint-GUID: CQQlglNRsDP1rBin6my1ugB6VfpYoMuQ
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b191f86 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=j8976qJXMv3_3LI5aYIA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some architectures (such as powerpc pseries) modify device-tree CPU nodes
during dynamic partition reconfiguration (DLPAR) rather than on generic
logical CPU online/offline transitions.

Introduce crash_update_fdt() and an overridable arch_crash_update_fdt()
hook so architecture code can update the loaded crash kernel's FDT
safely under crash_hotplug_lock() and kexec_trylock() without racing
with kexec_load, kexec_file_load, unload, or panic.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 include/linux/crash_core.h | 29 +++++++++++++++++++++++++++
 include/linux/kexec.h      |  1 +
 kernel/crash_core.c        | 41 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 71 insertions(+)

diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
index bc087124cd78..9c79eee0c721 100644
--- a/include/linux/crash_core.h
+++ b/include/linux/crash_core.h
@@ -38,6 +38,19 @@ static inline void arch_kexec_unprotect_crashkres(void) { }
 static inline void arch_crash_handle_hotplug_event(struct kimage *image, void *arg) { }
 #endif
 
+#ifndef arch_crash_update_fdt
+/**
+ * arch_crash_update_fdt - Update the loaded crash kernel's FDT segment.
+ * @image: Active crash kimage (kexec_crash_image).
+ * @arg:   Architecture-specific opaque context passed from crash_update_fdt().
+ *
+ * Called under crash_hotplug_lock() and kexec_trylock() with crashkernel
+ * memory temporarily unprotected. Overrides should only update the FDT
+ * segment and must not modify image->hp_action or image->elfcorehdr_updated.
+ */
+static inline void arch_crash_update_fdt(struct kimage *image, void *arg) { }
+#endif
+
 int crash_check_hotplug_support(void);
 
 #ifndef arch_crash_hotplug_support
@@ -98,6 +111,22 @@ static inline void crash_save_cpu(struct pt_regs *regs, int cpu) {};
 static inline int kimage_crash_copy_vmcoreinfo(struct kimage *image) { return 0; };
 #endif /* CONFIG_CRASH_DUMP*/
 
+#ifdef CONFIG_CRASH_HOTPLUG
+/**
+ * crash_update_fdt - Synchronize and invoke arch_crash_update_fdt().
+ * @arg: Architecture-specific opaque context forwarded to
+ *       arch_crash_update_fdt().
+ *
+ * Acquires crash_hotplug_lock() (a mutex, so callers must be in a sleepable
+ * context) and kexec_trylock(), unprotects crashkernel memory, invokes
+ * arch_crash_update_fdt() if a hotplug-capable crash image is loaded, and
+ * re-protects crashkernel memory before releasing the locks.
+ */
+void crash_update_fdt(void *arg);
+#else
+static inline void crash_update_fdt(void *arg) { }
+#endif
+
 #ifdef CONFIG_CRASH_DM_CRYPT
 int crash_load_dm_crypt_keys(struct kimage *image);
 ssize_t dm_crypt_keys_read(char *buf, size_t count, u64 *ppos);
diff --git a/include/linux/kexec.h b/include/linux/kexec.h
index bac11e940e74..a40ee43eae6c 100644
--- a/include/linux/kexec.h
+++ b/include/linux/kexec.h
@@ -526,6 +526,7 @@ static inline void __crash_kexec(struct pt_regs *regs) { }
 static inline void crash_kexec(struct pt_regs *regs) { }
 static inline int kexec_should_crash(struct task_struct *p) { return 0; }
 static inline int kexec_crash_loaded(void) { return 0; }
+static inline void crash_update_fdt(void *arg) { }
 static inline void *kimage_map_segment(struct kimage *image, int idx)
 { return NULL; }
 static inline void kimage_unmap_segment(void *buffer) { }
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..320863c76910 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -731,6 +731,47 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
 	crash_hotplug_unlock();
 }
 
+/**
+ * crash_update_fdt - Synchronize and invoke arch_crash_update_fdt().
+ * @arg: Architecture-specific opaque context forwarded to
+ *       arch_crash_update_fdt().
+ *
+ * Acquires crash_hotplug_lock() and kexec_trylock() (retrying briefly while
+ * !kexec_in_progress so concurrent kexec_load/kexec_file_load or memory size
+ * queries do not drop FDT updates), unprotects crashkernel memory, invokes
+ * arch_crash_update_fdt() if a hotplug-capable crash image is loaded, and
+ * re-protects crashkernel memory before releasing the locks.
+ */
+void crash_update_fdt(void *arg)
+{
+	struct kimage *image;
+
+	crash_hotplug_lock();
+	while (!kexec_trylock()) {
+		if (kexec_in_progress)
+			goto out;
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
+	/* Now invoke arch-specific FDT update handler */
+	arch_crash_update_fdt(image, arg);
+
+	/* Change back to read-only */
+	arch_kexec_protect_crashkres();
+
+unlock:
+	kexec_unlock();
+out:
+	crash_hotplug_unlock();
+}
+
 static int crash_memhp_notifier(struct notifier_block *nb, unsigned long val, void *arg)
 {
 	switch (val) {
-- 
2.52.0


