Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F05F606DBCF
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lnY91bl6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfMRJ1sm9z3fF2;
	Wed, 02 Dec 2026 13:39:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::448"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796179180;
	cv=none; b=B4FOc3K9oMLqBU+3EffJ4GadVIRWPdSERONodBmb5cZAaCGhg60Hdcy5SOnv8i0m0TTyJuuv/WvyNBcNzkKqSvp6xSJUGF1BP7GQrKxtXoN1AY2RqxvI9z6zCs6l0ImG1wNmhCA9moOOo+QxdROzcwQLtuJKWZQFOjzwxbbeV7IIlOyyzgplmUOUoOySB7RTmjClDmW5RIQ5jpUa19O6yYELSAq0O0b3v3aUVUHmYlIKqNKEy3gDqCvMl05gNhS/FWEdZM9gvvG1xtW8tYQs3sfAHrLRrs3BuBXbbQSNaEFxKP4KQ/58Lore4R/gXQETqN5w2pyBtd+1bs7TuGUX4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796179180; c=relaxed/relaxed;
	bh=E442JYo85y3qiFHINqVIiTjIuoKvNijr60QcWJGv6Ro=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=MuJMcSGs0lfKyGBrpNu6iKCkwV6EP77T0hrI1TprhjlsoOc9xT29tO1TZhirFwLM3c2ph6OfjIM4/uC0G/V5Ff/ZBYseyslbMVFCyiEd3JV/DftT4AhKSQ2IlDRRxbDTOMRjYSBM0W7C+iLZk+DUhJWKmh03jqtfDCz8M7uRqoc0qnejukLvof0ZRkFhPNdb2+YfvscRozX9IWoly7uYd5JgCZDMzpyp+Ny81y+8lfeMVFgae/voIwd4ud9aSu47VEax3suYVYYmAEWLVZx8mZNP3p1eguxOhlTYNFZOuC9mxueOAKhkZJPkpCM08IcvgD/hfMVz95Cls4qGh/hn/g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lnY91bl6; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::448; helo=mail-pf1-x448.google.com; envelope-from=36yqpawokdja3d18e01d8708805y.w86527eh99w-xyf52cdc.8j5uvc.8b0@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lnY91bl6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--jthoughton.bounces.google.com (client-ip=2607:f8b0:4864:20::448; helo=mail-pf1-x448.google.com; envelope-from=36yqpawokdja3d18e01d8708805y.w86527eh99w-xyf52cdc.8j5uvc.8b0@flex--jthoughton.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x448.google.com (mail-pf1-x448.google.com [IPv6:2607:f8b0:4864:20::448])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfMRH4hp7z3fKb
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 13:39:39 +1100 (AEDT)
Received: by mail-pf1-x448.google.com with SMTP id d2e1a72fcca58-89fb6a45c48so9805222b3a.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 18:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179177; x=1796783977; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E442JYo85y3qiFHINqVIiTjIuoKvNijr60QcWJGv6Ro=;
        b=lnY91bl6sPBJ1uthjcNeB0ZY/b1KDIPmdVS+HIVz7erPgMXZqYRoxefEcD/gMnvOzI
         Rj84i9In1Os/q7geSu3qDYaE5W3m0AWcMnraD2OrWu9On5cV58aZvKjKXGhFvT+ay6ka
         HdMBMzi1B1m/hiHSvMM0YmSuEsGmMVguFnkBlJ2IN1p8SXomUFk2kMiodnJW2Ri1jtDJ
         +W6g7xAMwZVbrDV5eH+i3zGYZ6ImYbNg18oTEErSMz1hMXXu8IZcLjYkBw0mnh+bj2a8
         7ia51HllKF8ik+0hc5pf07Uu0z4xm8rjs4qDFRXKrNiCXHDDz5y/ivNoFXmQ2vBIzllV
         VChA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179177; x=1796783977;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E442JYo85y3qiFHINqVIiTjIuoKvNijr60QcWJGv6Ro=;
        b=PBWSNa0++5+SzQijalKXe4CeIOQX4qSsjSwbI2VWAr4ucb+9Xm8McxiU7STD7wJXDY
         LXrMXMnjRgL4ZWaqwkTp78daABiWtgZ+Y6WC1vh8UCIIObPDxvC/svS6HfpxZgTFYRkz
         XsSkYPE4aArPKc6e//JMCMANY9QsMLMRgzWZaoSWiNRgHdzEC2Sgwqw8W2fMSWgEy6m1
         qlfBFF0PABWpdLCD4b+rB0MMfmWPRTvXon3XQuPsEL1CWq/PxnnJbiSM5Rdg7QcukiN/
         s0wW+1DHYchCrFvqzVV2DvAZ5lRX5djqDVXPx5bqUiRnDTb5gQAj8INcVfg3kvyG+70c
         G1Uw==
X-Forwarded-Encrypted: i=1; AL+hErEHHm/gLvKOwUlhahBcFll5deJrqMxW8vw9d9zR6eN5bn5pCUOQo2a5tlELf7h7hKhUKG4k4HO+zWn6Xfg=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+MkF1ldTYTGM5GMsQSukiFhCudAjCtksOBXMWIKTwlGLnY3UOu
	CCyuBE3Xsj0O8UpGdLXN9UN3wViTFO3+CM0PQT1LB2A1ragn0PV2PS9wQsUD8uM671/dm+7Oury
	HDCycSsYhH1KR7AQQzbbdhg==
X-Received: from pfbld1.prod.google.com ([2002:a05:6a00:4f81:b0:88f:f68e:660b])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4407:b0:89e:cfbb:e8a2 with SMTP id d2e1a72fcca58-8c8793b7dd6mr36946682b3a.4.1796179177082;
 Tue, 01 Dec 2026 18:39:37 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:15 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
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
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-9-jthoughton@google.com>
Subject: [PATCH v2 08/12] powerpc/perf: Don't read user memory without an mm
 in BHRB decoding
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

power_pmu_bhrb_to() reads the branch instruction at a user address to
compute the branch target of a BHRB entry. It runs from the PMU
interrupt.

The BHRB is cleared when a task is scheduled in, but not when a task
exits, so between exit_mm() and its final schedule, an exiting task can
still have its own user branches in the BHRB. On ISA v3.1, which only
records user branches, they stay there for the rest of the exit; on
older processors, the kernel's own branches push them out after a
while. If a CPU-wide event with a branch stack samples the task in that
window, e.g. during exit_files() or exit_task_work(), power_pmu_bhrb_to()
reads one of those user addresses with current->mm == NULL. (The task's
own events are already gone, as perf_event_exit_task() runs before
exit_mm().)

This doesn't read another task's memory: the mm that is still loaded is
the exiting task's own, so the read either faults, if exit_mmap() has
already torn it down, or returns the right instruction, if another
thread still uses the mm. But a later patch in this series makes the
uaccess helpers warn when current->mm is NULL, and this path can be
reached by anyone allowed to open CPU-wide events (CAP_PERFMON, or a
low enough perf_event_paranoid), so it must not get there.

Check for a NULL current->mm first, and treat it like a failed read.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/powerpc/perf/core-book3s.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/powerpc/perf/core-book3s.c b/arch/powerpc/perf/core-book3s.c
index 10ded865583c..88425e40854c 100644
--- a/arch/powerpc/perf/core-book3s.c
+++ b/arch/powerpc/perf/core-book3s.c
@@ -471,6 +471,13 @@ static __u64 power_pmu_bhrb_to(u64 addr)
 		return branch_target(&instr);
 	}
 
+	/*
+	 * The PMU interrupt may hit a task without an mm, e.g. a kernel
+	 * thread, which has no user memory to read.
+	 */
+	if (!current->mm)
+		return 0;
+
 	/* Userspace: need copy instruction here then translate it */
 	if (copy_from_user_nofault(&instr, (unsigned int __user *)addr,
 			sizeof(instr)))
-- 
2.56.1.911.g883d8bcb20-goog


