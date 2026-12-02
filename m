Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870CD606A327
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 10:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=gnbHeKTq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hz8+q713
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfYVV1jwYz2xQK;
	Wed, 02 Dec 2026 21:13:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796206386;
	cv=none; b=cVF0GSglp6barMK/yOij8M2+HPWFvysxnMBQMx3h8iBvtYUfioUYJyOcjnH0oEthF2tE63CQ4TyC9OB0uF9fLgooFMldZHzImeeo5FKnbphtC36vlCjX4j6NRzHcJBvwEbk70Bf/EUgK+bbGywYUhAtFv6mGsgInJmSpBg4/0WADsLvqei1qtQkfi4GdkLwPkEOV2aXbSLO8GvcF5c0pZttZCaWihJxFBKsBGMhA+2VbX9JPhgFK8wvWIuDv8lRmtNFxH6yRW7Jds7UhMUlGf77q6B3ajmoLmD1+KsCmWoj9fW2drvNXC5ZOHQHtXGhjprwdj4r3PWuCUuV7vxf5rw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796206386; c=relaxed/relaxed;
	bh=4riRNexaJ9OvAhaqSVW1jxJvgd9E7J3DQgRvlFnexO0=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type; b=Qaj6Of68NkyqMsbQsOZdXw/jLyUXdZrHOUsrtgiTDQ+5htRFl2kfW+30/1X3PRK1R38wTktLrlWJz57q0kU9zKiQvS+EA+GRGXbQJUQINucrb8g7aOzVogzRXJ0wi9QIqKZFUegzedMNgqlPdECg+4eTAk7LVCosI2ado4HekVK7tjc+F/yzA11DVVDHVzpsI3m8uJA/QF842yNblgPpl9O75ujJoslLD0qROkZ/GDfwRDQHss3VOhng1RrW/q7v38YRwbKo8HSlYGmuNfHsyLkNbRjuaSqWl1bOiSUHE8JZuCE4/5Bhg/KOm/GpGVu1Ovv7EPpiRM5vg3XFNzgjFg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de; dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=gnbHeKTq; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hz8+q713; dkim-atps=neutral; spf=pass (client-ip=202.12.124.139; helo=flow-b4-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org) smtp.mailfrom=arndb.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=gnbHeKTq;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hz8+q713;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arndb.de (client-ip=202.12.124.139; helo=flow-b4-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org)
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfYVT0hpzz2xPb
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 21:13:04 +1100 (AEDT)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 09D301300162
	for <linuxppc-dev@lists.ozlabs.org>; Wed,  2 Dec 2026 05:13:02 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:13:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796206361;
	 x=1796213561; bh=4riRNexaJ9OvAhaqSVW1jxJvgd9E7J3DQgRvlFnexO0=; b=
	gnbHeKTqZmOWzLCc37QPjlg8rMNQ00TrEitYQuZRxJckZHJFdtpNsiZklUNTyNTr
	wNJkzMmghIxXXFAAF3+jVnsDNespZX9r7PQb5UbzdzmiWQzAv0ImIYWzIN4MXVzT
	auL/N+5jvQ3UntNzvZ2/mwDJfK20OGqeIloBYwvRZ/O8TG0BgfhJpwbh/vdsEg17
	Mo4KarDrtlYFBWq28v3CVzmquw1Rq68fJRm7cAdLjO5K7p1/j5kjgVHH1F8JC193
	puW3Pn+psBCzUwo8QuaBZz9iIWrzpkiafvwVoLV6pMJxsB55xko4i1/qO0TftR25
	rP/jlZL5w6hdF5SMCQ2+8A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796206361; x=
	1796213561; bh=4riRNexaJ9OvAhaqSVW1jxJvgd9E7J3DQgRvlFnexO0=; b=h
	z8+q7134oPP8mw7Xo0HisMMNGOaoh2At1/hYoplbAU+I9pCE6POgAa49sKXyylOK
	Aipd3ussTWI2hh/GZplZd7XkcSXg/EX2JwflerOfMx4OibFRkVZOaHinR7T0PgeM
	5KMlRV0+fvPH3XKzFhJ6kKluxKXd0hfnAhbBDERuMXgrmYp6pBQ5P8pGy6g8O1ex
	d99bGHPqEK6TevM8+YfnD/kuhpJMwayIveUrDtzkFwIWUCQ77f7+qTThj7YUzE+q
	NtL6A1q2dhgFUT569udzJHwL0Wx51+MwWzGz/50IrYZqyoRdz9wyw8XPsr9uWhdQ
	MGtEjOYd6IgQ5gx0GM2Rg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206361; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
	s=fm3:rsa-sha256:Tlbjr0IZ+DZP5bASsOm47pRcxCo+IDOt9a6at6OkRW36iNI
	qaUQ/CZ45XyyQytc8klrNtsrY+zCXD3WVEvxYObYRm9WySHXT7Rm6TQzt/6T5jBG
	tbVjImObGRCnqnoLBu/i5jcnf/Lql/asvdURN2uYBGEzhkYV58BasdV4JkQH4s1F
	m6mtB7gNRZjdfbX2LQKDkLJetprCd/pT0Lyh1aCtnbZ0W4PHoYy/ATG3kVALIs1x
	olLaZc/zt34cR1VQTMyQQSc2LPS9Ypo8YBBYpA0MMR3BHYRwVJl2GD/gJEhOROBm
	BVU9G3JnKEMhlwyQDKqV6TBJGmmK4vL4Dr8PEQQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CVm7yMYDeSSwHulXY2PBOfZncHrSlEZvGtLfpUsCaqQ=:4riRNexaJ9OvAhaqSVW1jxJvgd9E7J3DQgRvlFnexO0=;
