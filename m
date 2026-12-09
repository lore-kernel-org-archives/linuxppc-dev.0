Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CBA1606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 21:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnBIjeBm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl8mY43Ssz2xqv;
	Thu, 10 Dec 2026 08:56:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796845740;
	cv=none; b=nfQkwRQ9h41lnh7802Kxhmoun3PQzkvvOJpZym/rbJfM3TDvliT6bvcF5Hlc9SFkULFDjxnaJwgyH1ZuBYKRnhk5/6eYybp8gIqAj6amO3vLQdpyDHV8b3bFBfbh97KATn8M03sRDPayyfxvtwqbrg2hirrXPgDBy0uJmd9uspxxVmQZucM8i8GVy0QueeuX14KYzSkdyDC/hF9Z/rCAdTDd457vaP6YfU4Q16YkqkcbsxPK9PokgS1QlDMtw2dXTEIRQXHHUDmKavE9GXFU+7lBtPN4SDzdpw8dNgyiuWWoToOeduKwUqHMjPItNyDpjGDjEYF1t547NJzvXwcyoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796845740; c=relaxed/relaxed;
	bh=kRHBpridDqvsGXAO92xMmDaSkWVNMFdMPmVYpurV0ps=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:Subject:Content-Type; b=A8VHTLnlPhgrw/TIL/z40yqLwK1FYP6Bu0jNG5zcYCVtCgE+FBbUHBA1T7ZzFv7zO4nLO4BtdP637hUGb3HI2/clCYYL4CCP3jGOOuJHIeCsoBouGk/kEV4s+KVuQBDvMMuRUwI88RaSw8xKrNmkVoUIu40yUIxBV9piOAQxtC79p1wt5/FgcJRSfd0ZwCsHDKZapFdAMBm4MMODy1eOkR1Z65Nxu8QKAGIlvTI3bcL2upaTP2P5nW2Ti7t7ujUKC5qHuFn/DCqqEXTAokq0unG87oNBJYHeTdUd/u6iDip+gV1enX6fL3QMKmrc2lomjEh7cGnJV8VSJrRo/XfqLw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnBIjeBm; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mason@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnBIjeBm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=mason@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl5xl2wMmz2xsW
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 06:48:59 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 626B46133D;
	Wed,  9 Dec 2026 19:48:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E3F71F00936;
	Wed,  9 Dec 2026 19:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845736;
	bh=kRHBpridDqvsGXAO92xMmDaSkWVNMFdMPmVYpurV0ps=;
	h=Date:From:To:Cc:Subject;
	b=UnBIjeBmrZ2aI1DJ4zySk22dKvDEjd87JG5MQG+6eA0QzC3sckShv+EMK/4nunpBs
	 KG7wO/8SKZWll7xduwVQouPdxrCa3gm9jZHuK/NcIN2puiAZWsdkO8OnGpB/oloPAy
	 XCknu5rxorWeQHXEGohRsbDg2DN0LFcb5pnlT0+ZmxwKkgoQgEQpTxkmQUWJycVhA9
	 PZ4x7fT/8z3vWP+UdmEPuTfETkfES6VRIV0fA/qydzzdpTb2I0baoi6BlpwIrAwQIm
	 c25hk8Bd1Mrcm1Wzjs9RiSVnykvugfqyz5YZexCmt/jiPClkyKMbeIik0pXRB0uKKI
	 9Rg5Oslceluvw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id B2434780043;
	Wed,  9 Dec 2026 14:48:54 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 14:48:54 -0500
X-ME-Sender: <xms:prAZayVjsQ806KVolyPNE8drZaeRLUCCK2Bm4uch7-kSgEqXanV55g>
    <xme:prAZa5ZIRWWx5l5_FCy4-IBq4Y1ShLgLTMQECOloJ7_X_TwfetiDhLAxUdO15cb72
    f76KoDobTlC6Udurvdsn3YewK9F2jA5BI2yba32fU-oNppdYsnCJsg->
