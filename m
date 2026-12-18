Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F04606A31D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCTz1VTNz30NF;
	Fri, 18 Dec 2026 14:16:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797563767;
	cv=none; b=lAnhr0nBC9erhnTauwXmm7jPpdUomXTZXkJJ8vVDibrXQsb/fpo+OhCMH0Fsl6KPL2LkxNsiuIpOpF+Uj+7NxzVeuv1RLb7Hd1HLn9YDKQOwZ0BFl7b+z5vqcNOHaOotDQxTXE3P0IBJdr/zKzVYpc5vJOTS0QlIrn++gMKKoED9EPyHzOqdtxEBAd+Oyvd48UyohvY9DbqHcePNdLhTnvbgs+ViCkPislzcNOU6P0vVv+k2J0VCkDfrPt71RmPcvGFRzGDNUDGwZqrGgjDEDF4muQiPdc+iZVNXBI6fC1H1QTzP/DG4qZV9044zPqNU+k5H9QjAAlbmgSa17f/ajA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797563767; c=relaxed/relaxed;
	bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=W96J7SY/b10Y8i5NP3fAuK7SyIW2UaGZOwCooyrXDhwETYtQlCOlnwoLIN933gGBWUO+hn1S2Ca3vr1JvaljTb988PdRIgVJ9vzg39jOqDb7p71BTRHY8Q19J7AIQHriXExvLKdhQyEyctPEC4J90QLlNEm6lNv2H++rUw32lOWTMUNkZp7Irz8zw0j7+dY6cbnyjFIPkUqos/ZIMwOmAkVi+zr77qpFFAVfWKvInL92tAfgTmA10jgmXBqSjrGhw2clA4QvaaRYkuOCU2QIy1vwzv23Q9udIf9IOk+LmCOxXjnmG8zUe5rsSVFiEFmQrcpdex6iekhATCF9wNQlTw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH; dkim-atps=neutral; spf=pass (client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=jhladky@redhat.com; receiver=lists.ozlabs.org) smtp.mailfrom=redhat.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=redhat.com (client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=jhladky@redhat.com; receiver=lists.ozlabs.org)
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCTx698kz2ySk
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:16:04 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797563760;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
	b=Tbal+QqHaOnOPZvf0RMLE1rNVgZYc0lpVHH/R+yIDTzAa8apENRaskyUynFHXQElIzZN3I
	ucGHG9AfX3e/IVDGjt50ZcBbtcmbcS6Isv+hR2js6PpmexiKt8f3B2Wyd2YUsorb5tBGDD
	57a+v8HqLIVp5/P0o8HA786GGFgoRKU=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797563760;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
	b=Tbal+QqHaOnOPZvf0RMLE1rNVgZYc0lpVHH/R+yIDTzAa8apENRaskyUynFHXQElIzZN3I
	ucGHG9AfX3e/IVDGjt50ZcBbtcmbcS6Isv+hR2js6PpmexiKt8f3B2Wyd2YUsorb5tBGDD
	57a+v8HqLIVp5/P0o8HA786GGFgoRKU=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797563760;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
	b=Tbal+QqHaOnOPZvf0RMLE1rNVgZYc0lpVHH/R+yIDTzAa8apENRaskyUynFHXQElIzZN3I
	ucGHG9AfX3e/IVDGjt50ZcBbtcmbcS6Isv+hR2js6PpmexiKt8f3B2Wyd2YUsorb5tBGDD
	57a+v8HqLIVp5/P0o8HA786GGFgoRKU=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-503-hatH26WjPrS-uoZEkWLA8A-1; Fri, 18 Dec 2026 03:15:58 +0000
