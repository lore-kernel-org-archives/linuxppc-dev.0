Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65241606A336
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7MCf6Np
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkX5J0tYXz2ynf;
	Wed, 09 Dec 2026 08:23:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796765012;
	cv=none; b=mfjz1FM7wn5SRIYXWgTgwZhZzrJE6ZJc7YNcmxtRq0Q8VAjSpwBrSlriecIem8usCv1rZELoWYALkzf0F2zTX18S8+wIZ2Oi63dmf/K/DaMmdNSwGDkOVEL8f22n1EScPldjJq8ETvYoRlII1oFwZcFety9p5kT5v/D83CiFxCTLxNRp49TYmvlKhU7gLVjN28ltTecjmjnKmrOL+D9PIcUUxZBPNTZGnsGYH40dCF1rA4nJUjM9x9p0+b2zko2ZK52MSK16CZaLaGfCF1pmfJVgDm6UtRPQWDkfM6fDxDnSV3WQHUN+E61BXb50ObVegX9YMTEMX7sPt9NN6lH4Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796765012; c=relaxed/relaxed;
	bh=ogA/LUO7wiFCpLgkuOjYRx8uGD3DpjsMd5AMd4b7wk0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=mc3CSZUMvo0pkpScNCPBAva8tXPthP5TMgHI+AcSXn4yblqvwZJkdZTycx6ZOxAaqbx2SOFFVnTsHU7m4y6rK3AlcVguK+3eJ7WjbSHJFuMHCThNIpQNOsN9uH+FWiWSMaxbFExMiFDzVd+PE6wRNi8it0KOVEls2R0sO/VhpIM01FZahGNuBfGBPKt1V2Os8YCZDTQfT6/wgRZmCEVXNW7UiFnJkcpw7lgHcIHW+CaEklbwkTuxbqCsJp0l7OorqxQHRGGBxIwb7a0zfjp32Z1U9WocwT82XSXveVsCHfNyc2IyK8okDgp34ZfwI/WzzI8ahx0Vs7VcrSyeSFWYmw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7MCf6Np; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7MCf6Np;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkX5G6DW5z2xyj
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 08:23:30 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5F6F8434F3;
	Tue,  8 Dec 2026 21:23:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69B41F00A12;
	Tue,  8 Dec 2026 21:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765009;
	bh=ogA/LUO7wiFCpLgkuOjYRx8uGD3DpjsMd5AMd4b7wk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k7MCf6Np6LNzI1pRSlb8uen1f5sNzFdpMu07bSZl9Zfz3irlgeVaQlNx3K/OoW+NG
	 7qhcjr3uLqeSC4iK8kjgsq7tFgQn3YcYbwCkJ4hDK9UCck38S/QSr//5z+gHaXJK5g
	 EylwhXF24lVX7dNcL/9/ryLxbFEH05WvAuM0DmAh2u3QzNFWuuuJb4BRI8oEFvBPzP
	 JcNx7aV8hrfokJqzkSRmpcxh89DXRw2xB/Q87mmDNRwC05rIILHFPXcipkULeR0rWX
	 Q3AfJT9ew4q1Q0SYPujuwbjDHm6sQnJZF0FfwpXxPeoEbDP5qosQ9p1MwsQSVJIJc9
	 i3NP7YfmGI1Pw==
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
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v4 31/31] compiler_types: Move notrace from inline to __always_inline
Date: Tue,  8 Dec 2026 13:20:23 -0800
Message-ID: <20261208212023.2149318-32-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208212023.2149318-1-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 45959ee7aa64 ("ftrace: Do not function trace inlined functions")
added notrace to the inline macro. At the time, inline was only a hint
with CONFIG_OPTIMIZE_INLINING, and whether a given inline function got
an mcount call depended on the gcc version. Some functions that must
not be traced, such as the paravirt native_*() helpers, were marked
inline and relied on being inlined, so a different gcc could silently
break the function tracer. Making all inline functions notrace removed
that dependency on the compiler.

