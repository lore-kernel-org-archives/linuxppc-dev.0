Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB8C606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 18:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GsLUyHCq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf8H26YRkz3f8m;
	Wed, 02 Dec 2026 05:16:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1233"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796149006;
	cv=none; b=GPKt3V3AmyLPVs33k1scpzDmqVzEdxYMOPiYQqbH1BCEoxwnx1gZ49URnFKW7eLLrR0uWnW2aBEbgPfOqNVF+qobJD4lv767fl8QeieKZkgFFSC9CGcT7kixDJ9BoNZ/nuVA7BSeFRhdyYG9CSToUjIyCjXNWv9T4+DN789RlG59RKW4GsR7Y/U5lvsdi0aplUXsA5wVu9nY3MMTzxZXhSwWKF20Ya1BHNrJY0LISR8GGhj+h+N7vY8fRqZKxVFauhOYS9YeECTpgNp6ZcF9r1HciPtbg/3IpAQ6Iye6xpU9FItqip2KBsUFMdgztLeGMn4tc3hmCJmhhPslYvHOYw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796149006; c=relaxed/relaxed;
	bh=TF2PDbV5OydZzsbyspC7GTB4k6g+4GCD7rDBgBChBeg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=P11NYshgKRe1kipvJgNhULdVaZNcrONJSPm6YSF4YYGh9OrGDdH2/IOVDy52mgKBflgRe1ltLLXRIShFCmZiwkV5ef1LJgk1wiGMU3ftZUZbosofiHCdOXlM22Ht3LsF9IRjtMPOTzQITaUUz7HWVSQ5w7aUxOARKiIznJ3eqa7wH1JgaLkKhv7nRqJpkkp809TuEK7kqmc1QU8A9WngUJiCK8gK6rsD/UQX3eHvk4FBNXlLpvWugn9z5zLuKmeW5tzWJDhNZLMWuDx5phM9aTTomP9QBHI1ZAKFxLjbNrSZ7R9A+0eKovUoVJb4Nk4Sbpw1+OzZJHHX5Qhutffyfw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GsLUyHCq; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GsLUyHCq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1233.google.com (mail-dl1-x1233.google.com [IPv6:2607:f8b0:4864:20::1233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf8H13NZXz3f8B
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 05:16:45 +1100 (AEDT)
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-15ea896ddc8so19766022c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 10:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149003; x=1796753803; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TF2PDbV5OydZzsbyspC7GTB4k6g+4GCD7rDBgBChBeg=;
        b=GsLUyHCqLOSeW6+6biFxh2ukNjykFqz+qpPKHLB+NPCAcLv0qXmZF4TrDdr42QLQDg
         zpnX0NlXm4DxmBmYtTUZhkubmfa7dlXgOq78PZRHK0sFr+/43edbL4OyEEpN14Aj8NG4
         Q5LUVSlK3lk7OWfX/Jhaw87VyS7YHSz31GJQFLgtFw56pcRw8Gw74HgQa1aq9ZmHKC6p
         X3aheaeDIltgVwk4awu1+W+FcFP9SoayHUmnZgxCOeZU1RSgiPYlCwtLgsqlGiXC+2py
         dedkHst/CikrFqHyfLaOlvFIQ0j4mS6LnoMQ4kmxHVfN9W8TT8tFqaye+Kab9DSUJ7CC
         fjWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149003; x=1796753803;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TF2PDbV5OydZzsbyspC7GTB4k6g+4GCD7rDBgBChBeg=;
        b=S9sWibSUY4lX0VwjXVfqQZWrMTwp8vaBqcI73CcjyWME918fuGP4z/7OjKb62u1RdS
         Zv8M4Zj7Pdam564nuPyDk2+QZl5QBYxWuArHkl+ip7M+P+3moaPVBNztyZA5RaBzlRV7
         70bj8fcf5Z5j6/51OYHkgtRtrVfPVFFC+PzKEdnGDeoJbrs+TifWK3KM5YIzmrvunGzg
         pQC58zls1NokOPQuYV4LgvSlbuj4Jh/OY2pRCx4yY+xXNHcNvrJPqaY+/auogpsjjjLl
         4IXkRwQ1ujVExjYvSo9NRZTEULWoLqB1oKpV8Jg39zgc2cbApUKS/bxfK1F4c/DBxjKQ
         NfXA==
X-Forwarded-Encrypted: i=1; AL+hErH7Xbf1O6mkdiGpnwaJo/s+tiMhIy8LICgSmAbxMQYbWqchyKEGUvnC8eptIxjry/ZNUHAfbgEwEK0fznk=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+o0De3YuC01tU9bIqZ27cTHedlO+ensZYdNychHnDGdW1rDyrY
	Qc4NfRTjg+0KknGZw1PG7IJhcgn0H0zh52XiYTB41A3l3YqqaHmQ/JiZ
X-Gm-Gg: AZFdTZc2qI9uf4wwlLUuqNnwM3jcrL6JA1SRx6L0nsKV5oWgmWqGeCvdn3+EcZ5NYfZ
	DEfskO6GCTvkeklh1dkOBN/JCJ6JfK5hKVJe1CzxoWgZPEWatNWVWUH20NxQDebz7n8l6WipCrZ
	WSvrgn0BU8/y4WVqtqN0w1k6acjd8U8mKqLy47/+kXBgyOCtfh54TKcMPwKfrKjdktadjZFvQew
	Q/bKhuDKubCRHveGoApurbllEyIQG97IZ6qxwgzrWLa8iBzKhBMWenDtHYl+WpNF3AyKM3DXwBN
	lJVLnHruIZlRlssBWhDZ5wAZ3bCR0jXrRq6Yh2jHbrYCj6baaHNTulFVGYQPp9UGsBLa/C4Mk1X
	2/sHk7em9mZiTksmajNevpKUBuYyBuN5TXp3zObLNI85clyeNlZoWadnrN0ySPC7jBiAI2475wd
	jI55/yoQ4dJ1H3ONFZWDk1TseIJ1+z/Ifv+blqMvMt79/zQ5jD1Eb3BqxAEgCYbD0zv7k6+hJvh
	DX/7o7kIoPo0ABxJgWxBUq6L3aW9i5HsISROqP82cxccevLZNCSrlikvig44pjCY+lw9RliMqxU
	SF4JzKCSaQg8MZNNnuW/uYgzw0tMSa2YSGNk+GrjZQeNZiTJgTaJ0CFHWBBO8uAnux/uH2ahPoK
	/YKnBU8v790ppXiLLa4YiTw==
X-Received: by 2002:a05:7301:2222:b0:384:2662:a7fe with SMTP id 5a478bee46e88-3856c9a1180mr33575879eec.1.1796149003236;
        Tue, 01 Dec 2026 10:16:43 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([122.161.48.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm127866659eec.5.2026.12.01.10.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:16:42 -0800 (PST)
Date: Tue, 1 Dec 2026 23:46:35 +0530
From: Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
To: Renzo Davoli <renzo@cs.unibo.it>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Christophe Leroy <chleroy@kernel.org>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Michal =?utf-8?B?U3VjaMOhbmVr?= <msuchanek@suse.de>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	"Dmitry V . Levin" <ldv@strace.io>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Andrew Morton <akpm@linux-foundation.org>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] powerpc/syscall: Return the preset value of
 skipped syscalls
Message-ID: <aw8O86C11mccjcn9@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261030084926.1068384-1-renzo@cs.unibo.it>
 <20261030084926.1068384-3-renzo@cs.unibo.it>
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
In-Reply-To: <20261030084926.1068384-3-renzo@cs.unibo.it>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 30, 2026 at 09:49:25AM +0100, Renzo Davoli wrote:
> When ptrace or seccomp skip a system call, r3 (and CR0.SO for "sc")
> already hold its return value, set either through
> syscall_set_return_value() or directly by a tracer, e.g. with
> PTRACE_POKEUSER at a PTRACE_EVENT_SECCOMP stop.
> 
> Since commit 05c033db7e9a ("entry, treewide: Make
> syscall_enter_from_user_mode[_work]() indicate syscall execution"),
> system_call_exception() returns syscall_get_error() for a skipped system
> call.  syscall_get_error() is 0 for any non-error value, so a success
> value is replaced with 0: the value set by a tracer, or the val of a
> SECCOMP_RET_USER_NOTIF response.  Among others, the seccomp_bpf
> user_notification_* and TRACE_syscall.seccomp.syscall_faked selftests
> fail.
> 
> Return the error from syscall_get_error() if there is one, and the value
> in r3 otherwise.  The error path is unchanged, and a success value is
> returned as it was before the conversion to GENERIC_ENTRY, when
> system_call_exception() returned regs->gpr[3] for a skipped system call.
> 
> Fixes: 05c033db7e9a ("entry, treewide: Make syscall_enter_from_user_mode[_work]() indicate syscall execution")
> Cc: stable@vger.kernel.org # v7.3
> Suggested-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Renzo Davoli <renzo@cs.unibo.it>
> ---
>  arch/powerpc/kernel/syscall.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/powerpc/kernel/syscall.c b/arch/powerpc/kernel/syscall.c
> index f7412556a9e8..7b35b895b70c 100644
> --- a/arch/powerpc/kernel/syscall.c
> +++ b/arch/powerpc/kernel/syscall.c
> @@ -19,7 +19,14 @@ notrace long system_call_exception(struct pt_regs *regs, unsigned long r0)
>  	syscall_fn f;
>  
>  	if (unlikely(!syscall_enter_from_user_mode_randomize_stack(regs, &r0))) {
> -		return syscall_get_error(current, regs);
> +		/*
> +		 * The syscall was skipped by seccomp or ptrace. r3 (and CR0.SO
> +		 * for "sc") already hold the return value, set either through
> +		 * syscall_set_return_value() or directly by the tracer. Hand
> +		 * it back in the form syscall_exit_prepare() expects: -errno
> +		 * on failure, else the value in r3.
> +		 */
> +		return syscall_get_error(current, regs) ?: regs->gpr[3];
>  	}
>  
>  	if (unlikely(r0 >= NR_syscalls)) {
> -- 
> 2.55.0
> 

Reviewed-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>

