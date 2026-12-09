Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5067606A320
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 05:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cFQt7M6X
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkkKl5GXbz2y8F;
	Wed, 09 Dec 2026 16:04:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1230"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796792699;
	cv=none; b=XPsHp7ixK7BqhyS9xE/z/Vn+fV4Yu3jn+iLnqPMDCV+nxF1AuqTErrN7AnSs+1heZsGpUpJCrI1ZqLyWfXoSpJDLGk+d/NZkFEB2fEuVDSKM93E3ETt9rwCbos41cdq/MVBER0Qh8bYxPJlyG21f6cQNvnIcit6UttMZJu1i7rKE+UantvpX/0eU/pOYCH6gBYtxKbO0CVvVm5dOjAjIPOKHBkj1Wqk58o4QDIpiq5iaCkwipSCVnLERgYsj+3CtkfahSQ3WcfspvsdNjaDarRdWzZHUmohSP2MzSptzEbwoJnn8oPxhsPNx1WAySCwF4y0xz9f+K0s2t6lPUZdtJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796792699; c=relaxed/relaxed;
	bh=jXmeO9uflb7zmMH9PxpHjYuIg3S3NuQLaBle7edBm3A=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=SfUIEblPoekBcz7uHIP/jOr5sj6LRBF0w2JnGXjvTLMiPgOdqdd9DfbtQEv6MuICsrsef62G+CYs26dSlsJyThVmzvNZ45zxDpz2UKTXdzYoGZyZ1Oh3W02WcA4nN4eBgN3NlLOqtoPZZza3VTP7XQG4/ZW8M2nlc/qPoeqA00S3db0ayW7x1i+MHa1aQ/w0p55byX/GKzyePzfIC/6G0a76ViVurfRqXyRnxGY2zbk72SnmFBYJnF5xIIKu83mMCfY0Bgst4TqTg+mvN4y9IG+hkBKhnFqTJdiiFHj5aVWeE9wJVybYbUL8d5r3dXmHUegHAELkmpBlWeNfcdzJSg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cFQt7M6X; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1230; helo=mail-dl1-x1230.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cFQt7M6X;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1230; helo=mail-dl1-x1230.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1230.google.com (mail-dl1-x1230.google.com [IPv6:2607:f8b0:4864:20::1230])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkkKk2y62z2y7W
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 16:04:57 +1100 (AEDT)
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-1b5d5f9938cso640217c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 21:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796792695; x=1797397495; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jXmeO9uflb7zmMH9PxpHjYuIg3S3NuQLaBle7edBm3A=;
        b=cFQt7M6XFvqL5VVZVJOyhwYWxrK+4IZG+EL8wLPThxGlwSgaUdET2hDujt2L7VMKE6
         YOBT/Hp+7i0nJ0mfJngwMXFiss3kBed4XaBsQlYUTOeNPOpNiKjgqjG5yHTrfIYvYkL6
         FKiMw1V0x8MyNoTbKKx3LTSYrJPGs9T83G/WxO6UjiwTNrYRCkWrOPrhYlPdWPBWI8TS
         IqoR3GDlLfj7HeCugFluZoYGZ9lu7WYSAVxNliWFeoxfAcuwbBSQFFGdwsb3jgSjtZ/J
         kW87zBDyqJNT0TVTo3YGydbeFkFgU1kfcwtzWRiz5wb9o/LSsPUwZm+8+SNc9365q7EN
         GQQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792695; x=1797397495;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jXmeO9uflb7zmMH9PxpHjYuIg3S3NuQLaBle7edBm3A=;
        b=WmgUdBPybbVP8QTaqGZ7IcarpWVZ1ZdKhVDi/Li5CS1dgurhjN3nbPkQqRQn3lFHgl
         IBQxqq9P39QRFgnV3Z54EU+CC5OujuH8rFTxKNbSJ6+Xen3Mlq1tcJEScqnrE7RFEfdL
         RizmtAq050dFWXiiK2rN8jIAbQoI03Uy4U/o+RkqFHNZBoRXvCE+/ehlwMn9C9VD1YNU
         z1wagvQ13U/dRudFgjnwIcBHxhWdkFteCC9UktvbkyyVOkZKImPC36YOb68ev1n5sliu
         mNHe+1h2YlAGUrQYuJkXjb++Zwo/Donqr/gk70RjiszKfzAXo+xpCBjpp6Mi6ek4LrAC
         piIQ==
