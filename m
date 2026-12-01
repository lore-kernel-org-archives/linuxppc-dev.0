Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B493C606A33F
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 11:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MDAL3Nv2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdytr3QFMz3cWy;
	Tue, 01 Dec 2026 22:13:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::430"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796123620;
	cv=none; b=gYZ9Z6wn+ifeVFx5CIQh9FouCFcMn55IT0bgCQbnIL5iLqwag9Z4m7mgFMtV5+NTgRJTbAm6NzN99GAgU1khJ9EHzpUyM0DT6uRpVFOInFCc647v6Bd7ezYSXm1y51fYlJ8r48zLAXm6z6wgM/xNmEgBUi4p9GIbN19vzSn3xrku8zdTH/7T/2H0ooWWBsP/7sSjv04pbQK+LgpxbRsxIOpm2AKh+3Q0XhwwzxnzuE4Jzgc+jlXhZXr9JDf+zzrCU1hHLazuDu1TwCqtXXc5UalTIrXweWl4vkbrz3JLYghpi5NztHH6OdCEBhQMUCoTUZBOaRGJEzL90r+fkPLofA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796123620; c=relaxed/relaxed;
	bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=j4LFIcn5S+k23BqA5Vgm5AWRgW9P7Bh0O7USnkbmacuLpNsgTYl+VNwm8rP6qtFwM74ofk1nAMa/sdL9jh8+ZIharZVS2XivPobJ6G+b3lSvNhWKBUnkAH+4YbHzAAAO2LpUt8vTxgsfiA59qvPkY/vA7fI6CDn8tT5x9DePg8Rh8tsgdBeMMTIuvwo1OkAnhmTHd3fWteS7Z9DWi4y6WjbzJVnlAF3xApTBqRW3TF5EBk0KsJU1sSN3Sm44V/eazSX10PRzev1Cli9OvAr//VyptL0i2/e2ZJBma5F0uQbNb7uEdesrXpo2v9OVSJ4DWs58cJQVOdWJ3GA1ciCYcQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MDAL3Nv2; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MDAL3Nv2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com [IPv6:2a00:1450:4864:20::430])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdytq0qQqz3cVK
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 22:13:38 +1100 (AEDT)
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so10593512f8f.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 03:13:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123615; x=1796728415; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=MDAL3Nv2JOcDvcsppWt2Bcx1Z9uq4D4XcTAru1RXzaSzGuv+EV506hqC3cmH/3XX3T
         Vxx3M4XS+9PkxFGhGNFwXwANOK69blrsDXnuGpIv2TifPqxrcjKUv/sKOrgrS50JGCsJ
         qbAmCvtseJKyRO8B5AGmO7OErqwr3oMycKjF3XXRQ/JxGK71uSW9P6JD9ariBEaBfHIv
         lRfgIYkGaM4cXHtZg9cv2h3+CeDTbmPRgn2tbYR9Nkq5gHyS0MWqolnA7mrsnJqi+Mnu
         5hU84xRH+o8pNHMrfazC7xe0o4giT2TFWEjI2a0LqIVv1QeOMGxjrI8Dkw4v1HxBfMGU
         1EPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123615; x=1796728415;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=ykhbKjrdeTQs6qFeV4eAy11oEx0tn1tkhiqcw+edYpYzRg2ySuE3z6HXhZsaW6cJXp
         G5dx+4XODYZY6m8GkG6XAjihPbsxKj+G9BEHqsMmq6htMpCrWJFV4IZL2XmbwbTfRlU5
         TpJGBQTQB3TtvD5RPTP2KX2j8rqs3Tg4aBdJz09b5dqfXgYAiZg+EGOuM+1g3Yn33Izg
         C2hFXFvFSpGMHFJXRJbsQxiRGca4KX+ChtLIMJK3AQpd8TumtPKqwXHpYWpihFYR/7pZ
         T49A4SoVUZaNx+wG5Itf9QkQpC+2Q1V0k5H61dRdBAIZshtOCe+p8FKhRgqScqcrUDB0
         xKyw==
X-Forwarded-Encrypted: i=1; AL+hErGFx+C2J7sgcb4CfqlNCHEE1pr9RI/8nl0wwNoJ3MeDeXeGEUIrDy9Mg15/bl9Kd6t1Wccgxf1sMJDsYb4=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+1qWML6b+aeixdPp1d0qvxe3nbHMq/OhcRB6SxRONTPNW9DuSt
	h2bYQJay7PAzwqhxtjoj21wEeahcnRdeauZ1+AbncQ4RwzdUduiQlBid
X-Gm-Gg: AZFdTZeJZ3lUhP5IRpw1tHRhtyD9gnQi6DfBSs4K6AtgnnMX4hcYfF5U6bb8nmuP//n
	6t2LsHSd0Q7qghmCtd60ZaQmdiDNxf1++Q0TbVxbTGAUiZpS0atcWP6DGXW31KpnHP4dD4a9pf4
	TfPloqsz/aCgcvJgD9af2JIHAkpRW6RTdY/35Oe3W0x3rcGWz0c8up7jISEg0ldWKE44h72cp1x
	btwnV3QclIbRyfj62XBt23sHulHzMAEC7FJTBXrhFhixG8yINNoCVpbLbApo/9Yzl/HJYmMS61X
	Zm8v6NiRNzDrCWAUn+iuG4lzjx2x7fQgGtYHumFUaORziiHtNS/jw8fgUepl4tACyEo66vD8ChH
	aC2JNZIzXUSPr6n0UjxWcVTCnwI/OuuF6MQ+HLj5LZQJT8K3tH/1EG2OlkbXHi5AufmH7IkCeN5
	TUeYPwj/MIvBIi6UCSjAU1DGdneMMFHQjwlttBryk1J3HReyXwIpFo2OgP2FgvWeMZ28YBrxP0X
	gsuVr5ICAKascxawo9iTNHDtpciKyEErKi3BizpBvE2B/VivKiVKE6KlNL4M00yJyFIis7Kcjkm
	1JqcGr95GrSDSlA9L8SXOG0zlnsE/1TCewwtJet2iiBr6QDG707vBOU5EzJAgJne
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr666940575e9.11.1796123615226;
        Tue, 01 Dec 2026 03:13:35 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1584104195e9.14.2026.12.01.03.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:13:34 -0800 (PST)
Date: Tue, 1 Dec 2026 11:13:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201111333.2bc36726@pumpkin>
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 20:21:39 -0800
Song Liu <song@kernel.org> wrote:

> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> functions"), every function marked inline is also notrace. When the
> compiler does not inline such a function, the out-of-line copy cannot
> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> be livepatched. 

That seems entirely reasonable to me.
Anything marked inline is really expected to be inlined (even if the
compiler decides otherwise).

David

