Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DB1606A329
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 04:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiu3Yptk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdnpf4F0zz3bYf;
	Tue, 01 Dec 2026 15:24:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796099066;
	cv=none; b=LzamUyDdT7XAu2Rg3BvLlRoHJtR1LPsQ9rCQQBXdPY7DJw0mTZOtBJqojYIpUcF77fvIH11xF/dX1DkMpJt9CJTwj9pCKdqn7nFA4/cxEblhlgLJB7Br2Bx4oBr4lSnd5emxEt/XdoHxkgvDK77HV4vapoi8sE2w7w1yMlrV+C/Yi0SOrMJqidYQCbERMxoNbwzpZPt1XY1MkwzJUGWJWtyocBL72i88Emfw+KIQnEGYHJgMph2OxbhtzUsWVZQdwwG+9Xo87cTikkOO5q11G/FvrbBvEYgMckk46JND1WVsOY6pKOjx3/B3SZbBHQqAycvdr6YT2y1xQh7bcbH3xw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796099066; c=relaxed/relaxed;
	bh=McgfQUW57LUPapuqQoqXymw00X3GPh5NtogRjUKUOPc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WKj9lBFR+Pz9R80xYX2zwR0B1XvFrMwKofTM6F0O/NHiUMCqoA2HYbs5RPgWU94eHfIX69xa/75nlz4wcY5NVY6AYPUWLxIwFmtgNZ9hEnZ7diy6iA7/wOZOaWdbyPlhDfM3qCOFmIQO9nOuWSg2xDfODSt8RJLj1r9luDdN9Z+r/CaZYWN0tK6HuiFVOmzKeQgH7vSA9KlcxtDW1w7lzovanYBK5OJ59hZxMPIgs/BQN9Wt94pkOtBQVWD/WhKmPav1cDHAol0qIp6ybnFKiCzPnfpexscRljnX5LaUdPQNjj4etMqt5gOP84scxHOBY5Dv8yKDsCib0fJpzQNceA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiu3Yptk; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiu3Yptk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdnpd5CmYz3bYG
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 15:24:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D32E060D27;
	Tue,  1 Dec 2026 04:24:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B01D1F00893;
	Tue,  1 Dec 2026 04:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099063;
	bh=McgfQUW57LUPapuqQoqXymw00X3GPh5NtogRjUKUOPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fiu3YptkOBKFjBO+hk23u+qhIqi/So+kojn63MOolvgA1mvb41WBO30u4AACeId9J
	 F/BYXdTj3TEB+uOfw5aoqG2EnM30J6og1OMOxi2aUHfeucHleEYHkjYPtoIFuUy4ti
	 OqqCmk6f9BOG0bTouTDwRIEk3s2Lk76XApGu7jYGczqlVUyUX/czsEAyyNHIlVfhSg
	 Slci0cKQxyyCh/EfXZ5Q/zqqSjWKWXUETfXh6ti9BYJrDH/+lHgtyIM1kGXOzWAANg
	 w1kBbVzvCbf1RbDf7A81eORwnJrkez7xXMjzawX+JteCK7IO4QZwQKBMVdnaEiJS3k
	 6eT5eVYsdFyAQ==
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
Subject: [PATCH v3 07/22] tracepoint: Mark __do_trace_##name() notrace
Date: Mon, 30 Nov 2026 20:21:46 -0800
Message-ID: <20261201042201.3199928-8-song@kernel.org>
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

__do_trace_##name() takes the tracepoint SRCU read lock and calls the
probes. It is called from trace_##name(), trace_call__##name(), and the
notrace rust_do_trace_##name(). It is a plain inline function, so if
the compiler emits it out of line, that copy is untraced only because
inline implies notrace.

Mark it notrace explicitly. No functional change.

Acked-by: Steven Rostedt <rostedt@goodmis.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/tracepoint.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/tracepoint.h b/include/linux/tracepoint.h
index e0d838c9ce93..1cd18b56c0a8 100644
--- a/include/linux/tracepoint.h
+++ b/include/linux/tracepoint.h
@@ -308,7 +308,7 @@ static inline struct tracepoint *tracepoint_ptr_deref(tracepoint_ptr_t *p)
 
 #define __DECLARE_TRACE(name, proto, args, cond, data_proto)			\
 	__DECLARE_TRACE_COMMON(name, PARAMS(proto), PARAMS(args), PARAMS(data_proto)) \
-	static inline void __do_trace_##name(proto)			\
+	static inline void notrace __do_trace_##name(proto)		\
 	{								\
 		TRACEPOINT_CHECK(name)					\
 		if (cond) {						\
@@ -332,7 +332,7 @@ static inline struct tracepoint *tracepoint_ptr_deref(tracepoint_ptr_t *p)
 
 #define __DECLARE_TRACE_SYSCALL(name, proto, args, data_proto)		\
 	__DECLARE_TRACE_COMMON(name, PARAMS(proto), PARAMS(args), PARAMS(data_proto)) \
-	static inline void __do_trace_##name(proto)			\
+	static inline void notrace __do_trace_##name(proto)		\
 	{								\
 		TRACEPOINT_CHECK(name)					\
 		guard(rcu_tasks_trace)();				\
-- 
2.53.1-Meta