X-Forwarded-Encrypted: i=1; AL+hErEBdE4R6P1H2qyeDCgyCdttM8u7zXTke4g6/b1rwWl0SDKz0s9o1C0Ve0UnzHveKTlmk98+uZP7bNOAw/c=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+N4RqGNdKO8uEF51s0E7J8Fx12u3vn0HpN8XQsbTU6lEPLnYb2
	Grxa30p4F8+uEvT//bQr4a4QIO1wLqRapA7dQlULl4liZa+rg6dPAixZ
X-Gm-Gg: AZFdTZf4HKwEchVf21N+oBcTm4dyI6L697K93G0ha79lsGXh1eIY8QoVpCyfRSpqalD
	9m6aVtfTulxnptXX/0sqFAj3l8JqsnZs7tkFDfTL5V45nV5j9jJrUaSFp27n1zcgHphC+fdM4Bc
	mXbS46VLHcw1m9TqVRVUU3FSV3bARSqjhLKio3e6i/GVkkvp8kZXOWqyMk5DUuiYRmfkLcPXh80
	XNiKY+VvP4VUg7mlPSR6n28RLoMx0Q1LcbGBcxB8sCe3JEmhC85xSzzcPFN5QiwkvJwr3FMyzJu
	WIDnnZ0JB4W2BnUF5upyPD1v4bjGGIUf3B+c8lhFBb/3XUH9J6S8LmmgrI9YP7X1k+nGPW8R12w
	nollViQbWghU5mvI8hyyILGO6FzsRRkcuZQpCzv9ph33IM4AFZJmaplMvtyyG/24HQtm7ptgOqI
	z4R4rr/dCYegL6PLVnZhl8El5y8bNukOjqQzJErCNb2YJ/TGLAVetKmbnDX9QHPNYYC2IyjRP5H
	EE9JzoZ0G4EKz6vBmBwa8ryPP9t8e80t7l1jH5xyUPBPiDHN8JGWAyry9dGYEPzc1MkZI+MKOIW
	1nDtO6tsYM9pNYV9eUEJPc4MjVU=
X-Received: by 2002:a05:701b:4208:20b0:15e:9126:c60f with SMTP id a92af1059eb24-1b5fe84df59mr1193466c88.29.1796792694561;
        Tue, 08 Dec 2026 21:04:54 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6581e9sm3784334c88.4.2026.12.08.21.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:04:53 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: mdshahid03@gmail.com, maddy@linux.ibm.com
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, sshegde@linux.ibm.com, kjain@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, Mohammad Shahid <mdshahid03@gmail.com>, Athira Rajeev <atrajeev@linux.ibm.com>
Subject: Re: [PATCH v3] powerpc/perf: vpa-dtl: fix resource leak on allocation failure
In-Reply-To: <20261128143029.15262-1-mdshahid03@gmail.com>
Date: Wed, 09 Dec 2026 07:39:50 +0530
Message-ID: <h5gnurv5.ritesh.list@gmail.com>
References: <20261128143029.15262-1-mdshahid03@gmail.com>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

mdshahid03@gmail.com writes:

