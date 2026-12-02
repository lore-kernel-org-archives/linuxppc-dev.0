Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5370606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 13:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=DrxqxdiZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v+AKyt3R
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfdGh1Mf5z2xlk;
	Thu, 03 Dec 2026 00:03:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796216588;
	cv=none; b=H3vcGSSm7Cz6C5Mz9vSqi9h1oLTIv5K5nqckSpBMbf0ywBGyX+xY76lF9Ttd0n7qqBL/P1PpMN/qyL2A4+obYCrg8E1iiSnGH6dOKvD4JifWiWoiT4ZDrWmNM+Php+zW3AkJnhpB9ZWEtaxmrQtY+f0uoRSDIe2FPYJHnpOyGSXKhie2BTn2miE7kKHiFPMworRkfg94nIHqJGkZZ6+p0ubw2SqnvV0DeRj461l395+o8/JZ8rlQwD9QoWcrZbn64NBSeZtq8nLDyx9MA5lv8RKUp/LFHmRT/+ZYmv9INSkwnYuDpERep+g7UqCQ2XOEh9J3I5feiZlCDQH2NHQbrA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796216588; c=relaxed/relaxed;
	bh=9/IJK9IQi2sMfSUf13p3tXoXfvY7TZQPpcMg/xNGjpI=;
	h=MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type; b=BPI9cyPsm0oar0vjL9kCqafUz5xQSeb/dzU8LCUj2v5BKljCyBQNPz1AKMufEL56UyqUqetVgsTdqs+/eU0B+GhrzWV/+S8cXW0pI2aVSQKIy3Zo848YaSH5IeDrKmus3SvV1dDrcE5eOHDv8pHVMgip7Qhtln42bhmTHOPtsDzuouxCPGjJWmOxi8F3YYcNNv82kzqs0BIl5TGfla6Qt0bQzWyNKsowmqi149JasYvngBAfRjaaNOFNkMHyylCqe1pcFfkm+oMnQN5R1rhujSkdXnvlIC7xxHQfrTl/3i7ouZfygXTes7OZHP+cO+IAGnZiamKCFlaZp0YDvv/dCw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de; dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=DrxqxdiZ; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v+AKyt3R; dkim-atps=neutral; spf=pass (client-ip=103.168.172.142; helo=flow-a7-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org) smtp.mailfrom=arndb.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=DrxqxdiZ;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v+AKyt3R;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arndb.de (client-ip=103.168.172.142; helo=flow-a7-smtp.messagingengine.com; envelope-from=arnd@arndb.de; receiver=lists.ozlabs.org)
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfdGc5WnHz2xf8
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 00:03:04 +1100 (AEDT)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 66A9213801B3
	for <linuxppc-dev@lists.ozlabs.org>; Wed,  2 Dec 2026 08:02:57 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 08:02:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796216560;
	 x=1796223760; bh=9/IJK9IQi2sMfSUf13p3tXoXfvY7TZQPpcMg/xNGjpI=; b=
	DrxqxdiZnilK1FP0mAQBHZGKlgYgweqhQn6Ra/EefmZxyRdArW4QkTEbamBg6VKD
	UtKUn32ryP2c8JW8aZtEYv/VdjV0SZ2X7ysG8XbFnwyIOSUg1CQ/w/fvqIXvlKDG
	SxNmS50JoRWOmTc/X//xoevjUB0s+nlmsMd8EBVUS1BRh7DksT34MRR+sR8KhFAB
	OjcHs8qgMA8THVpwe5nY+o96LvV9z32NI2onpe+/CCozsXlIrzH5zGisnPtDFwCh
	eH3mQBlE//9h6m0q/tnaGtMJ/m69FOmFjaRWjBd3BRaIFACoegSO0SDTggG8o9H/
	8IHZE6xUDIFy7Gsj94HQvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796216560; x=
	1796223760; bh=9/IJK9IQi2sMfSUf13p3tXoXfvY7TZQPpcMg/xNGjpI=; b=v
	+AKyt3RqZPc+f+5l2d4pjV+aiH5hBMHhgmPLtvu231uKIOHg4slOcTNeTkH9FIu8
	b+SM3tmSZnpKt3Ep4BCRxeOoODYdKOL/tz9dfxdAtWB5+Vf1bX7l/CiLvUfNXpjn
	6CVnIUNoMF6OiDEBT8e+6roCpXtg5hzfzUhlRQSN/239TXxOPcpk1f1v0951Vq5Y
	/1KyFZOfUXRjmLvjWYgFnXaN1zupWJJaGu6wBScy79FUMbr9VBooh3uS6rWDbXvE
	4il1mf+aAX8Y4mYXBZyGZj6GsafK+5rw104ilcXA11vszsgm95fz3l4s1tZH/r72
	8gNC/6AOUKArre/K/t3OQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796216560; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
	s=fm3:rsa-sha256:gPPb/kMO7697vJsZKkx6ilOnXl5BBj3TdvlufzPlpIgHIev
	5fgdEDj2Ub8bARJTsTVvXh/NTAnfBDADOE1u5ejGul9bKvFtDoAk5P6V9kfgIAj0
	Exo/cEmg8UMKIiBdOaig9rZ94HFRk7RxzClLrDRjadslcI1OTts3W44cHDrIs5Z0
	nNUGfKJab81XtmcGo6L2iel9USP3mQ6EyikhVBpevnWYnW2P8v3TcfSmAITdqPnO
	Yu9S4H8TlUkl6vTA+sDZp7AdvH4IofWdjxbyPcmEeo+e3yL8tlVPdndF4QLHLs/w
	d0yl7BLbYPG2wU/Q9qzb9Iv1bhzsiIq593XG+VQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jCLoQLoV5MS6Nd4eYahFuc7OtU+ezT8n0HGoIeKAnIw=:m9RlZYhnmQfg6KfBh7/KkP96RGAP/CmkWNXlaOZ6EjA=;
