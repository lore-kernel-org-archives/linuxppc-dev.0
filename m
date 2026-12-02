Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DA9606A322
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=R/A/mwtR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfkp25cZQz3blq;
	Thu, 03 Dec 2026 04:12:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796231530;
	cv=none; b=HBxSd2DW3PGb9g2GdMRzFBaTypt+SIZ9ebFVlnNW11JZirh3wcbUMv6TYJzTqhgQ9z/DcI0pMk5pa2o3EFgoO1XBRZlHXgH8ltoyY1xGlC1nDGVoo/1hXSRqcu8bSV2JcKlDphj4a0rAH2q0ZKvL9rVu8OHVjPjbxntOaZKOS7CcaGNCWNlHkkg98QVPo3iuI8lkyYNBVL5/Mc9qU99ikYV3sgXwCblsciQMliwV3Xf65PNK1hNqfW353l8vL1sSqS8s+PCRlQXMmmCJ/YDnRFiqkOJ3nuQW5q12U+Yub/mReZC5ddibcAUpkrRBCOFO5+SL5gdCtSgsycbNYI/Wng==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796231530; c=relaxed/relaxed;
	bh=6hkX7dY/HM4A8LuXvW5Jk2n8fqRTqWKmVEFg/i/ABIc=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Xwpmm4nYDWlCqTWarIfT4XTmg+bFhdgesEMGvLLFIb327VQPIuZ0DDecSrWOAHNm8U9PXe5J3eRwTue0pzpAzSUqHXx0qiSSUcr2d2rKuATH2D/aAKjDusFZwq7s+6+/9H6QN2wX8O5LegDkp2BpS0okTNPWbr+2+6+yDA8DFLLKuqLfLABMzsbmH/7WwSX1RQzy+BYXE/q4V0y2hZhv6LJPsBEOt4AzjtC4bD39IP1YFlHMIxipJthyo2q8aOfEMwv8j00Fh9mm6PUT/IZcOZagCPkvL2EYlMv0M+KblWI2rWFquU7fAPhE50x3hJyFW7GduEADTftjRg9XixN15A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=goodmis.org; dkim=pass (1024-bit key; unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=R/A/mwtR; dkim-atps=neutral; spf=pass (client-ip=216.40.44.14; helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org; receiver=lists.ozlabs.org) smtp.mailfrom=goodmis.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=R/A/mwtR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=goodmis.org (client-ip=216.40.44.14; helo=relay.hostedemail.com; envelope-from=rostedt@goodmis.org; receiver=lists.ozlabs.org)
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfknz3BlCz2xHX
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 04:12:04 +1100 (AEDT)
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3BD031C3AE3;
	Wed,  2 Dec 2026 17:11:58 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id 127D817;
	Wed,  2 Dec 2026 17:11:51 +0000 (UTC)
Date: Wed, 2 Dec 2026 12:11:50 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: song@kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261202121150.15e37fc8@gandalf.local.home>
In-Reply-To: <undine-1796219381766788557-2cd50063816d16a4@undined.local>
References: <20261201042201.3199928-1-song@kernel.org>
	<undine-1796219381766788557-2cd50063816d16a4@undined.local>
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
X-Stat-Signature: aumesp5qus6icxxdr5fbn3zny8wucrak
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 127D817
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/I9orv3ODgPdqgkbrSoWI1G5xtk9eTO5M=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=6hkX7dY/HM4A8LuXvW5Jk2n8fqRTqWKmVEFg/i/ABIc=; b=R/A/mwtRaBdvyU+cB4bgKAi7sEfgEFxV/cX6dEK3ImUozcE4u/ntn+bSTD1WnQY5tNjHcgdz9Ray+iF5vS4CY85RJhIR5jDifnOyaq2cDXGGbAaLjuS9QqQ44wocYU4aYkyg7+/kJNi1STnYrKkGVcLOaLlHHC3FaU4dE8WVG48=
X-HE-Tag: 1796231511-709100
X-HE-Meta: U2FsdGVkX1+QVsedUy7e53rD0l1D/CsVDsU7yPgYE/X4cAWVBK+siMt5RBvzzB5h6F1jLvBnRzlsjz2GIZ66AGEc5sObykStFZ6u/3dDNXZh6FMhZoiblTkdvBoLxfOT0pluCJHesDGws54gh0QGPsOmER/ZqACJghBr4OdV8KHPBDe/1hif8URNPegVHuCnICOcJgnpIDePwsi7kCXM8mKLsIuNB18KCwR0AgkRSMB+/ISCW6+vOLpIr+ik357Imx8OcLOQEkKsiLOVxxwqKfyPYla71TmcdjTerSrhwOp8d0oGKVuUDfwiWJS1LzDUcQ0UnjDQKGwtcSA2jFETtKAbayFNf8u1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 22:49:41 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> More importantly, there is a structural maintainability problem.
> It is impossible to know in advance whether a `static inline` helper
> function will actually be inlined or generated as standalone code.
> Unlike `noinstr` on x86, there is no compile-time check tool
> (such as objtool) detecting - across different architectures -
> calls from a function marked `notrace` to a function that is
> traceable.
> 
> So, I am opposed to making global semantic changes before such tools
> are in place.

Could simply add a config to make all inline nops. If you really need
something inlined, you use __always_inline.

-- Steve