X-ME-Sender: <xms:De8Pa2ZpYo0iXx9Oj0VUWWZdEqlRaLIvPo56F2RP-ozs2mrF1BlgPQ>
    <xme:De8Pa0NYLxc_0SOvSu8IltSSNIiakeE98jG4VH2XfRCmHQnZvMCtzZw2ORaoPG0ep
    OlSAKP6hmvibbXAHEQXPJNxBTtxO2Ti7_x5GhfzEw4RaS4sxc292QlX>
X-ME-Proxy-Cause: dmFkZTGBEQlhQB1LyXve94kGK5Hk2HEvNuzuza5zv0eZO8CrHj3HRzih/OjIvt8jiyMkHp
    CEMtWzRtMax8lChOT5lH8aU4uGEDwhR7qfUBtYeYtd/20352VgOnn9FdxZ4Y0xRuoEUqew
    cktea6zh7YVQZPz1bNf360H4GnRBOKHg1jsu+8mWRBHzNzHHz8FOFyal240jFFNC7kwKjt
    kIWRJrp170dFtWNEe7MbYP2uH0IKemVDkoKxf32wBrStvvZ4vGit3XFHrSEy/Wi9noBmBF
    eH21drexfjdd2L8y8BwyEJMz/FgvXl0v6JZ48UIP8Za4T6CLDQwGbIPUwVTTxIQWzbpHj1
    89hjrEOU4UebyY2nuYLWQv6AfNU91s+RN1kUqi9AoB4arandGbWImP7btjxYWxkj0tWJJ2
    yORRu6p6G2dPXcyTODccL+loUw5ZMTJBy2iFo3nl1lhNbAgATwVHxKraOAgVYVdVaXb0hb
    CquIdbVenYjZeVM+IzHPljftF+/nJQ5LvT9w1d6//HHcGmBVVNhCUEMVI6NQvTGlbTF3vh
    qmr+tDi+tq37JIq1pp5WYKVf1YxXmdHLaMzO/cWe881EhlljMcWB9TvQ9uMtG2KWiGZhew
    m0ukph3Nt5T4P6XZnkJ9VTndvRTMUx0zs3djL9VwC1iaVcPh63uKwfHPdXiQ
X-ME-Proxy: <xmx:FO8Pa_ljqTI8U08EIa76nQM1mhz4fzVnJ0Pc8kCoRS03tC4tVY21fw>
    <xmx:FO8PaxF38bCpS54AirFJWIKhSS0VNn-uBjwqqXoBJ3Pfcgl1LKy85A>
    <xmx:FO8Pa-zvPWjhKYFwq0rEdf_jKB3KQdm-JHuuQ12UUmpRu2Pj91M1Rg>
    <xmx:FO8Pa4xZEmtzTKb0UkDk4xO_TmPEYsnyjgM7UUkjY-SHDU-Hz2Jl4Q>
    <xmx:Ge8Pax79ydBshHxt68FItWu0YtwUzUaJt29Va2K0yGVxLDztIBzbsQ8Z>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 014A832A0099; Wed,  2 Dec 2026 05:12:28 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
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
X-ThreadId: AmLOnDnrtCF7
Date: Wed, 02 Dec 2026 11:11:58 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "James Houghton" <jthoughton@google.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Sean Christopherson" <seanjc@google.com>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>,
 "Jens Axboe" <axboe@kernel.dk>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Chris Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>,
 "Dinh Nguyen" <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 "David Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Message-Id: <6b1c50c6-9f10-41d2-b92a-100e6de84274@app.fastmail.com>
In-Reply-To: <20261202023920.595207-6-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-6-jthoughton@google.com>
Subject: Re: [PATCH v2 05/12] perf/core: Don't unwind the user stack without an mm
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026, at 03:39, James Houghton wrote:
> get_perf_callchain() only checks is_user_task(current) when the regs it
> is given aren't user mode regs. That's fine for perf events: a task's
> own events are torn down by perf_event_exit_task() before exit_mm(), and
> samples from CPU-wide events go through perf_callchain(), which already
> skips the user callchain if current isn't a user task with an mm.
>
> However, BPF's bpf_get_task_stack() (and bpf_get_task_stack_sleepable())
> call get_perf_callchain() directly, passing task_pt_regs(current) when
> called on the current task. Those are user mode regs for a user task even
> after it has gone through exit_mm(), e.g. when the helper is called from
> a program attached to exit_files() or to the dying task's final
> sched_switch.
>
> perf_callchain_user() then unwinds the user stack without an mm. That
> access does not reliably fail: the user half of the address space
> belongs to whatever mm happens to be lazily loaded, if any, so the
> unwinder may read another task's memory. This affects e.g. arm64,
> riscv, loongarch and csky, whose perf_callchain_user() doesn't check
> current->mm itself.
>
> Check is_user_task(current) regardless of the regs' mode.
>
> Fixes: fa28dcb82a38 ("bpf: Introduce helper bpf_get_task_stack()")
> Signed-off-by: James Houghton <jthoughton@google.com>

Reviewed-by: Arnd Bergmann <arnd@arndb.de>

