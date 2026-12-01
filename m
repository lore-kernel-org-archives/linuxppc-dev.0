Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F2E606A32F
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 04:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaGpBszl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdnnf3tzVz30Vm;
	Tue, 01 Dec 2026 15:23:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796099014;
	cv=none; b=SrrTI+gNFMW/+ylcyeC/myd083WzgLZ0sGO5QLRjm4vQ6p5WmlkIxUybPl73/qkeO2ALmxpFCuvzjul8/Dy0rP+adjuJ4DTK5CPB0O5hP1MdmKoYbTSSa/4c2o/WIbZlA5ge1DvKJEUGBVzXP8a2c5ev8VMKLuUh30WQ3R2ngsMR7GJIZ93I5+aZHAQkin3hOmK+yMF7k4xwkSBxDules/o3Ak8Syz+Vb5Byy3KjOqI0n3eJxbSq3wb5fqyEaV8zMt8jrpQUbRovJJbAbxyWxvcvpna5EgSXomW8I5bfCtwijiKqKSpCXaMzIu+i/RRnAFqOFcnUinkQUMSD9b9BXg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796099014; c=relaxed/relaxed;
	bh=gMmpCTplOoC0BBrL1mJyDsaJ//CpSacdQiDFiPAwQpc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FXEukW3HYzIy8dK1A0NfVzHC7SGm5XNGgEV40Q900jsqt1G3CjjPYCXMBJlo6J6z0jw978wYfvCHKMi2V+WnMaf04SxkEalAOeJ/G+yOoVRjGo0KNZZxNnWBlU/36MsOePboafmCunFp5YGdTL0cs4ITtmlutW4ca1jK0qViS9R7vONuAGA4V2lYNtnc/xer9kMueiD8SEmJ5oAEoIDQjjnTT17YBYswLdpXZYWsD8QNLMc57jbgauRDJ7RQ3W9jk4Oq8KCZ7rKXZIBEAf16Ja7VkzxCREd+Xa8BAQgK8iNQEcisYSNywvB6qc9Fken8hCRXGC92JIMXE/g9rb9TYQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaGpBszl; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaGpBszl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdnnd5M7Jz30VV
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 15:23:33 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C1BAA41124;
	Tue,  1 Dec 2026 04:23:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2641F00A16;
	Tue,  1 Dec 2026 04:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099011;
	bh=gMmpCTplOoC0BBrL1mJyDsaJ//CpSacdQiDFiPAwQpc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aaGpBszlBl05AX7jADnO6ZG9u7dvCz8O97UtMUdN2tGsEbuewXpl14KEi4oqNjIpt
	 wGgMgcdpsRwhnWb4CSwA/f9CAPiSQKLMiJq9XA+chtP0nSwkPyAH9G/nvdiZs309ly
	 2Df6VYGeeZ6ba+NhIYRpEnFF3p/yRS1ddJ3q8OLisNhlUYpLrUT5MTwMwW5feNVbMr
	 sRS3osoSrmzmSwUtQRjeX3ay6fMTAHoIBTs/jVUd9IcJG5zai+kKf3g6yG1T6+Aa0V
	 IFDTZnDqI3cZTQ1tEWUE5HPT3JZojzi/NDaN0e5qhDW/kxRzksDejgHxbpUNxHfy1V
	 NHAUkLGOz8ZiQ==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	tglx@kernel.org,
	frederic@kernel.org,
	paulmck@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	ojeda@kernel.org,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>
Subject: [PATCH v3 04/22] bpf: Mark the BPF trampoline helpers notrace
Date: Mon, 30 Nov 2026 20:21:43 -0800
Message-ID: <20261201042201.3199928-5-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BPF trampoline calls __bpf_prog_enter*() before each program and
__bpf_prog_exit*() after it, and calls __bpf_tramp_enter() and
__bpf_tramp_exit() around the traced function. These functions are
notrace: if anything they call could run a BPF program, attaching a
program there would recurse without bound. The recursion check in
__bpf_prog_enter_recur() does not prevent this, because the trampoline
calls the enter and exit functions even for a program it then skips.
For the same reason, btf_id_deny already rejects attaching to the
out-of-line migrate_disable() and migrate_enable(), and, with
CONFIG_PREEMPT_RCU, to __rcu_read_lock() and __rcu_read_unlock().

