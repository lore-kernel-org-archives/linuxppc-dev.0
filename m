Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F1B606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 19:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GeXw0Ich;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GeXw0Ich;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GeXw0Ich
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp90Q32vgz30DH;
	Tue, 15 Dec 2026 06:16:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797275814;
	cv=none; b=T27hS0g/MSnRaB8uFIB1NkpFrb6wRTU3T//yoBPxDHbU7bQmW//4p9mguMSaA2BQ7wt5anu+6nHYs3vnt5TNkHiL025CeQ7GnnmRMpN4oVUZvHSXi07qJUmSDDXfi//o/rbhluqif6sy/7MOiosGDWtTW67FWPdblP9UBqZ+yxaeLxtxLLn+05ZGtpVNcXewksaXwjcpNtQu9UL5oXRpytspvhggEvzAbv4wMpp+fvH0wNzc9P2xlkk9NDDAVP0TIX0VuAKWtWE/+3msu+kQrEU/Is7pDGA+s32wFTE8f/Hypp03Op6d493tdAxQbHeo+qZUPEodiYNvV/C99c6ovw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797275814; c=relaxed/relaxed;
	bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=LoUIleOW88e0AWbqk+BRIjlgShlLGYuUJrAoI51L4tWfO8Z/Ho/j7fT5KNBIIhMrsXF1zCkGP9EPbjBNIAEH7+NxWP9RTpcYer2KqpeO69cFw/tRaTr58YrHig+BBozIAQbdhw3Y72+EkEg6QCHM33B4ZY5bA8ddubVgVheCF7kNtbJ7J0lHpliRObUyEf1A/oFZuP0mYBPcybZscQA0rvfi/1XYhYThftNKDXe1jHm7SzX6HdTiNamcGBbRlFzLPhFl4k8feKS41KlEG6oub+wulfJQyc9sqYLMuofsBBJUQHrHXs9pYGMWZraiAXIxouh7u9ZnS5g3kr2lNB1s7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GeXw0Ich; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GeXw0Ich; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GeXw0Ich; dkim-atps=neutral; spf=pass (client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=jhladky@redhat.com; receiver=lists.ozlabs.org) smtp.mailfrom=redhat.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GeXw0Ich;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GeXw0Ich;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GeXw0Ich;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=redhat.com (client-ip=170.10.129.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=jhladky@redhat.com; receiver=lists.ozlabs.org)
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp90N6TLmz2yDc
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 06:16:50 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275804;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
	b=GeXw0IchU3zHcD461j+sdKVrIwBXufsv97qdVIuwEQ7cQ7kPYLaGk6jLk4xwQQztjDuw7n
	0A4ad3V1N4sF6u/oRqTPEGpbeweh4JnvAiHO1JcIlcIkUQANQDl2xd368Dy0y3Y7gybsXX
	nEHU4VNpilWQMPiRUHdqEehkc88+VAs=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275804;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
	b=GeXw0IchU3zHcD461j+sdKVrIwBXufsv97qdVIuwEQ7cQ7kPYLaGk6jLk4xwQQztjDuw7n
	0A4ad3V1N4sF6u/oRqTPEGpbeweh4JnvAiHO1JcIlcIkUQANQDl2xd368Dy0y3Y7gybsXX
	nEHU4VNpilWQMPiRUHdqEehkc88+VAs=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275804;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
	b=GeXw0IchU3zHcD461j+sdKVrIwBXufsv97qdVIuwEQ7cQ7kPYLaGk6jLk4xwQQztjDuw7n
	0A4ad3V1N4sF6u/oRqTPEGpbeweh4JnvAiHO1JcIlcIkUQANQDl2xd368Dy0y3Y7gybsXX
	nEHU4VNpilWQMPiRUHdqEehkc88+VAs=
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-121-2kKbJkLeMwOOF4vTB8QXfg-1; Mon, 14 Dec 2026 19:16:21 +0000
X-MC-Unique: 2kKbJkLeMwOOF4vTB8QXfg-1
X-Mimecast-MFC-AGG-ID: 2kKbJkLeMwOOF4vTB8QXfg_1797275781
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f03d5f2a49so3009701e0c.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 11:16:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275781; x=1797880581;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
        b=P/FzgKoq0XqI3dtzUVRm+ssn98e6crIX5Xq0x9X5xPu0kcVYgiEagIvdyiG57y6Pmn
         vQwGEn44xb4y5+DBRI+as7BVUfO5PA1qNKErA3k8+1aU+bJzX6RdxfohlCtf5Q3Up0Xw
         ff2nBT3mj7xm+Jat566NmdaLj8sMrY0d3jUeJmyBuy/fXb1uVbNsk0tWJc82RsVtm+8/
         iO6IU1SWnqZmDcxfR1DBz97cR/sdKrxZWrU9cptYBmMEWTDjHhekKCyAKcn9824Nf0u8
         LsMNE0OFT6X55WpIwCjMaC7Q2F+A7ZlZ6+ye4fxzJNwDwvovJ8GZtxNm3wN96zqeJaZ7
         PJFw==