> From: Mohammad Shahid <mdshahid03@gmail.com>
>
> vpa_dtl_event_init() allocates the DTL buffer while holding
> dtl_global_lock. Move the allocation before acquiring the spinlock
> to avoid performing memory allocation while holding a spinlock.
>
> Since the buffer is allocated before acquiring dtl_access_lock
> allocation failure can be returned directly without releasing the
> semaphore.
>
> Free the allocated buffer if acquiring dtl_access_lock fails.
>
> Fixes: 4708fba19ade ("powerpc/vpa_dtl: Add interface to expose vpa dtl counters via perf")
> Suggested-by: Athira Rajeev <atrajeev@linux.ibm.com>
>
> Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
> ---
>  arch/powerpc/perf/vpa-dtl.c | 17 ++++++++++-------
>  1 file changed, 10 insertions(+), 7 deletions(-)
>
> diff --git a/arch/powerpc/perf/vpa-dtl.c b/arch/powerpc/perf/vpa-dtl.c
> index 3d34417e6aae..57bc5773949f 100644
> --- a/arch/powerpc/perf/vpa-dtl.c
> +++ b/arch/powerpc/perf/vpa-dtl.c
> @@ -338,7 +338,7 @@ static int vpa_dtl_mem_alloc(int cpu)
>  	if (!dtl_cache)
>  		return -ENOMEM;
>  
> -	buf = kmem_cache_alloc_node(dtl_cache, GFP_ATOMIC, cpu_to_node(cpu));
> +	buf = kmem_cache_alloc_node(dtl_cache, GFP_KERNEL, cpu_to_node(cpu));
>  	if (!buf) {
>  		pr_warn("buffer allocation failed for cpu %d\n", cpu);
>  		return -ENOMEM;
> @@ -350,6 +350,7 @@ static int vpa_dtl_mem_alloc(int cpu)
>  static int vpa_dtl_event_init(struct perf_event *event)
>  {
>  	struct hw_perf_event *hwc = &event->hw;
> +	struct vpa_dtl *dtl = &per_cpu(vpa_dtl_cpu, event->cpu);
>  
>  	/* test the event attr type for PMU enumeration */
>  	if (event->attr.type != event->pmu->type)
> @@ -377,6 +378,10 @@ static int vpa_dtl_event_init(struct perf_event *event)
>  		return -EINVAL;
>  	}
>  
> +	/* Allocate before taking the global spinlock */
> +	if (vpa_dtl_mem_alloc(event->cpu))
> +		return -ENOMEM;
> +

No, this patch has a race problem. dtl->buf is now assigned the buffer
outside of the lock. What we instead meant was that only the buffer
allocation should happen outside of the lock.

How about this? @athira - Thoughts please?


diff --git a/arch/powerpc/perf/vpa-dtl.c b/arch/powerpc/perf/vpa-dtl.c
index 3d34417e6aae..66d256aad11c 100644
--- a/arch/powerpc/perf/vpa-dtl.c
+++ b/arch/powerpc/perf/vpa-dtl.c
@@ -318,38 +318,29 @@ static void vpa_dtl_stop_hrtimer(struct perf_event *event)
 	hrtimer_cancel(&hwc->hrtimer);
 }
 
-static void vpa_dtl_reset_global_refc(struct perf_event *event)
+static void vpa_dtl_event_destroy(struct perf_event *event)
 {
+	struct vpa_dtl *dtl = &per_cpu(vpa_dtl_cpu, event->cpu);
+	struct dtl_entry *buf;
+
 	spin_lock(&dtl_global_lock);
+	buf = dtl->buf;
+	dtl->buf = NULL;
 	dtl_global_refc--;
 	if (dtl_global_refc <= 0) {
 		dtl_global_refc = 0;
 		up_write(&dtl_access_lock);
 	}
 	spin_unlock(&dtl_global_lock);
-}
-
-static int vpa_dtl_mem_alloc(int cpu)
-{
-	struct vpa_dtl *dtl = &per_cpu(vpa_dtl_cpu, cpu);
-	struct dtl_entry *buf = NULL;
-
-	/* Check for dispatch trace log buffer cache */
-	if (!dtl_cache)
-		return -ENOMEM;
-
-	buf = kmem_cache_alloc_node(dtl_cache, GFP_ATOMIC, cpu_to_node(cpu));
-	if (!buf) {
-		pr_warn("buffer allocation failed for cpu %d\n", cpu);
-		return -ENOMEM;
-	}
-	dtl->buf = buf;
-	return 0;
+	kmem_cache_free(dtl_cache, buf);
 }
 
 static int vpa_dtl_event_init(struct perf_event *event)
 {
 	struct hw_perf_event *hwc = &event->hw;
+	struct dtl_entry *buf;
+	struct vpa_dtl *dtl;
+	int ret = 0;
 
 	/* test the event attr type for PMU enumeration */
 	if (event->attr.type != event->pmu->type)
@@ -358,6 +349,9 @@ static int vpa_dtl_event_init(struct perf_event *event)
 	if (!perfmon_capable())
 		return -EACCES;
 
+	if (event->cpu < 0)
+		return -EINVAL;
+
 	/* Return if this is a counting event */
 	if (!is_sampling_event(event))
 		return -EOPNOTSUPP;
@@ -377,8 +371,26 @@ static int vpa_dtl_event_init(struct perf_event *event)
 		return -EINVAL;
 	}
 