That trade-off no longer makes sense. CONFIG_OPTIMIZE_INLINING was made
always on by commit ac7c3e4ff401 ("compiler: enable
CONFIG_OPTIMIZE_INLINING forcibly") and removed by commit 889b3c1245de
("compiler: remove CONFIG_OPTIMIZE_INLINING entirely"). The compiler
also inlines static functions that are not marked inline, and creates
.constprop, .isra and .part clones, so the set of traceable functions
already depends on the compiler. notrace on inline does not make it
consistent. It only hides the inline functions that the compiler chose
not to inline. Hidden functions cannot be traced with ftrace or used
as BPF fentry/fexit targets. They also cannot be livepatched, because
livepatch redirects functions through ftrace, so a fix to one of them
has to be shipped by livepatching its callers instead.

A function that must not be traced should say so. The previous patches
make the inline helpers that relied on inline implying notrace
__always_inline, which implies notrace: the x86 paravirt native helpers
and the helpers used by resume and kexec, the helpers used by
bpf_spin_lock, the BPF trampoline and bpf_mem_alloc, including the
per-CPU, atomic and local_t helpers they use, and the helpers used by
ftrace recursion protection, the function graph entry code, the powerpc
NMI entry code, livepatch, fast SRCU, the trace clocks, the irqflags
helpers, core_kernel_text() and the nofault accessors, and the helpers
that noinstr code calls on arm64, powerpc and riscv, including the
generic exception_enter(), exception_exit() and thread flag helpers and
the arm64 stack unwinder helpers. Only __do_trace_##name(), the slow
path of a tracepoint, is marked notrace instead, because always
inlining it would copy the SRCU read-side section and the probe call
into every tracepoint call site.

Keep notrace on __always_inline. Such functions are meant to be inlined
into their callers. An out-of-line copy exists only when the address of
the function is taken or when it has external linkage, and those copies
are mostly low-level helpers used by entry, context switch and tracing
code. For example, pv_ops points to the x86 native helpers. The previous
patches rely on this.

notrace depends on the configuration, and <linux/compiler_attributes.h>
must not depend on it, so move the __always_inline definition to
<linux/compiler_types.h>, after notrace. The powerpc boot wrapper
includes only <linux/compiler_attributes.h>, so define __always_inline
for the decompressor there again, as it did before commit 77433830ed16
("powerpc: boot: include compiler_attributes.h").

Update Documentation/trace/ftrace.rst, which says that inline functions
are not traced.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 Documentation/trace/ftrace.rst      |  6 +++---
 arch/powerpc/boot/decompress.c      |  1 +
 include/linux/compiler_attributes.h | 11 -----------
 include/linux/compiler_types.h      | 18 ++++++++++++++++--
 4 files changed, 20 insertions(+), 16 deletions(-)

diff --git a/Documentation/trace/ftrace.rst b/Documentation/trace/ftrace.rst
index 9423722848c6..ac5aa69f28b5 100644
--- a/Documentation/trace/ftrace.rst
+++ b/Documentation/trace/ftrace.rst
@@ -2998,9 +2998,9 @@ calls "__fentry__" instead of "mcount". Which is called before
 the creation of the stack frame.
 
 Note, not all sections are traced. They may be prevented by either
-a notrace, or blocked another way and all inline functions are not
-traced. Check the "available_filter_functions" file to see what functions
-can be traced.
+a notrace, or blocked another way, and functions that are inlined into
+their callers or marked __always_inline are not traced. Check the
+"available_filter_functions" file to see what functions can be traced.
 
 A section called "__mcount_loc" is created that holds
 references to all the mcount/fentry call sites in the .text section.
diff --git a/arch/powerpc/boot/decompress.c b/arch/powerpc/boot/decompress.c
index 6835cb53f034..c59b97694804 100644
--- a/arch/powerpc/boot/decompress.c
+++ b/arch/powerpc/boot/decompress.c
@@ -21,6 +21,7 @@
 
 #define STATIC static
 #define INIT
+#define __always_inline inline __attribute__((__always_inline__))
 
 /*
  * The build process will copy the required zlib source files and headers
diff --git a/include/linux/compiler_attributes.h b/include/linux/compiler_attributes.h
index 476c4c560d17..369e0d830c53 100644
--- a/include/linux/compiler_attributes.h
+++ b/include/linux/compiler_attributes.h
@@ -43,17 +43,6 @@
  */
 #define __alloc_size__(x, ...)		__attribute__((__alloc_size__(x, ## __VA_ARGS__)))
 
-/*
- * Note: users of __always_inline currently do not write "inline" themselves,
- * which seems to be required by gcc to apply the attribute according
- * to its docs (and also "warning: always_inline function might not be
- * inlinable [-Wattributes]" is emitted).
- *
- *   gcc: https://gcc.gnu.org/onlinedocs/gcc/Common-Function-Attributes.html#index-always_005finline-function-attribute
- * clang: mentioned
- */
-#define __always_inline                 inline __attribute__((__always_inline__))
-
 /*
  * The second argument is optional (default 0), so we use a variadic macro
  * to make the shorthand.
diff --git a/include/linux/compiler_types.h b/include/linux/compiler_types.h
index c5921f139007..2566f8f9a168 100644
--- a/include/linux/compiler_types.h
+++ b/include/linux/compiler_types.h
@@ -217,6 +217,21 @@ struct ftrace_likely_data {
 #define notrace			__attribute__((__no_instrument_function__))
 #endif
 
+/*
+ * Note: users of __always_inline currently do not write "inline" themselves,
+ * which seems to be required by gcc to apply the attribute according
+ * to its docs (and also "warning: always_inline function might not be
+ * inlinable [-Wattributes]" is emitted).
+ *
+ * The compiler still emits an out-of-line copy of an __always_inline function
+ * when its address is taken or when it has external linkage. These functions
+ * are often used by code that must not be traced, so mark them notrace.
+ *
+ *   gcc: https://gcc.gnu.org/onlinedocs/gcc/Common-Function-Attributes.html#index-always_005finline-function-attribute
+ * clang: mentioned
+ */
+#define __always_inline		inline __attribute__((__always_inline__)) notrace
+
 /*
  * it doesn't make sense on ARM (currently the only user of __naked)
  * to trace naked functions because then mcount is called without
@@ -230,9 +245,8 @@ struct ftrace_likely_data {
  * externally visible function. This makes extern inline behave as per gnu89
  * semantics rather than c99. This prevents multiple symbol definition errors
  * of extern inline functions at link time.
- * A lot of inline functions can cause havoc with function tracing.
  */
-#define inline inline __gnu_inline __inline_maybe_unused notrace
+#define inline inline __gnu_inline __inline_maybe_unused
 
 /*
  * gcc provides both __inline__ and __inline as alternate spellings of
-- 
2.53.1-Meta


