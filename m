Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D40606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 08:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAUcSo6r
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsYmS2zSGz3bVh;
	Sun, 20 Dec 2026 19:03:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797753800;
	cv=none; b=nIbz8YNFt1FNm+GVId08mAuxJ+elawzUxRdQ2IFst0wywDwQr3BMZ0p/+EcNkehT5a2VQk7coK8OW5KKaFYUoa3Po2AknJ/brTHG4c5kSZ7M4HEu+1ojMCMgTkJW47EzxAwMad41Xg56eaNeIWMpl4WhCaIDDtCWJst/BYrvuAI5vHR2pmQJecmLCAV06Gsdp4zrZyWhJnISL0yklX71uAxsTJfWLYuNgfn9QLjpx8PvUdC8x/WhRSyTelsmQ3H11N1t2p6m7HXCYkfRe/YeojG+2X0EZr3aRiF+gtk9o2iSpb7yirvf+jNN8bE+eadcgM0CwwmW6oH+p/UqGaHMOw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797753800; c=relaxed/relaxed;
	bh=QO5bCkE0ikdQIdlTsFqftz0LPwjfu9Gjk9FpvdIx874=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=ROII7mH7WF3n3oJZKmubQnsogNTr2rglQXtfI0FyzcjRGuhlrJiA82NEZXQ1Prj9V4z0oly3j1jmGL2SdkAfrs5fpDnAkU7UkwU1sw+Eb5M9AUd8GIJQRtgSjs2JaGlrgEm85IK4dpzj7Kp3p4QnrLJapfrsgpOhyFpTCd+Rf8+3dmfdAby7QKlvfvMroy8QrDJtr+wrvcCuDfZ3Obr1eLTKCp4ZEWOiNquAFYbQehutRjENxedzmiQD/WxWO/vGAXKnNqzWRzBIpsWO4PAevWumNB+QCq7WvPyTcOyRAF1MdIswpIPR1VpVDg6XZR21a7J4l2aoQCS8V3ZPNgM9NA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAUcSo6r; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAUcSo6r;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsYmR1cxfz2ykf
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 19:03:19 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 9DFEF60110;
	Sun, 20 Dec 2026 08:03:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C0F3A1F000D9;
	Sun, 20 Dec 2026 08:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797753794;
	bh=QO5bCkE0ikdQIdlTsFqftz0LPwjfu9Gjk9FpvdIx874=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QAUcSo6rQajMyxa+VGJCk46T9ETu0/hCGhHbmD1INK6W2WIptXwxuVsvLB2qAU8WR
	 i08J6DMk+ViYUSpQje/TzSsOiNq6AUUZ089ij3Kzj3NP0V6rld79N5DqWlkhtohL9W
	 Ji8WPn5gZiiptCMBOaQr/Iv1ljmRE9FZryV2X63AuIKR4cHvacjv+bUocpEFCPNqHT
	 U3QuSwT2pvLtVNoSFs02iNRmTGCBzq2da/s+ud7rYLXM70JJwWxoHlQlAQccfXtNPt
	 SAenz4knAkNXpgXk1tpHY8/NABXb1Ph6c1Msqz0NXyJdrhuE/OLsDhUa+bjR3+yxzw
	 6645dGw5n59nA==
Date: Sun, 20 Dec 2026 10:03:10 +0200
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
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: Re: [PATCH v2 21/25] tpm2-sessions: Trim away the out-of-date
 documentation
Message-ID: <ayeLvt7VF4gAa7Ky@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <20261220023749.2382873-22-jarkko@kernel.org>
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
In-Reply-To: <20261220023749.2382873-22-jarkko@kernel.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 04:37:44AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> Trim away the out-of-date documentation. It'll be replaced with up to date
> documentation.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Out of band patch that I forgot to drop. Nothing to do with this and
meant as fixup to fold to another patch in TPMKey patch set.

Will be dropped, has an implicit NAK, and can be safely ignored.

Br, Jarkko

