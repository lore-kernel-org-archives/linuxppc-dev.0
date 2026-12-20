Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43E3606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 13:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiUEb3rg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsjZd15wSz2xlw;
	Mon, 21 Dec 2026 00:55:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797774921;
	cv=none; b=KRgTYmUHTwBWaGtlTiuZibPXFujBenAGvajf74ZSMRDOYRn48amYgaogSD0ja/y8mBUAfte/aP3i6gd2GMPcB2C83DPszjd+HSEAncIxs2kT0uukj7fIBLg5h1iDY3sECJIB402dwpYvXofsivFe8i08GG1fAnpJ6qeklFpse+9BuuMLt2AThzcmE3Yd9iAVcEqAoqU73HcrFo5IDFoC74IBMSYz/p59MN09v+o37xh3ALL7yb1b3vzhlUoKBSPvIzoy8p6DEb1+zl5CySAcudhFyTBbW1qh2vPta8emOPRmFHWlkOA3NJowdlKzvaR3BVmgbOH9p7IqIo3MY6adpA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797774921; c=relaxed/relaxed;
	bh=rc6LkCsvWEutRGeRI2NcPyZEW7iUqqqo8x+tzCi/vUE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=m2uIdBED//XeUVE2lOUmKpYhZYov/Rx3aNFA1b4d/T8tD+fjxMT4BKQtVIVA7eaV8xUwotDmP/sSPO80en4KwSINqzSnfNiBcvnAZ+7eclB5CgOTTr7rIE6+C1tZRc23fJIsHc5AoqmzsEruZCz66jxT3Nf5PyiBcvBAEY/Cak+Iy4jfaskD6Cb8eXhlxT1acXMrwmdCN7RwgobDI01JKG47vZNLDkeievUKU/CigF9B5L0poTaLshM8XJoXkS7li4ZI2enPerNsD9cZgSyUJP/RIrypNCXnCPMRLVv9tofxb94WXH3wMjjqKoCq5cnS6iXcYIxTN+MwenD4hXEDRw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiUEb3rg; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiUEb3rg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsjZb5yBkz2xQD
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 00:55:19 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id DB3FD60F34;
	Sun, 20 Dec 2026 13:55:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0A98A1F000D9;
	Sun, 20 Dec 2026 13:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797774916;
	bh=rc6LkCsvWEutRGeRI2NcPyZEW7iUqqqo8x+tzCi/vUE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FiUEb3rgMbEdeLthKKCx7QvucWfjBlTA5xaKzwhPL1eK1fdsD8d0Vl6PFQJdYXzkM
	 IoOkd9iU+kGmk6Fvmx2+a/nnlZRr5OP3RBibg5z5uccGg/doIZGaHkfJHoDxUpHVgI
	 Lb9NPhixyTPCntxoGxXXi4V7AK4RnUJgGk+Seo9sMAmIQYbSJEQwZ0MWBXf4mMhX+f
	 22pJaVPAkVIh4hWNKcfdffMiNs7qSoPA8ivGoMwHtOrB8R7gBG38nuf45Xbk3VfzBo
	 bcU6Z0qR1T4W0bdtaPhAERmLkfsSpUDDm6bgdByQAu0IDubW7nhN4NkknmsLPUPqSm
	 u5wDf3JBEEpTw==
Date: Sun, 20 Dec 2026 15:55:12 +0200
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
Message-ID: <ayfeQLbAzidyTY5q@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <20261220023749.2382873-3-jarkko@kernel.org>
 <ayezc_NFWte7eKo7@kernel.org>
 <aye0UlSQioaDdTaC@kernel.org>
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
In-Reply-To: <aye0UlSQioaDdTaC@kernel.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 12:56:22PM +0200, Jarkko Sakkinen wrote:
> On Sun, Dec 20, 2026 at 12:52:39PM +0200, Jarkko Sakkinen wrote:
> > On Sun, Dec 20, 2026 at 04:37:25AM +0200, Jarkko Sakkinen wrote:
> > > From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > > 
> > > vtpm_proxy_fops_read() waits for a TPM command even when the emulator
> > > sets O_NONBLOCK. If two readers wake up for the same command, the
> > > second can return zero bytes because the first already cleared req_len.
> > > 
> > > Check req_len under buf_lock. If no command is available, return
> > > -EAGAIN for O_NONBLOCK. Otherwise, wait and check req_len again after
> > > acquiring buf_lock.
> > > 
> > > The wait condition and the status callback run without buf_lock. Use
> > > atomic bit operations for the flags and pair the lockless reads of the
> > > request and response lengths with WRITE_ONCE().
> > > 
> > > Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
> > > Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > 
> > I'll drop the two tpm_vtpm_proxy patches from this series, and
> > make a dedicated series for it.
> > 
> > I have more improvements for it and it is not interesting for
> > the integrity features.
> > 
> > It's main use case is e.g. SoC's in FPGA R&D/preproduction; or
> > where I've seen it being used.  However, it lacks the main
> > feature for this use case, which would be boot time deployment,
> > which it existentially must have.
> > 
> > With FPGA given extra slow init and constant triggering have
> > devastating effect too. It's like if on ASIC we get the init
> > to 50 ms then on FPGA it will be 1000 ms.
> 
> This thought came up after I got "ASIC versions" init from
> 1000 ms down to 50 ms, which is already much more acceptable.
> It was quite horrible to work on a RISC-V SoC on FPGA with
> the current driver few years ago.

So to put other words: I know it can be useful when you need it
so let's fix it:

1. Performance and availability stuff that I'm working on now.
2. Boot-time static executable payload.  We'll see when.

Second is a sudoku of options but it can't be as tricky as SGX
at least. I try a bunch of approaches at one point. 

Br, Jarkko