X-Forwarded-Encrypted: i=1; AL+hErGEVTyW8gLmYSyskybT+NY4GA29F0/abicddLoeXVtzgSdPVCSFOzDuz2pdbAFHfehD56eYS1stelKkPCw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGvnMxQ+UDEHWnSg5mYNGkpemyAOaLjrlpgEfsxVuE7EoqjpB/K
	Hpbod+Nz7FckNCTzwbTKWOMqqYasPmDFg6wO1mRyK3OTfslElIKKXLrNsVQC/0f5G/78S61j3dl
	+VA5G1XfpGjLYMOUYaUIUiuy0vJXcFFRcJa17LIj0HHrfpkzaQzWqN2Xfi/sKlP3TEOIxxphSSb
	lzHKDETPnZn/DH/dH68b5NVuNXTiupli6GRocHK1dO6w==
X-Gm-Gg: AZFdTZfN5kGok5Lpucl3v+9iIyOB1F8sGJZyWdCEFgWHtLipVjFNV5Ifc739+5Tp3Qx
	VqEwdZOYPEsR6Y/+VyxlPKPCkFvAiwKi0P6T4NnmNyXnVFJKnltpgq064lEyY+ENwPCuctevXc5
	po72dFWjbuu0Fz/1hA1UV02d9A5khoEsBjsnlJqHviIBr62e7NIhL148ABXF2XDKhpLKk=
X-Received: by 2002:a05:6123:2eb:b0:5d0:1207:b693 with SMTP id 71dfb90a1353d-5f17ea207eemr3986192e0c.1.1797275780442;
        Mon, 14 Dec 2026 11:16:20 -0800 (PST)
X-Received: by 2002:a05:6123:2eb:b0:5d0:1207:b693 with SMTP id
 71dfb90a1353d-5f17ea207eemr3986167e0c.1.1797275779926; Mon, 14 Dec 2026
 11:16:19 -0800 (PST)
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
References: <20261214104354.200832-1-sshegde@linux.ibm.com> <20261214104354.200832-2-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-2-sshegde@linux.ibm.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 14 Dec 2026 20:16:08 +0100
X-Gm-Features: Aa3M54pbuAj1v1D7WEuM3eLT-s0OqkuRoujqaXWWrrDDXzSp6wABmuPeVOnaMGg
Message-ID: <CAE4VaGD+jbN8YCh4mgNhEC8kbJKixFveGvYYi-OpFo9EGef9SA@mail.gmail.com>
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
X-Mimecast-MFC-PROC-ID: BO6rA2bUulz3m4HH2BxQGyRYUmxqd8tp5gE__JqxV6w_1797275781
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shrikanth,

Thanks for looking into this.

On Sat, Dec 12, 2026 at 4:37 PM Shrikanth Hegde wrote:
> Are you on powernv or powervm?

PowerNV, bare metal. The machine is an ic922 with 2x POWER9,
and the run's test properties record CPU_SCALING_DRIVER=powernv-cpufreq.

>> stress-ng sem regresses 29% on this machine, starting at the build
>> whose only kernel change is CONFIG_SCHED_CACHE=y.
>>
>>    34.1 M ops/s (CAS off) -> 26.8 M ops/s (CAS on)

> What's your scale value?

The knob is left at the default, aggr_tolerance=1, so
get_sched_cache_scale() returns 1 for both the capacity check (mul 256)
and the thread-count check (mul 1).

> With default, sd_llc_size = 4 since LLC is at SMT4 core.
> So effectively,
>         !(grp->nr_running_avg * 5 < scale * 4)
> So if the scale is 1, then almost always invalid_llc_nr == true.
> So it shouldn't aggregate.

