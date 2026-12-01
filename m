Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAA3606A335
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 04:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAGPsEUH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdnsS3267z3bbY;
	Tue, 01 Dec 2026 15:26:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796099212;
	cv=none; b=euwyez5NHqy3NO1PyosEziXeojRyRaGUe0hvFXHU2CioraQIpVI9LkhLiFdLL7VB7AxJA+4WWSWTc11X1zDhKLdCsR9cjQ8aERWY4A6cBE/NCcpiarOpGLepQAW5LmTvNOpw2Zb1KQgZzkkjC7LbfiIVtTPG/MqSOHCUL3Uf08bb/TJTCD9TjVudlz90Ls/4pnGiN5BRvNYFQw+thWSUd1ltX53xxgFr5UZQb2HGtoockSyDI6dZyEjRx5HEMiVjDHNECLk76J+Qb5cRi1z/lrWJl3wfS1C5ngYaJ4PDO7usN4LlTnJZH3IGFqhZhdUyhOHhxMBUGnzfAmXD1763Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796099212; c=relaxed/relaxed;
	bh=+00CaOHoVbNkCyzNCxcr5jjSj8WcxNo+focGt9OF4MU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=o0b0BIlWg4YS+L289rKFLBOB+Iz/Obfz368akbMHf+qY3HV5mrpOp30alOd9VVft6iWD0JqQISo/fc3bp1XpKE8cl1qiglSzMQyUhlnuKJOChel2Mo7H+3cXHX5cgKMcTpHdhe5zFYPxDTOE2ULYOYR5Tt9fShdDSU9fi7bnpBZVq12JpNFkwDGKAqxSkm6RL50xvzksv4LAUBrxzoS0sGWFYyCylMr/mA18UZb6lthKgi9N7Ay3cGr3rMiFiKElxhy5JIX+svcvA1+1nx/wXfJ3iikaktbjBCn50OyHvfV1lRgY+LsiJdnjsgi79wkW58YS/Vsh+/+D3XM0tNwqyA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAGPsEUH; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAGPsEUH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=song@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdnsR6QKGz3bZf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 15:26:51 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 512D240378;
	Tue,  1 Dec 2026 04:26:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C8A1F00919;
	Tue,  1 Dec 2026 04:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099209;
	bh=+00CaOHoVbNkCyzNCxcr5jjSj8WcxNo+focGt9OF4MU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cAGPsEUHJuogEB7FtOQTrc3MgmvilnxVZRVm5gJFzlKyNFr8oLfA9h0Fx2fTARBJb
	 KYmGbhQVPwm4iYv+uCjIJatT2mmkBkfun9b2Qu0MhGytnUTxRd5aD2fFolLXH5NghG
	 9KXzRII4sJz3EL38D3euyW01gLGRq2YE0P7APthCdcpDDPRd1BD9iP9ZBP6QAqtPNJ
	 +zeUVHIewdL1k5eC4tXAMASpBg2MG0ro7UrF8Nmf9gflMmV7XWiEND4xhHLXCUGVId
	 3JcqCPwlb+ekE35JpOdmawgm2ApvabTHd3Bn9XmaYlN2yktPp6EApaoeyuonHf5fqr
	 l72FZSud2Bb8Q==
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
Subject: [PATCH v3 15/22] uaccess: Mark pagefault_disable() and pagefault_enable() notrace
Date: Mon, 30 Nov 2026 20:21:54 -0800
Message-ID: <20261201042201.3199928-16-song@kernel.org>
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

copy_to_kernel_nofault() and copy_to_user_nofault() are declared
notrace in <linux/uaccess.h>. They call pagefault_disable() and
pagefault_enable(), which are plain inline functions, so an out-of-line
copy is untraced only because inline implies notrace.

Mark them notrace explicitly. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/uaccess.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..dd83c33ec23a 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -260,7 +260,7 @@ static __always_inline void pagefault_disabled_dec(void)
  * User access methods will not sleep when called from a pagefault_disabled()
  * environment.
  */
-static inline void pagefault_disable(void)
+static inline void notrace pagefault_disable(void)
 {
 	pagefault_disabled_inc();
 	/*
@@ -270,7 +270,7 @@ static inline void pagefault_disable(void)
 	barrier();
 }
 
-static inline void pagefault_enable(void)
+static inline void notrace pagefault_enable(void)
 {
 	/*
 	 * make sure to issue those last loads/stores before enabling
-- 
2.53.1-Meta