Many of the helpers they call are plain inline functions:

 - bpf_set_run_ctx(), bpf_reset_run_ctx(),
   bpf_prog_get_recursion_context() and
   bpf_prog_put_recursion_context();
 - __migrate_disable() and __migrate_enable();
 - the !CONFIG_PREEMPT_RCU __rcu_read_lock() and __rcu_read_unlock(),
   rcu_read_unlock() and rcu_read_unlock_migrate(), and the lockdep
   annotations rcu_lock_acquire(), rcu_try_lock_acquire() and
   rcu_lock_release();
 - rcu_read_lock_trace(), rcu_read_unlock_trace() and
   srcu_lock_release();
 - percpu_ref_get(), percpu_ref_put(), percpu_ref_get_many(),
   percpu_ref_put_many() and __ref_is_percpu();
 - local_inc() and local_add() on x86, called through u64_stats_inc()
   and u64_stats_add() from bpf_prog_inc_misses_counter() and
   __update_prog_stats().

An out-of-line copy of any of them is untraced only because inline
implies notrace. Mark them notrace explicitly. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/x86/include/asm/local.h    |  4 ++--
 include/linux/bpf.h             |  8 ++++----
 include/linux/percpu-refcount.h | 12 ++++++------
 include/linux/rcupdate.h        | 14 +++++++-------
 include/linux/rcupdate_trace.h  |  4 ++--
 include/linux/sched.h           |  8 ++++----
 include/linux/srcu.h            |  2 +-
 7 files changed, 26 insertions(+), 26 deletions(-)

diff --git a/arch/x86/include/asm/local.h b/arch/x86/include/asm/local.h
index 68af7b74450a..07b1d52e9ab4 100644
--- a/arch/x86/include/asm/local.h
+++ b/arch/x86/include/asm/local.h
@@ -16,7 +16,7 @@ typedef struct {
 #define local_read(l)	atomic_long_read(&(l)->a)
 #define local_set(l, i)	atomic_long_set(&(l)->a, (i))
 
-static inline void local_inc(local_t *l)
+static inline void notrace local_inc(local_t *l)
 {
 	asm volatile(_ASM_INC "%0"
 		     : "+m" (l->a.counter));
@@ -28,7 +28,7 @@ static inline void local_dec(local_t *l)
 		     : "+m" (l->a.counter));
 }
 
