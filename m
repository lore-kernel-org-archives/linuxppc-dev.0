Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE82606A32F
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 10:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=q1AxVVe9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=4nrrLSb8
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfYQj5F7Wz2xPb;
	Wed, 02 Dec 2026 21:09:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796206189;
	cv=none; b=dPmkdEWO3Hislvy9Q9/jWaaVMf+IuD+w9PcXlS2rSVgAiYYwQmC+/R8mWYbIE735tNGQRvVk+GN4/i9Xx08l0BSxHqPtPb9nd/SnLhnUbTZCwEOnEaty0rtULgchNlpvv5BSl8ME7qEHqN7+OGVG6D8mBUUb1O7dOO11td1oDgtQMFPJEddJfYAJWhXoCS4URL+I4YHIC7Mi1lCarjUQYgeOw/H74cwaPtyb8iwiemf/9/POJ1xqTkugCGhBBnBs+XdDzw5otoY4sGDtB+rJ7Urop9igzOLvmUWvmrD72xaijr7M3ERxVOBqC/sMMkP4q3olNxEdYiQQ/VnCpTLplw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796206189; c=relaxed/relaxed;
	bh=t8Z+wayOPQLbcJqw/Xu5g6iwLjLweFto9BLdkPPkuAc=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type; b=Bb6+35l2xIQPw3AXyjJ7UvcgPQf0ZbOsJ1j6Wb1PqGJ7dw3UIZLN6Y85tUXDuLX6ktZWfZ7P/dDyof3YPiUrOpwBcceHUZGqO0Bd6Nt68O8/Xuhwj+tyI8D9ldZqkBugqopcCvHUO8fDMOAq1A9VeHfCvmAa8tpI+R+TaI1YOfpnpTRKPqn2tWFPa2O7XR9rhXysPUzbu/BtnMqPWp8b36+5723139Ex3h7OP7R/qhMWdkqQGEjBv12tCMBp8k4X4XcKQxC5OJWu+XCALWKyJz+iP9My79dLuxLkA/CqOSWScQm2B3R2m6qBAgmw0oj291bqWx1O35HG5OQERqFHGg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de; dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=q1AxVVe9; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=4nrrLSb8; dkim-atps=neutral; spf=pass (client-ip=202.12.124.139; helo=flow-b4-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org) smtp.mailfrom=arndb.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=q1AxVVe9;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=4nrrLSb8;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arndb.de (client-ip=202.12.124.139; helo=flow-b4-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org)
X-Greylist: delayed 92 seconds by postgrey-1.37 at boromir; Wed, 02 Dec 2026 21:09:47 AEDT
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfYQg29gtz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 21:09:47 +1100 (AEDT)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 57B1513002F3
	for <linuxppc-dev@lists.ozlabs.org>; Wed,  2 Dec 2026 05:09:45 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:09:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796206164;
	 x=1796213364; bh=t8Z+wayOPQLbcJqw/Xu5g6iwLjLweFto9BLdkPPkuAc=; b=
	q1AxVVe96BD84yYWLhMuFzeq3owkCMXr9VcNlPHtZHCAyqjlQ+x5M0fm6fRkjHwG
	Lix+ByxabW96UhZub+PPSeOZDCwJXDLYHi8wBKXrSKk4ctyMlg9m0Dxfxra4GZwr
	xhc0J6h8VDS/tW+BblAWgiFT07abjsB3wiNjyzKBp9upOdzp5jMf7qagnLwYF4Kd
	rpyq76TOLsHi68Ea92N1+mMRfWW2CAnItuotyXXIQGW10xZO4faSaAiiHVfBlmSE
	gWhOjVW8xK1J6CC0oAwr5xK+pqSB1WcQQc7gWS+FK2w6qWTJhqIijAXYEhjOtGsg
	rmj4UkRBPUaymqrgWG6LAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796206164; x=
	1796213364; bh=t8Z+wayOPQLbcJqw/Xu5g6iwLjLweFto9BLdkPPkuAc=; b=4
	nrrLSb8YG6DOj91NwQRvbBSTCNAEjFwliNjgMIhE1RcL2Yjxm/yZKyi2eeGLMOBu
	JiL8fTZBmrvO4WSd7VCl0u+/y0DhI3hOOykGbhR4gDE2w/+Vd15+9HW2SLfvyVy/
	hAtSzzDiCFSvOUP4A+lwTkTg7fHkdd0sMpmsMZ0aXNSx41o3getsOdMPGlyBymi2
	DpJEdu2U1OBsG2q30mKnao1Gj8NBnOO1wgWS57DiBvS96r2P3QsirsWTs8fK4eXz
	dYNhryAftlzyD/ti6X07/se9WKSvZrpNcp/vcgPxJpfKa54CuXBcx2gA5bbX7Sr2
	fCStjXvOpSQmlGgiN5Hxg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206164; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
	s=fm3:rsa-sha256:m2yRCDqyBR6iEOrRWeDb1BXfv8q2yHjeT9us/OfsRxYK1FT
	9HuAbZsMF9KfoLyQYQaH5fk8r1FzglGPWnoQuF9+Vkq4x/uHqswN1T3DS+WfqPaN
	P5WHi5zInlTbrtwTG4vum9n0+pkA7C8lCvstDXAhK8qkXbc5dzGA/kM0QTNZx/tm
	lLfGGsf+gbd3p0UmONoTkK8zQE+3bKtCfp3bhoJezHt12RNlqJv717N/0znY/JME
	cT20nBGRexEczJtFBELgNiYJkT/Wq/wRqjPbSjvFKMJ7L5ba6MqXYuTPGuxclgek
	pWLvLAbu0tg79KuoBUpz47xrm6xmGvHbV8Ygfcg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vHFkDsyOR2Dtyx900QW1K+N2WwfYHNQGAPKqmUM67Yc=:t8Z+wayOPQLbcJqw/Xu5g6iwLjLweFto9BLdkPPkuAc=;
