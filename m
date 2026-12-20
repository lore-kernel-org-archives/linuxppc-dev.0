Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAFC606A325
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 10:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVjeEifr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsdWt49Ydz2yk0;
	Sun, 20 Dec 2026 21:52:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797763962;
	cv=none; b=Ybkg3pUGmvBcI9FQ2ii5Bv142A+4sqQVFW7NPtEPoxpP3YElWGDEyMck735ituPm0xg+JnpNvKrqnn5mslTx42Iojohq5FUA5P93twso/slg3PWzq7UvN41eosMKE8/bypdbAGVMX8DIO/EedBgWNkJWk2xhxXwJ8+GOA10VRnVhKlunZRg9Cf0RTS6puh7wJebm6V6ccdS3Hd/etkG5E5aKcyJQsPWEuGfTfpdPdL50Qy/TxGAEQJJNjiU87znjemex4ABNDNFVin4H1KO1a5u18sqWw7b5gMcSjXVlMm8+Yge588aUuKPuo/YY/ZLwmCvf6tA1q27u98Q/Iefm6w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797763962; c=relaxed/relaxed;
	bh=eRCYnJQUdFnEvPaUNQNQwqnSEtkPjOQ2zBUL/WorWnI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=DUPfh3a8hqwJKJfjXanE2sjZqCb78VpgGXP6jsIeFnC3G9usYlR8J3Qlkn8PhCU1G1WFJdKfNb1nDsK9kPi8Ji+/Oic21XqS9zY1imQ6PQWEiDnmMoY3f7a22MYwTokpEKHScXZ7QmKke7RfTXBCUkAiEbFe5nhcN49yqJO95fc1QEP7xASkrSFZr8LyBnSFYA+C0PCfoZqeL73r/jH4RkOhqAuNVOm6f0gDCPV9OmuOYf9Mp0Tw6kOTN5Jv0LfTJy3MmMzkj1+h8Ebohjt/Jv5WX/0KwMuMNLf+7BA2t1eIiVSbM6xZG7DfLviNuhdMEIaBpGuKhKw3KJApS3OwsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVjeEifr; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVjeEifr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsdWs6Mdtz2yjv
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 21:52:41 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 793CB44A02;
	Sun, 20 Dec 2026 10:52:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C69B81F000D9;
	Sun, 20 Dec 2026 10:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797763959;
	bh=eRCYnJQUdFnEvPaUNQNQwqnSEtkPjOQ2zBUL/WorWnI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VVjeEifrSvzYxr1lY8GIbAPqK+xHNliFRzr5lrdUxHtKwB9qLf+93jnbSZ+6KoZSw
	 yc9j9/hwwJceaclpG2I7CAgfteOEyA59x5DiwanRBZKNWwv81gbzgOboiprcSrKXoK
	 7DXpLRcSPSsStas/AiCr29AcdUETUl5F6UfQGzbM7ozCq1+XavWiJx+t9NFMCNyLSL
	 zv0mNGVvqwexZVt4QaIwqdEKwoQ9+AONRBsQMLNOvDpfmLNxLRXHHLPCy6/OiAe69x
	 lQlzAUsH9TCbh/mrR9hEwyqduC2xKgruddSe+uJjPkv9IuLPHqrknGsuDoHDi2uuEU
	 w4Mj6AQrcWpIQ==
Date: Sun, 20 Dec 2026 12:52:35 +0200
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
Subject: Re: [PATCH v2 02/25] tpm: vtpm_proxy: Honor O_NONBLOCK on reads
Message-ID: <ayezc_NFWte7eKo7@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <20261220023749.2382873-3-jarkko@kernel.org>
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
In-Reply-To: <20261220023749.2382873-3-jarkko@kernel.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 04:37:25AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> vtpm_proxy_fops_read() waits for a TPM command even when the emulator
> sets O_NONBLOCK. If two readers wake up for the same command, the
> second can return zero bytes because the first already cleared req_len.
> 
> Check req_len under buf_lock. If no command is available, return
> -EAGAIN for O_NONBLOCK. Otherwise, wait and check req_len again after
> acquiring buf_lock.
> 
> The wait condition and the status callback run without buf_lock. Use
> atomic bit operations for the flags and pair the lockless reads of the
> request and response lengths with WRITE_ONCE().
> 
> Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

I'll drop the two tpm_vtpm_proxy patches from this series, and
make a dedicated series for it.

I have more improvements for it and it is not interesting for
the integrity features.

It's main use case is e.g. SoC's in FPGA R&D/preproduction; or
where I've seen it being used.  However, it lacks the main
feature for this use case, which would be boot time deployment,
which it existentially must have.

With FPGA given extra slow init and constant triggering have
devastating effect too. It's like if on ASIC we get the init
to 50 ms then on FPGA it will be 1000 ms.

Performance comes first but boot ime use case will need to
be addressed because it actually has a niche but important
user segement in CPU/SoC/silicon R&D, which it right now
just serves extremely badly.

Br, Jarkko

