Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B637606A335
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJQn261a
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt7K318hrz2yfN;
	Mon, 21 Dec 2026 17:15:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797833703;
	cv=none; b=ER+jUuDrgaTV6q3zItbm1so/6MNNk80b26IJUPlJSQQzLzJEZ3s6V93MLZ43fXeDiLOXFKWG9kDtFb0I4kP2lzpTAo62Ki1iyFi31LcxfdOpCCD/i4JTL5B53OQWX05RS/OaX7aWT0HvF+WKbJ7EuSJxNQUhnixEJm6m2HRc7HCZdxsydMJwtjJRaOZoEs2ATMN/PpX8DrsXXzpgYBezWiehyezGEfAXkT0CtbfDidQ9MgaInq1hW/jLEjewoTBE1sxO1eIvTvJ6LPhQHrnNIcr7vEwFEGG5lNf87n+FEU+ejLm8potnA4cRDpK11LXd5rFPS1lkA3JHMXpbsOPixQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797833703; c=relaxed/relaxed;
	bh=2ytLgjPgM/vsuhIkjORCOfcKx3N6sC0lc5R2VNQ65NM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Ul6v2xf9UuPTJLlZdzZr3eAfEHR7l/CQSHyEKgdqdT2BGxhGdOLYCyLMj7i5Vrbv02u/ywLD2LQp41+9izLdCKTOFS6u36pNcdjd1ug4w8SkzhyGIwOgXMXUGiMcUv903bDzCU0BR2q6UqSdgfWL8uqGs1702/W2u1NHYfyXCOGt2R8is+aBhRlAthGk7UO2FMGKtJn/XXSsfb4XBIBcV6Xdl4Zt2GREcY3wmBlUutUFDznAnEZuIrJPSShMngORmWSeXGFDu9eOD1qf4mPunyre55tCeZgnHpnIAdNXFVdsGtFkRyRL5QjnSSfw1RXA3hf1I3Fv/MGBKZVMc9i91Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJQn261a; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJQn261a;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt7K22pYLz2y1Y
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:15:02 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id BC2546133A;
	Mon, 21 Dec 2026 06:14:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DFA5B1F000DE;
	Mon, 21 Dec 2026 06:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833699;
	bh=2ytLgjPgM/vsuhIkjORCOfcKx3N6sC0lc5R2VNQ65NM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cJQn261aZtxMrtDVI9h7FsUoKm+tcWM5YXI62MPzT1WPkJ4kudNjJPH24oSpXYHjp
	 NdMkZCdWgFxKS2Ac+OJqmvL0xRBjMZyj6Qtm+2wdiEjkeNoopGV4nO2SYjEUkcynhA
	 Q9FL6q6lf1/I18leCkjNoFQV0EdSk0VSa5l7/fTNu05Nt96uBrr7x1R7Gb6rwEKaCq
	 ZPlxezcW1uBFUEqDl8/nDB3jWgz5PetHl2o0x3kCfjk55yxA84XYum77+mdb78R6Qz
	 wZLJNlttlUc03ya8Sb9j24JqYaKIIqwHQ5/DsuHaFpPbuHwuaLmTdHs/sJit5QEWtQ
	 SmX6xebKMRG3Q==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Arun Menon <armenon@redhat.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH 4/7] tpm2-sessions: Reject mismatched response session attributes
Date: Mon, 21 Dec 2026 08:14:19 +0200
Message-ID: <20261221061422.2218551-5-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221061422.2218551-1-jarkko@kernel.org>
References: <20261221061422.2218551-1-jarkko@kernel.org>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


