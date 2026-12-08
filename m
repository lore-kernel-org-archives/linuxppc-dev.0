Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DB4606A339
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YU2phuwx
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkX2x00vgz2xqv;
	Wed, 09 Dec 2026 08:21:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796764888;
	cv=none; b=OTEyzTEdSvG2X4abAIjCHrq846aijKukUFgoqO6qJN0suLyuFdvEy83EtJ00FOCjPqsJqRHkHsj8nCfd93kNv0QhlRhX2P76qEzkY+17u7/YH5Fo2P+jSrwI3ZNO3HRP4uMaBQODOqIsOw/zixA66ipc9WnSkC3VQf9bYXCGjzCxd7B/tlVjnb/N9GS7zn3u1mcWq5iydIdaStbSI0svmi79WSjzqlID6g5FASef+XuU3VrXh91Oq+MWJKH84DX+7wOxCSp19OuXRkAAdCRASs6lkq97JJVEFTfnZVPojOS8fDm6szp42CKY6vhz8CGSgV9aFfCbumSSgWb10epD6g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796764888; c=relaxed/relaxed;
	bh=4T6BIeXwmhlbD4A7IN6BEhUVBEthpW93y2rpH/EgOIA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=TSgKL/+L74Ew1SFc0m7zumDkGGwTynlFmYwmmkzclCuALaaDgPJvqTxrGkmxEX/qpFxNsphLwWHmELTpTanpXovbxKQgAz6rd0PIeYLgAl24RgTPy+Y/haSTXpJ1kN9y/Jw792lHSSlpWwijCjfhvu2zAlNSOB+zPZ/QljnCJSQk02BGsy1oV2KIQsFTAL01ysaqJzqkzCnR2FfbhNw23s88D/4FRsgj12skBPLX9RwEFovJ1XP0wRMBsJfc6RE0zTLP3zNjmgtiuJQswvGUf2Z8g2BgUCpnP6r4j0VSaMBMHw9vXDStRNtKl/2Rqd1xP8Xh5SPbFbY0JFgrkbSiYw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YU2phuwx; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YU2phuwx;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkX2w0prbz2xjh
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 08:21:28 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 66343609D7;
	Tue,  8 Dec 2026 21:21:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FD421F00A1C;
	Tue,  8 Dec 2026 21:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764885;
	bh=4T6BIeXwmhlbD4A7IN6BEhUVBEthpW93y2rpH/EgOIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YU2phuwxW50EBKfN+InabbTfH9cxQjYOwMenmnq3TJygl4aITmtHni8Ps/H4wIHcV
	 BqKdSC2uK2Z/37sZnq9xlP9Dt+KSSWDTHs7tv4HxGMi5n7neEfJ3W96GBo/SmNzyk3
	 T7F3qTmsH11mtntHD6RpQNkrtENXWvr1HXYrKohZDm31DsmY21AI0vr3C37Gva5g34
	 PSsNbgeQw26sfIW0q77vtCVcHNpYuZitsT7SotQUvzH0jCdTAfIPtKFHJi8JvrFF34
	 PGUAommTanLBcuJifaUOsX4blggP/uhkMGXU0NDy9h0VzKhj/CPtGJn9uPQnrCA7GL
	 h4ChzTdZHAXAA==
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
	linuxppc-dev@lists.ozlabs.org,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Subject: [PATCH v4 08/31] powerpc: Make the atomic and local_t helpers __always_inline
Date: Tue,  8 Dec 2026 13:20:00 -0800
Message-ID: <20261208212023.2149318-9-song@kernel.org>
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

The atomic and local_t helpers in <asm/atomic.h> and <asm/local.h> are
plain inline functions. Code that must not be traced uses them:

 - u64_stats_inc() and u64_stats_add(), called from
   bpf_prog_inc_misses_counter() and from __update_prog_stats() in the
   BPF trampoline, use local64_inc() and local64_add(), which are
   local_inc() and local_add() on 64-bit;

 - __bpf_tramp_enter() and __bpf_tramp_exit() call percpu_ref_get()
   and percpu_ref_put(), which use atomic_long_add() and
   atomic_long_sub_and_test() in atomic mode;

 - __srcu_read_lock_fast() and __srcu_read_unlock_fast(), used by
   tracepoints and by rcu_read_lock_trace() in the BPF trampoline, use
   atomic_long_inc() with CONFIG_NEED_SRCU_NMI_SAFE.

