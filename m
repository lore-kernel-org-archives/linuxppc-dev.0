Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687AC606A329
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 07:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=H0rTZYtg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdtL113P8z3cF6;
	Tue, 01 Dec 2026 18:48:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:8b0:10b:1236::1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796111305;
	cv=none; b=AZ/bWGxkjqWx7ISrsN+4TQnTGVB38uIGCGWNVYafjhjPkwMoOfTztmf8LxXpcwzfXgbVBQH9k/kwR7XIyyGL1htTOKjSZZHPZwGp7y2N5g0k7y6hCGVQjmwDuP2rHXf0w6U+qwYqZYeEWimRyim/3zpdXxMvxhcF/XQD5brkyIwi9Xbz025aQSlCTQqpumd/L4ThSNTtx/VVrsscf0co3EhM3gumfO6iAz9SRraUarUFVoYUDbX0o7+3+s+A27RJ+8UD5VowHySoyQu34QwGl2z+GWqj7cLOPAeEftpuFpLB6ag0r2CjKIEjxk753XT5HUEvfnXkhRGTxlalG91Vcg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796111305; c=relaxed/relaxed;
	bh=UKDu5LROzGogxtcnIEM7YbywZ95Af2OrXQhEddwrJxo=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=cBPrNbBqPWYdQE/Tu7oeM7Xak63AefimrgrKuAhBRFKNoEjGNipWk7SRfe7v9Sy+GE9RK8h94G3ayMzstdW9xVMtY1b+fMCKhM8ZY1RFX8sEmL2vUw0PNLUzKtH/wmF/fiaxYZjc1h1esWNatu34o+Cy2r1ZjP7AR8U9JSD2bioG3tT8OKYLWGwfURnAwOY+9X+55IrCs7Hy+oBw5vGCnlHTSNSTAIzVPIINR/uu3AwA2d4M9aQLcaEp1qfSHNMU5zjdInfTbOBn60/Jp6+bwG3l+JRUDYyRcmod9lUsLQqS5egPqkHnPfJLh5kkTEAeC5+MJfcn0cSJx9kARiORWg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=infradead.org; dkim=pass (2048-bit key; secure) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=H0rTZYtg; dkim-atps=neutral; spf=pass (client-ip=2001:8b0:10b:1236::1; helo=casper.infradead.org; envelope-from=peterz@infradead.org; receiver=lists.ozlabs.org) smtp.mailfrom=infradead.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=H0rTZYtg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=infradead.org (client-ip=2001:8b0:10b:1236::1; helo=casper.infradead.org; envelope-from=peterz@infradead.org; receiver=lists.ozlabs.org)
Received: from casper.infradead.org (casper.infradead.org [IPv6:2001:8b0:10b:1236::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdtKq3hWLz3cDf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 18:48:14 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=UKDu5LROzGogxtcnIEM7YbywZ95Af2OrXQhEddwrJxo=; b=H0rTZYtgo1UP4o1sk+SR/cvnKL
	Cj791QXbOUf03POHltMH3GNTuj5bJCy0bgQAhLw73pZ6DKyrQCKIqJ9W3aKlCKSlHLFK61uVFT1KC
	XiYU/y8nSowRWgAEsOK/KoTEF3dCtPT8TmzelJk3OxhtbLvGkhXvaqyQUU6QTnYVZ40HABRf2KOHe
	t6qzFkCaUnLYaNQkiZNUM8XPFuUs+E5K6xPcR1nCs0BkQ9VwCA/i5LhDj9vfgWb60OOtcgBTN5PH4
	W6GQ6dbiiMdW9uRcq2/8qZthsm5yNvVzsKBJ8eOmH9qK5MlOlcniAPj9pXaQ5yPF6TXC4TegteieH
	LF6UFswg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIWr-0000000DKyf-0rad;
	Tue, 01 Dec 2026 07:43:57 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 309AD300359; Tue, 01 Dec 2026 08:43:53 +0100 (CET)
Date: Tue, 1 Dec 2026 08:43:53 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org,
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com,
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers notrace
Message-ID: <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
References: <20261201042201.3199928-1-song@kernel.org>
 <20261201042201.3199928-2-song@kernel.org>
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
In-Reply-To: <20261201042201.3199928-2-song@kernel.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 08:21:40PM -0800, Song Liu wrote:
> The native implementations of several pv_ops are static inline functions
> in headers. pv_ops stores their address, so with CONFIG_PARAVIRT_XXL the
> compiler emits an out-of-line copy of each one, and pv_ops calls go to
> that copy. Today these copies are not traced only because the inline
> macro implies notrace.
> 
> Some callers of these helpers must not be traced:
> restore_processor_state() is notrace and runs during resume,
> __switch_to() is __notrace_funcgraph, and arch/x86/kernel/cpu/common.c
> and arch/x86/kernel/tsc.c, which call several of them, are built
> without -pg.
> 
> Mark these helpers notrace explicitly, like native_write_msr() and
> native_write_msr_safe() already are, so they stay untraced if inline no
> longer implies notrace. No functional change.

I must say.. I hate this with a passion. This is unmaintainable garbage.

