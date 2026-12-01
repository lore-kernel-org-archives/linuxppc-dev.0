Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BC8606A320
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 04:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtPYVG9g
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdnrL4XTlz3bjW;
	Tue, 01 Dec 2026 15:25:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796099154;
	cv=none; b=A4wkXpRr1MFwVezDfXfdQiKMt8b0JwzX0h2aJSsimQW8hY4HWZiOh87XBGNcXCZJwlr3CUKMXo27iYRLeQ8/IjJYWYpRwXqNxGNbaP2axBrJE/HXVz/FvX9OimfE6rbr2tNf6Ca/N2+OJ4aKMKPULoyzrGuGiHu2gCTumRBSIhGDsxplrmMzGLdeX0Bx/DAX+Znmdbtav2eeDl60wevepXRBSDWgDTT1LSC4E2b3bK0GnvWm8FEr+t6BuRUwfPeK7kSk4Bkv7rG64nREuMoa5Os1cxSkd1U5/jRCST/VKZtwI26M1dx8IHppXDN83eVncsuE5axs1I0F4kxtr56j+w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796099154; c=relaxed/relaxed;
	bh=omNodo3OqaII5cJsQOJ4BFSEOZn25YNScoYmPNtWZ0o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=MSvIK4x6fmc2Z42LFkAvKfNdKXBiASu75XM5qrqCjcTEgcNI4WjFtNpltON4nDBoV6YmaIXFAHzNbtdOFC0XTb8qhiO/B4NhJ/LId+46Jqp1sPHwXFQFJRYwMsX1eKis1Tr5XqF7LS6dGu56maMibmPUT1LDzUyP3pNnpwN8N27LTrM4ETwqNuQjyL10UYEh6jMgz5NbSBVI033HL4UqpAebF6k5x8GjaYbs5k/Guhkme96Wzckl8eBarf9S9eq+a7xfpa447j9u9SAV0c6I6IhE3n5Vlr7O6l0UXCexm5enoCxgLjjYjqQEuVHaKiki2vJHDoiZ1xfK8Pbf1KPgNA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtPYVG9g; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtPYVG9g;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdnrL02Gnz3bfR
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 15:25:53 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 217F8618D3;
	Tue,  1 Dec 2026 04:25:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A7E31F00934;
	Tue,  1 Dec 2026 04:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099151;
	bh=omNodo3OqaII5cJsQOJ4BFSEOZn25YNScoYmPNtWZ0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mtPYVG9g915nwnxvZdfY5ZFQ+BbM0bZ1zvfjGc+R0mXfq3guIZc/QfOSJwCN1pGyF
	 LRaC3cPpBgYheBygx1ycj51+Tu/ov2qIln8J6RO564R346rP/zdyWIUtCCeujaaWpf
	 H8clpyJpOE6ijuifJ5LPPEcd/SY5O/GpRSGXfXwZGpUKwTZhRNrhK3O5s7BNidDRua
	 5CSZAVFTXz5cOn6AVIb3IIUatmFyxkzOCHi6bSTFDpC63qdyijrxRX2T+viEDrHV7O
	 jm9E6A+nRKeet5FRB2x7lYSoudeX8CWc08l7xDdQ666yYvG5zHlBveZ/sYuHQOgxNY
	 QYdap94GetlCg==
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
Subject: [PATCH v3 12/22] tracing: Mark the tracing_gen_ctx helpers notrace
Date: Mon, 30 Nov 2026 20:21:51 -0800
Message-ID: <20261201042201.3199928-13-song@kernel.org>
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

tracing_gen_ctx(), tracing_gen_ctx_flags() and tracing_gen_ctx_dec()
are called by ftrace callbacks before they take any recursion
protection, for example function_test_events_call() in
kernel/trace/trace_events.c, which is built with -pg when
CONFIG_FUNCTION_SELF_TRACING=y. They are plain inline functions, so an
out-of-line copy is untraced only because inline implies notrace.

Mark them notrace explicitly. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/trace_events.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
index 7a0aa23825de..6ff256b6655c 100644
--- a/include/linux/trace_events.h
+++ b/include/linux/trace_events.h
@@ -197,13 +197,13 @@ enum trace_flag_type {
 	TRACE_FLAG_BH_OFF		= 0x80,
 };
 
-static inline unsigned int tracing_gen_ctx_flags(unsigned long irqflags)
+static inline unsigned int notrace tracing_gen_ctx_flags(unsigned long irqflags)
 {
 	unsigned int irq_status = irqs_disabled_flags(irqflags) ?
 		TRACE_FLAG_IRQS_OFF : 0;
 	return tracing_gen_ctx_irq_test(irq_status);
 }
-static inline unsigned int tracing_gen_ctx(void)
+static inline unsigned int notrace tracing_gen_ctx(void)
 {
 	unsigned long irqflags;
 
@@ -211,7 +211,7 @@ static inline unsigned int tracing_gen_ctx(void)
 	return tracing_gen_ctx_flags(irqflags);
 }
 
-static inline unsigned int tracing_gen_ctx_dec(void)
+static inline unsigned int notrace tracing_gen_ctx_dec(void)
 {
 	unsigned int trace_ctx;
 
-- 
2.53.1-Meta


