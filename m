Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82668606A325
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 04:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nocjx8uR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsTfv5mNWz3bmc;
	Sun, 20 Dec 2026 15:58:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797742695;
	cv=none; b=fBgxSSgyRlU0yCON6AEK1GNZrxiPU6YOJxQ7hy+qF7e52t1KAPAFwnhV+asm5VZHOdda2QZqcbKGEb07bPAthOGxurbfuS4vf98KecIXS7m3HYFmPArt5u5Xv1xYll6BrwnfBICNgOMVNlSYuaQm7SpvxtGyIJfZzUhG80jo3SH8PAnW1kNyJgalANkA94XA/gwVTU5poVTUdB7jNKsG6l3fKM1j9ODC3TopKPdkmL1lsZUh1VMLjk42YM4F6NhKRCpIr7OeuixF+NOighIvUy50k8XNdcYKGGfSBxreYqiaU8cM1aXp9c0yHIXOHvrSiDtxX14fVWT3E8xWv/oCKg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797742695; c=relaxed/relaxed;
	bh=LhqI9F3xIBMwShaban1pfLb02E11cSHCbk11w7NthkM=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=CwtqvqElQf0pXZixqO+kGxCaU/6p7LJgaG+SQZE11Oud/XBPcSybJLil7r+m6Sgop24iyx1WlJ4LqaNtwRneofyw/70l4sl/1BCDxDegc/n0Twcub1EM7oW+QRm0ug0zPs4IRum/gzzWtcurG3pjxJxZrITvcQiNVPLCIUJ9HMy+Ilt0MDWS5C2O1YLHSfCrUi8KgRDSa0pI/FBwBzkTw8qzn/Vw4og8gBtfltmoAH3nBAJDapPmMEaTjHer4T5JqmWdUqAOz7ZvENbXjj4U0zhzSxdvmNYEU6owa5iULWTr9MmLKo8i4NF8Kh4jirZiDDWq7Oxjahc27A9oY/d0Kg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nocjx8uR; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nocjx8uR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsTft51Jtz30Pp
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 15:58:14 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 07673435BC;
	Sun, 20 Dec 2026 04:58:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5F4C01F000D9;
	Sun, 20 Dec 2026 04:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797742691;
	bh=LhqI9F3xIBMwShaban1pfLb02E11cSHCbk11w7NthkM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nocjx8uR3doUB7krUpBY1sUevx1vhA59w1jy31PDyt74Jbo/xC0KC/9OJ4LrjaGBQ
	 xBtAG42wgKmGY8tWf2+GaHt889tyiCzXkbCtcq4f28Dtp5/8m5SwRpQTF+nWV7EPwD
	 xdeGQxgRKmVJ76DNHafMq0Se8EpGHc7TgVAiZI1JfIgzJb6PtpMJgS/twkT+GTCPvr
	 3k/VPCBjjFJ+jm/DJUDs6kpCoOeU9KedVgXFezhwHzRzyHVWm1oQppHUzN/ARgNad2
	 2LUolqt3aPZ6XXrpeugmET9gcT7uY2FMsTzjycs8s2RBd7ndUvTIoS2btFiblVJV0g
	 Y+/5kK4iWgRpw==
Date: Sun, 20 Dec 2026 06:58:08 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: Re: [PATCH v2 00/25] tpm: Refurbish tpm_transmit_cmd()
Message-ID: <aydgYG9Q521D5LIU@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <aydH7m7mDJB3tE1J@kernel.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aydH7m7mDJB3tE1J@kernel.org>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 05:13:54AM +0200, Jarkko Sakkinen wrote:
> On Sun, Dec 20, 2026 at 04:37:23AM +0200, Jarkko Sakkinen wrote:
> > ...
> 
> I'll address all the remaining Sashiko issues quickly.
> 
> 1. Should tpm2_read_public() be declared inside the CONFIG_TCG_TPM2_HMAC
>    block with a matching static inline stub?
> 
> Yes.
> 
> 2. Is the commit message in "tpm2-sessions: Drop TPM2_NAME_SIZE"
>    accurate about updating struct tpm2_auth?
> 
> No.
> 
> This version is good to go.

There's now 24 patches left in [1] ATM. The number will more likely
decrease than increase while the patch set is on a review break.

[1] https://lore.kernel.org/keyrings/20261217235106.2732079-1-jarkko@kernel.org/

Br, Jarkko

