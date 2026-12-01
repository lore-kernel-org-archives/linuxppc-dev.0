Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C600606A329
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 04:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRGsyQW3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdnrg0lB8z3bkL;
	Tue, 01 Dec 2026 15:26:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796099171;
	cv=none; b=icZGWsIl/fRWOCXmiEUlh2uokH74l77qnaoJM1ulDZIaMqU0WaHgzTsfDXTMgUFFATk2iew0oy5eY2otHkERcyQksttXqafjKWMGRJU+rwCe0oAALdFYLk6pIq26tNrgR3eoMX4oa4Y/lCaBTtmYRymz6F85H8kNQ+mg+0T1moR7r7Dzs0PiqqqQ7OxFXA9+0/QM0vSWb1avCc1pemckHJx5uCvyuAFNocDI91E238x+NLEmJV1sD052he+ErYszZ2wgzaDh3UKHKKyl8h16gmx13gHyvaN1nU7SOsfT3tfSLob1l9aYIyOJAsKs5sijP+XZ7BDmcVVZTMUSIsimHw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796099171; c=relaxed/relaxed;
	bh=I+lKjXDBr5E04ix4I0XeVVlzftppHLg0sMgoagmTcZY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=AlEHLjGQWec/3h6l6lKnw0ZH2Ys9xVeIFphhXRAhYEXFaJWtLx+ENDw4VUvQtFJ854ViP8jfFdtbLIwQ1orzxRlPYzRP8LGxZ0QMXU63gNLthvQe1Ua4m030IlLVq0/FnN3uKsH6cgsPNj+oJdW5Z4oSgaWC4UsR+fkleM3qhbODTtNw3t+dgNLBtd09uPPey3ljMMHu7vPGOitgH3ZajzrUEustE4QFE6f3YSg+sZLFBmbH9LyyZD3gb5NFxzz8yc32Oo/2/i599ugznaT6yhfn1/nB+OqA12EpjG0kGT0IaWpRIBlGeF4FEoKeH3+mOANDiZ/aley1JGFd+Isdag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRGsyQW3; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRGsyQW3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdnrf3mWWz3bYf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 15:26:10 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D38A143C3D;
	Tue,  1 Dec 2026 04:26:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EBF91F0089C;
	Tue,  1 Dec 2026 04:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099168;
	bh=I+lKjXDBr5E04ix4I0XeVVlzftppHLg0sMgoagmTcZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PRGsyQW3p1/mqKL/DKICBmNU7Tvsl5Z6gwsj//MO35Sm6ZGLieKu2XxtPqxiMKxQp
	 dusUh58nYBRhgRrGlgDwh0GiVXpeSUqJBfnDog6hn73+g8ACrXZw3Q/ETVGMRasbT3
	 t+IHFBcB4WgnH3MeQMJwAXEpUm5cF3ltPE/xG7Yj54nEsevRs4Z6J95UI9Ip2wI/1F
	 ReJkyO2ZLYMPwr7q+9ZtK+aj8dEX/3rs0dLTJbmTR/ESA/A34ZfnalMgCEcmRzh/2j
	 KAwTa/SV9gRQvcQioSBpCTv3SGsWoQbIOdWTpRLI95E79uSNj9yDBxow5lb8ox6EX4
	 3YwP5srNKeaRQ==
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
Subject: [PATCH v3 13/22] ktime: Mark ktime_to_ns() notrace
Date: Mon, 30 Nov 2026 20:21:52 -0800
Message-ID: <20261201042201.3199928-14-song@kernel.org>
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

The NMI safe accessors used as trace clocks, such as
ktime_get_mono_fast_ns() and ktime_get_boot_fast_ns(), are notrace and
call ktime_to_ns(). ktime_to_ns() is a plain inline function, so an
out-of-line copy is untraced only because inline implies notrace, and
tracing it would recurse through the trace clock.

Mark it notrace explicitly. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/ktime.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/ktime.h b/include/linux/ktime.h
index f247e564602f..ed56774f68ea 100644
--- a/include/linux/ktime.h
+++ b/include/linux/ktime.h
@@ -75,7 +75,7 @@ static inline ktime_t timespec64_to_ktime(struct timespec64 ts)
 #define ktime_to_timespec64(kt)		ns_to_timespec64((kt))
 
 /* Convert ktime_t to nanoseconds */
-static inline s64 ktime_to_ns(const ktime_t kt)
+static inline s64 notrace ktime_to_ns(const ktime_t kt)
 {
 	return kt;
 }
-- 
2.53.1-Meta


