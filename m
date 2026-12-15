Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BDF606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 13:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=hn32VENW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpddf0LJ2z3c2h;
	Wed, 16 Dec 2026 00:47:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797342437;
	cv=none; b=mi2rh3kOLXB8eyVzmtv2z/uyy/DX9KoQbn893RU490xyB/Na7iCXqE+2vfazX/MkOhqA+z/UZSMIUev+CWoH98Oex5SPTHIoT9JZOkMMW6L6x7IgRz4jJszDglQkZsYKZQ9f69bD4iMGcxVFD2+XyPcn5N1xXzIl0bnjuowBTJXhYi4ucljWQOZKvfTiMCEwVpEHw/Uv1f7rI3365ZAUh/nkiVab8FlT+jTSkUHawRJE20QSIDwNvJjox1pnc1f7rkfg8jXY8JLACaIHl/9Pmx2OdWeftOd1xV0gACNXysNTO2tMfpy6Chjv0Zzg7vFFDUlXqLFxEW71IMD7mDkPXw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797342437; c=relaxed/relaxed;
	bh=BomARGDrlmQT2zoFkSmFvDXJEU8WCm8C9eiDNXKz/pE=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=WloxGxz5BIgLuFJnevUd/D6MG5+74TUNPtaqsJdPLJeTRZugL9njub2RQWT1fGa53wR8dDyd54wzIpvMKZ9Yeqfg98/omb/b9ooHldR+kZc8ruQr96s9lkGHcd0mQBd0x5XAkIg/zUbZypr7ebS0GhbGwU2AbEAak8QhfW5ph+kinKVzm92wuPViCCjzD2MKgnWzL5ozIBmB85FFxVfBEQh8yLTrMw6Bn+JLC6QQOsOcP/bIZ5g6y2L/jVEuDsXJIizd9rE3rYY4Zsq3bKDyrO757lqjoz9M13/mhgV8tHjr5kezjvZ6YMZsR44hSvepnaJEPpurnGIEC3dAbQLy2g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=goodmis.org; dkim=pass (1024-bit key; unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=hn32VENW; dkim-atps=neutral; spf=pass (client-ip=216.40.44.15; helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org; receiver=lists.ozlabs.org) smtp.mailfrom=goodmis.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=hn32VENW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=goodmis.org (client-ip=216.40.44.15; helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org; receiver=lists.ozlabs.org)
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpddc1Wwkz3c1S
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 00:47:14 +1100 (AEDT)
Received: from omf07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0F8CEA0509;
	Tue, 15 Dec 2026 13:47:06 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf07.hostedemail.com (Postfix) with ESMTPA id 182612002C;
	Tue, 15 Dec 2026 13:46:44 +0000 (UTC)
Date: Tue, 15 Dec 2026 08:46:34 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, live-patching@vger.kernel.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, x86@kernel.org, Juergen Gross <jgross@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 bpf@vger.kernel.org, "Paul E. McKenney" <paulmck@kernel.org>, Frederic
 Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, Tejun Heo
 <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon
 <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, linux-arm-kernel@lists.infradead.org, Madhavan
 Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>,
 Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>,
 linuxppc-dev@lists.ozlabs.org, Huacai Chen <chenhuacai@kernel.org>, WANG
 Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, Russell King
 <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>,
 Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, Arnd Bergmann
 <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org,
 Michal Simek <monstr@monstr.eu>, "James E.J. Bottomley"
 <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>,
 linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, Chris Zankel
 <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, David Hildenbrand
 <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, Anup
 Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
Message-ID: <20261215084634.72e03a5d@gandalf.local.home>
In-Reply-To: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
References: <20261208212023.2149318-1-song@kernel.org>
	<CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
	<CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
	<20261214152708.56270e66@gandalf.local.home>
	<CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 182612002C
X-Stat-Signature: hr4z4ggww7iwm1gk7abgkbs9f53djetg
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+dD8LtTf6w544TSj60CmBDMBOPis8nvI0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=BomARGDrlmQT2zoFkSmFvDXJEU8WCm8C9eiDNXKz/pE=; b=hn32VENWBm/pzGoCbuY6PL9OOcH4fgMwqWkEd619wNSUEVg3020PCykOekICiaRRGxjhCKr6a9JhmzzcEVA7RxJNzTPoj/RjSivA5ZrxLwFvGBKfahpsSRYVWXtLuVKXS7jE652qsrNLSMGzaxGDzAkLv65tkYXkb4jzU1BmywY=
X-HE-Tag: 1797342403-460724
X-HE-Meta: U2FsdGVkX19lPUTV0hT2Hap/LXNavZ+oFeCjHrNW9XratZTy9luN24Cziywxt+CgE3gRijOmwhy6WwO9pDbhTm+k6FrBEiF7d22E+ihqUbuNKZ7+rogjUoJI+Du21hXUbsWHJkK8vu6uVNKIUxqxH60kW5va7sGVZzI4fHKQD+LTPV8qgS/PF4oKuj3qGG4pw2SRw1UxaAG2nKiUXHoQjgbNHKD1CpOaDETjkydbwo4i7an+uIw2Y1BY1wMvPUzhl1cJUfiRBvsHRIVkkRA82NQGz/jW0Z0IaZpArPhy/wRrle4ZMcqv9bKfDohcc0mzx2RuHRLRrH4JtZJho9uzEPOPuYOIOOssrr2tBrMX8IcwngCw13WPDQ==
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 16:51:24 -0800
Song Liu <song@kernel.org> wrote:

> Some patches (17, 19, etc.) in this set apply s/inline/__always_inline/ for the
> tracing subsystem. Shall we apply them to 7.5?

I'll take pick them up.

Thanks,

-- Steve

