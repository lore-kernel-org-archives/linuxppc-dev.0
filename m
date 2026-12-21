Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD16606A68C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hW6f4KnA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt7K60BQgz2ygh;
	Mon, 21 Dec 2026 17:15:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797833705;
	cv=none; b=DG6Ec0QPZd1X3b3P+LmX2jVMmpLcrz6sqwF8CjyelzM5cVX5Fvc5KICnPJMemWbkuuGRuZvBn36SbmS3qo3VqYnVHjPUDjtad+7d/3fLbUKv1N1y/Dhcr4qg8Zd0ZUmLLOIbpbmnvWgfjZl1RBnGCPphv+0RMGCUPLbnuS5oZdmnX7pXV1irihOWbyjJ2yGA3HYcYUUfajYx0Y18kNklMjd7xLuONpoOzORL0lSpdMcKg1uYqkJ5X8ixetHT9uVFKpd28C9gL0ghwl4pMW1moJKTQz4nogzPVPcDm54w/Wz0m8pbQvU+nPGhWhiC5gcNLij9q3WtSrR1fB3SfSFEAw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797833705; c=relaxed/relaxed;
	bh=KJeMCwZLjgGZKeUw3VWwAwISY0J51qhy25Cy2We8qPo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=cfSQrDzYsxnOBgZ7RS91bZOrCI8Tuf6EvUtBTSGIluoOuMs6+7UJw387j03NpRE4bMk847wsfcr9teniAJ/1ggjiLNCaYbSQl/UaCQM9ilPe6eyDwTDxCLeq/BL80sZ7QinM0cvNx7mycVflci8VmrDKdpsjfD/aR0QUjbaZwoysag3X3+/7GrdEACiqXgo+JYLh9zvqXUUY8FJn+degVJsjhaOfOGamAPN2JLhW7px1xWzuHtC3iRC7R6AbQcbJlNC54j+/jdjVJcSIq9TwZA/CBZ99nArNXW5rtwCwapNGsRxr54q+UygGq0xoey6hk1hne4sQHEoqgVCy06N8IA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hW6f4KnA; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hW6f4KnA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt7K516SMz2y1Y
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:15:05 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 42821416CF;
	Mon, 21 Dec 2026 06:15:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8ED341F000DE;
	Mon, 21 Dec 2026 06:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833703;
	bh=KJeMCwZLjgGZKeUw3VWwAwISY0J51qhy25Cy2We8qPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hW6f4KnASMIDJQuKKoGCrRCKrRnBNfeLWVoabc9fvL/3twmCsUCbkKbM7dGXRMwIQ
	 pnrD4prqnGLTHwOsSnTLgsmbSNLc4Oc4vmEt+BpkY7Dq0vvdRJrwnhD2SlT8c66Cwq
	 y48rsd05UL2ZtT14XjZIa03J6I3R3uK6yvLmK/xPXASponpWVckZ6k5+3661FcSYio
	 CwjeWmSPaVYRUG2ZXjRbHOENCJE0VEXxVFGlmw9K/Hw4qbubCjQ8BStRCTntmiKlmT
	 qp7eTMrQ6EYC72WmjyAhXXWXFNdnn46SOLhr8bdvXCKkLiVYb9nKpGZ1GxYAEC/1wr
	 pWbJ2SYNRW7ow==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	stable@vger.kernel.org
Subject: [PATCH 5/7] KEYS: trusted: Validate public_len before reading key attributes
Date: Mon, 21 Dec 2026 08:14:20 +0200
Message-ID: <20261221061422.2218551-6-jarkko@kernel.org>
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

The objectAttributes field occupies bytes 4 through 7 of TPMT_PUBLIC.
Reject shorter public areas before tpm2_load_cmd() reads the field.

Cc: stable@vger.kernel.org
Fixes: e5fb5d2c5a03 ("security: keys: trusted: Make sealed key properly interoperable")
Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 security/keys/trusted-keys/trusted_tpm2.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 30188a0ec676..621f8ffba17e 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -425,6 +425,9 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	if (private_len + 2 + public_len + 2 > blob_len)
 		return -E2BIG;
 
+	if (public_len < 8)
+		return -EINVAL;
+
 	pub = blob + 2 + private_len + 2;
 	/* key attributes are always at offset 4 */
 	attrs = get_unaligned_be32(pub + 4);
-- 
2.47.3


