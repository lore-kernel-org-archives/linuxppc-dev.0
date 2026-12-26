Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E940606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 26 Dec 2026 01:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GpE9wTQV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx52j1fGFz3bfG;
	Sat, 26 Dec 2026 12:42:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798249373;
	cv=none; b=DQSneKYYmTyssioRvtXY0z+CsqoFBu2FhQfUEPAcNlpQlHfK9xf6dL3gCXDdz7RuUmDcOagEFfxKZ8oXNmoeRlvSIe9XGGqFgQf6sheu3jr1Dd3UNhsf3WJxwpDya8XaC4xBaiwLPyr1nKq88yPJuJc9RvXjFMPOnX4jOos+wmqYsZ46lZX+sNjK5dfrPMMNuedbUTFLEExcAXZ8vbLvGuCN/a9J5OKGIeYYWozM1mfIJMkMyQt64aVvg35fyaSA+GHqoMsqfgcq8xWBBbES6e2nQJUE9co0ZRCZPlbx2O8d1VPy/Ma1L4hsqb+i7RoUAmxcCt6CxP5Jot1RlZLw0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798249373; c=relaxed/relaxed;
	bh=AyJ6Fm7ylaPhsbrxNzjBYKEX3udpEjsWvT+joUjuhS0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=PK0+2NkhiBQUnJvtGUAHB10awW3i16xA9Kw8OX1/ybSU8gxk/aJ/wxf/1gqQYF+eIeCi+FPdvvpunpDNg9pl8HsmsaewXfIj7KdJNFrZOWhxTJaUSe3h6POwiyvG5nGCd7xYQiJ6W+IYnh6CZ/SY48C5+voveBwCZdgil7V+StTnJhDGvVAj/+hDONSenedBAl82X2YoIvU7kKc1n4focBS73SpK0y8MDELCgwHfjBVscRiYf1tWIvzZsrqvUqIuTZbKnK3bXStN64rJwZ8EWxVNNeEJVcIwXRP7zGPnGHh+ZPyRQxJ4YfsFGFCdhVetfrd/0X8tAedragX8/mxIKA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GpE9wTQV; dkim-atps=neutral; spf=pass (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GpE9wTQV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.156.1; helo=mx0a-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jx52h2m2gz3bbf
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 26 Dec 2026 12:42:52 +1100 (AEDT)
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ0uIuX2576636;
	Sat, 26 Dec 2026 01:42:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=AyJ6Fm7ylaPhsbrxN
	zjBYKEX3udpEjsWvT+joUjuhS0=; b=GpE9wTQVwe6EObd0/mAwyPbsW6ogPFSxs
	H/HaXZYmEFxq0eldSdc0XVx0G87nxI7mh06U5/7pCbn0UnGs/pZXqhpQq3809iuO
	xKnc7A0Az9p0o+6acvkJWGc81lCwQETdWCIoO11MP8TxyFejBrEBHzuYDxm9Ton/
	iEZRQ/n/voJkGElcqmTZhhSGd4hScAtJL5Hb3rxutLnScl0c45pU+gCt6JrA7YD1
	BacylRiVOd+OxIcMBQdJImdK3Lwfif0MfQTDD2XKrs57VnMKCdYk1v6ia4w178hy
	X+ITyXF4KwhYRU5ghQ4NlzkKiWMOzHwZ1qCTJ5eDpf5BYNzAldwJQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5kurk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:22 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPNnKin1730172;
	Sat, 26 Dec 2026 01:42:21 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jsdsquf44-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 26 Dec 2026 01:42:21 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BQ1gJMj15860288
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sat, 26 Dec 2026 01:42:19 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7C3C65806D;
	Sat, 26 Dec 2026 01:42:19 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3110758068;
	Sat, 26 Dec 2026 01:42:11 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.50.205])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Sat, 26 Dec 2026 01:42:10 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Hari Bathini <hbathini@linux.ibm.com>, kexec@lists.infradead.org,
        Samir M <samir@linux.ibm.com>
