Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E56606A324
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 19:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f03K2Wzp;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f03K2Wzp;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f03K2Wzp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp9792mdbz30FB;
	Tue, 15 Dec 2026 06:22:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797276165;
	cv=none; b=IkrOyftKgOpVa4QurXleKOu9KmXcn1I9ZaQKt4Cm4j1UI/+pVDKTFLcRXFXJuoxh7l66oxHJ2Rz7qatf48+eAJx2+7W19RcM3x3MWSZUETJq1Y56UnV6M2KukUT9Uwp60rZSrz+VC5uBLdHA2ekYcyZG5Mj7QllHMt6vNjLwreQKHCJfbGdUruaQ3GVRC8YdgheRkcLNbezqFuaQ28pFFJo2vT126R/C5DIY4bfIPkWgnvry3sZq4CemaXQ23B8pHE2jTKbypgzwtXT9n5TCZsRqNVVlR4gzxAdLAQRvYirPYyvhNVtE575nVrAuQrmcwCjN5/hTJSAObxNNaa5ZLg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797276165; c=relaxed/relaxed;
	bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=RTNGKGVw0sVaRqJfEYY95UzTvUE5Gh/nFIAcLmsRkXXo9H9hLbj+/45kNn6PnaFEscWhRhZV9KOTcwF29bwWvAFnPDedI2vO08NzkHmBqnH8RKc6hRW9c7yiwSQiWJwiLQwQNORYIcAYEyEezfE/W3T8srcgGvVCfuDt9zqsio992DFhK2qFovsu3+2kNRGE15S5xwsDaRZtyXmu1BIlg+rX3Y+luX5Mcwt6uWLWzgCX+R1PSqRxv+Z7415u2+VRlmVbQG1ASJxLd4WQuMVGuROiNTQaaqVAVQ0JgJPdGafJTaVzcldq0CoN+ihZa8FgnZmJ2NgXMpYyQn8KntUp6g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f03K2Wzp; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f03K2Wzp; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f03K2Wzp; dkim-atps=neutral; spf=pass (client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=jhladky@redhat.com; receiver=lists.ozlabs.org) smtp.mailfrom=redhat.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f03K2Wzp;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f03K2Wzp;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f03K2Wzp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=redhat.com (client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=jhladky@redhat.com; receiver=lists.ozlabs.org)
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp9781Hkbz30DH
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 06:22:42 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797276160;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
	b=f03K2WzpqsZQYQ6jv7QOwuAf7JfAeRmXyFO4rHaKZQxyim5BFPVmwsroBJn576eQr/Pj+i
	O59d+H50nRAdvsQ8KsxgYM6LRoIhnHLPbWFEuDPEMphRxGYY7aCWXpIyqTp6PvWKF8tt/7
	9kZY5VCCkC3wBiUA7S0flFLuDdP5EMs=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797276160;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
	b=f03K2WzpqsZQYQ6jv7QOwuAf7JfAeRmXyFO4rHaKZQxyim5BFPVmwsroBJn576eQr/Pj+i
	O59d+H50nRAdvsQ8KsxgYM6LRoIhnHLPbWFEuDPEMphRxGYY7aCWXpIyqTp6PvWKF8tt/7
	9kZY5VCCkC3wBiUA7S0flFLuDdP5EMs=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797276160;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
	b=f03K2WzpqsZQYQ6jv7QOwuAf7JfAeRmXyFO4rHaKZQxyim5BFPVmwsroBJn576eQr/Pj+i
	O59d+H50nRAdvsQ8KsxgYM6LRoIhnHLPbWFEuDPEMphRxGYY7aCWXpIyqTp6PvWKF8tt/7
	9kZY5VCCkC3wBiUA7S0flFLuDdP5EMs=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-259-Y32X_nCXMEiD0J_X6wqxBA-1; Mon, 14 Dec 2026 19:22:37 +0000
X-MC-Unique: Y32X_nCXMEiD0J_X6wqxBA-1
X-Mimecast-MFC-AGG-ID: Y32X_nCXMEiD0J_X6wqxBA_1797276157
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f03d2856b3so477850e0c.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 11:22:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276157; x=1797880957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
        b=IDsDfBHRc7PLq10oIye9NcIyTVCFk8xVDkTU9CzwhRvriQiV66+6YynN0L1p622SQx
         C9pPtWcNaqGJQXP72nyZxbGiqPjj+316uZl7HNqWjcYY+AhWO8qjg6oyZGRJRS8D3hO7
         mfXrewkLitSTGZm+gFNHgdIxuUXBMGvXeMznklfM6EP2PtMzRqYLe5diE67+1HW7KXZ2
         1khKzd5ICPplPJZxh9fsQaj7x3FP72uwgUxNzCUgUie+Kq4mJ1G6MgnZmjWS8s52vGnb
         SL4udw3ILcReptlW1VASvv17IddH/z9qhFwjSl+/Ca2bqAsRfMcHlglbFONrMoggy+NJ
         HbfA==
