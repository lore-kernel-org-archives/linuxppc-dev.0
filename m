Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20192606A331
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e301P9s4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf9td4nCjz3fJk;
	Wed, 02 Dec 2026 06:29:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::530" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796153353;
	cv=pass; b=XAYNCQiA7F3CJbgOlL8x7JuYcaHmfMg/8id7DwfmCGB2iuNoeEPZBoVnzGu42s5h5A/twos8aUeMMTAVZKz+ie9KkeeKAUOqj3FWNTPsmeU+M94DbSw89FyoqsbMKRPQMyDyW1Ey4D653huxY4jiMXFbRGw9c05dTr0wwcwRn0lGBVcdIRqn8QPKAlkx7WaaoY313FKwj2bzHVj8ItfkS2wE+RQf6JMemDN5vMJzfijSRvywANbFZZkoQiMsw0kyyrIaeUcTL5qIyfU2F9XseRkRs3hdScL5QpW8rUnKbL6Tv4/qqTIMrtjtb7alct+dDSnDBHOgA+jNuOpQ8z6aIg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796153353; c=relaxed/relaxed;
	bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=J4R8rbzoGoo5973mugQcyRtsQ5rzpehdV9VT6ApTHAkQwiXi7zfhwPmaPmpLfvznAuTTP0VfHnzOpNuGWu4w/aeiqVlH2N9lLEmWnn8rg6FZMb/vwPphiOoRqLw3e22IcisIDTjjsG0aGEMqYrzeArSVyl69uUZeIH/10E9Lg8jbui3v8ZSwVfYeFtg8nV8HbGQd467QYcZp1uJcVv/8Vfa2fNyLcPvtKJoRwGXhy3+PmWN8/H/J2OSyh40yGPlXUUMf2XEyPp9/6qbBMV9oKp2caVOwcxpBrpvI0U0EYaBhxqwwYPcW31ljJJ6moe9Q4J3OQ11wZktmi8P0eAivug==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e301P9s4; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com; envelope-from=surenb@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e301P9s4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com; envelope-from=surenb@google.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com [IPv6:2a00:1450:4864:20::530])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf9tc03vpz3fHg
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 06:29:11 +1100 (AEDT)
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6ba2bd43dd8so1260a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 11:29:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796153347; cv=none;
        d=google.com; s=arc-20260327;
        b=oPXUDxIlAgFZeKL0ry1aezRQbTXrGwAainDKBD8ZACOKoggacvOLL73eh7lhoUSsUn
         aPmQvH0YyWWO+eHTyAyx2mm4k0FoklikYPHG1bYG+IuSPLaIVKy62aP8Emytos9Ua/ax
         TLG2AH2HMfO2Y72jozYINhQSkouTYf90Zn4Gv3JzoMYYzK5549z0G0pKQv+UbolErkEl
         +UbFuSnlE+28D+98c6PQgDxKDs1+ioCWUvSJ6ReImoPwuE5KUHqDY+oEZ6OujTAXKIPH
         uwdA3p1eZeW6H9lS2Vz3JFs8PjFSZMy3EvSOgrLMTaVlJFq1e5ZpNCfUn22QjPvHC4kl
         0p/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        fh=nv4hmVG0hTjXjBzcDAuxhpo5E0Z5QxMq5W6HI+Nms5Q=;
        b=SWn1v4oJtDg5tEFr+yTlLiyjZdEJOzMNSM/XtY3fy4bDw2fNYFsNwomWkArR4UplRF
         ZZpXz8V+z4J73SZXYkA3tQ2ljC2zm473Zc+rT5Q7PYX14EIuQEj9C/LGB3tuiOzhaaS2
         o6oO1ZHccJlFFOGHRDvm0R2j+HcUqtm07KK5W+eeioAvZKto+OUxwP9U1766Heev93df
         atVLvOZni8oVyzeEKcIKFeMlBi1JY3jCC5+vFqvvDYLKHw0a8GzK3xwDRrWB6SttDR8/
         2Ejb+m2OjfhbMBQOcuMxVDPK4tq20xWnAjGEySp172y/O7dP6wREQHB1mM9uBdKFfrhm
         R50g==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796153347; x=1796758147; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=e301P9s4Iv6WQhqCqR0wvhLk2zSMZoOjoIAEv8RV2CwpMOOR5QX178zM9BqVGmzzip
         jDzm1sfG7DszG1sq7wL1ejbX0oNKW4ROaxTJl/WurHFFXBhAUMziSMQ8vvxLjZb+nu7s
         xiYr4NGYbFRqGyONoJ9YrE+7vleyC0iGXAeNRIb5cQizATXtB2jOw5c1L2YcjafmVm9R
         SJmF4LynQ6VWyD1ZUKKfXgOV6BAqIJX5xLM2iTm3hucHRSK1Ayn0Q8hiKslRqSE1bEn3
         4qO+PZYNC1xt1Vy6CVxS+LnKbyKZAP2yXIqXbTTev3swo8QrWhD0ouidjxqEuEbDtV7A
         mPDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153347; x=1796758147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/xDY22x6Doe6qo8gFh7IfqqgueR1cYroUFE/zdKOB0=;
        b=yZoq+acgS08zOnv0yy2DvS29VeSJUyQxqpYCVe+8uOYNm4101ohwCPosGSjo40lYfd
         X1fOoYcFQAmIv+kvOcWlpDrPELYgZkejWv1yLKzJQFXG841x1gaP7dB9kwjdnyIMogfn
         W2xq7HEC3huoRABGjON6JRIWWHVWSmcC/urqWO9kbLDRvA0/i2KBolDwFnAE57O7+Fnr
         XTBXkP4MzJqHqKn8odCs1R+eox+tnJiTeX/3ASXIstLHXhcghfs9eILo8IMgUGB6uvJv
         FaB4oGkialhSnlwDfn5Hg3S8VK/lAtDPFjH1rHgdlmU5tD2ccmNK+aIUzFvmoEUJv6Fi
         ImtQ==