Subject: [PATCH v5 1/5] crash: Add crash_update_hotplug() helper for arch specific image updates
Date: Sat, 26 Dec 2026 07:11:00 +0530
Message-ID: <20261226014100.240260-8-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfX0UFI+51KIBXK
 /+ntX9BrxjL3Hztym0zNenAcq0eFSdqFhDko/j1LYUpQe0/sEllYzwoix+3lP+uzb4kpTsH1E0s
 Asp48UuEHR4SyRPcWlg4/FOR7xKIWLo=
X-Proofpoint-GUID: VH_sh7Vv4DBfAYo8Ikj72XaUQpQ820i8
X-Proofpoint-ORIG-GUID: k2BNhQQ62TtFElELkIzwCdKBnwYA149f
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2f1b7e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=XqhmRaH-T-ts0zClv8gA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAwNSBTYWx0ZWRfXwlJqbHS+Qa1T
 6HkDp+hD5jMEo48WmfRm5y9Bky04ZMkiYAJ/f+kaHjx3uDIVB2U7UywPz3jAHXw3Y4uXM2fUQht
 xE6iHSaS6qdzw/Lk2kLB7lly14/3HYSWwFdoLU89kh5lGUkPeDSIu0CxtO4oQVJhHGt3z7WwopH
 w8VU0q1dGAq36ALDplW2tccA4ObCzkiXK7l7FsbNIocSwpgtZLWNtbpA2O02NYK8eCW0KY7Jx7R
 OO1I5s6QRnQpjXbYu4KktX+McZaoQDbe8337aq0lQ+SW79ZtJ0Hm6a+t/n9uMKYV2OS68F4UFjk
 d9+ofhHvSOU/UB0F+n3uCUP2WfBiOj9IYduIxzufwvXxv+Zuqp1m8U5PDM4rg7toiKnGTA3fjB6
 c+2NFz1lVopyTlj78AAd/ukaD4C4DJfJhVU6qMb3a2BWxL/X9Ok5kraPYMHvlDufeW30JnW9XpR
 tT+oWpK5sMUVrT5/Fyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260005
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

Since kexec_trylock() provides non-blocking acquisition, retry for a
bounded period rather than potentially stalling the hotplug operation
indefinitely. If the lock remains unavailable, skip the
architecture-specific update. This may leave some information stale, but
avoids the risk of corrupting the crash image by modifying it without
proper synchronization. Full reconciliation is deferred to a follow-up
change.

Tested-by: Samir M <samir@linux.ibm.com>
Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 include/linux/crash_core.h |  6 ++++
 include/linux/kexec.h      |  1 +
 kernel/crash_core.c        | 56 ++++++++++++++++++++++++++++++++++++++
 kernel/kexec_core.c        |  2 +-
 4 files changed, 64 insertions(+), 1 deletion(-)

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
index d0bd2d0cf899..1270b686d8c4 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -731,6 +731,62 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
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
+		/*
+		 * Best-effort: skip the update rather than wait
+		 * indefinitely under lock contention. Skipping an
+		 * architecture-specific update may leave some information
+		 * stale, but updating without kexec_trylock() risks
+		 * corrupting the crash image. Full reconciliation is
+		 * deferred to a follow-up change.
+		 */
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
diff --git a/kernel/kexec_core.c b/kernel/kexec_core.c
index f4a31565c447..dc7e568165e2 100644
--- a/kernel/kexec_core.c
+++ b/kernel/kexec_core.c
@@ -1205,7 +1205,7 @@ int kernel_kexec(void)
 	} else
 #endif
 	{
-		kexec_in_progress = true;
+		WRITE_ONCE(kexec_in_progress, true);
 		kernel_restart_prepare("kexec reboot");
 		migrate_to_reboot_cpu();
 		syscore_shutdown();
-- 
2.52.0


