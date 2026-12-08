Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C30606A33A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 06:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nAivwKKP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk8Bv0lGCz2yDD;
	Tue, 08 Dec 2026 17:27:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796711223;
	cv=none; b=GnPNpdjsIiio9bDzoqmu8x/bDMdXH6sWaPS3m9uyHvM7yyk7M/JyWK1pp9kMy6kQgiG8mxc5DJ2S/TSTSPIpsTNyh7Qxjtt1aRvtA2+gErWXz4JsSa0JmCmRpXcsrfPLX+s+M6bxsSDbRgDXb6xZETPXrRZdMnmV+WJB1a4YN7++T54OC0S0SKl18wAdHa7n/uzO4UebPMHMGDDohU5exAhh+tzOkf8XzaANY5X1uGYjmTNtGHvl+QPXG3y5Uf9cP7u2Y1+SyOr6NQFSlhNZJqlMWEcR2qQSnyElbz0wjMJo2tC7kdDcIdqH6ZXUAm8Q3xhU7y7eBZXbAAs+pDypWw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796711223; c=relaxed/relaxed;
	bh=batEk1RY2VhKuqKRZLOkMwn9ETqD12RWWXWY9jG3b/Q=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=d/7jeyFT4VcZDLsOcPvSmJa5iYJ0tN2pO5r0Y4tXdSoCdY1DeDk9gh35Uy93CahAJy2Y1FwtxY0T6Yp/47uxTA0//rjar8pRubqQw3SR5uEspUa3I6AyW1IizFPtJwrwgj3O0pyjUlx4RMBLdyzR76EiRM6irHJNQr5i3tiQryBmtrUbGUCjasG5xq8j2rSi+7zykzvlXlCW8v+NcwYIVNkZRFa2X/qNtFj+81QJ1+7EVwJv9/mJ99erVMOrZWx+z0Oc7luBs0ooz7Yvf+5/h8WoS4pr/koDKAlFTV6ohDW8HY+MRJLObXuto4KMSi2NQ8aRz4GnPwCRKNcEtcvUJg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com; dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nAivwKKP; dkim-atps=neutral; spf=pass (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.ibm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nAivwKKP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.ibm.com (client-ip=148.163.158.5; helo=mx0b-001b2d01.pphosted.com; envelope-from=srikar@linux.ibm.com; receiver=lists.ozlabs.org)
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk8Bt1J04z2y2B
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 17:27:01 +1100 (AEDT)
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JV2Cv1749704;
	Tue, 8 Dec 2026 06:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=batEk1RY2VhKuqKRZ
	LOkMwn9ETqD12RWWXWY9jG3b/Q=; b=nAivwKKPruMQrnB7Fpkbf6kV+LnRkoG6R
	LmnIY5trxFD2ul7+qPvZgiWQ7kqCSF5Cex7qQJXAdDwo/gOTqSVutrgssV05Ab7C
	Dy0KA7HRW4aIZDNeEeipW02Cwuf6oPfKa1sNQzHF9LWqgMGwivQ0LD/H4bqD0MUj
	z/q0P/Pa/GBmT1cpdqy/GFCBzrNKVACjV/pSMGsskDYIWhgxRUxh5ph1Ui/v+C3q
	r2zaS3yhoUDkKjsa+CtHi7u+xzRhpo7bQRBoOWrdn9u3nOHhs/1Tl76vRm93wD/q
	g5GTEey7W8dH5nKMtde+tP+f2U0YjPvK9c8x8l/fECiZ2zb1Cgysw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7hxyd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:26:48 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B83971L234624;
	Tue, 8 Dec 2026 06:26:47 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk992m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:26:47 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B86QkY821693062
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 06:26:46 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4781358051;
	Tue,  8 Dec 2026 06:26:46 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6557B5805A;
	Tue,  8 Dec 2026 06:26:40 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.76.189])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 06:26:40 +0000 (GMT)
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
        Nicholas Piggin <npiggin@gmail.com>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH 1/5] crash: Add crash_update_fdt() helper for architecture FDT updates
Date: Tue,  8 Dec 2026 11:55:23 +0530
Message-ID: <20261208062522.536576-8-srikar@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX9qCtp3XZ2nzs
 mzLKr8nI37mvYsLsDJqRCQSJ2DQo6iFY+qQQbsCTj6aP6f1CBLt1wPMEnThgaLSyT1b6yzn5IZN
 /eZYnf/O2ptxwkxKJ4Z1QgimtABb2+owqfJXFsDK4INkyDMLc/eCKbeIzcIkdRElgZrMrWzPqdx
 bwHKQze0mW4JV9A6w2xMVEwrcyR7CxsZR4BNT+nC4AH4W494cDZZZ2JB1WQabfSG5K0g/unW1sN
 OZ1slKtFejIGJ2z/+ERUJ0EsHk3SxZu1AzGXnXSlxAsQ782ok4tOSIZc5LqeU/ETdY6gK/ox/Gw
 b56nQsoQCJTB1JoLMoXNodUBfYWKYgMpLTb0ZN8mWTeXQT8HEO7Tx5KUTcAH4h5cPtcIIWE5mp+
 5YHvwzmNz4I5JuLBUzMXYqRYCtp80HIWiXqXqqtY00rTinQfUUhoVlsEQ11ADwSYLY1MPP5wUdB
 b3aVn4OXE8MxP9wY+dA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX9lGRuCsd7f8R
 dghWZErJAcRymPo+VvGr8wyIiUEi48aVrevXjq/wVvZjIIbhx2KH9pWJuqKbDrCfmoz6MSVP1CI
 hP6gsP7AcUvM61FpG+eyMKiAsKp4nio=
X-Proofpoint-GUID: cVVkJmkqQguNZAzqyVe9NgpQ9YkH_L7y
X-Proofpoint-ORIG-GUID: 4HcvjmJ32_cbb394J5opR2L2q632EO8a
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b17a328 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=a6FSDOHn4vJ3gEz91yAA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080022
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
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
 include/linux/crash_core.h | 29 +++++++++++++++++++++++++++++
 kernel/crash_core.c        | 37 +++++++++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)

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
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..7d12157c1ce6 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -731,6 +731,43 @@ static void crash_handle_hotplug_event(unsigned int hp_action, unsigned int cpu,
 	crash_hotplug_unlock();
 }
 
+void crash_update_fdt(void *arg)
+{
+	struct kimage *image;
+
+	crash_hotplug_lock();
+	/*
+	 * kexec_load and kexec_file_load serialize on crash_hotplug_lock()
+	 * before acquiring kexec_lock, so kexec_trylock() only fails if a
+	 * kexec reboot or crash dump is already in progress.
+	 */
+	if (!kexec_trylock()) {
+		pr_err("kexec_trylock() failed, unable to update crash FDT\n");
+		goto out;
+	}
+
+	image = kexec_crash_image;
+	if (!image)
+		goto unlock;
+
+	if (!image->file_mode && !image->hotplug_support)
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