X-Forwarded-Encrypted: i=1; AL+hErEF/iOFXECIHihS0AoHUilo4XoB7kmcgHU9EZ0F60eWYlm4ucgAFus5MqmeBcUiMTP6cmz4yXsewIzySnQ=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/iU+2JQ9NAyxRQwjzhQPY92qFgHv7Et0RcF0/81LPstCNEtLAD
	2ARJCVGN0p+ImnacfPx+jKVj7omN331VFk/0AbMXIBcBEGVIMwhXpnrSRzLTlEiGe6F4Z7aM2g6
	G5PeGfDn3BDaq7ZOqXwohJ3lgmsyl+1NSXIUegmiV
X-Gm-Gg: AZFdTZcTTuQcc0km7OGWF5XQAeVQkqDOHYI4rU/6U89fHptWXDLvJJJwj3LeXvo8hxO
	KWWr5hwMdmniceMLIbuF1FATS/LPwwn3oJc6fb8dddwY55BJtiAiU3KyOpgHzUtBhnKVBL5EZT4
	/ZBC+jM+mJl8hSPxQBzKBXBOrgdMW7dOGtiVGPOi5KC32RN/TDceQK8qwFrxxJIcz5GVngGZmMm
	zpXAUOCeJ54iuqxNsAvbGvviuZtDAXTkmLHLrZ4Bck4wIgp76gGk3KGgumlsUAFAomRACQz95X9
	jTbCZXStXAZS6hEjLqO5PIln3Z6hdblxP0hPSuZaaMrZiKJ9dMys17Ny6gV7B1Vh2Xsk7p8E4Y8
	/MTcRxmAq6kh6jyC61Ykoatho4XfKzyFX3xMl6JQsP3/ntl1zY9cIXXQKQvmfj4Q2HWOOj+HmGY
	Q6hukNqQ/qVukmxrc7YhyJzJtgOHA=
X-Received: by 2002:aa7:d841:0:b0:6b5:65ef:440e with SMTP id
 4fb4d7f45d1cf-6ba6edd314dmr633772a12.12.1796153346015; Tue, 01 Dec 2026
 11:29:06 -0800 (PST)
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
References: <20261129202203.1183277-1-surenb@google.com> <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
In-Reply-To: <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 1 Dec 2026 11:28:50 -0800
X-Gm-Features: Aa3M54rUQgmXSqlzzdQy3_By1AolAevrwMKQbYZJlwBZEBAnZOKt3EjOImQmDOc
Message-ID: <CAJuCfpGoBMP_+KyNHmgKWFJnah2_vcE3qAMmoVo3ZGyCcCakwg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: separate the fallback to mmap_lock from VM_FAULT_RETRY
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: akpm@linux-foundation.org, willy@infradead.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, jannh@google.com, 
	ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, 
	ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, 
	muchun.song@linux.dev, osalvador@suse.de, dave.hansen@linux.intel.com, 
	luto@kernel.org, peterz@infradead.org, linux@armlinux.org.uk, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	chenhuacai@kernel.org, kernel@xen0n.name, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, 
	ritesh.list@gmail.com, sshegde@linux.ibm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 3:08=E2=80=AFAM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
>
> On 11/29/26 21:22, Suren Baghdasaryan wrote:
> > VM_FAULT_RETRY is returned from the page fault path for two different
> > reasons.  Usually it means that the fault handler had to drop its lock,
> > typically to wait for something, and the fault has to be handled again.
> > With per-VMA locks it is also returned when the fault can not be handle=
d
> > under the per-VMA lock at all and has to be handled under mmap_lock. Th=
e
> > architecture fault handlers can not tell these two cases apart, so ever=
y
> > VM_FAULT_RETRY from a fault handled under the per-VMA lock results in a
> > retry under mmap_lock.
>
> I think having a separate return value makes sense.
>
> just wondering, whether something like
>
> VM_FAULT_NEED_MM_LOCK
>
> would be clearer while we are at it.

I'm open to suggestions, hence marked it as RFC. To be clear, this is
not urgent or critical. I just wanted to post it early to get some
feedback.
Thanks!

>
> --
> Cheers,
>
> David

