Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD19C606A320
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 18:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oz3RmlV4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf8G82H85z3f8B;
	Wed, 02 Dec 2026 05:16:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::630"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796148960;
	cv=none; b=OAUe24nHGHbAHN5ty389WKAE2DEgW+7kQblAY+nUY6C7HMay12wEIls3rA0F6TzQD9XJgmytGtluuw/r4xQYE8mqPHaNlmslvBOyVRQfggqmbEIgkJOJF/p2IX8UbQ7P6zAZe0qSTiXhdN6ZY1m8FFu6xRks6wXSe9IrB8hGrPcd/Pg1ltwkGekVDgYZxoJYPn5VpzomM+1EYW/M5gqFk34zz7ERo2an1bZawKbyjQd6y3gz1oPLaoZZx/B/RD3bsD32LugDYZWioKXVq54VlPwbapsEU62C2x2DIhtyHXnUDVEQY+rh2O7VbUOJ7YfkgMi01+3NbKE4KXZZ6gcuGw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796148960; c=relaxed/relaxed;
	bh=D2fT+FSrP6ngpQDpzozR34Q1eDsq/VyCQsvT3Bxe7fk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=NoHZsfXJyeqAepRaRQVkJ+SklZYW2/njHCumtsFs28dGHWYY+Z+FJjd8n0MsolvgDcs2+BvbfUTfFv6XhzJeUQRiASHTCByxOH279Y2hsdj35oGnuusMGV0G4CaFxlGpS9g2ZOBQ7o8Wj9ItXo+IvT1fBznE6sbt6XhFsjORKJQbtLZgzWSEgsYeCAoZSUv+hX4Dw+NjcvnxpOvIJDzer6o9ZIGTYV+Lh+sbAlOcWJlKS1UuwraugkL3+20uBEdNW7q7a/HPH9wjAfnDH4Hdov8Ol2W7EJTraTjsepnXO3CdD5xh0l0uQ7KMo/XGnm11JvzxA0Q3iB4zTihxbuDiFA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oz3RmlV4; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oz3RmlV4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com [IPv6:2607:f8b0:4864:20::630])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf8G64wcVz3f7j
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 05:15:57 +1100 (AEDT)
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f066274caeso61222365ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 10:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796148955; x=1796753755; darn=lists.ozlabs.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2fT+FSrP6ngpQDpzozR34Q1eDsq/VyCQsvT3Bxe7fk=;
        b=oz3RmlV4mbUv6O0Ay3Ra6TR0mA3oBcsPlasj2fR+7jc+psUIeI1S4d9F4TnESZo82e
         w4HNPY6IKhaI+x0FYevpZyVu/Qn5Z889Nx27nVr35HmO8NWmj4mB0VP+5OrcPBk6Js/U
         o69Yy9yDUQSludSFVT3xwpw6/do/0g0UO6msA0GsCw+ecS+0q9HuDX9Z55tkWIMRma3y
         RjR/ju8g/GtWXZA51u1rB7bsLF0jB0VTUYTSxddxAVvLPfZOsb/PEdFvzIAtMccqIrKw
         3/M5Jc2NHyt1anrXNG7M7hX7WK6qgolKOLC3U/6QDpDoLxsgkj+KKwGNV0WVrk9wS7cv
         aZeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148955; x=1796753755;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D2fT+FSrP6ngpQDpzozR34Q1eDsq/VyCQsvT3Bxe7fk=;
        b=Ln1J3OvPwvTm8I1zKwrZL6SivugidTleFKhWHhFvvITe+31kobapWacGJic5rqNRYt
         SzxxqmP+6JVWNzuNZbA7++ceIXIP5Y7Hzq2ZpdfkE5OSjgg/pDsk/Ux2fjW6W3TpYjwG
         vvVJ7Ck2/nuERfQaIeJMg2UK7mBBQzAwKlstsOgkOxmUMdFhg/ouxS/EbD1pEdUrfgu/
         QZvdoVfEdIaqGosN1kRapcbXkl/+DkRTfibOBQt7/+Y14vikQqw5fday0lILOnbugKSQ
         Nv/uRmKsbVn68sD0BL+4bVjOZLtwebfJGDx/nO/wVMuUjkp4O2MTbQodQBnbpoadOZAI
         O8JQ==
