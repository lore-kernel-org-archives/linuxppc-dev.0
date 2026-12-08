Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0E3606A680
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 06:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=hc337+K+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk8pv5B2Vz2y2B;
	Tue, 08 Dec 2026 17:54:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:760:2e00:f0a1::32"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796712887;
	cv=none; b=IUnUl0MnYDniDTSe6cftnvgKnQCEaVHLoP026hEcERcR/eMyuB4eI+wl5jBkzfg5c/zw3oN7mYY8StvfP6O6MUBE6xCYFmTStB/QEIvREhwBxf3ic4G3g+kBczggFqVF35XECEAe/eduywbS+mFs5AE1tZRJkLq0UiEIL/q1X3YSAbVfLLRh/cl3Iv7BRV0eVOUSrsNJoHGsYkPoBD9P7Ylr78VqPMNhpcXZDOJtIo7tJ3QTHZRNZeVLZxRHBiuohW8Te25OSc2GVpEtgIbCO4UZ9InLuS1qH1EOmDBMiudrxDhW1faiYqgLPARvkzB3Q063cBfe0I2HuQX0vtTKxA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796712887; c=relaxed/relaxed;
	bh=xgJuxlKtUOKr0bOqxgaP6zhd3NuAok6gdcl5hD5LL70=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=PV/ZGOLE+kWPJ9U85nzSv1J8IVUV/RfNyuJfcy1CpVb1qLFrkKv5z8zG42mmJh2bYT1qEIxNEBYihrUSRzmTTdk8yA2xHvoOQuAWiPl8IvpaMoUXZjTJJ92/XKaBD7txgzY2Z5oRr4p76iMdmgOXr1GE3ftFG/RwvBzBgui/mDmTZm6mg2452U6ZP3jGIVLR+Agit6xWvVPU3HAz6tyGjynOFFMcY/Emt3FzKCRVXfqmHnERJoR+FA7PGkhMKiB0Nle5wajyg5M65nUSjFs5N3OqCOXZ4/xV9x0/M+bHXvSJj6w9Q9Syd0u0sqHLpIqb9pX5A8RIdjQWWNJDlbLxfA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=cs.unibo.it; dkim=pass (1024-bit key; unprotected) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=hc337+K+; dkim-atps=neutral; spf=pass (client-ip=2001:760:2e00:f0a1::32; helo=mail.virtlab.unibo.it; envelope-from=renzo@cs.unibo.it; receiver=lists.ozlabs.org) smtp.mailfrom=cs.unibo.it
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=cs.unibo.it
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=hc337+K+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cs.unibo.it (client-ip=2001:760:2e00:f0a1::32; helo=mail.virtlab.unibo.it; envelope-from=renzo@cs.unibo.it; receiver=lists.ozlabs.org)
Received: from mail.virtlab.unibo.it (mail.virtlab.unibo.it [IPv6:2001:760:2e00:f0a1::32])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk8pr6THcz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 17:54:43 +1100 (AEDT)
Received: from cs.unibo.it (unknown [94.32.99.206])
	by mail.virtlab.unibo.it (Postfix) with ESMTPSA id 656941C006E;
	Tue,  8 Dec 2026 07:54:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=cs.unibo.it;
	s=virtlab; t=1796712879;
	bh=pllv84X8H7OH+dL5Co8okVJjWJQUeSYFKue53ces3LQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hc337+K+1onLjsZ1jglzlR2KkDSXVK7EfsLSGFk7/JtQ2RkFdinmeBRYRpZ5z7U+r
	 z++LCzDvRsAmXl7oEC3R6UeEUb56Dgd16KOk6+cY2Unk+8ZU2+hF5fAbsCyxVz11up
	 l7o6Wdaste48eifCF3lfkCFxrFCkt/gb/ypgKAZ8=
Date: Tue, 8 Dec 2026 07:54:37 +0100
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
Message-ID: <axeprbAd7mIzOToG@cs.unibo.it>
References: <20261114181923.370930-1-renzo@cs.unibo.it>
 <20261114181923.370930-2-renzo@cs.unibo.it>
 <avyGylgRmpAHan9r@redhat.com>
 <aw7OeaUqwQr_Mfnu@cs.unibo.it>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aw7OeaUqwQr_Mfnu@cs.unibo.it>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kees,

resending the ping with you in To:, the previous one only had you in Cc.

Thanks,
  renzo

On Tue, Dec 01, 2026 at 02:41:13PM +0100, Renzo Davoli wrote:
> Hi Kees,
> 
> gentle ping on this one. Oleg has reviewed it, and the only open point is
> the new ptrace_skip member in struct seccomp.
> 
> If you'd prefer it stored elsewhere, I'll rework the patch.
> 
> Thanks,
>   renzo
> 
> On Tue, Nov 17, 2026 at 05:54:34PM +0100, Oleg Nesterov wrote:
> > On 11/14, Renzo Davoli wrote:
> > >
> > > Add a per-task flag which the tracer sets with
> > > seccomp_ptrace_skip_syscall() while the tracee is stopped at the
> > > PTRACE_EVENT_SECCOMP stop, after it has set the return value.  When the
> > > tracee resumes, seccomp skips the system call like for
> > > SECCOMP_RET_ERRNO, which every architecture already handles without
> > > touching the return value.
> > >
> > > The flag is cleared by the tracee before the stop and written by the
> > > tracer only while the tracee is stopped, so it needs no locking: the
> > > wake-up of the tracee orders it like the registers written by the
> > > tracer.
> > >
> > > The next patch uses this in PTRACE_SET_SYSCALL_INFO.
> > >
> > > Suggested-by: Michal Suchánek <msuchanek@suse.de>
> > > Assisted-by: claude-opus-5-5
> > > Signed-off-by: Renzo Davoli <renzo@cs.unibo.it>
> > 
> > I am not comfortable to review this change ;) Kees, can you take a look?
> > 
> > But it LGTM. So FWIW
> > 
> > Reviewed-by: Oleg Nesterov <oleg@redhat.com>
> > 
> > 
> > 
> > (As for the new new member in struct seccomp... we can probably avoid it
> >  if you don't like it, but .ptrace_skip looks like the simplest solution
> >  for the start)

