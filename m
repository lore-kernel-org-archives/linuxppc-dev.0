Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 183FC606A32C
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 04:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zn9GDjv7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdnt85pDVz3bn8;
	Tue, 01 Dec 2026 15:27:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796099248;
	cv=none; b=PqqMHjQpPbhzHS+YvMK7chlnmfMI7OjR7ZLThBxgF6hm1gCdR+m54c/KjRDBOv8qTB+USeCRZOuxc2QaHCA1GZgtGAsHiGKzG7dy3v19vAkuFKEpxUnumdXXW/IbSmho7VKiABT4J3KGJ2KIbGb+VSOHLwPQIJ3Jj9tEyN2mhbQIn1DMie6MKA6DMAFTWQQKqJfibzyT+uaMjIikgyh84ZFJh7x5Wfj601Lv46TKUUsz9UR65o/+9RmzA1fAR42/dUS722EaM+k1qjANQuBB5Lbd1BQ3Opj0P0womCKNDPirrLkPQ7sP+KXMNpPEa9mmWaQYZLQZ+YEvx0YxP4YojQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796099248; c=relaxed/relaxed;
	bh=yHo7bwQVFZk3ajmXyp5vpgTvjmDHZCfA/18UN0Ans5c=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=diZmf5hZcvPkhxIPCvHbSxjfHPc4Sj1PabKpPqBO7HtPFM8zwvel5L8vhWihXcMfMkaCbThp+SQOmEMkN+wIS/l7nRgWpdxz8aoxfpEwkz2V/nvS9li+gGNxk1yZbaxnsgAjowLt8p9XPeIMhWv/Te63XK8B7dEAR50MrpQgr90LMP11395IxRx2KaZ/9suKh7z82SWBZMpmOeYE/3VUP59x/9g/RvwI4GxAAoC57UUvDpZ7kHhR/DcXyW73tlMcy5uVgnL0VujQJRw8at/dBq2Dm549bt8wiQv8uzR5B4mCSMXs6biiFuRtBAyFXkQ2VPopI41RY+63eaTf0/d6vw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zn9GDjv7; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zn9GDjv7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdnt806Skz3bn7
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 15:27:28 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 58E0B43B9C;
	Tue,  1 Dec 2026 04:27:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6F01F00898;
	Tue,  1 Dec 2026 04:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099245;
	bh=yHo7bwQVFZk3ajmXyp5vpgTvjmDHZCfA/18UN0Ans5c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zn9GDjv7b9WQlEn3Zs1GiIG0I0ZRqmdNm0oKny00SluhbPn10mS8FqXqowZ1oUX/u
	 eMvWeWJ/mnRGvQ5HVKdYwgWDixjacbiRjBdceI8ODTRukYNgqKx7Mvysxanhcj05U4
	 hlb5lyuu2h5F9EyYIToBgN4m0oVzAYX12trl5834zCVtrIE7y9QmBSn/s3KYF7z+sH
	 gbjIrWFzaCMAzRJ72MBztoZUTgwpUn2Xa1YfZjpOYa8HVS2cVkDirzTQNP2YWW2zBq
	 TOCsPUzhaEQ3TkCDfeSQc0m2dM9SL6TVxnj3EZspYgQ93YKydXPgyAwBco0KRFTDRC
	 UDcpLCO0e/8OQ==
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
Subject: [PATCH v3 17/22] thread_info: Mark the thread flag helpers notrace
Date: Mon, 30 Nov 2026 20:21:56 -0800
Message-ID: <20261201042201.3199928-18-song@kernel.org>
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

set_ti_thread_flag(), clear_ti_thread_flag() and the other thread flag
helpers are plain inline functions. Some idle code uses them while RCU
is not watching: snooze_loop() on pseries is a cpuidle state without
CPUIDLE_FLAG_RCU_IDLE, so it runs after cpuidle_enter_state() has called
ct_cpuidle_enter(), and it sets and clears TIF_POLLING_NRFLAG. With
clang, a powerpc ppc64le_defconfig build has out-of-line copies of
set_ti_thread_flag() and clear_ti_thread_flag(), called from
snooze_loop(). The copies are untraced only because inline implies
notrace.

Mark the thread flag helpers notrace explicitly. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/thread_info.h | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/include/linux/thread_info.h b/include/linux/thread_info.h
index 307b8390fc67..e62633233cad 100644
--- a/include/linux/thread_info.h
+++ b/include/linux/thread_info.h
@@ -99,17 +99,17 @@ static inline long set_restart_fn(struct restart_block *restart,
  * - pass TIF_xxxx constants to these functions
  */
 
-static inline void set_ti_thread_flag(struct thread_info *ti, int flag)
+static inline notrace void set_ti_thread_flag(struct thread_info *ti, int flag)
 {
 	set_bit(flag, (unsigned long *)&ti->flags);
 }
 
-static inline void clear_ti_thread_flag(struct thread_info *ti, int flag)
+static inline notrace void clear_ti_thread_flag(struct thread_info *ti, int flag)
 {
 	clear_bit(flag, (unsigned long *)&ti->flags);
 }
 
-static inline void update_ti_thread_flag(struct thread_info *ti, int flag,
+static inline notrace void update_ti_thread_flag(struct thread_info *ti, int flag,
 					 bool value)
 {
 	if (value)
@@ -118,17 +118,17 @@ static inline void update_ti_thread_flag(struct thread_info *ti, int flag,
 		clear_ti_thread_flag(ti, flag);
 }
 
-static inline int test_and_set_ti_thread_flag(struct thread_info *ti, int flag)
+static inline notrace int test_and_set_ti_thread_flag(struct thread_info *ti, int flag)
 {
 	return test_and_set_bit(flag, (unsigned long *)&ti->flags);
 }
 
-static inline int test_and_clear_ti_thread_flag(struct thread_info *ti, int flag)
+static inline notrace int test_and_clear_ti_thread_flag(struct thread_info *ti, int flag)
 {
 	return test_and_clear_bit(flag, (unsigned long *)&ti->flags);
 }
 
-static inline int test_ti_thread_flag(struct thread_info *ti, int flag)
+static inline notrace int test_ti_thread_flag(struct thread_info *ti, int flag)
 {
 	return test_bit(flag, (unsigned long *)&ti->flags);
 }
-- 
2.53.1-Meta