X-Forwarded-Encrypted: i=1; AL+hErHclG36RsO2rAO9y5jMUcZUKez65eKKOTISYIwYGLQfUCTQnHaM/2WbKlL+S5ShVGXiJMihvNEDy+Nrg7A=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9f67XeJUgi8lkL6inIQrma2PXpH2BQbHN/R1VwBrl4E9gW8eM2
	KXUXBzibdWqV7Oo/kXc40EiK4TvJ92hA+yp+QwwuFnVNvPkvtCmQNsVi
X-Gm-Gg: AZFdTZdqnRaY3WtPe8oyp/sZiXNCgtmr5gzyQWvufebyJanQFoFwTr1JvcFcUDdS+iy
	/+JLLvOOaiV045BfeW4FTjTEQ8ninfyoo9/t/EqTagU1Wb4KJiCuEx3jYlcDSDyIY6o6nCZlGFH
	vjNsZ0Xyzk5b9mxB66CNvOdV5pMRqlHZKIMMC1iL48CKudzQUPdm6GLCCwnqeiVOkzpZjET5Jpu
	kDXY7G/OO99rVTciX0SD0A1KFSHWBYQua+VzyuEcTB5zxSbo0nAk96HhDMfHQUvyoUtvzoDotDa
	AZHZ59yHSie34/Cxzuk7LrlS0tEeSj6J6n4JoyEu7aHWE7KTE6VvWOB6HFMQ8RoUOnMY4clchHe
	xSPyHWswPRh+jgBnQ/V0Var/8EicwMpT+i0Nr17+YwPgNvAQXu020wM+gcwfHQvgx8tW0ZR0tg4
	ib2S0DJO9PuxooiP4fHKhCIvlPXR14e/2lOLiUV2g/0KpsEM8nkmi0C5MHQCCMEIYz66maC5wxE
	1Meef0H0bd8yF9Rbv7J4RheNCiYlGJUPWSuz8zqwUKLEzD9Mt+cLxDdPqYzVshrkIW66lbu6d6d
	qT8D+ab3xmpvsqhw4Ack9cmsZaAKEBFW4lBF9FL494lC3TtNv3fS3/kTc44lA8P7l42ySHNYfcH
	S
X-Received: by 2002:a17:902:c40c:b0:2e9:a782:bb82 with SMTP id d9443c01a7336-2f03f1ec257mr421857325ad.54.1796148955147;
        Tue, 01 Dec 2026 10:15:55 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([122.161.48.149])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c6e50sm188026335ad.13.2026.12.01.10.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:15:54 -0800 (PST)
