Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BA6606A32A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 16:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZFkAVy3y
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfk6W1dJvz3bV6;
	Thu, 03 Dec 2026 03:41:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::634" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796229683;
	cv=pass; b=M5VedO0iSREV/IociSGo/u4XYLB9k3u5AKtnXkqCbPtr0O1ih0J7xChT+e4vgmhEfTTco65qcc4lgxkK7RnU5fPc3lZxnes7k/B/eFD8MGIzmJWPu9XTPpLBAzMc7EEPhmU7gao2hcDn1GCRpRzZ7r7v83OfgxtY1ZpwvInQ0m1HxycAe/gy6vEmsnBOs+AIies03A2lHauvgWKz2tdL+iy39/ln7K3eLP0hFFUAHTR669sqCpaffyAx2hYwoWyeYULF51PU0f+FUt50SD7bZD7tE5SI6NgYsiuLVxyx+iADjS061tE2yw5DDBH+OvJ+FFIY9unREMflBViqk97/wg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796229683; c=relaxed/relaxed;
	bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=U2Exsc35axcLOS3dg4gRNMUoGQJdCvACMiqEkDIw9RYET36oVJEoi1VnU+a9oeILAWinBPuFbKZ42WOkbrs7UaoPJUx/jDQAvbd3/+xLbA+3foW0l8I8H5A5D1MujctYYtLxBHgErXN/wLQo13M1CkTkHt2D1l/B9GA5R9Fk7HONQq+J4rZLxMDD2MmWlfcTyjbtX/H5I5ThFOT3ZN8T0/9g88sfv52Lf8UJcHx+0Hg3/d/Agx0hkJjOSNQHtTJuoGTTxei0NWRTYCwdBIAr3suxmVVYfJHBKO9ahoVLAUTHED7zJm4tOijeNk6vgFIHqPe3R13no10qXt/TwrEfNQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZFkAVy3y; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com; envelope-from=jthoughton@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZFkAVy3y;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com; envelope-from=jthoughton@google.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com [IPv6:2a00:1450:4864:20::634])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfk6T61mHz3bSK
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 03:41:21 +1100 (AEDT)
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2265530366b.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 08:41:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=g6vdbevRIZILFFGxiNmEfWOBrvKEJeGcn+p5CilZhIqJKizh4yYNPBoKaXommSnSyk
         xnafvHjCh7omFL359k9GGkxgg7o5TpluZ4OJ+uMcoNqkK/1qV6xCRWOy/p725J0i1eLV
         LgM6H7tT3svbKFgQZee6YLuyNGC65cA6M5iHeHNYXITT6hQyXKb4CbOdgHHBUnWer9XZ
         4csbGgnr/aBQSwnJnxhk5K0de+ZXukV4quKQK43BqT6HCcw+vnqMRQ8gDdMipj8vx0EP
         y0Gkz8VWMbL7oR+4fX/+bYCS36ZooDVMGWzEvUW0jM8uGTR1Ef5ELdXQXSrB0GL6mOlF
         avRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=vdK+o9MAn05eQSyyumTwdYFnpcefcaV7AW8etQKu+/w=;
        b=JX5t58pFWuUkpTAVPXGejW8D8DZvEFbS5k0OYH57RZ/OeLDUqje8yX9cqihZ4f5TF+
         7DBwcCH8hv8CYQiTDOjgzgJ1+npev+7RHGFjBAIPEPgBaAhTWoEvEsNkcei3xP9ar7Xx
         vJ/K1qUiogxA1ZJhYLG1begCtvNUgzHlZE0PGsB6AFSkYhgUfG2uSd5cg+6DEpUQYajb
         ZUZcp7s71fUjdR7LYqL+KDbF20E/mIc7dx9MIBUudPTDfo4efKSxsq1jfXJeChHdb8Y5
         okvFIER0VpV6GP7DjwNJtBICLKgzIHt1gT3zEu1RCSQ6hS2JSff6aDz07EVedKQHfI06
         JDdA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=ZFkAVy3yyFDEU7/9sQgjCi+Xb3o+1TtzSdzvLvlJ7JOwQUmE/higVe1GpQJkj0csq5
         VCAgz7GetHJpPUHVl7b2/il/Cvo0hBzeJMzqWCrSDaVyB3vssVWiPgpKuFrxdK/+azyj
         gl68ZBTP/LZlk/GtvKKrjwoE+KQBBHOLk+tBxbNTmlZkmLySpIR9K0tWB2weC8wOel/S
         Bd0VncQQuiF99tBZs2nhjms7nqImooTEBuDFp6P6dRixsrNqprYmn77zaYIrsmR8jXxp
         j11qcxIQQZ2dcg3ZuMAa6DeRYZVmKaBfVFhs56SdTqLim2zgy6iDqQwI1GB9TFZfX+Jp
         5Hig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=gMMmEtAbj+UcwezhQHUHc5+Pgx31weUEt2cNI85yd+TvytYSWy+JGOko3sxYM0YTBY
         BOXDJGooFQS7XGxg/LqJNLqrybiwNJbyr+pe0hnuarJUKKHjz3M/OEcT509ZhUi598K5
         NdaIDitgM9+JmO1wU1bIJsXWW7ovG8TxqeEXxsWAybVJ5WuvIphHk2BlPRBpzS37oM6E
         F5t1udWUFeWTCGOcFGHfhoVLEw1Gmw6FAPruBxq+34gG4FKuMBDTUpeaClXk8B2AzR0L
         raHNLTOiF8fxtv/H5B0bOijewfg0m9KiDxwRsREuo+JU6lJf2CS7Bp2CwF5EvoV1ujfh
         8kBA==
