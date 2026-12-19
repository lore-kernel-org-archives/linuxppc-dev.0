Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E04A606A331
	for <linuxppc-dev@archiver.kernel.org>; Sat, 19 Dec 2026 08:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=jSDrpuQ8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jryLM2rX3z3bSw;
	Sat, 19 Dec 2026 19:27:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=130.136.161.50
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797668827;
	cv=none; b=KhVwh/reNUkrfcM3uLxTeuduxrLUyPWeUuULF8mPcYcQ6AkivuJGAEWU/XYH8bPm5FKUa8H4VoLxloe1e1RQrfOo7UuyDQE8hrcp1jq/tFZ9G+HdOzWLp25Bj1wZiOvNptGIz+2eGWQrahWg5wzhQBL4IqxjXqf6Ivd8Avq2xctM5G/ds1rooh1ewp11g3CdE5zNKGe94Vd+BEBs8serFZB5VMJNN7Qu1hqGLfLR4QrjqaABEt+pr6ojUAJNbvZqGsOfwR9CZGO4BMY09VbdGYTmELyJhjYLf7LfTeBIGHo7jHZ6Ih9UtPwFJWEHEUGbSl2Uk+3sfPKtBNF7X8owaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797668827; c=relaxed/relaxed;
	bh=tbd/QjBKSA/miogOgNtFxIKJ4F0uvvpORPXNNJ65ZKI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=NVB6dCYIZxdW2xjMf27XOh+woJ9y8WBY687StLsEChFkhGQpxjWGin4686WFFvMW5DO7qfJLDizR3i5+8gNpECOuOZ+sPV6hOLBn+fNADF1bS/Qbpd5Lt+swypDoAUi1EcQ9Wvw+o+vUw2uOIvBtbY9+LsCkN7BBTacuxQPltEock/YPohuLcozSSi7Ru4MZSchmw1Nhn6N4X8xzwVw3QKkwU6oGAjMA7+RONi7+AJNBRLHy8oMZv1Q7qVjj4JGeHHt+fYWQ2YsekybtU+lhzhBSGKFerilLVs/RFx40Bw/AB3gYtfJOo7Fr4xb34d4PwK96zFDKiHNGvP9WJDpTHw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=cs.unibo.it; dkim=pass (1024-bit key; unprotected) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=jSDrpuQ8; dkim-atps=neutral; spf=pass (client-ip=130.136.161.50; helo=mail.virtlab.unibo.it; envelope-from=renzo@cs.unibo.it; receiver=lists.ozlabs.org) smtp.mailfrom=cs.unibo.it
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=cs.unibo.it
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=jSDrpuQ8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cs.unibo.it (client-ip=130.136.161.50; helo=mail.virtlab.unibo.it; envelope-from=renzo@cs.unibo.it; receiver=lists.ozlabs.org)
Received: from mail.virtlab.unibo.it (mail.virtlab.unibo.it [130.136.161.50])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jryLJ3PkHz30VX
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 19:27:03 +1100 (AEDT)
Received: from cs.unibo.it (unknown [94.32.99.206])
	by mail.virtlab.unibo.it (Postfix) with ESMTPSA id A5F6E1C017D;
	Sat, 19 Dec 2026 09:26:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=cs.unibo.it;
	s=virtlab; t=1797668820;
	bh=4YtvWw/gxEHdc1D1cwh38rv2JgjyNmnOC+Q31ZfHTko=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=jSDrpuQ8uaJszle1PtwmOdhSMPcYnUFbDA2Qz02xR1lK0BqgVats9+5+N0pxl5ipP
	 rZXLDhjrqWnVGbvIQEGL1BHstFkgOheISmpF8Owo9WCN0WITw9bDcVCrdKwPHwIuLM
	 CWTDuzOY93ADVQuYGQh1AX6DejugWWNvPdVKgDNI=
Date: Sat, 19 Dec 2026 09:26:52 +0100
From: Renzo Davoli <renzo@cs.unibo.it>
To: Kees Cook <kees@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>, linux-kernel@vger.kernel.org,
	Davide Berardi <berardi.dav@gmail.com>,
	Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>,
	Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>, Thomas Gleixner <tglx@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, "Dmitry V . Levin" <ldv@strace.io>,
	Alexey Gladkov <legion@kernel.org>,
	Eugene Syromyatnikov <evgsyr@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, linux-s390@vger.kernel.org,
	linux-kselftest@vger.kernel.org, strace-devel@lists.strace.io
Subject: Re: [PATCH v11 1/3] seccomp: let the tracer skip a syscall
 independently of its number
Message-ID: <ayY_ke1mn3BrQAWo@cs.unibo.it>
References: <20261114181923.370930-1-renzo@cs.unibo.it>
 <20261114181923.370930-2-renzo@cs.unibo.it>
 <avyGylgRmpAHan9r@redhat.com>
 <aw7OeaUqwQr_Mfnu@cs.unibo.it>
 <axeprbAd7mIzOToG@cs.unibo.it>
 <1797489672.fe6a4231dfaf66cc@kernel.org>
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
In-Reply-To: <1797489672.fe6a4231dfaf66cc@kernel.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kees,
	 thanks for the review.

On Fri, Dec 18, 2026 at 10:21:35AM -0800, Kees Cook wrote:
> My one request is about its size. As a new last member, it makes struct
> seccomp 8 bytes bigger on 64-bit, in every task_struct. "mode" only holds
> 0 to 3, and only C code looks at it, so could it become a u8, with
> ptrace_skip right behind it? Then the struct keeps its size.

Sure, I'll do that in v12.

> Also, while you do have a ptrace selftest (thank you!) can you add a
> small check to the seccomp_bpf.c selftest too?

Yes: a tracer that skips a system call at the PTRACE_EVENT_SECCOMP stop
via PTRACE_SET_SYSCALL_INFO, with both a success and an error value.

I'll send v12 after the merge window.

	renzo

