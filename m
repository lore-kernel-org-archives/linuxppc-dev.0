Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0ED606A325
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 14:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=JAAJnWSJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf3PT4LmVz3cCx;
	Wed, 02 Dec 2026 01:37:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796135821;
	cv=none; b=j9sdrDFhIa2dA/v+VznYnJ0wEWJSD3lfYoWkrgTlmoN3UJP0YrtBwpYH3LPnKGmJ4R+aB4waMRcznretcTX6/SQnmDVoF3uX/RNZXEvSrNLMRoMoGQUDQaq8CDZ6tyWPOndrxQh0oARmaVG84FErIE2+2c/ng3JFM8finbdfeO7ZJ22wJgfiyhagJHFm/J85Ltf9XVitgPuDEJRnu9HFBGu2j1QSS618K68fVgeePEYGNrsf/JA0KwXPiIUwuzLkMBChfNTaBwnZdQHDA1+Hhj/haM1/yVH0dWgvIVbvZ3c4jZPsty+zH4bjZQqMf6G2EA+3A1zXYczxhw1ufC5Xeg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796135821; c=relaxed/relaxed;
	bh=ZXqp9sNf2x4njRDrSiU4aN0j6KA1bCCIzKeJmTobHXA=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=M6qNey4DGxM8ZKKwuDwrCwzZITT/AM3ck1szjPrY2ApIZ2dkm8hAQ3ZCmnx66DClBooYp52ovWgTcyLnWhHQbcPFkuuBewvdiE+sx7JiaECEeYgsNRLOL/MjI1umEyFvxyPf7PZ9rDO2YK26keIbaDWq0wlcdzqqhlw2KrW7ZQKWA0WvbgemZGkrToh6f8+JhTitwMiITZ8ontRLbNtVy34VEgIFhAD6HHXzoL+0lcqkdtnKjGOkp4QDBXcDqoJxi3BJNCJVdFRypy+o53AGD7R1Ryv3aV4+FvnlONA10M+lUj3s++1QvWU5O+W8pvABd9AVPi28bTG5ztr2ufJ4rA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=goodmis.org; dkim=pass (1024-bit key; unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=JAAJnWSJ; dkim-atps=neutral; spf=pass (client-ip=216.40.44.11; helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org; receiver=lists.ozlabs.org) smtp.mailfrom=goodmis.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=JAAJnWSJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=goodmis.org (client-ip=216.40.44.11; helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org; receiver=lists.ozlabs.org)
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf3PR0YDfz3c5y
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 01:36:57 +1100 (AEDT)
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6347C1A0D98;
	Tue,  1 Dec 2026 14:36:50 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id 57B756000A;
	Tue,  1 Dec 2026 14:36:44 +0000 (UTC)
Date: Tue, 1 Dec 2026 09:36:42 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers
 notrace
Message-ID: <20261201093642.57ab2300@gandalf.local.home>
In-Reply-To: <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201042201.3199928-2-song@kernel.org>
	<20261201074353.GB2883950@noisy.programming.kicks-ass.net>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 57B756000A
X-Stat-Signature: mgx3umkf1nrgddix9cboaanju3er4bfc
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/Xe4ggDKc0MEGE5DQpL6cn5NrBI9bZ1UQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=ZXqp9sNf2x4njRDrSiU4aN0j6KA1bCCIzKeJmTobHXA=; b=JAAJnWSJBrtEZjNpF9+VZlomvvVzOtYsQ+r0OKGVLsKYnMK5kMEsp/MrZyyo3K+/gZDH7NCDqAqvwwUlFNAzvsmBysWOu5/SRltS1VtV8egpk6Sg68Wk9rCwTijhxwKENn15kJcEeKrcaY2jxD8Wx9gZvXaz2QNVIHilNFsTS9Y=
X-HE-Tag: 1796135804-15097
X-HE-Meta: U2FsdGVkX19q3ScQl3wkURluAlNr7xzycvc2TiJKdmlng4ghv4NcoRoNMSEYCo6W2ELrnRs+BPe2P709ajuwAkv1xLSWwGii4qCsX3R4Tn81UkwiwAtQvgX5jJ5LySmT1Cf6JfRiOTbhsuvKCMuoBprChkXos3Du8DeSNjrL8pdk84Az86SrNRT6xryWd3qJfkw19KQDNxa7pnKmWaC6dns8DG6sDKEBu803Hk+jRejWaTYMbu5uFMRt/YhA5lxMVyy1EihOSlGFSDQ+ihqGVY2pFhN7TTl28QQetgYn2WCWISERjlu6aaloD/FJjezRTVunh//EQnbJmdA9fC3MoboyQo6lWgqJ7lI5rZjHjuICNw9kbtoWDQfxWuw9l4iU
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 08:43:53 +0100
Peter Zijlstra <peterz@infradead.org> wrote:

> On Mon, Nov 30, 2026 at 08:21:40PM -0800, Song Liu wrote:
> > The native implementations of several pv_ops are static inline functions
> > in headers. pv_ops stores their address, so with CONFIG_PARAVIRT_XXL the
> > compiler emits an out-of-line copy of each one, and pv_ops calls go to
> > that copy. Today these copies are not traced only because the inline
> > macro implies notrace.
> > 
> > Some callers of these helpers must not be traced:
> > restore_processor_state() is notrace and runs during resume,
> > __switch_to() is __notrace_funcgraph, and arch/x86/kernel/cpu/common.c
> > and arch/x86/kernel/tsc.c, which call several of them, are built
> > without -pg.
> > 
> > Mark these helpers notrace explicitly, like native_write_msr() and
> > native_write_msr_safe() already are, so they stay untraced if inline no
> > longer implies notrace. No functional change.  
> 
> I must say.. I hate this with a passion. This is unmaintainable garbage.

Can you elaborate more? What exactly do you hate? It's not much different
than the noinstr code. That is, basically everything that should be noinstr
should also be notrace. notrace may have a little bigger scope than noinstr
but not by much.

Note, if you really want something inlined, use "__always_inline" which
will never be traced. But "inline" itself is leaving it up to the compiler
to decide. Like noinstr, this means if you really do not want something
traced, you need to use __always_inline or explicitly state notrace.

-- Steve

