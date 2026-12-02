Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FD2606A323
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 10:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ufiupPD/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=BRUB3wov
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfYZP5J8Vz2xQK;
	Wed, 02 Dec 2026 21:16:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796206589;
	cv=none; b=UE6u3bQ9JJ9/gvWYIJDkYdRJ54aTSkFtTp4z/xbYaCZhgXr4G4XAdjmEJECrXW1kYgTEWydc6Ip1Dgqw6EQJHiAz6PeJmyZ5YZSyYaDx8dH2uNdNxIHZpMa9oBFnyP4c7Xq8poj838TgCPZpmjzxlQxQn+5QyATHZ3Ppdm+SNQ4lA8t2+vhce2iSjcK3UJtqkxGNVjajeqx64mAw3rq07rwZW/krhxKVQ2zjYI6bHp9bEcPjfe5ltcvFrTCAWiOenXvbon8uqb4xvwX/EBgw3XT/yEEFPRghtpWpi0S46i2oHHEA6hhVrtpi5VZITmXapDiTCzxrZQig77d5GdhG9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796206589; c=relaxed/relaxed;
	bh=3JL+A+2JTZM8Xu+PabM6LyjiVjVzCFN+RRouhBq9PWg=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type; b=imvUjHGl+hMW31jmAmJ9DbWZa+X8F2Stc5Uul+ObfTt8GqMbyv78Vu10N8YhpP9/SZXfmvIlude665HcGp7pLjMlw5V5OLbyTNL/YWd82a1VzDRVY37mnJKEV0O80761xccaj+Bto5HE0PvUq1LA15RZDRy7GY8s92O8VAP0nXkpwMCHvrfXkgXCc54adjCzkWSKlsduAttkJzTeqUzSQRTzySUNM+5Yhmli67wQl+h+rGcLpbD51BpeGFcWCG2zJqF/D6xq5IyM+Ytl7CTTxM9L4fBr5DRrqZvXY0ooPUK/EL1PMH2wXPAWNpKygqO0UkHG2tJjrdRLP7LIV+vycA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de; dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ufiupPD/; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=BRUB3wov; dkim-atps=neutral; spf=pass (client-ip=202.12.124.139; helo=flow-b4-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org) smtp.mailfrom=arndb.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ufiupPD/;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=BRUB3wov;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arndb.de (client-ip=202.12.124.139; helo=flow-b4-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org)
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfYZN4vTrz2xPb
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 21:16:28 +1100 (AEDT)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 84FDA13002E2
	for <linuxppc-dev@lists.ozlabs.org>; Wed,  2 Dec 2026 05:08:11 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:08:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796206069;
	 x=1796213269; bh=3JL+A+2JTZM8Xu+PabM6LyjiVjVzCFN+RRouhBq9PWg=; b=
	ufiupPD/PIwTKZYC/vTOIlMCWnTmiVKuAxznBGnGTQ6Ju5SRDVNRgGujK89PohwH
	4Y4peNunHpRW1kHO4iXlI8BAPqnOhbLgkyRnZWJyL6C4emcjTEjOhQZwX2nqrrB5
	a5PsT2TMiX1AJvgq0JOQMc99QPNv/j6dji+8lFdyMt0JzLMwwlyDMpkQ2ssnW7j8
	Eog9kt3YIieRdc++uIqO7Td1R/GoGiIfBkEBghMhbW5gd8966S016sfiJl+WtyCL
	85NIQmwkCvfYhKNURvCVqVsEchf3xcPmkhvv4dvxgTOyL23G6L0UywGcV+kDxum0
	29AX3tGGHfyOB7rRW2qq8w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796206069; x=
	1796213269; bh=3JL+A+2JTZM8Xu+PabM6LyjiVjVzCFN+RRouhBq9PWg=; b=B
	RUB3wovSTwTkzIY/nmyWXHhCNmX4x1guHguJKhVzIcf/VGSqFTtwY+SFVnlCHoWp
	d5DdyKo3M+uicBMfjlkeoXvuRhHxGg9zKIx3XNv/3z2Rltbs4DugEpOo7i8ZQrMr
	0XFbhgVDxfd6mSii+1Vr9O9Sn2qdWCx1gaNeloFFW9op3nBhtu2P1s2lBEgN+Vcj
	dAnXGeoeQMgi1NC77kcqGATbrAQKgQzWCsok3iFjWxhpS+j1YX4HVV04QKKanOV+
	/PtDlwLbcS7hZFn5QvmTLCmUjoz8yu1Q8GG9uib65AqfB1/sp0W7jreniklx2jTS
	SowwkNVLSj0bezVhKlrzw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206069; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
	s=fm3:rsa-sha256:SxzY4GsJj7cn3GaJLccJYyPc4TxCZ74L8gdI9ZT+5M2P0wY
	LSwxJoix15Vi8WMnHAXuniPT9CFMtxpYWdFq6qDXZ6gXkpfYhtXQ0lrbZqGY+FG9
	XeT5qd/C0RNr7gFvSBHo3iSuSfZs7SZSYW1gykt0yAXQk1xEvWxWzph1DS7lpKHc
	uJ4od37KpaoRqQtd31q2SBdpxa3Kkg/KNU19YHTjR2y0QBCa2SXxKpNApZ+O9IFT
	KHaFiBdp2Rgjd5at8ysYHYsNS2vAhhWGEp91lDuVVmuXdFiUSVnbeaPlCsGBx2P/
	kUee+jtC+Z5lGJPlJVrIB+2104xHNZZ1WNTMWeQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IrEa/rMu3zW+fazznf2cAbTTI5UTtQXhHlK158Qgkbo=:3JL+A+2JTZM8Xu+PabM6LyjiVjVzCFN+RRouhBq9PWg=;
