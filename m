Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB86606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 03:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iv1h6Hkf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsRYv6TXYz2yr7;
	Sun, 20 Dec 2026 14:23:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797737027;
	cv=none; b=owmIGB3xhd6L3VPw7hs55/uF5QB2VapY2ZQlj1NKjsn1IO3TJZqM/Le0viXbRlYNtkLJOJcINoML7VxwyA+Q5isyollD07AnThl0VLN9Vyx7hrG9OpeFHlM7GNl4+cMf2ltEJYgpiXxY5tmr0ZE1jPEeOeX4z22QwfP2s0WIbPHUkNuym7yv+4GccmAQEkJMCt7wSl7hh+oG16sjTQi/K+iJRKX5pFFd7t3dm6HzuxrIJAO2VMgxNQpuIpsfOa8rNrqTgesR/KpKYGset/BDbm2Wtp3UGQ1nWrogUnXEzHkffFv4Ri9mBg+sTRw1PUrwWNH/UWhTiCUbhACLQLlnww==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797737027; c=relaxed/relaxed;
	bh=iL2s5CZeLnOPn5Ah4crvVHgTxknqRHjhFPGCdkt3x1E=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=EhBIyWqdtBUogxFnd/4a8mfaC4MU6e1XmCvQ6p+cXA84JOS8M+jj1fOqQUo4PGDBqa6PsN0BMeaRaXIiHQj/NeFmV9FtI6eRzqkJ+/dc8qbyaFCBtHX0M3wBa9hiQ4hZthmejSPMdvvNu4EZ6VHMZ8+YGAzPt9jF+g6Gz2bgD2u4yiJLDFMugTk0STucNftg5CQdhJwn1aZx1rFz4hkB2ivYV+iuMQ9ZTKA+5Ad8XkYEbESibNBg/4qzuvKOdC8hy7gJOdc5b2GNn2O7864B3PBsu0mtXUucWUbSIH2MvGuzay+Yn6UG6MeIbuhXPXLkaTMyYEPbe6WKuSKbA28pwQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iv1h6Hkf; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iv1h6Hkf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsRYv15g9z2ynW
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 14:23:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id E0821600FD;
	Sun, 20 Dec 2026 03:23:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0BD911F000D9;
	Sun, 20 Dec 2026 03:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797737024;
	bh=iL2s5CZeLnOPn5Ah4crvVHgTxknqRHjhFPGCdkt3x1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iv1h6HkfmlvI7pU778PzOJVs+xcx+otN1zR04H9dZA4mg/KFZd2JnW4JsxhEbhxYG
	 Glfe2qJ0P++8h1FXvXZS79slBNo1jRKFOMsX2PogH8gnMdLaa85PETexN8h+/UjyXn
	 NZEQ4q1nNzo8ZRvIO0qaw25uSwZotXFaKDVKsk1CBImMekCGkA5JnzWyOb3H0HSDSP
	 KeLH/xgVx1opQgT0Gne3JXVJ5nlLMJOFI2Z+jaKKkMQZW8fymBFKNEMNiqpnGeQG9+
	 GGQhmPikZUpPwYAMlhb2+h7MNmvWuPzxf/O06aoU4+YX3WVKfOIjI0exlAiDdU940x
	 L2efGpdJc5YAA==
Date: Sun, 20 Dec 2026 05:23:40 +0200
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
Subject: Re: [PATCH v2 17/25] tpm: Use a static parameter body in
 tpm2_create_primary()
Message-ID: <aydKPP4sCCi6B9vq@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <20261220023749.2382873-18-jarkko@kernel.org>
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
In-Reply-To: <20261220023749.2382873-18-jarkko@kernel.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 04:37:40AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> TPM2_CreatePrimary allocates an 8 KiB scratch buffer for 40 bytes of
> constant parameters. Append a packed big-endian structure instead.
> Derive both TPM2B lengths from their contents and check the total size
> at build time.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> ---
>  drivers/char/tpm/tpm2-sessions.c | 139 ++++++++++++++-----------------
>  1 file changed, 62 insertions(+), 77 deletions(-)
> 
> diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
> index e285ecc01384..0ccf7bb7497c 100644
> --- a/drivers/char/tpm/tpm2-sessions.c
> +++ b/drivers/char/tpm/tpm2-sessions.c
> @@ -1236,93 +1236,78 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
>  static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
>  			       u32 *handle, u8 *name)
>  {
> -	struct tpm_buf *template __free(kfree) = NULL;

This trick can be possibly reused in some other sites too for more
complex protocol constructs.

And should be because it is easily verifiable. It's now very hard
for this function to go absolutely wrong.

Br, Jarkko

