Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40463606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0pepHMC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNfJ5FRHz3c0H;
	Sun, 20 Dec 2026 12:12:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729144;
	cv=none; b=FyKolccfITYjMk6jFKD7ekqnr1ifjvKWUoAIEDosJvCxWvqLfGq7Fgs/3x0FlyugE/HqA0oRcWqbNxkG9S7Q+EwTomdZ1cTIqlI7naR03sPY/fy1YYpzs5vHLwngbFKqyJ+6TdQUtg4f8YM8baI5Uy/x/Sxz++ku1ojk/EUXwR50yUruMw8rvGY7B02Pe6mEGKOPwzUW58ukPyjTiVMqjZzkvAVQmXQBENoEEV+rYNAKfG4PAyIOkuU8+uMOqrjRRodqLjqa2tZqO/OvvuTYhLhEfxHo1YUT7j7lNRoRUyH9O72aitFQmlzFcSXH5+3exErGM0rED7VhmS8QpyRSpw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729144; c=relaxed/relaxed;
	bh=kimBFdqwVUtnNdu0qNmX0pSLi5igEQ+QuiY8XLuWh4k=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ndxJXoZIGYVo3HNlSPcLEZqrj4GwlAY8SKxw3pDnGIM/aHoFpN4jWFJnCeLCyymRh6jzm5RBGZSyHOoj0THj7IlaMCC95BY4g81idDXXwbzIrqiabJwB3DSfR9mZXkWMQz8jAITQnNEzcyjt8uhCPxjZTiAV8ExOBG0mrLFU/9Yx9DUvLMWx6XjRJtgyw234cGP/3gdiAP1K69fr8vvY8qlTRbM9MnBjTmMqRlUJhbipdjqBbz10ZKhNH6fyD1U9cewuh+XVIyBpeQJG27tepWXBboFIox6kgG55jQdWmUPrWoFgvHzxRctrk0Qcb7tUJ6ZCU/u4nKm7LGEXE8ajzQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0pepHMC; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0pepHMC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNfH6gNkz3c03
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:12:23 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 0CFE26186E;
	Sun, 20 Dec 2026 01:12:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4D92D1F000DD;
	Sun, 20 Dec 2026 01:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729141;
	bh=kimBFdqwVUtnNdu0qNmX0pSLi5igEQ+QuiY8XLuWh4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U0pepHMC0G3y2d0GdsoL2juv4g/CeAes2b9R8JNiBywgM5YrTunePFBFdzU+KmKwr
	 hCZwVf5IdUcwFtKkOvIaeCLnMbtYxDB/QTr/1KUfDoGFZu63qLcYLSRjgw4gjdwi0E
	 Qe2v9IiWkys9RKp26IeZzJI+Q/q8A7odmGjKkLLfBPxCL3ZRylZF8RYoYE7nZhy9nu
	 64nWPt9vGMRJKiY2Z8eObwpv5QwgdhmKpiPThyp/4se0DHYBLv1JYYbKRxx24rf2Hk
	 K8eDLniZRyIFarMlYcgf3s1fIG5tq2TgYGy1tNJAaWLHbACpNwZGQeptZUpxtz2LPZ
	 lnc8mNjChI6kw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 25/25] MAINTAINERS: Add an entry for the TCG headers
Date: Sun, 20 Dec 2026 03:10:36 +0200
Message-ID: <20261220011037.1461168-26-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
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
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

The TCG algorithm identifiers and hash helpers are shared by the TPM
driver and trusted keys. List Jarkko Sakkinen, Jason Gunthorpe and James
Bottomley as maintainers and keep the headers in the linux-tpmdd tree.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 MAINTAINERS | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f0a130a7472e..0f9839802ae1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27853,6 +27853,16 @@ L:	linux-media@vger.kernel.org
 S:	Odd Fixes
 F:	drivers/media/dvb-frontends/tc90522*
 
+TCG ALGORITHM IDENTIFIERS AND HASH HELPERS
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+M:	Jason Gunthorpe <jgg@ziepe.ca>
+M:	James Bottomley <James.Bottomley@HansenPartnership.com>
+L:	linux-integrity@vger.kernel.org
+S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
+F:	include/linux/tcg.h
+F:	include/linux/tcg_hash.h
+
 TCP LOW PRIORITY MODULE
 M:	"Wong Hoi Sing, Edison" <hswong3i@gmail.com>
 M:	"Hung Hing Lun, Mike" <hlhung3i@gmail.com>
@@ -28941,8 +28951,6 @@ Q:	https://patchwork.kernel.org/project/linux-integrity/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git
 F:	Documentation/devicetree/bindings/tpm/
 F:	drivers/char/tpm/
-F:	include/linux/tcg.h
-F:	include/linux/tcg_hash.h
 F:	include/linux/tpm*.h
 F:	include/uapi/linux/vtpm_proxy.h
 F:	tools/testing/selftests/tpm2/
-- 
2.47.3