X-ME-Sender: <xms:4xYQayNbckU3AVmBOglDa_82Eq22SZBgsMIktwfVXxPK-32hd8-X2A>
    <xme:4xYQa7wTZYniiV4ke37p6zgE9rzCCsZQhwJR-jE2N8Mo_DIEn1XjPc8dWVPonR0p1
    DKJpRT-JOWxCnU-QvmcqeYpuh2wdLrbsOtnD33U0XYG2F4NEZTPxsQH>
X-ME-Proxy-Cause: dmFkZTE6rcEl3VN3Sh7oFHz0l8U3C7nldpd1EAl+fQ3vs0OZn7tKs5ADtsxPCtsJrlFXh/
    uu4YQR2I3vxboxosuASTQ5Sug04uc+2lxedqCMkivctIYEPbBQaP26vEeqyM3Tic5/XG0t
    ouS5XAsMwdK/36nUgnpCVKwcfmNhcBndwdjFB/9WDLI04KjTn1C5fo/m/I9u921w2phGpv
    4IYJcttnPR6X27UrGVFlwU9gyhiAAy0bjZZhwNdydjt3Dt/NuP5r23oTuTxVEPUP4yo/Y0
    EMUKs1HTGxa4ucSaOoliX52Bn2+q/+1j9X4wSO/slHZZAcIuDbBI1qf3Mn43KrbFZvL+BS
    AuYKT1xYeDoFrMDVNnRqvSLu8z420/g+DCcKHTWtqeJ8vJqmJdGZrD8D9Q94KYIJLnJEYN
    N9J2CaSsqygg6dqBCzk66T+Y9dmV2J6iGuuoICYDKvJvxho0VCw+Z2hcfV835Icm0iHH7Q
    bmXRbPcd11OhX0HoNR8Res4r37BCLXX0Xx8cDNjskSu6iR1afQp0Gdz3zZZZMKH+PgAdzE
    gvrOxzVydVfhPtEPeYV/z22CVU7DwvQzJ0a4DZr5OqRGh6VuEkyrKMboOb6B15Y4HKPQno
    EstLGJbYQf/WDvXdj6WHU+tvcfaejaoC+SLCWs7nBeB0vE32kiqXBn88An8A
X-ME-Proxy: <xmx:6RYQa74YB1TC9NXATHassoP3YYdLIqfwjnqCQUWulOX8aqlvAiBpiA>
    <xmx:6RYQa_Js3JFpdskpGlRWBgeXH81_r1oa7gL2hmpo8j2WwyHOrsKQEg>
    <xmx:6RYQa7nGnA65yvnoVQ3P8TCoEsDNJvXNrhaF9wuNXEGCM6MxnU89tA>
    <xmx:6RYQa9X8a0EtcfSq7_zzHC3ypStKPYXixrH2xoqvLRDeq7K2os4mvg>
    <xmx:8BYQa4pLYL7V_axr4ux7uPhIWYaPTYAOpHt51ncqIaerSt0lLAYxmYQc>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E664732A0099; Wed,  2 Dec 2026 08:02:26 -0500 (EST)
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
X-ThreadId: Aosl1Dtb0UaR
Date: Wed, 02 Dec 2026 14:01:46 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>,
 "James Houghton" <jthoughton@google.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Sean Christopherson" <seanjc@google.com>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>,
 "Jens Axboe" <axboe@kernel.dk>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Chris Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>,
 "Dinh Nguyen" <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 "David Sterba" <dsterba@suse.com>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Message-Id: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-7-jthoughton@google.com>
 <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in tracing
 helpers
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
>> +	/*
>> +	 * Tracing programs may run in any context, including kernel threads
>> +	 * and exiting tasks, which have no user memory to read. That's not a
>> +	 * kernel bug, so fail before the user copy helpers warn about it.
>> +	 */
>> +	if (unlikely(!current->mm))
>> +		ret = -EFAULT;
>> +	else
>> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);
>
> The nofault helpers exist for callers that run in any context.
> v1 had the check inside the helpers. That was the right place.
> Nack to v2.

Looking through it all again, I agree with this now, as it simplifies
the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
silently fail on !current->mm, a couple of patches in this series
are no longer needed, and James has checked the remaining users
for correctness.

     Arnd