+	/* Check for dispatch trace log buffer cache */
+	if (!dtl_cache)
+		return -ENOMEM;
+
+	buf = kmem_cache_alloc_node(dtl_cache, GFP_KERNEL, cpu_to_node(event->cpu));
+	if (!buf)
+		return -ENOMEM;
+
+	dtl = &per_cpu(vpa_dtl_cpu, event->cpu);
+
 	spin_lock(&dtl_global_lock);
 
+	/* Only one vpa_dtl event per cpu */
+	if (dtl->buf) {
+		ret = -EBUSY;
+		spin_unlock(&dtl_global_lock);
+		kmem_cache_free(dtl_cache, buf);
+		return ret;
+	}
+
 	/*
 	 * To ensure there are no other conflicting dtl users
 	 * (example: /proc/powerpc/vcpudispatch_stats or debugfs dtl),
@@ -390,15 +402,13 @@ static int vpa_dtl_event_init(struct perf_event *event)
 	 * dtl_access_lock is taken by vpa_dtl pmu interface.
 	 */
 	if (dtl_global_refc == 0 && !down_write_trylock(&dtl_access_lock)) {
+		ret = -EBUSY;
 		spin_unlock(&dtl_global_lock);
-		return -EBUSY;
+		kmem_cache_free(dtl_cache, buf);
+		return ret;
 	}
 
-	/* Allocate dtl buffer memory */
-	if (vpa_dtl_mem_alloc(event->cpu)) {
-		spin_unlock(&dtl_global_lock);
-		return -ENOMEM;
-	}
+	dtl->buf = buf;
 
 	/*
 	 * Increment the number of active vpa_dtl pmu threads. The
@@ -407,8 +417,6 @@ static int vpa_dtl_event_init(struct perf_event *event)
 	 */
 	dtl_global_refc++;
 
-	spin_unlock(&dtl_global_lock);
-
 	hrtimer_setup(&hwc->hrtimer, vpa_dtl_hrtimer_handle, CLOCK_MONOTONIC, HRTIMER_MODE_REL);
 
 	/*
@@ -425,7 +433,7 @@ static int vpa_dtl_event_init(struct perf_event *event)
 		event->attr.freq = 0;
 	}
 
-	event->destroy = vpa_dtl_reset_global_refc;
+	event->destroy = vpa_dtl_event_destroy;
 	return 0;
 }
 
@@ -474,12 +482,9 @@ static int vpa_dtl_event_add(struct perf_event *event, int flags)
 static void vpa_dtl_event_del(struct perf_event *event, int flags)
 {
 	int hwcpu = get_hard_smp_processor_id(event->cpu);
-	struct vpa_dtl *dtl = &per_cpu(vpa_dtl_cpu, event->cpu);
 
 	vpa_dtl_stop_hrtimer(event);
 	unregister_dtl(hwcpu);
-	kmem_cache_free(dtl_cache, dtl->buf);
-	dtl->buf = NULL;
 	lppaca_of(event->cpu).dtl_enable_mask = 0x0;
 }
 

