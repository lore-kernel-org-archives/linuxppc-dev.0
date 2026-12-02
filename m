Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E8A606A32E
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 04:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1/nqCDi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfPNG2rryz3bTj;
	Wed, 02 Dec 2026 15:07:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796184430;
	cv=none; b=R31GIgZw7+Q9INnLah1R9bI/6qkmYLJMKHTPOgEqcT88c92fOZ5TAqVbDurckOPxJEDlK2WSBpQRBSJpqaahjO+TC6PWQxGUm/YHA1XOfU5HQwUja8MfwctQbbLqZ+2Y9ueAPDsvrThr6h29gntzBjv8RlqNU8dm1CWU+MBIoLjfD36k49+QXLF4HmZkEz8lYUF96n5uLV99LRgDYFLNN+NEHAlhx8QKbt+eaHXXMJht5mwzGu6P0/DwWtNEoH0tUHhrzTnEQJC+sy3fGNCM9y3eCtUF6xnwCSD7E0JO8MU2BKC4EauEbN4GN1mAdykOXWe1WtQMkaD9QxGz3Bb9lw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796184430; c=relaxed/relaxed;
	bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
	h=Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:MIME-Version; b=BblSfITigKqWNNe4uGEhRsul/XzuxMl8ON5FoHfJRdNy5mU6cRhatEHEsZqG9epVyIMmQveziW6BfWziOL+494iLoreALVBbktkxqVf7z3TQmH4x6twMoJIH1AdPo33QTj9sfyOHAvT9jo9m0W13ydIIdBZzYbG9YZjK0Zt+FHcJP0ThdclpxdW+qOga4O2S8Uz3wJntySQMgU7PZlP3mWSbmrQdrJcHoFFmFjj6BoTnkj1E5Jd0Eye18W9hyUNKjJLlmul+BzwdD13jyjp8ibDaJEGGLCgqPpZXRk5fUX4XKxpRqlxJ+CaHXCdiy6ZptQbdhSIKFwTtW7eZRcMzfw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1/nqCDi; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42b; helo=mail-pf1-x42b.google.com; envelope-from=alexei.starovoitov@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1/nqCDi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::42b; helo=mail-pf1-x42b.google.com; envelope-from=alexei.starovoitov@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42b.google.com (mail-pf1-x42b.google.com [IPv6:2607:f8b0:4864:20::42b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfPNF11vZz3bSy
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 15:07:08 +1100 (AEDT)
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so6080173b3a.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 20:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184426; x=1796789226; darn=lists.ozlabs.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=u1/nqCDi828d5Omhr80/nOv46ohXFR76Itr3xw5zJWpzwcZNfD+LIvkNQpyIBaBnZS
         VHIjtY6YoB6CiLuGe0dun3E9MnXWL57CsAticxIWsCr+DuOs1M4SJmTwZFQ9Jf7Wkrtz
         WqgIi1A/J5XpomYtJ30dvKxuOCCEIf0GqEqU09S3YQ7R9pILnFgbpSwLwfcnEJwQmcnG
         e493OYwHqfb1u6lQIPpkWC+VhLgrhDiuTfxmcZQsiVKDRQ6nf8tcu3Bvw0L6gFXAz/f6
         yvSDAR/Bjefb9oOF7gztr8+QWs7eL+73SODD7tNk2xduvkrh6ERfpz+sl5JbQ3PYCHbn
         mg8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184426; x=1796789226;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=vUdrYo5BctDPn+c3Oj8E/78+VhQayzdUEJltso0eClUe/oNo62ztGlOJ203YR99aYh
         srWS6xULL/l3PSUsGowsykvjUE8ldUpfGm/MpR8fWi9kkg81hQUp+2kka1b5yT3loivE
         mywt5aLSIL1A41XE7OdGdQg6K3CYRK8IUuba8lSJG1Em7e2NGV6Xi89CHVzXwSqVkqev
         xCHppRFKAKPi8jruCZhTwFg3oyy3qOXzEIxGVCDas9l7ivtI0lXFWfs1AGKemkmIT/be
         K5di4sMo7kJcERSU3fXbVgZNF06vJqU/xa33983bZYpg1v2Dd3k/x+08Xo1+I3sm2OLn
         rFsg==
X-Forwarded-Encrypted: i=1; AL+hErEKY+QVVNNyHz3jXeN+Su53WJCcVwEEZgMxs1DD7l7u8cBm7QMvuN4kcT08rujfLbxpRjlp9dk1YNiUItk=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/KqExklO6XU0hXSvBkwIsgdLtVvzckvghO0svGrJ6H89XVhcBS
	NHRXNamMpknzP8zsbAUV56fYFEM8uGSRgWSjyPphI7x2AKGcx7Smr16E
X-Gm-Gg: AZFdTZeIYCKZnODRtcnNqzieHJZc4fxtOtsG0uZVF/gPhFzKxNdeVjpnkP60HMmlSoJ
	msZldF+fG4x63XN2AZsjMeRbl7EzAdo6TUYERLHidcrAr8ZjTKxomVU/6BrBpWbRaarPZmsJ2YM
	lFjPdCAYgGeSp7CuS+O13qo2ffmNaWnwnu59Hb8ACp1HgPToSt3R/SDwxl3WrK+8ACCkqSL+MQD
	2CejRzD2Y3I9HkFLARiDIBOPrn0Nosz+cB30wDSySUs2GG+7CaxZJh8Li95ne324R7QR55yRskG
	f7xnTZ75TDfJyqcsErHWG8+lw65EweFUXZeNNw5Y3LpOAhIJMrI+EgGgQL5+++0zl49FTlT3N+e
	eDqb5wNWp6tMSVhM+xSRcdyLhl6twyVxhPSvyJeppyQ9qxHF0/JlgIwC9Q3XL8G7TymZkIopDfa
	psHL2koS71Iy30pArEJTjeJzG7eaxGg32vmVCvwEqU8Vj6u++CfzvExULy4flv6K434iHzqb+Ef
	ZT8CQaTrB0JuMQur3a09F/nIbfO5nIjzduZGq7tDd6Ee/uRLZbxkAGN4kaZauwX5T+NPgVcKDqX
	YjfPwZMFImENwhTrK6QqQVe4DbuS/dJ6/Gj2PjGQocaT5hajkYeEn5aeQBdjz/Waf/xjeZM0VB5
	z7zlJtD5xfulM86P7/0jsUjckRTag0uPymIz6+BHkvrfioGdNiQutFjk=
X-Received: by 2002:a05:6a00:10c4:b0:886:3bd6:fe65 with SMTP id d2e1a72fcca58-8c87b9d0526mr41994300b3a.19.1796184426014;
        Tue, 01 Dec 2026 20:07:06 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm20735054b3a.14.2026.12.01.20.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:07:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:07:04 +0000
Message-Id: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>, "Jens Axboe"
 <axboe@kernel.dk>, "David Hildenbrand" <david@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Chris Zankel"
 <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh Nguyen"
 <dinguyen@kernel.org>, "Simon Schuster"
 <schuster.simon@siemens-energy.com>, "David Sterba" <dsterba@suse.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "KP Singh" <kpsingh@kernel.org>,
 "Matt Bobrowski" <matt@bobrowski.net>, "Peter Zijlstra"
 <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-mm@kvack.org>, <linux-arch@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <io-uring@vger.kernel.org>
In-Reply-To: <20261202023920.595207-7-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com> <20261202023920.595207-7-jthoughton@google.com>
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
> +	/*
> +	 * Tracing programs may run in any context, including kernel threads
> +	 * and exiting tasks, which have no user memory to read. That's not a
> +	 * kernel bug, so fail before the user copy helpers warn about it.
> +	 */
> +	if (unlikely(!current->mm))
> +		ret = -EFAULT;
> +	else
> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);

The nofault helpers exist for callers that run in any context.
v1 had the check inside the helpers. That was the right place.
Nack to v2.

pw-bot: cr

