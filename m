Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A505B606A333
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 23:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=FA0ejA+Z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jv9hP4jBqz3cLm;
	Wed, 23 Dec 2026 10:05:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::636"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797980725;
	cv=none; b=fv/ApmHuJZPkh8Q/uwUNOGp5kxjQCHDhXufCOqi1Q45KroEBGfqT3opPnCeopaRZY2ojxrbwpJbxv7jJj14VYn/4pcGboaEy8v1G7wwN7nXxROzF5ZosxMN0SeB/P/0Ck37+QyIDh/9kjFvaBWqcXiuTDh0GSfeoxow5ot+N1Bf8aIEXxqg7pTeR5hiPSDx+YyjRDlyXifCOraz4U1fPa71iPngGA5RR25k0f5m/pCbuxTPSMKMP/VE+0kaiCX9nDBrH5Mm2eRpxsVtwkUCXc7YklrN5fHA586BCUq3b9EfS+aId7HyTLV9uBYul7t/jrj02bMbbbJ+CRsPMZOJlfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797980725; c=relaxed/relaxed;
	bh=d3zs0KJi1NNola6zMenvytNThEn8P1yhnYGeIHmBWjw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=lm/21tPLxoHiFjK7CMN2s+aPMSk4GIKra3S00Xns/lFRPD2LzQG6bppqmBvUMHcAXeoWVCpjVVVVrZ92x8OypTwEg06KbbtZl1NFl2c6Bc+7ivfNWhxgnNJEdC6HbgmbRl0Sa6lfNqbj8E7n6KnTrTr8J0uEmjf3RoNIW2wSyl2sZlROpAG6KTHSr3zRyEnPrl+Yvvy64yYXvy1+F1MTSPxujzY0wDzh4DFtyw8fcOupC8bPGZVIc9uHfMpyLJpYhoZECzgmF4j1DEaPu12yN61qOOYJtiGLUZeLYnZqWJGeJd5IfZwEIuwRfYoHkHEf6TdsN+3AC+MoSPYPdlK/GA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=FA0ejA+Z; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=FA0ejA+Z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pl1-x636.google.com (mail-pl1-x636.google.com [IPv6:2607:f8b0:4864:20::636])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jv9hP08WFz3cLQ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 10:05:24 +1100 (AEDT)
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f7726a6457so6275565ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 15:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980723; x=1798585523; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d3zs0KJi1NNola6zMenvytNThEn8P1yhnYGeIHmBWjw=;
        b=FA0ejA+ZRkor7N1GYuB7O1xSrrKOF6GvsqUAGXHNyP0+n/gL6Xle2UhnKOqG5yDB1U
         VlNQkbt5N8GOHAKpSBhD6WaK9tcudrpDPbIbcxbE4+AFI0/x+YETOxr09D/nyAZhHuw2
         5kScj2KJ8i5lZTRPWvZ3bqUvnmj60XL7Nl9zi2rl92ZjKuvoHj+TETnjCaWIlQnqBf/J
         R8DLfE6dW14L7RkJvkOYxncxNOFgi77Ui/mbrkSXMr9wFRv5zJi/oVq01DAGaD2ROJ8r
         cm4DLXqie6VbgPRJ9g53NiQncICg7UuxPID4TaoJmoKoP67IxOQlGQXJoeZacpb2OKHW
         4wig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980723; x=1798585523;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d3zs0KJi1NNola6zMenvytNThEn8P1yhnYGeIHmBWjw=;
        b=Bb1fMBlsCamoAV2vw7BPuGGhgKlcLZpfHRAwv6JvITXXQNsvZiFIJhPsHXq24Xp6tb
         7JUgEVr1cgW/Oi6S7+dlF7BzBpbP585eit9SME6vWaTmtOpPUIy6txeVI3gLrbVNQcdj
         ozKCEd1mfwyUtwkTU53GLe9Qc+S1NLKCaOC9F7jYD99GfjB2IO6r22zt8BIpV2Fcf6Bh
         ipwKdTESR5Gaw+E7go67TzhznZLFOYBzk2vJZcx5HTJbofHTacQPeLyESIhYXlguMRX+
         6m5TNAUWcXFrygjZPZLn77NrlWeSK2Lu4OBRvqKYJT/0WTwSXhP/kNRbkcib8bEjPkfg
         b3Zw==
