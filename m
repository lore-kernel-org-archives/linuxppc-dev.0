Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D446E606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 18:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuRJ83ZU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrbZp1kTZz3btt;
	Sat, 19 Dec 2026 05:21:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797618098;
	cv=none; b=U8S6LIvTNKztAtK4ObJd1/Y7RZj5YKxvP8thdNQrMRfdT+UVmqBm0i85A1NG1qPQzvPQLgqjOTzq+7YSNxKrqnezvOvvSkirkhBNa3aYJcAYAuSRLcHAZiu/LopZ1mWhh9nlMhR+ajdqCLG59jf3FlauO7dsSKvTtPq1uQJXMNmLyfxcR7tweUsav2vcAdJBj0ZVR88+MwfruA/u1iAeQWon6oehmuwtQufWDOfPKCnT4gZXJ4gYKIUh/Sj2cVZHuU7GJG54nmaREj/C8fqUvhXuETXtMKj74w8nZbOnmYDrAPXpvN0LwN6rq1cJ11VT1HIu1PW+uBfCTFsp7kCejQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797618098; c=relaxed/relaxed;
	bh=TokZF+MLpoYE1KGqptIQjXbJcFoChb3wQkniSn+3S2E=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=LCH3KB+g/oiK4c8X7qgjlXxsqIDmSwaX4rLLc2uZfiEyms8O8U3Nep4znOcuxmnNDcF8O3E5YEhUAPcnLyNQSM5u0Og8bAZkfjIXkCjgaWW8nnoWEnZ9mQG/2cwDBaiF1hecBrlVmy730I7O0FcOlSRlYxufWhsgv6RW2r/dU2tTpPf7H5ch8bMgxMJEjIYsbCXBIdpZFiTqogWH1xB003JNkpjy/sd2s1V9aqj5Bl80pF6leOEIwCG4BjGgZ2lWrpg+j6lmWqZMyx0uExuzdMYPq3MmbBbn3dD82G8Noqh4WsTa9TA1F6ORzPdLomBwTz0jE0/TakDQwzBVnWgYTA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuRJ83ZU; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=kees@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuRJ83ZU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=kees@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrbZn3hPKz3bsY
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 05:21:37 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BA623414DA;
	Fri, 18 Dec 2026 18:21:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 988431F000D9;
	Fri, 18 Dec 2026 18:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618095;
	bh=TokZF+MLpoYE1KGqptIQjXbJcFoChb3wQkniSn+3S2E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GuRJ83ZUZ7Pkj6x360e3UL7ti1jz+qoAbgb+71tRNIIewpC4SIt3xjFS5KF2+M4Wt
	 XrueNMn+0qwDMRIFrlL1FLSz7fgDa5ZRzefvoTY++XXKVqYJh3J9te3Z2VthodYrDN
	 MnA0p8MflRhsDVpC5WCqjdRr0xoTxf76IQxcRrwMBCommpRS09zUjiim6tCwCMeg7B
	 1ednZG/9cNkLEUUhLY/ZalbqipkmClLGdvdLj0wskpPnQB6s14jeUVWHvarHChhnGH
	 upNOfMAJ1EXODkMpLTavYgW3t0d25bbJKJaSbA/797ST1Pdjhyj5wKwt3M6Cau0Nqh
	 lq6OJt7QzpoCA==
Date: Fri, 18 Dec 2026 10:21:35 -0800
From: Kees Cook <kees@kernel.org>
To: Renzo Davoli <renzo@cs.unibo.it>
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
Message-ID: <1797489672.fe6a4231dfaf66cc@kernel.org>
References: <20261114181923.370930-1-renzo@cs.unibo.it>
 <20261114181923.370930-2-renzo@cs.unibo.it>
 <avyGylgRmpAHan9r@redhat.com>
 <aw7OeaUqwQr_Mfnu@cs.unibo.it>
 <axeprbAd7mIzOToG@cs.unibo.it>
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
In-Reply-To: <axeprbAd7mIzOToG@cs.unibo.it>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:54:37AM +0100, Renzo Davoli wrote:
> resending the ping with you in To:, the previous one only had you in Cc.
> [...]
> > gentle ping on this one. Oleg has reviewed it, and the only open point is
> > the new ptrace_skip member in struct seccomp.

Sorry for the slow reply, and thanks for the ping!

The flag looks right to me. The tracee clears it right before the stop
and reads it right after, so a stale value can't leak into the next stop.
And since all it can do is skip the syscall, there's nothing that the
filters would have to see again.

My one request is about its size. As a new last member, it makes struct
seccomp 8 bytes bigger on 64-bit, in every task_struct. "mode" only holds
0 to 3, and only C code looks at it, so could it become a u8, with
ptrace_skip right behind it? Then the struct keeps its size.

Also, while you do have a ptrace selftest (thank you!) can you add a
small check to the seccomp_bpf.c selftest too? I like to have everything
in the seccomp logic get represented in there too. :)

-Kees

-- 
Kees Cook

