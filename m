Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9B1606A32F
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=On90ZWEU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkX2273Zzz2xqv;
	Wed, 09 Dec 2026 08:20:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796764842;
	cv=none; b=WYatUJr8pJSfAC1T6pcjj4pNYyE4t9eVtQ9wQQYlsGAVJVz/4Sa+vTSZJtLG8AKXO62GRquH5IAhSBteFOKKmu16hcpBc0BK9XVrIKM7WmddZUfSTp+zRkRJIPdJoQ0lvdSMxuf/adcVTfm4fe7jIgFh9iW0Sma01ulES6wAOX7wZFUVij4qQvuBbLnJ5QvxoBnWp17IZgvgCOLlxXNp9M4sN0/o3qcOM2/HoLxOFFufpFnTAmyav16SwQuVihAdyX/TLWkGKGK5zGPzICL4kVBDVfJB+RKNgGXIH1C3cj0/FHdLhXS7fWe/JM8q2dRybWtTc+n2l+Hn3w2Xjm7MHA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796764842; c=relaxed/relaxed;
	bh=RIzGZhJ6assMvmfAqH8iEYPOSm4MsYHDKmLDsRlVTJU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=baYZMoswjQ32fGv1c6jK5oDPevheABd2CMULU4qWHMwo/X+8hp8YWG+EbTKxo3ylVZ75vgmiIPfTshnrc68J8XvGql0vdrhgut+nfM7DfhlIqmBRhKEYIdAgHAB3mHeC5upjhwKN1EPA4yNez2RxBKQJfmKV8jSLILEdU2oNVJozEuqr2z9TQ+ogCvUv/GGeXicOCpgy0giiKHf23t0Bvhw3SB0aNqa0eeE530sX3vnfcKKQRfxd5uLG7FxPqfbvJ/YF20IxKYC76djC0TF7GmXbzA9X5JXKcC2fhEOM8c4+rk3SIc8TMchHXdcsizWOvSUiQL9b49ej+CNZK5O2WA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=On90ZWEU; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=On90ZWEU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkX2201qwz2xjh
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 08:20:41 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 54DE941593;
	Tue,  8 Dec 2026 21:20:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33E411F0092B;
	Tue,  8 Dec 2026 21:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764839;
	bh=RIzGZhJ6assMvmfAqH8iEYPOSm4MsYHDKmLDsRlVTJU=;
	h=From:To:Cc:Subject:Date;
	b=On90ZWEULA5hWo1/woPo7zWCujCrX8yOLNryVOoQ4T7xMsibEvwcYZ2Nor8S43h+X
	 YvaIi2194rTZ9Z3lPbujLCJQCu6LwgQbrkrO6dupeJsblkoYQU06ChoZuNlkz/nNYB
	 hRkr/bfsX/WBKxpjdARgIlg7YRs5oclQh0JmCn9a6Pmo5xHS2ENzRBgScNJjURzC/s
	 g8i0UODIXQ6vwy3B1ERXC9JjyEXZ83pGC/47X7EJm8udnGbaLq8wtlU7yBRnkJNirB
	 xQHzF3GqpGwOHnoVoHU6LWkwm5yEHQbzvlV4CnxDVmHJ/W4NAzGUjN9SaPaYYOJBvc
	 TvoeE6XAIwNUw==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	live-patching@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	ojeda@kernel.org,
	david.laight.linux@gmail.com,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	Juergen Gross <jgross@suse.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	bpf@vger.kernel.org,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	rcu@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Dennis Zhou <dennis@kernel.org>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	loongarch@lists.linux.dev,
	Russell King <linux@armlinux.org.uk>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org,
	Yoshinori Sato <ysato@users.sourceforge.jp>,
	Rich Felker <dalias@libc.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	linux-sh@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Guo Ren <guoren@kernel.org>,
	linux-csky@vger.kernel.org,
	Michal Simek <monstr@monstr.eu>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>,
	linux-parisc@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	Chris Zankel <chris@zankel.net>,
	Max Filippov <jcmvbkbc@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	Marc Zyngier <maz@kernel.org>,
	Anup Patel <anup@brainfault.org>,
	linux-pm@vger.kernel.org
