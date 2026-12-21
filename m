Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCAC606A31A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUOf72dM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt7Jn64n5z2yYs;
	Mon, 21 Dec 2026 17:14:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797833689;
	cv=none; b=B0ISR4O/sn6Q/5MT2u7udQ26HtGdHy8lkID/9ZKHsSzUEjPphgsJHTSMuYWhnlrzmafLTQpShg0R92ZzNsFr0zncvhImPanCAWbmZV1WgEP/dLQekveokNYrzm5PEFj69x0uT8ZJ763Xjn92V0RbUEfeYWukfwihb/e3G8udPp93YbaUf29iAcgp6RrfYOS1k5duSoRBsWizCseP5LE74/HmPnD9sIBgDaFgRjh66Vlem8Sn9i62BJFccW1ga7I0et8ulr26G9VI7EQaVhTLbH2VbObGoIWsWSeu0xyWAlbok9o2AZ+iRuXp9xbHfSjW5IbucuI1j81iTLpaRPWEkA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797833689; c=relaxed/relaxed;
	bh=ZSGgrDsr0bjJ47lUwWPYUT25/0ShvRKifLq5ehD4sO8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Rzjxjxt8eoHrcTEKFribqyE2DTAuZ0mFbphL/L8NXGyNsPO8v+xXimmMHdqwxk5J1UViMdVHBU3byVh7bb40mj95sPGrFjLalg6KIAsCNRL40x4m+vRi+XVU0dYl1leI/9aSFCc1p/jGyJ4hAugCjBRi7lbEQx4ByGsKir5eyxvLiaX3WILLn1SnrKJs2k+hatZY2N43stsyKZSMur21mO0L9BL6sNIgj69RW8h9LPyuePssvPjlblvMqx/xCyTBOAZZx1m/ScOWxj9XXqsbEXRtjRcy2Soy2CCntt6pi23oJKBZGigw6sJQ/+404rBliiwxy81yQbCFWiXZnf4kbA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUOf72dM; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUOf72dM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt7Jm503vz2y1Y
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:14:48 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 44DF2611E0;
	Mon, 21 Dec 2026 06:14:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 621781F000D9;
	Mon, 21 Dec 2026 06:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833685;
	bh=ZSGgrDsr0bjJ47lUwWPYUT25/0ShvRKifLq5ehD4sO8=;
	h=From:To:Cc:Subject:Date;
	b=OUOf72dMq3ylZ6Hb4r2QIgCP+EQYHyE2//ky9sPx80DMcGG+BiQjriR03S2hBwPRs
	 sORx5GNDqLX3a+L1PPUoF58r77ZD0t++IDb26BjxbLR+lLrW5u7zdctO3Qu66H5yxF
	 /KmdpDY1S6bADDAiQ7LyJPx31zuJMyt1NpkbtcGzHBwRhgBGcFtEdyDclE0E3kIiW/
	 jbJUbrzMTVP8GO5H2zVwEhVHE4IO71QaC/tAex84q+tlpsLFCjS83tdPsG8Z9BL7j/
	 udAzkTIzSJUMEa0sZoGaqkyA4EE27OpFbvg8eFQFQRZp6y7s8Se20RLSIu09B0XCrd
	 YUbE3fgmaI8/A==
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
	Stefano Garzarella <sgarzare@redhat.com>
Subject: [PATCH 0/7] tpm: Unsorted collection of bug fixes
Date: Mon, 21 Dec 2026 08:14:15 +0200
Message-ID: <20261221061422.2218551-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OVERVIEW
========

Gathered the patches from [1] and [2], with the excepton of tpm_tis
patches, which are low-hanging fruit perf tweaks. [3] is addressing
tpm_vtpm_proxy issues, including associated bug fixes.

BREAKDOWN
=========

  01-02 Drain callbacks and release resources on probe failure.
  03-04 Validate the NULL primary and the response session attributes.
  05    Check public_len before reading objectAttributes.
  06-07 Avoid redundant TPM_STS reads and defer the settling period
        until the next locality request.

REFERENCES
==========

[1] [PATCH v2 00/25] tpm: Refurbish tpm_transmit_cmd()
    https://lore.kernel.org/r/20261220023749.2382873-1-jarkko@kernel.org/
[2] [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy
    https://lore.kernel.org/r/20261217235106.2732079-1-jarkko@kernel.org/
[3] [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
    https://lore.kernel.org/linux-integrity/20261220174406.2545901-1-jarkko@kernel.org/

Cc: keyrings@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: linux-security-module@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>
Cc: Arun Menon <armenon@redhat.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Roberto Sassu <roberto.sassu@huawei.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Stefan Berger <stefanb@linux.vnet.ibm.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>

Jarkko Sakkinen (7):
  tpm: Drain callbacks when cdev registration fails
  tpm: ibmvtpm: Release resources when probe fails
  tpm: Validate the primary before returning its handle
  tpm2-sessions: Reject mismatched response session attributes
  KEYS: trusted: Validate public_len before reading key attributes
  tpm: tpm_tis: Avoid redundant TPM_STS reads after waiting for VALID
  tpm: tpm_tis: Defer the relinquish settling period

 drivers/char/tpm/tpm-chip.c               |   5 +
 drivers/char/tpm/tpm2-sessions.c          | 115 ++++++++++++----------
 drivers/char/tpm/tpm_ibmvtpm.c            |  51 ++++++----
 drivers/char/tpm/tpm_tis_core.c           |  63 ++++++------
 drivers/char/tpm/tpm_tis_core.h           |   1 +
 security/keys/trusted-keys/trusted_tpm2.c |   3 +
 6 files changed, 132 insertions(+), 106 deletions(-)


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
--
2.47.3