X-MC-Unique: hatH26WjPrS-uoZEkWLA8A-1
X-Mimecast-MFC-AGG-ID: hatH26WjPrS-uoZEkWLA8A_1797563757
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f047fc136cso441726e0c.2
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 19:15:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563757; x=1798168557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
        b=RJFh6rbEo82fYGgQ0bqMC1BrHQVoLGS3vjYR7InBoejb0o1f2h2EHjSYOc9TD/hreZ
         JvxzL75sGnwfM2EEXxb+POysB63AtITBg7sZU6HZV0Aeb5FGhWMXH4OLahiu6o+MQXxp
         bMC3r1nl2s5OV8F9gFylg2r4YLaFwUr1NSyR0VzhnPUNtKhiSflnPvVJtVF9ADubr6s3
         F4owX/Hu1C6I1n5QIW/LFay0nskKRPtQklUpELUArTX1WQ1DJuIx5vTMc7vHgGxhULMW
         3+HmKrkinusVmjusmoEFzsJAddOMfyRGZ91o3EXh9AlX46EKG/B/hgIFTcTHwfuI1rMX
         clEw==
X-Forwarded-Encrypted: i=1; AL+hErFXFUB+e8NAo0qEw3FmK/dA/ptKZv/4k5UmtYX68/SqGCkHoBoTJrryTIDe9VYNSkmjaiFciSmfU7AYzgA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHhk+tvynqzqQolptWRh7sZliG+Yngy7wuB4FQ1KqDRkEpvGb4/
	ZLn1ffBIpePj3QMprTep41V8OMPqbhzoq1pLebedGugYRIzrycEyeXQcTgAirbYoNRQ5l2HvLX7
	CxGn26OTiFBlHpJpxZ8HCRjrLB/q45ZFQVg3QqhdKv/vS/aPXH7OD6ngqqWNW9Odod5Tl9SD7hc
	NvArB27VVF7hu+vtihqu6W0MIgerLF+uzW5SidLtvVZw==
X-Gm-Gg: AZFdTZfooDOpxObTfEXGu6tOD1iolawEggVP6hDHvOtP2C6LaGhRiNBvx9fXmb3FyAB
	8faHeL0WWq/3eiPuVMBRfjhsDw+r1qHfbzUGb0Xmym0ds4LZy+vgR7L7gvaZwqv9GTU36NejuOp
	iQ3AAXvQ7VaDbgjOBXWXiMx9tEhfAj/EitjI1p36SFmtiKR8nLUxKkBubof2Gc80+Dsiw=
X-Received: by 2002:a05:6122:616b:b0:5f0:4596:8a1e with SMTP id 71dfb90a1353d-5f1bfb641cbmr2017584e0c.8.1797563757380;
        Thu, 17 Dec 2026 19:15:57 -0800 (PST)
X-Received: by 2002:a05:6122:616b:b0:5f0:4596:8a1e with SMTP id
 71dfb90a1353d-5f1bfb641cbmr2017567e0c.8.1797563756838; Thu, 17 Dec 2026
 19:15:56 -0800 (PST)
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
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-1-sshegde@linux.ibm.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Fri, 18 Dec 2026 04:15:44 +0100
X-Gm-Features: Aa3M54oc_sduykoHz8oklvo1rYrETs3A85O-M_5mRZaXiF5hEu3tE-sYl39WLYE
Message-ID: <CAE4VaGD_J1Dqkg-Z4B7mko1yB9GsPmSN+GemKxvOHPwmNBqfmA@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic cacheinfo
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, blum@kernel.org, mattst88@gmail.com, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Uj2pLuwdHq8h7b9LZSu2s_41nXRjjXzM45VD1dk3Yfg_1797563757
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shrikanth,