X-Gm-Message-State: AB4q+uFCVL1LQhMX7de+t+pIfT1XHXv0oYE4aKjE8HhAQZdPS2deBgxu
	1JFwWAlb825Z9PktJByPlyvDW7SudoHXPxm03amNXu+qOxpbmXDrtB/TYWabw82a6YiWg8ebmd4
	Vy/69noP/jg==
X-Gm-Gg: AZFdTZdpH5zjrhLwIs1RIv3bougyqQ2FLuKR3KANqzoVTfHI2VL0jdGEjrrVkYwZZzo
	SogzKncL9kQ6RZmoc7ZoLVLe9R3KgDmUAHBoa2mXgwsn0BpPCkXGtffXlDmYCovG0sJWvfxw6Dk
	2WmWRaYGqMZoD6WRjRjoiTWgj4Qe6So/DEpLoJs7ntFJQuxVeF82Xv/2oYYVRmBeFwrnOr0OzuJ
	NR7+gI7Wqanv9ZZVP1pCl1x+tuFgDakdnzQ+oa47SFJvay4WhNDXC5xTeD2ojkAy69I4jSwfSlU
	B09Ihon2X49QA9hMUoFtZpB+ObIQ0ThZA91RYDWWbYD/ZoDG9W7fJAwD9SgDxFSFOP9zMqP060x
	JQlaXcYDxH2E+h9YYcwvSxtfZoWhQpJGqXALVVtscTJ5SA+0cTOWPeSNSVteJ13jDaXZW/887Za
	HeMUrPv+6AmlKO2+5/hZhFmq+g1Rw3ydGceUAli0i+dkRKblf/JqBNTrpWkx7avu0tY6q2hgSKU
	kDDff9Sg+XL+mwDkF/wSXZcklOFEeFQDfgH4ZaSCIhg8NVwuxiIbLouL/HcAOr9ajlvXX040s6c
	vNZDP9D0k6L8bgoezeOJjsKQpRFRNOCNbD+h0mTZFc9ZA+dChGO4e7N6RFQJSwpQEl1cb4SG0G+
	2IieR3Z+jfh2HJaVyTeXUJmI4qkCrWixm3dY6D0UnvhLypS55RqdxJocQ5A6VOkYd3bn5lH/qHQ
	FazlKWaTYyscjDCxc=
X-Received: by 2002:a17:902:f78b:b0:2f7:5a9a:f26c with SMTP id d9443c01a7336-2f7722e98c0mr30303195ad.37.1797980722883;
        Tue, 22 Dec 2026 15:05:22 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.05.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:22 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 5/6] powerpc/pseries: Unregister the boot CPU's DTL across hibernation
Date: Wed, 23 Dec 2026 10:04:44 +1100
Message-ID: <20261222230445.35663-6-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222230445.35663-1-8@tle.id.au>
References: <20261222230445.35663-1-8@tle.id.au>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hypervisor writes the dispatch trace log by itself, at the address
it was last given. For a kernel resumed from a hibernation image, that
is the address the kernel that loaded the image gave it: the image has
other things there.

For the CPUs that are offline during the resume, "powerpc/pseries:
Unregister the DTL before the VPA on CPU offline" takes care of it.
This patch deals with the CPU that does the resume.

Add syscore operations that unregister its DTL before the low-level
hibernation code runs and register it again afterwards. They run on
both sides: in the kernel that loads the image, so that nothing is
written while the image is copied into place, and in the resumed
kernel, which registers its own buffer. Registering restarts the log,
so restart the vcpudispatch_stats reader's index for it as well.

Syscore operations also run for the partition suspend in
pseries/suspend.c, so the DTL is unregistered and registered again
around that too.