-static inline void local_add(long i, local_t *l)
+static inline void notrace local_add(long i, local_t *l)
 {
 	asm volatile(_ASM_ADD "%1,%0"
 		     : "+m" (l->a.counter)
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index a6976776e90b..62714645aa2b 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2330,7 +2330,7 @@ struct bpf_struct_ops_common_value {
 	enum bpf_struct_ops_state state;
 };
 
-static inline bool bpf_prog_get_recursion_context(struct bpf_prog *prog)
+static inline bool notrace bpf_prog_get_recursion_context(struct bpf_prog *prog)
 {
 #ifdef CONFIG_ARM64
 	u8 rctx = interrupt_context_level();
@@ -2350,7 +2350,7 @@ static inline bool bpf_prog_get_recursion_context(struct bpf_prog *prog)
 #endif
 }
 
-static inline void bpf_prog_put_recursion_context(struct bpf_prog *prog)
+static inline void notrace bpf_prog_put_recursion_context(struct bpf_prog *prog)
 {
 #ifdef CONFIG_ARM64
 	u8 rctx = interrupt_context_level();
@@ -2769,7 +2769,7 @@ struct bpf_tramp_run_ctx {
 	struct bpf_run_ctx *saved_run_ctx;
 };
 
-static inline struct bpf_run_ctx *bpf_set_run_ctx(struct bpf_run_ctx *new_ctx)
+static inline notrace struct bpf_run_ctx *bpf_set_run_ctx(struct bpf_run_ctx *new_ctx)
 {
 	struct bpf_run_ctx *old_ctx = NULL;
 
@@ -2780,7 +2780,7 @@ static inline struct bpf_run_ctx *bpf_set_run_ctx(struct bpf_run_ctx *new_ctx)
 	return old_ctx;
 }
 
-static inline void bpf_reset_run_ctx(struct bpf_run_ctx *old_ctx)
+static inline void notrace bpf_reset_run_ctx(struct bpf_run_ctx *old_ctx)
 {
 #ifdef CONFIG_BPF_SYSCALL
 	current->bpf_ctx = old_ctx;
diff --git a/include/linux/percpu-refcount.h b/include/linux/percpu-refcount.h
index 1e3212e2c827..ebfcbf668a7e 100644
--- a/include/linux/percpu-refcount.h
+++ b/include/linux/percpu-refcount.h
@@ -155,8 +155,8 @@ static inline void percpu_ref_kill(struct percpu_ref *ref)
  * because doing so forces the compiler to generate two conditional
  * branches as it can't assume that @ref->percpu_count is not NULL.
  */
-static inline bool __ref_is_percpu(struct percpu_ref *ref,
-					  unsigned long __percpu **percpu_countp)
+static inline bool notrace __ref_is_percpu(struct percpu_ref *ref,
+					   unsigned long __percpu **percpu_countp)
 {
 	unsigned long percpu_ptr;
 
@@ -195,7 +195,7 @@ static inline bool __ref_is_percpu(struct percpu_ref *ref,
  *
  * This function is safe to call as long as @ref is between init and exit.
  */
-static inline void percpu_ref_get_many(struct percpu_ref *ref, unsigned long nr)
+static inline void notrace percpu_ref_get_many(struct percpu_ref *ref, unsigned long nr)
 {
 	unsigned long __percpu *percpu_count;
 
@@ -217,7 +217,7 @@ static inline void percpu_ref_get_many(struct percpu_ref *ref, unsigned long nr)
  *
  * This function is safe to call as long as @ref is between init and exit.
  */
-static inline void percpu_ref_get(struct percpu_ref *ref)
+static inline void notrace percpu_ref_get(struct percpu_ref *ref)
 {
 	percpu_ref_get_many(ref, 1);
 }
@@ -324,7 +324,7 @@ static inline bool percpu_ref_tryget_live(struct percpu_ref *ref)
  *
  * This function is safe to call as long as @ref is between init and exit.
  */
-static inline void percpu_ref_put_many(struct percpu_ref *ref, unsigned long nr)
+static inline void notrace percpu_ref_put_many(struct percpu_ref *ref, unsigned long nr)
 {
 	unsigned long __percpu *percpu_count;
 
@@ -347,7 +347,7 @@ static inline void percpu_ref_put_many(struct percpu_ref *ref, unsigned long nr)
  *
  * This function is safe to call as long as @ref is between init and exit.
  */
-static inline void percpu_ref_put(struct percpu_ref *ref)
+static inline void notrace percpu_ref_put(struct percpu_ref *ref)
 {
 	percpu_ref_put_many(ref, 1);
 }
diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
index 3f74ae6d6e1f..5ac08bebc17b 100644
--- a/include/linux/rcupdate.h
+++ b/include/linux/rcupdate.h
@@ -107,12 +107,12 @@ void __rcu_read_unlock(void);
 void rcu_read_unlock_strict(void);
 #endif
 
-static inline void __rcu_read_lock(void)
+static inline void notrace __rcu_read_lock(void)
 {
 	preempt_disable();
 }
 
-static inline void __rcu_read_unlock(void)
+static inline void notrace __rcu_read_unlock(void)
 {
 	if (IS_ENABLED(CONFIG_RCU_STRICT_GRACE_PERIOD))
 		rcu_read_unlock_strict();
@@ -304,17 +304,17 @@ extern struct lockdep_map rcu_callback_map;
 
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
 
-static inline void rcu_lock_acquire(struct lockdep_map *map)
+static inline void notrace rcu_lock_acquire(struct lockdep_map *map)
 {
 	lock_acquire(map, 0, 0, 2, 0, NULL, _THIS_IP_);
 }
 
-static inline void rcu_try_lock_acquire(struct lockdep_map *map)
+static inline void notrace rcu_try_lock_acquire(struct lockdep_map *map)
 {
 	lock_acquire(map, 0, 1, 2, 0, NULL, _THIS_IP_);
 }
 
-static inline void rcu_lock_release(struct lockdep_map *map)
+static inline void notrace rcu_lock_release(struct lockdep_map *map)
 {
 	lock_release(map, _THIS_IP_);
 }
@@ -872,7 +872,7 @@ static __always_inline void rcu_read_lock(void)
  *
  * See rcu_read_lock() for more information.
  */
-static inline void rcu_read_unlock(void)
+static inline void notrace rcu_read_unlock(void)
 	__releases_shared(RCU)
 {
 	RCU_LOCKDEP_WARN(!rcu_is_watching(),
@@ -991,7 +991,7 @@ static __always_inline void rcu_read_lock_dont_migrate(void)
 	rcu_read_lock();
 }
 
-static inline void rcu_read_unlock_migrate(void)
+static inline void notrace rcu_read_unlock_migrate(void)
 	__releases_shared(RCU)
 {
 	rcu_read_unlock();
diff --git a/include/linux/rcupdate_trace.h b/include/linux/rcupdate_trace.h
index 273c59a03251..aa1ad9433d36 100644
--- a/include/linux/rcupdate_trace.h
+++ b/include/linux/rcupdate_trace.h
@@ -93,7 +93,7 @@ static inline void rcu_read_unlock_tasks_trace(struct srcu_ctr __percpu *scp)
  *
  * For more details, please see the documentation for rcu_read_lock().
  */
-static inline void rcu_read_lock_trace(void)
+static inline void notrace rcu_read_lock_trace(void)
 {
 	int n;
 	struct task_struct *t = current;
@@ -120,7 +120,7 @@ static inline void rcu_read_lock_trace(void)
  *
  * For more details, please see the documentation for rcu_read_unlock().
  */
-static inline void rcu_read_unlock_trace(void)
+static inline void notrace rcu_read_unlock_trace(void)
 {
 	int n;
 	struct srcu_ctr __percpu *scp;
diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d7855..f3f0def6da0d 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -2441,7 +2441,7 @@ DECLARE_PER_CPU_SHARED_ALIGNED(struct rq, runqueues);
 #endif
 #define this_rq_pinned() (*(unsigned int *)((void *)this_rq_raw() + RQ_nr_pinned))
 
-static inline void __migrate_enable(void)
+static inline void notrace __migrate_enable(void)
 {
 	struct task_struct *p = current;
 
@@ -2476,7 +2476,7 @@ static inline void __migrate_enable(void)
 	this_rq_pinned()--;
 }
 
-static inline void __migrate_disable(void)
+static inline void notrace __migrate_disable(void)
 {
 	struct task_struct *p = current;
 
@@ -2496,8 +2496,8 @@ static inline void __migrate_disable(void)
 	p->migration_disabled = 1;
 }
 #else /* !COMPILE_OFFSETS */
-static inline void __migrate_disable(void) { }
-static inline void __migrate_enable(void) { }
+static inline void notrace __migrate_disable(void) { }
+static inline void notrace __migrate_enable(void) { }
 #endif /* !COMPILE_OFFSETS */
 
 /*
diff --git a/include/linux/srcu.h b/include/linux/srcu.h
index 380b5964fcb4..36f4c6445642 100644
--- a/include/linux/srcu.h
+++ b/include/linux/srcu.h
@@ -250,7 +250,7 @@ static inline void srcu_lock_acquire(struct lockdep_map *map)
 }
 
 /* Annotates a srcu_read_lock() */
-static inline void srcu_lock_release(struct lockdep_map *map)
+static inline void notrace srcu_lock_release(struct lockdep_map *map)
 {
 	lock_map_release(map);
 }
-- 
2.53.1-Meta