An out-of-line copy of any of these helpers is untraced only because
inline implies notrace. Make them __always_inline, which implies
notrace, as the atomic helpers already are on x86, arm64, riscv and
s390. No functional change.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Will Deacon <will@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/powerpc/include/asm/atomic.h | 40 ++++++++++++++++---------------
 arch/powerpc/include/asm/local.h  | 16 ++++++-------
 2 files changed, 29 insertions(+), 27 deletions(-)

diff --git a/arch/powerpc/include/asm/atomic.h b/arch/powerpc/include/asm/atomic.h
index d1ea554c33ed..0d447519f84a 100644
--- a/arch/powerpc/include/asm/atomic.h
+++ b/arch/powerpc/include/asm/atomic.h
@@ -24,7 +24,7 @@
 #define __atomic_release_fence()					\
 	__asm__ __volatile__(PPC_RELEASE_BARRIER "" : : : "memory")
 
-static __inline__ int arch_atomic_read(const atomic_t *v)
+static __always_inline int arch_atomic_read(const atomic_t *v)
 {
 	int t;
 
@@ -37,7 +37,7 @@ static __inline__ int arch_atomic_read(const atomic_t *v)
 	return t;
 }
 
-static __inline__ void arch_atomic_set(atomic_t *v, int i)
+static __always_inline void arch_atomic_set(atomic_t *v, int i)
 {
 	/* -mprefixed can generate offsets beyond range, fall back hack */
 	if (IS_ENABLED(CONFIG_PPC_KERNEL_PREFIXED))
@@ -47,7 +47,7 @@ static __inline__ void arch_atomic_set(atomic_t *v, int i)
 }
 
 #define ATOMIC_OP(op, asm_op, suffix, sign, ...)			\
-static __inline__ void arch_atomic_##op(int a, atomic_t *v)		\
+static __always_inline void arch_atomic_##op(int a, atomic_t *v)	\
 {									\
 	int t;								\
 									\
@@ -62,7 +62,8 @@ static __inline__ void arch_atomic_##op(int a, atomic_t *v)		\
 }									\
 
 #define ATOMIC_OP_RETURN_RELAXED(op, asm_op, suffix, sign, ...)		\
-static inline int arch_atomic_##op##_return_relaxed(int a, atomic_t *v)	\
+static __always_inline int						\
+arch_atomic_##op##_return_relaxed(int a, atomic_t *v)			\
 {									\
 	int t;								\
 									\
@@ -79,7 +80,8 @@ static inline int arch_atomic_##op##_return_relaxed(int a, atomic_t *v)	\
 }
 
 #define ATOMIC_FETCH_OP_RELAXED(op, asm_op, suffix, sign, ...)		\