Subject: [PATCH v4 00/31] Move notrace from inline to __always_inline
Date: Tue,  8 Dec 2026 13:19:52 -0800
Message-ID: <20261208212023.2149318-1-song@kernel.org>
X-Mailer: git-send-email 2.53.1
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
functions"), every function marked inline is also notrace. When the
compiler does not inline such a function, the out-of-line copy cannot
be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
be livepatched. This series moves notrace from inline to
__always_inline, so these copies become traceable. __always_inline
functions, which are mostly low-level helpers, stay untraced.

In v3, patches 1-21 added notrace to the inline helpers that must stay
untraced. Peter pointed out that nothing checks these annotations, and
Steven suggested making the helpers __always_inline instead, since they
are on hot paths anyway. v4 does that: patches 1-30 make the helpers
__always_inline, which implies notrace, so they are inlined into their
callers and no traceable copy can appear when the compiler changes its
inlining decisions. An out-of-line copy of an __always_inline function
exists only when its address is taken (for example by pv_ops) or when
it has external linkage, and it stays untraced because notrace stays on
__always_inline, as Masami and Steven agreed. Only __do_trace_##name(),
the slow path of a tracepoint, gets notrace instead, because always
inlining it would copy the SRCU read-side section and the probe call
into every tracepoint call site.

 - 1-2: x86 paravirt native helpers, and the helpers used by resume and
   kexec.
 - 3-6: helpers used by bpf_spin_lock, the BPF trampoline and
   bpf_mem_alloc, where an fentry program on one of them could
   deadlock, recurse without bound or corrupt the free lists.
 - 7-10 (new): the per-CPU, atomic and local_t helpers that these BPF
   paths and the NMI-safe SRCU readers use on arm64, powerpc,
   loongarch, arm, mips and sh.
 - 11-12: tracepoint and SRCU helpers used by tracing.
 - 13-17: helpers used by ftrace recursion protection: the accessors
   behind preempt_count() and current on arm64, powerpc, csky, mips, sh
   and microblaze, the Tiny RCU rcu_is_watching(), and the
   tracing_gen_ctx helpers.
 - 18-21 (new): the arch irqflags helpers, function_graph_enter() and
   related helpers, the powerpc NMI ftrace state helpers, and the
   livepatch instruction pointer setters on powerpc and loongarch.
 - 22-24: helpers called by notrace code in the trace clocks,
   core_kernel_text() and the nofault accessors.
 - 25-30: helpers that noinstr code calls while RCU is not watching or
   before NMI entry: exception_enter(), the thread flag helpers, and
   helpers on arm64, powerpc and riscv, including the arm64 stack
   unwinder helpers.
 - 31: move notrace from inline to __always_inline.

To find these helpers, I compared builds with and without patch 31, and
listed the functions that become traceable and are called from code
without an fentry call (notrace, noinstr, cpuidle, or built without
-pg). I did this on x86_64 (gcc), and arm64, powerpc, riscv and s390
(clang), both with normal builds and with -fno-inline, so the list also
covers helpers that the compiler happens to inline today. For
architectures I cannot build here (loongarch, arm, mips, sh, csky,
microblaze, parisc, xtensa), I followed the calls from the generic
ftrace recursion paths and the arch notrace functions in the source.
The remaining untraced callers are noinstr code that calls the helpers
while RCU is watching or inside instrumentation_begin()/end(),
__schedule(), the TRACE_EVENT() output functions, and code built
without -pg.