X-Forwarded-Encrypted: i=1; AL+hErHutem2b8yejINEQygJR4C6i4xORagzLLUqxC9uw2GpjttA/Pwh3axkFBFohyyYZwMlI4cef2uNuh1b7KE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/zNyZCnJwpYEC/MzTC98wVgWEwTu6aDrT00+muKUKSS0LqtaeW
	LUuS+xSsFe7v7MBzrMlCUFRZ3N62wbvxm28UMxa+Lyc8BU9DMnPcXTJTGFPbbjG2E6xyWi6Y4RE
	/F13zzrYQWTqTnx2v5KGtIvKyoBY7aqWlx5AsJD4F
X-Gm-Gg: AZFdTZcFyb/klO55G+G+5wEGmzNL7Zl73Q7GrIEbrtvWgurNKuuJ5DTEmsX+uQUnsbL
	FyY+WoSxdqHLlSwg06t+K7EZt9UaToE/toTCKpvspdUPyefoAe56SvknZvlo6C0MZLY4qrmpWUe
	ePhBPTParvzV/GulljBO7xLniBmDqHgcJaduab5S+KgXbC2eTCaD3AoNo14ACld3/ftkmHy2tUT
	l/EZJvdoUulakBJvdlJ5cJj/1eFLQPk2pLr49nqYe6EmWq+NBxQiS8ZZTQw9Lhlkh11qr7JX/py
	L3xVIGfhM/kEGKO1xWAlCrT4xOcFPq+SFOrWCtzXhsvQg1ExICJNmHeeEcf8Rm/8YItTg6XhYM0
	7Rsz/stftbs9dyLFyFEtzpTLyHJWfVj/bCgyRm7Dd6eMMGukoupgmesvLW654EoFgpG8PUmaE7Z
	Z2bAVpVctvWiHJVUJXb9sD8UxUMz3S2S3m+r8Z0+ZZwyDbKpcaxglVAehwooccqdZ4hJVhnDPRS
	4yawUYr
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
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
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 8:02=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> > On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com>=
 wrote:
> >> +    /*
> >> +     * Tracing programs may run in any context, including kernel thre=
ads
> >> +     * and exiting tasks, which have no user memory to read. That's n=
ot a
> >> +     * kernel bug, so fail before the user copy helpers warn about it=
.
> >> +     */
> >> +    if (unlikely(!current->mm))
> >> +            ret =3D -EFAULT;
> >> +    else
> >> +            ret =3D copy_from_user_nofault(dst, unsafe_ptr, size);
> >
> > The nofault helpers exist for callers that run in any context.
> > v1 had the check inside the helpers. That was the right place.
> > Nack to v2.
>
> Looking through it all again, I agree with this now, as it simplifies
> the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
> silently fail on !current->mm, a couple of patches in this series
> are no longer needed, and James has checked the remaining users
> for correctness.

Thanks Alexei, Arnd. I'm happy to go back to how v1 did it (so we can
drop patches 6-8). Here's a WIP of v3 if you want to take a look [1].

[1] https://github.com/48ca/linux uaccess-v3-wip