X-Forwarded-Encrypted: i=1; AL+hErEVUtvCGJhfFI3hCZIpWHGd4qw7OcuXJAPlOUX73wSaGBSRAFoti/CMgJeQd93Ot1eOGX/y4t5imY+cDB0=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uExmTgSHDhgloHmP7fUD4LmMcJxHdEon126h5YTgjjEdd9rxe5A
	V/8o4yP3skCTnuP9torMYNMCdDcFVV6Mhu6M5KaUS5S4ffOQQDmemzSaJa3408pX3TtY26Pb38W
	IOCqb4NMDy9QpvSuCbpouAixxydp2cjHBbnwKqRxAcetvySFhC3GJdkgP7gpDfs3szRT7brlgKz
	jXdWAqRU/LXn7X+x5bQ3RnNjsKqG027H4eQT+aNkr1eA==
X-Gm-Gg: AZFdTZdjceaC1svHoDxfcTrv1vGj3xnwOtEmEyS1Q8MuneZhc/XNYy4EP7U7KoRSfqH
	/jQYKtwSOIRjbjY2pRnU9hwgM55aK5XJO3PouqW4rUR7OLwAaZo8hhFHeKVO3nwpqVU99KqJp52
	O+R5tcMugFvWw7/Fh4TxaxxIHAE349/DZMZxuP2w4+OQ++9FVkGBiRvMoO2YUZvA4vv8E=
X-Received: by 2002:a05:6122:c81:b0:5f0:4f22:b3db with SMTP id 71dfb90a1353d-5f17ea2b52cmr4135847e0c.3.1797276157061;
        Mon, 14 Dec 2026 11:22:37 -0800 (PST)
X-Received: by 2002:a05:6122:c81:b0:5f0:4f22:b3db with SMTP id
 71dfb90a1353d-5f17ea2b52cmr4135819e0c.3.1797276156542; Mon, 14 Dec 2026
 11:22:36 -0800 (PST)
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
 <20261214104354.200832-2-sshegde@linux.ibm.com> <CAE4VaGD+jbN8YCh4mgNhEC8kbJKixFveGvYYi-OpFo9EGef9SA@mail.gmail.com>
