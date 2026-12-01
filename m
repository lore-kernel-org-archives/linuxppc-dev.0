Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48804606A325
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 04:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsausKB+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdnsq09z4z3bd0;
	Tue, 01 Dec 2026 15:27:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796099230;
	cv=none; b=iyJmC5ixEA4RMArRzUA80fKbvxCpap+SmdhwG5jbUt6JhucaHYbEqNTZfG4gRPQvfhYypxyZadtXso6ColBf7QIOHHdIZGZWsiRJRFNR6Q7aTX511Uoqjpv1XhoEdWRuUp12NJj6HLRxTpFQ05ZhFeA3/JQ87vh5BqJ+Gq70+IefGuICUOfSrz0PPHsIyR/FI6sD9QpwRmAclL7nAurw479kdvhud4ZeakdOdHfR7BKFDtkpFI+8O99ZQ5Y2k1saDMrMm1kW/gcBCxBo1uWSqQJ4OUImd0QvkxYMLWQ+0MBuEgH+AJlVJl2JoyuNPntnUtGJI0U6o2xyQHmr8MUd+w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796099230; c=relaxed/relaxed;
	bh=A2t5iu5t/ovKZpN5dcwwK9F5J8Fu+nquR65gCkL+VN4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=dhcccy+mY2J5QsGgf3XBDsuFi0EX2TSMemC2M9k4jojl/Zbh2bXW8pUV3tUaZ1S2xa7i0JeIAjArawT3Jd6zKjuq1mqUCgt8UUMgO94tzRtHthbps0HlBsTBtAaxgGDEPEpuylXZuFKJY0zDkL8q2QLMVNrO7xyqtbXF4MIncaecYcLXTEITiewdUvhw9vNp+YpE7BJX6PZmeeEHVcvcaCiOXwH7lsNSKf+ONbw4ieHKeEi4H2xa98dZysFxCCyU6tbiPJ1K7/dleLdJdbVuVEOkqECc4swyDZsBHDr6Y3JqbwRH6xjGgiC6LFoUC0BsziAEF3LMs7PEYm3rnA1Ldg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsausKB+; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsausKB+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdnsp2vM0z3bcb
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 15:27:10 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7139D618D3;
	Tue,  1 Dec 2026 04:27:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48B1E1F00926;
	Tue,  1 Dec 2026 04:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099228;
	bh=A2t5iu5t/ovKZpN5dcwwK9F5J8Fu+nquR65gCkL+VN4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fsausKB+tXcBLx0oLZpTS2OXwBee2l1MKKgRGSBwTIKUqo+OhzLkhca74ACTuK/eu
	 FsJQv1/QUe1C7WG9KJcUzxpBf/x97yMG1a2ij/D20ey4lH4hdjzWmpEkoYjo83eeXH
	 bJepsMyLgg7ePjAuw8BhcvpDU92SSU2PeNUjeJprZqbc3eabhllRTCz24MklJS7j2B
	 vq0djWuP9/47a72QUN8VqHQMCahRpoErVfu2Bfka0qkxzhRblimKnEOLhJgKONRro8
	 3zG5ah4JrP7sKS6yhzfjzKdjhiDFuQjEFXqdVb6AuQRrkkTX/bazZsuTYGOkxB1iHV
	 DSI5Dy8RmTUtQ==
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
Subject: [PATCH v3 16/22] context_tracking: Mark exception_enter() and exception_exit() notrace
Date: Mon, 30 Nov 2026 20:21:55 -0800
Message-ID: <20261201042201.3199928-17-song@kernel.org>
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

The tracing code uses preempt_enable_notrace(), which calls
preempt_schedule_notrace(). Tracing can happen before the kernel has
left user context, so preempt_schedule_notrace() calls exception_enter()
to leave it before calling the scheduler. exception_enter() therefore
runs while RCU may not be watching. exception_enter() and
exception_exit() are plain inline functions, so an out-of-line copy is
untraced only because inline implies notrace. With clang, a powerpc
ppc64le_defconfig build has such a copy of exception_enter(), called
from preempt_schedule_notrace().

Mark them notrace explicitly. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/context_tracking.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/context_tracking.h b/include/linux/context_tracking.h
index af9fe87a0922..0059328995cc 100644
--- a/include/linux/context_tracking.h
+++ b/include/linux/context_tracking.h
@@ -48,7 +48,7 @@ static __always_inline void user_exit_irqoff(void)
 		__ct_user_exit(CT_STATE_USER);
 }
 
-static inline enum ctx_state exception_enter(void)
+static inline enum ctx_state notrace exception_enter(void)
 {
 	enum ctx_state prev_ctx;
 
@@ -63,7 +63,7 @@ static inline enum ctx_state exception_enter(void)
 	return prev_ctx;
 }
 
-static inline void exception_exit(enum ctx_state prev_ctx)
+static inline void notrace exception_exit(enum ctx_state prev_ctx)
 {
 	if (!IS_ENABLED(CONFIG_HAVE_CONTEXT_TRACKING_USER_OFFSTACK) &&
 	    context_tracking_enabled()) {
-- 
2.53.1-Meta


