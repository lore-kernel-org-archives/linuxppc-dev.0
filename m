Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C903B606A323
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 13:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=bv3rnLNc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jffR419W6z2yMl;
	Thu, 03 Dec 2026 00:55:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:8b0:10b:1236::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796219728;
	cv=none; b=atmJUPd5z/GkS4s1IRz9AJ/8FhDfO5my7SGop9mlCVIq0AIVJk/2oD1ThOObU31rv//0cyKkZ0Sfwo6WoV/+WmyZSCYJ1BzG8aApGIrYT2pU/Vzw8XzptiBprehWBIPqJkYj+hlsr/SJkBeOQ6cV9J/fIXDw8waMJ+4J7Kcrq11cKygpYWuKiu9Fm6WCtvRVEyOOuDArQ/HE7nEI7eKi9Mux2QHkouiUnx28RFKiYQByMpyZOU4YpT9zNr5lUNHBCdmDp7H7mkf0RJCaH4Fg2ayQeuT/cYSoCZi0wBnfLicKA/3FZPZI8HWATkaVX0o3T0fkEaeGA8P7adAml7Sq6w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796219728; c=relaxed/relaxed;
	bh=D/8pkoOwCDsRx1rMQiVkKBPHQ7nmWFDXof2gw5rd9M4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=N45NCECJUqoT4eNtquSf8BXjCUPr3XNyuf5RWik4AIfRjN54R4CSQyhcXHdLkXmJ8Vov/67MUXnfscHC8pl36UqA1X9bESzcv/gAsa5j28MOHDZIy035OMteDPB9n50cdfZ30IpcqKIgq/mhoW7HeKzGae5zNZSVOhb03w0i9pwObMkrt+bA5uKLGKF+PYF5oyb8AgS0VgVfkzVvzVZtJfV1T1Yluari7EfBnh5iGR5rjj6Wh69V7ktJQ6f7Up+N6RIlsTvMqYsEWyG+ivMZQ16h59Rv7EiK3/WMgA6fworSDJNdqGJF+8dx3b1dd4zgsrK+hF01kqDSQMx9WtkEUw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=infradead.org; dkim=pass (2048-bit key; secure) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=bv3rnLNc; dkim-atps=neutral; spf=pass (client-ip=2001:8b0:10b:1236::1; helo=casper.infradead.org; envelope-from=peterz@infradead.org; receiver=lists.ozlabs.org) smtp.mailfrom=infradead.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=bv3rnLNc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=infradead.org (client-ip=2001:8b0:10b:1236::1; helo=casper.infradead.org; envelope-from=peterz@infradead.org; receiver=lists.ozlabs.org)
Received: from casper.infradead.org (casper.infradead.org [IPv6:2001:8b0:10b:1236::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jffQy27Tzz2yDc
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 00:55:21 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=D/8pkoOwCDsRx1rMQiVkKBPHQ7nmWFDXof2gw5rd9M4=; b=bv3rnLNc4+rdr9XdBJrPXuZWZB
	PYOa2wsVBonwirnCaGfTETqkaVaMlOi4DYLVYrCbu7iw2Zom68aCvVv0i4YM+gztrfFRDlpdCjdx5
	by3JTuBgW+k4cIVd8otMjokMnMK6NeGvLZt+8CTIAu+nt5keal0mvci3t2Nio4TTIYnrr00Lkh0zs
	dBIXu4N8eU2x+FXwC3WngwhDq+dUpLrZeR5j/gN223LtV7nJU/ONmen197/JXfsmgosW5R9f6+p8j
	O3rKpaWLV2OqqYMvoQXXt3ZBCQ4vrnBegK0XGJvQdDk52h/2z8zNpniPqZIpGCV8Bv1yNGyKJmqoI
	5IoV/eiA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYknh-0000000GRtr-17EA;
	Wed, 02 Dec 2026 13:55:13 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id B3EF6300428; Wed, 02 Dec 2026 14:55:12 +0100 (CET)
Date: Wed, 2 Dec 2026 14:55:12 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com,
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers notrace
Message-ID: <20261202135512.GB677025@noisy.programming.kicks-ass.net>
References: <20261201042201.3199928-1-song@kernel.org>
 <20261201042201.3199928-2-song@kernel.org>
 <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
 <20261201093642.57ab2300@gandalf.local.home>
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
In-Reply-To: <20261201093642.57ab2300@gandalf.local.home>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:36:42AM -0500, Steven Rostedt wrote:
> On Tue, 1 Dec 2026 08:43:53 +0100
> Peter Zijlstra <peterz@infradead.org> wrote:
> 
> > On Mon, Nov 30, 2026 at 08:21:40PM -0800, Song Liu wrote:
> > > The native implementations of several pv_ops are static inline functions
> > > in headers. pv_ops stores their address, so with CONFIG_PARAVIRT_XXL the
> > > compiler emits an out-of-line copy of each one, and pv_ops calls go to
> > > that copy. Today these copies are not traced only because the inline
> > > macro implies notrace.
> > > 
> > > Some callers of these helpers must not be traced:
> > > restore_processor_state() is notrace and runs during resume,
> > > __switch_to() is __notrace_funcgraph, and arch/x86/kernel/cpu/common.c
> > > and arch/x86/kernel/tsc.c, which call several of them, are built
> > > without -pg.
> > > 
> > > Mark these helpers notrace explicitly, like native_write_msr() and
> > > native_write_msr_safe() already are, so they stay untraced if inline no
> > > longer implies notrace. No functional change.  
> > 
> > I must say.. I hate this with a passion. This is unmaintainable garbage.
> 
> Can you elaborate more? What exactly do you hate? It's not much different
> than the noinstr code. That is, basically everything that should be noinstr
> should also be notrace. notrace may have a little bigger scope than noinstr
> but not by much.
> 
> Note, if you really want something inlined, use "__always_inline" which
> will never be traced. But "inline" itself is leaving it up to the compiler
> to decide. Like noinstr, this means if you really do not want something
> traced, you need to use __always_inline or explicitly state notrace.

noinstr is validated by objtool. Nothing tells me if notrace is correct
or not.

This patch adds a gazillion non-obvious notrace annotations that *will*
get lost/broken/etc. as code changes.

There is no correctness guarantee anywhere near here.

