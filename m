Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051C2606A32F
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLNagbL0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNcx0cKvz30hq;
	Sun, 20 Dec 2026 12:11:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729073;
	cv=none; b=RvHa+wiKsKYJTeQNDlhqHophqloj+Hrq1/wXzQlaV+oZpJajJk8C9EyuNwQJl0EjPLNoGore/wXjB6m/+MYOQmnmJji00yaR7xQmzey1k+mI9M0yWUZ6pLkULkIFBo2k+szGp7gz98EFR2rGpaoosu2ThDnwRo2ct0EdoOFSgEg0iZP1cH5EOTYvIZiZk6T9+Gu21bFbD9BB0W1NqXZ99b3cnvq1PbRGzwgKSKeiLiqMb5bU4if/FpW2PetohC5A1VGXo+cpQdij/ra2Ub7JwQdQ+J58qk+udmBCi4ALNFLvLEoZAyaNZMc3TvKdcNwjEIO4skSp7yXybV8bffZqdA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729073; c=relaxed/relaxed;
	bh=2ytLgjPgM/vsuhIkjORCOfcKx3N6sC0lc5R2VNQ65NM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Am5uhlhHaTIAJEo+NcwsQRXx4ayxnjoiFh2l8NS4Cx3h1jZOgKVytxd7VwZ9WuAp/f3Rx7wCupQp/Vj0YqxLfjcxY1HShIwoE2Y1Ye1tV+Q5sgOCcSh//CzCe4kLBlNpS8r6zqlkKBmV/qpPSXh3vX2HkOJHcskPm9uN/eg2V6w5rfcJtgz65e2w3VOR7gpD6KEDRMvRIzIqbTl1BeXYeZNpOmnqHLyPa8QQ09sr2qPX7slUyRDj7HPTmuK1an55nGYDZX3f5hls6wo3Y6NQ7spD6LW5NdP9r0E/UF4yj8D7WgODfG4btnl4IFIbz0pod20hJRE7K6j5pwrHLJKv3g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLNagbL0; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLNagbL0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNcw3qsYz30WX
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:11:12 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 8F2B860F95;
	Sun, 20 Dec 2026 01:11:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AE4371F000DC;
	Sun, 20 Dec 2026 01:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729070;
	bh=2ytLgjPgM/vsuhIkjORCOfcKx3N6sC0lc5R2VNQ65NM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QLNagbL0O7ajluezZJSuNGvV/UFLd4CxwNsYMsEJ403NrXgqLKuI5tjC04FmQySoc
	 4BdxyolkoVkZEfpV0cn05rs9RHf1FuT1WvVIczNhf9G3GK6HoHVf8W/QGgadOhL/ND
	 0ymzLU5tdvPt/Kh1fMT1kV/0+pAru8rR7Y/WpdokUf+D9Q3WGhkpfjo0JS3c2h54G1
	 gxhKAmd8vNWgw1SBbwtSIxXPvDDGj9LcZV45GTs6IOLmoLDNfgWw8j1ZqXUuYa/qoS
	 59ztFR8besuJRkun2NxSzSCLeIXBMp5/CRQQ/bxtzS+jF+MfWTkzqwezQ9i2dzzxYD
	 LWklKaxmjk9nQ==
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
Subject: [PATCH 06/25] tpm2-sessions: Reject mismatched response session attributes
Date: Sun, 20 Dec 2026 03:10:17 +0200
Message-ID: <20261220011037.1461168-7-jarkko@kernel.org>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

The response HMAC uses the command's session attributes without checking
the byte returned by the TPM. Reject mismatched attributes before computing
the HMAC.

Fixes: 1085b8276bb4 ("tpm: Add the rest of the session HMAC API")
Link: https://lore.kernel.org/r/32a8d3f585f08d3f19a591c456fc6cf597627dd8.camel@HansenPartnership.com
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 0ac7386e7d42..5aea044b5f6d 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -831,6 +831,8 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	memcpy(auth->tpm_nonce, &buf->data[offset_s], len);
 	offset_s += len;
 	attrs = tpm_buf_read_u8(buf, &offset_s);
+	if (attrs != auth->attrs)
+		goto out;
 	len = tpm_buf_read_u16(buf, &offset_s);
 	if (offset_s + len != tpm_buf_length(buf))
 		goto out;
-- 
2.47.3


