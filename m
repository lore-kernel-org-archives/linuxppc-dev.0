Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15C7606A332
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 01:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPHitVqi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsNt61T8jz3bcr;
	Sun, 20 Dec 2026 12:22:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797729758;
	cv=none; b=Cg2U+6uqzXbtFLc//9/R0rcMvknj7McelQqwO+IMf7K8DWsl6MhDboNW6NXhrKJeKUEfBR+bkquhhR/wloSarDgu+ZwzWTEZPznYTeUMDd8EHTpkc7Ml/omhUJOcRHJk/m/Y40wXnsb52lfE++f5QM4xcFJumzFxrTXDlTYCmLcFSUWts4OC9BOu5YDSPST/ESoh+kzT51oHiipZRoHnuTSp1etPyw8x/tufzHQZCRPZjxlpfsqvotj7mejCkSiT1j+/CIRbr6mPZxg+GY0y1NH9hr1tyGVyUWMM8FHYT/CywFj+0ATvqARlR6e+mWy5GROo7nU8PhhK6fCF9n29qw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797729758; c=relaxed/relaxed;
	bh=XaqJJc9O3Sm56y8BCXk7SnkBEr61BnNE73SbJTMzeD8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=a92/Opq/ZWVWP4zXjxmCLnLbq5ZS5B1+81V+XijmK4ioxzisKAUYO2CMzhWxxQnwe/HuFYZcEKkE725Edmow6gwP6Z83rnBsGqTTdni0jBL2eBLl+1JUqmUYT9Oz9WfdgMUGw+npE2+J7i9ls/jhHiCu+m5V87IT0HuGjLktAXtakhBpyg9yZU/TDVVeu7AuJDbNRlX4rAHx80115mya11jgJIp9OUNUQuJoTsMgglSwzIryqVqEpyJ1I9BOSuRapt7svPoiiHL2B1usLc+s4hmhghOToAb62eqG6p/0TsaU5/3qEpnKhw9jmQWzBlFfVRuP12ehjmXkl+1zSzaMUg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPHitVqi; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPHitVqi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsNt53Ltgz3bbY
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 12:22:37 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id B0CAA42475;
	Sun, 20 Dec 2026 01:22:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 189691F000D9;
	Sun, 20 Dec 2026 01:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729755;
	bh=XaqJJc9O3Sm56y8BCXk7SnkBEr61BnNE73SbJTMzeD8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hPHitVqizgoicpeHpTRc1kRNFvNSEanK2YTc8LR0jnV2SnknrQUApbZ4loXcoSZDC
	 DPjCDa8pB+RdOPpejkgZKhyspGOeXt+dVpNyKDihH68BB/folfuKSbucf3djxLvk3O
	 UPvB/zjqrCxvCh3bN2D89wBhMh8xLeetnAePBkReyK1ryctViUmFyQzrmybTjOqJLB
	 1mRgvCxDYSM8EvjT+YNhJ696y1BYntxxQBonqFdzEADIe3Az+Rny6WRQFQ8KfXPmzM
	 6exbes88wDPzse5T4/bRomH40TpFgC2+scA8xMmtZzqqry/wAmWzkr2F2nqoMMiKrV
	 B2/6js3QWOxqA==
Date: Sun, 20 Dec 2026 03:22:32 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org,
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
Subject: Re: [PATCH 00/25] tpm: Refurbish tpm_transmit_cmd()
Message-ID: <ayct2Dwl_Kpx4E-D@kernel.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 03:10:11AM +0200, Jarkko Sakkinen wrote:
> 2. HMAC boilerplate makes the in-kernel TPM code obfuscated, and makes
>    in-kernel TPM code unreadable.

Oops, I mean makes the in-kernel code obfuscated and unreadable.

Br, Jarkko