Date: Tue, 1 Dec 2026 23:45:47 +0530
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
Subject: Re: [PATCH v3 1/2] powerpc/syscall: Remove TIF_SYSCALL_RET
Message-ID: <aw8Oo7pyPGECQFNl@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261030084926.1068384-1-renzo@cs.unibo.it>
 <20261030084926.1068384-2-renzo@cs.unibo.it>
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
In-Reply-To: <20261030084926.1068384-2-renzo@cs.unibo.it>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 30, 2026 at 09:49:24AM +0100, Renzo Davoli wrote:
> Commit 69cb2be898be ("powerpc/syscall: Fix syscall skip handling for
> seccomp and ptrace") added TIF_SYSCALL_RET, set by
> syscall_set_return_value(), so that system_call_exception() skips a
> system call whose return value has already been set.
> 
> The flag is set with set_thread_flag(), i.e. on current rather than on
> the task passed to syscall_set_return_value().  When the caller is a
> tracer, as with PTRACE_SET_SYSCALL_INFO and op ==
> PTRACE_SYSCALL_INFO_EXIT, the flag ends up on the tracer, and the next
> system call of the tracer is silently not executed.  Setting it on the
> right task would not be enough either: at a syscall-exit stop the flag
> would then skip the next system call of the tracee.
> 
> The flag is not needed anymore.  Commit 05c033db7e9a ("entry, treewide:
> Make syscall_enter_from_user_mode[_work]() indicate syscall execution")
> made syscall_enter_from_user_mode_randomize_stack() return false when
> ptrace or seccomp skip the system call, and every in-kernel caller of
> syscall_set_return_value() on the syscall entry path (SECCOMP_RET_ERRNO,
> SECCOMP_RET_TRACE without a tracer, SECCOMP_RET_USER_NOTIF) also makes
> it return false.  A system call with an invalid number, including
> syscall(-1), still gets -ENOSYS.
> 
> Remove the flag.
> 
Yeah it's not needed anymore.

Reviewed-by: Mukesh Kumar Chaurasiya (IBM) <mkchauras@gmail.com>
> Fixes: 69cb2be898be ("powerpc/syscall: Fix syscall skip handling for seccomp and ptrace")
> Cc: stable@vger.kernel.org # v7.3
> Suggested-by: Michal Suchánek <msuchanek@suse.de>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Renzo Davoli <renzo@cs.unibo.it>
> ---
>  arch/powerpc/include/asm/syscall.h     | 6 ------
>  arch/powerpc/include/asm/thread_info.h | 1 -
>  arch/powerpc/kernel/syscall.c          | 4 +---
>  3 files changed, 1 insertion(+), 10 deletions(-)
> 
> diff --git a/arch/powerpc/include/asm/syscall.h b/arch/powerpc/include/asm/syscall.h
> index 32be22b995cc..4b3c52ed6e9d 100644
> --- a/arch/powerpc/include/asm/syscall.h
> +++ b/arch/powerpc/include/asm/syscall.h
> @@ -98,12 +98,6 @@ static inline void syscall_set_return_value(struct task_struct *task,
>  			regs->gpr[3] = val;
>  		}
>  	}
> -	/*
> -	 * Mark that a return value has been explicitly set by seccomp or
> -	 * ptrace so that system_call_exception() can skip the syscall
> -	 * unconditionally, even when the user requested syscall(-1).
> -	 */
> -	set_thread_flag(TIF_SYSCALL_RET);
>  }
>  
>  static inline void syscall_get_arguments(struct task_struct *task,
> diff --git a/arch/powerpc/include/asm/thread_info.h b/arch/powerpc/include/asm/thread_info.h
> index 1e069a2e7ce8..0487e94d3416 100644
> --- a/arch/powerpc/include/asm/thread_info.h
> +++ b/arch/powerpc/include/asm/thread_info.h
> @@ -120,7 +120,6 @@ void arch_setup_new_exec(void);
>  #endif
>  #define TIF_POLLING_NRFLAG	19	/* true if poll_idle() is polling TIF_NEED_RESCHED */
>  #define TIF_32BIT		20	/* 32 bit binary */
> -#define TIF_SYSCALL_RET		21	/* syscall error value set */
>  
>  /* as above, but as bit values */
>  #define _TIF_SYSCALL_TRACE	(1<<TIF_SYSCALL_TRACE)
> diff --git a/arch/powerpc/kernel/syscall.c b/arch/powerpc/kernel/syscall.c
> index 8529827d697f..f7412556a9e8 100644
> --- a/arch/powerpc/kernel/syscall.c
> +++ b/arch/powerpc/kernel/syscall.c
> @@ -18,9 +18,7 @@ notrace long system_call_exception(struct pt_regs *regs, unsigned long r0)
>  	long ret;
>  	syscall_fn f;
>  
> -	if (unlikely(!syscall_enter_from_user_mode_randomize_stack(regs, &r0) ||
> -			test_thread_flag(TIF_SYSCALL_RET))) {
> -		clear_thread_flag(TIF_SYSCALL_RET);
> +	if (unlikely(!syscall_enter_from_user_mode_randomize_stack(regs, &r0))) {
>  		return syscall_get_error(current, regs);
>  	}
>  
> -- 
> 2.55.0
> 