X-ME-Sender: <xms:SO4Pa7VNBXoIw9BUtqO74Ani-Mapn3q_CNxy_ocbsmI8SleuMPTjRA>
    <xme:SO4Pa-aHfSxYwWCaCyValD9kkqVuGPcCy21XypWdP315y52zCaMS22ga2N6yZSMOf
    Dth2zyF2YwtTsfyY-BbbcOi_1y2OUKasee6Y3BgbhBngJeLv3rziSg>
X-ME-Proxy-Cause: dmFkZTEBPRQlQj8/NcTyATefviJLK1BJYUecF+iRjD1BWu8/0UZg+n1onK3kCGwZcErm6V
    1MshAAKDexuFfSER3N8v6phyiKEJEb3JtSfLGS5Dq6YewMmj3ci7wOm8Ji+Cao6/qgJLBS
    XCcIKR3rS2chL3oVS2BwXhxGpEJWOCx4MAW/xeh1KtHBGi9VPDTk0lpHy3Jlcqxckt51HQ
    7O9rPgot8ZXNkAdZxVFr+Ojg8pcNJq0994N7RJaCnYgytSTAbVw/Ua3mBaKZLfccS9CZK4
    2BQb0eewh3dZVaU2kNMIqg5B1DOp6oXqbuQb9hcOTuOZiclMkamF+7IVR40Hw7axHTx6Yh
    kSaWohfyTYvBt8dKOg9g1UcUR7JrjcZJ9ZWHRQKkufFanv6XvCs2cb5PCcgQxKbQLPNQq4
    6zbu0OJgjUbZdx2Nd4FHeWPn+AYw6kX3yebJdDgkdSgiOHfDhaU+s9MLDitZvveEfNB/1Q
    bWBwf7kEfZqESE3+zKcrfBArBqeBF6xxqvHcswKTP4+bVwvZbURcya3ojLQ6Vswg2VVgc0
    wlbEccwifvaO/RWLoC/mMJd9ydcxitIAixkJXxlRS4DCiayvjB5NiyWgpwjNBSWrR5gESK
    RUWiGrtBefe19Y3PsaCJDSKoUUT9jO6LYFpRSGcDkqslKl1hWaOnVasrWC1g
X-ME-Proxy: <xmx:T-4PayCBvbBOgKUBLGgLrBnaaZxVKDVOiMJWffOZXxE3fcWZhha-yg>
    <xmx:T-4Pa6zqpiO6Bk6YCg7aDm2QzXKZahcyxQBy2YaUeYah8jx0CbFtFg>
    <xmx:T-4Pa-tqQUI0AYbA-v7PJY9RnkcFp3sUv-yH2lf1wf5mFw8PQA2vDQ>
    <xmx:T-4Pax_SIuSgF46nD9sYV3yv_5MuGjYtRc9q_07glYW9DVYopOuc0g>
    <xmx:VO4Pax-S1TkaV7sbXIjqzrG_2tEuVlhaO1M4IVpe65kpoDDST74L1vZH>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 2634E32A0099; Wed,  2 Dec 2026 05:09:12 -0500 (EST)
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
X-ThreadId: AmQDFjAsjG6s
Date: Wed, 02 Dec 2026 11:08:41 +0100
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
Message-Id: <e7760992-dafb-47f6-8220-dea42bd7157c@app.fastmail.com>
In-Reply-To: <20261202023920.595207-4-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-4-jthoughton@google.com>
Subject: Re: [PATCH v2 03/12] bpf: Fail sleepable user copy helpers when current->mm is
 NULL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026, at 03:39, James Houghton wrote:
> Sleepable BPF programs can run on behalf of a kernel thread, or of a
> task that has already gone through exit_mm(). For example, bpf_wq
> callbacks always run from a kworker, bpf_task_work callbacks queued late
> enough run from exit_task_work(), lsm.s programs may be attached to
> hooks reached from kernel threads or from exit_task_work() (e.g.
> bpf_lsm_inode_free_security() when the final __fput() of an unlinked
> file runs from delayed_fput() or from exit_task_work(), or
> bpf_lsm_bprm_check_security() during a usermode helper's
> kernel_execve()), and fentry.s programs may be attached to
> error-injectable functions called from kernel threads (e.g.
> btrfs_should_cancel_balance() from the btrfs-balance kthread).
>
> In such contexts, bpf_copy_from_user(), bpf_copy_from_user_str() and
> bpf_copy_from_user{,_str}_dynptr() (when reading from the current task)
> call copy_from_user() or strncpy_from_user() without an mm. That access
> does not reliably fail: the user half of the address space belongs to
> whatever mm happens to be lazily loaded, if any, so the program may read
> another task's memory.
>
> As there is no user memory to read from in this case, fail with -EFAULT
> without attempting the access.
>
> Fixes: 07be4c4a3e7a ("bpf: Add bpf_copy_from_user() helper.")
> Fixes: 65ab5ac4df01 ("bpf: Add bpf_copy_from_user_str kfunc")
> Fixes: a498ee7576de ("bpf: Implement dynptr copy kfuncs")
> Signed-off-by: James Houghton <jthoughton@google.com>

Reviewed-by: Arnd Bergmann <arnd@arndb.de>