On Mon, Dec 14, 2026 at 11:44=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm=
.com> wrote:
>
> tl;dr
>
> llc_bytes is used by cache aware scheduling for llc aggregation
> decision. It derives that using cacheinfo framework. Since powerpc
> had custom sysfs implementation, it was filling llc_bytes as 0.
> This effort is moving powerpc towards the generic cacheinfo.
>
> Sudeep, drivers/base/* maintainers,
> can the changes to drivers/base/cacheinfo.c go via powerpc tree? or
> should I split it up? (which may be confusing without context)
>
> Thomas, Peter,
> A new entry CPUHP_AP_POWERPC_OF_NODE_ONLINE is added to hotplug state to
> setup the of_node referrence at the correct place. i.e part of PATCH 7
> It is for powerpc only. can it go via powerpc tree?
>
> Peter, Ingo,
> There is removal of powerpc comment in sched/topology.c.
> i.e PATCH 9. Can that change go via powerpc tree? or should I send it
> out later separately?
>
>
> I have identified three independent patches around during review or
> while going through sashiko's finding. I will send out those patches
> separately.
> 1. sched_ext's deriving llc mask is wrong. It should use llc_mask
>    instead as it is more accurate information.
> 2. __store_smt_control file doesn't check cpu_hotplug_disabled. Based on
>    what is expected from cpu_hotplug_disabled, it ideally should.
> 3. powerpc method of finding present CPUs for DLPAR Add/Remove is ineffic=
ient.
>    It has cost of O(num_present_cpus * nr_smt_threads), instead it could
>    be O(num_present_cpus + nr_smt_threads) by finding the first cpu.
>    After finding the first cpu, it is always going to range of
>    [first_cpu, first_cpu+nr_smt_threads-1]
>
>
> Detailed cover-letter:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Context:
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> This is another attempt to move PowerPC to the generic cacheinfo
> framework and is a spiritual successor to the earlier work from Sudeep
> Holla [1].
>
> The current motivation comes from enabling Cache Aware Scheduling on
> PowerPC with the llc_override kernel parameter [2]. The scheduler obtains
> the effective LLC capacity through get_effective_llc_bytes(), which uses
> generic cacheinfo. Since PowerPC maintains a separate cacheinfo
> implementation and does not populate struct cpu_cacheinfo, llc_bytes is
> zero and the byte-capacity check effectively disables cache-aware
> placement once a process has a visible memory footprint.
>
> Rather than adding an architecture-specific fallback for the physical
> LLC size and sharing information, this series moves PowerPC to generic
> cacheinfo. This also removes the separate PowerPC implementation of the
> cache sysfs interface.
>
> The series has been tested on dedicated and shared Power11 LPARs and
> PowerNV (Power9). The existing cache sysfs hierarchy and values are
> preserved on the tested systems.
>
> Challenges:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> 1. A PowerPC firmware cache node does not always identify one physical
>    cache instance. On Power11, one firmware CPU node can represent eight
>    threads, while ibm,thread-groups divides those threads into two SMT4
>    cache-sharing groups.
>
> 2. PowerPC device trees commonly describe unified caches using d-cache-*
>    properties instead of the generic cache-* properties. Some older
>    PowerPC device trees also describe unified caches using cache-size
>    without an explicit cache-unified property.
>
> 3. Generic OF cacheinfo currently has limitations with split caches at
>    L2 or higher levels.
>
> 4. Generic cacheinfo normally retains per-CPU cache leaves across CPU
>    offline and online operations. This is suitable for ordinary hotplug,
>    but not when pSeries LPM replaces the firmware cache topology or DLPAR
>    detaches CPU and cache nodes.
>
> 5. Generic cacheinfo runs at CPUHP_AP_BASE_CACHEINFO_ONLINE, before the
>    existing PowerPC dynamic CPUHP callback associates cpu_dev->of_node.
>    For DLPAR-added CPUs, this causes generic cache discovery to fail
>    because the CPU device's of_node is not yet populated.
>
> Solutions:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> 1. Allow architectures to provide cache IDs derived from physical
>    cache-sharing topology. PowerPC uses the thread-group masks to
>    distinguish hardware cache instances represented by the same
>    firmware cache node.
>
> 2. Extend generic cacheinfo to read d-cache-* properties for unified
>    caches while retaining CACHE_TYPE_UNIFIED. Also recognize the older
>    cache-size convention when identifying unified cache leaves.
>
> 3. Add helpers to invalidate retained per-CPU cacheinfo and to tear
>    down and rebuild the complete cacheinfo hierarchy when firmware
>    topology changes.
>
>    During LPM, the existing CPU hotplug read lock is retained across
>    cacheinfo teardown, device-tree update and rebuild. This prevents
>    CPU online/offline operations which accesses the cacheinfo leaves.
>
>    During DLPAR removal, retained cacheinfo is invalidated after CPU
>    hotplug teardown and before the corresponding firmware nodes are
>    detached.
>
> 4. Add an explicit PowerPC CPUHP state immediately before
>    CPUHP_AP_BASE_CACHEINFO_ONLINE. The resulting ordering is:
>
>        PowerPC associates cpu_dev->of_node
>        Generic cacheinfo initializes the cache hierarchy
>        PowerPC creates the remaining CPU sysfs attributes
>
>    CPU offline runs these callbacks in reverse order, ensuring that
>    generic cacheinfo is removed before PowerPC releases the OF-node
>    reference.
>
>
> Testing:
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> The series was tested on dedicated and shared Power11 LPARs and
> PowerNV (Power9). The existing cache sysfs hierarchy and values are
> preserved. Generic cacheinfo additionally exposes id and uevent.
>
>   - Normal boot on dedicated LPARs                 - Success
>   - Normal boot on shared LPARs                    - Success
>   - Normal boot with lockdep on dedicated LPAR     - Success
>   - CPU hotplug (dedicated and shared LPARs)       - Success
>   - CPU hotplug with lockdep                       - Success
>   - LPM cacheinfo teardown and rebuild             - Success *
>   - DLPAR CPU remove and add                       - Success
>   - DLPAR CPU remove and add with lockdep          - Success
>   - DLPAR add of CPUs not present at boot          - Success
>   - DLPAR reuse of CPU IDs from another NUMA node  - Success **
>   - Normal boot on PowerNV                         - Success **
>   - CPU hotplug on PowerNV                         - Success **
>
> ** verified in v2.
> *  verified in v3.
> (Given the code changes, I expect v4 to hold good in above cases)
>
> Validation script:
> https://lore.kernel.org/all/d76a72b5-e489-47fe-81bd-a3bf5935c209@linux.ib=
m.com/
>
> The script compares:
>   - Cache hierarchy and attribute values
>   - Online, offline, possible and present CPU masks
>   - lscpu topology, excluding the newly exposed cache ID
>
>
> Limitations:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> 1. sched_ext enablement is the only user which could access info_list of
>    cacheleaves outside of hotplug handlers. It is unlikely that any
>    admin will do that during LPM window, but it is very rare race.
>    sched_ext should instead use existing llc_mask. patch will be sent
>    out separately for it.
>
> 2. Generic cacheinfo can fail CPU online when cache hierarchy discovery
>    fails. The previous PowerPC implementation did not propagate such
>    failures, so this is a change in behavior.
>
> 3. Full cacheinfo teardown and rebuild reuse the per-CPU hotplug callback=
s,
>    which repeatedly update PCP state and scheduler LLC capacity.
>    These intermediate updates are redundant and may increase LPM time
>    on large systems. Batching them can be considered if needed.
>
> 4. PowerPC releases CPU device OF-node references during CPU
>    hotplug without synchronizing against lockless dev->of_node readers.
>    This is a pre-existing issue. The DLPAR cleanup added here follows
>    the existing lifecycle. The broader reference-lifetime issue is
>    left for a separate fix.
>
> Future scope:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> 1. Moving PowerPC to generic cacheinfo provides the physical LLC size
>    and sharing information required by get_effective_llc_bytes().
>
>    The llc_override series [2] will use this information to scale the
>    physical cache capacity to MC or package scope. The information is
>    also used by the page allocator.
>
> 2. Investigate remaining cacheinfo failure-recovery cases if they are
>    observed in practice.
>
>
> If the generic cacheinfo conversion is considered too intrusive due to
> the required extensions, an architecture-specific LLC information hook
> remains an alternative.
>
> Please test this series on other PowerPC platforms, particularly those
> with different device-tree cache descriptions.
>
> Patches and changelogs were initially written by LLM under my guidance
> and I have gone through all the changes and ensured it is correct as
> per my understanding. I take the ownership for the patches.
> I have kept the tag still. I know it isn't mandated anymore.
>
> References:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> [1] https://lore.kernel.org/all/1424715500-21725-1-git-send-email-sudeep.=
holla@arm.com/#t
> [2] https://lore.kernel.org/all/20261123124730.1466978-1-sshegde@linux.ib=
m.com/#t
>
>
> v3->v4:
> - fallback to using cpus_read_lock across LPM. This simplifies
>   the locking order and race cases there.
> - Query the index once to avoid repeating device tree qeury (PATCH 3)
>   (new)
> - Add support for higher level split cache. (PATCH 4) (new) (Given the
>   severity of the report, I added it before any users of powermac could
>   report and also change seemed straighforward)
> - Keep rebuild best effort instead of any rollback.
> - Remove any stale of_node reference of an offline CPU (PATCH 6) (new)
> - Simplify register_cpu_of_node logic now that stale reference concern
>   is addressed already.
>
> v2->v3:
> - Don't take the write lock across device tree update since it
>   can run potentially for a long time.
> - Also use cache-size for calculating unified leaves (sashiko)
> - stale dev->of_node for CPU never onlined and potentially DLPAR
>   removed/added with different FW node.
>   Check and update the of_node reference on before online (sashiko)
> - Use of_cpu_device_node_get instead of of_get_cpu_node since the
>   new hotplug state always sets it before cache_info hotplug handler.
>
> v2: https://lore.kernel.org/all/20261127152242.306333-1-sshegde@linux.ibm=
.com/
> v3: https://lore.kernel.org/all/20261209141544.388107-1-sshegde@linux.ibm=
.com/
>
>
> Shrikanth Hegde (9):
>   cacheinfo: Allow architectures to provide custom cache IDs
>   cacheinfo: Support unified caches described by d-cache properties
>   cacheinfo: Get index once while setting the cache properties
>   cacheinfo: Support higher level split caches
>   cacheinfo: Add firmware topology replacement helpers
>   powerpc/dlpar: Clear any firmware node info of an offline CPU
>   powerpc: Set CPU device OF node before generic cacheinfo setup
>   powerpc/cacheinfo: Move to generic cacheinfo
>   sched/topology: Remove stale comment around llc_bytes on powerpc
>
>  arch/powerpc/kernel/cacheinfo.c              | 993 ++-----------------
>  arch/powerpc/kernel/cacheinfo.h              |  13 -
>  arch/powerpc/kernel/sysfs.c                  |  46 +-
>  arch/powerpc/platforms/pseries/hotplug-cpu.c |  50 +
>  arch/powerpc/platforms/pseries/mobility.c    |  10 +-
>  drivers/base/cacheinfo.c                     | 189 +++-
>  include/linux/cacheinfo.h                    |   4 +
>  include/linux/cpuhotplug.h                   |   1 +
>  kernel/sched/topology.c                      |  11 +-
>  9 files changed, 353 insertions(+), 964 deletions(-)
>  delete mode 100644 arch/powerpc/kernel/cacheinfo.h
>
> --
> 2.52.0
>

Tested on an IC922 (2x POWER9, PowerNV, SMT4, 160 CPUs), backported
onto a RHEL 9 kernel together with Chen Yu's footprint series.
Patch 1 needed adapting there because that kernel has no
cache_of_set_id(), so the id path was not exercised.

Cache sizes and sharing in sysfs match the stock kernel (L1 32K per
core, L2 512K and L3 10 MiB per core pair), there are no cacheinfo
warnings in dmesg, and llc_bytes is now 10 MiB. Cache-aware
scheduling then behaves as designed: memory-heavy NAS MG is kept out
of aggregation, and small multi-threaded processes are aggregated.
The stress-ng sem side effect is discussed in the footprint thread
and predates this series.

On your patch 4 question: L2 and L3 are both unified here, so no
split caches on POWER9 PowerNV either.

One small sysfs difference: besides the new uevent files, L2 and L3
now show ways_of_associativity =3D 0, where the old code did not create
the file. The generic code treats 0 as fully associative, which these
caches are not.

Tested-by: Jirka Hladky <jhladky@redhat.com>

Thanks,
Jirka Hladky
Red Hat