X-ME-Sender: <xms:5e0Pa6tVeW5EueID8T8df-MbsGcCUMl2Kt2sOHdwWhKbJk3PIwwaXA>
    <xme:5e0Pa6Tv0ytqElBzrM4SMyfM1FPlR5E3aPgLnbjjLVesknxmX2GlLtIceL5tS1u-h
    THobG3D3jicao826WfMatk_HGTSVMFU2_fQ2fOOgqd6hk1W30MsHyw>
X-ME-Proxy-Cause: dmFkZTEYd0YxtX+XzWSG/nf2C/xtTavKBc5TOn2icdIiV0z/ldfiGQ433GetUo5YDCxgmh
    iAt+PHFJqYaDUarR6bi2pFusmrJk0QGENGBIshIjCbi1vou8RcBxFFjtHa6uDSEp6kDK1Z
    YbNKsJb1GsjuXz954jeTyQN8iGVpH9YBvuUGJspWf4DpFjYlnZ5KZNl/PliS0Yd/qMJyIu
    KyISoU4I0pf09wvLKnlZhJAjMZtXcucthzO7s1/jaa73/I5JAXtyIgt480yYl6+64ZPCF/
    xGSJ4ifCKjc2pFs3Cbubjt4FrymaTWwuTYRp+SZ2hwyjwnekolnNdQ/n8vTYOFq/4cRNk8
    oAI/c7BfiOxqcFPR9aP7KH/auS+ft4yTdo77TxyVOo5TabXn6wX6gq0/WwFljco6eG3AcB
    MiNWsZgEsR7yREfYY5VU0zyav/QBLgzRKergDEc75MvWOk5FPne2j2DTEaQ9ZcyJCbbICb
    +oU+cpeRC/zlZY/2EwDev0O9XKMEdVqie5zRi4Wa5RAAO4JanvePTGI/yb23egFi9f+S39
    uftsdG/Eq6G+c0KUCKW92MoHWDJpMRD9rBKgwxj4+rfg4j2uqgRrgm3icE5gCsQI1Naoqz
    49qwsvTqO3orOTgeWPyprIcG23VuaH79yKaldamaZh0q8JH+sfFbpfH+fRew
