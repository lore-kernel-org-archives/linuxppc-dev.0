Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9859606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 04:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2OV2oiy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdnqy4NQpz3bgd;
	Tue, 01 Dec 2026 15:25:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796099134;
	cv=none; b=iKzkFUeuD96R/+dMRQF485abrlwdYHJrHK3pdGFE6WxheqPZeBWDnHFJ3M1G/mIe1oPigLeWx9LGelNwcBqJ+RFFl7CnhDqsxbN4tFnoR0b4KbTD1W+tcZutUnrZ1fBWgkWOMQIBfF5yWesLT1NOdVaSiai4Lb1bfkGYA6VibkGXBcOIADHh50AlYbCt9mW814ykqaLf+Hl9bytpf7AuYhCDxm8ZGdStKPoAfr3NnXU/SsD0EoUrVNkdqq3OHsm5oo2CNPunACtUYunq8zxyNwfu8tsJFr98oVs4bRA3a6bgA9LV+UhBuaoXmn5AwAHlAHVUubq3exx1uyqSxMsblA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796099134; c=relaxed/relaxed;
	bh=rxVfbzJ22bFavhMwa3T+/dNizAgPDE9q+u5vIj+aSn0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=TWEVa0xJWDqS3NCwdPMLX3FJqTghUJJ5h+r25+J+iDO8aikYvSITO4Uupoe8pA4LcK/PMeGlRjHGMy2kIO0HjOYcPo6l/oRHndD/mVNHaPNgTa63AZe9OD4dhaQkXMN8RUWa/Mc9coK2Nj3wladZ5dh+ADrQSR6bFynaao9MpA6+SUUATkyL0HlJMbdKZbStgnihdnpOIJJ9Y5CxHs0/Fyuvr7YjPJUVAeu8wFFztS40KgUUivfdty76dgtpAZ82UxFGphPjtz9vtAUbGZs0+u/YElNSDzLMXuZTKpEOOzQ8q5bpr77RO/dvu17M8h+utbB57hE7TfFv59mMSIxtBg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2OV2oiy; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2OV2oiy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdnqy0JYtz3bfR
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 15:25:34 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1C4E4618D3;
	Tue,  1 Dec 2026 04:25:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99EDD1F0089F;
	Tue,  1 Dec 2026 04:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099131;
	bh=rxVfbzJ22bFavhMwa3T+/dNizAgPDE9q+u5vIj+aSn0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i2OV2oiyvhx2yucg4Lio5yrQJqnIKp8pCyma0Yt2t6rVXxkFhzF6b64UAXtW12Umu
	 tB/B7DqG/yUYZ3WmZG0uf/e5objIUcRzMkO5CYPCR47JVErzSKnbE38h68hjvI/f5G
	 eeobvqUJpnU+kQx7XCI68DHw8Mxo+VHGYbn0arTcuX++0Ih29aCVsL+PwQNgBI/2td
	 5ywNhtHbJ7ZjM7z45COY689WKtePISkciD48l5ZLhHbWYHON0peAQPCv7Smg3AtHwE
	 4vG3ESWRTzFfA6k8XwoyIeW0bwky0Qo5wK6wwE2C7uv1a+y7O24KxkCBIhKbKAkoFR
	 fmEMHvDa9Rwmg==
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
Subject: [PATCH v3 11/22] rcu: Mark the Tiny RCU rcu_is_watching() notrace
Date: Mon, 30 Nov 2026 20:21:50 -0800
Message-ID: <20261201042201.3199928-12-song@kernel.org>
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

ftrace_test_recursion_trylock() calls rcu_is_watching() before it has
taken the recursion lock. The Tree RCU version is a notrace function,
but the Tiny RCU version is a plain inline function. An out-of-line copy
of it is untraced only because inline implies notrace.

Mark it notrace explicitly. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/rcutiny.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/rcutiny.h b/include/linux/rcutiny.h
index e56ded733b1b..38a3427de0c7 100644
--- a/include/linux/rcutiny.h
+++ b/include/linux/rcutiny.h
@@ -123,7 +123,7 @@ static inline void rcu_preempt_deferred_qs(struct task_struct *t) { }
 void rcu_scheduler_starting(void);
 static inline void rcu_end_inkernel_boot(void) { }
 static inline bool rcu_inkernel_boot_has_ended(void) { return true; }
-static inline bool rcu_is_watching(void) { return true; }
+static inline bool notrace rcu_is_watching(void) { return true; }
 static inline void rcu_momentary_eqs(void) { }
 
 /* Avoid RCU read-side critical sections leaking across. */
-- 
2.53.1-Meta


