Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FE5606A320
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMSQpSTa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfFrs5DTmz3fRD;
	Wed, 02 Dec 2026 09:27:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::433"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796164077;
	cv=none; b=Hzo2KTOvdPxA213cL7OMHeJDrRkMd8yA3ikRqYY7kkEqV5CpLXLrFWc0AP8M6amqTfcMNOWxyaq8HS5jOGORebCGPaDgjhdgG2AGyIsTouR7C0MIJEHBIWGansKqYjO8wypThuhtROXC7LgdgmpznWknuao68cAA4sKh5PCSXr3DIfHRVzpf6drQO+tAUxkrDQHcTDeLIe58f2MnQ3MgBCvBUsbR2Eh6GKu2b+K75WSUDlWm6TKuhSO+yex6okld2ROL/EnOIei9I0LrVljWUuwsR9qgteTBtEpCPGmES9pBBoMSDAec5wNOklYYvTRGI//o/0DqNLqM9X6CZtIiBg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796164077; c=relaxed/relaxed;
	bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=BR6fRBO04Z9q9MCR2d9SWcwcfmuZMOQj0IJzDKWX4lJBxZs8RtR26Sf41hLvEnsZFzGPQ5EgzkJpRDMqT6HxiytXprvgbgLoXquKTKSmCNCXp77D+N8+hAFVAGyv8qbFBCJRK5t1dvhed/hR+uq90EcA1q7bsqlP4aFbpvwfzK8guYq51GzGwPdVuMT2LzSdY/5YEKh/R2sTk7lIimEz3KMFnD21eTZdthUYKlXCukn8JhP443RWV/saHiqyTWQdUceFYT0oZYf0izGY92ZvTT4Udqqf1v/DFUzpz+nRow6+egu5iqdCW3VaaY8QudKubjjZ3fomC57OwqWsZTs/TQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMSQpSTa; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMSQpSTa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com [IPv6:2a00:1450:4864:20::433])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfFrr4V7cz3fR1
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 09:27:55 +1100 (AEDT)
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10353179f8f.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 14:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164072; x=1796768872; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=bMSQpSTa+fHIOdrg5ZzbaW3R9NOV8uHKLHU5Nz6uKF8Iz1HipMq9+jfLDYxUTld1mU
         3ylNPg/4IdLvF9VOASnfV/EgFh9LP/igdUjnosZty1Ex8qTXQlaVb388NJnXtnJHwOAt
         Pzs0AdXFe4s3BHK3EQ0Y5nFbeRAS7hMn+BQ5fLhG99/xAa7evQVq+oZl5sz4AfxU/WfV
         bfIALlmkGi8GGREXv5R0/Jv0+++GEGZV8wdLr+WaVP1NURsA9CeYpHgKxd08CahxqGqu
         19ID8SzJwC+yMmlbD3jtNSNwJ38GNfAJPGpg4BXxemWccx/T4Oppm/wcBEq6JRxpO2MI
         6rVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164072; x=1796768872;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=T6q0llNXXdR2i70Bi4ZTZt+rdK132760r1dxYj3GmNxxB5SdmE7bRJyelRjb9J8pH5
         4/0n5REs4Bl4RNUxg3jIjq/Gy+bzR7ZayCS2QIaP4qN3O+d3H5i4aH8ZWZrDT+BxXZy4
         HERPc5Woohqe2zMMEqKF8r8KkmLziPrHjgUngs+rU1/E4hvArZvQYJtIsGi452+vn+6w
         TXEQUkMKb+pLaRCv+c1NRCww+qJDWKmAvGvowYkhZmXupZfLxXd3rW+czpj13qWQZ50g
         tVwnNcCGjT2f9KNcqHW/+WwwKnGn9gJwjQW6Oen+q2jrABOKdsKH4AQybx4LsB5J8twC
         8qDA==
X-Forwarded-Encrypted: i=1; AL+hErHBwtsjiyejFm3fXmAlO3lrOMce6IQ+hJ7OSjUZP/1CtEIdWpB5TbV1C1Y4fDPw+2qbZm+kebKJOF5yNX0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+jrKMF+fY4PjagwrsEeJWZx0DPrbUmGZwm/4JafQgOaB/mCn6M
	ltNBGzotrmBTjGL6mDF83AS0jiq2sPCHYukLuzQ7h1bAX/fjkGOAE8yg
X-Gm-Gg: AZFdTZc5911KvmE9ys/x0rsbFYACHIMgmY0Cig11JyFwgjS6Urzutr253H7g9nxsWnQ
	YkPJpv4bxuiPdFjA7SplG10sNjheLkgDErp9+CWIh983RNjSaOTmS2RZ6JMWsI32uG3cqmnjBil
	6q0Nm4L0bYWgZ+oftBsAACZuMJUqxVkdpo63JyCz9uv1CxDOELTYRcoPZFdfVxnM5H4QoluUg01
	CiJXJeQMODNiTXVHey4cDLE3IVV9R+EBVQbiVZ26hWeHgQ8I1P7k1YWe9TUqPL3fla4FhxsvAUL
	8sN8a3DRv56SDntfUuwIZi+SVCMqpywXmIdWjT2+yXjN8Hh27dqEtR2jN2euwKWD38BK8Ne6KDW
	raT3ddNbPGE9Hf5qxmjRh3QgWWaCO67uDrjQ9/DluO9Hdvk9jW4jhAoiV67lDsJhIEB7OomJUvZ
	iagj7nqWZ8ysQSFwDKEkuyVNCT6x4GhEhReYFGnvrvRPW9gEKyI3GhkOavu1cXkKPdDUm3Fgh1d
	xgMvqLWF20DUASmugHQKMfHdNu+ZywX3UFzpRzrNppUn5PluLM0D289SYUznd0SSDAe4fcEo3aI
	nOCElLRYzusuuRColWeub7Kg6FpAdzPCNcPVuPs9CiROEq/c8lTWYy2H63OI/7y6
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr80962224f8f.6.1796164072148;
        Tue, 01 Dec 2026 14:27:52 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm80687526f8f.59.2026.12.01.14.27.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:27:51 -0800 (PST)
Date: Tue, 1 Dec 2026 22:27:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, rostedt@goodmis.org, mhiramat@kernel.org,
 mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
 frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201222750.5f97992a@pumpkin>
In-Reply-To: <c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201111333.2bc36726@pumpkin>
	<c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 23:03:55 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 01/12/2026 =C3=A0 12:13, David Laight a =C3=A9crit=C2=A0:
> > On Mon, 30 Nov 2026 20:21:39 -0800
> > Song Liu <song@kernel.org> wrote:
> >  =20
> >> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> >> functions"), every function marked inline is also notrace. When the
> >> compiler does not inline such a function, the out-of-line copy cannot
> >> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> >> be livepatched. =20
> >=20
> > That seems entirely reasonable to me.
> > Anything marked inline is really expected to be inlined (even if the
> > compiler decides otherwise). =20
>=20
> Obviously not, see commit 60a3cdd06394 ("x86: add optimized inlining")

That is just because some things are marked inline that really shouldn't be.
And they are still marked inline, and the code author probably expected them
to be inlined, that patch just lets the compiler not inline them.
It has also forced a lot of other code be marked always_inline=20
I remember the sheer amount of object code that some large (too large)
nested #defines generated on the SYSV kernel - inlined bloat isn't new.

David

>=20
> Christophe