Only the log that the kernel registers at boot is handled. Without
VIRT_CPU_ACCOUNTING_NATIVE the debugfs and perf interfaces can register
a log of their own, with a buffer that this code does not know. After a
resume such a log is still marked enabled, but the hypervisor no longer
has it and nothing is written to it. That is not changed here.

The VPA itself stays registered across the resume, and the hypervisor
goes on writing to it. That is all right only because the boot CPU's
lppaca is allocated from memblock early in boot and so sits at the
same address in both kernels as long as they boot the same way. It is
the same assumption as in the real-mode copy patch, and as for the
paca, whose address in SPRG is not restored either. Nothing checks
where these are.

The DTL is registered at boot only with VIRT_CPU_ACCOUNTING_NATIVE=y.
A QEMU guest built that way, 4 CPUs, under KVM HV on a POWER9, with
the rest of this series applied:

  without the offline patch and this one:  0 of 3 resumes clean
  with the offline patch alone:            7 of 10
  with this one alone:                     8 of 10
  with both:                               26 of 26

The failures are oopses from corrupted memory, in various places.
Under TCG the same guest resumed without either patch, 2 times of 2;
QEMU does not write the log there.
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/platforms/pseries/lpar.c | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/lpar.c b/arch/powerpc/platforms/pseries/lpar.c
index 9965ead1e93c..1669ce5d61d7 100644
--- a/arch/powerpc/platforms/pseries/lpar.c
+++ b/arch/powerpc/platforms/pseries/lpar.c
@@ -18,6 +18,7 @@
 #include <linux/delay.h>
 #include <linux/seq_file.h>
 #include <linux/stop_machine.h>
+#include <linux/syscore_ops.h>
 #include <linux/spinlock.h>
 #include <linux/cpuhotplug.h>
 #include <linux/workqueue.h>
@@ -677,6 +678,57 @@ u64 pseries_paravirt_steal_clock(int cpu)
 
 #endif /* CONFIG_PPC_SPLPAR */
 
+#ifdef CONFIG_HIBERNATION
+/*
+ * The hypervisor writes the dispatch trace log by itself, at the address it
+ * was last given. For a kernel resumed from a hibernation image, that is the
+ * address the kernel that loaded the image gave it, which is some other page
+ * of the image. So unregister the log of the one CPU still up before the
+ * low-level hibernation code runs, and register it again afterwards. The
+ * other CPUs do the same as they go down and come up.
+ */
+static int pseries_dtl_suspend(void *data)
+{
+	int cpu = smp_processor_id();
+
+	if (paca_ptrs[cpu]->dispatch_log && dtl_mask) {
+		lppaca_of(cpu).dtl_enable_mask = 0;
+		unregister_dtl(get_hard_smp_processor_id(cpu));
+	}
+
+	return 0;
+}
+
+static void pseries_dtl_resume(void *data)
+{
+	int cpu = smp_processor_id();
+
+	register_dtl_buffer(cpu);
+#ifdef CONFIG_PPC_SPLPAR
+	/* The log starts again from its first entry */
+	per_cpu(dtl_entry_ridx, cpu) = 0;
+#endif
+}
+
+static const struct syscore_ops pseries_dtl_syscore_ops = {
+	.suspend = pseries_dtl_suspend,
+	.resume = pseries_dtl_resume,
+};
+
+static struct syscore pseries_dtl_syscore = {
+	.ops = &pseries_dtl_syscore_ops,
+};
+
+static int __init pseries_dtl_syscore_init(void)
+{
+	if (firmware_has_feature(FW_FEATURE_SPLPAR))
+		register_syscore(&pseries_dtl_syscore);
+
+	return 0;
+}
+machine_device_initcall(pseries, pseries_dtl_syscore_init);
+#endif /* CONFIG_HIBERNATION */
+
 void vpa_init(int cpu)
 {
 	int hwcpu = get_hard_smp_processor_id(cpu);
-- 
2.56.1