The LLC spans more than one core on this machine, so the check
passes after all: the cache domain is a core pair, 8 CPUs.
lscpu (from the run's raw data):

  POWER9, altivec supported
  CPU(s):                160
  Thread(s) per core:    4
  Core(s) per socket:    20
  Socket(s):             2
  L2 cache:              10 MiB (20 instances)
  L3 cache:              200 MiB (20 instances)
  NUMA node(s):          2
  NUMA node0 CPU(s):     0-79
  NUMA node8 CPU(s):     80-159

and the first cache domain from lstopo --of console (trimmed; there
are 10 such domains per node, 20 in total):

  Machine (1019GB total)
    Package L#0
      NUMANode L#0 (P#0 507GB)
      L3 L#0 (10MB) + L2 L#0 (512KB)
        L1d L#0 (32KB) + L1i L#0 (32KB) + Core L#0
          PU L#0 (P#0)
          PU L#1 (P#1)
          PU L#2 (P#2)
          PU L#3 (P#3)
        L1d L#1 (32KB) + L1i L#1 (32KB) + Core L#1
          PU L#4 (P#4)
          PU L#5 (P#5)
          PU L#6 (P#6)
          PU L#7 (P#7)
      ...

Each L3+L2 domain holds two SMT4 cores, so a cache domain is a core
pair: 8 CPUs per LLC, 10 LLCs per node. sd_llc_size is 8, not 4. One
naming quirk you may find relevant for the cacheinfo work: hwloc
reports the L2 as 512KB here while lscpu/sysfs reports "L2 cache: 10
MiB (20 instances)", so the 10 MB slice appears under both names
depending on the reporting path.
With a stress-ng sem process keeping both its threads busy,
nr_running_avg settles at 1 (the integer average with divisor 2 never
reaches 2), so:

  !(1 * cpu_smt_num_threads * 5 < scale * sd_llc_size)
   = !(1 * 4 * 5 < 1 * 8 * 4)
   = !(20 < 32) = false, valid

so invalid_llc_nr() lets these processes through, and the capacity
check lets them through too: with llc_bytes == 0 a zero-footprint
process compares 0 < 0. Both gates pass, and the processes stay
aggregated.

> with scale == 1, one shouldn't see all threads on 1 SMT4 core,
> while other cores are completely idle. That is expected behaviour
> irrespective of SMT value.

To be precise, the packing is node-level, not within one core: the 32
busy threads of 16 instances end up on node 0's 20 SMT4 cores (9.3 of
its 10 LLCs, 18.3 cores in run averages), with node 8 essentially
empty (32.0 / 0.0 placement samples). Without CAS the same run
spreads to 21.2 / 10.8. The cost is staying confined to half the
machine with SMT4 sharing.

One more data point that may help: we ran the RSS-floor version of
these fixes (the precursor of patch 6/6, on a RHEL 9 backport of the
CAS series) through CI on both IC922s, and it does not recover the
sem loss: the patched kernel is -20..-23% vs the same backport built
without CONFIG_SCHED_CACHE, at both 16 and 40 instances, i.e. the
unpatched CAS level, while the same kernel recovers the analogous x86
case (lulesh on 2-socket EPYC 7542/7502: -0.7%/-0.6% vs the CAS-less
baseline, from -13.5%/-12.5% with CAS). So the RSS floor closes the
zero-estimate window on x86 but does not restore the spread on
Power9.

A same-boot A/B on the unpatched backport (CAS as in v7.2, before
these fixes) points at where to look: with aggr_tolerance=0, where
both gates refuse every process (scale == 0 makes invalid_llc_nr()
refuse all), the threads still stay packed, while enabled=0 spreads
them. So a CAS path steers refused processes. From reading the code,
two candidates: the balancer-side checks migrate_llc_task_wrong_dst()
and migrate_degrades_llc() in fair.c, and the fact that the refused
branch of task_cache_work() resets grp->cpu but never
p->preferred_llc.

I saw your "Move powerpc to generic cacheinfo" series today. If I read
the cover letter right, it is the missing data layer for exactly this:
with struct cpu_cacheinfo populated, llc_bytes stops being 0 and the
"disabled on PowerPC for now" state can retire. Two things our IC922
data suggests it does not cover by itself: the zero-footprint window
(a process that never takes NUMA faults still fails the capacity check
open even with a real llc_bytes, which is what the RSS-floor patch in
Chen Yu's series addresses), and the residual steering above, which
lives on the scheduler side. One thing worth testing once both series
meet: with a real ~10 MiB core-pair L2, the small-RSS sem processes
would pass the capacity check legitimately, so the packing outcome
will be decided by the balancer side rather than the capacity check.
We can apply both series as posted, without waiting for them to
merge, and run the combination on the IC922s: your cacheinfo series
first, then Chen Yu's footprint series on top, and the same-boot sem
A/B above (enabled 1 vs 0, and aggr_tolerance=0 for the refused-
process case).

Happy to share the placement and per-task NUMA-fault snapshots, and to
run any experiment you want on the IC922s.

Jirka


