Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD72606A326
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 12:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DiZoa1xV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgyH5k0xz2xNC;
	Mon, 07 Dec 2026 23:14:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1336"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796645671;
	cv=none; b=I743yU/Beei/c2iPwSPAxG93UlqOYdZ2aID+laRkLWSJXacBT5+6LVq7lDoBHL+mnBB6IWr5TzaqWG/8sJTMtzY1m0oem3/mSQw+jESejqCJXTnGMnXPwTqWPE4TVI+4kxRRtxpeaZJsVvJ6FvAZmdgW6NASdGQT0Y6oWCzRnDgeNsFYxEvt6SeOB9eAIJXu2d0lOnSHQjBc7yLJccS04l+tqq90uw7sMirmu9RIzs54NpiAipvKIc0EwHfaHwkiUA5wp3GskDbtxG3/K/pKe/ir2fzA54LXNVxxJOBDsQfibrgxWOCbkcPLwSYejrAxCj1BMRLXAOgIWQX/0Wcp+A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796645671; c=relaxed/relaxed;
	bh=qZ+X2jmIowWNMtZSgE9S0q+Z8tzcctOINv/OsoZM51o=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=EGvZ3ef+Mx7nDqdXSPIeNoAxXjM0zyNtJtCnUlO089NzSLOu99m8CZPwTCdF+j6bt0m/mSatQ2Cxoxmg2LpPgILsMXI3RRhIjmCpsIuQ/8fl/2rqUroBRADfQoRbi1JAfg8osgx1YPZWIwapHf2XWOM2EFyQtceBjg1+kyCUBHZH98w2U8gZY4Vb86JuUfTdLNrjknrhjI1jgB5vCOmUWgoOCfmJMviadtD8lni7nbWIoR5RtmVr4ly/GlMMMXr2o/xqDCIdS6XoslOFov0MoA559vgC4UfVBI0JgBkd0OL5gio8JqQ7gIYk/byNmVl3jmEKzefshbJRbB5POS9WTA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DiZoa1xV; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DiZoa1xV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com [IPv6:2607:f8b0:4864:20::1336])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgyH05mmz2xLq
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 23:14:30 +1100 (AEDT)
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-3874cf7625cso4061197eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 04:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645668; x=1797250468; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qZ+X2jmIowWNMtZSgE9S0q+Z8tzcctOINv/OsoZM51o=;
        b=DiZoa1xVtXgNPkovbDBPsb4cNZ1Nnl7E1i/tNc2D5O0JUXv1lWSN0kSBX74kpQJSpF
         zBW7mahWpp+i4ouAhVb0Up+j4swID2f5GXu6vqI9NytsB2ViV/rdqYt0XmEv77MO9ac+
         RO1caOB9ET1rWhs+m+jjcIVoeBuBkV4xYs+h90dY2+4ztat6xzMjBOAfqKm53Etefwr/
         B6YxqTxin5qVVx+K85a5xilcNXtZ/86cV4L5H/azJXy43h0mKMtrVGq1wdACYDjO/Qk4
         Rq1X06LrClUUv9qQbTdSoiceWi/cBmFKBGgkK5WVolSj1yi810Ah/Ka4eIkzMMkB3UM/
         Msng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645668; x=1797250468;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qZ+X2jmIowWNMtZSgE9S0q+Z8tzcctOINv/OsoZM51o=;
        b=qADLkpt6iXU3vaYXvsfFXlojN+XNJN3hIk9O6sxq0sqGMlmd5sW8wVtV5+yxU9/Fxe
         7W901CS+kV8THIxGKbdunQ04yu6czvtOUbPh6xfI7uxkynnU9tTJnWBctbOpBhUxvCgP
         s6zCFKxC1RKQH6PcAlZieiJycsBEaXioUEDDfaKUOLVjTNuVZHMZOTDmMMAm0BNOaI0f
         bYJ0hHKrWKj4+0MirDh0O4H10sju8g2b/HlI++QlJuja37HRrVp/gNgAie9m1DkPedqU
         XJyZBx8oXBmPjkAwC2lSUO+rQb4XYhZmV05+MFMx1BgeHdJSLrj6HU8yqg/LM/czBRlG
         l1qQ==
X-Forwarded-Encrypted: i=1; AL+hErGLv6tHhTB1NH4qnM2P1rx/SAsICKxQiQSOts4LcuHljULYQ1cDu1fK8wigIm1uP9tuGTq2QiwcvBjXah8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHLZ4D1vkDZyiso2BvwdfzWg3qMlWPTLdigzXxPJxPz6Rn3IV7n
	swq/vahCELm7qKkZM3jve0z2+OGGlZsAyWHH8HD+HhHV7NZvvFiJLRCN
X-Gm-Gg: AZFdTZcIYuCKXh/pWYEPGdmfdNEgBfQSQRAHEbtTF8SX1sJxFj5iQzNHSArj1nmYZKU
	5pB2rLMpRw1IW1BTbn8OeDOqk97SXimvLTZSTqwWDSwoOi14jQkO44fbzE+nXHQBfnDAH0OjlWf
	fEktU9fx0mVdYI+mMLrTGodrXEaFZSL4UztJqyOEkzfmfER0/kR0mdzr5m+O0A5y+nVE5F2Obel
	Gfcu4lQfZjl5B/r+0T2B/Hnp4CtF4bThl4zZ8MH3iZvsx7sb1sFaj5psguLAZ1dMvzDOu0s//is
	xtxyYOQp0pUZExAIb+w42U0EW9QNE1Grcyy70MBmqjSFJQGXrgAa7IRifCZI/QX6qYv3WWIm2V4
	dnSg1CufYjb72DCxAJJvDlkfKYlzBQyfAW0eZnr5q0iVcc5r2eeew1IKJxjFTJgQimRxW+mPRCo
	XV8ZhpmiwQFvZCL8WalrYZUOAkowgMVl+zwRXaKqKKsUtAhKJcq5FirzVUSVUfUwayqVfHMthrf
	zsMfKqP6Gtf4PlKiZwfAvUIj/8Jbr8qeS03RxaHAlq7+qnFzDBJgFH38c7YiMjhNI0jJYqn0eo8
	Ex5D1TAZL8o5HjVmWWfbnW55laM=
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38752186620mr11304594eec.22.1796645668118;
        Mon, 07 Dec 2026 04:14:28 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm48051913eec.0.2026.12.07.04.14.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:14:27 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Haoxiang Li <haoxiang_li2024@163.com>, maddy@linux.ibm.com, npiggin@gmail.com, mpe@ellerman.id.au, chleroy@kernel.org, sshegde@linux.ibm.com, hollisb@us.ibm.com, avi@redhat.com, yu.liu@freescale.com
Cc: kvm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Haoxiang Li <haoxiang_li2024@163.com>
Subject: Re: [PATCH] KVM: PPC: Fix a memory leak in kvmppc_e500_init()
In-Reply-To: <20261202091701.9062-1-haoxiang_li2024@163.com>
Date: Mon, 07 Dec 2026 17:43:38 +0530
Message-ID: <zeuhuw3x.ritesh.list@gmail.com>
References: <20261202091701.9062-1-haoxiang_li2024@163.com>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

Haoxiang Li <haoxiang_li2024@163.com> writes:

> kvmppc_booke_init() allocates pages for the Book E exception
> handlers. If the kvm_init() call fails, kvmppc_e500_init()
> returns without freeing those pages. Free the pages on this
> error path.
>
> Fixes: bc8080cbcc88 ("KVM: ppc: E500 core-specific code")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
>  arch/powerpc/kvm/e500.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Nice catch! Looks good to me. Feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


