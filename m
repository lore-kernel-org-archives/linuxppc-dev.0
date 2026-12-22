Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F370606A68F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 04:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyoWt7Ie
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jthdc5MkDz3bTf;
	Tue, 22 Dec 2026 15:16:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797912980;
	cv=none; b=jTAgkeiUMcWYycBGqbMQXgscI8uzGH2HCMTFOT3rDwYbdp1pPu2oOuA3Nr6QIgAlWMv2t/bFT3hXQ13DKfmrZMsta7rA46nyx+yglkIVVbMRG/cpM7t3din4x0wMvG7iE0woCLifcQwXYwhP2iqJ3DL3jBwgjNjhPROHIy27svlhLpuhRjE7+6+mlF8BHfZ138gZdZESn92HimnAUGLe0kC1YF97OCVbbavkAW5W/d/616+RHXSq9VKpB/2cubx4+X/Ku3jpu6xa6z70Z/g58pDnxZ4WzTUsmlBJulmAvTOiaAfYqJER/9uZO16oo6oV2+mg2AIAr8in1FKd9Mfn6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797912980; c=relaxed/relaxed;
	bh=H4sqLZtdJsLzaB2sJJ6ngq+1fpHnGDBmtfVm3NlP+Dw=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=XcrPJr1VlnKOzneIYKiDgqUS9SENerY0dlFfHESl7Y55hZkX4rcVd8N1TOraZNR2PU6/fsg6cZAezJIxXzHENncfwtYITUugZwyBAWlMuGA1hYdnMo17prBU4mCQ10/4eU+v/ewfsVDrnM6qYiyGFmbvZH4wgNDEI4bQGZmTyDYIcJc3+NESYQPM6plJfT8l4HgRlgaoyn6KZvqNd8V1P6sLrhqv+3TpJ97jGGZehwvQT0nOK4rsz3F5397hTq6tBme3IqOQGatHuhsSWBzkVbREH9P0w9eAO8mhhnqqMjMSHO+cpzYcvK+CxYYjfY4D0KbS679TD8HhQu2oW1y3wg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyoWt7Ie; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyoWt7Ie;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42c.google.com (mail-pf1-x42c.google.com [IPv6:2607:f8b0:4864:20::42c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jthdb2DzLz2ybK
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 15:16:18 +1100 (AEDT)
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso476102b3a.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 20:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797912977; x=1798517777; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=H4sqLZtdJsLzaB2sJJ6ngq+1fpHnGDBmtfVm3NlP+Dw=;
        b=UyoWt7IeMi1CUAk4JVusm80SyPknEs7ASOCv/kl8vjDnET3WmKmHX4e34pHqRs8gCd
         wzmQjjdUyYip6ninCVZWp4LFw6/talG+gMfvs4nPs3EdOkHLs+CZ2HLOWzzC/m3XnELF
         c42PQZYTJ3Ns/qBwzhNMe73upJ8cDL0UYW7J+CTv+7lFNjmA3wo1oSrqLZNZ6+JV3eAf
         jwzm6pEYX1v9RWZPFzeVJBzylC1nHsQ6vb+rjulw2noJcDBLiqxpt6OfzIlvyry0Kwpb
         YPTUbV7keLWUiWITN3WXUDIrEI0rob8dHnv9zV+gP2RrlgY5gymuaidvYCFM2oQFmeZ5
         Gcpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912977; x=1798517777;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H4sqLZtdJsLzaB2sJJ6ngq+1fpHnGDBmtfVm3NlP+Dw=;
        b=dgauEMOm4ZHi4ZDgfi/Jd/BKN4fMq3pBVyuKJX/qSGHxDCiIkEpY/SowsujXuhIo/Y
         wxTCTw0w7SEYkQ6FXVJqhim+e3PnF5fgFOSGCnMGhkkqgMG4FW41TL84niXp87MZPvUb
         n7YmQLf6nUxO/SqwtvL5cEJGgoVpmCjEa8ZlKBhBt32vwtI7r1DzRGKK+MmFKNTSy5Uv
         1OCM3taSvJGMWacqSBzPjfiPfvSMANymQbvc8hSSMciNw7Bhe/AjmyYasDyj0ZQARiTw
         Z9ZkPKZ+diApct9VQNv941a+udBA2k3tVJILmCGF1EDVVwROETQO5SDlIAK+lXRWqM2w
         PsHg==
X-Forwarded-Encrypted: i=1; AL+hErFwm2he1I+fjf7+LifEfQdQKABFnhrIzYkEGCDRI+SBLaFfULJVVlx6xUR16MgVlARu1w9aKZI2KrFjiyI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFqkfezyvzV47cYJQVaVh1v8a0GL8rJeQTu13tIlh3CvWeq+nn8
	mWGLygPpQVdttTtRZ43VqJUMnKMqLXRgzWQkbKo8iuEGcqKs0KpxiZxI
X-Gm-Gg: AZFdTZe0FNKf/RWnit3qjjp9GS9Gai6+KucpACfvxChJ+TDxChowN2jUHpLALFtnYl+
	ijYiiNsG1wY+x7Z/7PUclO9FPrdiH8sDLLXN/ycS5tzvpIOV5eTUcI4SVL+4JJJXsyk371AT00C
	uk4kpzfF6Rt7hm2w4RNC57geKmCg7BGFPJgXDw9XOBbqxpZ/PBySkj/IwBOLydvnSMfXQslOhje
	IafxOAce30clO1PCLW8eCQkiId+FoFU6rF6vD/iE04eSbQ7+0ScdU4uDsxHMZ52hpBH+yjIQOOM
	cXowc8CziCsuCmP99E39VayDwLLbBFwLoot++BxxUUMq0eZDkQ951hdQgfo4OcBiQJw9y+UR3/U
	NpvloFsJmXuYzE7TEb/93dbTZacNvWEuRIvrHAky9V4lo0qYVcDL7A0jFlm8xEcE1ZBCY0PpcJE
	3OtUbb+rO9Z5w0WsUrtDh+cLJ7Er+4WIi/wrEgffmQVwNINzTBhnJTEi/A5l262KkmWhtUis1VN
	gEZZRVhzdJLKPz0hkEFU0JQmXlWUAKNXBB6TFmA3gTs/uN8bhj76PAM263H/zBsIXHua9HvL6u7
	qpjVuqBMIAansUHz48+fNh2NR3SYzf0ZdBEVjQlMexaJ6ypNFkqUBu0VxhKJxuSi6wZlog==
X-Received: by 2002:a05:6a00:aa0b:b0:8dc:85e3:abcb with SMTP id d2e1a72fcca58-8f26f675997mr1311473b3a.3.1797912976533;
        Mon, 21 Dec 2026 20:16:16 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm6908891b3a.51.2026.12.21.20.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:16:16 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Erhard Furtner <erhard_f@mailbox.org>, "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>
Cc: linux-kernel@vger.kernel.org
Subject: Re: WARNING: kernel/locking/lockdep.c:4448 at lockdep_hardirqs_on_prepare+0x26c/0x330, CPU#0: swapper/0/0 (v7.4, ppc64)
In-Reply-To: <adee3157-3c1a-4659-bb75-b5cdf6a8afa3@mailbox.org>
Date: Tue, 22 Dec 2026 09:35:47 +0530
Message-ID: <ld5ic63o.ritesh.list@gmail.com>
References: <adee3157-3c1a-4659-bb75-b5cdf6a8afa3@mailbox.org>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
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

Erhard Furtner <erhard_f@mailbox.org> writes:

> Greetings!
>
> Getting this on my Talos II on v7.4 with CONFIG_PROVE_LOCKING=y, 
> DEBUG_LOCKDEP=y:
>
> [...]
> Console: colour dummy device 80x25
> printk: legacy console [tty0] enabled
> ------------[ cut here ]------------
> DEBUG_LOCKS_WARN_ON(lockdep_hardirq_context())
> WARNING: kernel/locking/lockdep.c:4448 at 
> lockdep_hardirqs_on_prepare+0x26c/0x330, CPU#0: swapper/0/0

Thanks Erhard for reporting it. This has been fixed by this commit [1].
Note there were other fixes too in that series. But if you are testing
things, then you may as well try it on latest mainline tree, these
changes have been merged in there too [2].

[1]: https://lore.kernel.org/linuxppc-dev/6a02babe73f316616cf829af3ddbbfc61fb4066a.1795603946.git.ritesh.list@gmail.com/
[2]: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/arch/powerpc?id=2a1d5fadcf6989956f9c4885c3451864cf0db560

-ritesh