Making the helpers __always_inline changes code generation. vmlinux
function bytes change by -2027 (x86_64 gcc, CONFIG_PARAVIRT_XXL), -1176
(x86_64 gcc defconfig), -697 (x86_64 clang), +464 (arm64), -714
(riscv), +5108 (ppc64le) and -312 (s390). With the whole series, 740,
1467, 1432, 1156 and 1669 more functions are traceable on x86_64
(CONFIG_PARAVIRT_XXL, gcc 11.5), arm64, powerpc, riscv and s390
defconfigs (clang 22). The compiler now fully inlines a few static
functions that it did not inline before, e.g. get_cpuid_mode() on
x86_64, so they are no longer traceable, and patch 28 makes the arm64
unwind_find_stack() __always_inline.

In QEMU, on x86_64 with CONFIG_PARAVIRT_XXL (gcc 11.5) and the whole
series, S3 suspend/resume, CPU hotplug and the hibernation snapshot
path (there is no swap, so the image is not written) pass with ftrace
on all native_* functions; kexec repeated 144 times in 200 seconds
passes with ftrace on all functions; and the function and
function_graph tracers on the newly traceable functions and on all
functions show no warnings. The series builds without warnings for
x86_64 (gcc and clang), i386, arm64, riscv, powerpc and s390, and
ppc32 compiles. I could not build loongarch, arm, mips, sh, csky,
microblaze, parisc or xtensa.

Changes v3 => v4:
 - Make the helpers __always_inline instead of adding notrace (Peter
   Zijlstra, Steven Rostedt). Only __do_trace_##name() is marked
   notrace.
 - Cover inline helpers in non-tracing headers that ftrace callbacks
   call before recursion protection (Masami Hiramatsu): the arch
   irqflags helpers, microblaze current_thread_info(), and
   in_gate_area_no_mm(). Also function_graph_enter(),
   ftrace_graph_is_dead() and arch_ftrace_get_regs() in
   <linux/ftrace.h> (Steven Rostedt).
 - Add the per-CPU, atomic and local_t helpers used by the BPF paths
   and the NMI-safe SRCU readers on arm64, powerpc, loongarch, arm,
   mips and sh, the seqcount write helpers used by u64_stats, Tiny
   SRCU, the powerpc NMI ftrace state helpers, and the livepatch
   instruction pointer setters on powerpc and loongarch.
 - Keep <linux/compiler_attributes.h> standalone: define
   __always_inline in <linux/compiler_types.h> after notrace, and
   define it again for the powerpc boot wrapper (Miguel Ojeda, kernel
   test robot).
 - Update Documentation/trace/ftrace.rst in patch 31.
 - Replace __inline__ on the changed lines (Christophe Leroy).
 - Add Reviewed-by from Paul E. McKenney to patch 16. The patch now
   uses __always_inline instead of notrace, with the same effect on
   this one-line stub.

v3: https://lore.kernel.org/all/20261201042201.3199928-1-song@kernel.org/
v2: https://lore.kernel.org/all/20261023011049.1164625-1-song@kernel.org/
v1: https://lore.kernel.org/all/20261021222255.3124940-1-song@kernel.org/

