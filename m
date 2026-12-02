Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63912606A325
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=k8buvFrt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfkrD0z88z3bm4;
	Thu, 03 Dec 2026 04:14:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796231644;
	cv=none; b=b90He0XONL1EjEu+ck8geb7CQOUdNHJcPKTxvWZE+//B1BNkrqi2z7nnhT1zuknCng9AanPly97TcTMU+xZIGIwX6B9u/gIf4OrYkIfp2Pd11ew4Io1mplzeCN6mUFmC3kq6q4lHr9T94BRfjvqCE6mb049tBqkX/C701TrqRD8Lpepk4skQE+3y5KybEGU8Y8H+XvzHdG0Jcdk1kegZtrcWh9B1qFMr0vIqb3CeTQ9ucS//FFrR0psm34crYeZrvuV2bxEK3SMYAHYH7BqC19eNDH+sgt0if2XN5SNOwRUEGEr6Q7xjzgDs14TcXKy1XNO9byOgqgA8xImnflZBlA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796231644; c=relaxed/relaxed;
	bh=nlbRbNt73ukcS2aBfn0xu4L3eqQRRn5XiDrfzRjFWnc=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=ER28ElTcpyiOAZY7vE+08pfirnIx9JBSA7VBk/CiA4CcANcRLqRvXOQCn63+0NK5RUOHU4mQwjekW3OR2osZjSM74hf61bsYfiZXVpTJNUZLvbita4sfvUYvRggbHTBJZYMIqsjOyaESDyfQG3isicPn4/ei5aCAx54tHRuIQegDUOu6ph0cd2qNvGmqMmAvGQsqUjmqwsdldd0vjJ/x+488ch8P7t/uqCSkw9ORLMVDp+mpX3Thz9yV+d6ZKkYd3B8/xLnotW/E1a8TZV3eVJKeain3ywBQMJvC9jd6QVFoaCbVyZg3zZX8Pn84arMXR8cSNfNvJ5M88AOpYPAM9g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=goodmis.org; dkim=pass (1024-bit key; unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=k8buvFrt; dkim-atps=neutral; spf=pass (client-ip=216.40.44.11; helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org; receiver=lists.ozlabs.org) smtp.mailfrom=goodmis.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=k8buvFrt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=goodmis.org (client-ip=216.40.44.11; helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org; receiver=lists.ozlabs.org)
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfkrC3Q2Gz3blq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:14:03 +1100 (AEDT)
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8FCFB1603E1;
	Wed,  2 Dec 2026 17:13:57 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id 7976B8000E;
	Wed,  2 Dec 2026 17:13:51 +0000 (UTC)
Date: Wed, 2 Dec 2026 12:13:50 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers
 notrace
Message-ID: <20261202121350.181fb9fa@gandalf.local.home>
In-Reply-To: <20261202135512.GB677025@noisy.programming.kicks-ass.net>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201042201.3199928-2-song@kernel.org>
	<20261201074353.GB2883950@noisy.programming.kicks-ass.net>
	<20261201093642.57ab2300@gandalf.local.home>
	<20261202135512.GB677025@noisy.programming.kicks-ass.net>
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
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 7976B8000E
X-Stat-Signature: twtc5psgs3yd3kbifntrm4qkzznnwkom
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+3yOBWEa57VQYWLOV+zBddGblcPyz4m7I=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=nlbRbNt73ukcS2aBfn0xu4L3eqQRRn5XiDrfzRjFWnc=; b=k8buvFrtvcZV+zW8nTqMPIIFQ0QomQTMHbhfwBuwNp+wrsOph/ZIQ7zWjlaE9OkiNaGoaHCtkpLoBhR8JRWqP9X9urspwElZrNGQLidRv9qZBUpfphSLm1OO0aPtROj0BbqxquwgWivuOy0nht6npQka+nUZo+kCACHtWBpyK6Y=
X-HE-Tag: 1796231631-260872
X-HE-Meta: U2FsdGVkX19BwEIfoWGr5SZACle1g/dXkA5MbhOxeP5F3b0V1b4ahFPaktPoQjTrNGDiwmY0h43FrxHP005esUWKzlw1SR2R6D1YhtqdqN8/cM6OMKqFrKnN4TrN429h0yE8m+vzQv0N1c6LnpwDV1H8aHaVhr4HlPxQla35hRP/2NiiETMai4BABvLuectMssi3WGnmAyWTtmEcVXK9KevkGDqB6vWVFISv9PycBioFObReWf3NhVdRq7T7glBqXigTcbC36GqdkDD4GBx9MUeIl1x7es4xqgqSMRE3qN/yeSRL28jvqyi5nLDBPJux0syLv1bFNVzng7ERLz2yRJnNieKHXq9oNyFD62HGOCy2POIU6yE8jsmXR6N0VKFj
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 14:55:12 +0100
Peter Zijlstra <peterz@infradead.org> wrote:

> noinstr is validated by objtool. Nothing tells me if notrace is correct
> or not.
> 
> This patch adds a gazillion non-obvious notrace annotations that *will*
> get lost/broken/etc. as code changes.
> 
> There is no correctness guarantee anywhere near here.

So basically we need something that makes notrace similar to noinstr that a
static analyzer can check to makes sure something that is marked as
__always_inline doesn't contain something that can be traced.

-- Steve

