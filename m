Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9F7606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 02:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwARzXzf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsQZm528Qz3c2W;
	Sun, 20 Dec 2026 13:39:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797734368;
	cv=none; b=XV0ME1ks5IbkizwG3KjyATSbBjahqvrd5LLsxG7zQrTf9yp4yhjWEOyUjvoAW6h66lvebEenSCEG0GoGkQlVKUuJ++OWGkOinRVipPFh0Ajz0qrjCSu6BR/HKHp8P0ncPNfgIZ2R8bEtNbAvh1PzoBOHTwE7g1dRLEHo7SWXRyJ6YCG+TDJ6luuJxzBQNq6PCf8I0xKk7F2Xmj5qkzLsbGw77rt+l776cqQd21wtui+6sX/36LTqzCMlt9vy5RUdoKFIBHjC8EjRNEcynYR7ZS0JLnE+s84MuTzowxT6uy5/jhxx0psQNJCRe02dbYpj0Q9UifadqbPyoCkvDnZi0A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797734368; c=relaxed/relaxed;
	bh=iH/dgQELmtkHgvS2aMT08e8jjPL7zUJC+qYSAhAcMzM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hN7cRG6aFmqolODnuk7Oe+WASgmGLY32UKgVaeb3ED8Koc3cSfQZBIYqxVUEDNRgidI/A/jZEGlSATPHsEpfWB0CBFP0X+MTcP7BequFJ5tZY5nvwWiDDgZoob9O5n2huY5bJBCk+tzY4W8SFjoK8TMmkDZswBae4HawysgouVGTopqtX3hgtW/oQj+Ij8lAv3TLjQm37zVGJArPWoVc27ph1KPP3Cu3ffpHp/p8vmdSVXQ1gw19/pPc78D2sdMYTxTFRpCYBDgKDo8v9e7VICuQkWI4SG9UXscVZzd4/5+vfH+2iPqDCuifVcVesmPy1BArTfvpr333eOMVow/S0A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwARzXzf; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwARzXzf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsQZl6sb4z3c1B
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 13:39:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 188A26190A;
	Sun, 20 Dec 2026 02:39:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 57A811F008B5;
	Sun, 20 Dec 2026 02:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734365;
	bh=iH/dgQELmtkHgvS2aMT08e8jjPL7zUJC+qYSAhAcMzM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CwARzXzfzegRDyt3FBU6zOqgwS0SmE5Cm2RZt0zdKUrVbh9TzLeehwi07SW1lWj3m
	 la+4rNgLSMXB7WhQE6SFQkIZ1KCOpBHhCUdTnQsQAODGicjKnrGfe18IyIlTT0yL1R
	 2WNc5X47Qq2BZ9WMcpn16iNyqf233s7rLNcOvmmLRWp4M5Yqz6gPRezWNcT8DPSehk
	 R3Fmamav/Q4OPXvR2xbI/6RIugNhWzA8FK10R9RuDjr/j/Q1eqwOOZcKzpwjDcbnz6
	 9VEQNsIeJRn/kJ04wUsbSYKOo5LHm9ZfVwMpIiYuazSf6aIPoz+rMyMpHAMnJi6348
	 gH9EmKE7nioWw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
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
Subject: [PATCH v2 21/25] tpm2-sessions: Trim away the out-of-date documentation
Date: Sun, 20 Dec 2026 04:37:44 +0200
Message-ID: <20261220023749.2382873-22-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Trim away the out-of-date documentation. It'll be replaced with up to date
documentation.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c | 59 +-------------------------------
 1 file changed, 1 insertion(+), 58 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index ed4f9556eef7..422b41a8ca44 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -3,64 +3,7 @@
  * Copyright (C) 2018 James.Bottomley@HansenPartnership.com
  * Copyright (C) 2026 Opinsys Oy
  *
- * Cryptographic helper routines for handling TPM2 sessions for
- * authorization HMAC and request response encryption.
- *
- * The idea is to ensure that every TPM command is HMAC protected by a
- * session, meaning in-flight tampering would be detected and in
- * addition all sensitive inputs and responses should be encrypted.
- *
- * The basic way this works is to use a TPM feature called salted
- * sessions where a random secret used in session construction is
- * encrypted to the public part of a known TPM key.  The problem is we
- * have no known keys, so initially a primary Elliptic Curve key is
- * derived from the NULL seed (we use EC because most TPMs generate
- * these keys much faster than RSA ones).  The curve used is NIST_P256
- * because that's now mandated to be present in 'TCG TPM v2.0
- * Provisioning Guidance'
- *
- * Threat problems: the initial TPM2_CreatePrimary is not (and cannot
- * be) session protected, so a clever Man in the Middle could return a
- * public key they control to this command and from there intercept
- * and decode all subsequent session based transactions.  The kernel
- * cannot mitigate this threat but, after boot, userspace can get
- * proof this has not happened by asking the TPM to certify the NULL
- * key.  This certification would chain back to the TPM Endorsement
- * Certificate and prove the NULL seed primary had not been tampered
- * with and thus all sessions must have been cryptographically secure.
- * To assist with this, the initial NULL seed public key name is made
- * available in a sysfs file.
- *
- * Use of these functions:
- *
- * The design is all the crypto, hash and hmac gunk is confined in this
- * file and never needs to be seen even by the kernel internal user.  To
- * the user there's an init function tpm2_sessions_init() that needs to
- * be called once per TPM which generates the NULL seed primary key.
- *
- * These are the usage functions:
- *
- * tpm2_end_auth_session() kills the session and frees the resources.
- *	Under normal operation this function is done by
- *	tpm_buf_check_hmac_response(), so this is only to be used on
- *	error legs where the latter is not executed.
- * tpm_buf_append_name() to add a handle to the buffer.  This must be
- *	used in place of the usual tpm_buf_append_u32() for adding
- *	handles because handles have to be processed specially when
- *	calculating the HMAC.  In particular, for NV, volatile and
- *	permanent objects you now need to provide the name.
- * tpm_buf_append_hmac_session() which appends the hmac session to the
- *	buf in the same way tpm_buf_append_auth does().
- * tpm_buf_fill_hmac_session() This calculates the correct hash and
- *	places it in the buffer.  It must be called after the complete
- *	command buffer is finalized so it can fill in the correct HMAC
- *	based on the parameters.
- * tpm_buf_check_hmac_response() which checks the session response in
- *	the buffer and calculates what it should be.  If there's a
- *	mismatch it will log a warning and return an error.  If
- *	tpm_buf_append_hmac_session() did not specify
- *	TPM_SA_CONTINUE_SESSION then the session will be closed (if it
- *	hasn't been consumed) and the auth structure freed.
+ * Cryptographic helper routines for TCG TPM 2.0 integrity sessions.
  */
 
 #include "tpm.h"
-- 
2.47.3