In-Reply-To: <CAE4VaGD+jbN8YCh4mgNhEC8kbJKixFveGvYYi-OpFo9EGef9SA@mail.gmail.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 14 Dec 2026 20:22:24 +0100
X-Gm-Features: Aa3M54rht-lZtKWzQ3a1Z_X3quDkb7bB0mdrRzB_cDPntFeoYf5xGIMNxAz8uRA
Message-ID: <CAE4VaGCHtWsxrUa9g9RM5=70Oosmw=zTGuDfMjm0FegJcXdyRg@mail.gmail.com>
Subject: Re: [PATCH v4 1/9] cacheinfo: Allow architectures to provide custom
 cache IDs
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
X-Mimecast-MFC-PROC-ID: oZRu8VwekssU-4az_bKz35hbZ8nDmcs6M1l5QcrAOyk_1797276157
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 8:16=E2=80=AFPM Jirka Hladky <jhladky@redhat.com> w=
rote:
>
> Hi Shrikanth,
>
> Thanks for looking into this.
>
> On Sat, Dec 12, 2026 at 4:37 PM Shrikanth Hegde wrote:
> > Are you on powernv or powervm?
>
> PowerNV, bare metal. The machine is an ic922 with 2x POWER9,
> and the run's test properties record CPU_SCALING_DRIVER=3Dpowernv-cpufreq=
.
>
> >> stress-ng sem regresses 29% on this machine, starting at the build
> >> whose only kernel change is CONFIG_SCHED_CACHE=3Dy.
> >>
> >>    34.1 M ops/s (CAS off) -> 26.8 M ops/s (CAS on)
>
> > What's your scale value?
>
> The knob is left at the default, aggr_tolerance=3D1, so
> get_sched_cache_scale() returns 1 for both the capacity check (mul 256)
> and the thread-count check (mul 1).
>
> > With default, sd_llc_size =3D 4 since LLC is at SMT4 core.
> > So effectively,
> >         !(grp->nr_running_avg * 5 < scale * 4)
> > So if the scale is 1, then almost always invalid_llc_nr =3D=3D true.
> > So it shouldn't aggregate.
>
> The LLC spans more than one core on this machine, so the check
> passes after all: the cache domain is a core pair, 8 CPUs.
> lscpu (from the run's raw data):
>
>   POWER9, altivec supported
>   CPU(s):                160
>   Thread(s) per core:    4
>   Core(s) per socket:    20
>   Socket(s):             2
>   L2 cache:              10 MiB (20 instances)
>   L3 cache:              200 MiB (20 instances)
>   NUMA node(s):          2
>   NUMA node0 CPU(s):     0-79
>   NUMA node8 CPU(s):     80-159
>
> and the first cache domain from lstopo --of console (trimmed; there
> are 10 such domains per node, 20 in total):
>
>   Machine (1019GB total)
>     Package L#0
>       NUMANode L#0 (P#0 507GB)
>       L3 L#0 (10MB) + L2 L#0 (512KB)
>         L1d L#0 (32KB) + L1i L#0 (32KB) + Core L#0
>           PU L#0 (P#0)
>           PU L#1 (P#1)
>           PU L#2 (P#2)
>           PU L#3 (P#3)
>         L1d L#1 (32KB) + L1i L#1 (32KB) + Core L#1
>           PU L#4 (P#4)
>           PU L#5 (P#5)
>           PU L#6 (P#6)
>           PU L#7 (P#7)
>       ...
>
> Each L3+L2 domain holds two SMT4 cores, so a cache domain is a core
> pair: 8 CPUs per LLC, 10 LLCs per node. sd_llc_size is 8, not 4. One
> naming quirk you may find relevant for the cacheinfo work: hwloc
> reports the L2 as 512KB here while lscpu/sysfs reports "L2 cache: 10
> MiB (20 instances)", so the 10 MB slice appears under both names
> depending on the reporting path.
> With a stress-ng sem process keeping both its threads busy,
> nr_running_avg settles at 1 (the integer average with divisor 2 never
> reaches 2), so:
>
>   !(1 * cpu_smt_num_threads * 5 < scale * sd_llc_size)
>    =3D !(1 * 4 * 5 < 1 * 8 * 4)
>    =3D !(20 < 32) =3D false, valid
>
> so invalid_llc_nr() lets these processes through, and the capacity
> check lets them through too: with llc_bytes =3D=3D 0 a zero-footprint
> process compares 0 < 0. Both gates pass, and the processes stay
> aggregated.
>
> > with scale =3D=3D 1, one shouldn't see all threads on 1 SMT4 core,
> > while other cores are completely idle. That is expected behaviour
> > irrespective of SMT value.
>
> To be precise, the packing is node-level, not within one core: the 32
> busy threads of 16 instances end up on node 0's 20 SMT4 cores (9.3 of
> its 10 LLCs, 18.3 cores in run averages), with node 8 essentially
> empty (32.0 / 0.0 placement samples). Without CAS the same run
> spreads to 21.2 / 10.8. The cost is staying confined to half the
> machine with SMT4 sharing.
>
> One more data point that may help: we ran the RSS-floor version of
> these fixes (the precursor of patch 6/6, on a RHEL 9 backport of the
> CAS series) through CI on both IC922s, and it does not recover the
> sem loss: the patched kernel is -20..-23% vs the same backport built
> without CONFIG_SCHED_CACHE, at both 16 and 40 instances, i.e. the
> unpatched CAS level, while the same kernel recovers the analogous x86
> case (lulesh on 2-socket EPYC 7542/7502: -0.7%/-0.6% vs the CAS-less
> baseline, from -13.5%/-12.5% with CAS). So the RSS floor closes the
> zero-estimate window on x86 but does not restore the spread on
> Power9.
>
> A same-boot A/B on the unpatched backport (CAS as in v7.2, before
> these fixes) points at where to look: with aggr_tolerance=3D0, where
> both gates refuse every process (scale =3D=3D 0 makes invalid_llc_nr()
> refuse all), the threads still stay packed, while enabled=3D0 spreads
> them. So a CAS path steers refused processes. From reading the code,
> two candidates: the balancer-side checks migrate_llc_task_wrong_dst()
> and migrate_degrades_llc() in fair.c, and the fact that the refused
> branch of task_cache_work() resets grp->cpu but never
> p->preferred_llc.
>
> I saw your "Move powerpc to generic cacheinfo" series today. If I read
> the cover letter right, it is the missing data layer for exactly this:
> with struct cpu_cacheinfo populated, llc_bytes stops being 0 and the
> "disabled on PowerPC for now" state can retire. Two things our IC922
> data suggests it does not cover by itself: the zero-footprint window
> (a process that never takes NUMA faults still fails the capacity check
> open even with a real llc_bytes, which is what the RSS-floor patch in
> Chen Yu's series addresses), and the residual steering above, which
> lives on the scheduler side. One thing worth testing once both series
> meet: with a real ~10 MiB core-pair L2, the small-RSS sem processes
> would pass the capacity check legitimately, so the packing outcome
> will be decided by the balancer side rather than the capacity check.
> We can apply both series as posted, without waiting for them to
> merge, and run the combination on the IC922s: your cacheinfo series
> first, then Chen Yu's footprint series on top, and the same-boot sem
> A/B above (enabled 1 vs 0, and aggr_tolerance=3D0 for the refused-
> process case).
>
> Happy to share the placement and per-task NUMA-fault snapshots, and to
> run any experiment you want on the IC922s.
>
> Jirka

Apologies, wrong thread - this reply belongs to the sched/cache
series discussion ([PATCH 6/6] sched/cache: Use the RSS as the
footprint floor until the second NUMA sweep). Please disregard it
here.