X-ME-Proxy-Cause: dmFkZTGs8avcy8FFjVI0dhehxzqd6u+kQlWXlWJ8NoF+2hvW23fSHgmCF72RWI0ZoJaFkD
    IK041/5sMNoSidHkaAc8KBuq4nUHmD4SnaCRwsA24UGNALdKtYLTpZOJ7NMf1g4Eqe1W5f
    xsY9OWGZtFEj+tAo0gNib6FbXvDTbice5SSeBQ+6IvP5iKIvKi3eCo2MlT4d8l5s1RKlWy
    GW9NsA26Y9l+23Hytuw+dGkGIQ5d2bxCsqqylmkHNCNbp392JoV0S/S5OCYTa1MkuV7Vsb
    IDue3LQ2zEuIIFuuzQONqIa4Dvi8LkkE3kAg6IWW23QbBAXbusX1CK9kRLGwJ2fdbOP/Wt
    qNZNaFx8aeVm78ejDWno50EO5fahyHcTVUYNPPc6KeUoeWnmggreoG9G9WOIz/DHM7Ovfc
    exiGXxkMQQ7nZ7ozuX9SkQXhyknraihSb4L9YGWchUgNB6J5VYQJwsYn/UVhkGKRPbvTvp
    753F9jmwLMr36EZPsr2SI/v8R/ydxjWQO9KTi27HJp/JdVyhwEqncPO/vmBoPHo33KaSqA
    dX6EVxH3RaVNwKIiUCJCBHZYZSws6G3+elkmrg/WlVZdrtBg2a9GHvuicFmAu15UPHaKOd
    P1aHJAeMHlHWFqxyt8n9Gh/5qJDCFrtn6gxHOkHBPp16Mr6KW9tsLQbRUyZg
X-ME-Proxy: <xmx:prAZax4hEH_48a4PgcrQu4HaZgnFId1YlXm1J36MabvkKo2m3xDH_w>
    <xmx:prAZa0-dAWjosZjUYTvbUvmkDHv0djDdUin0Mr1VO9fiZGIpaEhEfg>
    <xmx:prAZa7tVYsO1LYiJsGDiP1Who3KgFSJRHXcDyJp1rAAx-iEYz0YNRg>
    <xmx:prAZayQa7-tmRPhvvE37XLS0Owh_aC_ZiMzYI7SWYfT9_95zyXC0SA>
    <xmx:prAZaw2P7Lyc73qpKpNgsyuKW01pPX2mG15twkIemKXX4RAdqn0hphsw>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 69BC9F60088; Wed,  9 Dec 2026 14:48:54 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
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
X-ThreadId: ARGbHQpDctHN
Date: Wed, 09 Dec 2026 14:48:34 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, jolsa@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, catalin.marinas@arm.com, will@kernel.org,
 mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name,
 maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
 borntraeger@linux.ibm.com, svens@linux.ibm.com, tglx@kernel.org,
 mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
 hpa@zytor.com, arnd@arndb.de, linux-arm-kernel@lists.infradead.org,
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-arch@vger.kernel.org
Message-Id: <20261208213303.15984-1-mason@kernel.org>
Subject: [PATCH v3 0/2] fprobe: Use unique IDs to tell fprobes apart
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

This is v3 of the AI generated fix for fprobe_return(), which can call the wrong
fprobe's exit_handler, or a NULL pointer.

- Patch 1: the fix.
- Patch 2: removes asm/fprobe.h, because nothing uses it now.

AI generated tests reproduce the bug, and it's gone with patch 1.

Changes since v2:

- Patch 1: use one 64-bit header on all architectures.  On 32-bit, IDs never
  repeat any more, and no time that another tracer left looks like a header
  (Sashiko).
- Patch 1: leave fprobe_registered() as it is.  In v2, it searched the whole
  fprobe_table (Sashiko).
- Patch 2: new (Sashiko).

Changes since v1:

- Patch 1: give each registration a new ID.

v2: https://lore.kernel.org/all/20261207202447.15984-1-mason@kernel.org/
v1: https://lore.kernel.org/all/20261207012423.15984-1-mason@kernel.org/

This is on top of v7.4-rc6.

Chris Mason (2):
  fprobe: Use unique IDs to tell fprobes apart
  fprobe: Remove asm/fprobe.h

 arch/arm64/include/asm/Kbuild       |   1 -
 arch/loongarch/include/asm/fprobe.h |  12 ---
 arch/powerpc/include/asm/fprobe.h   |  12 ---
 arch/riscv/include/asm/Kbuild       |   1 -
 arch/s390/include/asm/fprobe.h      |  10 ---
 arch/x86/include/asm/Kbuild         |   1 -
 include/asm-generic/fprobe.h        |  46 -----------
 include/linux/fprobe.h              |   4 +
 kernel/trace/fprobe.c               | 116 +++++++++++-----------------
 9 files changed, 51 insertions(+), 152 deletions(-)
 delete mode 100644 arch/loongarch/include/asm/fprobe.h
 delete mode 100644 arch/powerpc/include/asm/fprobe.h
 delete mode 100644 arch/s390/include/asm/fprobe.h
 delete mode 100644 include/asm-generic/fprobe.h


base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634

