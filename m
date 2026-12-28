Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31774606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 28 Dec 2026 23:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUzFCwg+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jytXX182Vz3bYf;
	Tue, 29 Dec 2026 10:56:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798502188;
	cv=none; b=Lhx16zIgGxwXXsrX8cuXgUybVBnrckI4eIzGHK9Ad9db++HSKgvsQaTsmKlA2RmZFOxR0dFAlsKD8PN30y+bTHPczwoNYi0jEb3Wq9S/tUbNMCVVzaMbgJ1feelBfus35k93+KFQYGl33wsZjJtx700PzZ5x/AGMV02jPoSLLO59LpLxRvJYtI2TWCo0OlPj3mBPkyGqEyngbuN7RYXbn4cWZhSDgDx19gmtYHjY8OGQnRi+PFvNBlUj6Dq7E9sZXQ/reDPw+KyEPwb+FhNtvRf+ltIjvFiZdD/dztJzWuiJ3oKTZ771fdGMg4F9jhRLeO+BSoSxYDlawYE+ja46pw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798502188; c=relaxed/relaxed;
	bh=YAhIUvM6XFTTvflaoqJwfk6/614RbmnowcIHD9Ckra8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=WRspeOH/jMyabr0tYOlAAyeFeU8JjLj/QZ6z2XyZEQwssRN5wileRh9FLkHAaz7R4/pvGo4fRaaDg1DeF+ojCAGKCvc2/r+/hrusy5s+CWc8mnlQxxiBRgLsai1LaOOFGae7uAVqGF+usyeLRFj5zVip3hIbeQAEKuulLc+2Q9wTLckLLQnSpqoNZToK+HBsPxqMcyOSmfKzaJjTMwX8Q2+NQtksiiWUwBhW7hKwe6pcMV7vYRIqfuNmLVV4heAbJ2iNLTGDsjwJONtzuWNKBpL38/aUS5s+nPyq5C1aeRCP1DZXqU673efysqyLnzab9p4jm+/sn6wmBspEEVEasQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUzFCwg+; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUzFCwg+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com [IPv6:2a00:1450:4864:20::32e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jytXV4mkqz30YZ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 10:56:26 +1100 (AEDT)
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso8734185e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 15:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798502181; x=1799106981; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YAhIUvM6XFTTvflaoqJwfk6/614RbmnowcIHD9Ckra8=;
        b=KUzFCwg+oURB68DkIjf3JxUP+vv2DIkOvQ0P8w3VJqpDBEK7XckzSmETEl4EXfWos3
         SQGIyXoSfm++PynM2ls6ywYwnTbFv3RPqoUuQQQMsVaECBdZn145TU8nD7dU8xLWjlXk
         +q9T8f3X3Ou1/A4t+rtnMlEuJ/K2elQqgh8seSWTw520TAt55GX9YIj93DrqDhO7OdJN
         LV33wx38dZLERJzuilsO/Zlk2lrj2ysjb7SqL3o170ZWjgLXunu50Dg2w5grFX2ST/sq
         fbTZSAjet9bhNaTtx+RnVDYSEqbGRi+mmweqAsXeXV0vSV9TN+q9Xh2hZaNhVktjJCM7
         JVGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798502181; x=1799106981;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YAhIUvM6XFTTvflaoqJwfk6/614RbmnowcIHD9Ckra8=;
        b=dgjYhwINLcftIf3fPMbTlR8Ui48Ec2Fpy4UxCjbwoIrOYrRKQwGhUduX3vl0LWiQE+
         9yrjiMRZwBGij6t14lSp1i7JYuE8nE6OUTIOU2yPfF3+5GCYgkp6llPi6rVW136X1zMe
         lM7OUH7zzf6NybNspXTl+JwHHHtCEQFOxkhrqCM4mGzX2PJMPHRZHfZYdJKJhb9mZKbD
         JOTNm+FcyOcKN7ag91hkqtjg9FKqC7WkzU9YyXWpw0v8lijVU9DDydXvz6ZK913M/6VU
         GvYppWSjcASHIONoAoXZZMHlvnALzTwnv8n6Ut6dV7BVloFSmGqV+vQeFIDic2FvV1I3
         GQaA==
X-Forwarded-Encrypted: i=1; AL+hErEuDWMD4K36YYE0BUvQlwkeVWxQDATtrYk1KxGAvwrlhNpOmd85SaIFUqcvMYfvMPI5KoMBz/1fQGhBZIQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEp2i1nyvdsnaVn/fK25JllMIruw0xtNPrIosuXIAF7lHioT4j2
	byN58HvatP1hS7e+EbIMYGTv8WMTNzCvs+4RHGoiTpR59CrmiMKcFS9+
X-Gm-Gg: AZFdTZcjUUF0T8yNrTulMUDlQzdNelXK/voFxdqqY3nn8AgUHNqHk/zQ6zOapBEpgyg
	GkliSt9IjT+QUaoUP0KchYA/XNdYCfQFigcpkTGhy3T08VeHW7ZMrJHxYBJC+wed0YluKJS50eF
	8GqqKU8q7/SQ7ADU04ZqiXAOxchsm3aNbvibOsJj8nF5Ex0PwYKTk0WeZAQY6pTAQ5LFbzMRkWy
	qJxVXspP8s02vrn2nwawL4rNm7Pbf/iGH1espQohb9amd25DnSfaoMktoXKu+UJFoDAxrNTKGiw
	rF8y4q4GdSxpRGQHK2lIuekWM7P25jJ+VgCN/dqsh/PnUw36jsFUF+XtH3vwHzxzIszYmWUNH8f
	Diq7Kyhg0S3Q2sRm/U5L3OXiZOjnobr8sbemiqsVF6JihxcVBZy0TFzcoScfiMoTlk+isvO+yX4
	TxaOiorHbaf+HeMMI9N+ftbIQ1/PnFHJK0G0FMCUsTkJPa73CDiG3JS5BNZdSYm8d7Hgwnhrjq3
	1cInHVWgatzXezuVN+XQBpqM1DbJiaNUsD4KdGe/x/cpG7hE4VkI2UND9oLf5L7PDqnAkVD4UT2
	2wn7m432MnF9UcTkc30nvQEBnyTU75dLiaQk/CA4taizdFADbqQjjZ/0zBpcCGxuks6yW8R/HGn
	rc6OLRO8NOVzfI27JxOD/Ats2L5Pf0GcG65T8mXGxtp8n5YKZM5xkwflt1PUD8I6kaSSAtyj5nr
	ZeHoF5gaFDkaauzrDHoKzLjaAmIj3Ari1mwjuV07Okrq3SjjJM5w36y05GFfAl+3+8cP73Idkfm
	Ws=
X-Received: by 2002:a05:600c:83c8:b0:4bd:c650:f6c4 with SMTP id 5b1f17b1804b1-4bdcf8c6e6bmr347193425e9.14.1798502181132;
        Mon, 28 Dec 2026 15:56:21 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-39a3-4045-ad43-8046.ipv6.o2.cz. [2a00:1028:8388:a84e:39a3:4045:ad43:8046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm753481595e9.4.2026.12.28.15.56.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 15:56:20 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Utku Erol <utkuerol71@gmail.com>
Cc: bpf@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hari Bathini <hbathini@linux.ibm.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Lukas Stockner <lukas@lukasstockner.de>
Subject: Re: [PATCH bpf v2 0/2] bpf, powerpc: Fix two PPC32 JIT miscompilations
Date: Tue, 29 Dec 2026 00:56:19 +0100
Message-ID: <20261228235619.48925-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228231150.734223-1-utkuerol71@gmail.com>
References: <20261228221547.711994-1-utkuerol71@gmail.com> <20261228231150.734223-1-utkuerol71@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 02:11:48AM +0300, Utku Erol wrote:
> The patches were tested under QEMU only, not on
> powerpc32 hardware.

Hi Utku,

I tested both patches on powerpc32 hardware, a Turris 1.1 router with a
P2020 CPU (e500v2) and Linux 6.18.68.

The merging also breaks real programs. The verifier often puts a zero
extension (w0 = w0) behind a 32-bit move, and the JIT then drops the move.
It is the second case in your list. In OpenWrt, the BPF program of unetd
that lowers the MSS of TCP connections does nothing because of it, and
tcp_in_udp_tc writes wrong checksums. With patch 1, both give the same
results as in the interpreter.

The shift_counts test from jit_insns fails without patch 2 and passes with
it. I built it as a small standalone program.

There is also a series by Lukas Stockner that keeps the merging and fixes
it: https://lore.kernel.org/linuxppc-dev/20261201165313.413960-1-lukas@lukasstockner.de/

Tested-by: Josef Schlehofer <pepe.schlehofer@gmail.com>