X-ME-Proxy: <xmx:7O0Pa4ZUhnR_To_CloARW1hacqWptfYueK00ChQkrSY_wDs_HS6DSQ>
    <xmx:7O0PaxqRHkTB7KtFWpRmpz-FRaUUK5DRt4nljP13xj_ybd3Pbfy5Cg>
    <xmx:7O0Pa8EbImbTXNucGHi6TXiQv15nPcKTa5yah0hYqY4HYq1Wo7vZNQ>
    <xmx:7O0Paz1h9qJkwKEBfjmnYcOtuWupRP-jbe9iuiFR2wfEOsehMeCfLA>
    <xmx:9e0Pa9IjZppd6lAdGpfH7eS9ex9zWS1QJaVReJq0AEZBtiGTAnTrofKW>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E1DE232A009E; Wed,  2 Dec 2026 05:07:33 -0500 (EST)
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
X-ThreadId: AELQ_VKHK5iw
Date: Wed, 02 Dec 2026 11:07:13 +0100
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
Message-Id: <ee548774-35a4-4460-a2e2-39defd363e5e@app.fastmail.com>
In-Reply-To: <20261202023920.595207-2-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-2-jthoughton@google.com>
Subject: Re: [PATCH v2 01/12] xtensa, nios2: Don't use __copy_{from,to}_user() in
 __{get,put}_user()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026, at 03:39, James Houghton wrote:
> Architectures that don't define __get_kernel_nofault() or
> arch_get_kernel_nofault() use the generic fallback in
> include/linux/uaccess.h, which accesses *kernel* addresses with
> __get_user() and __put_user(). That relies on __get_user() and
> __put_user() being raw accessors, i.e. plain fixup-protected loads and
> stores with no extra checks that only make sense for user memory.
>
> xtensa and nios2 use this fallback, but don't quite meet that: on
> xtensa, 8-byte __get_user() and __put_user() are implemented with
> __copy_from_user() and __copy_to_user(), and on nios2, __put_user() of
> any size other than 1, 2 or 4 bytes (i.e. 8-byte puts) uses
> __copy_to_user(). __copy_{from,to}_user() do more than a plain copy: they
> inject failures with CONFIG_FAULT_INJECTION_USERCOPY, check the kernel
> object size with CONFIG_HARDENED_USERCOPY, and, with a later patch in
> this series, refuse and warn on user accesses when current->mm is NULL.
>
> As neither architecture selects HAVE_EFFICIENT_UNALIGNED_ACCESS,
> copy_from_kernel_nofault() and copy_to_kernel_nofault() use 8-byte
> accesses when both pointers are 8-byte aligned, so kernel nofault
> accesses (used e.g. by d_path() and print_worker_info()) end up in
> __copy_{from,to}_user() on kernel addresses. With the NULL mm check,
> copy_from_kernel_nofault() would then fail on valid kernel memory when
> called from kernel threads.
>
> Use raw_copy_{from,to}_user() instead, as asm-generic's
> __get_user_fn()/__put_user_fn() do, and as nios2 already does for 8-byte
> gets (__get_user_8()). This only drops the extra checks and KASAN/KCSAN
> instrumentation for 8-byte accesses, making them consistent with the 1,
> 2 and 4-byte cases, which are plain inline asm.
>
> The fallback itself is fine and is still needed: it's used by alpha,
> arc, csky, hexagon, microblaze, nios2, openrisc, sh, sparc and xtensa.
> Of those, only xtensa and nios2 have __get_user()/__put_user() that
> aren't raw. The others use either asm-generic's, which call
> raw_copy_{from,to}_user(), or inline asm for all sizes. The remaining
> architectures (arm, arm64, loongarch, m68k, mips, parisc, powerpc,
> riscv, s390, um and x86) define their own __get_kernel_nofault() or
> arch_get_kernel_nofault(), which don't use __get_user()/__put_user() or
> __copy_{from,to}_user().
>
> Signed-off-by: James Houghton <jthoughton@google.com>

Reviewed-by: Arnd Bergmann <arnd@arndb.de>