-static inline int arch_atomic_fetch_##op##_relaxed(int a, atomic_t *v)	\
+static __always_inline int						\
+arch_atomic_fetch_##op##_relaxed(int a, atomic_t *v)			\
 {									\
 	int res, t;							\
 									\
@@ -136,7 +138,7 @@ ATOMIC_OPS(xor, xor, "", K)
  * Atomically adds @a to @v, so long as it was not @u.
  * Returns the old value of @v.
  */
-static __inline__ int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
+static __always_inline int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
 {
 	int t;
 
@@ -164,7 +166,7 @@ static __inline__ int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
  * The function returns the old value of *v minus 1, even if
  * the atomic variable, v, was not decremented.
  */
-static __inline__ int arch_atomic_dec_if_positive(atomic_t *v)
+static __always_inline int arch_atomic_dec_if_positive(atomic_t *v)
 {
 	int t;
 
@@ -190,7 +192,7 @@ static __inline__ int arch_atomic_dec_if_positive(atomic_t *v)
 
 #define ATOMIC64_INIT(i)	{ (i) }
 
-static __inline__ s64 arch_atomic64_read(const atomic64_t *v)
+static __always_inline s64 arch_atomic64_read(const atomic64_t *v)
 {
 	s64 t;
 
@@ -203,7 +205,7 @@ static __inline__ s64 arch_atomic64_read(const atomic64_t *v)
 	return t;
 }
 
-static __inline__ void arch_atomic64_set(atomic64_t *v, s64 i)
+static __always_inline void arch_atomic64_set(atomic64_t *v, s64 i)
 {
 	/* -mprefixed can generate offsets beyond range, fall back hack */
 	if (IS_ENABLED(CONFIG_PPC_KERNEL_PREFIXED))
@@ -213,7 +215,7 @@ static __inline__ void arch_atomic64_set(atomic64_t *v, s64 i)
 }
 
 #define ATOMIC64_OP(op, asm_op)						\
-static __inline__ void arch_atomic64_##op(s64 a, atomic64_t *v)		\
+static __always_inline void arch_atomic64_##op(s64 a, atomic64_t *v)	\
 {									\
 	s64 t;								\
 									\
@@ -228,7 +230,7 @@ static __inline__ void arch_atomic64_##op(s64 a, atomic64_t *v)		\
 }
 
 #define ATOMIC64_OP_RETURN_RELAXED(op, asm_op)				\
-static inline s64							\
+static __always_inline s64						\
 arch_atomic64_##op##_return_relaxed(s64 a, atomic64_t *v)		\
 {									\
 	s64 t;								\
@@ -246,7 +248,7 @@ arch_atomic64_##op##_return_relaxed(s64 a, atomic64_t *v)		\
 }
 
 #define ATOMIC64_FETCH_OP_RELAXED(op, asm_op)				\
-static inline s64							\
+static __always_inline s64						\
 arch_atomic64_fetch_##op##_relaxed(s64 a, atomic64_t *v)		\
 {									\
 	s64 res, t;							\
@@ -295,7 +297,7 @@ ATOMIC64_OPS(xor, xor)
 #undef ATOMIC64_OP_RETURN_RELAXED
 #undef ATOMIC64_OP
 
-static __inline__ void arch_atomic64_inc(atomic64_t *v)
+static __always_inline void arch_atomic64_inc(atomic64_t *v)
 {
 	s64 t;
 
@@ -310,7 +312,7 @@ static __inline__ void arch_atomic64_inc(atomic64_t *v)
 }
 #define arch_atomic64_inc arch_atomic64_inc
 
-static __inline__ s64 arch_atomic64_inc_return_relaxed(atomic64_t *v)
+static __always_inline s64 arch_atomic64_inc_return_relaxed(atomic64_t *v)
 {
 	s64 t;
 
@@ -326,7 +328,7 @@ static __inline__ s64 arch_atomic64_inc_return_relaxed(atomic64_t *v)
 	return t;
 }
 
-static __inline__ void arch_atomic64_dec(atomic64_t *v)
+static __always_inline void arch_atomic64_dec(atomic64_t *v)
 {
 	s64 t;
 
@@ -341,7 +343,7 @@ static __inline__ void arch_atomic64_dec(atomic64_t *v)
 }
 #define arch_atomic64_dec arch_atomic64_dec
 
-static __inline__ s64 arch_atomic64_dec_return_relaxed(atomic64_t *v)
+static __always_inline s64 arch_atomic64_dec_return_relaxed(atomic64_t *v)
 {
 	s64 t;
 
@@ -364,7 +366,7 @@ static __inline__ s64 arch_atomic64_dec_return_relaxed(atomic64_t *v)
  * Atomically test *v and decrement if it is greater than 0.
  * The function returns the old value of *v minus 1.
  */
-static __inline__ s64 arch_atomic64_dec_if_positive(atomic64_t *v)
+static __always_inline s64 arch_atomic64_dec_if_positive(atomic64_t *v)
 {
 	s64 t;
 
@@ -394,7 +396,7 @@ static __inline__ s64 arch_atomic64_dec_if_positive(atomic64_t *v)
  * Atomically adds @a to @v, so long as it was not @u.
  * Returns the old value of @v.
  */
-static __inline__ s64 arch_atomic64_fetch_add_unless(atomic64_t *v, s64 a, s64 u)
+static __always_inline s64 arch_atomic64_fetch_add_unless(atomic64_t *v, s64 a, s64 u)
 {
 	s64 t;
 
@@ -424,7 +426,7 @@ static __inline__ s64 arch_atomic64_fetch_add_unless(atomic64_t *v, s64 a, s64 u
  * Atomically increments @v by 1, so long as @v is non-zero.
  * Returns non-zero if @v was non-zero, and zero otherwise.
  */
-static __inline__ int arch_atomic64_inc_not_zero(atomic64_t *v)
+static __always_inline int arch_atomic64_inc_not_zero(atomic64_t *v)
 {
 	s64 t1, t2;
 
diff --git a/arch/powerpc/include/asm/local.h b/arch/powerpc/include/asm/local.h
index ec6ced6d7ced..2f823fd86ff1 100644
--- a/arch/powerpc/include/asm/local.h
+++ b/arch/powerpc/include/asm/local.h
@@ -17,18 +17,18 @@ typedef struct
 
 #define LOCAL_INIT(i)	{ (i) }
 
-static __inline__ long local_read(const local_t *l)
+static __always_inline long local_read(const local_t *l)
 {
 	return READ_ONCE(l->v);
 }
 
-static __inline__ void local_set(local_t *l, long i)
+static __always_inline void local_set(local_t *l, long i)
 {
 	WRITE_ONCE(l->v, i);
 }
 
 #define LOCAL_OP(op, c_op)						\
-static __inline__ void local_##op(long i, local_t *l)			\
+static __always_inline void local_##op(long i, local_t *l)		\
 {									\
 	unsigned long flags;						\
 									\
@@ -38,7 +38,7 @@ static __inline__ void local_##op(long i, local_t *l)			\
 }
 
 #define LOCAL_OP_RETURN(op, c_op)					\
-static __inline__ long local_##op##_return(long a, local_t *l)		\
+static __always_inline long local_##op##_return(long a, local_t *l)	\
 {									\
 	long t;								\
 	unsigned long flags;						\
@@ -76,7 +76,7 @@ LOCAL_OPS(sub, -=)
 #define local_sub_and_test(a, l)	(local_sub_return((a), (l)) == 0)
 #define local_dec_and_test(l)		(local_dec_return((l)) == 0)
 
-static __inline__ long local_cmpxchg(local_t *l, long o, long n)
+static __always_inline long local_cmpxchg(local_t *l, long o, long n)
 {
 	long t;
 	unsigned long flags;
@@ -90,7 +90,7 @@ static __inline__ long local_cmpxchg(local_t *l, long o, long n)
 	return t;
 }
 
-static __inline__ bool local_try_cmpxchg(local_t *l, long *po, long n)
+static __always_inline bool local_try_cmpxchg(local_t *l, long *po, long n)
 {
 	long o = *po, r;
 
@@ -101,7 +101,7 @@ static __inline__ bool local_try_cmpxchg(local_t *l, long *po, long n)
 	return likely(r == o);
 }
 
-static __inline__ long local_xchg(local_t *l, long n)
+static __always_inline long local_xchg(local_t *l, long n)
 {
 	long t;
 	unsigned long flags;
@@ -123,7 +123,7 @@ static __inline__ long local_xchg(local_t *l, long n)
  * Atomically adds @a to @l, if @v was not already @u.
  * Returns true if the addition was done.
  */
-static __inline__ bool local_add_unless(local_t *l, long a, long u)
+static __always_inline bool local_add_unless(local_t *l, long a, long u)
 {
 	unsigned long flags;
 	bool ret = false;
-- 
2.53.1-Meta