Song Liu (31):
  x86/paravirt: Make the native pv_ops helpers __always_inline
  x86: Make the CPU state helpers used by resume and kexec
    __always_inline
  bpf: Make bpf_spin_lock helpers __always_inline
  bpf: Make the BPF trampoline helpers __always_inline
  bpf: Make the bpf_mem_alloc fast path helpers __always_inline
  u64_stats: Make the update helpers used by BPF __always_inline
  arm64: Make the percpu and cmpxchg helpers __always_inline
  powerpc: Make the atomic and local_t helpers __always_inline
  loongarch: Make the atomic and local_t helpers __always_inline
  arm, mips, sh: Make the atomic helpers __always_inline
  tracepoint: Mark __do_trace_##name() notrace
  srcu: Make the fast notrace read-side helpers __always_inline
  arm64: Make the preempt count helpers __always_inline
  powerpc, csky, mips, sh: Make the current accessors __always_inline
  microblaze: Make current_thread_info() __always_inline
  rcu: Make the Tiny RCU rcu_is_watching() __always_inline
  tracing: Make the tracing_gen_ctx helpers __always_inline
  irqflags: Make the arch irqflags helpers __always_inline
  ftrace: Make function_graph_enter() and related helpers
    __always_inline
  powerpc: Make the NMI ftrace state helpers __always_inline
  powerpc, loongarch: Make the livepatch IP setters __always_inline
  ktime: Make ktime_to_ns() __always_inline
  kallsyms: Make the kernel text address checks __always_inline
  uaccess: Make pagefault_disable() and pagefault_enable()
    __always_inline
  context_tracking: Make exception_enter() and exception_exit()
    __always_inline
  thread_info: Make the thread flag helpers __always_inline
  arm64: Make helpers called from noinstr code __always_inline
  arm64: Make the stack unwinder helpers __always_inline
  powerpc: Make helpers called from noinstr code __always_inline
  riscv: Make helpers called from noinstr code __always_inline
  compiler_types: Move notrace from inline to __always_inline

 Documentation/trace/ftrace.rst             |  6 +-
 arch/arm/include/asm/atomic.h              | 43 +++++++-------
 arch/arm/include/asm/irqflags.h            | 18 +++---
 arch/arm/include/asm/processor.h           |  2 +-
 arch/arm64/include/asm/arch_gicv3.h        |  2 +-
 arch/arm64/include/asm/cmpxchg.h           | 18 +++---
 arch/arm64/include/asm/cpufeature.h        |  6 +-
 arch/arm64/include/asm/memory.h            |  2 +-
 arch/arm64/include/asm/mmu.h               |  2 +-
 arch/arm64/include/asm/percpu.h            | 17 +++---
 arch/arm64/include/asm/preempt.h           | 12 ++--
 arch/arm64/include/asm/ptrace.h            |  2 +-
 arch/arm64/include/asm/stacktrace.h        | 18 +++---
 arch/arm64/include/asm/stacktrace/common.h | 24 ++++----
 arch/arm64/include/asm/vdso/processor.h    |  2 +-
 arch/arm64/include/asm/virt.h              |  4 +-
 arch/csky/include/asm/irqflags.h           | 12 ++--
 arch/csky/include/asm/thread_info.h        |  2 +-
 arch/loongarch/include/asm/atomic-amo.h    | 16 +++--
 arch/loongarch/include/asm/atomic-llsc.h   |  8 ++-
 arch/loongarch/include/asm/atomic.h        |  8 +--
 arch/loongarch/include/asm/irqflags.h      | 14 ++---
 arch/loongarch/include/asm/local.h         | 14 ++---
 arch/loongarch/include/asm/ptrace.h        |  2 +-
 arch/microblaze/include/asm/thread_info.h  |  2 +-
 arch/mips/include/asm/atomic.h             |  8 +--
 arch/mips/include/asm/irqflags.h           | 14 ++---
 arch/mips/include/asm/smp.h                |  2 +-
 arch/mips/include/asm/thread_info.h        |  2 +-
 arch/parisc/include/asm/irqflags.h         | 14 ++---
 arch/powerpc/boot/decompress.c             |  1 +
 arch/powerpc/include/asm/atomic.h          | 40 +++++++------
 arch/powerpc/include/asm/bitops.h          | 39 +++++++------
 arch/powerpc/include/asm/cmpxchg.h         |  5 +-
 arch/powerpc/include/asm/current.h         |  2 +-
 arch/powerpc/include/asm/entry-common.h    | 38 ++++++------
 arch/powerpc/include/asm/ftrace.h          |  8 +--
 arch/powerpc/include/asm/hw_irq.h          | 68 +++++++++++-----------
 arch/powerpc/include/asm/interrupt.h       |  2 +-
 arch/powerpc/include/asm/io.h              | 32 ++++++----
 arch/powerpc/include/asm/local.h           | 16 ++---
 arch/powerpc/include/asm/plpar_wrappers.h  |  2 +-
 arch/powerpc/include/asm/ptrace.h          | 22 +++----
 arch/powerpc/include/asm/reg.h             |  4 +-
 arch/powerpc/include/asm/rtas.h            | 10 ++--
 arch/powerpc/include/asm/synch.h           |  6 +-
 arch/powerpc/include/asm/thread_info.h     |  4 +-
 arch/riscv/include/asm/cpuidle.h           |  2 +-
 arch/riscv/include/asm/irqflags.h          | 14 ++---
 arch/riscv/include/asm/processor.h         |  2 +-
 arch/riscv/include/asm/vdso/processor.h    |  2 +-
 arch/riscv/include/asm/vector.h            |  8 +--
 arch/sh/include/asm/atomic-grb.h           |  7 ++-
 arch/sh/include/asm/atomic-irq.h           |  7 ++-
 arch/sh/include/asm/atomic-llsc.h          |  7 ++-
 arch/sh/include/asm/cmpxchg-cas.h          |  2 +-
 arch/sh/include/asm/cmpxchg.h              |  2 +-
 arch/sh/include/asm/thread_info.h          |  2 +-
 arch/x86/include/asm/cpuid/api.h           |  4 +-
 arch/x86/include/asm/desc.h                | 21 +++----
 arch/x86/include/asm/gsseg.h               |  4 +-
 arch/x86/include/asm/io.h                  |  2 +-
 arch/x86/include/asm/io_bitmap.h           |  2 +-
 arch/x86/include/asm/local.h               |  8 +--
 arch/x86/include/asm/msr.h                 |  8 +--
 arch/x86/include/asm/paravirt-spinlock.h   |  2 +-
 arch/x86/include/asm/paravirt.h            | 20 +++----
 arch/x86/include/asm/pgalloc.h             |  2 +-
 arch/x86/include/asm/pgtable_64.h          | 10 ++--
 arch/x86/include/asm/processor.h           |  2 +-
 arch/x86/include/asm/segment.h             |  4 +-
 arch/x86/include/asm/special_insns.h       |  8 +--
 arch/xtensa/include/asm/irqflags.h         | 14 ++---
 drivers/cpuidle/cpuidle-riscv-sbi.c        |  4 +-
 include/asm-generic/atomic.h               | 16 +++--
 include/asm-generic/irqflags.h             | 10 ++--
 include/asm-generic/mmiowb.h               |  2 +-
 include/asm-generic/sections.h             |  4 +-
 include/linux/bpf.h                        |  8 +--
 include/linux/compiler_attributes.h        | 11 ----
 include/linux/compiler_types.h             | 18 +++++-
 include/linux/context_tracking.h           |  8 +--
 include/linux/ftrace.h                     |  8 +--
 include/linux/kallsyms.h                   |  2 +-
 include/linux/ktime.h                      |  2 +-
 include/linux/llist.h                      | 16 ++---
 include/linux/mm.h                         |  2 +-
 include/linux/percpu-refcount.h            | 12 ++--
 include/linux/rcupdate.h                   | 14 ++---
 include/linux/rcupdate_trace.h             |  4 +-
 include/linux/rcutiny.h                    |  2 +-
 include/linux/sched.h                      |  8 +--
 include/linux/seqlock.h                    | 16 ++---
 include/linux/srcu.h                       | 10 ++--
 include/linux/srcutiny.h                   | 12 ++--
 include/linux/srcutree.h                   |  2 +-
 include/linux/thread_info.h                | 14 ++---
 include/linux/trace_events.h               |  6 +-
 include/linux/tracepoint.h                 |  4 +-
 include/linux/u64_stats_sync.h             | 30 +++++-----
 include/linux/uaccess.h                    |  4 +-
 kernel/bpf/helpers.c                       | 12 ++--
 102 files changed, 532 insertions(+), 490 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.53.1-Meta


