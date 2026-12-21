Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF9F606A339
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsLFbKFJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt7rc58gtz2yYs;
	Mon, 21 Dec 2026 17:38:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797835136;
	cv=none; b=cqISxDI1+LMUIJxWqUA24a1Ch2qf9mlbIQCWMS3ddwu3gUvGTJyWWIjbVx7r3WOj1fwjkh2+oiS5ttg0A2Arlr70X4O4kNAaVoDCRhWFB/bZIP1aF30rJO//Wa1euVpJgnJQYU42tPVVfZhadmiEzYduBIUyhu1htSnxyV2Kfw1WgBwX6tiJ7SWYU/uy2IWBVFJsnaUaUJ/5YJ9aOWgTI2JMPLPzPRCda0D9Ie7KSK1x+M6n5PLNt0w4OoXgoMmGwiIpy+iH9IwU9rE/dNxlZwN6pBRJpJY529uoAp9FCEW6OHbFJPGMqOvnwmfwixGQQLNJqtlqxhzIj1ODZL+Z8w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797835136; c=relaxed/relaxed;
	bh=L95zVghnvXKoJDG5S28ekhx4iDa1cZqYReZGgRI/9ow=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=d/RCDpv52pS+KIdhWDBAw8W2xyQvT/oERpX0i+wdEjsPp/7w/z7AOpiJ1tYD/iu43hZxzFiT7pg0yzv2U/j1VFyuPZ0nni0URmK9dl/6pD30D6TM3SqUkXysuYpdx+qPH4ruq9BaAOVOu06y99L4OiO6DT2ywRPn3nEOMd4lDTKd3F+fthOQu6FwKi9o3tRPkTnKboexiCYJn8fE1MZsdqWLU6CSkxgT0jLSlj5FvUjoGSwAopLLe24cka7QFwYYXm6s6DZvFoZk57ovrjN0Oly9bnWD13TM5wsKKccBWQkp12s9qxSQ6f6drDeAycV8SepbS32LwgKisWm4kt/K9w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsLFbKFJ; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsLFbKFJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt7rb6RLKz2yQJ
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:38:55 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id CBD5D6022C;
	Mon, 21 Dec 2026 06:38:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 02ACC1F000D9;
	Mon, 21 Dec 2026 06:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835133;
	bh=L95zVghnvXKoJDG5S28ekhx4iDa1cZqYReZGgRI/9ow=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lsLFbKFJrn3cyk+g5aP5wvGAZ2E7rMeXIQn4JmiIm3oXaln1rnTTGH0Z/8cngG1Xm
	 g1dev2gEW3HscY010cULs8GXKxKyxnmLJKkPk0hx8YTPhJ6xcArD4mTRsQ4Tfvg8kD
	 myQh7aaaW+vftJUFJH3f6I82B5LiW9e0xOCOX1f/3myOXTouC7yXae3z2csZz/z8WT
	 WC2cpysoxnzjpzdyajm7FjMRoh58yVT6WmXPys+P5hc9IDW/Gab2r1IzdBVamZ6r0p
	 0oY1chr2QkuEgthGUb4P6UuU9qetx+d/rj9bOUhFQCvHWkw4bzWr4zx1zPYQVrJb2/
	 FmlZHc+0VFaJA==
Date: Mon, 21 Dec 2026 08:38:50 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: keyrings@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>, Arun Menon <armenon@redhat.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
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
Subject: Re: [PATCH 0/7] tpm: Unsorted collection of bug fixes
Message-ID: <ayjJemnoihTr7HfF@kernel.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221061422.2218551-1-jarkko@kernel.org>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 08:14:15AM +0200, Jarkko Sakkinen wrote:
> OVERVIEW
> ========
> 
> Gathered the patches from [1] and [2], with the excepton of tpm_tis
> patches, which are low-hanging fruit perf tweaks. [3] is addressing
> tpm_vtpm_proxy issues, including associated bug fixes.
> 
> BREAKDOWN
> =========
> 
>   01-02 Drain callbacks and release resources on probe failure.
>   03-04 Validate the NULL primary and the response session attributes.
>   05    Check public_len before reading objectAttributes.
>   06-07 Avoid redundant TPM_STS reads and defer the settling period
>         until the next locality request.

No Sashiko issues.

> 
> REFERENCES
> ==========
> 
> [1] [PATCH v2 00/25] tpm: Refurbish tpm_transmit_cmd()
>     https://lore.kernel.org/r/20261220023749.2382873-1-jarkko@kernel.org/
> [2] [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy
>     https://lore.kernel.org/r/20261217235106.2732079-1-jarkko@kernel.org/

> [3] [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
>     https://lore.kernel.org/linux-integrity/20261220174406.2545901-1-jarkko@kernel.org/

Neither Sashiko issues in [3].

Br, Jarkko

